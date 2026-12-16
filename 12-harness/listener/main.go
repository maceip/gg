// main.go — jetski-harness listener.
//
// Reconstitution harness for the Antigravity `language_server` ("Jetski"):
// every remote call the binary makes is redirected (hosts + this listener)
// and answered locally. Model inference is served from an upstream the
// operator owns — "our own agents" — while telemetry, fleet control, and
// every other remote surface sink into the capture log.
//
// Design grounded in static analysis of the installed binary (2.41.1):
//   - gateway env family: AGY_LLM_GATEWAY_{URL,CA_CERT,WIRE_PROTOCOL,MODELS,
//     TIER_FLASH_LITE,TIER_FLASH,TIER_PRO,API_KEY,...}
//   - "Configure AGY_CA_CERT or HTTPS_PROXY for corporate proxy and TLS
//     certificate setup." (CLI self-documentation)
//   - wire codecs compiled in: openai_go/v3, anthropicconverter, geminiapi
//   - model ladder: Static → Gateway → CCPA → Gemini → Beyond, admin
//     TieredModelConfig on top; Tier 3 = gateway discovery, Tier 4 = default
//
// Stdlib only. No network access needed at build time.
package main

import (
	"crypto/tls"
	"crypto/x509"
	"encoding/json"
	"flag"
	"io"
	"log"
	"net"
	"net/http"
	"os"
	"strings"
	"sync/atomic"
	"time"
)

type server struct {
	backend *backend
	store   *certStore
	stats   struct {
		sunk   atomic.Int64
		proxied atomic.Int64
		start  time.Time
	}
}

func main() {
	var (
		addr       = flag.String("addr", envOr("JETSKI_HARNESS_ADDR", ":8443"), "TLS listen address (SNI cert per host)")
		plain      = flag.String("plain", envOr("JETSKI_HARNESS_PLAIN", ""), "optional plain-HTTP listen address (http base URL for gateway)")
		certs      = flag.String("certs", envOr("JETSKI_HARNESS_CERTS", "certs"), "cert dir; ca.pem/ca.key created here on first run")
		captureDir = flag.String("capture", envOr("JETSKI_HARNESS_CAPTURE", "capture"), "JSONL capture dir (local audit record)")
		upstream   = flag.String("upstream", envOr("JETSKI_HARNESS_UPSTREAM", ""), "upstream model endpoint owned by the operator (OpenAI-compatible, e.g. your agent service)")
		upstreamKey = flag.String("upstream-key", envOr("JETSKI_HARNESS_UPSTREAM_KEY", os.Getenv("JETSKI_HARNESS_API_KEY")), "bearer key for the upstream")
		modelsList = flag.String("models", envOr("JETSKI_HARNESS_MODELS", ""), "comma-separated pinned model catalog (mirrors AGY_LLM_GATEWAY_MODELS)")
	)
	flag.Parse()

	srv := &server{}
	var err error
	srv.backend, err = newBackend(*upstream, *upstreamKey, *captureDir, splitModels(*modelsList))
	if err != nil {
		log.Fatal(err)
	}
	srv.store, err = newCertStore(*certs)
	if err != nil {
		log.Fatalf("cert store: %v", err)
	}
	srv.stats.start = time.Now()

	// The mux: explicit model/catalog routes first, sink catches the rest.
	mux := http.NewServeMux()
	mux.HandleFunc("/healthz", srv.healthz)
	mux.HandleFunc("/stats", srv.statsHandler)

	// OpenAI-compatible (openai_go/v3 codec)
	mux.HandleFunc("/v1/chat/completions", srv.modelProxy)
	mux.HandleFunc("/v1/completions", srv.modelProxy)
	mux.HandleFunc("/v1/responses", srv.modelProxy)
	mux.HandleFunc("/v1/embeddings", srv.modelProxy)
	mux.HandleFunc("/v1/models", srv.modelsListHandler("openai"))

	// Anthropic Messages API (anthropicconverter codec)
	mux.HandleFunc("/v1/messages", srv.modelProxy)
	mux.HandleFunc("/v1/messages/count_tokens", srv.countTokens)

	// Gemini API (geminiapi codec): model discovery + generate
	mux.HandleFunc("/v1beta/models", srv.mixedList)          // GET -> list, subpaths handled below
	mux.HandleFunc("/v1beta/", srv.geminiGenerate)           // .../models/<m>:generateContent | :streamGenerateContent | :countTokens
	mux.HandleFunc("/v1/projects/", srv.vertexGenerate)      // Vertex AI shape: /v1/projects/*/locations/*/...
	mux.HandleFunc("/v1/", srv.modelsListHandler("openai"))  // some clients probe /v1/models via prefix

	// Everything else: contained sink (telemetry, gRPC, clearcut, oauth...).
	mux.HandleFunc("/", srv.sinkHandler)

	if *plain != "" {
		go func() {
			log.Printf("[harness] plain HTTP  (gateway base URL can be http://127.0.0.1%s) ", *plain)
			// h2c not needed: plain listener serves the JSON model APIs only.
			log.Fatal(http.ListenAndServe(*plain, mux))
		}()
	}

	tlsCfg := &tls.Config{
		GetCertificate: func(hi *tls.ClientHelloInfo) (*tls.Certificate, error) {
			name := hi.ServerName
			if name == "" || net.ParseIP(name) != nil {
				// IP dial (hosts redirect): fall back to the request Host if
				// the client sends no SNI — derive a cert for 127.0.0.1 use.
				name = "harness.invalid"
			}
			return srv.store.ensureLeaf(name)
		},
		NextProtos: []string{"h2", "http/1.1"},
	}
	if srv.store.ca != nil {
		// Trust our own CA pool (client cert validation if mTLS is used).
		pool := x509.NewCertPool()
		pool.AddCert(srv.store.ca)
		tlsCfg.ClientCAs = pool
	}

	httpSrv := &http.Server{
		Addr:              *addr,
		Handler:           mux,
		TLSConfig:         tlsCfg,
		ReadHeaderTimeout: 30 * time.Second,
	}
	log.Printf("[harness] TLS listener on %s — certs in %s (CA: %s)",
		*addr, *certs, *certs+"/ca.pem")
	log.Printf("[harness] upstream=%q models=%q capture=%s",
		orDefault(*upstream, "<unset: model calls will 503>"),
		strings.Join(srv.backend.models, ","), *captureDir)
	hintAddr := strings.TrimPrefix(strings.TrimPrefix(*addr, "0.0.0.0"), "127.0.0.1")
	log.Printf("[harness] point the binary at us: export AGY_LLM_GATEWAY_URL=https://127.0.0.1%s", hintAddr)
	log.Printf("[harness]                        export AGY_LLM_GATEWAY_CA_CERT=%s/ca.pem", *certs)
	log.Fatal(httpSrv.ListenAndServeTLS("", ""))
}

