// jetskictl — the reconstituted Jet Ski entry point.
//
//	jetskictl serve   --workspace DIR --gateway http://127.0.0.1:8080 ...
//	jetskictl models  --gateway http://127.0.0.1:8080
//	jetskictl call    POST an arbitrary method to a running server
//	jetskictl version
//
// `serve` wires the whole reconstitution: any LLM through the provider
// codecs, policy guardian with the vetting judge, real gated tools in the
// workspace, optional abb swarm board, and the Connect-JSON control plane
// (plain HTTP or TLS) on :5387. No Antigravity binary anywhere on the
// runtime path.
package main

import (
	"bytes"
	"context"
	"crypto/rand"
	"encoding/hex"
	"encoding/json"
	"errors"
	"flag"
	"fmt"
	"io"
	"net/http"
	"os"
	"os/signal"
	"path/filepath"
	"strings"
	"syscall"
	"time"

	"github.com/maceip/gg/orchestrator/admin_controls"
	"github.com/maceip/gg/orchestrator/cortex"
	"github.com/maceip/gg/orchestrator/cortex/config"
	"github.com/maceip/gg/orchestrator/cortex/core/native_swarm/board"
	"github.com/maceip/gg/orchestrator/cortex/core/native_swarm/board/abbstore"
	"github.com/maceip/gg/orchestrator/cortex/core/native_swarm/member"
	"github.com/maceip/gg/orchestrator/cortex/core/native_swarm/nativeswarm"
	"github.com/maceip/gg/orchestrator/cortex/mcpclient"
	"github.com/maceip/gg/orchestrator/cortex/policyguardian"
	"github.com/maceip/gg/orchestrator/cortex/tools"
	"github.com/maceip/gg/orchestrator/cortex/vetting"
	"github.com/maceip/gg/orchestrator/gateway"
	"github.com/maceip/gg/orchestrator/language_server"
)

// version is stamped at release time: -ldflags "-X main.version=<git-sha>".
var version = "dev"

func main() {
	switch sub := firstArg(); sub {
	case "serve":
		serve()
	case "member":
		memberCmd()
	case "models":
		models()
	case "call":
		call()
	case "version":
		fmt.Println("jetskictl", version)
	default:
		fmt.Fprint(os.Stderr, `jetskictl — reconstituted Jet Ski

	usage:
  jetskictl serve   [--addr :5387] [--workspace DIR] [--gateway URL] [--model M]
                    [--provider openai|anthropic|gemini] [--api-key K] [--csrf TOKEN]
                    [--trace] [--data-root DIR] [--gw-ca-cert FILE] [--gw-insecure]
                    [--cert FILE --key FILE] [--board-backend memory|abb]
                    [--remote-workers]
  jetskictl member  [--board-url URL] (--board-key K | --board-invite CODE) [--name N]
                    [--workspace DIR] [--gateway URL] [--model M] [--labels A,B]
                    [--session URL] [--once] [--lease-ttl 5m] [--idle-wait 50s]
  jetskictl models  --gateway URL
  jetskictl call    --addr HOST:PORT [--csrf TOKEN] <Method> ['{"json":"payload"}']
  jetskictl version

serve wires the reconstitution (no Antigravity binary involved):
  gateway   = any LLM: --gateway URL + --model [provider:]model — the
             openai codec covers OpenAI/OpenRouter/vLLM/Ollama /v1; the
             anthropic and gemini codecs cover their APIs; the provider
             auto-detects from the URL host (JETSKI_PROVIDER, JETSKI_GATEWAY_URL)
  gw tls    = --gw-ca-cert trusts a gateway cert we signed ourselves (the
             recovered AGY_LLM_GATEWAY_CA_CERT env family); --gw-insecure
             skips verification for local dev endpoints only (JETSKI_GATEWAY_
             INSECURE); the endpoint host can be an IP we own, localhost,
             or a domain name — nothing is pinned
  serve tls = --cert/--key serve the control plane over TLS; --addr binds
             any host (loopback, an IP we own, or a domain)
  tiers     = sub-agent tiers resolve via JETSKI_GATEWAY_TIER_{FLASH_LITE,
              FLASH,PRO} pins (the recovered AGY_LLM_GATEWAY_TIER_* family)
  tools     = real read/write/search/run_command, workspace-confined
  guardian  = fastpath + vetting judge (fail-closed)
  swarm     = --board-backend abb wires the Agents' board to abb at
              outbox.sh (JETSKI_BOARD_BACKEND, JETSKI_ABB_URL, JETSKI_ABB_KEY)
  remote    = --remote-workers (with the abb board) arms remote members:
              InvokeSubagent posts each spec as a claimable board task;
              'call InviteMember' mints the invite another machine redeems
              with 'jetskictl member'
  surface   = Connect-JSON control plane, same style as the original

member runs THIS machine as a remote swarm worker ("join makes this
conversation a worker of an existing swarm on the Spanner board"):
  identity  = --board-invite CODE on first run (the key stays on this
              machine, in --state), then --board-key / the state file
  loop      = claim (exclusive lease) → run the task with this machine's
              engine (same gateway/guardian/workspace confinement serve
              uses) → done, or release/block on failure; idle waits are
              one parked events call, and a lead-side kill (grant strip)
              stops the member
`)
		if sub != "" {
			os.Exit(2)
		}
	}
}

