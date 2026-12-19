"""Nuclei runtime is deliberately gated on externally enforced destination policy."""
from __future__ import annotations

from pathlib import Path
import re
from typing import Any
from urllib.parse import urlsplit

from ..errors import ArmoryError

_TEMPLATE_ID_RE = re.compile(r"^[a-z0-9][a-z0-9-]+$")


def _is_windows() -> bool:
    import os

    return os.name == "nt"


def _validate_int_bound(value: Any, name: str, minimum: int, maximum: int) -> int:
    if isinstance(value, bool) or not isinstance(value, int):
        raise ArmoryError(f"{name} must be an integer")
    if not minimum <= value <= maximum:
        raise ArmoryError(f"{name} must be between {minimum} and {maximum}")
    return value


class NucleiWeb:
    def __init__(self, arsenal: Path):
        self.arsenal = arsenal

    def __call__(self, inputs: dict, workspace: Path) -> dict:
        raise ArmoryError(
            "Nuclei adapter declared but runtime/image/template artifacts are not yet reviewed or externally egress-isolated; no scan was attempted."
        )

    @staticmethod
    def command(
        inputs: dict[str, Any],
        executable: str | None = None,
        templates: str | None = None,
    ) -> list[str]:
        if executable is None:
            executable = "nuclei.exe" if _is_windows() else "/opt/nuclei/nuclei"
        if templates is None:
            templates = r"C:\ProgramData\nuclei-templates" if _is_windows() else "/opt/templates"
        if not isinstance(inputs, dict):
            raise ArmoryError("Nuclei inputs must be a JSON object")

        target = inputs.get("target")
        if not isinstance(target, str) or not target.strip() or len(target) > 2048 or target.startswith("-"):
            raise ArmoryError("A valid HTTP(S) target URI is required")
        parsed = urlsplit(target)
        if parsed.scheme.lower() not in {"http", "https"} or not parsed.hostname:
            raise ArmoryError("A valid HTTP(S) target URI is required")

        template_ids = inputs.get("template_ids")
        if not isinstance(template_ids, list) or not template_ids:
            raise ArmoryError("At least one reviewed template ID is required; no implicit template downloads")
        if len(template_ids) > 20:
            raise ArmoryError("At most 20 template IDs may be specified")
        for template_id in template_ids:
            if not isinstance(template_id, str) or not _TEMPLATE_ID_RE.fullmatch(template_id):
                raise ArmoryError(f"Invalid template ID: {template_id!r}")

        max_requests = _validate_int_bound(inputs.get("max_requests", 10), "max_requests", 1, 100)
        timeout = _validate_int_bound(inputs.get("timeout", 60), "timeout", 1, 300)

        args = [
            executable,
            "-u",
            target,
            "-no-interactive",
            "-no-color",
            "-disable-update-check",
            "-no-mhe",
            "-no-httpx",
            "-jsonl",
            "-max-host-error",
            "1",
            "-timeout",
            str(timeout),
            "-rate-limit",
            str(max_requests),
            "-templates",
            templates,
        ]
        for template_id in template_ids:
            args.extend(["-id", template_id])
        # Refuse DNS-rebinding and arbitrary redirects at the scanner policy as well.
        args.append("-follow-redirects=false")
        return args
