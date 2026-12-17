// manager.go — `cortex.(*CascadeManager)`: the conversation/execution
// manager — config resolution (admin override on top), trajectory set,
// forking, subagent ownership, swarm wiring, cost accounting. The recovered
// surface is ~150 methods; this reconstitutes the orchestration-relevant
// subset, same names, JSON-friendly shapes for the Connect-JSON server.
package cortex

import (
	"context"
	"fmt"
	"sync"

	"github.com/maceip/gg/orchestrator/admin_controls"
	"github.com/maceip/gg/orchestrator/cortex/config"
	"github.com/maceip/gg/orchestrator/cortex/core/native_swarm/board"
	"github.com/maceip/gg/orchestrator/cortex/core/planexecute"
	"github.com/maceip/gg/orchestrator/cortex/modelutils"
	"github.com/maceip/gg/orchestrator/cortex/policyguardian"
	"github.com/maceip/gg/orchestrator/cortex/subagents"
	"github.com/maceip/gg/orchestrator/cortex/tools"
	"github.com/maceip/gg/orchestrator/cortex/trajectory"
)

// RunResult — one turn's outcome (HandleUserInteraction).
type RunResult struct {
	ConversationID string   `json:"conversationId"`
	Steps          int      `json:"steps"`
	Summary        string   `json:"summary"`
	Verdicts       []string `json:"verdicts"`
	Spawned        []string `json:"spawned,omitempty"`
	CostTokens     int      `json:"costTokens"`
}

// RemoteBoard — ours (not a recovered symbol): the lead-side of the
// remote-member seam over the shared board. The recovered split runs a
// worker's execution on its own machine while coordination crosses
// machines on the board ("join makes this conversation a worker of an
// existing swarm on the Spanner board"); this interface is how the lead
// posts work there and reads it back. abbstore.Client satisfies it.
type RemoteBoard interface {
	// InviteMember mints a 1-use join invite for a member machine.
	InviteMember(name string) (inviteCode, give string, err error)
	// MakeTask posts claimable work; the body is the worker's mission.
	MakeTask(title, body string, labels []string) (taskID string, err error)
	// TaskState reads a task back: state and result ("" until done).
	TaskState(taskID string) (state, result string, err error)
}

// Manager — CascadeManager. Thread-safe: the Connect-JSON server may drive
// it from multiple agent connections.
type Manager struct {
	mu           sync.Mutex
	cfg          config.CascadeConfig
	admin        *admin_controls.Settings
	engine       *Engine
	planExec     *planexecute.Executor
	hub          *subagents.Hub
	board        board.Store
	remote       RemoteBoard
	trajectories map[string]*trajectory.Trajectory
	dataRoot     string
	runningTasks int
	costTokens   int
}

// NewManager wires the whole engine with the default in-process board.
// The model, guardian and tool registry are injected by the caller:
// production points the model at the local listener (gateway.HTTPModel);
// tests inject scripts. Engine() exposes the engine for trace wiring.
func NewManager(model Model, guardian *policyguardian.Guardian, reg *tools.Registry,
	base config.CascadeConfig, admin *admin_controls.Settings, dataRoot string) *Manager {
	return NewManagerWithBoard(model, guardian, reg, base, admin, dataRoot, board.New(""))
}

// NewManagerWithBoard — NewManager with the swarm board Store injected.
// The store comes from nativeswarm.ChooseBackend (memory default; "abb" is
// the networked board served at outbox.sh).
func NewManagerWithBoard(model Model, guardian *policyguardian.Guardian, reg *tools.Registry,
	base config.CascadeConfig, admin *admin_controls.Settings, dataRoot string, b board.Store) *Manager {
	if admin != nil {
		base = admin.OverrideCascadeConfig(base)
	}
	plan := planexecute.New()
	m := &Manager{
		cfg:          base,
		admin:        admin,
		engine:       New(model, guardian, reg),
		planExec:     plan,
		hub:          subagents.NewHub(b),
		board:        b,
		trajectories: map[string]*trajectory.Trajectory{},
		dataRoot:     dataRoot,
	}
	return m
}

