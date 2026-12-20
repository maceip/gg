"""Package a PyInstaller onedir artifact into one deterministic archive.

The onedir layout is a directory: the launcher executable plus ``_internal``.
This script turns that directory into the single file that is distributed and
signed (macOS: ``.tar.gz``; Windows: ``.zip``) while preserving executable
permissions and symlinks, and can extract it again for verification.

Usage:
    python release/package.py dist/armory-mcp --platform macos --arch arm64 --out dist/
    python release/package.py extract dist/armory-mcp-macos-arm64.tar.gz --out /tmp/x
"""
from __future__ import annotations

import argparse
import gzip
import io
import os
from pathlib import Path
import shutil
import stat
import tarfile
import tempfile
import zipfile

EXECUTABLE_NAMES = ("armory-mcp.exe", "armory-mcp")


def find_executable(root: Path) -> Path:
    """Locate the launcher inside an onedir tree (or accept the launcher itself)."""
    if root.is_file():
        return root
    for name in EXECUTABLE_NAMES:
        candidate = root / name
        if candidate.is_file():
            return candidate
    raise SystemExit(f"no armory-mcp launcher found under {root}")


def _archive_name(platform: str, arch: str) -> str:
    suffix = ".tar.gz" if platform == "macos" else ".zip"
    return f"armory-mcp-{platform}-{arch}{suffix}"


def archive(artifact_dir: Path, out_dir: Path, *, platform: str, arch: str) -> Path:
    """Write one deterministic archive of the onedir directory."""
    artifact_dir = artifact_dir.resolve()
    if not artifact_dir.is_dir():
        raise SystemExit(f"not a directory: {artifact_dir}")
    find_executable(artifact_dir)  # validates the layout
    out_dir.mkdir(parents=True, exist_ok=True)
    target = out_dir / _archive_name(platform, arch)
    if target.exists():
        target.unlink()
    root_name = artifact_dir.name
    paths = sorted(artifact_dir.rglob("*"), key=lambda p: p.relative_to(artifact_dir).as_posix())

    if platform == "macos":
        with target.open("wb") as raw:
            with gzip.GzipFile(filename="", mode="wb", fileobj=raw, mtime=0) as gz:
                with tarfile.open(fileobj=gz, mode="w", format=tarfile.PAX_FORMAT) as tf:
                    for path in paths:
                        rel = f"{root_name}/{path.relative_to(artifact_dir).as_posix()}"
                        info = tarfile.TarInfo(name=rel)
                        info.mtime = 0
                        info.uid = info.gid = 0
                        info.uname = info.gname = ""
                        if path.is_symlink():
                            info.type = tarfile.SYMTYPE
                            info.linkname = os.readlink(path)
                            info.mode = 0o777
                            tf.addfile(info)
                        elif path.is_dir():
                            info.type = tarfile.DIRTYPE
                            info.mode = stat.S_IMODE(path.stat().st_mode) | 0o700
                            tf.addfile(info)
                        elif path.is_file():
                            data = path.read_bytes()
                            info.type = tarfile.REGTYPE
                            info.mode = stat.S_IMODE(path.stat().st_mode)
                            info.size = len(data)
                            tf.addfile(info, io.BytesIO(data))
    else:
        with zipfile.ZipFile(target, "w", compression=zipfile.ZIP_DEFLATED, compresslevel=9) as zf:
            for path in paths:
                rel = f"{root_name}/{path.relative_to(artifact_dir).as_posix()}"
                st = path.lstat()
                info = zipfile.ZipInfo(rel, date_time=(1980, 1, 1, 0, 0, 0))
                info.create_system = 3  # unix, so external_attr carries the mode
                if path.is_symlink():
                    info.external_attr = (stat.S_IFLNK | 0o777) << 16
                    zf.writestr(info, os.readlink(path))
                elif path.is_dir():
                    info.external_attr = (stat.S_IFDIR | (stat.S_IMODE(st.st_mode) | 0o700)) << 16
                    zf.writestr(info, b"")
                elif path.is_file():
                    info.external_attr = (stat.S_IFREG | stat.S_IMODE(st.st_mode)) << 16
                    info.compress_type = zipfile.ZIP_DEFLATED
                    zf.writestr(info, path.read_bytes())
    return target


