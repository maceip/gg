"""Read-only universal project introspection and offline Nuclei argv planning adapters."""
from __future__ import annotations

import json
from pathlib import Path
import shutil
import sys
import tomllib
from typing import TYPE_CHECKING, Any

from ..errors import ArmoryError
from .nuclei import NucleiWeb

if TYPE_CHECKING:
    from ..registry import Registry

BUILD_MARKERS: tuple[str, ...] = (
    "pyproject.toml",
    "setup.py",
    "requirements.txt",
    "Pipfile",
    "go.mod",
    "package.json",
    "Cargo.toml",
    "Makefile",
    "makefile",
    "CMakeLists.txt",
    "Snake.sh",
)


class ArsenalProjectInspector:
    """Pure-Python read-only structural and runtime readiness inspection of any registered project."""

    def __init__(self, arsenal: Path, registry: Registry | None = None):
        self.arsenal = arsenal.resolve()
        self._registry = registry

    def _get_registry(self) -> Registry:
        if self._registry is not None:
            return self._registry
        from ..registry import Registry

        self._registry = Registry(self.arsenal)
        return self._registry

    @staticmethod
    def _parse_cli_scripts(project_dir: Path) -> dict[str, Any]:
        scripts: dict[str, Any] = {}
        pyproject = project_dir / "pyproject.toml"
        if pyproject.is_file() and not pyproject.is_symlink():
            try:
                data = tomllib.loads(pyproject.read_text(encoding="utf-8", errors="replace"))
                proj_scripts = data.get("project", {}).get("scripts")
                if isinstance(proj_scripts, dict) and proj_scripts:
                    scripts["python_console_scripts"] = dict(proj_scripts)
                poetry_scripts = data.get("tool", {}).get("poetry", {}).get("scripts")
                if isinstance(poetry_scripts, dict) and poetry_scripts:
                    scripts["poetry_scripts"] = dict(poetry_scripts)
            except (OSError, tomllib.TOMLDecodeError):
                pass

        pkg_json = project_dir / "package.json"
        if pkg_json.is_file() and not pkg_json.is_symlink():
            try:
                data = json.loads(pkg_json.read_text(encoding="utf-8", errors="replace"))
                if isinstance(data, dict):
                    if isinstance(data.get("bin"), (str, dict)):
                        scripts["node_bin"] = data["bin"]
                    if isinstance(data.get("scripts"), dict) and data["scripts"]:
                        scripts["npm_scripts"] = sorted(data["scripts"].keys())[:25]
            except (OSError, json.JSONDecodeError):
                pass

        go_mod = project_dir / "go.mod"
        if go_mod.is_file() and not go_mod.is_symlink():
            try:
                for line in go_mod.read_text(encoding="utf-8", errors="replace").splitlines():
                    stripped = line.strip()
                    if stripped.startswith("module "):
                        scripts["go_module"] = stripped.split(None, 1)[1].strip()
                        break
            except OSError:
                pass
        return scripts

    def __call__(self, inputs: dict[str, Any], workspace: Path) -> dict[str, Any]:
        if not isinstance(inputs, dict):
            raise ArmoryError("arsenal.inspect_project inputs must be a JSON object")
        project_id = inputs.get("project")
        if not isinstance(project_id, str) or not project_id.strip():
            raise ArmoryError("project must be a non-empty string")

        registry = self._get_registry()
        project = registry.project(project_id)
        project_meta = project.model_dump(mode="json", exclude={"path"})

        inspection: dict[str, Any] = {
            "project": project_meta,
            "license_files": [],
            "build_markers": [],
            "docker_files": [],
            "cli_scripts": {},
            "top_level_entries": [],
            "effect": "Read-only local metadata and filesystem inspection; zero subprocesses or repository code executed.",
        }

        snapshot_inventory = registry.inventory_for(project.id)
        if isinstance(snapshot_inventory, dict):
            for field in ("license_files", "build_markers", "docker_files", "cli_scripts", "top_level_entries"):
                if field in snapshot_inventory:
                    inspection[field] = snapshot_inventory[field]
            inspection["source"] = "immutable corpus snapshot inventory"
            return inspection

        project_dir = self.arsenal / project.id
        if project.present_on_disk and project_dir.is_dir() and not project_dir.is_symlink():
            entries = sorted(
                (p for p in project_dir.iterdir() if not p.is_symlink() and not p.name.startswith(".")),
                key=lambda p: p.name,
            )
            inspection["top_level_entries"] = [
                f"{p.name}/" if p.is_dir() else p.name for p in entries[:60]
            ]
            inspection["license_files"] = [
                p.name
                for p in entries
                if p.is_file() and p.name.lower().startswith(("license", "copying"))
            ]
            entry_names = {p.name for p in entries if p.is_file()}
            inspection["build_markers"] = [m for m in BUILD_MARKERS if m in entry_names]
            inspection["docker_files"] = [
                p.name
                for p in entries
                if p.is_file()
                and (
                    p.name.lower().startswith("dockerfile")
                    or "compose" in p.name.lower()
                    and p.suffix.lower() in {".yml", ".yaml"}
                )
            ]
            inspection["cli_scripts"] = self._parse_cli_scripts(project_dir)

        return inspection


class NucleiPlanAdapter:
    """Build a deterministic bounded Nuclei argv plan offline without contacting any target."""

    def __init__(self, arsenal: Path):
        self.arsenal = arsenal.resolve()

    def __call__(self, inputs: dict[str, Any], workspace: Path) -> dict[str, Any]:
        argv = NucleiWeb.command(inputs)
        binary_path = shutil.which("nuclei")
        import os

        return {
            "argv": argv,
            "target": inputs["target"],
            "template_count": len(inputs["template_ids"]),
            "platform": "windows" if os.name == "nt" else "macos" if sys.platform == "darwin" else "posix",
            "readiness": {
                "nuclei_binary_on_path": binary_path is not None,
                "nuclei_binary_path": binary_path,
                "egress_isolation_provisioned": False,
                "network_execution_enabled": False,
            },
            "effect": "Offline bounded argv planning only; no target was contacted and no scanner process was spawned.",
        }
