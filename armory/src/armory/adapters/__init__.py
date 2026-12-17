"""Extensible adapter registry. All execution uses immutable argv arrays; never shell evaluation."""
from __future__ import annotations

from pathlib import Path
from typing import Any, Callable

from ..errors import ArmoryError
from .nuclei import NucleiWeb
from .offline import ArgusManifestValidator, LocalSignatureSearch

AdapterCallable = Callable[[dict[str, Any], Path], dict[str, Any]]


class AdapterRegistry:
    """Extensible registry mapping capability adapter IDs to reviewed callables."""

    def __init__(self) -> None:
        self._adapters: dict[str, AdapterCallable] = {}

    def register(self, adapter_id: str, adapter: AdapterCallable) -> None:
        if not adapter_id or not isinstance(adapter_id, str):
            raise ArmoryError("Adapter ID must be a non-empty string")
        self._adapters[adapter_id] = adapter

    def get(self, adapter_id: str) -> AdapterCallable:
        try:
            return self._adapters[adapter_id]
        except KeyError as exc:
            raise ArmoryError(f"Unregistered adapter: {adapter_id}") from exc

    def __contains__(self, adapter_id: str) -> bool:
        return adapter_id in self._adapters

    def __getitem__(self, adapter_id: str) -> AdapterCallable:
        return self.get(adapter_id)

    def keys(self) -> list[str]:
        return sorted(self._adapters)


def build_default_adapters(arsenal: Path) -> AdapterRegistry:
    registry = AdapterRegistry()
    registry.register("offline_manifest", ArgusManifestValidator(arsenal))
    registry.register("local_signatures", LocalSignatureSearch(arsenal))
    registry.register("nuclei_web", NucleiWeb(arsenal))
    return registry


__all__ = [
    "AdapterCallable",
    "AdapterRegistry",
    "ArgusManifestValidator",
    "LocalSignatureSearch",
    "NucleiWeb",
    "build_default_adapters",
]
