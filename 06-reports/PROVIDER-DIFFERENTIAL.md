# Provider Differential — Google / Anthropic / OpenAI inside Jetski

Static differential of how `language_server` treats each model provider.
Evidence: catalog enum constants in `.rodata`, the provider-class symbol graph,
the per-provider wire codecs, and the policy-binding strings. No dynamic analysis.

---

## 1. The catalog is a typed registry, not a name list

Every model carries metadata fields recovered from the enum constants:

| Attribute | Values observed | Meaning |
|---|---|---|
| `MODEL_PRICING_TYPE_*` | `API`, `BYOK`, `STATIC_CREDIT`, `UNSPECIFIED` | **who pays** |
| `MODEL_ACCESS_STATUS_*` | `UNRESTRICTED`, `RESTRICTED_GENERALLY`, `RESTRICTED_FOR_TRAINING`, `UNSPECIFIED` | **data-use restriction** |
| `MODALITY_*` | `TEXT`, `IMAGE`, `AUDIO`, `CLASSIFIER`, `UNSPECIFIED` | input/output modality |
| `THINKING_LEVEL_*` | `MODEL_DEFAULT`, `MINIMAL`, `LOW`, `MEDIUM`, `HIGH`, `XHIGH`, `MAX`, `UNSPECIFIED` | reasoning budget |
| `MODEL_TIER_*` | `INHERIT`, `FLASH_LITE`, `FLASH`, `PRO`, `UNSPECIFIED` | sub-agent tier alias |

Plus `isBYOMModel` (Bring Your Own Model) and `MODEL_GOOGLE_GEMINI_INTERNAL_BYOM`.

> `MODEL_ACCESS_STATUS_RESTRICTED_FOR_TRAINING` is the field IT should ask about
> directly: the binary distinguishes models whose inputs are restricted from
> training use from those that are not.

---

## 2. Display-name lineup (what the user actually sees)

**Google Gemini** — 13+ named products with per-tier thinking variants:
```
Gemini 4 Carbon (Low / Medium / High)
Gemini 4 Hydrogen (Low / Medium)
Gemini 4 Argon (Low)
Gemini 3.8 Flash (Low / Medium / High)
Gemini 3.7 Flash (Low)
Gemini 3.6 Flash (Medium / High)
Gemini 3.5 Flash (Low / Medium / High)
Gemini 3.1 Pro (High)
Gemini 3.1 Flash Lite
Gemini 3.1 Flash Image      ← image generation
Gemini 3 Pro Image          ← image generation
Gemini 3 Flash
```

**Anthropic Claude** — a real lineup, not a shim:
```
Claude Opus 5.5   (Low / Medium / High)
Claude Sonnet 5.5 (Low / Max)
claude-opus-4@20250514
claude-haiku-4-5@20251001
```
Internal model IDs: `CLAUDE_3_HAIKU_20240307`, `CLAUDE_3_{SONNET,OPUS}_2024*`,
`CLAUDE_3_5_{HAIKU,SONNET}_2024*`, `CLAUDE_3_7_SONNET_20250219(+_THINKING)`,
`CLAUDE_4_{OPUS,SONNET}`, `CLAUDE_4_5_{HAIKU,SONNET}(+_THINKING)`,
`ANTHROPIC_ANTIGRAVITY_RESEARCH(_THINKING)`, `ANTHROPIC_COMPATIBLE`.

**OpenAI** — two entries, no product lineup:
```
MODEL_OPENAI_COMPATIBLE
MODEL_OPENAI_GPT_OSS_120B_MEDIUM
```
No `GPT-…` display names appear in the binary.

---

## 3. Differential

| Dimension | Google Gemini | Anthropic Claude | OpenAI |
|---|---|---|---|
| **Display lineup** | 13+ products, 3 thinking tiers each | 4 products, up to 4 tiers (Low/Med/High/Max) | 2 IDs, **no display names** |
| **Wire codec** | `geminiapi/` + `vertex` + `web` + `client`; `generativelanguage/v1main`; `aiplatform/{master,v1beta1}` | `anthropicconverter` (`ToAnthropicRequest`, `ToVertexGenerateContentResponse`, `NewStreamDecoder`, `SetCacheControlForJetski`, `thinkingContentBlockProcessor`) | vendored `openai_go/v3` (+ `responses`, `realtime`, `live`) |
| **Pricing type** | `API` (Google-metered) | `BYOK` (+ `_OPEN_ROUTER_BYOK`, `_DATABRICKS`) | `BYOK` / `API` |
| **Modalities** | TEXT, **IMAGE** (2 dedicated image-gen models), **AUDIO** | TEXT (image in via media blocks) | TEXT |
| **Thinking tiers** | full range incl. `XHIGH` | full range incl. `MAX` | not observed as own tier set |
| **Specialty features** | computer-use (`COMPUTER_USE_EXPERIMENTAL`), thinking-tools, `INTERNAL_BYOM`, training-judge/checkpoint, eval variants, image gen | prompt **cache control**, thinking-block streaming, tool-use content blocks | generic compatibility shim |
| **Second role** | — | **POLICY / JUDGE MODEL** (see §4) | — |
| **Endpoint pinning** | gateway-pinned (`SetCloudCodeURL` rejected) | via BYOK / gateway | via BYOK / `ANTHROPIC_COMPATIBLE` / `OPENAI_COMPATIBLE` |

