package gateway

import (
	"context"
	"crypto/ed25519"
	"crypto/rand"
	"crypto/tls"
	"crypto/x509"
	"crypto/x509/pkix"
	"encoding/json"
	"encoding/pem"
	"fmt"
	"io"
	"math/big"
	"net"
	"net/http"
	"net/http/httptest"
	"os"
	"path/filepath"
	"strings"
	"testing"
	"time"
)

func jsonEcho(w http.ResponseWriter, v any) {
	w.Header().Set("Content-Type", "application/json")
	_ = json.NewEncoder(w).Encode(v)
}

func readJSON(t *testing.T, r *http.Request) map[string]any {
	t.Helper()
	b, err := io.ReadAll(r.Body)
	if err != nil {
		t.Fatal(err)
	}
	var m map[string]any
	if err := json.Unmarshal(b, &m); err != nil {
		t.Fatalf("request body is not JSON: %.200s", b)
	}
	return m
}

// TestOpenAIWire — chat-completions roundtrip: auth header, system role,
// usage read-back.
func TestOpenAIWire(t *testing.T) {
	srv := httptest.NewServer(http.HandlerFunc(func(w http.ResponseWriter, r *http.Request) {
		if r.Header.Get("Authorization") != "Bearer sk-test" {
			t.Errorf("Authorization = %q", r.Header.Get("Authorization"))
		}
		switch r.URL.Path {
		case "/v1/models":
			jsonEcho(w, map[string]any{"data": []map[string]any{{"id": "m1"}}})
		case "/v1/chat/completions":
			body := readJSON(t, r)
			if body["model"] != "m1" {
				t.Errorf("model = %v", body["model"])
			}
			msgs := body["messages"].([]any)
			if msgs[0].(map[string]any)["role"] != "system" {
				t.Errorf("system not first: %v", msgs)
			}
			jsonEcho(w, map[string]any{
				"choices": []map[string]any{{
					"message":       map[string]any{"content": "ok"},
					"finish_reason": "stop",
				}},
				"usage": map[string]any{"prompt_tokens": 3, "completion_tokens": 2},
			})
		default:
			t.Errorf("unexpected path %s", r.URL.Path)
		}
	}))
	defer srv.Close()
	m := NewWithSpec("m1", "sk-test", srv.URL)
	if m.Provider != ProviderOpenAI {
		t.Fatalf("Provider = %q, want openai (unknown host auto-detect)", m.Provider)
	}
	ids, err := m.Catalog(context.Background())
	if err != nil || len(ids) != 1 || ids[0] != "m1" {
		t.Fatalf("Catalog = %v, %v", ids, err)
	}
	resp, err := m.Complete(context.Background(), Request{System: "s", Messages: []Message{{Role: "user", Content: "hi"}}})
	if err != nil {
		t.Fatal(err)
	}
	if resp.Text != "ok" || resp.InputTokens != 3 || resp.OutputTokens != 2 || resp.FinishReason != "stop" {
		t.Errorf("Complete = %+v", resp)
	}
}

// TestAnthropicWire — Messages API roundtrip: x-api-key + version headers,
// system as top-level param, content-block text, stop_reason mapping.
func TestAnthropicWire(t *testing.T) {
	srv := httptest.NewServer(http.HandlerFunc(func(w http.ResponseWriter, r *http.Request) {
		if r.Header.Get("x-api-key") != "sk-ant-test" {
			t.Errorf("x-api-key = %q", r.Header.Get("x-api-key"))
		}
		if r.Header.Get("anthropic-version") != "2023-06-01" {
			t.Errorf("anthropic-version = %q", r.Header.Get("anthropic-version"))
		}
		switch r.URL.Path {
		case "/v1/models":
			jsonEcho(w, map[string]any{"data": []map[string]any{{"id": "claude-x"}}})
		case "/v1/messages":
			body := readJSON(t, r)
			if body["system"] != "be brief" {
				t.Errorf("system = %v, want top-level", body["system"])
			}
			if body["model"] != "claude-x" {
				t.Errorf("model = %v", body["model"])
			}
			jsonEcho(w, map[string]any{
				"content":     []map[string]any{{"type": "text", "text": "bonjour"}},
				"stop_reason": "end_turn",
				"usage":       map[string]any{"input_tokens": 5, "output_tokens": 1},
			})
		default:
			t.Errorf("unexpected path %s", r.URL.Path)
		}
	}))
	defer srv.Close()
	m := NewWithSpec("anthropic:claude-x", "sk-ant-test", srv.URL)
	if m.Provider != ProviderAnthropic {
		t.Fatalf("Provider = %q, want anthropic from spec prefix", m.Provider)
	}
	ids, err := m.Catalog(context.Background())
	if err != nil || len(ids) != 1 || ids[0] != "claude-x" {
		t.Fatalf("Catalog = %v, %v", ids, err)
	}
	resp, err := m.Complete(context.Background(), Request{System: "be brief",
		Messages: []Message{{Role: "user", Content: "hi"}}})
	if err != nil {
		t.Fatal(err)
	}
	if resp.Text != "bonjour" || resp.FinishReason != "stop" || resp.InputTokens != 5 {
		t.Errorf("Complete = %+v", resp)
	}
}

