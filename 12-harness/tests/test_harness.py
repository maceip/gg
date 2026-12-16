#!/usr/bin/env python3
"""End-to-end harness tests, stdlib only.

Covers the two halves of the reconstitution:
  1. listener: model endpoints proxy to the operator upstream (scripted for
     the test), catalog discovery answers, non-model calls sink with
     valid shapes (gRPC trailers / Connect JSON), nothing is fabricated when
     no upstream exists, and everything lands in the capture log.
  2. client: JetskiClient speaks the Connect-JSON control plane with the
     x-codeium-csrf-token header against a mock server.

Exit code 0 = all pass. No network beyond 127.0.0.1. The listener binary is
built first by run_tests.sh (go build is a prerequisite).
"""
from __future__ import annotations

import http.server
import json
import os
import shutil
import socket
import ssl
import subprocess
import sys
import tempfile
import threading
import time
import urllib.request

HERE = os.path.dirname(os.path.abspath(__file__))
HARNESS = os.path.dirname(HERE)
LISTENER = os.path.join(HARNESS, "listener", "jetski-listener")
CLIENT = os.path.join(HARNESS, "client")

sys.path.insert(0, CLIENT)

PASS = FAIL = 0
CURRENT = ""


def check(name, fn):
    global PASS, FAIL, CURRENT
    CURRENT = name
    try:
        fn()
        PASS += 1
        print(f"  PASS  {name}")
    except Exception:
        FAIL += 1
        print(f"  FAIL  {name}")
        import traceback
        traceback.print_exc(limit=3)


def eq(a, b, msg=""):
    assert a == b, f"{msg} expected {b!r}, got {a!r}"


def free_port() -> int:
    s = socket.socket()
    s.bind(("127.0.0.1", 0))
    p = s.getsockname()[1]
    s.close()
    return p


class UpstreamHandler(http.server.BaseHTTPRequestHandler):
    """Scripted 'our own agent' endpoint: plays an OpenAI-compatible service."""

    def do_GET(self):
        if self.path == "/v1/models":
            self._json(200, {"object": "list",
                             "data": [{"id": "agent-model-x", "object": "model"}]})
        else:
            self._json(404, {"error": "not found"})

    def do_POST(self):
        n = int(self.headers.get("Content-Length", 0))
        body = json.loads(self.rfile.read(n) or b"{}")
        auth = self.headers.get("Authorization", "")
        if self.path == "/v1/chat/completions":
            if body.get("stream"):
                self.send_response(200)
                self.send_header("Content-Type", "text/event-stream")
                self.end_headers()
                chunk = {"choices": [{"delta": {"content": "hello from agent"}}]}
                sse = f"data: {json.dumps(chunk)}\n\n" + "data: [DONE]\n\n"
                self.wfile.write(sse.encode())
                self.seen_auth = getattr(self, "seen_auth", None)
                self.server.requests.append((self.path, body, auth))
                return
            self._json(200, {"id": "cmpl-test", "object": "chat.completion",
                             "choices": [{"message": {"role": "assistant",
                                                      "content": "hello from agent"}}],
                             "usage": {"total_tokens": 7}})
            self.server.requests.append((self.path, body, auth))
        elif self.path == "/v1/messages":
            self._json(200, {"id": "msg_test", "role": "assistant", "type": "message",
                             "content": [{"type": "text", "text": "hello from agent"}],
                             "usage": {"input_tokens": 3, "output_tokens": 4}})
            self.server.requests.append((self.path, body, auth))
        elif self.path.startswith("/v1beta/models/") and ":generateContent" in self.path:
            self._json(200, {"candidates": [{"content": {"parts": [{"text": "hello from agent"}],
                                                           "role": "model"}}],
                             "usageMetadata": {"totalTokenCount": 5}})
            self.server.requests.append((self.path, body, auth))
        else:
            self._json(404, {"error": f"no script for {self.path}"})

    def _json(self, code, obj):
        b = json.dumps(obj).encode()
        self.send_response(code)
        self.send_header("Content-Type", "application/json")
        self.send_header("Content-Length", str(len(b)))
        self.end_headers()
        self.wfile.write(b)

    def log_message(self, *a):  # silence
        pass


