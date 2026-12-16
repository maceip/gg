// Package modelutils reconstitutes google3/third_party/jetski/cortex/modelutils.
//
// Every function here maps 1:1 to a recovered symbol (see the disassembly in
// 05-disassembly/full/02-jetski-cortex.s and the targeted listings in
// 05-disassembly/): ParseModelTier, ResolveModelTierFromConfig,
// FormatModelTier, ModelTierConfigFromTieredConfig. Error strings are
// verbatim from the binary where recovered, so behavior matches the real
// engine where our tests depend on it.
package modelutils

import "fmt"

// ModelTier — the sub-agent tier alias set. `json:"modelTier"` in the
// recovered configs; the ladder is restricted by the verbatim error
// "unsupported model: %q, must be one of 'inherit', 'flash', 'pro', 'flash_lite'".
type ModelTier string

const (
	TierInherit   ModelTier = "inherit"
	TierFlashLite ModelTier = "flash_lite"
	TierFlash     ModelTier = "flash"
	TierPro       ModelTier = "pro"
	// Unspecified is the sentinel for "no parent plan model set yet"
	// (recovered: "subagent %q requested inherit but the parent plan model
	// is unspecified"). Never a valid requested tier.
	Unspecified ModelTier = "__unspecified__"
)

// ErrUnsupportedModel mirrors the binary's verbatim validation error.
type ErrUnsupportedModel struct{ Got string }

func (e *ErrUnsupportedModel) Error() string {
	return fmt.Sprintf("unsupported model: %q, must be one of 'inherit', 'flash', 'pro', 'flash_lite'", e.Got)
}

// ErrParentUnspecified — `inherit` with nothing to inherit from.
type ErrParentUnspecified struct{ Subagent string }

func (e *ErrParentUnspecified) Error() string {
	return fmt.Sprintf("subagent %q requested inherit but the parent plan model is unspecified", e.Subagent)
}

// ParseModelTier is modelutils.ParseModelTier from the binary.
func ParseModelTier(s string) (ModelTier, error) {
	switch ModelTier(s) {
	case TierInherit, TierFlashLite, TierFlash, TierPro:
		return ModelTier(s), nil
	}
	return "", &ErrUnsupportedModel{Got: s}
}

// FormatModelTier is modelutils.FormatModelTier.
func FormatModelTier(t ModelTier) string { return string(t) }

// TieredModelConfig reconstitutes the admin TieredModelConfig
// (v1internal.TieredModelConfig: flash_lite/flash/pro -> ModelTierConfig;
// errors "no model ID found in TieredModelConfig for tier %q" and
// "no model configured in ModelTierConfig for tier %q").
type TieredModelConfig struct {
	FlashLite ModelTierConfig
	Flash     ModelTierConfig
	Pro       ModelTierConfig
}

// ModelTierConfig — one tier's model pin.
type ModelTierConfig struct {
	ModelID string `json:"modelId"`
}

// ModelTierConfigFromTieredConfig is modelutils.ModelTierConfigFromTieredConfig.
func ModelTierConfigFromTieredConfig(c *TieredModelConfig, tier ModelTier) (ModelTierConfig, error) {
	switch tier {
	case TierFlashLite:
		if c == nil {
			return ModelTierConfig{}, &ErrNoModelForTier{Tier: tier}
		}
		return cfgOrErr(c.FlashLite, tier)
	case TierFlash:
		if c == nil {
			return ModelTierConfig{}, &ErrNoModelForTier{Tier: tier}
		}
		return cfgOrErr(c.Flash, tier)
	case TierPro:
		if c == nil {
			return ModelTierConfig{}, &ErrNoModelForTier{Tier: tier}
		}
		return cfgOrErr(c.Pro, tier)
	}
	return ModelTierConfig{}, &ErrUnsupportedModel{Got: string(tier)}
}

func cfgOrErr(cfg ModelTierConfig, tier ModelTier) (ModelTierConfig, error) {
	if cfg.ModelID == "" {
		return cfg, &ErrNoModelForTier{Tier: tier}
	}
	return cfg, nil
}

type ErrNoModelForTier struct{ Tier ModelTier }

func (e *ErrNoModelForTier) Error() string {
	return fmt.Sprintf("no model ID found in TieredModelConfig for tier %q", e.Tier)
}

// ResolveModelTierFromConfig is modelutils.ResolveModelTierFromConfig:
// explicit tier wins; `inherit` resolves against the parent plan model.
func ResolveModelTierFromConfig(requested ModelTier, parent ModelTier, subagent string) (ModelTier, error) {
	if _, err := ParseModelTier(string(requested)); err != nil && requested != Unspecified {
		return "", err
	}
	if requested != TierInherit {
		return requested, nil
	}
	if parent == Unspecified || parent == "" {
		return "", &ErrParentUnspecified{Subagent: subagent}
	}
	return parent, nil
}
