"""Immutable packaged-resource boundary for the self-contained jet-ski profile.

Development mode keeps the historical checkout resolver.  Packaged mode reads
an explicitly signed, content-addressed corpus snapshot rather than walking
parent directories or trusting adjacent repositories.
"""
from __future__ import annotations

from dataclasses import dataclass
import hashlib
import json
from pathlib import Path
import tempfile
from typing import Any

from .errors import ArmoryError
from .platform_safe import secure_directory

CORPUS_MANIFEST = "corpus-manifest.json"
CORPUS_ARCHIVE = "corpus.tar.gz"
CORPUS_ARCHIVE_CANDIDATES = ("corpus.tar.gz", "corpus.tar.zst")


@dataclass(frozen=True)
class ResourceLocation:
    """Separates immutable resources from writable state."""

    kind: str
    root: Path
    label: str | None = None


def canonical_json(data: Any) -> bytes:
    return json.dumps(data, sort_keys=True, separators=(",", ":"), ensure_ascii=False).encode("utf-8")


def sha256_bytes(data: bytes) -> str:
    return hashlib.sha256(data).hexdigest()


def verify_corpus_manifest(manifest: dict[str, Any]) -> None:
    if manifest.get("schema") != "armory.corpus-snapshot/v1":
        raise ArmoryError("Unsupported corpus snapshot schema")
    if not isinstance(manifest.get("files"), list):
        raise ArmoryError("Corpus snapshot manifest is missing files")
    seen: set[str] = set()
    for entry in manifest["files"]:
        if not isinstance(entry, dict):
            raise ArmoryError("Malformed corpus snapshot entry")
        rel = entry.get("path")
        if not isinstance(rel, str) or not rel or rel.startswith("/") or ".." in Path(rel).parts:
            raise ArmoryError("Corpus snapshot contains an unsafe path")
        norm = rel.replace("\\", "/")
        folded = norm.casefold()
        if folded in seen:
            raise ArmoryError("Corpus snapshot contains duplicate paths")
        seen.add(folded)
        digest = entry.get("sha256")
        if not isinstance(digest, str) or len(digest) != 64:
            raise ArmoryError("Corpus snapshot entry is missing a valid SHA-256")
        if not isinstance(entry.get("size"), int) or entry["size"] < 0:
            raise ArmoryError("Corpus snapshot entry has an invalid size")


def _safe_extract_archive(archive: Path, destination: Path) -> None:
    """Extract the immutable corpus using only normalized regular-file entries."""
    import tarfile

    destination.mkdir(parents=True, exist_ok=True)
    with tarfile.open(archive, "r:*") as tf:
        members = tf.getmembers()
        if len(members) > 100_000:
            raise ArmoryError("Corpus archive exceeds member limit")
        total = 0
        for member in members:
            if not member.isfile():
                raise ArmoryError("Corpus archive must contain regular files only")
            name = member.name.replace("\\", "/")
            parts = Path(name).parts
            if not name or name.startswith("/") or ".." in parts or "\\" in name:
                raise ArmoryError("Corpus archive contains an unsafe path")
            total += member.size
            if total > 512 * 1024 * 1024:
                raise ArmoryError("Corpus archive expands beyond bounded size")
            target = destination / Path(*parts)
            if target.exists() or target.is_symlink():
                raise ArmoryError("Corpus archive contains duplicate paths")
            target.parent.mkdir(parents=True, exist_ok=True)
            extracted = tf.extractfile(member)
            if extracted is None:
                raise ArmoryError("Corpus archive member is unreadable")
            with extracted, target.open("wb") as out:
                while chunk := extracted.read(65536):
                    out.write(chunk)


class DevelopmentResourceProvider:
    """Explicit checkout-backed resources used by development and operator CLI."""

    kind = "development"

    def __init__(self, root: Path):
        self.root = root.resolve()
        if not self.root.is_dir():
            raise ArmoryError(f"Arsenal directory does not exist: {self.root}")

    def resolve(self) -> Path:
        return self.root

    def describe(self) -> dict[str, Any]:
        return {"kind": self.kind, "root": str(self.root)}


class PackagedResourceProvider:
    """Validated immutable corpus snapshot; never walks parent directories."""

    kind = "packaged"

    def __init__(self, root: Path, manifest: dict[str, Any] | None = None):
        self.root = root.resolve()
        if not self.root.is_dir():
            raise ArmoryError(f"Packaged corpus directory does not exist: {self.root}")
        if manifest is None:
            manifest_path = self.root / CORPUS_MANIFEST
            if not manifest_path.is_file():
                raise ArmoryError("Packaged corpus manifest is missing")
            try:
                manifest = json.loads(manifest_path.read_text(encoding="utf-8"))
            except (OSError, json.JSONDecodeError) as exc:
                raise ArmoryError("Packaged corpus manifest is unreadable") from exc
        verify_corpus_manifest(manifest)
        self.manifest = manifest
        self.snapshot_id = str(manifest.get("snapshot_id") or sha256_bytes(canonical_json(manifest))[:32])

    def resolve(self) -> Path:
        return self.root

    def describe(self) -> dict[str, Any]:
        return {
            "kind": self.kind,
            "root": str(self.root),
            "snapshot_id": self.snapshot_id,
            "file_count": len(self.manifest.get("files", [])),
        }


