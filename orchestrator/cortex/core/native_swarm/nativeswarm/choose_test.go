package nativeswarm

import (
	"strings"
	"testing"

	"github.com/maceip/gg/orchestrator/cortex/core/native_swarm/board"
)

// TestChooseBackendMemory — the default kind ("" and "memory") yield the
// in-process board.
func TestChooseBackendMemory(t *testing.T) {
	for _, kind := range []string{"", board.BackendMemory} {
		s, err := ChooseBackend(kind, board.BackendOptions{SwarmID: "sw"})
		if err != nil {
			t.Fatalf("ChooseBackend(%q): %v", kind, err)
		}
		if s.Swarm() != "sw" {
			t.Errorf("Swarm() = %q, want sw", s.Swarm())
		}
	}
}

// TestChooseBackendErrors — the recovered verbatim refusals. Spanner is
// compiled out in the analyzed build; an unknown kind names a newer
// version's backend.
func TestChooseBackendErrors(t *testing.T) {
	_, err := ChooseBackend("spanner", board.BackendOptions{})
	if err == nil || !strings.HasPrefix(err.Error(), "spanner boards are not supported in this build:") {
		t.Errorf("spanner error = %v, want the recovered prefix", err)
	}
	_, err = ChooseBackend("grpcboard", board.BackendOptions{})
	if err == nil || !strings.HasPrefix(err.Error(), `unknown board backend "grpcboard", from a newer version:`) {
		t.Errorf("unknown-backend error = %v, want the recovered prefix", err)
	}
}
