"""Explicit operator-controlled HTTPS Git source acquisition and commit-pinned verification."""
from __future__ import annotations

import configparser
import os
from pathlib import Path
import re
import shutil
import subprocess
from typing import Any
from urllib.parse import urlsplit

from .errors import ArmoryError
from .storage import Store, now

ALLOWED_GIT_HOSTS: frozenset[str] = frozenset({"github.com", "gitlab.com"})
SAFE_GIT_CONFIG: tuple[str, ...] = (
    "-c",
    "protocol.version=2",
    "-c",
    "protocol.file.allow=never",
    "-c",
    "protocol.ext.allow=never",
    "-c",
    "core.symlinks=false",
)


def _git_env() -> dict[str, str]:
    if os.name == "nt":
        path = os.environ.get("PATH", "")
        env = {
            "PATH": path,
            "GIT_TERMINAL_PROMPT": "0",
        }
        if "USERPROFILE" in os.environ:
            env["USERPROFILE"] = os.environ["USERPROFILE"]
        if "SYSTEMROOT" in os.environ:
            env["SYSTEMROOT"] = os.environ["SYSTEMROOT"]
        return env
    return {
        "PATH": "/usr/bin:/bin:/opt/homebrew/bin",
        "HOME": os.environ.get("HOME", ""),
        "GIT_TERMINAL_PROMPT": "0",
    }


def validate_git_url(url: str, *, allowed_hosts: frozenset[str] = ALLOWED_GIT_HOSTS) -> str:
    if not isinstance(url, str) or not url.strip():
        raise ArmoryError("Use a vetted HTTPS Git URL; embedded credentials are not allowed")
    parsed = urlsplit(url.strip())
    if parsed.scheme != "https" or not parsed.hostname or parsed.username or parsed.password:
        raise ArmoryError("Use a vetted HTTPS Git URL; embedded credentials are not allowed")
    if parsed.hostname.lower() not in allowed_hosts:
        raise ArmoryError(
            f"Disallowed Git host {parsed.hostname!r}; allowed hosts: {', '.join(sorted(allowed_hosts))}"
        )
    return url.strip()


def validate_gitmodules(repo_dir: Path, *, allowed_hosts: frozenset[str] = ALLOWED_GIT_HOSTS) -> None:
    gitmodules = repo_dir / ".gitmodules"
    if not gitmodules.exists():
        return
    if gitmodules.is_symlink() or not gitmodules.is_file():
        raise ArmoryError(".gitmodules must be a regular file, not a symlink")
    parser = configparser.ConfigParser(interpolation=None)
    try:
        parser.read(gitmodules, encoding="utf-8")
    except (OSError, configparser.Error) as exc:
        raise ArmoryError(f"Failed to parse .gitmodules: {exc}") from exc
    for section in parser.sections():
        if parser.has_option(section, "url"):
            sub_url = parser.get(section, "url").strip()
            validate_git_url(sub_url, allowed_hosts=allowed_hosts)


