package main

import (
	"context"
	"fmt"
	"path/filepath"
	"time"

	"github.com/maceip/gg/orchestrator/admin_controls"
	"github.com/maceip/gg/orchestrator/cortex/mcpclient"
	"github.com/maceip/gg/orchestrator/cortex/tools"
)

// armoryDescriptor builds the launch descriptor for an explicitly enabled
// Armory broker. The executable must be absolute and is launched directly
// (no shell, no PATH lookup). When descriptorPath is supplied, the full
// armory.mcp-stdio-child/v1 contract is parsed and validated instead.
func armoryDescriptor(descriptorPath, executable, workspace, principal string) (mcpclient.Descriptor, error) {
	absWorkspace := workspace
	if w, err := filepath.Abs(workspace); err == nil {
		absWorkspace = w
	}
	if principal == "" {
		principal = "jetski"
	}
	if descriptorPath != "" {
		return mcpclient.LoadDescriptor(descriptorPath, absWorkspace, principal)
	}
	if executable == "" {
		return mcpclient.Descriptor{}, fmt.Errorf("armory MCP binary path is required")
	}
	abs, err := filepath.Abs(executable)
	if err != nil {
		return mcpclient.Descriptor{}, err
	}
	return mcpclient.Descriptor{
		Executable:        abs,
		Args:              []string{"--profile", "jetski", "stdio"},
		WorkspaceID:       absWorkspace,
		PrincipalID:       principal,
		Cwd:               absWorkspace,
		Env:               map[string]string{},
		TerminateDuration: 5 * time.Second,
	}, nil
}

// armoryGate applies admin controls to an explicitly enabled broker. The
// --mcp-armory flag is the operator opt-in; admin settings can narrow it
// (mcpAllowlist) or disable it (mcpEnabled: false).
func armoryGate(settings *admin_controls.Settings) mcpclient.Gate {
	if settings == nil {
		return mcpclient.Gate{Enabled: true, Server: mcpclient.ServerName}
	}
	gate := mcpclient.FromAdminControls(settings)
	gate.Server = mcpclient.ServerName
	return gate
}

// connectArmory launches the broker and registers allowlisted tools into the
// engine's tool registry, returning the client (for shutdown) and the names
// that were registered.
func connectArmory(
	ctx context.Context,
	reg *tools.Registry,
	descriptorPath, executable, workspace, principal string,
	settings *admin_controls.Settings,
) (*mcpclient.Client, []string, error) {
	desc, err := armoryDescriptor(descriptorPath, executable, workspace, principal)
	if err != nil {
		return nil, nil, err
	}
	gate := armoryGate(settings)
	if !gate.Enabled {
		return nil, nil, nil
	}
	client, err := mcpclient.Connect(ctx, desc)
	if err != nil {
		return nil, nil, err
	}
	registered := client.RegisterTools(reg, gate)
	return client, registered, nil
}
