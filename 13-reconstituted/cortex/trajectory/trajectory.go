// Package trajectory reconstitutes google3/third_party/jetski/cortex/trajectory
// and dbtrajectory: the revertible audit record of a Cascade run.
//
// Modifiability/debuggability notes (the reason this stage exists): every
// struct is plain JSON, every step carries its vetting verdict, and panics
// in the engine are captured as ERROR steps with the recovered Go stack —
// instead of debugging a stripped 200 MB binary.
package trajectory

import (
	"encoding/json"
	"errors"
	"fmt"
	"os"
	"path/filepath"
	"sync"
	"time"

	"crypto/rand"
	"encoding/hex"
)

// StepType — CORTEX_STEP_TYPE_* recovered kinds.
const (
	StepThought          = "THOUGHT"
	StepUserInput        = "USER_INPUT"
	StepToolCall         = "TOOL_CALL"
	StepToolResult       = "TOOL_RESULT"
	StepRunCommand       = "RUN_COMMAND"
	StepFileEdit         = "FILE_EDIT"
	StepInvokeSubagent   = "INVOKE_SUBAGENT"
	StepManageSubagents  = "MANAGE_SUBAGENTS"
	StepSendMessage      = "SEND_MESSAGE"
	StepPlanEnter        = "PLAN_ENTER"
	StepPlanExit         = "PLAN_EXIT"
	StepHandoff          = "HANDOFF"
	StepHandback         = "HANDBACK"
	StepReview           = "REVIEW"
	StepSystem           = "SYSTEM"
	StepError            = "ERROR"
)

// Step status values (TERMINAL_STEP_STATUS in the analysis artifacts).
const (
	StatusCompleted = "COMPLETED"
	StatusCancelled = "CANCELLED"
	StatusFailed    = "FAILED"
	StatusRunning   = "RUNNING"
)

// Step — one recorded execution step. Steps are reversible by default
// (reversible=true is the common case in the recovered semantics); the
// field is stored as Irreversible so the Go zero value matches the default.
type Step struct {
	Index          int            `json:"index"`
	Type           string         `json:"type"`
	ToolName       string         `json:"toolName,omitempty"`
	Args           map[string]any `json:"args,omitempty"`
	Result         any            `json:"result,omitempty"`
	Status         string         `json:"status"`
	Irreversible   bool           `json:"irreversible,omitempty"`
	ModelTier      string         `json:"modelTier,omitempty"`
	CostTokens     int            `json:"costTokens"`
	VettingVerdict string         `json:"vettingVerdict,omitempty"`
	StartedAt      time.Time      `json:"startedAt"`
	FinishedAt     *time.Time     `json:"finishedAt,omitempty"`
}

// IsTerminal — a fork must be taken at a turn boundary
// (recovered: "a fork must be taken at a turn boundary, but step %d has
// non-terminal status %v").
func (s *Step) IsTerminal() bool {
	return s.Status == StatusCompleted || s.Status == StatusCancelled || s.Status == StatusFailed
}

// Trajectory — the conversation's revertible record.
type Trajectory struct {
	mu               sync.Mutex
	ConversationID   string `json:"conversationId"`
	ProjectID        string `json:"projectId"`
	SensitivityLevel string `json:"sensitivityLevel"`
	Steps            []Step `json:"steps"`
	CreatedAt        time.Time `json:"createdAt"`
}

// New with a random conversation ID (uuid-equivalent hex).
func New(projectID string) *Trajectory {
	b := make([]byte, 16)
	rand.Read(b)
	return &Trajectory{
		ConversationID:   hex.EncodeToString(b),
		ProjectID:        projectID,
		SensitivityLevel: "UNSPECIFIED",
		CreatedAt:        time.Now().UTC(),
	}
}

// Append — RecordCortexTrajectoryStep.
func (t *Trajectory) Append(s Step) *Step {
	t.mu.Lock()
	defer t.mu.Unlock()
	s.Index = len(t.Steps)
	if s.StartedAt.IsZero() {
		s.StartedAt = time.Now().UTC()
	}
	if s.FinishedAt == nil {
		now := time.Now().UTC()
		s.FinishedAt = &now
	}
	t.Steps = append(t.Steps, s)
	return &t.Steps[len(t.Steps)-1]
}

