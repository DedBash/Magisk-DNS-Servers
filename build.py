#!/usr/bin/env python3
"""Pack the module/ folder into a flashable Magisk zip.

Usage: python build.py
Output: dist/MagiskDNSServers-<version>.zip

Text files are always written with LF line endings, because shell
scripts with CRLF line endings do not run on Android.
"""
import pathlib
import zipfile

ROOT = pathlib.Path(__file__).resolve().parent
MODULE = ROOT / "module"
DIST = ROOT / "dist"


def read_prop(name):
    for line in (MODULE / "module.prop").read_text(encoding="utf-8").splitlines():
        if line.startswith(name + "="):
            return line.split("=", 1)[1].strip()
    raise SystemExit(f"{name} missing in module.prop")


def main():
    version = read_prop("version")
    module_id = read_prop("id")
    DIST.mkdir(exist_ok=True)
    out = DIST / f"{module_id}-{version}.zip"

    with zipfile.ZipFile(out, "w", zipfile.ZIP_DEFLATED) as zf:
        for path in sorted(MODULE.rglob("*")):
            if not path.is_file():
                continue
            data = path.read_bytes()
            if b"\0" not in data:  # text file
                data = data.replace(b"\r\n", b"\n")
            arcname = path.relative_to(MODULE).as_posix()
            info = zipfile.ZipInfo(arcname)
            info.compress_type = zipfile.ZIP_DEFLATED
            info.external_attr = 0o100755 << 16 if path.suffix == ".sh" or path.name == "update-binary" else 0o100644 << 16
            zf.writestr(info, data)
            print("  +", arcname)

    print(f"Built {out.relative_to(ROOT)}")


if __name__ == "__main__":
    main()