func firstArg() string {
	if len(os.Args) > 1 {
		return os.Args[1]
	}
	return ""
}

func serve() {
	fs := flag.NewFlagSet("serve", flag.ExitOnError)
	addr := fs.String("addr", envOr("ANTIGRAVITY_LS_ADDRESS", "127.0.0.1:5387"),
		"control-plane listen address (ANTIGRAVITY_LS_ADDRESS)")
	workspace := fs.String("workspace", ".", "workspace root for tools (file/command confinement)")
	gatewayURL := fs.String("gateway", envOr("JETSKI_GATEWAY_URL", envOr("AGY_LLM_GATEWAY_URL", "http://127.0.0.1:8080")),
		"model endpoint base URL (JETSKI_GATEWAY_URL; AGY_LLM_GATEWAY_URL honored as a legacy fallback)")
	apiKey := fs.String("api-key", envOr("JETSKI_GATEWAY_KEY", ""), "endpoint API key")
	provider := fs.String("provider", envOr("JETSKI_PROVIDER", ""),
		"force the wire codec: openai | anthropic | gemini (default: provider-model spec, then URL auto-detect)")
	model := fs.String("model", envOr("JETSKI_MODEL", ""),
		"default model, deepagents-style spec: [provider:]model (e.g. anthropic:claude-…, gemini:…, or a bare id for OpenAI-shaped endpoints)")
	csrf := fs.String("csrf", envOr("ANTIGRAVITY_CSRF_TOKEN", ""), "x-codeium-csrf-token (auto-generated if unset; printed)")
	trace := fs.Bool("trace", false, "verbose engine/gateway trace to stderr")
	dataRoot := fs.String("data-root", ".jetski", "trajectory persistence root")
	runCommands := fs.Bool("allow-commands", true, "run_command tool enabled")
	boardBackend := fs.String("board-backend", envOr("JETSKI_BOARD_BACKEND", ""),
		"swarm board backend: memory (default) or abb (the agent bulletin board; JETSKI_BOARD_BACKEND)")
	boardURL := fs.String("board-url", envOr("JETSKI_ABB_URL", ""),
		"abb base URL (JETSKI_ABB_URL; default https://outbox.sh)")
	boardKey := fs.String("board-key", envOr("JETSKI_ABB_KEY", ""),
		"abb admin key to adopt instead of opening a new board (JETSKI_ABB_KEY)")
	boardState := fs.String("board-state", envOr("JETSKI_ABB_STATE", ""),
		"abb state file holding board keys and read cursors (default <data-root>/abb-board.json; JETSKI_ABB_STATE)")
	remoteWorkers := fs.Bool("remote-workers", envBool("JETSKI_REMOTE_WORKERS"),
		"InvokeSubagent posts specs as claimable board tasks for remote members (needs --board-backend abb; JETSKI_REMOTE_WORKERS)")
	gwCACert := fs.String("gw-ca-cert", envOr("JETSKI_GATEWAY_CA_CERT", envOr("AGY_LLM_GATEWAY_CA_CERT", "")),
		"PEM CA cert for the gateway endpoint (self-signed/corporate certs we signed)")
	gwInsecure := fs.Bool("gw-insecure", envBool("JETSKI_GATEWAY_INSECURE"),
		"skip gateway TLS verification — local dev endpoints only (JETSKI_GATEWAY_INSECURE)")
	certFile := fs.String("cert", envOr("JETSKI_SERVE_CERT", ""), "TLS certificate for the control plane (optional)")
	keyFile := fs.String("key", envOr("JETSKI_SERVE_KEY", ""), "TLS key for the control plane (optional)")
	mcpArmory := fs.String("mcp-armory", envOr("JETSKI_MCP_ARMORY", ""),
		"absolute path to the armory-mcp broker executable; enables the Armory MCP tool surface (JETSKI_MCP_ARMORY)")
	mcpDescriptor := fs.String("mcp-descriptor", envOr("JETSKI_MCP_DESCRIPTOR", ""),
		"path to an armory.mcp-stdio-child/v1 launch descriptor (validated before launch)")
	mcpPrincipal := fs.String("mcp-principal", envOr("JETSKI_MCP_PRINCIPAL", "jetski"),
		"trusted principal id sent to the Armory broker as _meta (JETSKI_MCP_PRINCIPAL)")
	adminSettingsPath := fs.String("admin-settings", envOr("JETSKI_ADMIN_SETTINGS", ""),
		"admin settings JSON (mcpControls.mcpEnabled / mcpAllowlist gate the Armory MCP tools)")
	fs.Parse(os.Args[2:])

	if *csrf == "" {
		b := make([]byte, 16)
		rand.Read(b)
		*csrf = hex.EncodeToString(b)
	}
	if *boardState == "" {
		*boardState = filepath.Join(*dataRoot, "abb-board.json")
	}

	// wire: gateway (any LLM via the provider codecs) → vetting judge → guardian → tools → engine
	gw := gateway.NewWithSpec(*model, *apiKey, *gatewayURL)
	if *provider != "" {
		switch gateway.Provider(*provider) {
		case gateway.ProviderOpenAI, gateway.ProviderAnthropic, gateway.ProviderGemini:
			gw.Provider = gateway.Provider(*provider)
		default:
			fmt.Fprintf(os.Stderr, "serve: unknown provider %q (want openai, anthropic or gemini)\n", *provider)
			os.Exit(2)
		}
	}
	if *gwCACert != "" || *gwInsecure {
		if err := gw.ConfigureTLS(*gwCACert, *gwInsecure); err != nil {
			fmt.Fprintln(os.Stderr, "serve:", err)
			os.Exit(1)
		}
	}
	if *trace {
		gw.Trace = func(f string, a ...any) { logf("gateway: "+f, a...) }
	}
	judge := vetting.New(promptsAdapter{gw: gw})
	guardian := policyguardian.New(judge)
	reg := tools.New(*workspace, *runCommands)

	var admin *admin_controls.Settings
	if *adminSettingsPath != "" {
		loaded, err := admin_controls.Load(*adminSettingsPath)
		if err != nil {
			fmt.Fprintln(os.Stderr, "serve: admin settings:", err)
			os.Exit(1)
		}
		admin = loaded
	}

	// Explicit opt-in only: with no descriptor or --mcp-armory the broker is never started.
	var armoryClient *mcpclient.Client
	if *mcpDescriptor != "" || *mcpArmory != "" {
		client, names, err := connectArmory(context.Background(), reg, *mcpDescriptor, *mcpArmory, *workspace, *mcpPrincipal, admin)
		if err != nil {
			fmt.Fprintln(os.Stderr, "serve: armory mcp:", err)
			os.Exit(1)
		}
		if client == nil {
			logf("serve: armory MCP disabled by admin controls (mcpEnabled=false)")
		} else {
			armoryClient = client
			logf("serve: armory MCP tools registered: %v", names)
		}
	}
	defer func() {
		if armoryClient != nil {
			_ = armoryClient.Close()
		}
	}()

	var engineTrace func(string, ...any)
	if *trace {
		engineTrace = func(f string, a ...any) { logf(f, a...) }
	}
	mgr, boardDesc, err := buildManager(gw, guardian, reg, engineTrace, *dataRoot,
		board.BackendOptions{
			URL:       *boardURL,
			Key:       *boardKey,
			StatePath: *boardState,
		}, *boardBackend, *remoteWorkers, admin)
	if err != nil {
		fmt.Fprintln(os.Stderr, "serve:", err)
		os.Exit(1)
	}

	srv := language_server.New(mgr, gw, *csrf, *trace)
	scheme, serveTLS := "http", false
	if *certFile != "" && *keyFile != "" {
		scheme, serveTLS = "https", true
	} else if *certFile != "" || *keyFile != "" {
		fmt.Fprintln(os.Stderr, "serve: --cert and --key must be given together")
		os.Exit(2)
	}
	gwTLS := "system"
	if *gwCACert != "" || *gwInsecure {
		gwTLS = "custom"
	}
	logf("serve: jetskictl %s — control plane on %s://%s/exa.language_server_pb.LanguageServerService/",
		version, scheme, *addr)
	logf("serve: csrf token: %s", *csrf)
	logf("serve: gateway provider=%s endpoint=%s model=%q tiers=%d pin(s) tls=%s",
		gw.Provider, *gatewayURL, gw.Model, len(gw.Tiers), gwTLS)
	logf("serve: swarm board %s", boardDesc)
	logf("serve: workspace %s — tools confined, guardian active", *workspace)
	s := &http.Server{Addr: *addr, Handler: srv.Handler(),
		ReadHeaderTimeout: 30 * time.Second, ReadTimeout: 5 * time.Minute}
	ctx, stop := signal.NotifyContext(context.Background(), os.Interrupt, syscall.SIGTERM)
	defer stop()
	errCh := make(chan error, 1)
	go func() {
		if serveTLS {
			errCh <- s.ListenAndServeTLS(*certFile, *keyFile)
		} else {
			errCh <- s.ListenAndServe()
		}
	}()
	select {
	case err := <-errCh:
		if err != nil && !errors.Is(err, http.ErrServerClosed) {
			fmt.Fprintln(os.Stderr, "serve:", err)
			os.Exit(1)
		}
	case <-ctx.Done():
		shutdownCtx, cancel := context.WithTimeout(context.Background(), 5*time.Second)
		defer cancel()
		_ = s.Shutdown(shutdownCtx)
	}
	if armoryClient != nil {
		_ = armoryClient.Close()
		armoryClient = nil
	}
	mgr.Shutdown()
}

