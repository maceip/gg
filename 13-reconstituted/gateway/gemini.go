// gemini.go — the Gemini API codec (the wire the original reached through
// geminiapi: generativelanguage/v1main and aiplatform/v1beta1 shapes).
// Roles are user/model here, the system rides as systemInstruction, and
// both generateContent and model listing live under /v1beta.
package gateway

import (
	"bytes"
	"context"
	"encoding/json"
	"fmt"
	"io"
	"net/http"
	"strings"
)

type geminiPart struct {
	Text string `json:"text"`
}

type geminiContent struct {
	Role  string      `json:"role,omitempty"`
	Parts []geminiPart `json:"parts"`
}

// geminiCatalog — GET /v1beta/models ("models/<id>" names, prefix stripped).
func (m *HTTPModel) geminiCatalog(ctx context.Context) ([]string, error) {
	req, err := http.NewRequestWithContext(ctx, http.MethodGet, m.BaseURL+"/v1beta/models", nil)
	if err != nil {
		return nil, err
	}
	req.Header.Set("x-goog-api-key", m.APIKey)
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
		Models []struct {
			Name string `json:"name"`
		} `json:"models"`
	}
	if err := json.NewDecoder(resp.Body).Decode(&out); err != nil {
		return nil, fmt.Errorf("gateway catalog decode: %w", err)
	}
	ids := make([]string, 0, len(out.Models))
	for _, mo := range out.Models {
		ids = append(ids, strings.TrimPrefix(mo.Name, "models/"))
	}
	return ids, nil
}

// geminiComplete — POST /v1beta/models/<model>:generateContent.
func (m *HTTPModel) geminiComplete(ctx context.Context, r Request) (*Response, error) {
	contents := make([]geminiContent, 0, len(r.Messages))
	for _, msg := range r.Messages {
		role := msg.Role
		if role == "assistant" {
			role = "model" // Gemini's name for the assistant side
		}
		contents = append(contents, geminiContent{Role: role, Parts: []geminiPart{{Text: msg.Content}}})
	}
	payload := map[string]any{
		"contents": contents,
	}
	if r.System != "" {
		payload["systemInstruction"] = geminiContent{Parts: []geminiPart{{Text: r.System}}}
	}
	if r.MaxOutputTokens > 0 {
		payload["generationConfig"] = map[string]any{"maxOutputTokens": r.MaxOutputTokens}
	}
	body, err := json.Marshal(payload)
	if err != nil {
		return nil, err
	}
	m.trace("gateway[%s]: POST %s/v1beta/models/%s:generateContent contents=%d",
		m.Provider, m.BaseURL, r.Model, len(contents))
	req, err := http.NewRequestWithContext(ctx, http.MethodPost,
		m.BaseURL+"/v1beta/models/"+r.Model+":generateContent", bytes.NewReader(body))
	if err != nil {
		return nil, err
	}
	req.Header.Set("Content-Type", "application/json")
	req.Header.Set("x-goog-api-key", m.APIKey)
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
		Candidates []struct {
			Content      geminiContent `json:"content"`
			FinishReason string        `json:"finishReason"`
		} `json:"candidates"`
		UsageMetadata struct {
			PromptTokenCount     int `json:"promptTokenCount"`
			CandidatesTokenCount int `json:"candidatesTokenCount"`
		} `json:"usageMetadata"`
	}
	if err := json.Unmarshal(b, &wire); err != nil {
		return nil, fmt.Errorf("gateway complete decode: %w", err)
	}
	if len(wire.Candidates) == 0 {
		return nil, fmt.Errorf("gateway complete: no candidates in response")
	}
	var text strings.Builder
	for _, part := range wire.Candidates[0].Content.Parts {
		text.WriteString(part.Text)
	}
	finish := wire.Candidates[0].FinishReason
	switch finish {
	case "STOP":
		finish = "stop"
	case "MAX_TOKENS":
		finish = "length"
	}
	return &Response{
		Text:         text.String(),
		InputTokens:  wire.UsageMetadata.PromptTokenCount,
		OutputTokens: wire.UsageMetadata.CandidatesTokenCount,
		Model:        r.Model,
		FinishReason: orDefault(finish, "stop"),
	}, nil
}
