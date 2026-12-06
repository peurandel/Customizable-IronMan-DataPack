#!/usr/bin/env bash
set -euo pipefail

MC_VERSION="26.3"
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
CACHE_DIR="${MC_SERVER_CACHE:-$HOME/.cache/mc-server/$MC_VERSION}"
SERVER_JAR="$CACHE_DIR/server.jar"
RUN_DIR="$ROOT/.mc-server/run"

# 1. Verify Java 25+
JAVA_BIN="${JAVA_BIN:-java}"
JAVA_MAJOR="$("$JAVA_BIN" -version 2>&1 | sed -n 's/.*version "\([0-9]*\).*/\1/p' | head -n 1)"
if [[ -z "$JAVA_MAJOR" || "$JAVA_MAJOR" -lt 25 ]]; then
  echo "ERROR: Minecraft $MC_VERSION requires Java 25+, found: $("$JAVA_BIN" -version 2>&1 | head -n 1)" >&2
  exit 1
fi

# 2. Download & SHA-1 verify official Minecraft 26.3 server.jar if not cached
if [[ ! -f "$SERVER_JAR" ]]; then
  echo "Downloading Minecraft $MC_VERSION server.jar..."
  mkdir -p "$CACHE_DIR"
  META_URL="$(curl -fsSL https://piston-meta.mojang.com/mc/game/version_manifest_v2.json | jq -r --arg v "$MC_VERSION" '.versions[] | select(.id==$v) | .url')"
  curl -fsSL "$META_URL" -o "$CACHE_DIR/version.json"
  SERVER_URL="$(jq -r '.downloads.server.url' "$CACHE_DIR/version.json")"
  SERVER_SHA1="$(jq -r '.downloads.server.sha1' "$CACHE_DIR/version.json")"
  curl -fsSL "$SERVER_URL" -o "$SERVER_JAR"
  echo "$SERVER_SHA1  $SERVER_JAR" | sha1sum -c -
fi

# 3. Prepare clean throwaway world with our datapack
rm -rf "$RUN_DIR"
mkdir -p "$RUN_DIR/world/datapacks/prd_ironman"
cp -a "$ROOT/datapack/." "$RUN_DIR/world/datapacks/prd_ironman/"
printf 'eula=true\n' > "$RUN_DIR/eula.txt"
cat > "$RUN_DIR/server.properties" <<'EOF'
online-mode=false
level-type=minecraft\:flat
generator-settings={"layers"\:[{"block"\:"minecraft\:bedrock","height"\:1}],"biome"\:"minecraft\:plains"}
generate-structures=false
spawn-monsters=false
spawn-animals=false
spawn-npcs=false
view-distance=2
simulation-distance=2
max-tick-time=-1
pause-when-empty-seconds=0
server-port=0
enable-status=false
EOF

# 4. Boot headless server, run smoke function, stop cleanly
FIFO="$RUN_DIR/console.in"
mkfifo "$FIFO"
exec 3<>"$FIFO"

cleanup() {
  exec 3>&- 2>/dev/null || true
  if [[ -n "${SERVER_PID:-}" ]] && kill -0 "$SERVER_PID" 2>/dev/null; then
    kill "$SERVER_PID" 2>/dev/null || true
    wait "$SERVER_PID" 2>/dev/null || true
  fi
}
trap cleanup EXIT

(cd "$RUN_DIR" && exec "$JAVA_BIN" -Xms512M -Xmx1536M -jar "$SERVER_JAR" nogui <&3 > "$RUN_DIR/stdout.log" 2>&1) &
SERVER_PID=$!

LOG="$RUN_DIR/logs/latest.log"
DEADLINE=$((SECONDS + 90))
until [[ -f "$LOG" ]] && grep -q 'Done (' "$LOG"; do
  if ! kill -0 "$SERVER_PID" 2>/dev/null; then
    echo "ERROR: Minecraft server exited before becoming ready." >&2
    cat "$RUN_DIR/stdout.log" >&2 || true
    exit 1
  fi
  if (( SECONDS >= DEADLINE )); then
    echo "ERROR: Timed out waiting for Minecraft $MC_VERSION server startup." >&2
    tail -n 40 "$LOG" >&2 || true
    exit 1
  fi
  sleep 0.5
done

printf 'datapack list\nforceload add -16 -16 16 16\n' >&3
UNTIL_FORCELOAD=$((SECONDS + 15))
until grep -q 'Marked 9 chunks' "$LOG" || (( SECONDS >= UNTIL_FORCELOAD )); do
  sleep 0.2
done
sleep 0.5
printf 'function prd:ironman/_test/smoke\nforceload remove -16 -16 16 16\nstop\n' >&3
wait "$SERVER_PID"
SERVER_PID=""

# 5. Assert zero datapack load/parse/macro/test errors and smoke pass marker
if grep -E "(Couldn't parse|Failed to load function|Failed to load datapack|Failed to reload data packs|Unknown function|Exception loading|Tried to add entity|Failed to instantiate macro|Missing macro argument|Malformed macro|\[TEST_[0-9]+_FAIL\])" "$LOG"; then
  echo "FAIL: Datapack load/parse/macro/test error detected in server log." >&2
  exit 1
fi

if ! grep -q '\[PRD_SMOKE_PASS\]' "$LOG"; then
  echo "FAIL: [PRD_SMOKE_PASS] not found in server log." >&2
  tail -n 50 "$LOG" >&2
  exit 1
fi

echo "PASS: Minecraft $MC_VERSION headless server loaded datapack with 0 errors and [PRD_SMOKE_PASS]."