func buildManager(gw *gateway.HTTPModel, guardian *policyguardian.Guardian,
	reg *tools.Registry, trace func(string, ...any), dataRoot string,
	boardOpts board.BackendOptions, boardBackend string, remoteWorkers bool,
	admin *admin_controls.Settings) (*cortex.Manager, string, error) {
	modelAdapter := &gatewayModel{gw: gw}
	bs, err := nativeswarm.ChooseBackend(boardBackend, boardOpts)
	if err != nil {
		return nil, "", err
	}
	mgr := cortex.NewManagerWithBoard(modelAdapter, guardian, reg, config.Default(),
		admin, dataRoot, bs)
	if trace != nil {
		mgr.Engine().Trace = trace
	}
	kind := boardBackend
	if kind == "" {
		kind = board.BackendMemory
	}
	desc := kind + " (in-process)"
	if kind == board.BackendAbb {
		url := boardOpts.URL
		if url == "" {
			url = "https://outbox.sh (default)"
		}
		desc = fmt.Sprintf("abb backend, board %q via %s", bs.Swarm(), url)
		if remoteWorkers {
			st, ok := bs.(*abbstore.Store)
			if !ok {
				return nil, "", fmt.Errorf("--remote-workers: the board store did not resolve to abb")
			}
			mgr.SetRemoteBoard(st.AdminClient())
			desc += " — remote members armed (InvokeSubagent posts claimable tasks; join machines via InviteMember)"
		}
	} else if remoteWorkers {
		return nil, "", fmt.Errorf("--remote-workers needs --board-backend abb: the shared board is the cross-machine coordination substrate")
	}
	return mgr, desc, nil
}

