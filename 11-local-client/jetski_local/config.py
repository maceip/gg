"""Cascade configuration.

Reconstructed from `cortex/config`, `cortex/core/components/config`,
`admin_controls/admincontrols`, `gateway.gateway`. The admin layer sits *on top*
of everything else — `OverrideCascadeConfig` is the enterprise kill-switch.
"""
from __future__ import annotations

from dataclasses import dataclass, field, replace
from typing import Optional

from .model import MODEL_TIERS, UNSPECIFIED


# --- tool gates: `cortex/config/config.*` ---------------------------------
@dataclass
class ToolConfig:
    view_file_enabled: bool = True
    code_search_enabled: bool = True
    run_command_enabled: bool = True
    # `ForbidSearchCommands` + `SearchFallbackMode=SEARCH_FALLBACK_CODE_SEARCH`
    forbid_search_commands: bool = False
    search_fallback_mode: str = "SEARCH_FALLBACK_UNSPECIFIED"

    # `planner_config.tool_config.invoke_subagent.model_options.options`
    subagent_model_options: dict = field(default_factory=dict)


# --- builtin subagent gates: `cortex/config/config.*SubagentEnabled` ------
@dataclass
class BuiltinSubagents:
    browser: bool = True
    browser_vision: bool = True
    browser_webview: bool = True
    browser_auto_invoke: bool = True      # BrowserSubagentAutoInvokeEnabled
    computer: bool = False
    image_generator: bool = False
    owl: bool = False
    teamwork: bool = False
    subagent_tools: bool = True


@dataclass
class PlannerConfig:
    tool_config: ToolConfig = field(default_factory=ToolConfig)
    builtin_subagents: BuiltinSubagents = field(default_factory=BuiltinSubagents)
    plan_execute_enabled: bool = True     # config.PlanExecuteEnabled
    parent_model: str = UNSPECIFIED       # for `inherit` resolution
    max_output_tokens: int = 32768


@dataclass
class CascadeConfig:
    planner: PlannerConfig = field(default_factory=PlannerConfig)
    # `conversationScopedPermissionsEnabled`, `conversationPreset`
    permission_preset: str = "ask"        # ask | auto | deny
    conversation_scoped_permissions: bool = True
    # `shouldEnableCostAccounting`, `shouldDisableRehydration`
    cost_accounting: bool = True
    rehydration: bool = True
    # `PersistSensitivityLevel` / `inheritsSensitivityFrom`
    sensitivity_level: str = "UNSPECIFIED"
    # `default_subagent_interaction_timeout_seconds`
    subagent_interaction_timeout_s: int = 600
    # admin-gated native swarm: `admincontrols.disableNativeSwarm`
    native_swarm_enabled: bool = True
    # admin policy surface (overridden by AdminSettings)
    sandbox_mode_enabled: bool = True
    terminal_auto_execution_policy: str = "ask"
    outside_workspace_file_access_policy: str = "deny"

    def resolved_model_tier(self, requested: str) -> str:
        """`ResolveModelTierFromConfig` + `ParseModelTier`."""
        if requested not in MODEL_TIERS:
            raise ValueError(
                f"unsupported model: {requested!r}, must be one of {MODEL_TIERS}")
        if requested != "inherit":
            return requested
        parent = self.planner.parent_model
        # `subagent %q requested inherit but the parent plan model is unspecified`
        if parent is UNSPECIFIED:
            raise LookupError(
                "subagent requested inherit but the parent plan model is unspecified")
        return parent


# --- enterprise layer: `admin_controls/admincontrols.AdminSettings` -------
@dataclass
class GatewayConfig:
    enabled: bool = False
    route_web_fetch: bool = False
    base_url: Optional[str] = None
    client_cert_path: Optional[str] = None
    client_key_path: Optional[str] = None

    def __post_init__(self) -> None:
        # `gateway clientCertPath (%q) and clientKeyPath (%q) must be set together`
        if bool(self.client_cert_path) != bool(self.client_key_path):
            raise ValueError(
                "gateway clientCertPath and clientKeyPath must be set together")


@dataclass
class AdminSettings:
    """Loaded from `/etc/antigravity/admin_settings.json`.

    Every field maps to a recovered `admincontrols` capability. Applying this
    over a CascadeConfig is `Manager.OverrideCascadeConfig`.
    """
    gateway: GatewayConfig = field(default_factory=GatewayConfig)
    admin_file_sets_models: bool = False   # AdminFileSetsModels
    pinned_model_ids: tuple = ()
    browser_disabled: bool = False
    marketplace_disabled: bool = False
    plugins_disabled: bool = False
    mcp_enabled: bool = True
    mcp_allowlist: tuple = ()
    url_blocklist: tuple = ()
    permission_preset_locked: bool = False
    effective_permission_preset: str = "ask"
    native_swarm_disabled: bool = False    # disableNativeSwarm
    sandbox_mode_enabled: bool = True
    terminal_auto_execution_policy: str = "ask"
    outside_workspace_file_access_policy: str = "deny"
    multiagent_controls_overridden: bool = False

    # `HasGovernanceControls` / `HasPolicyControls`
    def has_governance_controls(self) -> bool:
        return self.admin_file_sets_models or self.permission_preset_locked

    def has_policy_controls(self) -> bool:
        return bool(self.url_blocklist) or not self.mcp_enabled

    def is_url_admin_blocked(self, url: str) -> bool:
        """`Manager.IsURLAdminBlocked`."""
        return any(url.startswith(p) or p in url for p in self.url_blocklist)


def override_cascade_config(cfg: CascadeConfig,
                            admin: AdminSettings) -> CascadeConfig:
    """`admincontrols.(*Manager).OverrideCascadeConfig`."""
    planner = replace(cfg.planner)
    return replace(
        cfg,
        planner=planner,
        native_swarm_enabled=cfg.native_swarm_enabled and not admin.native_swarm_disabled,
        permission_preset=(admin.effective_permission_preset
                           if admin.permission_preset_locked else cfg.permission_preset),
        sandbox_mode_enabled=admin.sandbox_mode_enabled,
        terminal_auto_execution_policy=admin.terminal_auto_execution_policy,
        outside_workspace_file_access_policy=admin.outside_workspace_file_access_policy,
    )
