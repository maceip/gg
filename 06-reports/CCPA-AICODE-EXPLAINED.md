# CCPA vs AICode — the backend migration hidden in the model client

Static analysis of `language_server`. Evidence: flag help strings, error-taxonomy
constants, and the `code_assist_client` / `modelapiccpa` symbol graph.

---

## 1. The one line that answers the question

Recovered verbatim from the binary:

```
Which model client to use: ccpa or gemini. Defaults to ccpa.
```

**CCPA is the default model client.** Not Gemini. Not AICode. CCPA.

And the routing behaviour:

```
CCPA routed this account to AICode; serving AICode FetchConfig flags after %v
Use AICode prediction flow changed: %t -> %t
failed to dial aicode endpoint
cannot auth device: %v
```

So: the client is named CCPA, but **traffic is progressively being routed to
AICode**, per account, with a live switch and a shadow-eval harness watching both.

---

## 2. What CCPA and AICode each are

| | **CCPA** | **AICode** |
|---|---|---|
| Position | **legacy** Cloud Code prediction client | **new** Google AI-Code backend |
| Lives in | `language_server/code_assist_client/codeassistclient` | `google.gca.aicode.v1main.*` + `language_server/modelapiccpa` |
| Wire codec | `ccpaConverter` (`ToRequestPayload`, `ToGenerateContentResponse`, `ToStreamGenerateContentResponse`, `marshalCCPARequest`) | `aicodeConverter` |
| Endpoints | `cloudcode-pa` family: `autopush-cloudcode-pa.sandbox.googleapis.com` | `aicode.googleapis.com`, `autopush-aicode.sandbox.googleapis.com`, `preprod-aicode.sandbox.googleapis.com` |
| RPC surface | legacy Code Assist prediction | `google.gca.aicode.v1main.PredictionService/{GenerateContent,BidiGenerateContent}`, `ManagementService/{GetUserInfo,...}`, `JetskiRemoteAgentProxyService` (117 methods) |
| Error taxonomy | `ccpa_error` | `aicode_403`, `aicode_error_reason`, `aicode_scope_missing`, `aicode_oauth_scope_status` |
| Status | incumbent, being shadowed out | target |

> **On the acronym — searched exhaustively, it is NOT spelled out in the binary.**
> Every occurrence of `ccpa`/`CCPA` was extracted with context. There is no
> "Cloud Code Prediction API"-style expansion anywhere. What literally exists:
>
> | Form | Example |
> |---|---|
> | config field label | `CCPA API URL` (sits next to `workspace_id`, `sandbox_mode`, `app_data_dir`) |
> | client-type enum value | `invalid model API client type %q: must be 'ccpa', 'gemini', or 'stubby'` |
> | flag help | `Which model client to use: ccpa or gemini. Defaults to ccpa.` |
> | flag name | `use_ccpa_for_eval` |
> | log/error strings | `failed to convert AI Code response to CCPA GenerateContentResponse`, `AICode FetchConfig failed, falling back to CCPA ListExperiments`, `AICode FetchLicenses rejected the token for missing scope; falling back to CCPA LoadCodeAssist` |
> | Go identifiers | `modelapiccpa`, `ccpaConverter`, `ccpaLoadSnapshot`, `ccpaRoutesToAICode` |
> | telemetry fields | `ccpa_endpoint`, `ccpa_cooldown`, `ccpa_tier`, `ccpa_user_tier`, `ccpa_value`, `ccpa_latency_ms`, `ccpa_err`, `ccpa_missing`, `ccpa_ineligible`, `ccpa_ineligible_reason_code`, `ccpa_ineligible_reason_message`, `ccpa_ineligible_tier_id`, `ccpa_exp_ids_count`, `ccpa_missing_count` |
>
> **What it does is unambiguous even though the name is not:** the CCPA methods are
> `LoadCodeAssist` and `ListExperiments`, its package is `code_assist_client`, its
> endpoint family is `cloudcode-pa`, and it carries the header
> `x-cloudaicompanion-trace-id`. So CCPA is the **Google Code Assist / Cloud AI
> Companion prediction client**. The three model-API client types are `ccpa`,
> `gemini`, and `stubby` — i.e. Code Assist, the public Gemini API, and Google's
> internal **Stubby** RPC (`StubbyAuthProvider` also appears).
>
> Best-evidence reading (labeled inference, not fact): the initials line up with
> the `cloudcode-pa` endpoint, so "Cloud Code … API" is the most likely family.
> I cannot prove the middle words from this binary. If the exact expansion is
> needed for a compliance document, ask the vendor — do not let me guess it into
> a report. (Also checked: there is no "quad code" string; the only `quad`
> hits are Chrome DevTools Protocol `dom.Quad` / `GetContentQuadsArgs` from the
> browser-automation layer, which is unrelated.)

---

## 3. The migration machinery (this is the interesting part)

All from `code_assist_client/codeassistclient`:

**Routing / cutover**
```
ccpaRoutesToAICode              mapCCPAEndpointToAICode
shouldFallbackJetskiToCCPA      HasNoCCPAAccess
noCCPAFlags                     isLegacyCCPAFlag
```

