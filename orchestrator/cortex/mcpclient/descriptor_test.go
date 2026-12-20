package mcpclient

import (
	"context"
	"crypto/sha256"
	"encoding/hex"
	"encoding/json"
	"os"
	"path/filepath"
	"strings"
	"testing"
	"time"

	"github.com/modelcontextprotocol/go-sdk/mcp"

	"github.com/maceip/gg/orchestrator/cortex/tools"
)

func writeExecutable(t *testing.T) (string, string) {
	t.Helper()
	path := filepath.Join(t.TempDir(), "armory-mcp")
	body := []byte("#!/bin/sh\nexit 0\n")
	if err := os.WriteFile(path, body, 0o755); err != nil {
		t.Fatal(err)
	}
	sum := sha256.Sum256(body)
	return path, hex.EncodeToString(sum[:])
}

func writeDescriptor(t *testing.T, mutate func(map[string]any)) string {
	t.Helper()
	exe, digest := writeExecutable(t)
	wire := map[string]any{
		"contract":        ContractName,
		"contractVersion": SupportedContractVer,
		"executable":      exe,
		"sha256":          digest,
		"args":            []string{"--profile", "jetski", "stdio"},
		"cwd":             filepath.Dir(exe),
		"timeoutsMs": map[string]any{
			"initialize":    1000,
			"call":          1000,
			"cancelGrace":   100,
			"shutdownGrace": 100,
		},
		"maxMessageBytes": 1024,
		"maxResultBytes":  128,
		"maxStderrBytes":  64,
	}
	if mutate != nil {
		mutate(wire)
	}
	raw, err := json.Marshal(wire)
	if err != nil {
		t.Fatal(err)
	}
	path := filepath.Join(t.TempDir(), "descriptor.json")
	if err := os.WriteFile(path, raw, 0o644); err != nil {
		t.Fatal(err)
	}
	return path
}

func TestLoadDescriptorValidatesContractAndDigest(t *testing.T) {
	path := writeDescriptor(t, nil)
	desc, err := LoadDescriptor(path, "/workspace", "agent-1")
	if err != nil {
		t.Fatalf("valid descriptor rejected: %v", err)
	}
	if desc.WorkspaceID != "/workspace" || desc.PrincipalID != "agent-1" {
		t.Fatalf("identity not applied: %+v", desc)
	}
	if desc.MaxMessageBytes != 1024 || desc.MaxResultBytes != 128 || desc.MaxStderrBytes != 64 {
		t.Fatalf("limits not parsed: %+v", desc)
	}
	if desc.CallTimeout != time.Second {
		t.Fatalf("call timeout = %v", desc.CallTimeout)
	}

	badContract := writeDescriptor(t, func(m map[string]any) { m["contract"] = "wrong" })
	if _, err := LoadDescriptor(badContract, "/w", "p"); err == nil || !strings.Contains(err.Error(), "unsupported contract") {
		t.Fatalf("wrong contract must fail: %v", err)
	}
	badVersion := writeDescriptor(t, func(m map[string]any) { m["contractVersion"] = 99 })
	if _, err := LoadDescriptor(badVersion, "/w", "p"); err == nil || !strings.Contains(err.Error(), "contractVersion") {
		t.Fatalf("wrong version must fail: %v", err)
	}
	badDigest := writeDescriptor(t, func(m map[string]any) { m["sha256"] = strings.Repeat("0", 64) })
	if _, err := LoadDescriptor(badDigest, "/w", "p"); err == nil || !strings.Contains(err.Error(), "digest mismatch") {
		t.Fatalf("wrong digest must fail: %v", err)
	}
	unavailable := writeDescriptor(t, func(m map[string]any) { m["sha256"] = "unavailable" })
	if _, err := LoadDescriptor(unavailable, "/w", "p"); err == nil || !strings.Contains(err.Error(), "sha256") {
		t.Fatalf("unavailable digest must fail: %v", err)
	}
	relative := writeDescriptor(t, func(m map[string]any) { m["executable"] = "relative/armory-mcp" })
	if _, err := LoadDescriptor(relative, "/w", "p"); err == nil || !strings.Contains(err.Error(), "absolute") {
		t.Fatalf("relative executable must fail: %v", err)
	}
}

func TestBoundedTailKeepsBoundedSuffixWhileDraining(t *testing.T) {
	tail := newBoundedTail(5)
	for _, chunk := range []string{"abcdef", "ghi", "jklmnop"} {
		n, err := tail.Write([]byte(chunk))
		if err != nil || n != len(chunk) {
			t.Fatalf("Write(%q) = %d, %v", chunk, n, err)
		}
	}
	if got := tail.String(); got != "lmnop" {
		t.Fatalf("tail = %q, want lmnop", got)
	}
}

func TestResultFormattingIsBounded(t *testing.T) {
	c := &Client{cfg: Descriptor{MaxResultBytes: 5}.normalized()}
	result := &mcp.CallToolResult{Content: []mcp.Content{&mcp.TextContent{Text: "hello world"}}}
	if _, err := c.formatResult(result); err == nil || !strings.Contains(err.Error(), "maxResultBytes") {
		t.Fatalf("oversized result must fail: %v", err)
	}
}

func TestGateNamespacedAllowlist(t *testing.T) {
	gate := Gate{Enabled: true, Server: ServerName, Allowlist: []string{"armory__armory_catalog_search"}}
	if !gate.Allowed("armory_catalog_search") {
		t.Fatal("namespaced allowlist should allow the server tool")
	}
	if gate.Allowed("armory_capability_call") {
		t.Fatal("unrelated tool unexpectedly allowed")
	}
}

func TestRegisterToolsUsesNamespaceAndRejectsCollisions(t *testing.T) {
	cfg := Descriptor{Executable: "/abs/armory-mcp"}
	client, _, cleanup := connectFake(t, cfg)
	defer cleanup()
	reg := tools.New(t.TempDir(), false)
	// Seed a conflicting built-in name that must not be overwritten.
	reg.Register(NamespacePrefix+"armory_catalog_search", func(ctx context.Context, r *tools.Registry, c tools.Call) tools.Result {
		return tools.Result{OK: true, Output: "built-in"}
	})
	registered := client.RegisterTools(reg, Gate{Enabled: true, Server: ServerName})
	for _, name := range registered {
		if name == NamespacePrefix+"armory_catalog_search" {
			t.Fatal("collision was overwritten instead of rejected")
		}
	}
	res := reg.Dispatch(context.Background(), tools.Call{Name: NamespacePrefix + "armory_catalog_search"})
	if res.Output != "built-in" {
		t.Fatalf("built-in was replaced: %+v", res)
	}
}
