// anthropic.go — the Anthropic Messages API codec (the wire the original
// reached through anthropicconverter: ToAnthropicRequest /
// ToVertexGenerateContentResponse / NewStreamDecoder). The system prompt
// is a top-level parameter here, not a system message.
package gateway

import (
	"bytes"
	"context"
	"encoding/json"
	"fmt"
	"io"
	"net/http"
)

const anthropicVersion = "2023-06-01"

// anthropicCatalog — GET /v1/models (same id-array shape as OpenAI's).
func (m *HTTPModel) anthropicCatalog(ctx context.Context) ([]string, error) {
	req, err := http.NewRequestWithContext(ctx, http.MethodGet, m.BaseURL+"/v1/models", nil)
	if err != nil {
		return nil, err
	}
	req.Header.Set("x-api-key", m.APIKey)
	req.Header.Set("anthropic-version", anthropicVersion)
	resp, err := m.Client.Do(req)
	if err != nil {
		return nil, fmt.Errorf("gateway catalog (endpoint unreachable at %s): %w", m.BaseURL, err)
	}
	defer resp.Body.Close()
	if resp.StatusCode != http.StatusOK {
		b, _ := io.ReadAll(io.LimitReader(resp.Body, 4096))
		return nil, fmt.Errorf("gateway catalog: HTTP %d: %s", resp.StatusCode, string(b))
	}
	var out struct {
		Data []struct {
			ID string `json:"id"`
		} `json:"data"`
	}
	if err := json.NewDecoder(resp.Body).Decode(&out); err != nil {
		return nil, fmt.Errorf("gateway catalog decode: %w", err)
	}
	ids := make([]string, 0, len(out.Data))
	for _, d := range out.Data {
		ids = append(ids, d.ID)
	}
	return ids, nil
}

// anthropicComplete — POST /v1/messages.
func (m *HTTPModel) anthropicComplete(ctx context.Context, r Request) (*Response, error) {
	maxTokens := r.MaxOutputTokens
	if maxTokens == 0 {
		maxTokens = 32768
	}
	payload := map[string]any{
		"model":      r.Model,
		"max_tokens": maxTokens,
		"messages":   r.Messages, // user/assistant roles pass through
	}
	if r.System != "" {
		payload["system"] = r.System
	}
	body, err := json.Marshal(payload)
	if err != nil {
		return nil, err
	}
	m.trace("gateway[%s]: POST %s/v1/messages model=%s messages=%d",
		m.Provider, m.BaseURL, r.Model, len(r.Messages))
	req, err := http.NewRequestWithContext(ctx, http.MethodPost,
		m.BaseURL+"/v1/messages", bytes.NewReader(body))
	if err != nil {
		return nil, err
	}
	req.Header.Set("Content-Type", "application/json")
	req.Header.Set("x-api-key", m.APIKey)
	req.Header.Set("anthropic-version", anthropicVersion)
	resp, err := m.Client.Do(req)
	if err != nil {
		return nil, fmt.Errorf("gateway complete (endpoint unreachable at %s): %w", m.BaseURL, err)
	}
	defer resp.Body.Close()
	b, err := io.ReadAll(io.LimitReader(resp.Body, 32<<20))
	if err != nil {
		return nil, err
	}
	if resp.StatusCode != http.StatusOK {
		return nil, fmt.Errorf("gateway complete: HTTP %d: %s",
			resp.StatusCode, truncate(string(b), 2000))
	}
	var wire struct {
		Content []struct {
			Type string `json:"type"`
			Text string `json:"text"`
		} `json:"content"`
		StopReason string `json:"stop_reason"`
		Usage      struct {
			InputTokens  int `json:"input_tokens"`
			OutputTokens int `json:"output_tokens"`
		} `json:"usage"`
	}
	if err := json.Unmarshal(b, &wire); err != nil {
		return nil, fmt.Errorf("gateway complete decode: %w", err)
	}
	var text string
	for _, block := range wire.Content {
		if block.Type == "text" {
			text += block.Text
		}
	}
	finish := wire.StopReason
	switch finish {
	case "end_turn", "stop_sequence", "max_tokens":
		if finish == "max_tokens" {
			finish = "length"
		} else {
			finish = "stop"
		}
	}
	return &Response{
		Text:         text,
		InputTokens:  wire.Usage.InputTokens,
		OutputTokens: wire.Usage.OutputTokens,
		Model:        r.Model,
		FinishReason: orDefault(finish, "stop"),
	}, nil
}
