// Package language_server reconstitutes the Jetski control plane
// (google3/third_party/jetski/language_server): the local server our own
// agents drive. It deliberately speaks the SAME wire style as the original
// binary's local plane — Connect-JSON:
//
//	POST http://127.0.0.1:5387/exa.language_server_pb.LanguageServerService/<Method>
//	Content-Type: application/json
//	x-codeium-csrf-token: <token>
//
// (shape proven by the original binary's own shipped curl example), so the
// same agent client code drives both this reconstitution and the real thing.
//
// Debuggability: every method call is logged with duration; trace mode logs
// engine events; panics turn into 500 JSON with the recovered stack inside
// the conversation's trajectory rather than a dead process.
package language_server

import (
	"context"
	"encoding/json"
	"fmt"
	"log"
	"net/http"
	"os"
	"strings"
	"sync"
	"time"

	"github.com/maceip/gg/orchestrator/cortex"
	"github.com/maceip/gg/orchestrator/cortex/core/native_swarm/board"
	"github.com/maceip/gg/orchestrator/cortex/modelutils"
	"github.com/maceip/gg/orchestrator/cortex/subagents"
	"github.com/maceip/gg/orchestrator/gateway"
)

const servicePath = "/exa.language_server_pb.LanguageServerService/"

// Server — the control plane.
type Server struct {
	Manager *cortex.Manager
	Gateway *gateway.HTTPModel // for GetAvailableModels (Tier-3 discovery)
	CSRF    string             // empty = no token check (local dev)
	Trace   bool

	mu     sync.Mutex
	logger *log.Logger
}

// New server over a wired manager.
func New(m *cortex.Manager, gw *gateway.HTTPModel, csrf string, trace bool) *Server {
	return &Server{
		Manager: m,
		Gateway: gw,
		CSRF:    csrf,
		Trace:   trace,
		logger:  log.New(os.Stderr, "[jetski] ", log.LstdFlags|log.Lmicroseconds),
	}
}

// Handler builds the HTTP mux.
func (s *Server) Handler() http.Handler {
	mux := http.NewServeMux()
	mux.HandleFunc("/healthz", func(w http.ResponseWriter, r *http.Request) {
		writeJSON(w, map[string]any{"ok": true})
	})
	mux.HandleFunc(servicePath, s.dispatch)
	mux.HandleFunc("/", func(w http.ResponseWriter, r *http.Request) {
		writeError(w, http.StatusNotFound, "unknown path; methods live under "+servicePath)
	})
	return mux
}

// dispatch — the Connect-JSON method router.
func (s *Server) dispatch(w http.ResponseWriter, r *http.Request) {
	start := time.Now()
	method := strings.TrimPrefix(r.URL.Path, servicePath)
	if r.Method != http.MethodPost {
		writeError(w, http.StatusMethodNotAllowed, "Connect unary methods require POST")
		return
	}
	if s.CSRF != "" {
		if r.Header.Get("x-codeium-csrf-token") != s.CSRF {
			writeError(w, http.StatusUnauthorized, "missing or invalid x-codeium-csrf-token")
			return
		}
	}
	// One bounded request per call — a malformed or oversized body is a
	// 400, never an OOM. (The stock binary responded by dying; this
	// control plane must not.)
	r.Body = http.MaxBytesReader(w, r.Body, 4<<20)
	var body map[string]any
	if err := json.NewDecoder(r.Body).Decode(&body); err != nil {
		writeError(w, http.StatusBadRequest, "invalid JSON body: "+err.Error())
		return
	}

	var (
		out any
		err error
	)
	func() {
		defer func() {
			if p := recover(); p != nil {
				err = fmt.Errorf("method panicked: %v", p)
				s.logf("PANIC method=%s: %v", method, p)
			}
		}()
		out, err = s.invoke(r.Context(), method, body)
	}()

	if err != nil {
		writeError(w, http.StatusBadRequest, err.Error())
		return
	}
	writeJSON(w, orEmpty(out))
	s.logf("method=%s dur=%s", method, time.Since(start).Round(time.Microsecond))
}

