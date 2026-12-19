// Package main tests — the member's `done` gate.
//
// Finding 1 (06-reports/FLEET-GAP-LEDGER.md): the member settles a claimed
// task as `done` ONLY when the engine produced a final answer. A turn that
// ends without one surfaces ErrNoFinalAnswer, and the member hands the task
// back with a checkpoint note instead of declaring success — `done` unlocks
// dependents.
package main

import (
	"context"
	"errors"
	"os"
	"path/filepath"
	"testing"

	"github.com/maceip/gg/orchestrator/cortex"
	"github.com/maceip/gg/orchestrator/cortex/config"
	"github.com/maceip/gg/orchestrator/cortex/core/native_swarm/member"
	"github.com/maceip/gg/orchestrator/cortex/policyguardian"
	"github.com/maceip/gg/orchestrator/cortex/tools"
)

// scriptBackend replays fixed responses — same shape as cortex's scripted
// tests: the member's engine is real, only its brain is scripted.
type scriptBackend struct {
	responses []cortex.ModelResponse
	calls     int
}

func (m *scriptBackend) Complete(_ context.Context, _ cortex.ModelRequest) (*cortex.ModelResponse, error) {
	m.calls++
	if m.calls > len(m.responses) {
		return &cortex.ModelResponse{}, nil
	}
	r := m.responses[m.calls-1]
	return &r, nil
}

type allowJudge struct{}

func (allowJudge) AskJudge(context.Context, map[string]any, float64) bool { return true }

// TestMemberRunnerRefusesUnfinishedTurn — a turn that never produces a
// final answer must come back as ErrNoFinalAnswer (the member releases with
// a checkpoint), never as the summary the member reports done.
func TestMemberRunnerRefusesUnfinishedTurn(t *testing.T) {
	workspace := t.TempDir()
	if err := os.WriteFile(filepath.Join(workspace, "notes.txt"), []byte("sea lion"), 0o644); err != nil {
		t.Fatal(err)
	}
	toolCall := "```tool_call\n{\"name\": \"read_file\", \"args\": {\"path\": \"notes.txt\"}}\n```"
	responses := make([]cortex.ModelResponse, 25) // > MaxSteps: tools forever, never an answer
	for i := range responses {
		responses[i] = cortex.ModelResponse{Text: toolCall}
	}

	reg := tools.New(workspace, true)
	mgr := cortex.NewManager(&scriptBackend{responses: responses},
		policyguardian.New(allowJudge{}), reg, config.Default(), nil, t.TempDir())

	var checkpoints []string
	note := func(body string) error { checkpoints = append(checkpoints, body); return nil }

	_, err := (memberRunner{mgr: mgr}).RunTask(context.Background(),
		member.Task{ID: "t-1", Title: "probe", Body: "do the work"}, note)
	if !errors.Is(err, cortex.ErrNoFinalAnswer) {
		t.Fatalf("RunTask err = %v, want cortex.ErrNoFinalAnswer — the member must NOT report a task done when the turn produced no final answer", err)
	}
	if len(checkpoints) == 0 {
		t.Error("failed turn left no checkpoint note for the successor")
	}
}