class Sources:
    def __init__(
        self,
        arsenal: Path,
        store: Store,
        *,
        allowed_hosts: frozenset[str] = ALLOWED_GIT_HOSTS,
    ):
        self.arsenal = arsenal.resolve()
        self.store = store
        self.allowed_hosts = allowed_hosts
        self.destination = self.arsenal / "armory" / "sources"

    def add(
        self,
        url: str,
        name: str,
        commit: str,
        *,
        init_submodules: bool = False,
    ) -> dict[str, Any]:
        if not isinstance(name, str) or not re.fullmatch(r"[a-z0-9][a-z0-9-]{1,40}", name):
            raise ArmoryError("Source ID must be lowercase alphanumeric with hyphens (2-41 chars)")
        clean_url = validate_git_url(url, allowed_hosts=self.allowed_hosts)
        if not isinstance(commit, str) or not re.fullmatch(r"[0-9a-f]{40}", commit):
            raise ArmoryError("Require an immutable, reviewed 40-character lowercase hex commit hash")

        self.destination.mkdir(parents=True, exist_ok=True)
        dest = self.destination / name
        if dest.exists() or dest.is_symlink():
            raise ArmoryError("Reviewed source already exists; use an explicit new source version")

        env = _git_env()
        git_safe = ["git", *SAFE_GIT_CONFIG]
        try:
            subprocess.run(
                [*git_safe, "init", "--quiet", str(dest)],
                check=True,
                timeout=30,
                stdin=subprocess.DEVNULL,
                capture_output=True,
                text=True,
                env=env,
            )
            subprocess.run(
                [*git_safe, "-C", str(dest), "remote", "add", "origin", "--", clean_url],
                check=True,
                timeout=30,
                stdin=subprocess.DEVNULL,
                capture_output=True,
                text=True,
                env=env,
            )
            subprocess.run(
                [*git_safe, "-C", str(dest), "fetch", "--depth", "1", "--no-tags", "--filter=blob:none", "origin", commit],
                check=True,
                timeout=120,
                stdin=subprocess.DEVNULL,
                capture_output=True,
                text=True,
                env=env,
            )
            subprocess.run(
                [*git_safe, "-C", str(dest), "checkout", "--detach", commit],
                check=True,
                timeout=60,
                stdin=subprocess.DEVNULL,
                capture_output=True,
                text=True,
                env=env,
            )
            actual = subprocess.check_output(
                [*git_safe, "-C", str(dest), "rev-parse", "HEAD"],
                timeout=30,
                stdin=subprocess.DEVNULL,
                stderr=subprocess.PIPE,
                text=True,
                env=env,
            ).strip()
            if actual != commit:
                raise ArmoryError(f"Fetched commit mismatch: expected {commit}, got {actual}")

            if init_submodules:
                validate_gitmodules(dest, allowed_hosts=self.allowed_hosts)
                subprocess.run(
                    [*git_safe, "-C", str(dest), "submodule", "update", "--init", "--depth", "1"],
                    check=True,
                    timeout=120,
                    stdin=subprocess.DEVNULL,
                    capture_output=True,
                    text=True,
                    env=env,
                )

            license_present = any(
                not p.is_symlink() and p.is_file() and p.name.lower().startswith(("license", "copying"))
                for p in dest.iterdir()
            )
            status = "review_required" if license_present else "missing_license"
            with self.store.lock:
                self.store.db.execute(
                    "INSERT INTO acquisitions VALUES(?,?,?,?,?,?)",
                    (name, clean_url, commit, str(dest), status, now()),
                )
                self.store.db.commit()
            self.store.audit("operator", "source.acquired", {"id": name, "url": clean_url, "commit": commit, "status": status})
            return {
                "id": name,
                "url": clean_url,
                "commit": commit,
                "path": str(dest),
                "license_present": license_present,
                "status": status,
                "submodules_initialized": init_submodules,
            }
        except ArmoryError:
            shutil.rmtree(dest, ignore_errors=True)
            raise
        except (subprocess.SubprocessError, OSError) as exc:
            shutil.rmtree(dest, ignore_errors=True)
            raise ArmoryError(f"Source acquisition failed: {type(exc).__name__}") from exc

    def verify(self, name: str) -> dict[str, Any]:
        with self.store.lock:
            row = self.store.db.execute(
                "SELECT url, revision, path FROM acquisitions WHERE id=?",
                (name,),
            ).fetchone()
        if not row:
            raise ArmoryError("Source is not registered")
        url, expected_commit, path_str = row
        dest = Path(path_str)
        if not dest.is_dir() or dest.is_symlink():
            return {
                "id": name,
                "url": url,
                "commit": None,
                "expected_commit": expected_commit,
                "commit_matches": False,
                "clean": False,
                "pinned_source_present": False,
            }
        env = _git_env()
        git_safe = ["git", *SAFE_GIT_CONFIG, "-C", str(dest)]
        try:
            actual = subprocess.check_output(
                [*git_safe, "rev-parse", "HEAD"],
                timeout=30,
                stdin=subprocess.DEVNULL,
                stderr=subprocess.PIPE,
                text=True,
                env=env,
            ).strip()
            dirty = subprocess.check_output(
                [*git_safe, "status", "--porcelain"],
                timeout=30,
                stdin=subprocess.DEVNULL,
                stderr=subprocess.PIPE,
                text=True,
                env=env,
            ).strip()
        except (subprocess.SubprocessError, OSError) as exc:
            raise ArmoryError(f"Source verification failed for {name!r}: {type(exc).__name__}") from exc

        return {
            "id": name,
            "url": url,
            "commit": actual,
            "expected_commit": expected_commit,
            "commit_matches": actual == expected_commit,
            "clean": not dirty,
            "pinned_source_present": True,
        }

    def list(self) -> list[dict[str, Any]]:
        return self.store.list_acquisitions()
