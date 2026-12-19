"""Private same-executable worker roles and the jet-ski launch contract.

These flags are deliberately absent from the public argument parser.  Workers
are only launched by a trusted parent over private pipes, never by a model.
"""
from __future__ import annotations

import os
from pathlib import Path
import sys
from typing import Any

PRIVATE_QUICKJS_FLAG = "--armory-private-quickjs-worker"
PRIVATE_ADAPTER_FLAG = "--armory-private-adapter-worker"


def dispatch_private_role(argv: list[str]) -> int | None:
    """Handle private worker flags before any public CLI parsing."""
    if len(argv) < 2:
        return None
    role = argv[1]
    if role not in {PRIVATE_QUICKJS_FLAG, PRIVATE_ADAPTER_FLAG}:
        return None
    if len(argv) != 3 or len(argv[2]) < 16:
        print("error: invalid private worker invocation", file=sys.stderr)
        return 2
    handshake = argv[2]
    if role == PRIVATE_QUICKJS_FLAG:
        from .quickjs_worker import run

        run(expected_handshake=handshake)
        return 0
    from .adapter_worker import serve

    return serve(expected_handshake=handshake)


def private_worker_command(role: str, handshake: str) -> list[str]:
    """Build a direct-argv child command using the same signed executable when frozen."""
    if role not in {"quickjs", "adapter"}:
        raise ValueError(f"Unknown private worker role: {role}")
    if getattr(sys, "frozen", False):
        flag = PRIVATE_QUICKJS_FLAG if role == "quickjs" else PRIVATE_ADAPTER_FLAG
        return [sys.executable, flag, handshake]
    module = "armory.quickjs_worker" if role == "quickjs" else "armory.adapter_worker"
    return [sys.executable, "-I", "-E", "-m", module, handshake]


def private_worker_environment(*, frozen: bool) -> dict[str, str]:
    """Minimal environment for a private child; never inherits credentials."""
    if not frozen:
        return {}
    allowed = ("SYSTEMROOT", "WINDIR", "TEMP", "TMP", "TMPDIR")
    return {key: os.environ[key] for key in allowed if key in os.environ}


def private_worker_handshake() -> str:
    return os.urandom(24).hex()


def private_descriptor(
    *,
    executable: Path | None = None,
    binary_version: str = "0.1.0",
    corpus_version: str | None = None,
    partition_id: str = "0",
    workspace_path: Path | None = None,
    idle_timeout_ms: int = 300000,
) -> dict[str, Any]:
    """Language-neutral descriptor implemented by the existing native MCP connector."""
    exe = Path(executable or sys.executable).resolve()
    args = ["--profile", "jetski"]
    if partition_id:
        args.extend(["--partition", partition_id])
    args.append("stdio")
    payload: dict[str, Any] = {
        "contract": "armory.mcp-stdio-child",
        "contractVersion": 1,
        "serverId": "armory",
        "binaryVersion": binary_version,
        "corpusVersion": corpus_version or "development",
        "executable": str(exe),
        "sha256": "unavailable",
        "args": args,
        "cwd": str((workspace_path or Path.cwd()).resolve()),
        "env": {},
        "sensitiveEnvKeys": [],
        "timeoutsMs": {
            "initialize": 10000,
            "call": 180000,
            "cancelGrace": 2000,
            "shutdownGrace": 2000,
        },
        "idleTimeoutMs": idle_timeout_ms,
        "maxMessageBytes": 1048576,
        "maxResultBytes": 65536,
        "maxStderrBytes": 65536,
    }
    try:
        import hashlib

        if exe.is_file() and exe.stat().st_size < 2 * 1024 * 1024 * 1024:
            payload["sha256"] = hashlib.sha256(exe.read_bytes()).hexdigest()
    except OSError:
        pass
    return payload
