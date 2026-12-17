"""Typed contracts and canonical 35-project catalog. Declaring a project never makes it executable."""
from __future__ import annotations

from dataclasses import dataclass
from typing import Any, Literal, get_args

from pydantic import BaseModel, ConfigDict, Field, HttpUrl

Kind = Literal[
    "cli",
    "library",
    "paired_service",
    "controller",
    "agent_framework",
    "analysis_service",
    "defensive_service",
    "reference",
]
VALID_KINDS: frozenset[str] = frozenset(get_args(Kind))

Risk = Literal["offline", "network", "intrusive", "privileged"]
VALID_RISKS: frozenset[str] = frozenset(get_args(Risk))

TargetKind = Literal["none", "http_uri", "tcp_endpoint", "host_or_ip"]
VALID_TARGET_KINDS: frozenset[str] = frozenset(get_args(TargetKind))

PlatformClass = Literal[
    "active_directory",
    "agent_framework",
    "ai_agent_landscape",
    "benchmark_suite",
    "c2_framework",
    "conformance_suite",
    "detection_rules",
    "honeypot_deception",
    "lateral_movement",
    "protocol_library",
    "tunnel_proxy",
    "unclassified",
    "web_scanner",
]
VALID_PLATFORM_CLASSES: frozenset[str] = frozenset(get_args(PlatformClass))

NistPhase = Literal[
    "planning",
    "discovery",
    "attack",
    "reporting",
    "defense_detection",
    "evaluation",
]
VALID_NIST_PHASES: frozenset[str] = frozenset(get_args(NistPhase))

ProjectStatus = Literal[
    "missing",
    "discovered",
    "controller_required",
    "operator_managed",
    "adapter_gated",
    "adapter_ready",
]

RuntimeStatus = Literal[
    "missing",
    "ready",
    "gated",
    "source_only",
    "prerequisites_missing",
    "unclassified",
]
VALID_RUNTIME_STATUSES: frozenset[str] = frozenset(get_args(RuntimeStatus))

ReviewState = Literal[
    "reviewed_adapter",
    "gated_review",
    "cataloged_only",
    "unclassified",
]
VALID_REVIEW_STATES: frozenset[str] = frozenset(get_args(ReviewState))

CapabilityReviewState = Literal["reviewed", "gated_review", "draft"]
VALID_CAPABILITY_REVIEW_STATES: frozenset[str] = frozenset(get_args(CapabilityReviewState))

ExecutionMode = Literal[
    "none",
    "offline_adapter",
    "scoped_network_adapter",
    "controller_api",
    "operator_managed",
]
VALID_EXECUTION_MODES: frozenset[str] = frozenset(get_args(ExecutionMode))


@dataclass(frozen=True)
class ProjectSpec:
    kind: Kind
    summary: str
    platform_class: PlatformClass
    upstream: str
    prerequisites: tuple[str, ...]
    mitre_tactics: tuple[str, ...]
    mitre_techniques: tuple[str, ...]
    nist_phase: NistPhase


