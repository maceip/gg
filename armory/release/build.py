"""Native release composition entry point (run on the target platform).

This script builds the single-executable artifact from explicitly staged
inputs. It is intentionally not a cross-compiler and never freezes a developer
virtualenv or checkout tree.
"""
from __future__ import annotations

import argparse
from pathlib import Path
import shutil
import subprocess
import sys


TARGETS = {"macos-arm64": "macos", "windows-x64": "windows"}
ENTRY = "armory.cli"


def _verify_corpus(corpus: Path) -> None:
    if not (corpus / "corpus-manifest.json").is_file() or not (corpus / "corpus.tar.gz").is_file():
        raise SystemExit(f"corpus is not staged: {corpus}")


def build(target: str, corpus: Path, out: Path) -> Path:
    if target not in TARGETS:
        raise SystemExit(f"unsupported target {target!r}; expected one of {sorted(TARGETS)}")
    if (target == "macos-arm64" and sys.platform != "darwin") or (
        target == "windows-x64" and not sys.platform.startswith("win")
    ):
        raise SystemExit(f"target {target} must be built on its native host")
    _verify_corpus(corpus)
    out.mkdir(parents=True, exist_ok=True)
    name = "armory-mcp.exe" if target == "windows-x64" else "armory-mcp"
    build_dir = out / f"build-{target}"
    if build_dir.exists():
        shutil.rmtree(build_dir)
    add_data = [
        (str(corpus / "corpus-manifest.json"), "corpus"),
        (str(corpus / "corpus.tar.gz"), "corpus"),
    ]
    hidden = [
        "armory.quickjs_worker",
        "armory.adapter_worker",
        "armory.adapter_factory",
        "armory.platform_safe",
        "armory.resources",
        "mcp.server.stdio",
        "quickjs",
    ]
    cmd = [
        sys.executable,
        "-m",
        "PyInstaller",
        "--onefile",
        "--clean",
        "--noconfirm",
        "--name",
        "armory-mcp",
        "--distpath",
        str(out),
        "--workpath",
        str(build_dir),
        "--specpath",
        str(build_dir),
    ]
    for source, dest in add_data:
        cmd.extend(["--add-data", f"{source}:{dest}" if sys.platform != "win32" else f"{source};{dest}"])
    for module in hidden:
        cmd.extend(["--hidden-import", module])
    cmd.append(f"src/armory/cli.py")
    subprocess.run(cmd, check=True, cwd=Path(__file__).resolve().parents[1])
    artifact = out / name
    if not artifact.is_file():
        # PyInstaller names the output from --name; adjust Windows suffix.
        artifact = out / ("armory-mcp.exe" if target == "windows-x64" else "armory-mcp")
    return artifact


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("--target", choices=sorted(TARGETS), required=True)
    parser.add_argument("--corpus", type=Path, required=True)
    parser.add_argument("--out", type=Path, default=Path("dist"))
    args = parser.parse_args()
    artifact = build(args.target, args.corpus.resolve(), args.out.resolve())
    print(artifact)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
