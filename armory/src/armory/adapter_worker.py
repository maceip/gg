"""Private adapter worker process role.

The parent launches this same signed executable over dedicated stdio pipes.
Only a fixed, reviewed adapter identifier and its typed inputs are accepted;
the worker cannot execute arbitrary code, shell commands or guest paths.
"""
from __future__ import annotations

import json
import os
from pathlib import Path
import sys
from typing import Any

MAX_LINE_BYTES = 1_100_000


def _execute(request: dict[str, Any]) -> dict[str, Any]:
    adapter_id = request.get("adapter")
    inputs = request.get("inputs")
    workspace = request.get("workspace")
    arsenal = request.get("arsenal")
    if not isinstance(adapter_id, str) or not adapter_id:
        return {"ok": False, "error": "Missing private adapter identifier"}
    if not isinstance(inputs, dict):
        return {"ok": False, "error": "Private adapter inputs must be a JSON object"}
    if not isinstance(workspace, str) or not workspace:
        return {"ok": False, "error": "Private adapter workspace is missing"}
    if not isinstance(arsenal, str) or not arsenal:
        return {"ok": False, "error": "Private adapter arsenal is missing"}

    from .errors import ArmoryError
    from . import adapter_factory

    try:
        adapter = adapter_factory.build_one(adapter_id, Path(arsenal))
        result = adapter(inputs, Path(workspace))
        return {"ok": True, "result": result}
    except ArmoryError as exc:
        return {"ok": False, "error": str(exc)[:3000]}
    except Exception as exc:  # keep host paths and tracebacks out of the parent
        return {"ok": False, "error": f"Adapter execution failed ({type(exc).__name__})"}


def serve(*, expected_handshake: str | None = None) -> int:
    if expected_handshake is not None and expected_handshake not in sys.argv:
        print("error: private adapter worker handshake missing", file=sys.stderr)
        return 2
    while True:
        line = sys.stdin.buffer.readline(MAX_LINE_BYTES + 1)
        if not line:
            return 0
        if len(line) > MAX_LINE_BYTES:
            print(json.dumps({"ok": False, "error": "Private adapter request exceeded size limit"}), flush=True)
            return 0
        try:
            request = json.loads(line)
        except (UnicodeDecodeError, json.JSONDecodeError):
            print(json.dumps({"ok": False, "error": "Malformed private adapter request"}), flush=True)
            continue
        if not isinstance(request, dict) or request.get("op") not in {"execute", "shutdown"}:
            print(json.dumps({"ok": False, "error": "Unsupported private adapter operation"}), flush=True)
            continue
        if request.get("op") == "shutdown":
            return 0
        response = _execute(request)
        print(json.dumps(response, separators=(",", ":")), flush=True)
        # Keep the process alive for the next bounded lane request; the
        # parent owns termination and replaces it after any timeout/cancel.
        # No extra request is accepted until the parent sends another line.
        continue


def main() -> int:
    handshake = sys.argv[1] if len(sys.argv) > 1 else None
    return serve(expected_handshake=handshake)


if __name__ == "__main__":
    raise SystemExit(main())
