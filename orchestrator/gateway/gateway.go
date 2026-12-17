// Package gateway reconstitutes google3/third_party/jetski/gateway — the
// model-side adapter layer. The original resolved a provider ladder
// (Static → Gateway → CCPA → Gemini → Beyond, merged, then admin
// TieredModelConfig) and called per-provider wire codecs: `geminiapi`
// (+ vertex), `anthropicconverter` (ToAnthropicRequest, NewStreamDecoder),
// and a vendored `openai_go/v3`. This package reconstitutes that shape:
// one Model interface for the engine, provider codecs underneath, and the
// operator's endpoint as the only target — "our own agents" and any LLM
// API, never the vendor's telemeted defaults.
//
// Model selection follows the deepagents convention (provider-prefixed
// model specs):
//
//	gateway.NewWithSpec("anthropic:claude-sonnet-4-5", key, baseURL)
//	gateway.NewWithSpec("gemini:gemini-3-pro", key, baseURL)
//	gateway.NewWithSpec("llama3", key, "http://127.0.0.1:11434/v1") // auto: openai-shape
//
// Engines address models by tier label (flash_lite/flash/pro — the
// recovered TieredModelConfig + AGY_LLM_GATEWAY_TIER_* env family); pins
// are supplied via NewWithTiers or the JETSKI_GATEWAY_TIER_* envs.
//
// No other dialer exists in this package: no Antigravity binary, no
// telemetry, no vendor fallback. Nothing here can reach an endpoint the
// operator did not name.
package gateway

import (
	"context"
	"fmt"
	"net/http"
	"net/url"
	"os"
	"strings"
	"time"
)

// Message — one chat turn (provider-neutral; codecs map roles).
type Message struct {
	Role    string `json:"role"`
	Content string `json:"content"`
}

// Request — one completion request as the cortex engine issues it
// (modelapiinterface in the original).
type Request struct {
	System          string
	Messages        []Message
	Model           string
	MaxOutputTokens int
}

// Response — one completion result.
type Response struct {
	Text         string
	InputTokens  int
	OutputTokens int
	Model        string
	FinishReason string
}

// Provider — the registered codec set (the recovered per-provider wire
// codecs; ProviderOpenAI covers every OpenAI-compatible endpoint: OpenAI,
// OpenRouter, Together, Groq, vLLM, Ollama's /v1, LM Studio, …).
type Provider string

const (
	ProviderOpenAI    Provider = "openai"
	ProviderAnthropic Provider = "anthropic"
	ProviderGemini    Provider = "gemini"
)

// Tier pins — the recovered AGY_LLM_GATEWAY_TIER_{FLASH_LITE,FLASH,PRO}
// family, JETSKI_-renamed (the AGY_ spellings remain honored).
const (
	envTierFlashLite = "JETSKI_GATEWAY_TIER_FLASH_LITE"
	envTierFlash     = "JETSKI_GATEWAY_TIER_FLASH"
	envTierPro       = "JETSKI_GATEWAY_TIER_PRO"
)

// HTTPModel — the provider-routing client: one provider codec, one
// endpoint, one default model spec, plus tier pins.
type HTTPModel struct {
	Provider Provider
	BaseURL  string // endpoint base URL — named by the operator only
	APIKey   string // bearer/x-api-key/goog key, per provider
	Model    string // default model when a request carries only a tier
	Tiers    map[string]string
	Client   *http.Client
	// Trace, when non-nil, receives one line per wire exchange — the
	// debugging surface for model-side issues (none of which should crash
	// the engine).
	Trace func(format string, args ...any)
}

// New — the compat entry point (auto-detects the provider from the URL,
// default ProviderOpenAI for unknown hosts). Model may be a
// provider-prefixed spec.
func New(baseURL, apiKey, model string) *HTTPModel {
	return NewWithSpec(model, apiKey, baseURL)
}

// NewWithSpec — deepagents-style "provider:model" spec. An explicit
// provider prefix wins; otherwise the provider is auto-detected from the
// base URL. Tier pins come from the environment (recovered env family).
func NewWithSpec(model, apiKey, baseURL string) *HTTPModel {
	p, id := splitSpec(model)
	m := &HTTPModel{
		Provider: p,
		BaseURL:  strings.TrimRight(baseURL, "/"),
		APIKey:   apiKey,
		Model:    id,
		Tiers:    TiersFromEnv(),
		Client:   &http.Client{Timeout: 10 * time.Minute},
	}
	if p == "" {
		m.Provider = DetectProvider(baseURL)
	}
	return m
}

// NewWithTiers — NewWithSpec with explicit tier pins (config file paths
// use this; env pins are the default).
func NewWithTiers(model, apiKey, baseURL string, tiers map[string]string) *HTTPModel {
	m := NewWithSpec(model, apiKey, baseURL)
	if len(tiers) > 0 {
		m.Tiers = tiers
	}
	return m
}

