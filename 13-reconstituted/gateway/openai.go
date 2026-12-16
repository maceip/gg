// openai.go — the OpenAI-compatible codec (the wire compiled into the
// original as openai_go/v3). This one shape covers api.openai.com and every
// compatible endpoint: OpenRouter, Together, Groq, vLLM, Ollama's /v1,
// LM Studio, and any agent service that speaks chat completions.
package gateway

import (
	"bytes"
	"context"
	"encoding/json"
	"fmt"
	"io"
	"net/http"
)

// openaiCatalog — GET /v1/models → data[].id.
func (m *HTTPModel) openaiCatalog(ctx context.Context) ([]string, error) {
	req, err := http.NewRequestWithContext(ctx, http.MethodGet, m.BaseURL+"/v1/models", nil)
	if err != nil {
		return nil, err
	}
	if m.APIKey != "" {
		req.Header.Set("Authorization", "Bearer "+m.APIKey)
	}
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

// openaiComplete — POST /v1/chat/completions.
func (m *HTTPModel) openaiComplete(ctx context.Context, r Request) (*Response, error) {
	msgs := make([]Message, 0, len(r.Messages)+1)
	if r.System != "" {
		msgs = append(msgs, Message{Role: "system", Content: r.System})
	}
	msgs = append(msgs, r.Messages...)
	maxTokens := r.MaxOutputTokens
	if maxTokens == 0 {
		maxTokens = 32768
	}
	body, err := json.Marshal(map[string]any{
		"model":      r.Model,
		"messages":   msgs,
		"max_tokens": maxTokens,
	})
	if err != nil {
		return nil, err
	}
	m.trace("gateway[%s]: POST %s/v1/chat/completions model=%s messages=%d",
		m.Provider, m.BaseURL, r.Model, len(msgs))
	req, err := http.NewRequestWithContext(ctx, http.MethodPost,
		m.BaseURL+"/v1/chat/completions", bytes.NewReader(body))
	if err != nil {
		return nil, err
	}
	req.Header.Set("Content-Type", "application/json")
	if m.APIKey != "" {
		req.Header.Set("Authorization", "Bearer "+m.APIKey)
	}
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
		Choices []struct {
			Message struct {
				Content string `json:"content"`
			} `json:"message"`
			FinishReason string `json:"finish_reason"`
		} `json:"choices"`
		Usage struct {
			PromptTokens     int `json:"prompt_tokens"`
			CompletionTokens int `json:"completion_tokens"`
		} `json:"usage"`
	}
	if err := json.Unmarshal(b, &wire); err != nil {
		return nil, fmt.Errorf("gateway complete decode: %w", err)
	}
	if len(wire.Choices) == 0 {
		return nil, fmt.Errorf("gateway complete: no choices in response")
	}
	return &Response{
		Text:         wire.Choices[0].Message.Content,
		InputTokens:  wire.Usage.PromptTokens,
		OutputTokens: wire.Usage.CompletionTokens,
		Model:        r.Model,
		FinishReason: orDefault(wire.Choices[0].FinishReason, "stop"),
	}, nil
}

func truncate(s string, n int) string {
	if len(s) > n {
		return s[:n] + "..."
	}
	return s
}

func orDefault(s, d string) string {
	if s == "" {
		return d
	}
	return s
}
