"""Native release composition entry point (run on the target platform).

This script builds the single-executable artifact from explicitly staged
inputs. It is intentionally not a cross-compiler and never freezes a developer
virtualenv or checkout tree.
"""
from __future__ import annotations

import argparse
import os
from pathlib import Path
import shutil
import subprocess
import sys

TARGETS = {"macos-arm64": "macos", "windows-x64": "windows"}
REPO_ROOT = Path(__file__).resolve().parents[1]
LAUNCHER = REPO_ROOT / "release" / "entry.py"

# Modules reached through lazy imports inside functions are invisible to
# PyInstaller's static graph; list them explicitly. Package submodules are
# additionally collected in build() so new adapters cannot be silently lost.
HIDDEN_IMPORTS = (
    "armory.quickjs_worker",
    "armory.adapter_worker",
    "armory.adapter_factory",
    "armory.platform_safe",
    "armory.resources",
    "armory.adapters.inspect",
    "armory.adapters.nuclei",
    "armory.adapters.offline",
    "mcp.server.stdio",
    "mcp.server.lowlevel",
    "mcp.server.lowlevel.server",
    "mcp.server.session",
    "mcp.server.models",
    "mcp.server.streamable_http",
    "mcp.server.sse",
    "mcp.shared.message",
    "mcp.shared.session",
    "mcp.shared.context",
    "mcp.shared.version",
    "mcp.types",
    "quickjs",
)

# NOTE: never `--collect-submodules mcp`; mcp.cli imports the optional `typer`
# package and aborts collection when it is absent.
COLLECT_SUBMODULES = (
    "armory",
    "armory.adapters",
    "websockets",
    "pydantic",
    "pydantic_core",
    "jsonschema",
    "rpds",
)


def _verify_corpus(corpus: Path) -> None:
    if not (corpus / "corpus-manifest.json").is_file() or not (corpus / "corpus.tar.gz").is_file():
        raise SystemExit(f"corpus is not staged: {corpus}")


def build(target: str, corpus: Path, out: Path, *, mode: str = "onedir") -> Path:
    """Build the frozen artifact. Default is onedir (no per-start extraction)."""
    if target not in TARGETS:
        raise SystemExit(f"unsupported target {target!r}; expected one of {sorted(TARGETS)}")
    if mode not in ("onefile", "onedir"):
        raise SystemExit(f"unsupported mode {mode!r}; expected onefile or onedir")
    if (target == "macos-arm64" and sys.platform != "darwin") or (
        target == "windows-x64" and not sys.platform.startswith("win")
    ):
        raise SystemExit(f"target {target} must be built on its native host")
    _verify_corpus(corpus)
    out.mkdir(parents=True, exist_ok=True)
    name = "armory-mcp.exe" if target == "windows-x64" else "armory-mcp"
    build_dir = out / f"build-{target}-{mode}"
    if build_dir.exists():
        shutil.rmtree(build_dir)

    add_data = [
        (str(corpus / "corpus-manifest.json"), "corpus"),
        (str(corpus / "corpus.tar.gz"), "corpus"),
    ]
    cmd = [
        sys.executable,
        "-m",
        "PyInstaller",
        f"--{mode}",
        "--clean",
        "--noconfirm",
        "--log-level",
        "WARN",
        "--name",
        "armory-mcp",
        "--distpath",
        str(out),
        "--workpath",
        str(build_dir),
        "--specpath",
        str(build_dir),
        "--paths",
        str(REPO_ROOT / "src"),
    ]
    for source, dest in add_data:
        separator = ";" if sys.platform.startswith("win") else ":"
        cmd.extend(["--add-data", f"{source}{separator}{dest}"])
    for module in HIDDEN_IMPORTS:
        cmd.extend(["--hidden-import", module])
    for module in COLLECT_SUBMODULES:
        cmd.extend(["--collect-submodules", module])
    cmd.append(str(LAUNCHER))

    env = dict(os.environ)
    env.setdefault("SOURCE_DATE_EPOCH", os.environ.get("SOURCE_DATE_EPOCH", "0"))
    env.setdefault("PYTHONHASHSEED", "0")
    subprocess.run(cmd, check=True, cwd=REPO_ROOT, env=env)

    if mode == "onedir":
        artifact = out / "armory-mcp" / name
    else:
        artifact = out / name
    if not artifact.is_file():
        raise SystemExit(f"build produced no artifact at {artifact}")
    return artifact


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("--target", choices=sorted(TARGETS), required=True)
    parser.add_argument("--corpus", type=Path, required=True)
    parser.add_argument("--out", type=Path, default=Path("dist"))
    parser.add_argument("--mode", choices=("onefile", "onedir"), default="onedir",
                        help="onedir (default): unpacked directory, ~0.3s launch; "
                             "onefile: single self-extracting executable, ~2s launch")
    parser.add_argument("--archive", action="store_true",
                        help="also package the onedir tree into one deterministic archive")
    args = parser.parse_args()
    artifact = build(args.target, args.corpus.resolve(), args.out.resolve(), mode=args.mode)
    if args.archive:
        if args.mode != "onedir":
            raise SystemExit("--archive requires --mode onedir")
        sys.path.insert(0, str(Path(__file__).resolve().parent))
        import package as packaging

        platform = TARGETS[args.target]
        arch = "arm64" if args.target == "macos-arm64" else "x64"
        target = packaging.archive(
            artifact.parent, args.out.resolve(), platform=platform, arch=arch
        )
        print(target)
        return 0
    print(artifact)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
