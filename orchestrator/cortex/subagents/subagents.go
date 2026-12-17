// Package subagents reconstitutes google3/third_party/jetski/cortex/subagents
// (ProtoStoreSubagentHub) and the recovered spawn policy:
//
//   - "## When to Spawn / Consider spawning a new agent in these situations"
//   - "## When not to Spawn"
//   - "Maximum agent limit (`128`) has been reached"
//   - "Agents your subagents spawn don't count." (grandchildren don't count)
//   - invoke_subagent schema: role 2-5 words, SystemPrompt minLength 1,
//     workspace inherit|branch|share, model inherit|named_model
//   - "a killed worker cannot be revived"; kill cascades to descendants
package subagents

import (
	"fmt"
	"sync"

	"github.com/maceip/gg/orchestrator/cortex/core/native_swarm/board"
	"github.com/maceip/gg/orchestrator/cortex/modelutils"
)

// MaxAgents — "Maximum agent limit (128) has been reached".
const MaxAgents = 128

// SpawnPolicy — "Spawn policy: orchestrator_only".
const SpawnPolicy = "orchestrator_only"

// SuccessionSpawnLimit — Teamwork "Spawn count: [N] / 16".
const SuccessionSpawnLimit = 16

// WhenToSpawn — verbatim recovered decision table.
var WhenToSpawn = [][2]string{
	{"Task can be split into independent parallel subtasks", "Spawn multiple agents for parallel processing"},
	{"Different capabilities are needed", "Spawn an agent with the corresponding role"},
	{"Current agent's context is nearing exhaustion", "Spawn a new agent to take over (via handoff)"},
	{"Independent review is needed", "Spawn a reviewer agent"},
	{"Adversarial stress-testing is needed", "Spawn a critic agent"},
	{"Current agent is stuck (see Fault Tolerance)", "Spawn a replacement agent"},
}

// WhenNotToSpawn — verbatim recovered veto table.
var WhenNotToSpawn = []string{
	"Task is simple enough for the current agent to complete alone",
	"Maximum agent limit (`128`) has been reached",
	"Subtasks are highly coupled, parallelization benefit is low",
	"Spawn overhead (context preparation, handoff) exceeds the benefit",
}

// Spec — `cortex/shared.SubagentEntry` (invoke_subagent schema).
type Spec struct {
	Role         string `json:"role"`    // "A 2-5 word description... job title, e.g. 'Codebase Researcher'"
	SystemPrompt string `json:"systemPrompt"`
	Workspace    string `json:"workspace"`            // inherit | branch | share
	ModelOption  string `json:"modelOption"`          // inherit | named_model
	ModelName    string `json:"modelName,omitempty"`  // required when named_model
}

// Validate enforces the recovered jsonschema constraints. Empty workspace /
// modelOption carry the schema defaults (inherit) and are validated as such.
func (s Spec) Validate() error {
	words := 0
	for range splitWords(s.Role) {
		words++
	}
	if words < 2 || words > 5 {
		return fmt.Errorf("agent name %q is invalid: role must be a 2-5 word job title", s.Role)
	}
	if s.SystemPrompt == "" {
		return fmt.Errorf("SystemPrompt is required, minLength=1")
	}
	workspace := s.Workspace
	if workspace == "" {
		workspace = "inherit"
	}
	switch workspace {
	case "inherit", "branch", "share":
	default:
		return fmt.Errorf("unknown workspace mode %q", s.Workspace)
	}
	option := s.ModelOption
	if option == "" {
		option = "inherit"
	}
	switch option {
	case "inherit":
	case "named_model":
		if s.ModelName == "" {
			return fmt.Errorf("invoke_subagent: model option is missing model_name")
		}
		if isReservedTier(s.ModelName) {
			return fmt.Errorf("invoke_subagent: model option name %q is reserved; use inherit instead", s.ModelName)
		}
	default:
		return fmt.Errorf("invoke_subagent: model option must set either inherit or named_model")
	}
	return nil
}

func isReservedTier(name string) bool {
	switch name {
	case "inherit", "flash", "pro", "flash_lite":
		return true
	}
	return false
}

