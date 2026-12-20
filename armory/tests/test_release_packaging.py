"""Release packaging unit tests: deterministic archive, safe extraction, layout."""
from __future__ import annotations

import importlib.util
from pathlib import Path

import pytest


def _load_release_module(name: str):
    path = Path(__file__).resolve().parents[1] / "release" / f"{name}.py"
    spec = importlib.util.spec_from_file_location(f"armory_release_{name}", path)
    assert spec is not None and spec.loader is not None
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


package = _load_release_module("package")
build = _load_release_module("build")


def _fake_onedir(root: Path) -> Path:
    tree = root / "armory-mcp"
    internal = tree / "_internal"
    internal.mkdir(parents=True)
    launcher = tree / "armory-mcp"
    launcher.write_text("#!/bin/sh\necho armory\n", encoding="utf-8")
    launcher.chmod(0o755)
    (internal / "data.txt").write_text("payload", encoding="utf-8")
    (internal / "link").symlink_to("data.txt")
    return tree


def test_archive_is_deterministic_and_round_trips(tmp_path: Path):
    tree = _fake_onedir(tmp_path / "a")
    out = tmp_path / "out"
    first = package.archive(tree, out, platform="macos", arch="arm64")
    second = package.archive(tree, out / "again", platform="macos", arch="arm64")
    assert first.name == "armory-mcp-macos-arm64.tar.gz"
    assert first.read_bytes() == second.read_bytes()

    extracted = tmp_path / "extracted"
    launcher = package.extract(first, extracted)
    assert launcher.name == "armory-mcp"
    assert launcher.stat().st_mode & 0o111, "executable bit must survive the archive"
    assert (launcher.parent / "_internal" / "data.txt").read_text(encoding="utf-8") == "payload"
    assert (launcher.parent / "_internal" / "link").is_symlink()


def test_zip_round_trip_windows(tmp_path: Path):
    tree = _fake_onedir(tmp_path / "b")
    # A windows tree has armory-mcp.exe as launcher.
    (tree / "armory-mcp").rename(tree / "armory-mcp.exe")
    target = package.archive(tree, tmp_path / "out", platform="windows", arch="x64")
    assert target.name == "armory-mcp-windows-x64.zip"
    launcher = package.extract(target, tmp_path / "extracted")
    assert launcher.name == "armory-mcp.exe"


def test_archive_rejects_unsafe_symlink_on_extract(tmp_path: Path):
    import io
    import tarfile

    bad = tmp_path / "bad.tar.gz"
    with tarfile.open(bad, "w:gz") as tf:
        info = tarfile.TarInfo("armory-mcp/escape")
        info.type = tarfile.SYMTYPE
        info.linkname = "../../etc/passwd"
        tf.addfile(info)
    with pytest.raises(SystemExit, match="unsafe symlink"):
        package.extract(bad, tmp_path / "out")


def test_build_default_mode_is_onedir():
    import inspect

    sig = inspect.signature(build.build)
    assert sig.parameters["mode"].default == "onedir"