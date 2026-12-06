#!/usr/bin/env python3
"""Package datapack/ and resourcepack/ into distributable zips in dist/."""
from pathlib import Path
import zipfile

ROOT = Path(__file__).resolve().parent.parent
DIST = ROOT / "dist"
EXCLUDED_PARTS = {"_test", "__pycache__"}


def build_zip(src_dir: Path, out_zip: Path) -> int:
    assert (src_dir / "pack.mcmeta").is_file(), f"Missing {src_dir / 'pack.mcmeta'}"
    count = 0
    with zipfile.ZipFile(out_zip, "w", compression=zipfile.ZIP_DEFLATED) as zf:
        for path in sorted(src_dir.rglob("*")):
            if path.is_dir():
                continue
            rel = path.relative_to(src_dir)
            if any(part.startswith(".") or part in EXCLUDED_PARTS for part in rel.parts):
                continue
            zf.write(path, rel.as_posix())
            count += 1
    assert count > 0, f"Empty archive: {out_zip}"
    return count


def main() -> None:
    DIST.mkdir(exist_ok=True)
    dp_zip = DIST / "Customizable-IronMan-Datapack-mc26.3.zip"
    rp_zip = DIST / "Customizable-IronMan-Resourcepack-mc26.3.zip"
    dp_count = build_zip(ROOT / "datapack", dp_zip)
    rp_count = build_zip(ROOT / "resourcepack", rp_zip)
    print(f"Built {dp_zip.relative_to(ROOT)} ({dp_count} files)")
    print(f"Built {rp_zip.relative_to(ROOT)} ({rp_count} files)")


if __name__ == "__main__":
    main()