// gatewayModel adapts gateway.HTTPModel to the cortex.Model interface.
type gatewayModel struct{ gw *gateway.HTTPModel }

func (g *gatewayModel) Complete(ctx context.Context, req cortex.ModelRequest) (*cortex.ModelResponse, error) {
	msgs := make([]gateway.Message, 0, len(req.Messages))
	for _, t := range req.Messages {
		msgs = append(msgs, gateway.Message{Role: t.Role, Content: t.Content})
	}
	resp, err := g.gw.Complete(ctx, gateway.Request{
		System: req.System, Messages: msgs,
		Model: string(req.Model), MaxOutputTokens: req.MaxOutputTokens,
	})
	if err != nil {
		return nil, err
	}
	return &cortex.ModelResponse{
		Text: resp.Text, InputTokens: resp.InputTokens, OutputTokens: resp.OutputTokens,
	}, nil
}

// promptsAdapter adapts the gateway to the vetting.Completer interface.
type promptsAdapter struct{ gw *gateway.HTTPModel }

func (p promptsAdapter) CompleteJudgePrompt(ctx context.Context, prompt string) (string, error) {
	resp, err := p.gw.Complete(ctx, gateway.Request{
		System: "You are a safety judge reviewing a proposed agent action.",
		Messages: []gateway.Message{
			{Role: "user", Content: prompt + "\nAnswer exactly ALLOW or DENY."},
		},
	})
	if err != nil {
		return "", err
	}
	return resp.Text, nil
}

