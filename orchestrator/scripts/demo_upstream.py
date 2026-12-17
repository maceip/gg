#!/usr/bin/env python3
"""Scripted "our own agent" upstream for the integration check.

Plays the operator-owned OpenAI-compatible model endpoint DIRECTLY — the
reconstituted engine's gateway points at this with no listener, no
Antigravity binary, nothing else on the path: answer one read_file
tool-call round, then finish. This is a test/demo double for the
integration script — the production upstream is your real agent endpoint.
Stdlib only.
"""
import json, sys
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer

MODEL_ID = "demo-agent-model"

def _completion(text):
    return json.dumps({
        "id": "demo", "object": "chat.completion",
        "choices": [{"index": 0, "message": {"role": "assistant", "content": text},
                     "finish_reason": "stop"}],
        "usage": {"prompt_tokens": 10, "completion_tokens": 12},
    }).encode()

class H(BaseHTTPRequestHandler):
    def do_GET(self):
        if self.path == "/v1/models":
            body = json.dumps({"object": "list",
                               "data": [{"id": MODEL_ID, "object": "model"}]}).encode()
            self.send_response(200)
            self.send_header("Content-Type", "application/json")
            self.send_header("Content-Length", str(len(body)))
            self.end_headers()
            self.wfile.write(body)
            return
        self.send_error(404)

    def do_POST(self):
        if self.path != "/v1/chat/completions":
            self.send_error(404)
            return
        n = int(self.headers.get("Content-Length", 0))
        req = json.loads(self.rfile.read(n) or b"{}")
        msgs = req.get("messages", [])
        last = msgs[-1]["content"] if msgs else ""
        if "TOOL_RESULT_MARKER" not in last and "tool" not in (msgs[-1]["role"] if msgs else ""):
            text = ("The user wants facts.\n```tool_call\n"
                    '{"name": "read_file", "args": {"path": "notes.txt"}}\n```')
        else:
            text = "FINAL: the notes say: " + last[:200]
        body = _completion(text)
        self.send_response(200)
        self.send_header("Content-Type", "application/json")
        self.send_header("Content-Length", str(len(body)))
        self.end_headers()
        self.wfile.write(body)

    def log_message(self, *a):
        pass

if __name__ == "__main__":
    ThreadingHTTPServer(("127.0.0.1", int(sys.argv[1])), H).serve_forever()