// TestGeminiWire — generateContent roundtrip: goog key header, user/model
// roles, systemInstruction, candidates text, STOP → stop.
func TestGeminiWire(t *testing.T) {
	srv := httptest.NewServer(http.HandlerFunc(func(w http.ResponseWriter, r *http.Request) {
		if r.Header.Get("x-goog-api-key") != "g-key" {
			t.Errorf("x-goog-api-key = %q", r.Header.Get("x-goog-api-key"))
		}
		switch {
		case r.URL.Path == "/v1beta/models":
			jsonEcho(w, map[string]any{"models": []map[string]any{{"name": "models/gemini-x"}}})
		case strings.HasSuffix(r.URL.Path, "/v1beta/models/gemini-x:generateContent"):
			if !strings.Contains(r.URL.Path, ":generateContent") {
				t.Errorf("path = %s", r.URL.Path)
			}
			body := readJSON(t, r)
			if body["systemInstruction"] == nil {
				t.Errorf("systemInstruction missing: %v", body)
			}
			contents := body["contents"].([]any)
			second := contents[1].(map[string]any)
			if second["role"] != "model" {
				t.Errorf("assistant not mapped to model role: %v", contents)
			}
			jsonEcho(w, map[string]any{
				"candidates": []map[string]any{{
					"content":      map[string]any{"parts": []map[string]any{{"text": "hola"}}},
					"finishReason": "STOP",
				}},
				"usageMetadata": map[string]any{"promptTokenCount": 7, "candidatesTokenCount": 2},
			})
		default:
			t.Errorf("unexpected path %s", r.URL.Path)
		}
	}))
	defer srv.Close()
	m := NewWithSpec("gemini:gemini-x", "g-key", srv.URL)
	if m.Provider != ProviderGemini {
		t.Fatalf("Provider = %q, want gemini from spec prefix", m.Provider)
	}
	ids, err := m.Catalog(context.Background())
	if err != nil || len(ids) != 1 || ids[0] != "gemini-x" {
		t.Fatalf("Catalog = %v, %v", ids, err)
	}
	resp, err := m.Complete(context.Background(), Request{System: "s",
		Messages: []Message{
			{Role: "user", Content: "hi"},
			{Role: "assistant", Content: "hello"},
		}})
	if err != nil {
		t.Fatal(err)
	}
	if resp.Text != "hola" || resp.FinishReason != "stop" || resp.InputTokens != 7 {
		t.Errorf("Complete = %+v", resp)
	}
}

// TestProviderDetection — known API hosts route to their codec; unknown
// hosts (vLLM, Ollama, OpenRouter…) default to the OpenAI shape.
func TestProviderDetection(t *testing.T) {
	for url, want := range map[string]Provider{
		"https://api.anthropic.com":            ProviderAnthropic,
		"https://generativelanguage.googleapis.com": ProviderGemini,
		"https://api.openai.com":               ProviderOpenAI,
		"http://127.0.0.1:11434/v1":            ProviderOpenAI,
		"https://openrouter.ai/api/v1":         ProviderOpenAI,
	} {
		if got := DetectProvider(url); got != want {
			t.Errorf("DetectProvider(%q) = %q, want %q", url, got, want)
		}
	}
	if p, id := splitSpec("anthropic:claude-x"); p != ProviderAnthropic || id != "claude-x" {
		t.Errorf("splitSpec = %q,%q", p, id)
	}
	if p, id := splitSpec("claude-x"); p != "" || id != "claude-x" {
		t.Errorf("splitSpec bare = %q,%q", p, id)
	}
	if p, _ := splitSpec("weird:model"); p != "" {
		t.Errorf("splitSpec unknown prefix must not claim a provider, got %q", p)
	}
}