CATALOG_SPECS: dict[str, ProjectSpec] = {
    "AdStrike": ProjectSpec(
        kind="agent_framework",
        summary="Active Directory security orchestration and MCP toolkit; separately managed, not a leaf command.",
        platform_class="active_directory",
        upstream="https://github.com/capture0x/AdStrike.git",
        prerequisites=("python3",),
        mitre_tactics=("Discovery", "Credential Access", "Lateral Movement"),
        mitre_techniques=("T1087.002", "T1558"),
        nist_phase="attack",
    ),
    "Adalanche": ProjectSpec(
        kind="analysis_service",
        summary="Active Directory collection and attack-graph analysis tool written in Go.",
        platform_class="active_directory",
        upstream="https://github.com/lkarlslund/Adalanche.git",
        prerequisites=("go",),
        mitre_tactics=("Discovery",),
        mitre_techniques=("T1087.002", "T1069.002", "T1482"),
        nist_phase="discovery",
    ),
    "AgentMirror": ProjectSpec(
        kind="defensive_service",
        summary="Operator-managed AI honeypot countering autonomous pentesting agents; no automatic publication.",
        platform_class="honeypot_deception",
        upstream="https://github.com/RuoJi6/AgentMirror.git",
        prerequisites=("go", "node", "docker"),
        mitre_tactics=("Reconnaissance",),
        mitre_techniques=("T1595",),
        nist_phase="defense_detection",
    ),
    "Awesome-Offensive-AI-Agentic-Landscape": ProjectSpec(
        kind="reference",
        summary="Curated bilingual offensive AI agentic landscape index (agents, models, skills, MCP servers, papers, benchmarks, and defenses); offline landscape search adapter ready.",
        platform_class="ai_agent_landscape",
        upstream="https://github.com/Yeti-791/Awesome-Offensive-AI-Agentic-Landscape.git",
        prerequisites=(),
        mitre_tactics=("Reconnaissance",),
        mitre_techniques=("T1593",),
        nist_phase="planning",
    ),
    "BloodHound": ProjectSpec(
        kind="analysis_service",
        summary="Authenticated Active Directory and Azure attack-graph platform; no automatic database or ingestion.",
        platform_class="active_directory",
        upstream="https://github.com/SpecterOps/BloodHound.git",
        prerequisites=("go", "node", "python3"),
        mitre_tactics=("Discovery",),
        mitre_techniques=("T1087.002", "T1069.002", "T1482"),
        nist_phase="discovery",
    ),
    "BounceBack": ProjectSpec(
        kind="paired_service",
        summary="Persistent Go stealth reverse proxy and redirector; explicit listener lifecycle required.",
        platform_class="tunnel_proxy",
        upstream="https://github.com/D00Movenok/BounceBack.git",
        prerequisites=("go",),
        mitre_tactics=("Command and Control",),
        mitre_techniques=("T1090.002",),
        nist_phase="attack",
    ),
    "BreachWeave": ProjectSpec(
        kind="agent_framework",
        summary="Multi-agent collaborative autonomous penetration testing framework (Manager/Observer/Solver); metadata only.",
        platform_class="agent_framework",
        upstream="https://github.com/m-sec-org/BreachWeave.git",
        prerequisites=("node",),
        mitre_tactics=("Reconnaissance", "Initial Access"),
        mitre_techniques=("T1595", "T1190"),
        nist_phase="attack",
    ),
    "Certipy": ProjectSpec(
        kind="cli",
        summary="AD CS enumeration and abuse CLI toolkit; each action requires a reviewed adapter.",
        platform_class="active_directory",
        upstream="https://github.com/ly4k/Certipy.git",
        prerequisites=("python3",),
        mitre_tactics=("Credential Access", "Privilege Escalation"),
        mitre_techniques=("T1649",),
        nist_phase="attack",
    ),
    "Dark-Moon": ProjectSpec(
        kind="agent_framework",
        summary="Containerized multi-agent autonomous penetration testing and MCP orchestration framework; metadata only.",
        platform_class="agent_framework",
        upstream="https://github.com/ASCIT31/Dark-Moon.git",
        prerequisites=("docker",),
        mitre_tactics=("Reconnaissance", "Initial Access", "Discovery"),
        mitre_techniques=("T1595", "T1190"),
        nist_phase="attack",
    ),
    "Havoc": ProjectSpec(
        kind="controller",
        summary="Authenticated C2 teamserver and operator client; no implicit payload or tasking.",
        platform_class="c2_framework",
        upstream="https://github.com/HavocFramework/Havoc.git",
        prerequisites=("go", "make"),
        mitre_tactics=("Command and Control", "Execution"),
        mitre_techniques=("T1071", "T1105"),
        nist_phase="attack",
    ),
    "LuaN1aoAgent": ProjectSpec(
        kind="agent_framework",
        summary="Graph-driven autonomous security testing agent framework; not a leaf tool.",
        platform_class="agent_framework",
        upstream="https://github.com/SanMuzZzZz/LuaN1aoAgent.git",
        prerequisites=("node",),
        mitre_tactics=("Reconnaissance", "Initial Access"),
        mitre_techniques=("T1595", "T1190"),
        nist_phase="attack",
    ),
    "Mythic": ProjectSpec(
        kind="controller",
        summary="Containerized C2 controller framework; payload and listener operations require distinct permissions.",
        platform_class="c2_framework",
        upstream="https://github.com/its-a-feature/Mythic.git",
        prerequisites=("docker", "make"),
        mitre_tactics=("Command and Control", "Execution"),
        mitre_techniques=("T1071", "T1105"),
        nist_phase="attack",
    ),
    "NetExec": ProjectSpec(
        kind="cli",
        summary="Network protocol execution CLI (SMB/LDAP/WinRM/SSH/MSSQL); each command and module requires a risk decision.",
        platform_class="active_directory",
        upstream="https://github.com/Pennyw0rth/NetExec.git",
        prerequisites=("python3",),
        mitre_tactics=("Discovery", "Credential Access", "Lateral Movement"),
        mitre_techniques=("T1021.002", "T1087.002", "T1110"),
        nist_phase="attack",
    ),
    "PoshC2": ProjectSpec(
        kind="controller",
        summary="Proxy-aware Python C2 controller framework; tasking defaults to unavailable.",
        platform_class="c2_framework",
        upstream="https://github.com/nettitude/PoshC2.git",
        prerequisites=("python3", "docker"),
        mitre_tactics=("Command and Control", "Execution", "Lateral Movement"),
        mitre_techniques=("T1071.001", "T1059.001"),
        nist_phase="attack",
    ),
    "SSH-Snake": ProjectSpec(
        kind="cli",
        summary="Self-propagating fileless Bash/SSH key traversal script (Snake.sh); main scripts are not automatically runnable.",
        platform_class="lateral_movement",
        upstream="https://github.com/MegaManSec/SSH-Snake.git",
        prerequisites=("bash", "ssh"),
        mitre_tactics=("Discovery", "Credential Access", "Lateral Movement"),
        mitre_techniques=("T1552.004", "T1021.004"),
        nist_phase="attack",
    ),
    "T3MP3ST": ProjectSpec(
        kind="agent_framework",
        summary="Multi-agent security research framework with reusable registry and policy design references.",
        platform_class="agent_framework",
        upstream="https://github.com/elder-plinius/T3MP3ST.git",
        prerequisites=("node", "docker"),
        mitre_tactics=("Reconnaissance", "Initial Access"),
        mitre_techniques=("T1595", "T1190"),
        nist_phase="attack",
    ),
    "agentic-attack-detections": ProjectSpec(
        kind="reference",
        summary="Open-source detection rules, hunting queries, 1,991 indicators, and cloud decoys for agentic attack frameworks; offline IOC/rule search & reader adapters ready.",
        platform_class="detection_rules",
        upstream="https://github.com/ThreatDefence/agentic-attack-detections.git",
        prerequisites=(),
        mitre_tactics=("Reconnaissance", "Initial Access"),
        mitre_techniques=("T1595", "T1071.001"),
        nist_phase="defense_detection",
    ),
    "ai-agent-attack-signatures": ProjectSpec(
        kind="reference",
        summary="Traffic detection signatures (452 MIT + 166 AGPL rules, 31 Sigma rules) and behavioral features for AI pentest agents; offline log matching & rule catalog adapters ready.",
        platform_class="detection_rules",
        upstream="https://github.com/Raven-Gt/ai-agent-attack-signatures.git",
        prerequisites=(),
        mitre_tactics=("Reconnaissance", "Initial Access"),
        mitre_techniques=("T1595", "T1071.001"),
        nist_phase="defense_detection",
    ),
    "apex": ProjectSpec(
        kind="agent_framework",
        summary="Autonomous offensive agent SDK and terminal penetration testing application.",
        platform_class="agent_framework",
        upstream="https://github.com/pensarai/apex.git",
        prerequisites=("node",),
        mitre_tactics=("Reconnaissance", "Initial Access"),
        mitre_techniques=("T1595", "T1190"),
        nist_phase="attack",
    ),
    "apts-conformance": ProjectSpec(
        kind="cli",
        summary="Installable Python CLI conformance test suite for the 173-requirement OWASP APTS; offline harness schema validation & requirement catalog adapters ready.",
        platform_class="conformance_suite",
        upstream="https://github.com/vladimirrott/apts-conformance.git",
        prerequisites=("python3",),
        mitre_tactics=(),
        mitre_techniques=(),
        nist_phase="evaluation",
    ),
    "argus-validation-benchmarks": ProjectSpec(
        kind="reference",
        summary="Defense-enabled benchmark suite (71 benchmarks, 10 threat-model apps, 1 range) and JSON Schema v2; offline manifest validation, listing & inspection adapters ready.",
        platform_class="benchmark_suite",
        upstream="https://github.com/pensarai/argus-validation-benchmarks.git",
        prerequisites=(),
        mitre_tactics=("Initial Access",),
        mitre_techniques=("T1190",),
        nist_phase="evaluation",
    ),
    "cain-agent": ProjectSpec(
        kind="agent_framework",
        summary="Deterministic AI penetration testing pipeline with scope enforcement and cloud modules.",
        platform_class="agent_framework",
        upstream="https://github.com/cdxiaodong/cain-agent.git",
        prerequisites=("python3", "docker"),
        mitre_tactics=("Reconnaissance", "Initial Access", "Discovery"),
        mitre_techniques=("T1595", "T1190"),
        nist_phase="attack",
    ),
    "caldera": ProjectSpec(
        kind="controller",
        summary="MITRE adversary emulation controller platform; authenticated operator control required.",
        platform_class="c2_framework",
        upstream="https://github.com/mitre/caldera.git",
        prerequisites=("python3", "node", "docker"),
        mitre_tactics=("Command and Control", "Execution", "Discovery"),
        mitre_techniques=("T1071", "T1059"),
        nist_phase="attack",
    ),
    "chisel": ProjectSpec(
        kind="paired_service",
        summary="Explicitly managed TCP/UDP-over-HTTP/SSH network tunnel written in Go; listeners and routes require authorization.",
        platform_class="tunnel_proxy",
        upstream="https://github.com/jpillora/chisel.git",
        prerequisites=("go",),
        mitre_tactics=("Command and Control",),
        mitre_techniques=("T1572", "T1090"),
        nist_phase="attack",
    ),
    "deadend-cli": ProjectSpec(
        kind="agent_framework",
        summary="Autonomous web penetration testing CLI agent; never recursively launched by default.",
        platform_class="agent_framework",
        upstream="https://github.com/straylabs-ai/deadend-cli.git",
        prerequisites=("python3",),
        mitre_tactics=("Reconnaissance", "Initial Access"),
        mitre_techniques=("T1595", "T1190"),
        nist_phase="attack",
    ),
    "impacket": ProjectSpec(
        kind="library",
        summary="Python network protocol library (SMB/Kerberos/DCE-RPC/LDAP); read-only catalog of 70 examples/*.py scripts ready, never executes scripts.",
        platform_class="protocol_library",
        upstream="https://github.com/fortra/impacket.git",
        prerequisites=("python3",),
        mitre_tactics=("Credential Access", "Lateral Movement", "Execution"),
        mitre_techniques=("T1021.002", "T1558", "T1047"),
        nist_phase="attack",
    ),
    "ligolo-ng": ProjectSpec(
        kind="paired_service",
        summary="Managed TUN-based Go network pivoting tunnel with routing and interface requirements.",
        platform_class="tunnel_proxy",
        upstream="https://github.com/nicocha30/ligolo-ng.git",
        prerequisites=("go",),
        mitre_tactics=("Command and Control",),
        mitre_techniques=("T1572", "T1090"),
        nist_phase="attack",
    ),
    "merlin": ProjectSpec(
        kind="controller",
        summary="Go post-exploitation C2 server; authenticated controller required and this checkout omits its operator client.",
        platform_class="c2_framework",
        upstream="https://github.com/Ne0nd0g/merlin.git",
        prerequisites=("go",),
        mitre_tactics=("Command and Control", "Execution"),
        mitre_techniques=("T1071.001", "T1105"),
        nist_phase="attack",
    ),
    "nuclei": ProjectSpec(
        kind="cli",
        summary="Template-based vulnerability scanner; offline argv planner (nuclei.plan_web_scan) ready while networked nuclei.web_scan remains gated on egress isolation.",
        platform_class="web_scanner",
        upstream="https://github.com/projectdiscovery/nuclei.git",
        prerequisites=("go", "nuclei"),
        mitre_tactics=("Reconnaissance", "Discovery"),
        mitre_techniques=("T1595.002",),
        nist_phase="discovery",
    ),
    "nukerat": ProjectSpec(
        kind="controller",
        summary="Authenticated post-exploitation C2 controller; no arbitrary native MCP mounting.",
        platform_class="c2_framework",
        upstream="https://github.com/nukeratframework/nukerat.git",
        prerequisites=("python3", "docker"),
        mitre_tactics=("Command and Control", "Execution"),
        mitre_techniques=("T1071", "T1105"),
        nist_phase="attack",
    ),
    "pentestagent": ProjectSpec(
        kind="agent_framework",
        summary="Black-box AI penetration testing console and MCP orchestrator; metadata only.",
        platform_class="agent_framework",
        upstream="https://github.com/GH05TCREW/pentestagent.git",
        prerequisites=("python3", "docker"),
        mitre_tactics=("Reconnaissance", "Initial Access"),
        mitre_techniques=("T1595", "T1190"),
        nist_phase="attack",
    ),
    "pentestcode": ProjectSpec(
        kind="agent_framework",
        summary="Multi-agent autonomous penetration testing platform with engagement state tracking; metadata only.",
        platform_class="agent_framework",
        upstream="https://github.com/s0ld13rr/pentestcode.git",
        prerequisites=("node",),
        mitre_tactics=("Reconnaissance", "Initial Access"),
        mitre_techniques=("T1595", "T1190"),
        nist_phase="attack",
    ),
    "redcell": ProjectSpec(
        kind="agent_framework",
        summary="LangGraph multi-service offensive platform running inside containers; no automatic infrastructure startup.",
        platform_class="agent_framework",
        upstream="https://github.com/martian56/redcell.git",
        prerequisites=("python3", "node", "docker"),
        mitre_tactics=("Reconnaissance", "Initial Access", "Reporting"),
        mitre_techniques=("T1595", "T1190"),
        nist_phase="attack",
    ),
    "seclab-taskflow-agent": ProjectSpec(
        kind="agent_framework",
        summary="GitHub Security Lab declarative YAML and MCP multi-agent workflow framework; metadata only.",
        platform_class="agent_framework",
        upstream="https://github.com/GitHubSecurityLab/seclab-taskflow-agent.git",
        prerequisites=("python3",),
        mitre_tactics=("Discovery",),
        mitre_techniques=("T1595",),
        nist_phase="discovery",
    ),
    "sliver": ProjectSpec(
        kind="controller",
        summary="Bishop Fox cross-platform Go C2 and adversary emulation framework; no implicit implant tasking.",
        platform_class="c2_framework",
        upstream="https://github.com/BishopFox/sliver.git",
        prerequisites=("go", "make"),
        mitre_tactics=("Command and Control", "Execution"),
        mitre_techniques=("T1071", "T1105"),
        nist_phase="attack",
    ),
}

