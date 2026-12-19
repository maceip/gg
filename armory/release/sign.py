"""Sign/notarize a final native Armory artifact on its target platform.

Credentials are supplied by the release host (environment/keychain/HSM); this
script never embeds secrets and never mutates the binary after signing.

Usage:
    # macOS, with Developer ID + notarization profile already in the keychain:
    python release/sign.py dist/armory-mcp --macos-identity "Developer ID Application: ..." \
        --notary-profile armory-notary

    # Windows, with signtool /sha1 <thumbprint> /d Armory or Azure Trusted Signing hook:
    python release/sign.py dist/armory-mcp.exe --signtool-arg /sha1 --signtool-arg <SHA1>

    # Verify an already-signed artifact without touching it:
    python release/sign.py dist/armory-mcp --verify-only

Without credentials the build is left unsigned and rc=2 is returned so a CI
job can decide whether that is acceptable (unsigned local builds) or fatal
(release builds).
"""
from __future__ import annotations

import argparse
from pathlib import Path
import subprocess
import sys


def sign_macos(artifact: Path, identity: str, notary_profile: str | None) -> None:
    if sys.platform != "darwin":
        raise SystemExit("macOS signing must run on macOS")
    subprocess.run(
        [
            "codesign",
            "--force",
            "--options",
            "runtime",
            "--timestamp",
            "--sign",
            identity,
            str(artifact),
        ],
        check=True,
    )
    verify_macos(artifact)
    if notary_profile:
        archive = artifact.with_suffix(".zip")
        try:
            subprocess.run(["ditto", "-c", "-k", "--keepParent", str(artifact), str(archive)], check=True)
            subprocess.run(
                ["xcrun", "notarytool", "submit", str(archive), "--keychain-profile", notary_profile, "--wait"],
                check=True,
            )
            subprocess.run(["xcrun", "stapler", "staple", str(artifact)], check=True)
            subprocess.run(["xcrun", "stapler", "validate", str(artifact)], check=True)
        finally:
            archive.unlink(missing_ok=True)


def verify_macos(artifact: Path) -> None:
    if sys.platform != "darwin":
        raise SystemExit("macOS verification must run on macOS")
    subprocess.run(["codesign", "--verify", "--strict", "--verbose=2", str(artifact)], check=True)
    try:
        subprocess.run(["xcrun", "stapler", "validate", str(artifact)], check=True)
    except subprocess.CalledProcessError:
        # Stapled ticket is only present after notarization; codesign
        # verification above is still the authoritative signature check.
        pass


def sign_windows(artifact: Path, signtool_args: list[str]) -> None:
    if not sys.platform.startswith("win"):
        raise SystemExit("Windows signing must run on Windows")
    if not signtool_args:
        raise SystemExit("--signtool-arg is required (e.g. /sha1 <thumbprint> or /fd <hash>)")
    command = ["signtool", "sign", "/fd", "SHA256", "/tr", "http://timestamp.digicert.com", "/td", "SHA256"]
    command.extend(signtool_args)
    command.append(str(artifact))
    subprocess.run(command, check=True)
    verify_windows(artifact)


def verify_windows(artifact: Path) -> None:
    if not sys.platform.startswith("win"):
        raise SystemExit("Windows verification must run on Windows")
    subprocess.run(["signtool", "verify", "/pa", "/all", str(artifact)], check=True)


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("artifact", type=Path)
    parser.add_argument("--macos-identity", default=None)
    parser.add_argument("--notary-profile", default=None)
    parser.add_argument("--signtool-arg", action="append", default=[])
    parser.add_argument("--verify-only", action="store_true")
    args = parser.parse_args()
    artifact = args.artifact.resolve()
    if not artifact.is_file():
        raise SystemExit(f"artifact not found: {artifact}")
    is_windows = artifact.suffix.lower() == ".exe"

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