// TestTierResolution — the engine's tier labels ride to the gateway as the
// model id (recovered TieredModelConfig + AGY_LLM_GATEWAY_TIER_* family);
// pins resolve them, unpinned tiers fail honestly, concrete ids pass.
func TestTierResolution(t *testing.T) {
	m := NewWithTiers("base-model", "k", "http://127.0.0.1:1", map[string]string{
		"flash": "small-fast", "pro": "big-smart",
	})
	for in, want := range map[string]string{
		"":         "base-model",
		"inherit":  "base-model",
		"flash":    "small-fast",
		"pro":      "big-smart",
		"my-model": "my-model",
	} {
		got, err := m.resolveModel(in)
		if err != nil || got != want {
			t.Errorf("resolveModel(%q) = %q,%v want %q", in, got, err, want)
		}
	}
	if _, err := m.resolveModel("flash_lite"); err == nil ||
		!strings.Contains(err.Error(), "no model pinned for tier") {
		t.Errorf("unpinned tier error = %v", err)
	}
	bare := NewWithSpec("", "k", "http://127.0.0.1:1")
	if _, err := bare.resolveModel(""); err == nil ||
		!strings.Contains(err.Error(), "no model configured") {
		t.Errorf("no-default error = %v", err)
	}
}

// TestSpecOnRequest — a provider-prefixed id on a per-request basis: the
// matching prefix is stripped onto this endpoint; a mismatched prefix is
// refused loudly instead of silently posting a foreign id.
func TestSpecOnRequest(t *testing.T) {
	var seen string
	srv := httptest.NewServer(http.HandlerFunc(func(w http.ResponseWriter, r *http.Request) {
		body := readJSON(t, r)
		switch r.URL.Path {
		case "/v1/chat/completions":
			seen = fmt.Sprint(body["model"])
			jsonEcho(w, map[string]any{"choices": []map[string]any{{
				"message": map[string]any{"content": "x"}, "finish_reason": "stop"}}})
		default:
			t.Errorf("unexpected path %s", r.URL.Path)
		}
	}))
	defer srv.Close()
	m := NewWithSpec("base", "k", srv.URL)
	if _, err := m.Complete(context.Background(), Request{Model: "openai:named-7"}); err != nil {
		t.Fatal(err)
	}
	if seen != "named-7" {
		t.Errorf("model sent = %q, want the spec's id part", seen)
	}
	if _, err := m.Complete(context.Background(), Request{Model: "anthropic:claude-x"}); err == nil ||
		!strings.Contains(err.Error(), "names provider \"anthropic\"") {
		t.Errorf("mismatched spec error = %v, want the honest refusal", err)
	}
}

// --- TLS: our cert, our host (IP / localhost / domain) ------------------------

// mintCA signs a leaf certificate for the given hosts (IPs or names) and
// returns (leafDER, caPEM). This is the operator's "change the cert"
// lever: any endpoint we run presents a leaf our CA signed.
func mintCA(t *testing.T, hosts []string) (tls.Certificate, []byte) {
	t.Helper()
	caKey := ed25519Key(t)
	caTmpl := &x509.Certificate{
		SerialNumber:          big.NewInt(1),
		Subject:               pkix.Name{CommonName: "jetski-test-ca"},
		IsCA:                  true,
		BasicConstraintsValid: true,
		NotBefore:             time.Now().Add(-time.Hour),
		NotAfter:              time.Now().Add(24 * time.Hour),
		KeyUsage:              x509.KeyUsageCertSign | x509.KeyUsageDigitalSignature,
	}
	caDER, err := x509.CreateCertificate(rand.Reader, caTmpl, caTmpl, caKey.Public(), caKey)
	if err != nil {
		t.Fatal(err)
	}
	caCert, err := x509.ParseCertificate(caDER)
	if err != nil {
		t.Fatal(err)
	}
	leafKey := ed25519Key(t)
	leafTmpl := &x509.Certificate{
		SerialNumber: big.NewInt(2),
		Subject:      pkix.Name{CommonName: "gw"},
		IPAddresses:  []net.IP{},
		DNSNames:     []string{},
		NotBefore:    time.Now().Add(-time.Hour),
		NotAfter:     time.Now().Add(24 * time.Hour),
	}
	for _, h := range hosts {
		if ip := net.ParseIP(h); ip != nil {
			leafTmpl.IPAddresses = append(leafTmpl.IPAddresses, ip)
		} else {
			leafTmpl.DNSNames = append(leafTmpl.DNSNames, h)
		}
	}
	leafDER, err := x509.CreateCertificate(rand.Reader, leafTmpl, caCert, leafKey.Public(), caKey)
	if err != nil {
		t.Fatal(err)
	}
	caPEM := pem.EncodeToMemory(&pem.Block{Type: "CERTIFICATE", Bytes: caDER})
	return tls.Certificate{Certificate: [][]byte{leafDER}, PrivateKey: leafKey}, caPEM
}