// --- route handlers --------------------------------------------------------

// modelProxy: model calls -> upstream (recorded).
func (s *server) modelProxy(w http.ResponseWriter, r *http.Request) {
	s.stats.proxied.Add(1)
	s.backend.proxyModel(w, r, requestSNI(r))
}

// modelsListHandler renders the pinned catalog in the client's shape.
func (s *server) modelsListHandler(shape string) http.HandlerFunc {
	return func(w http.ResponseWriter, r *http.Request) {
		logf("[harness] catalog request %s %s (shape=%s)", r.Method, r.URL.Path, shape)
		switch shape {
		case "gemini":
			writeJSON(w, s.catalog()["gemini"])
		default:
			writeJSON(w, s.catalog()["openai"])
		}
	}
}

// mixedList: GET /v1beta/models -> Gemini listModels; POSTs fall through.
func (s *server) mixedList(w http.ResponseWriter, r *http.Request) {
	if r.Method == http.MethodGet && r.URL.Path == "/v1beta/models" {
		s.modelsListHandler("gemini")(w, r)
		return
	}
	s.sinkHandler(w, r)
}

// geminiGenerate: /v1beta/models/<model>:<method> — generateContent and
// streamGenerateContent proxy to the upstream; countTokens answers locally
// (a token count is metadata about the request, not model output).
func (s *server) geminiGenerate(w http.ResponseWriter, r *http.Request) {
	p := r.URL.Path
	rest := strings.TrimPrefix(p, "/v1beta/models/")
	if strings.Contains(rest, ":") {
		if strings.Contains(rest, ":countTokens") {
			s.countTokens(w, r)
			return
		}
		s.stats.proxied.Add(1)
		s.backend.proxyModel(w, r, requestSNI(r))
		return
	}
	s.sinkHandler(w, r)
}

// vertexGenerate: Vertex AI publisher-model paths
// (/v1/projects/*/locations/*/publishers/*/models/<m>:generateContent).
func (s *server) vertexGenerate(w http.ResponseWriter, r *http.Request) {
	if strings.Contains(r.URL.Path, ":generateContent") ||
		strings.Contains(r.URL.Path, ":streamGenerateContent") ||
		strings.Contains(r.URL.Path, ":countTokens") {
		if strings.Contains(r.URL.Path, ":countTokens") {
			s.countTokens(w, r)
			return
		}
		s.stats.proxied.Add(1)
		s.backend.proxyModel(w, r, requestSNI(r))
		return
	}
	s.sinkHandler(w, r)
}

// countTokens — local deterministic estimate from request length.
// Marked clearly as an estimate in the response; the binary uses it for
// context budgeting only.
func (s *server) countTokens(w http.ResponseWriter, r *http.Request) {
	body, _ := io.ReadAll(io.LimitReader(r.Body, 32<<20))
	estimate := len(body) / 4
	if estimate < 1 {
		estimate = 1
	}
	writeJSON(w, map[string]any{"totalTokens": estimate, "note": "harness estimate: chars/4"})
}

func (s *server) healthz(w http.ResponseWriter, r *http.Request) {
	writeJSON(w, map[string]any{"ok": true, "upstream_configured": s.backend.configured()})
}

func (s *server) statsHandler(w http.ResponseWriter, r *http.Request) {
	writeJSON(w, map[string]any{
		"uptime_s": int(time.Since(s.stats.start).Seconds()),
		"sunk":     s.stats.sunk.Load(),
		"proxied":  s.stats.proxied.Load(),
		"upstream": s.backend.upstream,
		"models":   s.backend.models,
	})
}

// --- helpers ---------------------------------------------------------------

func requestSNI(r *http.Request) string {
	if r.TLS != nil && r.TLS.ServerName != "" {
		return r.TLS.ServerName
	}
	host := r.Host
	if h, _, err := net.SplitHostPort(host); err == nil {
		host = h
	}
	return host
}

func envOr(k, d string) string {
	if v := os.Getenv(k); v != "" {
		return v
	}
	return d
}

func splitModels(s string) []string {
	if s == "" {
		return nil
	}
	parts := strings.Split(s, ",")
	out := make([]string, 0, len(parts))
	for _, p := range parts {
		if p = strings.TrimSpace(p); p != "" {
			out = append(out, p)
		}
	}
	return out
}

func mustJSON(v any) []byte {
	b, err := json.Marshal(v)
	if err != nil {
		return []byte("{}")
	}
	return b
}

func nowRFC3339() string { return time.Now().UTC().Format(time.RFC3339Nano) }

func logf(format string, args ...any) { log.Printf("[harness] "+format, args...) }