// Config — GetResolvedCascadeConfig (snapshot of the resolved config).
func (m *Manager) Config() config.CascadeConfig {
	m.mu.Lock()
	defer m.mu.Unlock()
	return m.cfg
}

// Engine — the wired Cortex engine (trace hookup point for callers).
func (m *Manager) Engine() *Engine { return m.engine }

// NewAgentConversation — newAgentConversation / beginCreation.
func (m *Manager) NewAgentConversation(projectID string) *trajectory.Trajectory {
	m.mu.Lock()
	defer m.mu.Unlock()
	t := trajectory.New(projectID)
	t.SensitivityLevel = m.cfg.SensitivityLevel
	m.trajectories[t.ConversationID] = t
	return t
}

// GetTrajectory — GetTrajectory.
func (m *Manager) GetTrajectory(id string) (*trajectory.Trajectory, error) {
	m.mu.Lock()
	defer m.mu.Unlock()
	t, ok := m.trajectories[id]
	if !ok {
		return nil, fmt.Errorf("trajectory %q not found", id)
	}
	return t, nil
}

// HandleUserInteraction — the turn (config resolved → engine.RunTurn).
func (m *Manager) HandleUserInteraction(ctx context.Context, conversationID, prompt string) (*RunResult, error) {
	m.mu.Lock()
	t, ok := m.trajectories[conversationID]
	cfg := m.cfg
	m.runningTasks++
	m.mu.Unlock()
	if !ok {
		m.mu.Lock()
		m.runningTasks--
		m.mu.Unlock()
		return nil, fmt.Errorf("trajectory %q not found", conversationID)
	}
	defer func() {
		m.mu.Lock()
		m.runningTasks--
		m.mu.Unlock()
	}()

	summary, verdicts, err := m.engine.RunTurn(ctx, t, &cfg, prompt)
	before := t.Count()
	res := &RunResult{
		ConversationID: conversationID,
		Steps:          t.Count(),
		Summary:        summary,
		Verdicts:       verdicts,
	}
	_ = before
	m.mu.Lock()
	for _, s := range t.Snapshot() {
		m.costTokens += s.CostTokens
	}
	res.CostTokens = m.costTokens
	m.mu.Unlock()
	if err != nil {
		return res, err
	}
	return res, nil
}

// ForkConversation — ForkConversation / cloneForkWorkspace:
// "a fork must be taken at a turn boundary".
func (m *Manager) ForkConversation(id string) (*trajectory.Trajectory, error) {
	m.mu.Lock()
	defer m.mu.Unlock()
	src, ok := m.trajectories[id]
	if !ok {
		return nil, fmt.Errorf("trajectory %q not found", id)
	}
	if last := src.Last(); last != nil && !last.IsTerminal() {
		return nil, fmt.Errorf(
			"cannot fork conversation %q at step %d: a fork must be taken at a turn boundary",
			id, src.Count()-1)
	}
	fork := trajectory.New(src.ProjectID)
	fork.SensitivityLevel = src.SensitivityLevel // inheritsSensitivityFrom
	fork.Steps = src.Snapshot()
	m.trajectories[fork.ConversationID] = fork
	return fork, nil
}

// RevertToStep — RevertToStep.
func (m *Manager) RevertToStep(id string, toIndex int) (map[string]any, error) {
	t, err := m.GetTrajectory(id)
	if err != nil {
		return nil, err
	}
	return t.RevertToStep(toIndex)
}

// SaveTrajectory / LoadTrajectory / DeleteTrajectory.
func (m *Manager) SaveTrajectory(id string) (string, error) {
	t, err := m.GetTrajectory(id)
	if err != nil {
		return "", err
	}
	return t.Save(m.dataRoot)
}

func (m *Manager) LoadTrajectory(id string) (*trajectory.Trajectory, error) {
	m.mu.Lock()
	defer m.mu.Unlock()
	t, err := trajectory.Load(m.dataRoot, id)
	if err != nil {
		return nil, err
	}
	m.trajectories[t.ConversationID] = t
	return t, nil
}

