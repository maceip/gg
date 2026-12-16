#!/usr/bin/env python3
"""Mine the 2.41.1 language_server rodata for the containment-harness facts.

Static analysis only: reads `strings` output dumped from the installed binary.
Writes findings to the files next to this script so they can be committed as
evidence for every config key the harness relies on.
"""
import re, subprocess, sys, os, json

BIN = "/Applications/Antigravity.app/Contents/Resources/bin/language_server"
HERE = os.path.dirname(os.path.abspath(__file__))

def strings_blob():
    path = "/tmp/ls_241_strings.txt"
    if os.path.exists(path) and os.path.getsize(path) > 10_000_000:
        return open(path, encoding="utf-8", errors="replace").read()
    out = subprocess.run(["strings", "-a", BIN], capture_output=True, text=True)
    blob = out.stdout
    open(path, "w").write(blob)
    return blob

blob = strings_blob()
lines = blob.splitlines()

report = {}

# --- 1. remote hosts -------------------------------------------------------
host_re = re.compile(
    r"\b((?:[a-z0-9-]+\.)+(?:googleapis|google|googlers|cloudworkstations|"
    r"googleusercontent|gstatic|github|figma|deps\.dev|googlezip|withgoogle|"
    r"anthropic|openai|openrouter|databricks|sandbox\.googleapis|googleadservices)\b[!-/]?)"
    r"|([a-z0-9-]+\.(?:corp\.google\.com|google\.com\b))", re.I)
hosts = set()
for m in host_re.finditer(blob):
    h = (m.group(1) or m.group(2)).rstrip("!-/").lower().strip(".")
    if "." in h and not h.isdigit():
        hosts.add(h)
report["remote_hosts_sorted"] = sorted(hosts)

# --- 2. gateway / admin JSON schema (name line + json tag line pairing) ----
pairs = []
for i in range(len(lines) - 1):
    if lines[i + 1].startswith('json:"'):
        name = lines[i]
        if re.fullmatch(r"[A-Za-z_][A-Za-z0-9_]*", name):
            pairs.append((name, lines[i + 1]))
kw = re.compile(r"(gateway|admin|mcp|browser|market|plugin|permission|swarm|sandbox|"
                      r"terminal|model|tiered|wire|cert|api_?key|byok|override|"
                      r"outside|telemetry|url_?block|logging)", re.I)
report["json_schema_pairs"] = [
    {"field": n, "tag": t} for n, t in pairs if kw.search(t) or kw.search(n)]

# --- 3. AGY_/ANTIGRAVITY_/JETSKI_ env knobs --------------------------------
env_re = re.compile(r"\b((?:AGY|ANTIGRAVITY|JETSKI)_[A-Z0-9_]{2,})\b")
report["env_knobs"] = sorted(set(env_re.findall(blob)))

# --- 4. evidence lines (verbatim) for the load-bearing facts ---------------
evidence = {}
def grab(label, needle, before=120, after=240, n=2):
    hits = []
    for m in list(re.finditer(re.escape(needle), blob))[:n]:
        s = max(0, m.start() - before); e = min(len(blob), m.end() + after)
        hits.append(blob[s:e].replace("\n", " | "))
    evidence[label] = hits
grab("admin_settings_path", "/etc/antigravity/admin_settings.json")
grab("gateway_wire_protocol_error", "gateway wireProtocol %q is unsupported")
grab("gateway_cert_pair_rule", "clientCertPath (%q) and clientKeyPath")
grab("gateway_env_wire_protocol", "AGY_LLM_GATEWAY_WIRE_PROTOCOL")
grab("tier3_gateway_discovery", "Tier 3 (Gateway discovery")
grab("tier4_default_catalog", "Tier 4 (Built-in default catalog")
grab("models_list_empty_modelid", "models.list[%d] has an empty modelId")
grab("tiered_model_tier_errors", "no model ID found in TieredModelConfig")
grab("local_control_plane", "exa.language_server_pb.LanguageServerService/")
grab("csrf_header", "x-codeium-csrf-token")
grab("model_api_client_types", "must be 'ccpa', 'gemini', or 'stubby'")
grab("gemini_byok_fallback", "failed to read Gemini BYOK API key")
grab("anthropic_converter", "ToAnthropicRequest")
report["evidence"] = evidence

# --- 5. LanguageServerService method names (from rodata paths) -------------
svc_re = re.compile(r"/exa\.language_server_pb\.LanguageServerService/([A-Za-z0-9_]+)")
report["language_server_methods_rodata"] = sorted(set(svc_re.findall(blob)))

with open(os.path.join(HERE, "harness_facts.json"), "w") as f:
    json.dump(report, f, indent=1)

print(f"hosts={len(report['remote_hosts_sorted'])} "
      f"schema_pairs={len(report['json_schema_pairs'])} "
      f"env_knobs={len(report['env_knobs'])} "
      f"ls_methods={len(report['language_server_methods_rodata'])}")