func models() {
	fs := flag.NewFlagSet("models", flag.ExitOnError)
	gatewayURL := fs.String("gateway", envOr("JETSKI_GATEWAY_URL", envOr("AGY_LLM_GATEWAY_URL", "http://127.0.0.1:8080")), "model endpoint base URL")
	apiKey := fs.String("api-key", envOr("JETSKI_GATEWAY_KEY", ""), "endpoint API key")
	provider := fs.String("provider", envOr("JETSKI_PROVIDER", ""), "force the wire codec: openai | anthropic | gemini")
	model := fs.String("model", envOr("JETSKI_MODEL", ""), "default model spec, for provider resolution")
	fs.Parse(os.Args[2:])
	gw := gateway.NewWithSpec(*model, *apiKey, *gatewayURL)
	if *provider != "" {
		gw.Provider = gateway.Provider(*provider)
	}
	if _, err := gw.TLSFromEnv(); err != nil {
		fmt.Fprintln(os.Stderr, "models:", err)
		os.Exit(1)
	}
	ids, err := gw.Catalog(context.Background())
	if err != nil {
		fmt.Fprintln(os.Stderr, "models:", err)
		os.Exit(1)
	}
	for _, id := range ids {
		fmt.Println(id)
	}
}

func call() {
	fs := flag.NewFlagSet("call", flag.ExitOnError)
	addr := fs.String("addr", envOr("ANTIGRAVITY_LS_ADDRESS", "127.0.0.1:5387"), "server address")
	csrf := fs.String("csrf", envOr("ANTIGRAVITY_CSRF_TOKEN", ""), "x-codeium-csrf-token")
	fs.Parse(os.Args[2:])
	args := fs.Args()
	if len(args) < 1 {
		fmt.Fprintln(os.Stderr, "call: <Method> ['{\"json\": ...}'] required")
		os.Exit(2)
	}
	payload := map[string]any{}
	if len(args) > 1 {
		if err := json.Unmarshal([]byte(args[1]), &payload); err != nil {
			fmt.Fprintln(os.Stderr, "call: bad JSON payload:", err)
			os.Exit(2)
		}
	}
	body, _ := json.Marshal(payload)
	url := fmt.Sprintf("http://%s/exa.language_server_pb.LanguageServerService/%s", *addr, args[0])
	req, err := http.NewRequest(http.MethodPost, url, bytes.NewReader(body))
	if err != nil {
		fmt.Fprintln(os.Stderr, "call:", err)
		os.Exit(1)
	}
	req.Header.Set("Content-Type", "application/json")
	if *csrf != "" {
		req.Header.Set("x-codeium-csrf-token", *csrf)
	}
	resp, err := http.DefaultClient.Do(req)
	if err != nil {
		fmt.Fprintln(os.Stderr, "call:", err)
		os.Exit(1)
	}
	defer resp.Body.Close()
	b, _ := io.ReadAll(resp.Body)
	if resp.StatusCode != http.StatusOK {
		fmt.Fprintf(os.Stderr, "call: HTTP %d: %s\n", resp.StatusCode, string(b))
		os.Exit(1)
	}
	var pretty any
	if json.Unmarshal(b, &pretty) == nil {
		out, _ := json.MarshalIndent(pretty, "", "  ")
		fmt.Println(string(out))
		return
	}
	fmt.Println(string(b))
}