func ed25519Key(t *testing.T) ed25519.PrivateKey {
	t.Helper()
	_, k, err := ed25519.GenerateKey(rand.Reader)
	if err != nil {
		t.Fatal(err)
	}
	return k
}

// TestTLSOwnCertOnOwnedIPHost — the endpoint is https on an IP address we
// picked, presenting a cert signed by our own CA: with the CA configured
// the wire works; without it the handshake fails loudly; with a foreign
// self-signed cert, the explicit insecure switch (local dev only) works.
func TestTLSOwnCertOnOwnedIPHost(t *testing.T) {
	handler := http.HandlerFunc(func(w http.ResponseWriter, r *http.Request) {
		jsonEcho(w, map[string]any{"data": []map[string]any{{"id": "m1"}}})
	})
	leaf, caPEM := mintCA(t, []string{"127.0.0.1"})
	srvTLS := &http.Server{Handler: handler,
		TLSConfig: &tls.Config{Certificates: []tls.Certificate{leaf}}}
	l, err := net.Listen("tcp", "127.0.0.1:0")
	if err != nil {
		t.Fatal(err)
	}
	defer l.Close()
	go func() { _ = srvTLS.ServeTLS(l, "", "") }()
	addr := l.Addr().String() // an IP host we own
	waitTLSReady(t, "https://"+addr)

	// Unconfigured client: untrusted cert must fail as an error, not a
	// crash, and the failure must name the trust problem.
	m := NewWithSpec("m1", "k", "https://"+addr)
	if _, err := m.Catalog(context.Background()); err == nil ||
		!strings.Contains(err.Error(), "certificate") {
		t.Errorf("untrusted-cert error = %v, want a certificate failure", err)
	}

	// The operator's CA cert makes the owned-IP endpoint trusted.
	caPath := filepath.Join(t.TempDir(), "ca.pem")
	if err := os.WriteFile(caPath, caPEM, 0o600); err != nil {
		t.Fatal(err)
	}
	m = NewWithSpec("m1", "k", "https://"+addr)
	if err := m.ConfigureTLS(caPath, false); err != nil {
		t.Fatal(err)
	}
	ids, err := m.Catalog(context.Background())
	if err != nil || len(ids) != 1 || ids[0] != "m1" {
		t.Fatalf("Catalog over our-CA https = %v, %v", ids, err)
	}

	// A foreign self-signed cert: refused by default, accepted only via
	// the explicit insecure switch (local dev endpoints).
	foreign := httptest.NewTLSServer(handler)
	defer foreign.Close()
	mf := NewWithSpec("m1", "k", foreign.URL)
	if _, err := mf.Catalog(context.Background()); err == nil {
		t.Error("foreign self-signed cert must not be trusted by default")
	}
	if err := mf.ConfigureTLS("", true); err != nil {
		t.Fatal(err)
	}
	if ids, err := mf.Catalog(context.Background()); err != nil || len(ids) != 1 {
		t.Fatalf("insecure-switch catalog = %v, %v", ids, err)
	}
}

// waitTLSReady — readiness only: the probe skips verification because
// trust is what the test asserts through the real client paths.
func waitTLSReady(t *testing.T, baseURL string) {
	t.Helper()
	probe := &http.Client{Transport: &http.Transport{
		TLSClientConfig: &tls.Config{InsecureSkipVerify: true}}} //nolint:gosec — readiness probe
	for i := 0; i < 100; i++ {
		resp, err := probe.Get(baseURL + "/")
		if err == nil {
			resp.Body.Close()
			return
		}
		time.Sleep(20 * time.Millisecond)
	}
	t.Fatal("tls endpoint did not come up")
}
