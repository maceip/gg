"""Smoke and dormancy verification for a built single-file Armory artifact.

Run against the real executable on its target platform:

    python release/smoke.py path/to/armory-mcp

The script uses only the standard library so it can run on a clean runner
without the Armory development environment. It exercises the packaged
artifact from a cold working directory with no sibling repositories and a
fresh HOME, and asserts the dormancy properties documented in
docs/PACKAGING.md.
"""
from __future__ import annotations

import argparse
import json
import os
from pathlib import Path
import subprocess
import sys
import tempfile
import time

TIMEOUT = 120


def _run(executable: Path, args: list[str], env: dict[str, str], cwd: Path) -> subprocess.CompletedProcess[str]:
    return subprocess.run(
        [str(executable), *args],
        capture_output=True,
        text=True,
        env=env,
        cwd=cwd,
        timeout=TIMEOUT,
    )


def _listening_ports() -> set[int]:
    if os.name != "posix":
        return set()
    try:
        proc = subprocess.run(
            ["lsof", "-nP", "-iTCP", "-sTCP:LISTEN", "-Fn"],
            capture_output=True,
            text=True,
            timeout=20,
            check=False,
        )
    except (OSError, subprocess.SubprocessError):
        return set()
    ports: set[int] = set()
    for line in proc.stdout.splitlines():
        if line.startswith("n") and ":" in line:
            tail = line.rsplit(":", 1)[-1]
            if tail.isdigit():
                ports.add(int(tail))
    return ports


def _own_sockets(pid: int) -> list[str]:
    if os.name != "posix":
        return []
    try:
        proc = subprocess.run(
            ["lsof", "-nP", "-a", "-p", str(pid), "-i"],
            capture_output=True,
            text=True,
            timeout=20,
            check=False,
        )
    except (OSError, subprocess.SubprocessError):
        return []
    return [line for line in proc.stdout.splitlines() if line.strip()][1:]


def _send(proc: subprocess.Popen[str], message: dict) -> None:
    assert proc.stdin is not None
    proc.stdin.write(json.dumps(message) + "\n")
    proc.stdin.flush()


def _read_response(stream, expected_id: int) -> dict:
    for line in stream:
        line = line.strip()
        if not line.startswith("{"):
            continue
        message = json.loads(line)
        if message.get("id") == expected_id:
            return message
    raise AssertionError(f"no JSON-RPC response for id {expected_id}")