// Count of recorded steps.
func (t *Trajectory) Count() int {
	t.mu.Lock()
	defer t.mu.Unlock()
	return len(t.Steps)
}

// Last step, or nil.
func (t *Trajectory) Last() *Step {
	t.mu.Lock()
	defer t.mu.Unlock()
	if len(t.Steps) == 0 {
		return nil
	}
	return &t.Steps[len(t.Steps)-1]
}

// Snapshot — GetTrajectoryForServing (read-only copy of the step list).
func (t *Trajectory) Snapshot() []Step {
	t.mu.Lock()
	defer t.mu.Unlock()
	out := make([]Step, len(t.Steps))
	copy(out, t.Steps)
	return out
}

// RevertPreview — CascadeManager.GetRevertPreview.
func (t *Trajectory) RevertPreview(toIndex int) (map[string]any, error) {
	t.mu.Lock()
	defer t.mu.Unlock()
	if toIndex < 0 || toIndex >= len(t.Steps) {
		return nil, fmt.Errorf("step index %d out of bounds for trajectory of length %d",
			toIndex, len(t.Steps))
	}
	doomed := t.Steps[toIndex+1:]
	irreversible := []int{}
	for _, s := range doomed {
		if s.Irreversible {
			irreversible = append(irreversible, s.Index)
		}
	}
	return map[string]any{
		"targetIndex":             toIndex,
		"stepsRemoved":            len(doomed),
		"irreversibleAmongRemoved": irreversible,
		"safeToRevert":            len(irreversible) == 0,
	}, nil
}

// ErrIrreversible — "local git commits are recoverable; routed because a
// user constraint is active": reversible steps can be dropped, irreversible
// steps cannot be reverted past.
var ErrIrreversible = errors.New("cannot revert past irreversible step(s)")

// RevertToStep — CascadeManager.RevertToStep.
func (t *Trajectory) RevertToStep(toIndex int) (map[string]any, error) {
	preview, err := t.RevertPreview(toIndex)
	if err != nil {
		return nil, err
	}
	if preview["safeToRevert"] != true {
		return preview, ErrIrreversible
	}
	t.mu.Lock()
	defer t.mu.Unlock()
	t.Steps = t.Steps[:toIndex+1]
	return preview, nil
}

// Save — SaveTrajectory: one JSON file per conversation.
func (t *Trajectory) Save(root string) (string, error) {
	t.mu.Lock()
	b, err := json.MarshalIndent(t, "", "  ")
	t.mu.Unlock()
	if err != nil {
		return "", err
	}
	dir := filepath.Join(root, "trajectories")
	if err := os.MkdirAll(dir, 0o755); err != nil {
		return "", err
	}
	path := filepath.Join(dir, t.ConversationID+".json")
	return path, os.WriteFile(path, b, 0o644)
}

// Load — LoadTrajectory.
func Load(root, conversationID string) (*Trajectory, error) {
	b, err := os.ReadFile(filepath.Join(root, "trajectories", conversationID+".json"))
	if err != nil {
		return nil, err
	}
	t := &Trajectory{}
	if err := json.Unmarshal(b, t); err != nil {
		return nil, err
	}
	return t, nil
}

// Delete — DeleteTrajectory.
func (t *Trajectory) Delete(root string) error {
	p := filepath.Join(root, "trajectories", t.ConversationID+".json")
	if _, err := os.Stat(p); errors.Is(err, os.ErrNotExist) {
		return nil
	}
	return os.Remove(p)
}

// ResidentCount — CascadeManager.ResidentTrajectoryCount.
func ResidentCount(root string) int {
	entries, err := os.ReadDir(filepath.Join(root, "trajectories"))
	if err != nil {
		return 0
	}
	n := 0
	for _, e := range entries {
		if filepath.Ext(e.Name()) == ".json" {
			n++
		}
	}
	return n
}