### Verdict on "are they favoring one?"

Yes, and it is structural, not cosmetic:

1. **Google is the spine.** `policy://gemini_default`, `buildDefaultGatewayCatalog`,
   `geminiapi` as the only backend with four transport sub-paths, the only provider
   with image-generation models and computer-use. Gemini is the default and the
   infrastructure.
2. **Anthropic is a full peer on capability, but delegated on cost.** Claude gets a
   genuine product lineup and the deepest thinking-tier exposure after Gemini — but
   almost every Claude entry is `BYOK` / `OPEN_ROUTER_BYOK` / `DATABRICKS`, i.e.
   **the customer's own key pays Anthropic, not Google.** The wire codec converts
   Jetski's internal schema to the Anthropic Messages API and back.
3. **OpenAI is the thinnest slot.** `OPENAI_COMPATIBLE` is a catch-all; there is no
   OpenAI product lineup, no OpenAI-specific thinking tiers, no dedicated codec
   beyond the vendored SDK. It is a "point it at any OpenAI-shaped endpoint" escape
   hatch, not an integrated provider.

**Economic summary:** Google-native = `MODEL_PRICING_TYPE_API`; third-party =
`MODEL_PRICING_TYPE_BYOK`. Google's models are the metered default; everyone else
is offloaded onto the customer's own contract.

---

## 4. The policy/judge binding — the most consequential finding

Strings recovered verbatim:

```
policy://gemini_default  →  claude-opus-4-6@default
                            claude-opus-4-8@default
policy://gemax_sampler   →  Gemini 3.1 Flash Image
                            claude-opus-4@20250514
claude-sonnet-5-5@default  (…aicode)
claude-sonnet-4-6@default  (…video)
claude-opus-5-5@default
```

And the judge machinery in `cortex/policyguardian/`:

```
vetting.(*Suite).askJudge            vetting.(*Suite).judgeSystemPrompt
vetting.(*Suite).judgeDestruction    vetting.(*Suite).isJudgeApproval
vetting.(*Suite).judgeDenyConditions vetting.(*Suite).judgeEarlierTurns
vetting.(*Suite).selectJudgeUserTurns vetting.(*Suite).checkJudgeLabels
vetting.(*Suite).irreversibleJudgeOutcome
vetting.(*Suite).withScaledCommJudgePrompt
remy.askRemyJudge                    remy.buildRemyJudgeUserContent
irreversible_judge_prompt.go
mixins.(*CustomizationsSection).GetJudgeCriteria
```

**Interpretation:** there is a named-policy registry (`policy://<name>` → model ID),
and `policy://gemini_default` resolves to **Claude Opus 4-6 / 4-8**. Combined with
`askJudge` / `judgeDestruction` / `irreversibleJudgeOutcome`, this is an LLM judge
that reviews destructive/irreversible actions.

> **For IT:** if that reading holds, a **non-Google model is in the safety
> adjudication path** — meaning prompts describing potentially destructive local
> actions may be sent to Anthropic as part of the approval decision. That is a
> materially different data-flow question from "the user picked Claude to chat
> with," and it is the single item I would put at the top of the list to confirm
> with the vendor.

Confidence: the `policy://` → model-ID strings and the judge function names are
**observed**. The claim that `policy://gemini_default` is *the* judge binding is
**strongly inferred** from adjacency (`policy://gemini_defaultclaude-opus-4-6@default
claude-opus-4-8@default` appears as one contiguous string blob) — it is not yet
proven by a schema field. Flag as "to confirm," not "confirmed."

---

## 5. Model-selection internals (`gdm/.../agent_monitoring/jetski`)

The monitor stack resolves its *own* models independently of user selection:

```
inferModelTierFromName     isBYOMModel
resolveModelName           normalizeBeyondModelName
resolveModelAPIFallback    stepModelName
applyModelSelection        appendModelTag / extractModelFromTags
ModelAPI                   (*jetskiContextProvider).ModelAPI
```

