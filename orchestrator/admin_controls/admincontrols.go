// Package admin_controls reconstitutes
// google3/third_party/jetski/admin_controls/admincontrols: the enterprise
// layer loaded from a settings file (the real path is
// /etc/antigravity/admin_settings.json — string present in 2.41.1), merged
// with env overrides (`ParseEnvOverrides`), and applied over a CascadeConfig
// by Manager.OverrideCascadeConfig — recovered as the enterprise
// kill-switch. Pointer fields distinguish "control absent" from an
// explicit zero: only present controls override.
package admin_controls

import (
	"encoding/json"
	"os"
	"strings"

	"github.com/maceip/gg/orchestrator/cortex/config"
	"github.com/maceip/gg/orchestrator/cortex/modelutils"
)

// GatewayConfig — JSON keys from the Go struct tags recovered out of
// __DATA_CONST,__go_type (2.41.1 rodata): enabled, baseUrl, customHeaders,
// routeWebFetch, caCertPath, clientCertPath, clientKeyPath, wireProtocol.
type GatewayConfig struct {
	Enabled        bool              `json:"enabled"`
	BaseURL        string            `json:"baseUrl"`
	CustomHeaders  map[string]string `json:"customHeaders"`
	RouteWebFetch  bool              `json:"routeWebFetch"`
	CACertPath     string            `json:"caCertPath"`
	ClientCertPath string            `json:"clientCertPath"`
	ClientKeyPath  string            `json:"clientKeyPath"`
	WireProtocol   string            `json:"wireProtocol"`
}

// AgentControls — AdminControls.agentControls (recovered field set).
type AgentControls struct {
	SandboxModeEnabled     *bool   `json:"sandboxModeEnabled"`
	OutsideWorkspaceAccess *string `json:"outsideWorkspaceFileAccessPolicy"`
	TerminalAutoExecution  *string `json:"terminalCommandAutoExecutionPolicy"`
	PermissionPresetLocked *bool   `json:"permissionPresetLocked"`
	MaxPermissionPreset    string  `json:"maxPermissionPreset"`
	RemoteControlDisabled  *bool   `json:"remoteControlDisabled"`
	LocalAgentsDisabled    *bool   `json:"localAgentsDisabled"`
}

// McpControls — AdminControls.mcpControls.
type McpControls struct {
	McpEnabled   *bool    `json:"mcpEnabled"`
	McpAllowlist []string `json:"mcpAllowlist"`
}

// LoggingControls — AdminControls.loggingControls.
type LoggingControls struct {
	MetadataLoggingEnabled   *bool `json:"metadataLoggingEnabled"`
	PromptAndResponseLogging *bool `json:"promptAndResponseLoggingEnabled"`
}

// Settings is the file shape. Every field here maps to a recovered JSON key;
// unrecovered fields stay absent on purpose (no invented controls).
type Settings struct {
	Gateway             GatewayConfig                 `json:"gateway"`
	AdminFileSetsModels bool                          `json:"adminFileSetsModels"`
	TieredModels        *modelutils.TieredModelConfig `json:"tieredModels"`
	AdminControls       struct {
		AgentControls   AgentControls   `json:"agentControls"`
		McpControls     McpControls     `json:"mcpControls"`
		LoggingControls LoggingControls `json:"loggingControls"`
	} `json:"adminControls"`
	URLBlocklist []string `json:"urlBlocklist"`
}

// ErrCertPair — verbatim pairing rule recovered from the binary:
// "gateway clientCertPath (%q) and clientKeyPath (%q) must be set together".
type ErrCertPair struct{ CertPath, KeyPath string }

func (e ErrCertPair) Error() string {
	return "gateway clientCertPath and clientKeyPath must be set together"
}

// Load reads a settings file (DefaultAdminSettingsPath equivalent).
func Load(path string) (*Settings, error) {
	b, err := os.ReadFile(path)
	if err != nil {
		return nil, err
	}
	return LoadJSON(b)
}

// LoadJSON parses settings from bytes (same validation as Load).
func LoadJSON(b []byte) (*Settings, error) {
	s := &Settings{}
	if err := json.Unmarshal(b, s); err != nil {
		return nil, err
	}
	if (s.Gateway.ClientCertPath == "") != (s.Gateway.ClientKeyPath == "") {
		return nil, ErrCertPair{CertPath: s.Gateway.ClientCertPath, KeyPath: s.Gateway.ClientKeyPath}
	}
	return s, nil
}

// HasGovernanceControls — Manager.HasGovernanceControls.
func (s *Settings) HasGovernanceControls() bool {
	return s.AdminFileSetsModels || boolOr(s.AdminControls.AgentControls.PermissionPresetLocked, false)
}

// McpEnabled reports the admin MCP enablement switch (default true, matching
// the recovered mcpControls.mcpEnabled semantics).
func (s *Settings) McpEnabled() bool {
	if s == nil {
		return false
	}
	return boolOr(s.AdminControls.McpControls.McpEnabled, true)
}

// HasPolicyControls — Manager.HasPolicyControls.
func (s *Settings) HasPolicyControls() bool {
	return len(s.URLBlocklist) > 0 || !boolOr(s.AdminControls.McpControls.McpEnabled, true)
}

// IsURLAdminBlocked — Manager.IsURLAdminBlocked.
func (s *Settings) IsURLAdminBlocked(url string) bool {
	for _, p := range s.URLBlocklist {
		if strings.HasPrefix(url, p) || strings.Contains(url, p) {
			return true
		}
	}
	return false
}

// MultiagentDisabled — overrideMultiagentControls: local agent spawning
// can be killed entirely.
func (s *Settings) MultiagentDisabled() bool {
	return boolOr(s.AdminControls.AgentControls.LocalAgentsDisabled, false)
}

// OverrideCascadeConfig — Manager.OverrideCascadeConfig: the enterprise
// kill-switch applied over the resolved CascadeConfig. Only controls the
// admin file actually sets are applied (pointer presence = control present).
func (s *Settings) OverrideCascadeConfig(cfg config.CascadeConfig) config.CascadeConfig {
	ac := s.AdminControls.AgentControls
	if ac.SandboxModeEnabled != nil {
		cfg.SandboxModeEnabled = *ac.SandboxModeEnabled
	}
	if ac.OutsideWorkspaceAccess != nil {
		cfg.OutsideWorkspaceAccess = config.FileAccessPolicy(*ac.OutsideWorkspaceAccess)
	}
	if ac.TerminalAutoExecution != nil {
		cfg.TerminalAutoExecution = config.RunCommandPolicy(*ac.TerminalAutoExecution)
	}
	if boolOr(ac.PermissionPresetLocked, false) {
		// EffectivePermissionPreset: the locked preset wins
		if ac.MaxPermissionPreset != "" {
			cfg.PermissionPreset = config.PermissionPreset(ac.MaxPermissionPreset)
		} else {
			cfg.PermissionPreset = config.PresetDeny
		}
	}
	return cfg
}

func boolOr(p *bool, d bool) bool {
	if p == nil {
		return d
	}
	return *p
}