func (m *Manager) DeleteTrajectory(id string) error {
	m.mu.Lock()
	t, ok := m.trajectories[id]
	delete(m.trajectories, id)
	m.mu.Unlock()
	if !ok {
		return fmt.Errorf("trajectory %q not found", id)
	}
	return t.Delete(m.dataRoot)
}

// ResidentTrajectoryCount — ResidentTrajectoryCount.
func (m *Manager) ResidentTrajectoryCount() int {
	return trajectory.ResidentCount(m.dataRoot)
}

// ConversationSummary — ConversationSummary.
func (m *Manager) ConversationSummary(id string) (string, error) {
	t, err := m.GetTrajectory(id)
	if err != nil {
		return "", err
	}
	kinds := map[string]int{}
	for _, s := range t.Snapshot() {
		kinds[s.Type]++
	}
	return fmt.Sprintf("conversation %s: %d steps %v sensitivity=%s",
		id, t.Count(), kinds, t.SensitivityLevel), nil
}

// InvokeSubagent — InvokeSubagentHandler.Handle ("Array of subagents to
// invoke. Each entry specifies a separate subagent to launch concurrently.").
// With a RemoteBoard armed (serve --remote-workers), each spec is also
// posted to the shared board as a claimable task: execution lives on a
// remote member's own engine, coordination on the board — the recovered
// join seam, "join makes this conversation a worker of an existing
// swarm on the Spanner board". A remote worker joins the board itself
// (its key must live on ITS machine), so no hosted AddMember happens
// for it here.
func (m *Manager) InvokeSubagent(specs []subagents.Spec, parentID string,
	tier modelutils.ModelTier) ([]*subagents.Subagent, error) {
	if len(specs) == 0 {
		return nil, fmt.Errorf("at least one subagent spec is required")
	}
	if m.admin != nil && m.admin.MultiagentDisabled() {
		return nil, fmt.Errorf("multiagent controls overridden by administrator")
	}
	var out []*subagents.Subagent
	for _, spec := range specs {
		a, err := m.hub.Spawn(spec, parentID, tier)
		if err != nil {
			return out, err
		}
		if m.remote != nil {
			id, err := m.remote.MakeTask(spec.Role,
				remoteMission(spec, a.ID, m.board.Swarm()),
				[]string{"jetski", "subagent"})
			if err != nil {
				a.State = subagents.StateErrored
				return out, err
			}
			a.TaskID = id
		} else if err := m.board.AddMember(board.Member{
			Name: a.ID, Role: spec.Role, Model: string(tier),
			HomeChannel: a.ID, Channels: []string{a.ID, "main"},
		}); err != nil {
			return out, err
		}
		out = append(out, a)
	}
	return out, nil
}

// remoteMission — the task body a remote member executes as its
// conversation prompt (the spec, addressed to the worker).
func remoteMission(spec subagents.Spec, id, swarm string) string {
	model := "inherit (the member's configured model)"
	if spec.ModelOption == "named_model" {
		model = spec.ModelName
	}
	return fmt.Sprintf(`You are %s — a spawned subagent (id %s) of swarm %s, running as a remote member on this machine.

Model requested: %s
Workspace mode: %s

System prompt:
%s`, spec.Role, id, swarm, model, spec.Workspace, spec.SystemPrompt)
}

// SetRemoteBoard — arm remote-member dispatch (serve --remote-workers).
func (m *Manager) SetRemoteBoard(rb RemoteBoard) { m.remote = rb }

// RemoteArmed — whether spawn also dispatches to remote members.
func (m *Manager) RemoteArmed() bool { return m.remote != nil }

