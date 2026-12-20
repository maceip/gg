"""Compose release metadata for a built Armory artifact.

Produces, next to the artifact:
  - SHA256SUMS            (artifact digest)
  - sbom.cdx.json         (CycloneDX 1.5 inventory of bundled Python packages)
  - release-record.json   (factual record from release-record.template.json)

Nothing here mutates the artifact; signing (release/sign.py) happens first
when credentials are available.
"""
from __future__ import annotations

import argparse
from datetime import datetime, timezone
import hashlib
import importlib.metadata as metadata
import json
import os
from pathlib import Path
import subprocess
import sys

TEMPLATE = Path(__file__).resolve().parent / "release-record.template.json"


def _sha256(path: Path) -> str:
    digest = hashlib.sha256()
    with path.open("rb") as handle:
        for chunk in iter(lambda: handle.read(1 << 20), b""):
            digest.update(chunk)
    return digest.hexdigest()


def _git_head(root: Path) -> str:
    try:
        return subprocess.run(
            ["git", "rev-parse", "HEAD"],
            cwd=root,
            capture_output=True,
            text=True,
            check=True,
            timeout=30,
        ).stdout.strip()
    except (OSError, subprocess.SubprocessError):
        return "unknown"


def _installed_packages() -> list[dict[str, str]]:
    packages = []
    for dist in sorted(metadata.distributions(), key=lambda d: (d.metadata["Name"] or "").lower()):
        name = dist.metadata["Name"]
        if not name:
            continue
        packages.append(
            {
                "name": name,
                "version": dist.version or "unknown",
                "license": dist.metadata.get("License-Expression")
                or dist.metadata.get("License")
                or "NOASSERTION",
            }
        )
    return packages


def _write_sbom(path: Path, packages: list[dict[str, str]], artifact_name: str) -> None:
    components = [
        {
            "type": "library",
            "name": pkg["name"],
            "version": pkg["version"],
            "licenses": [{"license": {"id": pkg["license"]}}] if pkg["license"] not in ("", "NOASSERTION") else [],
        }
        for pkg in packages
    ]
    sbom = {
        "bomFormat": "CycloneDX",
        "specVersion": "1.5",
        "version": 1,
        "metadata": {
            "timestamp": datetime.now(timezone.utc).isoformat(),
            "tools": [{"name": "armory-release-compose", "version": "1"}],
            "component": {"type": "application", "name": artifact_name},
        },
        "components": components,
    }
    path.write_text(json.dumps(sbom, indent=2, sort_keys=True) + "\n", encoding="utf-8")


def compose(
    artifact: Path,
    corpus: Path,
    *,
    source_commit: str,
    platform: str,
    architecture: str,
    minimum_os: str,
    signed: bool,
    signing_detail: str,
    out_dir: Path,
    layout: str = "onedir-archive",
) -> dict:
    """Compose release metadata for the shipped archive (or a single file)."""
    out_dir.mkdir(parents=True, exist_ok=True)
    if artifact.is_dir():
        launcher_name = "armory-mcp.exe" if platform == "windows" else "armory-mcp"
        launcher = artifact / launcher_name
        if not launcher.is_file():
            raise SystemExit(f"artifact directory has no launcher: {artifact}")
        digest = _sha256(launcher)
        artifact_name = launcher.name
        layout = "onedir-directory"
    else:
        digest = _sha256(artifact)
        artifact_name = artifact.name
    (out_dir / "SHA256SUMS").write_text(f"{digest}  {artifact_name}\n", encoding="utf-8")

    packages = _installed_packages()
    lock_payload = json.dumps(packages, sort_keys=True, separators=(",", ":")).encode("utf-8")
    lock_digest = hashlib.sha256(lock_payload).hexdigest()
    _write_sbom(out_dir / "sbom.cdx.json", packages, artifact_name)

    manifest_path = corpus / "corpus-manifest.json"
    corpus_manifest = json.loads(manifest_path.read_text(encoding="utf-8"))
    snapshot_id = str(corpus_manifest.get("snapshot_id", "unknown"))

    record = json.loads(TEMPLATE.read_text(encoding="utf-8"))
    record.update(
        {
            "source_commit": source_commit,
            "built_at": datetime.now(timezone.utc).isoformat(),
            "corpus_snapshot_id": snapshot_id,
            "corpus_manifest_sha256": _sha256(manifest_path),
            "dependency_lock_sha256": lock_digest,
            "layout": layout,
            "sbom": "sbom.cdx.json",
            "targets": [
                {
                    "platform": platform,
                    "architecture": architecture,
                    "minimum_os": minimum_os,
                    "artifact": artifact_name,
                    "sha256": digest,
                    "signature": signing_detail if signed else "unsigned",
                }
            ],
        }
    )
    record["signed"] = signed
    (out_dir / "release-record.json").write_text(
        json.dumps(record, indent=2, sort_keys=True) + "\n", encoding="utf-8"
    )
    return record


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("artifact", type=Path)
    parser.add_argument("--corpus", type=Path, required=True)
    parser.add_argument("--out", type=Path, required=True)
    parser.add_argument("--source-commit", default=None)
    parser.add_argument("--platform", choices=("macos", "windows"), required=True)
    parser.add_argument("--architecture", required=True)
    parser.add_argument("--minimum-os", required=True)
    parser.add_argument("--signed", action="store_true")
    parser.add_argument("--signing-detail", default="")
    parser.add_argument("--layout", default="onedir-archive")
    args = parser.parse_args()
    artifact = args.artifact.resolve()
    if not artifact.exists():
        raise SystemExit(f"artifact not found: {artifact}")
    repo_root = Path(__file__).resolve().parents[2]
    commit = args.source_commit or _git_head(repo_root)
    record = compose(
        artifact,
        args.corpus.resolve(),
        source_commit=commit,
        platform=args.platform,
        architecture=args.architecture,
        minimum_os=args.minimum_os,
        signed=args.signed,
        signing_detail=args.signing_detail,
        out_dir=args.out.resolve(),
        layout=args.layout,
    )
    print(json.dumps({"sha256": record["targets"][0]["sha256"], "signed": record["signed"]}))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
