package main

import (
	"path/filepath"
	"testing"

	"github.com/maceip/gg/orchestrator/admin_controls"
)

func TestArmoryDescriptorIsDirectArgvAndWorkspaceConfined(t *testing.T) {
	workspace := t.TempDir()
	desc, err := armoryDescriptor("", "relative/armory-mcp", workspace, "")
	if err != nil {
		t.Fatal(err)
	}
	if !filepath.IsAbs(desc.Executable) {
		t.Errorf("executable must be absolute, got %q", desc.Executable)
	}
	if desc.Cwd != workspace && desc.Cwd != mustAbs(t, workspace) {
		t.Errorf("cwd must be the workspace, got %q", desc.Cwd)
	}
	if desc.PrincipalID != "jetski" {
		t.Errorf("default principal = %q, want jetski", desc.PrincipalID)
	}
	wantArgs := []string{"--profile", "jetski", "stdio"}
	if len(desc.Args) != len(wantArgs) {
		t.Fatalf("args = %v", desc.Args)
	}
	for i, want := range wantArgs {
		if desc.Args[i] != want {
			t.Errorf("args[%d] = %q, want %q", i, desc.Args[i], want)
		}
	}
	if _, err := armoryDescriptor("", "", workspace, ""); err == nil {
		t.Error("empty executable must fail")
	}
}

func TestArmoryGateAdminControls(t *testing.T) {
	// Explicit --mcp-armory flag with no admin settings enables the gate.
	if got := armoryGate(nil); !got.Enabled {
		t.Errorf("nil admin settings should leave the opt-in gate enabled: %+v", got)
	}
	// Admin kill switch wins over the flag.
	settings := &admin_controls.Settings{}
	disabled := false
	settings.AdminControls.McpControls.McpEnabled = &disabled
	if got := armoryGate(settings); got.Enabled {
		t.Errorf("mcpEnabled=false must disable the gate: %+v", got)
	}
	// Allowlist narrows the registered tools.
	enabled := true
	settings.AdminControls.McpControls.McpEnabled = &enabled
	settings.AdminControls.McpControls.McpAllowlist = []string{"armory_catalog_search"}
	gate := armoryGate(settings)
	if !gate.Allowed("armory_catalog_search") || gate.Allowed("armory_code_execute") {
		t.Errorf("allowlist not enforced: %+v", gate)
	}
}

func TestConnectArmoryRejectsMissingBinary(t *testing.T) {
	if _, _, err := connectArmory(nil, nil, "", filepath.Join(t.TempDir(), "no-such-armory"), t.TempDir(), "", nil); err == nil {
		t.Error("missing armory binary must fail loudly")
	}
}

func mustAbs(t *testing.T, p string) string {
	t.Helper()
	abs, err := filepath.Abs(p)
	if err != nil {
		t.Fatal(err)
	}
	return abs
}