// InviteMember — mint a 1-use board invite for a remote member machine
// (the operator carries the give text to that machine and runs
// `jetskictl member --board-invite ...` there).
func (m *Manager) InviteMember(name string) (map[string]any, error) {
	if m.remote == nil {
		return nil, fmt.Errorf("remote members are not configured: serve needs --remote-workers with --board-backend abb")
	}
	code, give, err := m.remote.InviteMember(name)
	if err != nil {
		return nil, err
	}
	return map[string]any{"invite": code, "give": give, "name": name}, nil
}

// ManageSubagents — ManageSubagentsSubHandler.Handle.
func (m *Manager) ManageSubagents(action string, ids []string) ([]map[string]any, error) {
	switch action {
	case "list":
		out := []map[string]any{}
		for _, a := range m.hub.List("") {
			e := map[string]any{
				"id": a.ID, "role": a.Spec.Role, "state": a.State,
				"modelTier": string(a.ModelTier), "workspace": a.Workspace,
			}
			// Remote workers: surface the board task's live state.
			if a.TaskID != "" && m.remote != nil {
				e["taskId"] = a.TaskID
				if state, result, err := m.remote.TaskState(a.TaskID); err == nil {
					e["taskState"] = state
					if state == "done" {
						e["result"] = result
					}
				}
			}
			out = append(out, e)
		}
		return out, nil
	case "list_peers":
		out := []map[string]any{}
		for _, a := range m.hub.List("") {
			out = append(out, map[string]any{"id": a.ID, "parent": a.ParentID})
		}
		return out, nil
	case "kill":
		// MarkKilled (disassembled at 05-disassembly/*MarkKilled.s):
		// the kill cascades to descendants AND mirrors onto the board
		// member — on a shared (abb/Spanner-style) board that strips the
		// killed worker's write access server-side. A restarted process
		// has an empty in-memory hub; the board roster is the durable
		// one, so an id the hub forgot still dies on the board.
		for _, id := range ids {
			if err := m.hub.MarkKilled(id); err != nil {
				if berr := m.board.MarkKilled(id); berr != nil {
					return nil, err
				}
			}
		}
		res := []map[string]any{}
		for _, id := range ids {
			res = append(res, map[string]any{"killed": id})
		}
		return res, nil
	case "kill_all":
		m.hub.KillAll()
		return []map[string]any{{"killed": "*"}}, nil
	}
	return nil, fmt.Errorf("unknown action %q, want one of [list list_peers kill kill_all]", action)
}

// EnsureSwarm — manageSwarmTool.ensureSwarm + ValidateCoordinator.
func (m *Manager) EnsureSwarm() (board.Store, error) {
	if m.board.Coordinator() == "" {
		if err := m.board.SetCoordinator("coordinator"); err != nil {
			return nil, err
		}
		if err := m.board.AddMember(board.Member{Name: "coordinator", Role: "coordinator"}); err != nil {
			return nil, err
		}
	}
	return m.board, nil
}

// SwarmStatus — `swarm{action:"status"}`.
func (m *Manager) SwarmStatus() (map[string]any, error) {
	if _, err := m.EnsureSwarm(); err != nil {
		return nil, err
	}
	return map[string]any{
		"swarmId":     m.board.Swarm(),
		"coordinator": m.board.Coordinator(),
		"members":     m.board.Roster(),
		"messages":    m.board.MessageCount(),
	}, nil
}

// BoardPost / BoardRead — send_message / readBoardTool.
func (m *Manager) BoardPost(author, kind, text, channel string) error {
	_, err := m.board.Post(author, board.MessageKind(kind), text, channel)
	return err
}

func (m *Manager) BoardRead(member string) ([]board.Message, error) {
	return m.board.Read(member)
}

// IsAllFullyIdle — IsAllFullyIdle.
func (m *Manager) IsAllFullyIdle() bool {
	m.mu.Lock()
	defer m.mu.Unlock()
	return m.runningTasks == 0
}

// Shutdown — Shutdown / ForceStopTree.
func (m *Manager) Shutdown() {
	m.hub.KillAll()
}

// CostTokens — cost accounting total.
func (m *Manager) CostTokens() int {
	m.mu.Lock()
	defer m.mu.Unlock()
	return m.costTokens
}