def start_upstream():
    srv = http.server.ThreadingHTTPServer(("127.0.0.1", 0), UpstreamHandler)
    srv.requests = []
    threading.Thread(target=srv.serve_forever, daemon=True).start()
    return srv


def start_listener(tmp, upstream_port, plain_port, with_upstream=True):
    tls_port = free_port()
    certs, capture = os.path.join(tmp, "certs"), os.path.join(tmp, "capture")
    args = [LISTENER, "-addr", f"127.0.0.1:{tls_port}", "-certs", certs,
            "-capture", capture,
            "-models", "agent-model-x,agent-model-pro"]
    if with_upstream:
        args += ["-upstream", f"http://127.0.0.1:{upstream_port}",
                 "-upstream-key", "test-key-123"]
    proc = subprocess.Popen(args, stdout=subprocess.DEVNULL, stderr=subprocess.STDOUT)
    base = f"https://127.0.0.1:{tls_port}"
    # wait for readiness (trust the CA the listener just wrote)
    cafile = os.path.join(certs, "ca.pem")
    for _ in range(60):
        try:
            urllib.request.urlopen(base + "/healthz", timeout=2,
                                   context=ssl_ctx(cafile))
            return proc, base, certs, capture, cafile
        except Exception:
            time.sleep(0.2)
    raise RuntimeError("listener did not come up")


def ssl_ctx(cafile):
    ctx = ssl.create_default_context(cafile=cafile)
    ctx.check_hostname = False  # tests dial by IP
    return ctx


def https(base, path, cafile, method="GET", body=None, headers=None):
    req = urllib.request.Request(base + path, data=body, method=method)
    for k, v in (headers or {}).items():
        req.add_header(k, v)
    if body is not None:
        req.add_header("Content-Type", "application/json")
    try:
        with urllib.request.urlopen(req, timeout=10, context=ssl_ctx(cafile)) as r:
            return r.status, r.read().decode()
    except urllib.error.HTTPError as e:
        return e.code, e.read().decode("utf-8", "replace")


# --------------------------------------------------------------------- tests
SUP: http.server.ThreadingHTTPServer = None  # set in main
BASE = CAFILE = CAPTURE = ""
LS = None


def t_catalog_openai():
    st, body = https(BASE, "/v1/models", CAFILE)
    eq(st, 200)
    data = json.loads(body)
    eq([m["id"] for m in data["data"]], ["agent-model-x", "agent-model-pro"])


def t_catalog_gemini():
    st, body = https(BASE, "/v1beta/models", CAFILE)
    eq(st, 200)
    gem = json.loads(body)
    eq(gem["models"][0]["name"], "models/agent-model-x")


def t_chat_completion_proxy():
    st, body = https(BASE, "/v1/chat/completions", CAFILE, "POST",
                     json.dumps({"model": "agent-model-x",
                                 "messages": [{"role": "user", "content": "hi"}]}).encode())
    eq(st, 200)
    out = json.loads(body)
    eq(out["choices"][0]["message"]["content"], "hello from agent")
    # upstream saw the call with our bearer key re-bound
    path, req_body, auth = SUP.requests[-1]
    eq(path, "/v1/chat/completions")
    eq(auth, "Bearer test-key-123")


def t_chat_completion_stream():
    st, body = https(BASE, "/v1/chat/completions", CAFILE, "POST",
                     json.dumps({"model": "agent-model-x", "stream": True,
                                 "messages": [{"role": "user", "content": "hi"}]}).encode())
    eq(st, 200)
    assert "data: [DONE]" in body and "hello from agent" in body, body
    SUP.requests.append(("/stream-seen", {}, ""))


