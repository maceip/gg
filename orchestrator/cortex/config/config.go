// Package config reconstitutes google3/third_party/jetski/cortex/config and
// cortex/core/components/config: CascadeConfig with its planner/tool/
// subagent gates, resolved per-conversation, with admin overrides applied on
// top (see admin_controls.OverrideCascadeConfig).
package config

import (
	"github.com/maceip/gg/orchestrator/cortex/modelutils"
)

// ToolConfig — `cortex/config/config.*` tool gates.
type ToolConfig struct {
	ViewFileEnabled     bool `json:"viewFileEnabled"`
	CodeSearchEnabled   bool `json:"codeSearchEnabled"`
	RunCommandEnabled   bool `json:"runCommandEnabled"`
	ForbidSearchCommands bool `json:"forbidSearchCommands"`
}

// BuiltinSubagents — the `*SubagentEnabled` family of gates.
type BuiltinSubagents struct {
	Browser          bool `json:"browser"`
	BrowserVision    bool `json:"browserVision"`
	BrowserAutoInvoke bool `json:"browserAutoInvoke"`
	Computer         bool `json:"computer"`
	ImageGenerator   bool `json:"imageGenerator"`
	Owl              bool `json:"owl"`
	Teamwork         bool `json:"teamwork"`
	SubagentTools    bool `json:"subagentTools"`
}

// PlannerConfig — the planner half of CascadeConfig.
type PlannerConfig struct {
	ToolConfig         ToolConfig          `json:"toolConfig"`
	BuiltinSubagents   BuiltinSubagents    `json:"builtinSubagents"`
	PlanExecuteEnabled bool                `json:"planExecuteEnabled"`
	ParentModel        modelutils.ModelTier `json:"parentModel"`
	MaxOutputTokens    int                 `json:"maxOutputTokens"`
}

// PermissionPreset — the agent permission presets
// (PERMISSION_PRESET_{UNSPECIFIED,REQUEST_REVIEW,AUTO,TURBO} in the proto).
type PermissionPreset string

const (
	PresetAsk    PermissionPreset = "ask"    // ask before risky actions
	PresetAuto   PermissionPreset = "auto"   // auto-approve within policy
	PresetDeny   PermissionPreset = "deny"   // fail closed
)

// FileAccessPolicy — FILE_ACCESS_POLICY_{DENY, ALWAYS_ASK, NOT_ENFORCED}
// (recovered enums; outside-workspace reads).
type FileAccessPolicy string

const (
	FileAccessDeny        FileAccessPolicy = "DENY"
	FileAccessAlwaysAsk   FileAccessPolicy = "ALWAYS_ASK"
	FileAccessNotEnforced FileAccessPolicy = "NOT_ENFORCED"
)

// RunCommandPolicy — terminal_command_auto_execution_policy values
// (recovered: ASK / AUTO / DENY variants).
type RunCommandPolicy string

const (
	RunCommandAsk  RunCommandPolicy = "ASK"
	RunCommandAuto RunCommandPolicy = "AUTO"
	RunCommandDeny RunCommandPolicy = "DENY"
)

// CascadeConfig — the resolved per-conversation configuration.
type CascadeConfig struct {
	Planner                 PlannerConfig     `json:"planner"`
	PermissionPreset         PermissionPreset `json:"permissionPreset"`
	ConversationScopedPerms  bool              `json:"conversationScopedPermissions"`
	CostAccounting           bool              `json:"costAccounting"`
	Rehydration              bool              `json:"rehydration"`
	SensitivityLevel         string            `json:"sensitivityLevel"`
	SubagentInteractionTimeoutS int            `json:"subagentInteractionTimeoutS"`
	NativeSwarmEnabled       bool              `json:"nativeSwarmEnabled"`
	SandboxModeEnabled       bool              `json:"sandboxModeEnabled"`
	TerminalAutoExecution    RunCommandPolicy  `json:"terminalAutoExecutionPolicy"`
	OutsideWorkspaceAccess   FileAccessPolicy  `json:"outsideWorkspaceFileAccessPolicy"`
	SessionModel             modelutils.ModelTier `json:"sessionModel"`
}

// Default reconstitutes the compiled-in defaults (`getOverrideModelInfo` /
// built-in config path in the binary).
func Default() CascadeConfig {
	return CascadeConfig{
		Planner: PlannerConfig{
			ToolConfig: ToolConfig{
				ViewFileEnabled:   true,
				CodeSearchEnabled: true,
				RunCommandEnabled: true,
			},
			BuiltinSubagents: BuiltinSubagents{
				Browser: true, BrowserVision: true, BrowserAutoInvoke: true,
				SubagentTools: true,
			},
			PlanExecuteEnabled: true,
			ParentModel:        modelutils.Unspecified,
			MaxOutputTokens:    32768,
		},
		PermissionPreset:        PresetAsk,
		ConversationScopedPerms: true,
		CostAccounting:          true,
		Rehydration:             true,
		SensitivityLevel:        "UNSPECIFIED",
		SubagentInteractionTimeoutS: 600,
		NativeSwarmEnabled:      true,
		SandboxModeEnabled:      true,
		TerminalAutoExecution:   RunCommandAsk,
		OutsideWorkspaceAccess:  FileAccessDeny,
		SessionModel:            modelutils.Unspecified,
	}
}

// ResolvedModelTier resolves a requested tier against this config
// (modelutils.ResolveModelTierFromConfig semantics, subagent-tagged errors).
func (c *CascadeConfig) ResolvedModelTier(requested modelutils.ModelTier, subagent string) (modelutils.ModelTier, error) {
	return modelutils.ResolveModelTierFromConfig(requested, c.Planner.ParentModel, subagent)
}