Plus `cortex/modelutils.{ParseModelTier, ResolveModelTierFromConfig, FormatModelTier,
ModelTierConfigFromTieredConfig}` and `gateway.applyConfiguredModelTiers`.

**Fallback chain (from function names + Tier log strings):**
`Static` → `Gateway` → `CCPA` → `Gemini` → `Beyond` (merged via `MergedModelProvider`),
then Tier 1 `models.list` → Tier 2 `fetchRemoteModelCatalog` → Tier 3 → Tier 4
`buildDefaultGatewayCatalog`, then `resolveModelAPIFallback`. Admin
`TieredModelConfig.ApplyToProto` sits above all of it.

**Feature gating by provider personality** (each string is an error condition):
`inlinedRequests`, `mediaProcessing`, `prominentPeople`, `customBaseModel`,
`maxOutputTokens`, `audioTrackExtraction`, `modelSelectionConfig`,
`validationDatasetUri` — *"only supported in Gemini Enterprise Agent Platform mode,
not in Gemini Developer API mode."* These Gemini-only parameters have **no
Anthropic or OpenAI equivalent in the binary**, so certain request shapes silently
cannot be expressed for Claude/OpenAI.

---

## 6. Jarvis — should you be concerned?

Everything Jarvis-related that exists in the binary:

```
MODEL_GOOGLE_JARVIS_V4S
MODEL_GOOGLE_JARVIS_PROXY
proxy-jarvis
orionfire;/aistudio/gemini-v4s-jarvis-sc
```

And its sibling codenames, which appear in the same constant cluster:

```
nemosreef · pureprism · orionfire · gentleisland · horizonDawn ·
cosmicforge · infinityjet · infinitybloom · rainSong · riftRunner ·
gentleisland · gemax_sampler
```

**What it is:** `MODEL_GOOGLE_JARVIS_*` is a **Google-internal Gemini variant**
("v4s"), reached through a proxy path `proxy-jarvis`, surfaced under an AI Studio
route `aistudio/gemini-v4s-jarvis-sc`. It is in the `MODEL_GOOGLE_*` namespace
alongside `GEMINI_*`, `TRAINING_JUDGE`, `TRAINING_CHECKPOINT`. It is **not a
third-party vendor** and there is no Jarvis-branded API, display name, or codec.

**Should you be concerned?** Not about Jarvis specifically — and being honest,
the name is doing more work in the room than the evidence supports. Treat it the
same as `orionfire` / `nemosreef` / `pureprism`: an internal, likely pre-release
Google model slot.

The two things that *are* worth raising, and they are about the whole internal
codename family, not Jarvis in particular:

1. **Unreleased endpoints.** Internal codename IDs mean traffic can be routed to
   non-GA infrastructure (`*.sandbox.googleapis.com`, `autopush-*`) that may not
   carry the same contractual data-handling terms as GA Gemini. Ask which model IDs
   in the catalog are GA vs. internal, and whether an enterprise admin can pin to
   GA-only — `AdminFileSetsModels` / `TieredModelConfig` should be able to do this.
2. **Training-restriction flag.** `MODEL_ACCESS_STATUS_RESTRICTED_FOR_TRAINING`
   exists as a real enum. Ask which entries carry it and which do not. That is the
   actual data-governance question, and it is more important than any codename.

If you want a one-liner for the writeup: *"Jarvis is an internal Google Gemini
codename (`JARVIS_V4S` / `JARVIS_PROXY`, routed via `proxy-jarvis` →
`aistudio/gemini-v4s-jarvis-sc`), not a separate product or vendor. Concern is
low and equal to other internal codenames; the real question for the vendor is
GA-vs-internal model status and the `RESTRICTED_FOR_TRAINING` flag."*

---

## 7. Summary for IT

- **Favoritism:** Google-first by construction (spine, default catalog, image-gen,
  computer-use, Gemini-only request parameters). Anthropic is a capable peer whose
  cost is offloaded to the customer via BYOK. OpenAI is a compatibility escape hatch.
- **Capability asymmetry:** image generation and computer-use are Google-only in
  this binary; prompt-cache control and thinking-block streaming are Anthropic-
  specific; there is no OpenAI-specific feature surface.
- **Highest-value open question:** `policy://gemini_default` → `claude-opus-4-6@default`
  combined with `askJudge` / `judgeDestruction` suggests a **non-Google model sits
  in the destructive-action adjudication path**. Confirm with the vendor.
- **Jarvis:** internal Google Gemini codename. Low, generic concern — not a
  distinct product. Ask about GA status and training-restriction instead.