**Both inference paths coexist**
```
generateContentFromCCPA                       streamGenerateContentFromCCPA
streamGenerateContentWithContinuationFromCCPA openNextCCPAContinuationLeg
classifyCCPAMidStreamRetryError               ccpaLoadSnapshot (atomic)
```

**Shadow evaluation — run both, diff the results**
```
runAICodeShadowEval                     shouldRunAICodeShadowEval
runAICodeFetchLicensesShadowEvalAtEpoch recordFetchLicensesShadowEval
runAICodeQuotaSummaryShadowEval         startFetchLicensesShadowEval
AwaitFetchLicensesShadowEvals           SetShadowCallAICodeFetchLicenses
shadowModeAICodeFetchQuotaStatus        "shadow-call-aicode-mendel": true
```

And the diff log format recovered verbatim:

```
[AICode Shadow Eval] matching=%d diff=%d
   (aicode_missing=%d ccpa_missing=%d value_mismatch=%d)
   ccpa_ms=%d aicode_ms=%d
```

**Interpretation:** Google is running a production **shadow cutover**. For a sampled
fraction of requests the binary calls both CCPA and AICode, compares the responses
(`matching` / `diff` / `value_mismatch`), records which side was missing
(`aicode_missing`, `ccpa_missing`) and the latency of each (`ccpa_ms`, `aicode_ms`),
and exposes the decision through a Mendel experiment flag
(`shadow-call-aicode-mendel`). When the numbers are good, `ccpaRoutesToAICode`
flips the account over; `shouldFallbackJetskiToCCPA` is the escape hatch back.

For IT this is worth knowing for two reasons: (1) **a single logical request can
generate two outbound model calls** while shadowing is active — netflow and cost
both see 2×; (2) the cutover is account-scoped and experiment-flag driven, so
behaviour is not uniform across your fleet.

---

## 4. There are actually five wire paths, not two

`codeassist/shared/converters/` holds five codecs:

| Converter | Target |
|---|---|
| `ccpaConverter` | legacy Cloud Code prediction API |
| `aicodeConverter` | `google.gca.aicode.v1main` (new mainline) |
| `baicodeConverter` | `google.cloud.businessaicode.v1beta` — **BAIC = Business AICode** |
| `anthropicconverter` | Anthropic Messages API |
| `openaiconverter` | OpenAI-compatible |

And three Google API families on the wire:

| Namespace | Contents | Note |
|---|---|---|
| `google.internal.cloud.code.v1internal.*` | `CloudCode`, `JetskiService`, `PredictionService` | internal Cloud Code |
| `google.cloud.businessaicode.v1beta.*` | `ManagementService`, `TelemetryService`, `PredictionService` | BAIC — business tier; `FetchBAICAdminControls`, `hasBAICClient` |
| `google.gca.aicode.v1main.*` | `PredictionService`, `ManagementService`, `JetskiRemoteAgentProxyService` | AICode mainline + fleet control plane |

Plus `google.cloud.aiplatform.{master,v1beta1}` (Vertex) and
`google.ai.generativelanguage.v1main` (Gemini API).

BAIC is a second, business-facing control surface with its own admin path
(`FetchBAICAdminControls` vs `FetchAdminControls`) and its own quota
(`dark-launch-aicode-quota-status`). Treat it as a distinct trust boundary from
consumer AICode.

---

## 5. What IT should take from this

1. **Default is CCPA, target is AICode.** Expect the migration to continue; pin or
   monitor accordingly. `isLegacyCCPAFlag` / `noCCPAFlags` suggest the legacy path
   is already flag-gated and could disappear in a future build.
2. **Shadow eval doubles outbound calls.** Look for `[AICode Shadow Eval]` in logs
   and account for 2× model egress and 2× cost on shadowed traffic.
3. **Three Google backends is not one.** `cloud.code.v1internal`, `businessaicode.v1beta`,
   `gca.aicode.v1main` are separate services with separate admin and quota surfaces.
   An egress allowlist that names only `aicode.googleapis.com` will be wrong.
4. **Fallback is real.** `shouldFallbackJetskiToCCPA` means a transient AICode
   failure can silently move traffic back to the legacy endpoint — useful to know if
   you see traffic patterns shifting.
5. **Cost attribution.** `MODEL_PRICING_TYPE_{API,BYOK,STATIC_CREDIT}` plus per-backend
   quota buckets (`BeyondModelInfo.quota_bucket_team` / `quota_bucket_name`) means
   spend is split across Google metering and customer BYOK. Ask for the model-ID →
   pricing-type table so chargeback can be done.

---

## 6. Summary sentence for the writeup

> The model client is **CCPA by default** (`Which model client to use: ccpa or
> gemini. Defaults to ccpa.`) and is being migrated to Google's **AICode** backend
> via `ccpaRoutesToAICode` / `mapCCPAEndpointToAICode`, with a production
> **shadow-eval harness** that calls both and logs `aicode_missing` /
> `ccpa_missing` / `value_mismatch` / `ccpa_ms` / `aicode_ms`. A third Google
> family, **BAIC** (`google.cloud.businessaicode.v1beta`), runs the business/admin
> surface. Combined with the Anthropic and OpenAI codecs, five distinct wire paths
> leave this binary.