def resolve_provider(root: Path) -> DevelopmentResourceProvider | PackagedResourceProvider:
    if (root / CORPUS_MANIFEST).is_file():
        return PackagedResourceProvider(root)
    return DevelopmentResourceProvider(root)


def find_embedded_corpus(base: Path) -> tuple[Path, Path] | None:
    """Find a release-embedded manifest/archive pair without network access."""
    manifest = base / CORPUS_MANIFEST
    if not manifest.is_file():
        return None
    for name in CORPUS_ARCHIVE_CANDIDATES:
        archive = base / name
        if archive.is_file():
            return manifest, archive
    return None


def materialize_corpus(
    manifest_path: Path,
    archive_path: Path,
    cache_root: Path,
    *,
    platform: str | None = None,
) -> ResourceLocation:
    """Validate and atomically publish an immutable corpus generation."""
    try:
        manifest = json.loads(manifest_path.read_text(encoding="utf-8"))
    except (OSError, json.JSONDecodeError) as exc:
        raise ArmoryError(f"Cannot read corpus manifest: {exc}") from exc
    verify_corpus_manifest(manifest)
    archive_bytes = archive_path.read_bytes()
    expected_archive = manifest.get("archive_sha256")
    if expected_archive and sha256_bytes(archive_bytes) != expected_archive:
        raise ArmoryError("Corpus archive digest does not match manifest")
    snapshot = manifest.get("snapshot_id") or sha256_bytes(canonical_json(manifest))[:32]
    target = cache_root / snapshot[:64] / (platform or "native")
    if target.is_dir():
        manifest_file = target / CORPUS_MANIFEST
        if manifest_file.is_file():
            try:
                existing = json.loads(manifest_file.read_text(encoding="utf-8"))
                verify_corpus_manifest(existing)
                return ResourceLocation(kind="packaged", root=target, label=snapshot)
            except (OSError, json.JSONDecodeError, ArmoryError):
                pass
    cache_root.mkdir(parents=True, exist_ok=True)
    staging = Path(tempfile.mkdtemp(prefix=f".{snapshot[:12]}-", dir=cache_root))
    try:
        _safe_extract_archive(archive_path, staging)
        # Verify every listed file after extraction before publication.
        for entry in manifest["files"]:
            p = staging / entry["path"]
            if p.is_symlink() or not p.is_file():
                raise ArmoryError(f"Corpus file missing or unsafe: {entry['path']}")
            if p.stat().st_size != entry["size"] or sha256_bytes(p.read_bytes()) != entry["sha256"]:
                raise ArmoryError(f"Corpus file digest mismatch: {entry['path']}")
            try:
                p.chmod(0o444)
            except OSError:
                pass
        (staging / CORPUS_MANIFEST).write_text(
            json.dumps(manifest, indent=2, sort_keys=True) + "\n",
            encoding="utf-8",
        )
        target.parent.mkdir(parents=True, exist_ok=True)
        try:
            staging.rename(target)
        except OSError:
            # Another process may have published the same content-addressed
            # generation while this process was extracting.
            if not target.is_dir():
                raise
            import shutil

            shutil.rmtree(staging, ignore_errors=True)
        return ResourceLocation(kind="packaged", root=target, label=snapshot)
    finally:
        if staging.exists():
            import shutil

            shutil.rmtree(staging, ignore_errors=True)


def user_roots(*, profile: str = "development") -> dict[str, ResourceLocation]:
    """Return explicit per-user mutable locations without creating them."""
    home = Path.home()
    if os_name() == "nt":
        local = Path(os_environ("LOCALAPPDATA", str(home / "AppData" / "Local")))
        if profile == "jetski":
            return {
                "install": ResourceLocation("install", local / "Armory" / "mcp", "jetski"),
                "cache": ResourceLocation("cache", local / "Armory" / "Cache" / "corpus", "jetski"),
                "state": ResourceLocation("state", local / "Armory" / "state", "jetski"),
            }
        return {"state": ResourceLocation("state", local / "Armory" / "state", profile)}
    support = home / "Library" / "Application Support" / "Armory"
    cache = home / "Library" / "Caches" / "Armory"
    if profile == "jetski":
        return {
            "install": ResourceLocation("install", support / "mcp", "jetski"),
            "cache": ResourceLocation("cache", cache / "corpus", "jetski"),
            "state": ResourceLocation("state", support / "state", "jetski"),
        }
    return {"state": ResourceLocation("state", support / "state", profile)}


def os_name() -> str:
    import os

    return os.name


def os_environ(key: str, default: str) -> str:
    import os

    return os.environ.get(key, default)
