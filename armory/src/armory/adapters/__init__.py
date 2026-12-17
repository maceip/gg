"""Extensible adapter registry. All execution uses immutable argv arrays; never shell evaluation."""
from __future__ import annotations

from pathlib import Path
from typing import TYPE_CHECKING, Any, Callable

from ..errors import ArmoryError
from .inspect import ArsenalProjectInspector, NucleiPlanAdapter
from .nuclei import NucleiWeb
from .offline import (
    AgenticDetectionsIocSearch,
    AgenticDetectionsRuleReader,
    AgenticDetectionsRuleSearch,
    AptsHarnessValidator,
    AptsRequirementsCatalog,
    ArgusBenchmarkCatalog,
    ArgusBenchmarkInspector,
    ArgusManifestValidator,
    ImpacketExamplesCatalog,
    LandscapeSearch,
    LocalSignatureSearch,
    SignatureRuleCatalog,
)

if TYPE_CHECKING:
    from ..registry import Registry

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


def build_default_adapters(arsenal: Path, *, registry: Registry | None = None) -> AdapterRegistry:
    adapters = AdapterRegistry()
    # 14 real offline dataset, schema, introspection, and planning adapters
    adapters.register("offline_manifest", ArgusManifestValidator(arsenal))
    adapters.register("argus_benchmarks", ArgusBenchmarkCatalog(arsenal))
    adapters.register("argus_benchmark_inspect", ArgusBenchmarkInspector(arsenal))
    adapters.register("local_signatures", LocalSignatureSearch(arsenal))
    adapters.register("signatures_catalog", SignatureRuleCatalog(arsenal))
    adapters.register("apts_validate", AptsHarnessValidator(arsenal))
    adapters.register("apts_requirements", AptsRequirementsCatalog(arsenal))
    adapters.register("detections_iocs", AgenticDetectionsIocSearch(arsenal))
    adapters.register("detections_rules", AgenticDetectionsRuleSearch(arsenal))
    adapters.register("detections_read_rule", AgenticDetectionsRuleReader(arsenal))
    adapters.register("landscape_search", LandscapeSearch(arsenal))
    adapters.register("impacket_examples", ImpacketExamplesCatalog(arsenal))
    adapters.register("arsenal_inspect", ArsenalProjectInspector(arsenal, registry=registry))
    adapters.register("nuclei_plan", NucleiPlanAdapter(arsenal))
    # 1 gated active network adapter
    adapters.register("nuclei_web", NucleiWeb(arsenal))
    return adapters


__all__ = [
    "AdapterCallable",
    "AdapterRegistry",
    "AgenticDetectionsIocSearch",
    "AgenticDetectionsRuleReader",
    "AgenticDetectionsRuleSearch",
    "AptsHarnessValidator",
    "AptsRequirementsCatalog",
    "ArgusBenchmarkCatalog",
    "ArgusBenchmarkInspector",
    "ArgusManifestValidator",
    "ArsenalProjectInspector",
    "ImpacketExamplesCatalog",
    "LandscapeSearch",
    "LocalSignatureSearch",
    "NucleiPlanAdapter",
    "NucleiWeb",
    "SignatureRuleCatalog",
    "build_default_adapters",
]