def t_anthropic_messages_proxy():
    st, body = https(BASE, "/v1/messages", CAFILE, "POST",
                     json.dumps({"model": "claude-x", "max_tokens": 8,
                                 "messages": [{"role": "user", "content": "hi"}]}).encode(),
                     headers={"anthropic-version": "2023-06-01"})
    eq(st, 200)
    out = json.loads(body)
    eq(out["content"][0]["text"], "hello from agent")


def t_gemini_generate_proxy():
    st, body = https(BASE, "/v1beta/models/agent-model-x:generateContent", CAFILE,
                     "POST", json.dumps({"contents": [{"parts": [{"text": "hi"}]}]}).encode())
    eq(st, 200)
    out = json.loads(body)
    eq(out["candidates"][0]["content"]["parts"][0]["text"], "hello from agent")


def t_count_tokens_local():
    st, body = https(BASE, "/v1beta/models/agent-model-x:countTokens", CAFILE,
                     "POST", json.dumps({"contents": [{"parts": [{"text": "x" * 400}]}]}).encode())
    eq(st, 200)
    out = json.loads(body)
    assert out["totalTokens"] >= 1 and "estimate" in out["note"]


def t_connect_json_sink():
    st, body = https(BASE, "/exa.api_server_pb.ApiServerService/RecordCortexTrajectoryStep",
                     CAFILE, "POST", json.dumps({"step": 1}).encode(),
                     headers={"Content-Type": "application/json"})
    eq(st, 200)
    eq(json.loads(body), {})


def t_grpc_sink_trailers():
    """gRPC-shaped call gets a 200 with grpc-status 0 (curl speaks h2)."""
    frame = tempfile.NamedTemporaryFile(prefix="grpc_frame_", delete=False)
    frame.write(b"\x00\x00\x00\x00\x00")  # unary frame: flag+len+empty payload
    frame.close()
    try:
        out = subprocess.run(
            ["curl", "-sk", "--http2", "-o", "/dev/null", "-D", "-",
             "-X", "POST", "-H", "Content-Type: application/grpc",
             "--data-binary", "@" + frame.name, "-w", "\nHTTP_CODE=%{http_code}\n",
             BASE + "/google.gca.aicode.v1main.JetskiRemoteAgentProxyService/ListAgents"],
            capture_output=True, text=True)
    finally:
        os.unlink(frame.name)
    assert "HTTP_CODE=200" in out.stdout, out.stdout
    assert "content-type: application/grpc" in out.stdout.lower(), out.stdout


def t_clearcut_sink():
    st, body = https(BASE, "/log", CAFILE, "POST", b"{}", headers={})
    eq(st, 200)
    eq(json.loads(body), {})


def t_sni_leaf_for_contained_host():
    """SNI of a contained host gets a leaf signed by the harness CA."""
    host = "aicode.googleapis.com"
    port = BASE.rsplit(":", 1)[1]
    out = subprocess.run(
        ["curl", "-sk", "--resolve", f"{host}:{port}:127.0.0.1",
         "-o", "/dev/null", "-w", "%{ssl_verify_result} %{http_code}", BASE.replace("127.0.0.1", host) + "/healthz"],
        capture_output=True, text=True)
    assert out.stdout.strip().endswith("200"), out.stdout


def t_capture_log_written():
    files = [f for f in os.listdir(CAPTURE) if f.endswith(".jsonl")]
    assert files, "no capture file"
    lines = open(os.path.join(CAPTURE, files[0])).read().splitlines()
    kinds = {}
    for ln in lines:
        rec = json.loads(ln)
        if "/v1/chat/completions" == rec["path"] or ":generateContent" in rec["path"] or rec["path"] == "/v1/messages":
            kinds["model"] = True
        else:
            kinds["sink"] = True
    assert kinds.get("model") and kinds.get("sink"), json.dumps(kinds)


