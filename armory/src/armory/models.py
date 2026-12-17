"""Typed contracts. Declaring a project never makes it executable."""
from __future__ import annotations
from enum import StrEnum
from typing import Any, Literal
from pydantic import BaseModel, ConfigDict, Field, HttpUrl


class ProjectKind(StrEnum):
    cli = "cli"
    library = "library"
    paired_service = "paired_service"
    controller = "controller"
    agent_framework = "agent_framework"
    analysis_service = "analysis_service"
    defensive_service = "defensive_service"
    reference = "reference"


Kind = Literal["cli", "library", "paired_service", "controller", "agent_framework", "analysis_service", "defensive_service", "reference"]
Risk = Literal["offline", "network", "intrusive", "privileged"]
CLASSIFICATIONS: dict[str, tuple[Kind, str]] = {
    "AdStrike": ("agent_framework", "Active Directory orchestration; separately managed, not a leaf command."),
    "Adalanche": ("analysis_service", "Active Directory collection and attack-graph analysis."),
    "AgentMirror": ("defensive_service", "Operator-managed honeypot; no automatic publication."),
    "BloodHound": ("analysis_service", "Authenticated attack-graph service; no automatic database or ingestion."),
    "BounceBack": ("paired_service", "Persistent reverse proxy and redirector; listener lifecycle required."),
    "BreachWeave": ("agent_framework", "Autonomous offensive workflow framework; metadata only."),
    "Certipy": ("cli", "AD CS enumeration and abuse; each action needs a reviewed adapter."),
    "Dark-Moon": ("agent_framework", "MCP and container orchestration; metadata only."),
    "Havoc": ("controller", "Authenticated C2 controller required; no implicit payload or tasking."),
    "LuaN1aoAgent": ("agent_framework", "Autonomous agent framework; not a leaf tool."),
    "Mythic": ("controller", "Authenticated C2 controller required; payload and listener operations are distinct permissions."),
    "NetExec": ("cli", "Network protocol client; each command and module requires a risk decision."),
    "PoshC2": ("controller", "Authenticated C2 controller required; tasking defaults to unavailable."),
    "SSH-Snake": ("paired_service", "Self-propagating SSH traversal; main scripts are not automatically runnable."),
    "T3MP3ST": ("agent_framework", "Agent framework with reusable registry and policy design references."),
    "agentic-attack-detections": ("reference", "Detection rules and defensive research; not a spawned service."),
    "ai-agent-attack-signatures": ("reference", "Detection signatures; reviewed offline local-log analysis only."),
    "apex": ("agent_framework", "Autonomous offensive agent SDK and application."),
    "apts-conformance": ("reference", "Conformance research and benchmark manifests."),
    "argus-validation-benchmarks": ("reference", "Offline manifest validation; no benchmark deployment."),
    "cain-agent": ("agent_framework", "Deterministic agent pipeline; scope matching is a design reference."),
    "caldera": ("controller", "Authenticated adversary-emulation controller required."),
    "chisel": ("paired_service", "Explicitly managed network tunnel; listeners and routes require authorization."),
    "deadend-cli": ("agent_framework", "Autonomous web-pentest agent; never recursively launched by default."),
    "impacket": ("library", "Protocol library; individual reviewed examples only, never generic script discovery."),
    "ligolo-ng": ("paired_service", "Managed tunnel with routing and interface requirements."),
    "merlin": ("controller", "Authenticated C2 controller required; this checkout does not supply its operator client."),
    "nuclei": ("cli", "Template scanner; template effects and network destinations must be bounded."),
    "nukerat": ("controller", "Authenticated C2 controller required; no arbitrary native MCP mounting."),
    "pentestagent": ("agent_framework", "Agent console and MCP orchestrator; metadata only."),
    "pentestcode": ("agent_framework", "Agent engagement platform; metadata only."),
    "redcell": ("agent_framework", "Multi-service offensive platform; no automatic infrastructure startup."),
    "seclab-taskflow-agent": ("agent_framework", "Workflow and MCP orchestration; metadata only."),
    "sliver": ("controller", "Authenticated C2 controller required; no implicit implant tasking."),
}

class Project(BaseModel):
    model_config = ConfigDict(extra="forbid")
    id: str
    path: str
    kind: Kind
    summary: str
    docs: str | None = None
    status: Literal["discovered", "controller_required", "operator_managed", "adapter_ready"] = "discovered"
    upstream: HttpUrl | None = None
    default_executable: bool = False
    prerequisites: list[str] = Field(default_factory=list)


class Capability(BaseModel):
    model_config = ConfigDict(extra="forbid")
    id: str = Field(pattern=r"^[a-z][a-z0-9_.-]+$")
    project_id: str
    description: str
    risk: Risk
    targets: bool = False
    input_schema: dict[str, Any]
    adapter: Literal["offline_manifest", "local_signatures", "nuclei_web"]
    reviewed: bool = True
    network_isolation_required: bool = False
    max_timeout: int = Field(default=60, ge=1, le=300)


def target_names() -> set[str]:
    return set(CLASSIFICATIONS)
