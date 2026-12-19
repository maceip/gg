"""Construct exactly one reviewed adapter without importing the full registry."""
from __future__ import annotations

from pathlib import Path
from typing import Any

from .errors import ArmoryError


def build_one(adapter_id: str, arsenal: Path) -> Any:
    from .adapters.inspect import ArsenalProjectInspector, NucleiPlanAdapter
    from .adapters.nuclei import NucleiWeb
    from .adapters.offline import (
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

    constructors = {
        "offline_manifest": lambda: ArgusManifestValidator(arsenal),
        "argus_benchmarks": lambda: ArgusBenchmarkCatalog(arsenal),
        "argus_benchmark_inspect": lambda: ArgusBenchmarkInspector(arsenal),
        "local_signatures": lambda: LocalSignatureSearch(arsenal),
        "signatures_catalog": lambda: SignatureRuleCatalog(arsenal),
        "apts_validate": lambda: AptsHarnessValidator(arsenal),
        "apts_requirements": lambda: AptsRequirementsCatalog(arsenal),
        "detections_iocs": lambda: AgenticDetectionsIocSearch(arsenal),
        "detections_rules": lambda: AgenticDetectionsRuleSearch(arsenal),
        "detections_read_rule": lambda: AgenticDetectionsRuleReader(arsenal),
        "landscape_search": lambda: LandscapeSearch(arsenal),
        "impacket_examples": lambda: ImpacketExamplesCatalog(arsenal),
        "arsenal_inspect": lambda: ArsenalProjectInspector(arsenal),
        "nuclei_plan": lambda: NucleiPlanAdapter(arsenal),
        "nuclei_web": lambda: NucleiWeb(arsenal),
    }
    constructor = constructors.get(adapter_id)
    if constructor is None:
        raise ArmoryError(f"Unknown private adapter: {adapter_id}")
    return constructor()
