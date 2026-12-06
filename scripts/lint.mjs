#!/usr/bin/env node
import fs from 'node:fs';
import os from 'node:os';
import path from 'node:path';
import { pathToFileURL } from 'node:url';
import * as core from '@spyglassmc/core';
import { getNodeJsExternals } from '@spyglassmc/core/lib/nodejs.js';
import * as je from '@spyglassmc/java-edition';
import * as mcdoc from '@spyglassmc/mcdoc';

const ROOT = path.resolve(import.meta.dirname, '..');
const STRICT = process.argv.includes('--strict');
const LEGACY_DATA_DIRS = new Set([
  'functions', 'loot_tables', 'recipes', 'item_modifiers',
  'predicates', 'advancements', 'structures', 'tag',
]);
const LEGACY_TAG_DIRS = new Set(['items', 'blocks', 'entity_types', 'functions']);
const FORBIDDEN_EXTS = new Set(['.bat', '.cmd', '.py', '.sh', '.js', '.mjs', '.ts']);

const issues = [];
const rel = (p) => path.relative(ROOT, p);

function walk(dir, onEntry) {
  if (!fs.existsSync(dir)) return;
  for (const entry of fs.readdirSync(dir, { withFileTypes: true })) {
    const full = path.join(dir, entry.name);
    onEntry(full, entry);
    if (entry.isDirectory()) walk(full, onEntry);
  }
}

// 1. Structural & JSON sanity checks
for (const packDir of ['datapack', 'resourcepack']) {
  const absPack = path.join(ROOT, packDir);
  if (!fs.existsSync(path.join(absPack, 'pack.mcmeta'))) {
    issues.push({ severity: 'error', file: packDir, msg: 'Missing pack.mcmeta' });
    continue;
  }
  walk(absPack, (full, entry) => {
    if (entry.isDirectory()) return;
    const ext = path.extname(entry.name).toLowerCase();
    if (FORBIDDEN_EXTS.has(ext)) {
      issues.push({ severity: 'error', file: rel(full), msg: `Non-pack script file inside ${packDir}/` });
    }
    if (ext === '.json' || ext === '.mcmeta') {
      try {
        JSON.parse(fs.readFileSync(full, 'utf8'));
      } catch (err) {
        issues.push({ severity: 'error', file: rel(full), msg: `Invalid JSON: ${err.message}` });
      }
    }
    if (ext === '.mcfunction') {
      const lines = fs.readFileSync(full, 'utf8').split(/\r?\n/);
      lines.forEach((line, idx) => {
        if (!line.trimStart().startsWith('#') && /\breturn\s+run\s+tellraw\b/.test(line)) {
          issues.push({
            severity: 'error',
            file: `${rel(full)}:${idx + 1}`,
            msg: 'Avoid `return run tellraw` (returns 1 for players, 0 for non-players); split tellraw and `return 0`.',
          });
        }
      });
    }
  });
}

// Catch pre-1.21 plural/typo folder names that Minecraft silently ignores
const dataRoot = path.join(ROOT, 'datapack', 'data');
if (fs.existsSync(dataRoot)) {
  for (const ns of fs.readdirSync(dataRoot, { withFileTypes: true })) {
    if (!ns.isDirectory()) continue;
    const nsDir = path.join(dataRoot, ns.name);
    for (const sub of fs.readdirSync(nsDir, { withFileTypes: true })) {
      if (sub.isDirectory() && LEGACY_DATA_DIRS.has(sub.name)) {
        issues.push({ severity: 'error', file: rel(path.join(nsDir, sub.name)), msg: `Legacy/invalid data directory "${sub.name}"` });
      }
    }
    const tagsDir = path.join(nsDir, 'tags');
    if (fs.existsSync(tagsDir)) {
      for (const sub of fs.readdirSync(tagsDir, { withFileTypes: true })) {
        if (sub.isDirectory() && LEGACY_TAG_DIRS.has(sub.name)) {
          issues.push({ severity: 'error', file: rel(path.join(tagsDir, sub.name)), msg: `Legacy plural tags directory "tags/${sub.name}"` });
        }
      }
    }
  }
}

// 2. Spyglass MC 26.3 AST / command / mcdoc diagnostics
const cacheDir = process.env.SPYGLASS_CACHE_DIR || path.join(os.homedir(), '.cache', 'spyglass');
fs.mkdirSync(cacheDir, { recursive: true });
const cacheRoot = core.fileUtil.ensureEndingSlash(pathToFileURL(cacheDir).toString());
const projectRoots = [
  core.fileUtil.ensureEndingSlash(pathToFileURL(path.join(ROOT, 'datapack')).toString()),
  core.fileUtil.ensureEndingSlash(pathToFileURL(path.join(ROOT, 'resourcepack')).toString()),
];
// Load spyglass.json from repo root and apply as defaultConfig so both packs share MC 26.3 settings
const spyglassCfg = JSON.parse(fs.readFileSync(path.join(ROOT, 'spyglass.json'), 'utf8'));
const defaultConfig = core.ConfigService.merge(core.VanillaConfig, spyglassCfg);

const logger = {
  error: (msg, err) => console.error(`[spyglass] ${msg}`, err ?? ''),
  warn: () => {},
  info: () => {},
  log: () => {},
};

const externals = getNodeJsExternals({ cacheRoot, logger });
const service = new core.Service({
  logger,
  project: {
    cacheRoot,
    defaultConfig,
    externals,
    initializers: [mcdoc.initialize, je.initialize],
    logger,
    projectRoots,
  },
});

const severityLabel = {
  [core.ErrorSeverity.Hint]: 'hint',
  [core.ErrorSeverity.Information]: 'info',
  [core.ErrorSeverity.Warning]: 'warning',
  [core.ErrorSeverity.Error]: 'error',
};

const diagnosticsByUri = new Map();
service.project.on('documentUpdated', ({ doc, node }) => {
  diagnosticsByUri.set(doc.uri, { doc, errs: core.FileNode.getErrors(node) });
});

// One-shot FileWatcher so Spyglass discovers all files in datapack/ & resourcepack/ without chokidar
const projectRootsWatcher = {
  watchedFiles: new core.UriStore(),
  on() {
    return this;
  },
  async ready() {
    for (const root of projectRoots) {
      for (const uri of await core.fileUtil.getAllFiles(externals, root)) {
        this.watchedFiles.add(uri);
      }
    }
  },
  async close() {},
};

await service.project.init();
await service.project.ready({ projectRootsWatcher });
const result = await service.project.analyzeProject();
await service.project.close();

if (result.analyzedFiles === 0) {
  console.error('[ERROR] Spyglass analyzed 0 files; check projectRoots configuration.');
  process.exit(1);
}

for (const [uri, { doc, errs }] of diagnosticsByUri) {
  const file = uri.startsWith('file://') ? rel(new URL(uri).pathname) : uri;
  for (const e of errs) {
    const pos = doc.positionAt(e.range.start);
    const sev = severityLabel[e.severity] ?? 'error';
    issues.push({ severity: sev, file: `${file}:${pos.line + 1}:${pos.character + 1}`, msg: e.message });
  }
}

let errors = 0;
let warnings = 0;
for (const i of issues) {
  if (i.severity === 'error') errors++;
  if (i.severity === 'warning') warnings++;
  console.log(`[${i.severity.toUpperCase()}] ${i.file}: ${i.msg}`);
}

console.log(`Lint complete: ${result.analyzedFiles} files analyzed, ${errors} error(s), ${warnings} warning(s).`);
if (errors > 0 || (STRICT && warnings > 0)) process.exit(1);
