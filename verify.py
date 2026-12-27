"""Check the v5 distribution and optionally replay its Lean proof on Linux."""
import argparse
import hashlib
import lzma
import os
from pathlib import Path
import shutil
import subprocess
import sys
import tempfile

ROOT = Path(__file__).resolve().parent
LEAN = ROOT / "lean"
MANIFEST = LEAN / "SHA256SUMS"
MANIFEST_SHA = "5d34bfd75ef617033392905574b8207860dc52067d8c388535444ba321dddb1c"
EXPORT = LEAN / "proof" / "Board15.ndjson"
PACKED = EXPORT.with_suffix(".ndjson.xz")
EXPORT_SIZE = 373_377_788
EXPORT_SHA = "e2c9722af6d6d9c0a327edb82514589786ca130c41693d15649be9e6e597a462"


def check_file(path, expected):
    if not path.is_file() or path.is_symlink():
        raise ValueError(f"Missing or irregular file: {path.relative_to(ROOT)}")
    with path.open("rb") as f:
        actual = hashlib.file_digest(f, "sha256").hexdigest()
    if actual != expected:
        raise ValueError(f"SHA-256 mismatch: {path.relative_to(ROOT)}")


def restore():
    check_file(MANIFEST, MANIFEST_SHA)
    for line in MANIFEST.read_text(encoding="ascii").splitlines():
        digest, name = line.split("  ", 1)
        if LEAN / name != EXPORT:
            check_file(LEAN / name, digest)
    if EXPORT.exists() or EXPORT.is_symlink():
        check_file(EXPORT, EXPORT_SHA)
        print("Existing Board15 export matches.", flush=True)
        return

    print("Restoring Board15 from the local XZ file.", flush=True)
    tmp = None
    try:
        with tempfile.NamedTemporaryFile(dir=EXPORT.parent, prefix=".restore-", delete=False) as dst:
            tmp = Path(dst.name)
            with lzma.open(PACKED, "rb") as src:
                while chunk := src.read(1024 * 1024):
                    if dst.tell() + len(chunk) > EXPORT_SIZE:
                        raise ValueError("Excess data in Board15.")
                    dst.write(chunk)
            if dst.tell() != EXPORT_SIZE:
                raise ValueError("Incomplete Board15.")
        check_file(tmp, EXPORT_SHA)
        # Publish a fully verified file without overwriting an existing path.
        os.link(tmp, EXPORT)
    finally:
        if tmp is not None:
            tmp.unlink(missing_ok=True)


def run(*args):
    subprocess.run([sys.executable, "-B", *args], cwd=LEAN, check=True)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("mode", nargs="?", default="inspect",
                        choices=("inspect", "fast", "replay"),
                        help="inventory and targets (default), finite checks, or full Leanchecker replay")
    mode = parser.parse_args().mode
    if sys.version_info < (3, 11) or not __debug__:
        raise ValueError("Use Python 3.11+ with assertions enabled.")
    if mode == "replay" and not shutil.which("leanchecker"):
        raise ValueError("Install Lean 4.36.0 and put leanchecker on PATH before replay.")
    if mode == "fast" and not shutil.which("c++"):
        raise ValueError("Install a C++20 compiler named c++ before running fast.")
    restore()
    if mode == "fast":
        run("check.py", "fast")
        print("PASS finite cross-checks. The full Lean proof requires replay.")
        return
    run("check.py", "inventory")
    run("verify_export.py", "inspect")
    if mode == "replay":
        print("Starting full Board15 replay. Leanchecker may remain quiet for hours.", flush=True)
        run("verify_export.py", "leanchecker")
        print("PASS Board15 replay with Leanchecker.")
    else:
        print("PASS file and declaration checks. No kernel replay requested.")


if __name__ == "__main__":
    try:
        main()
    except (OSError, ValueError, EOFError, lzma.LZMAError, subprocess.CalledProcessError) as exc:
        raise SystemExit(f"Verification failed: {exc}")