func splitWords(s string) []string {
	var out []string
	cur := ""
	for _, r := range s {
		if r == ' ' || r == '\t' {
			if cur != "" {
				out = append(out, cur)
				cur = ""
			}
			continue
		}
		cur += string(r)
	}
	if cur != "" {
		out = append(out, cur)
	}
	return out
}

// State — the subagent state machine
// (`json:"state" jsonschema:"enum=running,enum=idle,..."`).
const (
	StateRunning           = "running"
	StateIdle              = "idle"
	StateWaitingForInput   = "waiting_for_input"
	StateWaitingDependents = "waiting_for_dependents"
	StateWaitingMessage    = "waiting_for_message"
	StateCanceling         = "canceling"
	StateErrored           = "errored"
)

// Subagent — one launched worker (launchSubagent gives an isolated workspace).
type Subagent struct {
	ID         string             `json:"id"`
	Spec       Spec               `json:"spec"`
	ParentID   string             `json:"parentId"`
	State      string             `json:"state"`
	Workspace  string             `json:"workspace"`
	ModelTier  modelutils.ModelTier `json:"modelTier"`
	Killed     bool               `json:"killed"`
	Progress   string             `json:"progress,omitempty"`
	TaskID     string             `json:"taskId,omitempty"` // ours: the board task when this worker runs on a remote member
}

// Hub — subagents.ProtoStoreSubagentHub.
type Hub struct {
	mu     sync.Mutex
	agents map[string]*Subagent
	next   int
	Board  board.Store
}

// NewHub. Board may be nil; swarm wiring happens at the manager level.
func NewHub(b board.Store) *Hub {
	return &Hub{agents: map[string]*Subagent{}, Board: b}
}

// Spawn — InvokeSubagentHandler.launchSubagent.
func (h *Hub) Spawn(spec Spec, parentID string, modelTier modelutils.ModelTier) (*Subagent, error) {
	if err := spec.Validate(); err != nil {
		return nil, err
	}
	if spec.Workspace == "" {
		spec.Workspace = "inherit"
	}
	if spec.ModelOption == "" {
		spec.ModelOption = "inherit"
	}
	h.mu.Lock()
	defer h.mu.Unlock()
	if len(h.agents) >= MaxAgents {
		return nil, fmt.Errorf("Maximum agent limit (%d) has been reached", MaxAgents)
	}
	if spec.ModelOption == "named_model" {
		modelTier = modelutils.ModelTier(spec.ModelName)
	} else if modelTier == modelutils.Unspecified {
		return nil, &modelutils.ErrParentUnspecified{Subagent: spec.Role}
	}
	h.next++
	a := &Subagent{
		ID:        fmt.Sprintf("sub-%03d", h.next),
		Spec:      spec,
		ParentID:  parentID,
		State:     StateRunning,
		Workspace: spec.Workspace,
		ModelTier: modelTier,
	}
	h.agents[a.ID] = a
	return a, nil
}

// Count — grandchildren don't count toward the 128 cap
// ("Agents your subagents spawn don't count."), so this is the flat count of
// live agents owned by this hub.
func (h *Hub) Count() int {
	h.mu.Lock()
	defer h.mu.Unlock()
	n := 0
	for _, a := range h.agents {
		if !a.Killed {
			n++
		}
	}
	return n
}

// Get — "agent %q not found in conversation directory"; killed agents are
// returned (markings visible) because "a killed worker cannot be revived".
func (h *Hub) Get(id string) (*Subagent, error) {
	h.mu.Lock()
	defer h.mu.Unlock()
	a, ok := h.agents[id]
	if !ok {
		return nil, fmt.Errorf("agent %q not found in conversation directory", id)
	}
	return a, nil
}

// List live agents, optionally filtered by parent.
func (h *Hub) List(parentID string) []*Subagent {
	h.mu.Lock()
	defer h.mu.Unlock()
	var out []*Subagent
	for _, a := range h.agents {
		if a.Killed {
			continue
		}
		if parentID != "" && a.ParentID != parentID {
			continue
		}
		out = append(out, a)
	}
	return out
}

