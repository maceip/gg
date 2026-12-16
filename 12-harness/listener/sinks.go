// sinks.go — containment for everything that is NOT a model call.
//
// The language_server calls a broad telemetry namespace recovered from the
// RPC surface (ApiServerService Record*, Clearcut at play.googleapis.com/log,
// JetskiRemoteAgentProxyService at aicode.googleapis.com, SeatManagement,
// oauth, ...). All of it lands here after the hosts redirect and is:
//   - recorded to the capture log (for the research record), then
//   - answered locally: JSON `{}` for Connect-JSON, grpc-status: 0 with an
//     empty message for gRPC, HTTP 200 for plain REST — so the binary
//     proceeds normally while nothing actually leaves the machine.
package main

import (
	"fmt"
	"net/http"
	"strings"
)

// sinkHandler is the catch-all mounted BEFORE the model routes in the mux
// precedence order (registered at the mux root, model paths have their own
// explicit handlers).
func (s *server) sinkHandler(w http.ResponseWriter, r *http.Request) {
	sni := requestSNI(r)
	ct := r.Header.Get("Content-Type")
	grpcPath := strings.HasPrefix(r.URL.Path, "/google.") || strings.HasPrefix(r.URL.Path, "/exa.") ||
		strings.HasPrefix(r.URL.Path, "/devtools_jetski")

	s.backend.capture.write(captureRecord{
		TS: nowRFC3339(), SNI: sni, Path: r.URL.Path, Method: r.Method,
		ReqLen: r.ContentLength, Headers: pickHeaders(r, "Content-Type", "User-Agent", "X-Goog-Api-Client"),
		GrpcPath: grpcPath, Note: "contained sink",
	})

	switch {
	case strings.HasPrefix(ct, "application/grpc"):
		// Minimal unary success: 5-byte empty message frame + trailers.
		w.Header().Set("Content-Type", "application/grpc")
		w.Header().Add("Trailer", "Grpc-Status")
		w.Header().Add("Trailer", "Grpc-Message")
		w.WriteHeader(http.StatusOK)
		w.Write([]byte{0, 0, 0, 0, 0}) // compressed-flag + length + empty payload
		w.Header().Set("Grpc-Status", "0")
		w.Header().Set("Grpc-Message", "")
	case strings.HasPrefix(ct, "application/json"), strings.HasPrefix(ct, "application/connect"):
		// Connect protocol / grpc-gateway JSON: empty object is a valid
		// response for the recording-style methods we are sinking.
		w.Header().Set("Content-Type", "application/json")
		w.WriteHeader(http.StatusOK)
		fmt.Fprint(w, "{}")
	default:
		// Clearcut / OAuth / plain REST: accept and forget.
		w.WriteHeader(http.StatusOK)
		fmt.Fprint(w, "{}")
	}
	s.stats.sunk.Add(1)
}

// modelsList answers the model-catalog discovery surfaces. Tier 1
// `models.list` and Tier 3 gateway discovery (`[ModelConfig] Resolving models
// from Tier 3 (Gateway discovery at %s, wireProtocol: %s)`) both ask the
// endpoint what is available; answer with the catalog the operator pinned.
func (s *server) modelsList(w http.ResponseWriter, r *http.Request) {
	sni := requestSNI(r)
	s.backend.capture.write(captureRecord{
		TS: nowRFC3339(), SNI: sni, Path: r.URL.Path, Method: r.Method,
		Note: "models.list (catalog discovery)",
	})
	writeJSON(w, s.catalog())
}

// catalog renders the pinned catalog in the three shapes the different
// clients expect (OpenAI /v1/models, Gemini v1beta listModels, and the
// per-tier maps AGY_LLM_GATEWAY_TIER_* implies).
func (s *server) catalog() map[string]any {
	models := s.backend.models
	if len(models) == 0 {
		models = []string{}
	}
	openai := make([]map[string]any, 0, len(models))
	gemini := make([]map[string]any, 0, len(models))
	for _, m := range models {
		openai = append(openai, map[string]any{"id": m, "object": "model", "owned_by": "jetski-harness"})
		gemini = append(gemini, map[string]any{
			"name":        "models/" + m,
			"displayName": m,
			"supportedGenerationMethods": []string{
				"generateContent", "streamGenerateContent", "countTokens"},
		})
	}
	return map[string]any{
		"openai": map[string]any{"object": "list", "data": openai},
		"gemini": map[string]any{"models": gemini},
		"tiers": map[string]any{ // mirrors AGY_LLM_GATEWAY_TIER_{FLASH_LITE,FLASH,PRO}
			"flash_lite": firstOr(models, "flash_lite"),
			"flash":      firstOr(models, "flash"),
			"pro":        firstOr(models, "pro"),
		},
	}
}

func firstOr(ss []string, d string) string {
	if len(ss) > 0 {
		return ss[0]
	}
	return d
}

func writeJSON(w http.ResponseWriter, v any) {
	w.Header().Set("Content-Type", "application/json")
	js := mustJSON(v)
	w.Write(js)
}
