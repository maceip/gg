"""Sign/notarize a final native Armory artifact on its target platform.

Credentials are supplied by the release host (environment/keychain/HSM); this
script never embeds secrets and never mutates the binary after signing.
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
    subprocess.run(["codesign", "--verify", "--strict", "--verbose=2", str(artifact)], check=True)
    if notary_profile:
        archive = artifact.with_suffix(".zip")
        subprocess.run(["ditto", "-c", "-k", "--keepParent", str(artifact), str(archive)], check=True)
        subprocess.run(
            ["xcrun", "notarytool", "submit", str(archive), "--keychain-profile", notary_profile, "--wait"],
            check=True,
        )
        subprocess.run(["xcrun", "stapler", "staple", str(artifact)], check=True)
        archive.unlink(missing_ok=True)


def sign_windows(artifact: Path, signtool_args: list[str]) -> None:
    if not sys.platform.startswith("win"):
        raise SystemExit("Windows signing must run on Windows")
    command = ["signtool", "sign", "/fd", "SHA256", "/tr", "http://timestamp.digicert.com", "/td", "SHA256"]
    command.extend(signtool_args)
    command.append(str(artifact))
    subprocess.run(command, check=True)
    subprocess.run(["signtool", "verify", "/pa", "/all", str(artifact)], check=True)


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("artifact", type=Path)
    parser.add_argument("--macos-identity", default=None)
    parser.add_argument("--notary-profile", default=None)
    parser.add_argument("--signtool-arg", action="append", default=[])
    args = parser.parse_args()
    artifact = args.artifact.resolve()
    if artifact.suffix == ".exe":
        sign_windows(artifact, args.signtool_arg)
    else:
        if not args.macos_identity:
            raise SystemExit("--macos-identity is required on macOS")
        sign_macos(artifact, args.macos_identity, args.notary_profile)
    print(f"signed {artifact}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