// splitSpec — "provider:model" → (provider, model); a bare string keeps
// its provider for URL auto-detection.
func splitSpec(spec string) (Provider, string) {
	if i := strings.IndexByte(spec, ':'); i > 0 {
		if p := Provider(spec[:i]); p == ProviderOpenAI || p == ProviderAnthropic || p == ProviderGemini {
			return p, spec[i+1:]
		}
	}
	return "", spec
}

// DetectProvider — auto-detection from the endpoint host, mirroring the
// original's per-provider endpoint pinning; unknown hosts are OpenAI-shaped
// (the ecosystem convention: vLLM, Ollama /v1, OpenRouter…).
func DetectProvider(baseURL string) Provider {
	u, err := url.Parse(baseURL)
	if err != nil {
		return ProviderOpenAI
	}
	switch {
	case strings.Contains(u.Host, "anthropic.com"):
		return ProviderAnthropic
	case strings.Contains(u.Host, "generativelanguage.googleapis.com"),
		strings.Contains(u.Host, "aiplatform.googleapis.com"):
		return ProviderGemini
	default:
		return ProviderOpenAI
	}
}

// TiersFromEnv — the recovered AGY_LLM_GATEWAY_TIER_* pins, JETSKI_ first
// and AGY_ honored as legacy fallback.
func TiersFromEnv() map[string]string {
	tiers := map[string]string{}
	for tier, envs := range map[string][2]string{
		"flash_lite": {envTierFlashLite, "AGY_LLM_GATEWAY_TIER_FLASH_LITE"},
		"flash":      {envTierFlash, "AGY_LLM_GATEWAY_TIER_FLASH"},
		"pro":        {envTierPro, "AGY_LLM_GATEWAY_TIER_PRO"},
	} {
		for _, env := range envs {
			if v := strings.TrimSpace(os.Getenv(env)); v != "" {
				tiers[tier] = v
				break
			}
		}
	}
	return tiers
}

func (m *HTTPModel) trace(format string, args ...any) {
	if m.Trace != nil {
		m.Trace(format, args...)
	}
}

// resolveModel — the engine speaks tier labels (modelutils.ModelTier:
// inherit/flash_lite/flash/pro, or a named_model's concrete id); the
// gateway maps them onto this provider's concrete model ids.
func (m *HTTPModel) resolveModel(reqModel string) (string, error) {
	switch reqModel {
	case "", "inherit", "__unspecified__":
		if m.Model == "" {
			return "", fmt.Errorf("gateway: no model configured (pass a provider:model spec or set the tier pins)")
		}
		return m.Model, nil
	case "flash_lite", "flash", "pro":
		if id, ok := m.Tiers[reqModel]; ok && id != "" {
			return id, nil
		}
		return "", fmt.Errorf("gateway: no model pinned for tier %q (set %s or pass a named model)",
			reqModel, envOfTier(reqModel))
	}
	// A concrete model id (invoke_subagent named_model), possibly
	// provider-prefixed. A prefix naming this gateway's provider is
	// stripped; one naming a different provider is a configuration
	// mismatch and fails honestly rather than posting a foreign id to the
	// wrong API. (At construction time an explicit spec prefix instead
	// *declares* the wire for that base URL — a custom proxy speaking the
	// anthropic shape on any host.)
	if p, id := splitSpec(reqModel); p != "" {
		if p != m.Provider {
			return "", fmt.Errorf("gateway: model %q names provider %q but this gateway talks %q — point --gateway at that endpoint or drop the prefix", reqModel, p, m.Provider)
		}
		return id, nil
	}
	return reqModel, nil
}

func envOfTier(tier string) string {
	switch tier {
	case "flash_lite":
		return envTierFlashLite
	case "flash":
		return envTierFlash
	}
	return envTierPro
}

// Catalog — Tier-3 gateway model discovery ("[ModelConfig] Resolving
// models from Tier 3 (Gateway discovery …)"), in the provider's own shape.
func (m *HTTPModel) Catalog(ctx context.Context) ([]string, error) {
	switch m.Provider {
	case ProviderAnthropic:
		return m.anthropicCatalog(ctx)
	case ProviderGemini:
		return m.geminiCatalog(ctx)
	default:
		return m.openaiCatalog(ctx)
	}
}

// Complete — one inference call through the provider's codec (the
// recovered wire paths: openai_go/v3, anthropicconverter, geminiapi).
func (m *HTTPModel) Complete(ctx context.Context, r Request) (*Response, error) {
	model, err := m.resolveModel(r.Model)
	if err != nil {
		return nil, err
	}
	r.Model = model
	switch m.Provider {
	case ProviderAnthropic:
		return m.anthropicComplete(ctx, r)
	case ProviderGemini:
		return m.geminiComplete(ctx, r)
	default:
		return m.openaiComplete(ctx, r)
	}
}