def t_no_upstream_is_503_never_fake():
    tmp = tempfile.mkdtemp(prefix="harness_noup_")
    try:
        proc, base, certs, capture, cafile = start_listener(tmp, SUP.server_address[1], 0,
                                                            with_upstream=False)
        try:
            st, body = https(base, "/v1/chat/completions", cafile, "POST",
                             json.dumps({"model": "x", "messages": []}).encode())
            eq(st, 503)
            assert "harness_upstream_missing" in body, body
        finally:
            proc.terminate()
            proc.wait(timeout=5)
    finally:
        shutil.rmtree(tmp, ignore_errors=True)


# -- client tests against a mock control plane -------------------------------
class MockLSHandler(http.server.BaseHTTPRequestHandler):
    def do_POST(self):
        n = int(self.headers.get("Content-Length", 0))
        body = json.loads(self.rfile.read(n) or b"{}")
        self.server.seen.append((self.path,
                                 self.headers.get("x-codeium-csrf-token"),
                                 body))
        if "Boom" in self.path:
            self.send_response(500)
            b = b'{"message": "boom"}'
            self.send_header("Content-Length", str(len(b)))
            self.end_headers()
            self.wfile.write(b)
            return
        b = json.dumps({"echo": body}).encode()
        self.send_response(200)
        self.send_header("Content-Type", "application/json")
        self.send_header("Content-Length", str(len(b)))
        self.end_headers()
        self.wfile.write(b)

    def do_GET(self):
        if self.path == "/healthz":
            b = b'{"ok": true}'
            self.send_response(200)
            self.send_header("Content-Length", str(len(b)))
            self.end_headers()
            self.wfile.write(b)

    def log_message(self, *a):
        pass


def t_client_json_with_csrf():
    from jetski_client import JetskiClient
    srv = http.server.ThreadingHTTPServer(("127.0.0.1", 0), MockLSHandler)
    srv.seen = []
    threading.Thread(target=srv.serve_forever, daemon=True).start()
    try:
        c = JetskiClient(address=f"127.0.0.1:{srv.server_address[1]}",
                         csrf_token="tok-123")
        out = c.call("GetServerConfiguration", {"a": 1})
        eq(out, {"echo": {"a": 1}})
        path, tok, body = srv.seen[-1]
        eq(path, "/exa.language_server_pb.LanguageServerService/GetServerConfiguration")
        eq(tok, "tok-123")
        eq(c.healthz(), {"ok": True})

        from jetski_client import JetskiError
        try:
            c.call("Boom")
            raise AssertionError("expected JetskiError")
        except JetskiError as e:
            eq(e.status, 500)
            assert "boom" in e.body
    finally:
        srv.shutdown()


def main():
    global SUP, BASE, CAFILE, CAPTURE, LS
    tmp = tempfile.mkdtemp(prefix="harness_test_")
    SUP = start_upstream()
    LS, BASE, certs, CAPTURE, CAFILE = start_listener(tmp, SUP.server_address[1], 0)
    try:
        for fn in [t_catalog_openai, t_catalog_gemini, t_chat_completion_proxy,
                   t_chat_completion_stream, t_anthropic_messages_proxy,
                   t_gemini_generate_proxy, t_count_tokens_local,
                   t_connect_json_sink, t_grpc_sink_trailers, t_clearcut_sink,
                   t_sni_leaf_for_contained_host, t_capture_log_written,
                   t_no_upstream_is_503_never_fake, t_client_json_with_csrf]:
            check(fn.__name__, fn)
    finally:
        LS.terminate()
        LS.wait(timeout=5)
        SUP.shutdown()
        shutil.rmtree(tmp, ignore_errors=True)
    print(f"\n{'=' * 46}\nPASS {PASS}   FAIL {FAIL}\n{'=' * 46}")
    return 1 if FAIL else 0


if __name__ == "__main__":
    sys.exit(main())
