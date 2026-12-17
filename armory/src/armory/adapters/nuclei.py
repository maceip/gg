"""Nuclei runtime is deliberately gated on externally enforced destination policy."""
from __future__ import annotations
from pathlib import Path
from ..errors import ArmoryError


class NucleiWeb:
    def __init__(self, arsenal: Path):
        self.arsenal=arsenal

    def __call__(self, inputs: dict, workspace: Path) -> dict:
        raise ArmoryError("Nuclei adapter declared but runtime/image/template artifacts are not yet reviewed or externally egress-isolated; no scan was attempted.")

    @staticmethod
    def command(inputs: dict, executable: str = "/opt/nuclei/nuclei", templates: str = "/opt/templates") -> list[str]:
        if not inputs["template_ids"]:
            raise ArmoryError("At least one reviewed template ID is required; no implicit template downloads")
        args=[executable,"-u",inputs["target"],"-no-interactive","-no-color","-disable-update-check",
              "-no-mhe","-no-httpx","-jsonl","-max-host-error","1","-timeout","5",
              "-rate-limit",str(inputs["max_requests"])]
        for template_id in inputs["template_ids"]:
            args.extend(["-id",template_id,"-templates",templates])
        # Refuse DNS-rebinding and arbitrary redirects at the scanner policy as well.
        args.extend(["-follow-redirects=false"])
        return args