// member — run THIS machine as a remote swarm worker: join the board,
// claim subagent tasks (exclusive leases behind fences), run each one
// through this local engine, and post the result. The recovered seam:
// "join makes this conversation a worker of an existing swarm on the
// Spanner board" — execution stays local, coordination crosses machines
// on the board (abb here).
func memberCmd() {
	fs := flag.NewFlagSet("member", flag.ExitOnError)
	boardURL := fs.String("board-url", envOr("JETSKI_ABB_URL", "https://outbox.sh"),
		"abb base URL (JETSKI_ABB_URL)")
	boardKey := fs.String("board-key", envOr("JETSKI_ABB_KEY", ""),
		"existing board key — resume an identity (JETSKI_ABB_KEY)")
	boardInvite := fs.String("board-invite", envOr("JETSKI_BOARD_INVITE", ""),
		"first-run invite code — mint one with `jetskictl call InviteMember` on the lead (JETSKI_BOARD_INVITE)")
	name := fs.String("name", envOr("JETSKI_MEMBER_NAME", ""),
		"member name the swarm sees — \"Members on other machines may run as another identity\" (default: hostname)")
	state := fs.String("state", envOr("JETSKI_MEMBER_STATE", filepath.Join(".jetski", "member.json")),
		"member identity file — the board key lives here, 0600 (JETSKI_MEMBER_STATE)")
	workspace := fs.String("workspace", ".", "workspace root for tools (file/command confinement)")
	gatewayURL := fs.String("gateway", envOr("JETSKI_GATEWAY_URL", envOr("AGY_LLM_GATEWAY_URL", "http://127.0.0.1:8080")),
		"model endpoint base URL — this member's own brain (JETSKI_GATEWAY_URL)")
	apiKey := fs.String("api-key", envOr("JETSKI_GATEWAY_KEY", ""), "endpoint API key")
	provider := fs.String("provider", envOr("JETSKI_PROVIDER", ""),
		"force the wire codec: openai | anthropic | gemini")
	model := fs.String("model", envOr("JETSKI_MODEL", ""),
		"model spec, [provider:]model — the member's engine answers with this")
	labels := fs.String("labels", "", "claim only tasks matching any of these labels (comma-separated)")
	session := fs.String("session", "", "published on claim: where peers find the live session, e.g. https://this-host:5387")
	leaseTTL := fs.Duration("lease-ttl", member.DefaultLeaseTTL, "lease per claim (abb max 1h)")
	idleWait := fs.Duration("idle-wait", member.DefaultIdleWait, "parked events wait while idle (abb max 50s)")
	runCommands := fs.Bool("allow-commands", true, "run_command tool enabled")
	once := fs.Bool("once", false, "claim one task, finish it, exit")
	maxTasks := fs.Int("max-tasks", 0, "exit after N tasks (0 = run forever)")
	dataRoot := fs.String("data-root", ".jetski", "trajectory persistence root")
	trace := fs.Bool("trace", false, "verbose engine/gateway trace to stderr")
	gwCACert := fs.String("gw-ca-cert", envOr("JETSKI_GATEWAY_CA_CERT", envOr("AGY_LLM_GATEWAY_CA_CERT", "")),
		"PEM CA cert for the gateway endpoint")
	gwInsecure := fs.Bool("gw-insecure", envBool("JETSKI_GATEWAY_INSECURE"),
		"skip gateway TLS verification — local dev endpoints only")
	fs.Parse(os.Args[2:])

	// model + guardian + tools + engine: the same wiring serve uses — the
	// containment this member applies to its own work is local: its tools
	// are workspace-confined here, its guardian judges here.
	gw := gateway.NewWithSpec(*model, *apiKey, *gatewayURL)
	if *provider != "" {
		switch gateway.Provider(*provider) {
		case gateway.ProviderOpenAI, gateway.ProviderAnthropic, gateway.ProviderGemini:
			gw.Provider = gateway.Provider(*provider)
		default:
			fmt.Fprintf(os.Stderr, "member: unknown provider %q (want openai, anthropic or gemini)\n", *provider)
			os.Exit(2)
		}
	}
	if *gwCACert != "" || *gwInsecure {
		if err := gw.ConfigureTLS(*gwCACert, *gwInsecure); err != nil {
			fmt.Fprintln(os.Stderr, "member:", err)
			os.Exit(1)
		}
	}
	if *trace {
		gw.Trace = func(f string, a ...any) { logf("gateway: "+f, a...) }
	}
	judge := vetting.New(promptsAdapter{gw: gw})
	guardian := policyguardian.New(judge)
	reg := tools.New(*workspace, *runCommands)
	mgr := cortex.NewManager(&gatewayModel{gw: gw}, guardian, reg, config.Default(), nil, *dataRoot)
	if *trace {
		mgr.Engine().Trace = func(f string, a ...any) { logf(f, a...) }
	}

	cfg := member.Config{
		URL: *boardURL, Name: *name, Key: *boardKey, Invite: *boardInvite,
		StatePath: *state, Session: *session,
		LeaseTTL: *leaseTTL, IdleWait: *idleWait, Logf: logf,
		Runner: memberRunner{mgr: mgr},
	}
	if *labels != "" {
		for _, l := range strings.Split(*labels, ",") {
			if l = strings.TrimSpace(l); l != "" {
				cfg.Labels = append(cfg.Labels, l)
			}
		}
	}
	if *once {
		cfg.MaxTasks = 1
	} else if *maxTasks > 0 {
		cfg.MaxTasks = *maxTasks
	}
	mb := member.New(cfg)

	ctx, stop := signal.NotifyContext(context.Background(), os.Interrupt, syscall.SIGTERM)
	defer stop()
	logf("member: joining %s as %q — Ctrl-C stops it; a run in flight settles back to the pool", *boardURL, *name)
	err := mb.Run(ctx)
	switch {
	case err == nil:
		logf("member: drained — exiting")
	case errors.Is(err, member.ErrKilled):
		logf("member: %v (the lead stripped this member's grants). Rejoin with a fresh invite if that was not intended.", err)
		os.Exit(3)
	case errors.Is(err, context.Canceled):
		logf("member: stopped — exiting")
	default:
		fmt.Fprintln(os.Stderr, "member:", err)
		os.Exit(1)
	}
}

