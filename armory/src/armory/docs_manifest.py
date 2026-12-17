"""Machine-readable project classifications, review status, runtime probes, and expansion contract."""
from __future__ import annotations

from pathlib import Path
from typing import Any

from .models import CATALOG_SPECS
from .registry import Registry

EXPANSION_CONTRACT: dict[str, Any] = {
    "schema_version": "1.0",
    "principles": [
        "Discovery is not execution; declaring a project never makes it executable.",
        "Every callable capability requires explicit human review, a typed JSON Schema with additionalProperties=false, and immutable argv execution (no shell).",
        "Networked capabilities require signed, single-use, DNS-bound target authorization and externally enforced egress containment.",
        "No fabricated datasets, placeholder outputs, or unbacked status claims.",
    ],
    "required_gates": [
        "review",
        "typed_schema",
        "controlled_target_extraction",
        "argv_only_execution",
        "egress_and_resource_containment",
        "verifiable_evidence",
        "automated_verification",
    ],
}


def manifest(registry: Registry | None = None, arsenal: Path | None = None) -> dict[str, Any]:
    """Emit a complete machine-readable manifest of cataloged projects, status, and contract."""
    if registry is None and arsenal is not None:
        registry = Registry(arsenal)

    if registry is not None:
        projects = [
            {
                "project_id": p.id,
                **p.model_dump(mode="json", exclude={"id", "path"}),
            }
            for p in registry.projects.values()
        ]
        capabilities = [
            c.model_dump(mode="json") for c in registry.capabilities.values()
        ]
        return {
            "schema_version": "1.0",
            "mode": "live_registry",
            "total_projects": len(projects),
            "present_on_disk": sum(1 for p in registry.projects.values() if p.present_on_disk),
            "missing_projects": list(registry.missing),
            "unclassified_projects": list(registry.unclassified),
            "projects": projects,
            "capabilities": capabilities,
            "expansion_contract": EXPANSION_CONTRACT,
        }

    projects = [
        {
            "project_id": name,
            "kind": spec.kind,
            "platform_class": spec.platform_class,
            "summary": spec.summary,
            "upstream": spec.upstream,
            "prerequisites": list(spec.prerequisites),
            "mitre_tactics": list(spec.mitre_tactics),
            "mitre_techniques": list(spec.mitre_techniques),
            "nist_phase": spec.nist_phase,
            "review_state": "cataloged_only",
        }
        for name, spec in sorted(CATALOG_SPECS.items())
    ]
    return {
        "schema_version": "1.0",
        "mode": "static_catalog",
        "total_projects": len(projects),
        "projects": projects,
        "expansion_contract": EXPANSION_CONTRACT,
    }