def _safe_relative(name: str) -> Path:
    normalized = name.replace("\\", "/")
    parts = Path(normalized).parts
    if not normalized or normalized.startswith("/") or ".." in parts:
        raise SystemExit(f"unsafe archive path: {name!r}")
    return Path(*parts)


def _check_link_target(member: Path, linkname: str) -> None:
    # Relative symlink targets must stay inside the extracted root.
    import posixpath

    if linkname.startswith("/") or not linkname:
        raise SystemExit(f"unsafe absolute symlink in archive: {member} -> {linkname}")
    joined = posixpath.normpath(posixpath.join(member.parent.as_posix(), linkname))
    if joined == ".." or joined.startswith("../"):
        raise SystemExit(f"unsafe symlink in archive: {member} -> {linkname}")


def extract(archive_path: Path, destination: Path) -> Path:
    """Extract an archive produced by ``archive()``; return the launcher path."""
    destination.mkdir(parents=True, exist_ok=True)
    if archive_path.name.endswith(".tar.gz"):
        with tarfile.open(archive_path, "r:gz") as tf:
            members = tf.getmembers()
            for member in members:
                rel = _safe_relative(member.name)
                target = destination / rel
                if member.issym():
                    _check_link_target(rel, member.linkname)
                    target.parent.mkdir(parents=True, exist_ok=True)
                    if target.exists() or target.is_symlink():
                        target.unlink()
                    os.symlink(member.linkname, target)
                elif member.isdir():
                    target.mkdir(parents=True, exist_ok=True)
                    os.chmod(target, member.mode & 0o777)
                elif member.isfile():
                    target.parent.mkdir(parents=True, exist_ok=True)
                    source = tf.extractfile(member)
                    assert source is not None
                    with target.open("wb") as handle:
                        shutil.copyfileobj(source, handle)
                    os.chmod(target, member.mode & 0o777)
                else:
                    raise SystemExit(f"unsupported archive member type: {member.name}")
    else:
        with zipfile.ZipFile(archive_path) as zf:
            for info in zf.infolist():
                rel = _safe_relative(info.filename)
                target = destination / rel
                mode = (info.external_attr >> 16) & 0xFFFF
                file_type = stat.S_IFMT(mode)
                if file_type == stat.S_IFLNK:
                    linkname = zf.read(info).decode("utf-8")
                    _check_link_target(rel, linkname)
                    target.parent.mkdir(parents=True, exist_ok=True)
                    if target.exists() or target.is_symlink():
                        target.unlink()
                    os.symlink(linkname, target)
                elif info.is_dir() or file_type == stat.S_IFDIR:
                    target.mkdir(parents=True, exist_ok=True)
                else:
                    target.parent.mkdir(parents=True, exist_ok=True)
                    target.write_bytes(zf.read(info))
                    os.chmod(target, (mode & 0o777) or 0o644)
    roots = {p.name for p in destination.iterdir() if p.is_dir()}
    for candidate in sorted(roots):
        try:
            return find_executable(destination / candidate)
        except SystemExit:
            continue
    try:
        return find_executable(destination)
    except SystemExit:
        raise SystemExit(f"no launcher found after extracting {archive_path}")


def main() -> int:
    parser = argparse.ArgumentParser()
    sub = parser.add_subparsers(dest="command", required=True)
    pack = sub.add_parser("archive", help="package an onedir tree into one archive")
    pack.add_argument("artifact_dir", type=Path)
    pack.add_argument("--platform", choices=("macos", "windows"), required=True)
    pack.add_argument("--arch", required=True)
    pack.add_argument("--out", type=Path, required=True)
    unpack = sub.add_parser("extract", help="extract an archive for verification")
    unpack.add_argument("archive", type=Path)
    unpack.add_argument("--out", type=Path, required=True)
    args = parser.parse_args()

    if args.command == "archive":
        target = archive(args.artifact_dir.resolve(), args.out.resolve(), platform=args.platform, arch=args.arch)
        print(target)
        return 0
    launcher = extract(args.archive.resolve(), args.out.resolve())
    print(launcher)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