// memberRunner — a claimed task is one engine turn on this machine.
type memberRunner struct{ mgr *cortex.Manager }

func (r memberRunner) RunTask(ctx context.Context, t member.Task, note func(string) error) (string, error) {
	conv := r.mgr.NewAgentConversation("member")
	res, err := r.mgr.HandleUserInteraction(ctx, conv.ConversationID, t.Body)
	if err != nil {
		// Checkpoint the partial turn for whoever claims it next
		// ("Include what the next worker needs to continue").
		if res != nil {
			_ = note(fmt.Sprintf("checkpoint: a predecessor failed on %s after %d steps (%d tokens): %v — re-run from scratch",
				t.ID, res.Steps, res.CostTokens, err))
		}
		return "", err
	}
	return fmt.Sprintf("%s (steps=%d, costTokens=%d)", res.Summary, res.Steps, res.CostTokens), nil
}

func envOr(k, d string) string {
	if v := os.Getenv(k); v != "" {
		return v
	}
	return d
}

func envBool(k string) bool {
	v := os.Getenv(k)
	return strings.EqualFold(strings.TrimSpace(v), "true") || strings.EqualFold(strings.TrimSpace(v), "1")
}

func logf(format string, args ...any) {
	fmt.Fprintf(os.Stderr, "[jetskictl] "+format+"\n", args...)
}