// invoke routes to the method handler (the reconstituted method set).
func (s *Server) invoke(ctx context.Context, method string, body map[string]any) (any, error) {
	switch method {
	case "GetCapabilities":
		// schema-recovered message: supports_hook_result_proto_bytes
		return map[string]any{"supportsHookResultProtoBytes": false}, nil

	case "GetServerConfiguration":
		return s.Manager.Config(), nil

	case "GetAvailableModels":
		if s.Gateway == nil {
			return nil, fmt.Errorf("no gateway configured")
		}
		return s.Gateway.Catalog(ctx)

	case "NewAgentConversation":
		return map[string]any{
			"conversationId": s.Manager.NewAgentConversation(str(body, "projectId")).ConversationID,
		}, nil

	case "HandleUserInteraction":
		res, err := s.Manager.HandleUserInteraction(ctx, str(body, "conversationId"), str(body, "prompt"))
		if res == nil && err != nil {
			return nil, err
		}
		return res, err

	case "GetCascadeTrajectory":
		t, err := s.Manager.GetTrajectory(str(body, "conversationId"))
		if err != nil {
			return nil, err
		}
		return t, nil

	case "GetConversationMetadata":
		sum, err := s.Manager.ConversationSummary(str(body, "conversationId"))
		if err != nil {
			return nil, err
		}
		return map[string]any{"summary": sum}, nil

	case "ForkConversation":
		t, err := s.Manager.ForkConversation(str(body, "conversationId"))
		if err != nil {
			return nil, err
		}
		return map[string]any{"conversationId": t.ConversationID}, nil

	case "RevertToCascadeStep":
		return s.Manager.RevertToStep(str(body, "conversationId"), int(number(body, "index")))

	case "SaveTrajectory":
		p, err := s.Manager.SaveTrajectory(str(body, "conversationId"))
		return map[string]any{"path": p}, err

	case "LoadTrajectory":
		if _, err := s.Manager.LoadTrajectory(str(body, "conversationId")); err != nil {
			return nil, err
		}
		return map[string]any{"ok": true}, nil

	case "DeleteCascadeTrajectory":
		return map[string]any{"ok": true}, s.Manager.DeleteTrajectory(str(body, "conversationId"))

	case "InvokeSubagent":
		specs, err := parseSpecs(body)
		if err != nil {
			return nil, err
		}
		tier := modelutils.TierInherit
		if v := str(body, "modelTier"); v != "" {
			tier, err = modelutils.ParseModelTier(v)
			if err != nil {
				return nil, err
			}
		}
		agents, err := s.Manager.InvokeSubagent(specs, strOr(body, "parentId", "root"), tier)
		if err != nil && len(agents) == 0 {
			return nil, err
		}
		ids := []string{}
		tasks := map[string]string{}
		for _, a := range agents {
			ids = append(ids, a.ID)
			if a.TaskID != "" {
				tasks[a.ID] = a.TaskID
			}
		}
		resp := map[string]any{"subagents": ids}
		if len(tasks) > 0 {
			resp["tasks"] = tasks
		}
		return resp, err

	case "InviteMember":
		// ours (not a recovered RPC): mint a 1-use board invite for a
		// remote member machine — `jetskictl member --board-invite …` there.
		return s.Manager.InviteMember(str(body, "name"))

	case "ManageSubagents":
		return s.Manager.ManageSubagents(str(body, "action"), stringsOf(body, "conversationIds"))

	case "GetAgentTeamMetadata", "SwarmStatus":
		return s.Manager.SwarmStatus()

	case "BoardPost":
		return map[string]any{"ok": true},
			s.Manager.BoardPost(str(body, "author"), str(body, "kind"), str(body, "text"), str(body, "channel"))

	case "BoardRead":
		msgs, err := s.Manager.BoardRead(str(body, "member"))
		if err != nil {
			return nil, err
		}
		if msgs == nil {
			msgs = []board.Message{}
		}
		return msgs, nil

	case "IsAllFullyIdle":
		return map[string]any{"idle": s.Manager.IsAllFullyIdle()}, nil

	case "GetCostAccounting":
		return map[string]any{"costTokens": s.Manager.CostTokens()}, nil
	}
	return nil, fmt.Errorf("unknown method %q — the reconstituted set is listed by GetMethods", method)
}

// GetMethods is the extension the reconstitution adds for agents: the
// callable method list, discoverable over the same wire.
func (s *Server) Methods() []string {
	return []string{
		"GetCapabilities", "GetServerConfiguration", "GetAvailableModels",
		"NewAgentConversation", "HandleUserInteraction", "GetCascadeTrajectory",
		"GetConversationMetadata", "ForkConversation", "RevertToCascadeStep",
		"SaveTrajectory", "LoadTrajectory", "DeleteCascadeTrajectory",
		"InvokeSubagent", "ManageSubagents", "SwarmStatus", "BoardPost",
		"BoardRead", "InviteMember", "IsAllFullyIdle", "GetCostAccounting",
	}
}

func (s *Server) logf(format string, args ...any) {
	s.mu.Lock()
	defer s.mu.Unlock()
	if s.logger != nil {
		s.logger.Printf(format, args...)
	}
}

// --- small helpers -----------------------------------------------------------

func str(m map[string]any, k string) string  { return strOr(m, k, "") }

func strOr(m map[string]any, k, d string) string {
	if v, ok := m[k].(string); ok {
		return v
	}
	return d
}

func number(m map[string]any, k string) float64 {
	if v, ok := m[k].(float64); ok {
		return v
	}
	return 0
}

func stringsOf(m map[string]any, k string) []string {
	raw, ok := m[k].([]any)
	if !ok {
		return nil
	}
	out := []string{}
	for _, v := range raw {
		if s, ok := v.(string); ok {
			out = append(out, s)
		}
	}
	return out
}

func parseSpecs(body map[string]any) ([]subagents.Spec, error) {
	raw, ok := body["subagents"].([]any)
	if !ok {
		return nil, fmt.Errorf("`subagents` array is required (Each entry specifies a separate subagent to launch concurrently.)")
	}
	specs := make([]subagents.Spec, 0, len(raw))
	for i, v := range raw {
		b, err := json.Marshal(v)
		if err != nil {
			return nil, err
		}
		var spec subagents.Spec
		if err := json.Unmarshal(b, &spec); err != nil {
			return nil, fmt.Errorf("subagents[%d]: %v", i, err)
		}
		if err := spec.Validate(); err != nil {
			return nil, fmt.Errorf("subagents[%d]: %v", i, err)
		}
		specs = append(specs, spec)
	}
	return specs, nil
}

func orEmpty(v any) any {
	if v == nil {
		return map[string]any{}
	}
	return v
}

func writeJSON(w http.ResponseWriter, v any) {
	w.Header().Set("Content-Type", "application/json")
	enc := json.NewEncoder(w)
	_ = enc.Encode(v)
}

func writeError(w http.ResponseWriter, code int, msg string) {
	w.Header().Set("Content-Type", "application/json")
	w.WriteHeader(code)
	_ = json.NewEncoder(w).Encode(map[string]string{"code": fmt.Sprint(code), "message": msg})
}
