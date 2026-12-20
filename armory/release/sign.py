"""Sign/notarize a final native Armory artifact on its target platform.

Accepts either the onedir directory (``dist/armory-mcp``) or a single-file
artifact. For a directory, every Mach-O binary is signed bottom-up on macOS
(hardened runtime), and the launcher ``.exe`` is signed on Windows.

Credentials are supplied by the release host (environment/keychain/HSM); this
script never embeds secrets and never mutates the binary after signing.

Usage:
    python release/sign.py dist/armory-mcp --macos-identity "Developer ID Application: ..." \
        --notary-profile armory-notary
    python release/sign.py dist/armory-mcp/armory-mcp.exe \
        --signtool-arg /sha1 --signtool-arg <SHA1>
    python release/sign.py dist/armory-mcp --verify-only

Without credentials the build is left unsigned and rc=2 is returned so a CI
job can decide whether that is acceptable (unsigned local builds) or fatal
(release builds).
"""
from __future__ import annotations

import argparse
import os
from pathlib import Path
import subprocess
import sys

MACHO_MAGICS = {
    b"\xfe\xed\xfa\xce",  # 32-bit big
    b"\xce\xfa\xed\xfe",  # 32-bit little
    b"\xfe\xed\xfa\xcf",  # 64-bit big
    b"\xcf\xfa\xed\xfe",  # 64-bit little
    b"\xca\xfe\xba\xbe",  # fat big
    b"\xbe\xba\xfe\xca",  # fat little
}


def _is_macho(path: Path) -> bool:
    try:
        with path.open("rb") as handle:
            return handle.read(4) in MACHO_MAGICS
    except OSError:
        return False


def _macos_targets(artifact: Path) -> list[Path]:
    if artifact.is_file():
        return [artifact]
    targets = [p for p in artifact.rglob("*") if p.is_file() and not p.is_symlink() and _is_macho(p)]
    # Nested code first, then the launcher executable.
    targets.sort(key=lambda p: len(p.parts), reverse=True)
    return targets


def _windows_launcher(artifact: Path) -> Path:
    if artifact.is_file():
        return artifact
    for name in ("armory-mcp.exe", "armory-mcp"):
        candidate = artifact / name
        if candidate.is_file():
            return candidate
    raise SystemExit(f"no launcher executable found under {artifact}")


def sign_macos(artifact: Path, identity: str, notary_profile: str | None) -> None:
    if sys.platform != "darwin":
        raise SystemExit("macOS signing must run on macOS")
    targets = _macos_targets(artifact)
    if not targets:
        raise SystemExit(f"no Mach-O binaries found under {artifact}")
    # Ad-hoc signing ("-") has no Team ID, so hardened-runtime library
    # validation would reject the embedded Python framework. Real Developer ID
    # identities share a Team ID and keep hardened runtime.
    adhoc = identity == "-"
    for target in targets:
        command = ["codesign", "--force"]
        if not adhoc:
            command.extend(["--options", "runtime", "--timestamp"])
        command.extend(["--sign", identity, str(target)])
        subprocess.run(command, check=True)
    for target in targets:
        verify_macos(target)
    if notary_profile:
        archive = artifact.with_suffix(".notarize.zip") if artifact.is_dir() else artifact.with_suffix(".zip")
        try:
            subprocess.run(["ditto", "-c", "-k", "--keepParent", str(artifact), str(archive)], check=True)
            subprocess.run(
                ["xcrun", "notarytool", "submit", str(archive), "--keychain-profile", notary_profile, "--wait"],
                check=True,
            )
            if artifact.is_file():
                subprocess.run(["xcrun", "stapler", "staple", str(artifact)], check=True)
                subprocess.run(["xcrun", "stapler", "validate", str(artifact)], check=True)
            # A plain directory archive cannot hold a stapled ticket; the
            # notarization result is recorded by notarytool and the signed
            # binaries remain verifiable with codesign.
        finally:
            archive.unlink(missing_ok=True)


def verify_macos(artifact: Path) -> None:
    if sys.platform != "darwin":
        raise SystemExit("macOS verification must run on macOS")
    targets = _macos_targets(artifact)
    if not targets:
        raise SystemExit(f"no Mach-O binaries found under {artifact}")
    for target in targets:
        subprocess.run(["codesign", "--verify", "--strict", "--verbose=2", str(target)], check=True)
    if artifact.is_file():
        try:
            subprocess.run(["xcrun", "stapler", "validate", str(artifact)], check=True)
        except subprocess.CalledProcessError:
            pass


def sign_windows(artifact: Path, signtool_args: list[str]) -> None:
    if not sys.platform.startswith("win"):
        raise SystemExit("Windows signing must run on Windows")
    if not signtool_args:
        raise SystemExit("--signtool-arg is required (e.g. /sha1 <thumbprint> or /fd <hash>)")
    launcher = _windows_launcher(artifact)
    command = ["signtool", "sign", "/fd", "SHA256", "/tr", "http://timestamp.digicert.com", "/td", "SHA256"]
    command.extend(signtool_args)
    command.append(str(launcher))
    subprocess.run(command, check=True)
    verify_windows(launcher)


def verify_windows(artifact: Path) -> None:
    if not sys.platform.startswith("win"):
        raise SystemExit("Windows verification must run on Windows")
    launcher = _windows_launcher(artifact)
    subprocess.run(["signtool", "verify", "/pa", "/all", str(launcher)], check=True)


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("artifact", type=Path)
    parser.add_argument("--macos-identity", default=None)
    parser.add_argument("--notary-profile", default=None)
    parser.add_argument("--signtool-arg", action="append", default=[])
    parser.add_argument("--verify-only", action="store_true")
    args = parser.parse_args()
    artifact = args.artifact.resolve()
    if not artifact.exists():
        raise SystemExit(f"artifact not found: {artifact}")
    is_windows = artifact.suffix.lower() == ".exe" or (
        artifact.is_dir() and (artifact / "armory-mcp.exe").is_file()
    )

    if args.verify_only:
        if is_windows:
            verify_windows(artifact)
        else:
            verify_macos(artifact)
        print(f"verified {artifact}")
        return 0

    if is_windows:
        if not args.signtool_arg:
            print("unsigned: no --signtool-arg supplied (use --verify-only to check an existing signature)")
            return 2
        sign_windows(artifact, args.signtool_arg)
    else:
        if not args.macos_identity:
            print("unsigned: no --macos-identity supplied (use --verify-only to check an existing signature)")
            return 2
        sign_macos(artifact, args.macos_identity, args.notary_profile)
    print(f"signed {artifact}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
