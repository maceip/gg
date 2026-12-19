"""Build an explicit, content-addressed offline corpus snapshot.

This tool is deliberately an allowlist-driven release stage.  It never globs
the whole workspace, never follows symlinks and never includes .git or scratch
directories unless the release recipe explicitly names them.
"""
from __future__ import annotations

from datetime import datetime, timezone
import hashlib
import io
import json
from pathlib import Path
import tarfile
from typing import Any, Iterable

from .errors import ArmoryError
from .models import CATALOG_SPECS
from .resources import canonical_json, sha256_bytes, verify_corpus_manifest

REQUIRED_FILES: tuple[tuple[str, str], ...] = (
    ("argus-validation-benchmarks/schemas/benchmark-v2.schema.json", "content"),
    ("ai-agent-attack-signatures/signatures/rules.json", "content"),
    ("apts-conformance/standard/apts_requirements.json", "content"),
    ("agentic-attack-detections/iocs/indicators.csv", "content"),
    ("Awesome-Offensive-AI-Agentic-Landscape/README.md", "content"),
)


def _iter_allowlisted(source: Path, patterns: Iterable[str]) -> list[tuple[Path, str]]:
    found: dict[str, Path] = {}
    case_folded: dict[str, str] = {}
    for pattern in patterns:
        for path in source.glob(pattern):
            if path.is_symlink() or not path.is_file():
                continue
            try:
                rel = path.relative_to(source).as_posix()
            except ValueError:
                continue
            folded = rel.casefold()
            if folded in case_folded and case_folded[folded] != rel:
                # On case-insensitive filesystems a single pattern can resolve
                # several README casings; keep the canonical one.
                existing = found[case_folded[folded]]
                preferred = "README.md" if existing.name == "README.md" else rel
                if preferred == existing.name:
                    continue
                found.pop(case_folded[folded], None)
                case_folded[folded] = preferred
                found[preferred] = source / preferred
                continue
            found[rel] = path
            case_folded[folded] = rel
    return [(found[key], key) for key in sorted(found)]


def build_snapshot(
    source: Path,
    destination: Path,
    *,
    snapshot_id: str,
    patterns: Iterable[str],
    lock_path: Path | None = None,
    projects: dict[str, Any] | None = None,
    unclassified_projects: list[str] | None = None,
    required: Iterable[str] = (),
) -> dict[str, Any]:
    """Write corpus-manifest.json and corpus.tar.gz from an explicit allowlist."""
    source = source.resolve()
    entries: list[dict[str, Any]] = []
    files = _iter_allowlisted(source, patterns)
    if not files:
        raise ArmoryError(
            f"Corpus snapshot selected zero files from {source}; refusing to publish an empty snapshot"
        )
    selected = {rel for _, rel in files}
    missing = [rel for rel in required if rel not in selected]
    if missing:
        raise ArmoryError(
            "Corpus snapshot is missing required files: " + ", ".join(missing)
        )
    destination.mkdir(parents=True, exist_ok=True)
    for path, rel in files:
        data = path.read_bytes()
        entries.append({"path": rel, "size": len(data), "sha256": sha256_bytes(data), "source": "allowlist"})
    manifest: dict[str, Any] = {
        "schema": "armory.corpus-snapshot/v1",
        "snapshot_id": snapshot_id,
        "created_at": datetime.now(timezone.utc).isoformat(),
        "files": entries,
        "default_exclusions": [
            ".git/**",
            "armory/.data/**",
            "jet-ski/**",
            "jet-ski-private-archive/**",
            "my-shot/**",
            "shot/**",
        ],
    }
    if projects is not None:
        manifest["projects"] = projects
    if unclassified_projects is not None:
        manifest["unclassified_projects"] = list(unclassified_projects)
    if lock_path is not None:
        lock = json.loads(lock_path.read_text(encoding="utf-8"))
        manifest["upstream_lock_sha256"] = sha256_bytes(canonical_json(lock))
    verify_corpus_manifest(manifest)
    archive = destination / "corpus.tar.gz"
    with tarfile.open(archive, "w:gz") as tf:
        for path, rel in files:
            data = path.read_bytes()
            info = tarfile.TarInfo(name=rel)
            info.size = len(data)
            info.mode = 0o444
            info.mtime = 0
            tf.addfile(info, io.BytesIO(data))
    manifest["archive_sha256"] = sha256_bytes(archive.read_bytes())
    (destination / "corpus-manifest.json").write_text(
        json.dumps(manifest, indent=2, sort_keys=True) + "\n",
        encoding="utf-8",
    )
    return manifest


def build_with_armory_defaults(
    source: Path,
    destination: Path,
    *,
    snapshot_id: str,
    lock_path: Path | None = None,
) -> dict[str, Any]:
    """Build the reviewed default snapshot and its packaged catalog metadata."""
    source = source.resolve()
    from .registry import Registry

    registry = Registry(source)
    patterns = [
        "argus-validation-benchmarks/schemas/benchmark-v2.schema.json",
        "argus-validation-benchmarks/benchmarks/*/src/*",
        "argus-validation-benchmarks/benchmarks/*/src/**/*",
        "argus-validation-benchmarks/benchmarks/threat-model/apps/*/ground-truth.json",
        "argus-validation-benchmarks/ranges/*/src/range.json",
        "ai-agent-attack-signatures/signatures/rules.json",
        "ai-agent-attack-signatures/sigma/rules/**/*.yml",
        "apts-conformance/schemas/harness/*.json",
        "apts-conformance/standard/apts_requirements.json",
        "agentic-attack-detections/iocs/indicators.csv",
        "Awesome-Offensive-AI-Agentic-Landscape/README.md",
        "impacket/examples/*.py",
    ]
    for scope in ("behaviors", "frameworks", "general", "exposure", "waf", "decoys"):
        patterns.append(f"agentic-attack-detections/{scope}/**/*")
    for name, project in registry.projects.items():
        if name not in CATALOG_SPECS:
            continue
        if project.docs:
            patterns.append(project.docs)
        elif project.present_on_disk:
            patterns.extend(
                f"{name}/{doc_name}"
                for doc_name in ("README.md", "README.rst", "README.txt", "README", "readme.MD", "README.MD")
            )
    projects: dict[str, Any] = {}
    for name, project in registry.projects.items():
        if name not in CATALOG_SPECS:
            continue
        inventory = {}
        try:
            from .adapters.inspect import ArsenalProjectInspector

            inspection = ArsenalProjectInspector(source, registry=registry)({"project": name}, destination)
            inventory = {
                "top_level_entries": inspection.get("top_level_entries", []),
                "license_files": inspection.get("license_files", []),
                "build_markers": inspection.get("build_markers", []),
                "docker_files": inspection.get("docker_files", []),
                "cli_scripts": inspection.get("cli_scripts", {}),
            }
        except Exception:
            inventory = {}
        projects[name] = {
            "present": bool(project.present_on_disk),
            "docs": project.docs,
            "upstream": str(project.upstream) if project.upstream is not None else None,
            "commit": project.commit,
            "prerequisites": list(project.prerequisites),
            "inventory": inventory,
        }
    return build_snapshot(
        source,
        destination,
        snapshot_id=snapshot_id,
        patterns=patterns,
        lock_path=lock_path,
        projects=projects,
        unclassified_projects=list(registry.unclassified),
        required=[rel for rel, _kind in REQUIRED_FILES],
    )