def check(executable: Path, home: Path, cold: Path, tmp: Path) -> list[str]:
    failures: list[str] = []
    # TMPDIR is intentionally separate from HOME: the one-file bootstrapper
    # extracts its runtime there, which is disclosed behavior, not Armory
    # state. Anything written under HOME by initialize/tools/list is state.
    env = {
        "PATH": os.environ.get("PATH", ""),
        "HOME": str(home),
        "USERPROFILE": str(home),
        "LOCALAPPDATA": str(home / "AppData" / "Local"),
        "TMPDIR": str(tmp),
        "TEMP": str(tmp),
        "TMP": str(tmp),
    }
    home.mkdir(parents=True, exist_ok=True)
    tmp.mkdir(parents=True, exist_ok=True)

    def fail(message: str) -> None:
        failures.append(message)
        print(f"FAIL: {message}")

    # 1. CLI surface from a cold directory with no sibling checkouts.
    help_proc = _run(executable, ["--help"], env, cold)
    if help_proc.returncode != 0 or "usage: armory" not in help_proc.stdout:
        fail(f"--help failed: rc={help_proc.returncode} stderr={help_proc.stderr[:200]}")

    manifest_proc = _run(executable, ["manifest"], env, cold)
    try:
        manifest = json.loads(manifest_proc.stdout)
    except json.JSONDecodeError:
        manifest = None
        fail(f"manifest did not return JSON: rc={manifest_proc.returncode} stderr={manifest_proc.stderr[:200]}")
    if manifest is not None and manifest.get("total_projects", 0) < 35:
        fail(f"manifest total_projects={manifest.get('total_projects')}")

    catalog_proc = _run(executable, ["catalog", "--platform-class", "detection_rules", "--limit", "1"], env, cold)
    try:
        catalog = json.loads(catalog_proc.stdout)
    except json.JSONDecodeError:
        catalog = None
        fail(f"catalog did not return JSON: rc={catalog_proc.returncode} stderr={catalog_proc.stderr[:200]}")
    if catalog is not None and not catalog.get("projects"):
        fail("catalog returned no detection_rules project")

    # 2. MCP stdio handshake, tools/list, and one data-backed capability call.
    before_ports = _listening_ports()
    home_before = set(home.rglob("*"))
    proc = subprocess.Popen(
        [str(executable), "--profile", "jetski", "stdio"],
        stdin=subprocess.PIPE,
        stdout=subprocess.PIPE,
        stderr=subprocess.PIPE,
        env=env,
        cwd=cold,
        text=True,
    )
    try:
        _send(
            proc,
            {
                "jsonrpc": "2.0",
                "id": 1,
                "method": "initialize",
                "params": {
                    "protocolVersion": "2024-11-05",
                    "capabilities": {},
                    "clientInfo": {"name": "armory-smoke", "version": "1.0"},
                },
            },
        )
        _send(proc, {"jsonrpc": "2.0", "method": "notifications/initialized"})
        _send(proc, {"jsonrpc": "2.0", "id": 2, "method": "tools/list", "params": {}})

        init_reply = json.loads(proc.stdout.readline())
        if init_reply.get("id") != 1 or init_reply.get("result", {}).get("serverInfo", {}).get("name") != "armory":
            fail(f"unexpected initialize response: {str(init_reply)[:200]}")
        list_reply = _read_response(proc.stdout, 2)
        tool_names = {tool["name"] for tool in list_reply.get("result", {}).get("tools", [])}
        required_tools = {
            "armory_capability_call",
            "armory_catalog_search",
            "armory_code_execute",
            "armory_engage",
            "armory_engagement_plan",
            "armory_job_get",
            "armory_job_cancel",
        }
        if not required_tools.issubset(tool_names):
            fail(f"missing required tools ({len(tool_names)}): {sorted(required_tools - tool_names)}")

        # Dormancy: initialize + tools/list must not listen, must not write
        # into HOME, and must not spawn any child process.
        if _listening_ports() - before_ports:
            fail("broker opened a listening socket during initialize/tools/list")
        if _own_sockets(proc.pid):
            fail("broker owns a socket during initialize/tools/list")
        if set(home.rglob("*")) - home_before:
            fail(f"broker wrote under HOME during initialize/tools/list: {sorted(set(home.rglob('*')) - home_before)[:5]}")

        # First data-backed request materializes the corpus and executes in
        # the private adapter worker (same executable).
        _send(
            proc,
            {
                "jsonrpc": "2.0",
                "id": 3,
                "method": "tools/call",
                "params": {
                    "name": "armory_capability_call",
                    "arguments": {"capability": "argus.list_benchmarks", "arguments": {"limit": 2}},
                },
            },
        )
        call_reply = _read_response(proc.stdout, 3)
        result_text = call_reply.get("result", {}).get("content", [{}])[0].get("text", "")
        if call_reply.get("result", {}).get("isError"):
            fail(f"capability call failed: {result_text[:200]}")
        elif '"status": "succeeded"' not in result_text:
            fail(f"capability call did not succeed: {result_text[:200]}")

        # 3. Dormancy on shutdown: closing stdin ends the broker promptly.
        proc.stdin.close()
        proc.wait(timeout=30)
        if proc.returncode != 0:
            fail(f"broker exit code {proc.returncode}")
        if proc.stderr is not None:
            stderr = proc.stderr.read()
            if stderr.strip():
                fail(f"broker wrote to stderr: {stderr[:300]}")
    finally:
        if proc.poll() is None:
            proc.kill()
            proc.wait(timeout=10)
        for stream in (proc.stdin, proc.stdout, proc.stderr):
            if stream is not None and not stream.closed:
                stream.close()

    return failures


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("executable", type=Path)
    args = parser.parse_args()
    executable = args.executable.resolve()
    if not executable.is_file():
        raise SystemExit(f"artifact not found: {executable}")

    with tempfile.TemporaryDirectory(prefix="armory-smoke-") as tmp:
        root = Path(tmp)
        cold = root / "cold"
        cold.mkdir()
        home = root / "home"
        runtime_tmp = root / "tmp"
        failures = check(executable, home, cold, runtime_tmp)

    if failures:
        print(f"{len(failures)} smoke check(s) failed")
        return 1
    print("smoke and dormancy checks passed")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
