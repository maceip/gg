"""Stage the reviewed corpus inputs from arsenal.lock.json for a clean build.

CI runners have no sibling checkouts, so this script reconstructs just enough
of each pinned repository to run ``armory corpus``: the repository metadata
(root files) for all 35 catalogued projects plus the specific data paths the
14 offline capabilities read. Every fetch is pinned to the 40-character commit
in the lock file and verified before the corpus snapshot is built.

It is a release-time tool only; it never runs inside a built artifact.
"""
from __future__ import annotations

import argparse
import json
from pathlib import Path
import shutil
import subprocess
import sys

# Paths (relative to the repository root) read by the 14 offline capabilities.
# Mirrors the project-scoped entries of corpus-recipe.json.
DATA_PATTERNS: dict[str, tuple[str, ...]] = {
    "argus-validation-benchmarks": (
        "/schemas/*",
        "/benchmarks/*/src/*",
        "/benchmarks/*/src/**/*",
        "/benchmarks/threat-model/apps/*/ground-truth.json",
        "/ranges/*/src/*",
        "/ranges/*/src/**/*",
    ),
    "ai-agent-attack-signatures": (
        "/signatures/rules.json",
        "/signatures/agpl/*",
        "/sigma/rules/**/*.yml",
    ),
    "apts-conformance": (
        "/schemas/harness/*.json",
        "/standard/apts_requirements.json",
    ),
    "agentic-attack-detections": (
        "/iocs/indicators.csv",
        "/behaviors/**/*",
        "/frameworks/**/*",
        "/general/**/*",
        "/exposure/**/*",
        "/waf/**/*",
        "/decoys/**/*",
    ),
    "Awesome-Offensive-AI-Agentic-Landscape": ("/README.md",),
    "impacket": ("/examples/*.py",),
}

ROOT_FILES = ("/*", "!/*/", "/*.md", "/*.MD", "/*.rst", "/*.txt")
SAFE_GIT_CONFIG = (
    "-c",
    "protocol.version=2",
    "-c",
    "protocol.file.allow=never",
    "-c",
    "protocol.ext.allow=never",
    "-c",
    "core.symlinks=false",
)
ALLOWED_HOSTS = ("github.com", "gitlab.com")


def _run(args: list[str], *, cwd: Path | None = None) -> subprocess.CompletedProcess[str]:
    return subprocess.run(
        args,
        cwd=cwd,
        check=True,
        stdin=subprocess.DEVNULL,
        capture_output=True,
        text=True,
        timeout=300,
    )


def _validate_url(url: str) -> str:
    from urllib.parse import urlsplit

    parsed = urlsplit(url)
    if parsed.scheme != "https" or not parsed.hostname or parsed.username or parsed.password:
        raise SystemExit(f"unsafe lock URL: {url!r}")
    if parsed.hostname.lower() not in ALLOWED_HOSTS:
        raise SystemExit(f"disallowed Git host in lock: {parsed.hostname!r}")
    return url


def _stage_project(dest: Path, url: str, commit: str, patterns: tuple[str, ...]) -> None:
    if dest.exists():
        return
    dest.mkdir(parents=True)
    git = ["git", *SAFE_GIT_CONFIG, "-C", str(dest)]
    _run([*git, "init", "--quiet"])
    _run([*git, "remote", "add", "origin", "--", url])
    _run([*git, "fetch", "--quiet", "--depth", "1", "--no-tags", "--filter=blob:none", "origin", commit])
    _run([*git, "sparse-checkout", "init", "--no-cone"])
    _run([*git, "sparse-checkout", "set", "--no-cone", *patterns])
    _run([*git, "checkout", "--quiet", "--detach", commit])
    actual = _run([*git, "rev-parse", "HEAD"]).stdout.strip()
    if actual != commit:
        raise SystemExit(f"commit mismatch for {dest.name}: expected {commit}, got {actual}")


def stage(lock_path: Path, destination: Path, *, only: set[str] | None = None) -> int:
    lock = json.loads(lock_path.read_text(encoding="utf-8"))
    projects = lock.get("projects")
    if not isinstance(projects, list) or not projects:
        raise SystemExit(f"lock file has no projects: {lock_path}")
    destination.mkdir(parents=True, exist_ok=True)
    # The repository's own metadata follows the research-workspace layout
    # where ./armory exists beside the sibling checkouts; tests read its
    # LICENSE and pyproject.toml from there.
    armory_src = Path(__file__).resolve().parents[1]
    armory_dest = destination / "armory"
    armory_dest.mkdir(exist_ok=True)
    for name in ("LICENSE", "pyproject.toml", "README.md"):
        src = armory_src / name
        if src.is_file():
            shutil.copyfile(src, armory_dest / name)
    staged = 0
    for entry in projects:
        name = entry.get("id")
        url = entry.get("url")
        commit = entry.get("commit")
        if not isinstance(name, str) or not isinstance(url, str) or not isinstance(commit, str):
            raise SystemExit("malformed lock entry")
        if only is not None and name not in only:
            continue
        if "/" in name or name.startswith("."):
            raise SystemExit(f"unsafe project id: {name!r}")
        patterns = ROOT_FILES + DATA_PATTERNS.get(name, ())
        _stage_project(destination / name, _validate_url(url), commit, patterns)
        staged += 1
    return staged


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("--lock", type=Path, required=True)
    parser.add_argument("--destination", type=Path, required=True)
    parser.add_argument("--only", default=None, help="comma-separated project ids")
    args = parser.parse_args()
    only = {part.strip() for part in args.only.split(",") if part.strip()} if args.only else None
    count = stage(args.lock.resolve(), args.destination.resolve(), only=only)
    print(json.dumps({"staged": count, "destination": str(args.destination.resolve())}))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