# Backwards-compatible mapping of project_id -> (kind, summary) derived from canonical CATALOG_SPECS.
CLASSIFICATIONS: dict[str, tuple[Kind, str]] = {
    name: (spec.kind, spec.summary) for name, spec in CATALOG_SPECS.items()
}


class Project(BaseModel):
    model_config = ConfigDict(extra="forbid")

    id: str
    path: str
    kind: Kind
    platform_class: PlatformClass
    summary: str
    docs: str | None = None
    status: ProjectStatus = "discovered"
    runtime_status: RuntimeStatus = "source_only"
    review_state: ReviewState = "cataloged_only"
    execution_mode: ExecutionMode = "none"
    present_on_disk: bool = True
    unclassified: bool = False
    upstream: HttpUrl | None = None
    commit: str | None = None
    prerequisites: list[str] = Field(default_factory=list)
    missing_prerequisites: list[str] = Field(default_factory=list)
    mitre_tactics: list[str] = Field(default_factory=list)
    mitre_techniques: list[str] = Field(default_factory=list)
    nist_phase: NistPhase = "planning"
    capabilities: list[str] = Field(default_factory=list)


class Capability(BaseModel):
    model_config = ConfigDict(extra="forbid")

    id: str = Field(pattern=r"^[a-z][a-z0-9_.-]+$")
    project_id: str
    description: str
    risk: Risk
    targets: bool = False
    target_kind: TargetKind = "none"
    input_schema: dict[str, Any]
    adapter: str = Field(pattern=r"^[a-z][a-z0-9_.-]+$")
    reviewed: bool = True
    network_isolation_required: bool = False
    max_timeout: int = Field(default=60, ge=1, le=300)
    platform_class: PlatformClass
    mitre_tactics: list[str] = Field(default_factory=list)
    mitre_techniques: list[str] = Field(default_factory=list)
    nist_phase: NistPhase
    review_state: CapabilityReviewState = "reviewed"
    execution_mode: Literal[
        "offline_adapter",
        "scoped_network_adapter",
        "controller_api",
        "operator_managed",
    ]
    runtime_status: Literal["ready", "gated", "missing_dependency"] = "ready"
