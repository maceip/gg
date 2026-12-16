// backend.go — the "our own agents" half of the harness.
//
// Every model-shaped request the language_server sends (OpenAI
// chat-completions, Anthropic messages, Gemini generateContent — the three
// wire codecs compiled into the binary: openai_go/v3, anthropicconverter,
// geminiapi) terminates here. The backend forwards to an upstream the
// operator owns (agent endpoint, vLLM, or any OpenAI-compatible service)
// and records the exchange for audit.
//
// No fake responses: without an upstream configured, requests fail with 503
// and a clear diagnostic — never a fabricated completion.
package main

import (
	"bytes"
	"encoding/json"
	"fmt"
	"io"
	"net/http"
	"net/url"
	"os"
	"path/filepath"
	"strings"
	"sync"
	"time"
)

type backend struct {
	upstream *url.URL // nil until configured
	apiKey   string
	client   *http.Client
	capture  *captureLog
	models   []string
}

func newBackend(upstreamRaw, apiKey, captureDir string, models []string) (*backend, error) {
	b := &backend{
		client:  &http.Client{Timeout: 10 * time.Minute},
		capture: newCaptureLog(captureDir),
		models:  models,
		apiKey:  apiKey,
	}
	if upstreamRaw != "" {
		u, err := url.Parse(upstreamRaw)
		if err != nil {
			return nil, fmt.Errorf("upstream url: %w", err)
		}
		b.upstream = u
	}
	return b, nil
}

func (b *backend) configured() bool { return b.upstream != nil }

// captureLog — one JSONL line per exchange: fit for the research record.
type captureLog struct {
	mu   sync.Mutex
	dir  string
	file io.WriteCloser
	day  string
}

func newCaptureLog(dir string) *captureLog {
	return &captureLog{dir: dir}
}

type captureRecord struct {
	TS       string            `json:"ts"`
	SNI      string            `json:"sni"`
	Path     string            `json:"path"`
	Method   string            `json:"method"`
	Status   int               `json:"status,omitempty"`
	ReqLen   int64             `json:"req_len"`
	Body     string            `json:"body,omitempty"` // model calls only, truncated
	Headers  map[string]string `json:"headers,omitempty"`
	Note     string            `json:"note,omitempty"`
	GrpcPath bool              `json:"grpc,omitempty"`
}

func (c *captureLog) write(rec captureRecord) {
	if c == nil || c.dir == "" {
		return
	}
	c.mu.Lock()
	defer c.mu.Unlock()
	day := time.Now().Format("2006-01-02")
	if c.file == nil || c.day != day {
		if c.file != nil {
			c.file.Close()
		}
		os.MkdirAll(c.dir, 0o755)
		f, err := os.OpenFile(filepath.Join(c.dir, day+".jsonl"), os.O_CREATE|os.O_APPEND|os.O_WRONLY, 0o644)
		if err != nil {
			return
		}
		c.file, c.day = f, day
	}
	line, err := json.Marshal(rec)
	if err == nil {
		c.file.Write(append(line, '\n'))
	}
}

// recordModel forwards a model request to the upstream and streams the
// response back. SSE pass-through with flush so streaming bits stay live.
func (b *backend) proxyModel(w http.ResponseWriter, r *http.Request, sni string) {
	if !b.configured() {
		w.Header().Set("Content-Type", "application/json")
		w.WriteHeader(http.StatusServiceUnavailable)
		fmt.Fprintf(w, `{"error":{"message":"jetski-harness: no model upstream configured. `+
			`Start the listener with --upstream (your own agent/model endpoint) to serve inference.","type":"harness_upstream_missing"}}`)
		return
	}
	body, err := io.ReadAll(io.LimitReader(r.Body, 32<<20))
	if err != nil {
		http.Error(w, "read body: "+err.Error(), http.StatusBadRequest)
		return
	}
	b.capture.write(captureRecord{
		TS: time.Now().UTC().Format(time.RFC3339Nano), SNI: sni, Path: r.URL.Path,
		Method: r.Method, ReqLen: int64(len(body)),
		Body: trunc(string(body), 64<<10),
		Headers: pickHeaders(r, "Content-Type", "X-Goog-Api-Key", "X-Goog-Api-Version",
			"Anthropic-Version", "Anthropic-Beta", "Authorization"),
	})

	target := *b.upstream
	target.Path = singleJoiningSlash(target.Path, r.URL.Path)
	target.RawQuery = r.URL.RawQuery
	req, err := http.NewRequestWithContext(r.Context(), r.Method, target.String(), bytes.NewReader(body))
	if err != nil {
		http.Error(w, "upstream request: "+err.Error(), http.StatusBadGateway)
		return
	}
	for k, vs := range r.Header {
		switch strings.ToLower(k) {
		case "authorization", "x-api-key", "x-goog-api-key", "host", "content-length":
			continue // re-bound below
		}
		for _, v := range vs {
			req.Header.Add(k, v)
		}
	}
	if b.apiKey != "" {
		req.Header.Set("Authorization", "Bearer "+b.apiKey)
		if strings.Contains(r.URL.Path, "messages") || strings.Contains(r.URL.Path, "anthropic") {
			req.Header.Set("x-api-key", b.apiKey)
			req.Header.Set("Anthropic-Version", orDefault(r.Header.Get("Anthropic-Version"), "2023-06-01"))
		}
		if strings.Contains(r.URL.Path, "generateContent") || strings.Contains(r.URL.Path, "v1beta") {
			req.Header.Set("x-goog-api-key", b.apiKey)
		}
	}
	resp, err := b.client.Do(req)
	if err != nil {
		http.Error(w, "upstream: "+err.Error(), http.StatusBadGateway)
		return
	}
	defer resp.Body.Close()
	copyHeader(w.Header(), resp.Header)
	w.WriteHeader(resp.StatusCode)
	flushCopy(w, resp.Body)
}

func flushCopy(w io.Writer, src io.Reader) {
	buf := make([]byte, 32<<10)
	var dst http.Flusher
	if f, ok := w.(http.Flusher); ok {
		dst = f
	}
	for {
		n, err := src.Read(buf)
		if n > 0 {
			if _, werr := w.Write(buf[:n]); werr != nil {
				return
			}
			if dst != nil {
				dst.Flush()
			}
		}
		if err != nil {
			return
		}
	}
}

func copyHeader(dst, src http.Header) {
	for k, vs := range src {
		if strings.EqualFold(k, "Content-Length") || strings.EqualFold(k, "Transfer-Encoding") {
			continue
		}
		for _, v := range vs {
			dst.Add(k, v)
		}
	}
}

func singleJoiningSlash(a, b string) string {
	as := strings.HasSuffix(a, "/")
	bs := strings.HasPrefix(b, "/")
	switch {
	case as && bs:
		return a + b[1:]
	case !as && !bs:
		return a + "/" + b
	}
	return a + b
}

func pickHeaders(r *http.Request, names ...string) map[string]string {
	out := map[string]string{}
	for _, n := range names {
		if v := r.Header.Get(n); v != "" {
			out[n] = v
		}
	}
	return out
}

func trunc(s string, n int) string {
	if len(s) > n {
		return s[:n] + "...[truncated]"
	}
	return s
}

func orDefault(s, d string) string {
	if s == "" {
		return d
	}
	return s
}