// Kill — handleKill: cascades to "and all their descendants".
func (h *Hub) Kill(id string) error {
	h.mu.Lock()
	defer h.mu.Unlock()
	if _, ok := h.agents[id]; !ok {
		return fmt.Errorf("agent %q not found in conversation directory", id)
	}
	victims := map[string]bool{id: true}
	changed := true
	for changed {
		changed = false
		for _, a := range h.agents {
			if victims[a.ParentID] && !victims[a.ID] {
				victims[a.ID] = true
				changed = true
			}
		}
	}
	for v := range victims {
		h.agents[v].Killed = true
		if h.agents[v].State != StateErrored {
			h.agents[v].State = StateCanceling
		}
	}
	return nil
}

// MarkKilled — subagents.(*ProtoStoreSubagentHub).MarkKilled (disassembled
// at 05-disassembly/*MarkKilled.s): terminal state bookkeeping mirrored onto
// the board member.
func (h *Hub) MarkKilled(id string) error {
	if err := h.Kill(id); err != nil {
		return err
	}
	if h.Board != nil {
		_ = h.Board.MarkKilled(id) // board membership is optional at kill time
	}
	return nil
}

// KillAll — handleKillAll.
func (h *Hub) KillAll() {
	h.mu.Lock()
	defer h.mu.Unlock()
	for _, a := range h.agents {
		a.Killed = true
		if a.State != StateErrored {
			a.State = StateCanceling
		}
	}
}

// IsKilled — CascadeManager.isSubagentKilled.
func (h *Hub) IsKilled(id string) bool {
	h.mu.Lock()
	defer h.mu.Unlock()
	a, ok := h.agents[id]
	return ok && a.Killed
}

// Decision — output of the recovered spawn decision.
type Decision struct {
	Routine  string   `json:"routine"` // "Solo" | "Delegation"
	Triggers []string `json:"triggers,omitempty"`
	Vetoes   []string `json:"vetoes,omitempty"`
	Roles    []string `json:"roles,omitempty"`
	Count    int      `json:"count"`
}

// ShouldSpawn — "State your routine: Before acting, state which routine you
// are executing — Solo or Delegation. Use the Delegation routine unless the
// task is simple."
func (d Decision) ShouldSpawn() bool {
	return d.Routine == "Delegation" && len(d.Vetoes) == 0 && d.Count > 0
}

// Flags — the spawn-decision inputs (mirrors decide_spawn in the analysis
// artifacts; each recovered trigger/veto gets an explicit flag).
type Flags struct {
	Simple           bool
	ParallelOK       bool
	NeedsReview      bool
	NeedsAdversarial bool
	ContextExhausted bool
	Stuck            bool
	CapabilityGap    bool
	Coupled          bool
	CurrentAgents    int
	PinnedCount      int // 0 = derive from roles; "your orchestration pattern specifies an exact count"
}

// Decide — the recovered decision function.
func Decide(f Flags) Decision {
	var triggers, roles []string
	add := func(trigger, role string) {
		triggers = append(triggers, trigger)
		roles = append(roles, role)
	}
	if f.ParallelOK {
		add(WhenToSpawn[0][0], "worker")
	}
	if f.CapabilityGap {
		add(WhenToSpawn[1][0], "specialist")
	}
	if f.ContextExhausted {
		add(WhenToSpawn[2][0], "successor")
	}
	if f.NeedsReview {
		add(WhenToSpawn[3][0], "reviewer")
	}
	if f.NeedsAdversarial {
		add(WhenToSpawn[4][0], "critic")
	}
	if f.Stuck {
		add(WhenToSpawn[5][0], "replacement")
	}

	var vetoes []string
	if f.Simple {
		vetoes = append(vetoes, WhenNotToSpawn[0])
	}
	if f.CurrentAgents >= MaxAgents {
		vetoes = append(vetoes, WhenNotToSpawn[1])
	}
	if f.Coupled {
		vetoes = append(vetoes, WhenNotToSpawn[2])
	}
	if len(triggers) == 0 {
		vetoes = append(vetoes, WhenNotToSpawn[3])
	}

	routine := "Delegation"
	if f.Simple && len(triggers) == 0 {
		routine = "Solo"
	}
	count := f.PinnedCount
	if count == 0 {
		count = len(roles)
	}
	return Decision{Routine: routine, Triggers: triggers, Vetoes: vetoes,
		Roles: roles, Count: count}
}
