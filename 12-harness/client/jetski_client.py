#!/usr/bin/env python3
"""jetski_client.py — drive the real language_server (Jetski) from your agents.

The binary's local control plane is Connect-RPC over plain HTTP with JSON
bodies — proven inside the binary itself (2.41.1 rodata ships a developer
doc that curls exactly this shape):

    curl -sf -H "Content-Type: application/json" \\
         -H "x-codeium-csrf-token: ${ANTIGRAVITY_CSRF_TOKEN}" \\
         -d '{"serverName": "tasks_tasks"}' \\
         "http://${ANTIGRAVITY_LS_ADDRESS:-localhost:5387}/\\
exa.language_server_pb.LanguageServerService/RefreshMcpServers"

This module wraps that surface for programmatic agents:

    from jetski_client import JetskiClient
    ls = JetskiClient()                       # env: ANTIGRAVITY_LS_ADDRESS/CSRF
    ls.healthz()
    cfg = ls.get_server_configuration()
    conv = ls.call("HandleCascadeUserInteraction", {...payload...})

Request-message field names live in the binary's proto layer and were NOT
fully recovered (language_server.proto descriptor is truncated in the
extraction) — so `call()` is a pass-through: whatever your agent puts in the
dict goes on the wire as JSON, and the server's validation errors come back
verbatim, which doubles as schema discovery. Method names (416 of them,
2.41.1) are in ../analysis-2.41.1/harness_facts.json; `list_methods()` reads
that file when present.

Stdlib only.
"""
from __future__ import annotations

import json
import os
import sys
import urllib.error
import urllib.request

DEFAULT_ADDRESS = "localhost:5387"
SERVICE = "exa.language_server_pb.LanguageServerService"


class JetskiError(RuntimeError):
    def __init__(self, method: str, status: int, body: str):
        super().__init__(f"{SERVICE}/{method} -> HTTP {status}: {body[:500]}")
        self.method, self.status, self.body = method, status, body


class JetskiClient:
    """JSON/Connect client for the language_server local control plane."""

    def __init__(self, address: str | None = None, csrf_token: str | None = None,
                 timeout: float = 120.0, scheme: str = "http"):
        self.address = (address or os.environ.get("ANTIGRAVITY_LS_ADDRESS")
                        or DEFAULT_ADDRESS).replace("http://", "").replace("https://", "")
        self.scheme = scheme
        # The token is a shared secret with *our own* launched instance; the
        # harness launch exports it, the client reads the same env.
        self.csrf_token = (csrf_token or os.environ.get("ANTIGRAVITY_CSRF_TOKEN")
                           or _legacy_token() or "")
        self.timeout = timeout

    # -- generic call ------------------------------------------------------
    def call(self, method: str, payload: dict | None = None) -> dict:
        url = f"{self.scheme}://{self.address}/{SERVICE}/{method}"
        body = json.dumps(payload or {}).encode()
        req = urllib.request.Request(url, data=body, method="POST")
        req.add_header("Content-Type", "application/json")
        if self.csrf_token:
            req.add_header("x-codeium-csrf-token", self.csrf_token)
        try:
            with urllib.request.urlopen(req, timeout=self.timeout) as resp:
                raw = resp.read().decode()
        except urllib.error.HTTPError as e:
            raise JetskiError(method, e.code, e.read().decode("utf-8", "replace")) from None
        except urllib.error.URLError as e:
            raise JetskiError(method, 0, f"connection failed: {e.reason}") from None
        if not raw:
            return {}
        try:
            return json.loads(raw)
        except json.JSONDecodeError:
            return {"_raw": raw}

    # -- convenience wrappers (recovered method names) ---------------------
    def healthz(self) -> dict:
        """`/healthz` on the same port (documented in-binary)."""
        with urllib.request.urlopen(f"{self.scheme}://{self.address}/healthz",
                                    timeout=self.timeout) as resp:
            return json.loads(resp.read().decode() or "{}")

    def get_capabilities(self) -> dict:
        """GetCapabilities — schema-recovered message (supports_hook_result_proto_bytes)."""
        return self.call("GetCapabilities", {})

    def get_server_configuration(self) -> dict:
        """GetServerConfiguration — returns LanguageServerConfig."""
        return self.call("GetServerConfiguration", {})

    def handle_cascade_user_interaction(self, payload: dict) -> dict:
        """HandleCascadeUserInteraction — one Cascade turn (streaming RPC;
        the JSON path returns when the turn completes)."""
        return self.call("HandleCascadeUserInteraction", payload)

    def get_cascade_trajectory(self, payload: dict) -> dict:
        return self.call("GetCascadeTrajectory", payload)

    def get_conversation_metadata(self, payload: dict) -> dict:
        return self.call("GetConversationMetadata", payload)

    def fork_conversation(self, payload: dict) -> dict:
        return self.call("ForkConversation", payload)

    def wait_for_conversation_fully_idle(self, payload: dict) -> dict:
        return self.call("WaitForConversationFullyIdle", payload)

    # -- introspection ------------------------------------------------------
    def list_methods(self) -> list:
        facts = os.path.join(os.path.dirname(os.path.abspath(__file__)),
                             "..", "analysis-2.41.1", "harness_facts.json")
        if not os.path.exists(facts):
            return []
        with open(facts) as f:
            return json.load(f).get("language_server_methods_rodata", [])


def _legacy_token() -> str:
    """A launched-but-unset token is generated by the app; the harness always
    exports one, so this only matters for driving an app-managed instance."""
    for p in ("~/.gemini/antigravity-cli/settings.json",):
        path = os.path.expanduser(p)
        if os.path.exists(path):
            try:
                blob = json.load(open(path))
                tok = blob.get("csrfToken") or blob.get("csrf_token")
                if tok:
                    return tok
            except Exception:
                pass
    return ""


# --- CLI ---------------------------------------------------------------------
def _cli(argv):
    if len(argv) < 2:
        print(__doc__)
        print("usage: jetski_client.py <method> ['<json payload>']")
        print("       jetski_client.py --methods")
        print("       jetski_client.py --healthz")
        return 2
    if argv[1] == "--methods":
        for m in JetskiClient().list_methods():
            print(m)
        return 0
    c = JetskiClient()
    if argv[1] == "--healthz":
        print(json.dumps(c.healthz(), indent=2))
        return 0
    payload = json.loads(argv[2]) if len(argv) > 2 else {}
    print(json.dumps(c.call(argv[1], payload), indent=2))
    return 0


if __name__ == "__main__":
    sys.exit(_cli(sys.argv))
