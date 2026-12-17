"""End-to-end and unit tests for MCP stdio/WebSocket transports, auth, CLI, API, and real artifacts (S2-01..S2-07)."""
from __future__ import annotations

import asyncio
import json
import os
from pathlib import Path
import secrets
import stat
import subprocess
import sys
from types import SimpleNamespace

from mcp import ClientSession
from mcp.client.stdio import StdioServerParameters, stdio_client
from mcp.types import CallToolRequest, CallToolRequestParams
import pytest
import websockets
from websockets.exceptions import ConnectionClosed, InvalidStatus

from armory.api import make_server
from armory.cli import _token, parse_origins, resolve_default_arsenal, token_write
from armory.errors import ArmoryError
from armory.websocket_transport import (
    _build_handler,
    build_tls_context,
    validate_loopback_host,
    websocket_server,
)


def _audit_rows(service) -> list[tuple[str, str, dict]]:
    with service.store.lock:
        rows = service.store.db.execute(
            "SELECT owner, action, detail FROM audit ORDER BY id ASC"
        ).fetchall()
    return [(owner, action, json.loads(detail)) for owner, action, detail in rows]


# ---------------------------------------------------------------------------
# S2-01, S2-02, S2-03: WebSocket Transport Auth, Framing, TLS & Host Checks
# ---------------------------------------------------------------------------


async def test_websocket_e2e_auth_origin_mcp_and_audit_correlation(service):
    token = secrets.token_urlsafe(40)
    origin = "http://localhost"

    async with websocket_server(service, "127.0.0.1", 0, token, {origin}) as server:
        port = server.sockets[0].getsockname()[1]
        url = f"ws://127.0.0.1:{port}"

        # S2-01: Invalid Bearer token rejected BEFORE HTTP 101 upgrade with HTTP 401.
        with pytest.raises(InvalidStatus) as bad_auth:
            async with websockets.connect(
                url,
                origin=origin,
                additional_headers={"Authorization": "Bearer wrong-token-value"},
            ):
                pass
        assert bad_auth.value.response.status_code == 401

        # S2-01: Disallowed Origin rejected BEFORE HTTP 101 upgrade with HTTP 403.
        with pytest.raises(InvalidStatus) as bad_origin:
            async with websockets.connect(
                url,
                origin="https://evil.example",
                additional_headers={"Authorization": f"Bearer {token}"},
            ):
                pass
        assert bad_origin.value.response.status_code == 403

        # Valid Origin + Bearer token completes real MCP JSON-RPC initialize + tools/call.
        async with websockets.connect(
            url,
            origin=origin,
            additional_headers={"Authorization": f"Bearer {token}"},
        ) as ws:
            await ws.send(
                json.dumps(
                    {
                        "jsonrpc": "2.0",
                        "id": 1,
                        "method": "initialize",
                        "params": {
                            "protocolVersion": "2024-11-05",
                            "capabilities": {},
                            "clientInfo": {"name": "pytest-ws", "version": "1.0"},
                        },
                    }
                )
            )
            init_resp = json.loads(await ws.recv())
            assert init_resp["id"] == 1
            assert init_resp["result"]["serverInfo"]["name"] == "armory"

            await ws.send(json.dumps({"jsonrpc": "2.0", "method": "notifications/initialized"}))
            await ws.send(
                json.dumps(
                    {
                        "jsonrpc": "2.0",
                        "id": 2,
                        "method": "tools/call",
                        "params": {
                            "name": "armory_code_execute",
                            "arguments": {"code": "return 40 + 2;"},
                        },
                    }
                )
            )
            call_resp = json.loads(await ws.recv())
            assert call_resp["id"] == 2
            payload = json.loads(call_resp["result"]["content"][0]["text"])
            assert payload["ok"] is True
            assert payload["result"] == 42

        # Give server disconnect handler a tick to write websocket.disconnected.
        await asyncio.sleep(0.05)

    # S2-02: Connected, tool execution, and disconnected audit events share the exact same ws-<id> owner.
    rows = _audit_rows(service)
    ws_connected = [r for r in rows if r[1] == "websocket.connected"]
    ws_disconnected = [r for r in rows if r[1] == "websocket.disconnected"]
    code_exec = [r for r in rows if r[1] == "code.executed"]
    assert len(ws_connected) == 1
    assert len(ws_disconnected) == 1
    assert len(code_exec) == 1
    owner = ws_connected[0][0]
    assert owner.startswith("ws-")
    assert ws_disconnected[0][0] == owner
    assert code_exec[0][0] == owner


async def test_websocket_rejects_binary_1003_and_oversized_1009_frames(service):
    token = secrets.token_urlsafe(40)
    origin = "http://localhost"

    async with websocket_server(service, "127.0.0.1", 0, token, {origin}) as server:
        port = server.sockets[0].getsockname()[1]
        url = f"ws://127.0.0.1:{port}"
        headers = {"Authorization": f"Bearer {token}"}

        # S2-02: Binary frame closes connection with RFC 6455 1003.
        async with websockets.connect(url, origin=origin, additional_headers=headers) as ws:
            await ws.send(b"\x00\x01\x02binary")
            with pytest.raises(ConnectionClosed) as exc_info:
                await ws.recv()
            assert exc_info.value.rcvd is not None
            assert exc_info.value.rcvd.code == 1003

        # S2-02: UTF-8 payload > 1,000,000 bytes (using multi-byte chars under 1M chars!) closes with 1009.
        async with websockets.connect(url, origin=origin, additional_headers=headers) as ws:
            # 350,000 3-byte UTF-8 chars = 1,050,000 UTF-8 bytes (< max_size 1.1MB, > 1,000,000 byte limit)
            oversized = "\u2603" * 350_000
            assert len(oversized) < 1_000_000
            assert len(oversized.encode("utf-8")) > 1_000_000
            await ws.send(oversized)
            with pytest.raises(ConnectionClosed) as exc_info:
                await ws.recv()
            assert exc_info.value.rcvd is not None
            assert exc_info.value.rcvd.code == 1009


async def test_websocket_handler_fails_closed_when_request_is_none(service):
    # S2-01: Defense-in-depth handler MUST fail closed if connection.request is None.
    closed: list[tuple[int, str]] = []

    class FakeConnection:
        request = None
        id = SimpleNamespace(hex="deadbeef")

        async def close(self, code: int, reason: str) -> None:
            closed.append((code, reason))

    handler = _build_handler(service, secrets.token_urlsafe(40), frozenset({"http://localhost"}))
    await handler(FakeConnection())  # type: ignore[arg-type]
    assert closed == [(1008, "Missing handshake request")]
    assert _audit_rows(service) == []


async def test_websocket_localhost_empty_origins_and_tls_validation(service, tmp_path: Path):
    token = secrets.token_urlsafe(40)

    # S2-03: "localhost" works as loopback host; non-loopback hosts rejected.
    async with websocket_server(service, "localhost", 0, token, {"http://localhost"}) as server:
        assert server.sockets

    for bad_host in ("0.0.0.0", "8.8.8.8", "example.com", ""):
        with pytest.raises(ValueError, match="loopback"):
            validate_loopback_host(bad_host)

    # S2-01: Empty origins rejected.
    with pytest.raises(ValueError, match="Origin"):
        async with websocket_server(service, "127.0.0.1", 0, token, set()):
            pass

    # S2-03: Mismatched cert/key rejected (no silent plaintext downgrade!).
    key_file = tmp_path / "server.key"
    key_file.write_text("dummy", encoding="utf-8")
    os.chmod(key_file, 0o600)
    cert_file = tmp_path / "server.crt"
    cert_file.write_text("dummy", encoding="utf-8")

    with pytest.raises(ValueError, match="Both --cert and --key"):
        build_tls_context(None, key_file)
    with pytest.raises(ValueError, match="Both --cert and --key"):
        build_tls_context(cert_file, None)

    # S2-03: World-readable private key and symlinks rejected.
    os.chmod(key_file, 0o644)
    with pytest.raises(ValueError, match="group/world-readable"):
        build_tls_context(cert_file, key_file)

    os.chmod(key_file, 0o600)
    sym_key = tmp_path / "link.key"
    sym_key.symlink_to(key_file)
    with pytest.raises(ValueError, match="symlink"):
        build_tls_context(cert_file, sym_key)

    # Regression: invalid PEM cert/key raises clean ValueError (not uncaught ssl.SSLError).
    with pytest.raises(ValueError, match="Invalid TLS certificate/key pair"):
        build_tls_context(cert_file, key_file)


async def test_websocket_duplicate_origin_and_authorization_headers_fail_closed(service):
    # Regression: duplicate Origin or Authorization headers must return 403 / 401 (never HTTP 500 MultipleValuesError).
    from websockets.datastructures import Headers

    token = secrets.token_urlsafe(40)
    origin = "http://localhost"

    async def send_raw_handshake(port: int, raw_headers: list[tuple[str, str]]) -> str:
        reader, writer = await asyncio.open_connection("127.0.0.1", port)
        try:
            lines = [
                "GET / HTTP/1.1",
                f"Host: 127.0.0.1:{port}",
                "Upgrade: websocket",
                "Connection: Upgrade",
                "Sec-WebSocket-Key: dGhlIHNhbXBsZSBub25jZQ==",
                "Sec-WebSocket-Version: 13",
            ] + [f"{k}: {v}" for k, v in raw_headers]
            writer.write(("\r\n".join(lines) + "\r\n\r\n").encode("ascii"))
            await writer.drain()
            status_line = (await reader.readline()).decode("ascii", errors="replace").strip()
            return status_line
        finally:
            writer.close()
            await writer.wait_closed()

    async with websocket_server(service, "127.0.0.1", 0, token, {origin}) as server:
        port = server.sockets[0].getsockname()[1]

        dup_origin_status = await send_raw_handshake(
            port,
            [
                ("Origin", origin),
                ("Origin", "https://evil.example"),
                ("Authorization", f"Bearer {token}"),
            ],
        )
        assert "403" in dup_origin_status, dup_origin_status

        dup_auth_status = await send_raw_handshake(
            port,
            [
                ("Origin", origin),
                ("Authorization", f"Bearer {token}"),
                ("Authorization", "Bearer other-token"),
            ],
        )
        assert "401" in dup_auth_status, dup_auth_status

    # Defense-in-depth handler check with duplicate websockets.datastructures.Headers.
    for dup_headers, expected_reason in (
        (
            Headers([("Origin", origin), ("Origin", origin), ("Authorization", f"Bearer {token}")]),
            "Origin not allowed",
        ),
        (
            Headers([("Origin", origin), ("Authorization", f"Bearer {token}"), ("Authorization", f"Bearer {token}")]),
            "Unauthorized",
        ),
    ):
        closed: list[tuple[int, str]] = []

        class FakeDupConn:
            request = SimpleNamespace(headers=dup_headers)
            id = SimpleNamespace(hex="cafe1234")

            async def close(self, code: int, reason: str) -> None:
                closed.append((code, reason))

        handler = _build_handler(service, token, frozenset({origin}))
        await handler(FakeDupConn())  # type: ignore[arg-type]
        assert closed == [(1008, expected_reason)]


# ---------------------------------------------------------------------------
# S2-04: CLI Security, Token Handling, Origins & Default Arsenal Resolution
# ---------------------------------------------------------------------------


def test_cli_token_write_and_token_validation(tmp_path: Path):
    existing_parent = tmp_path / "shared_parent"
    existing_parent.mkdir(mode=0o755)
    os.chmod(existing_parent, 0o755)

    # S2-04: token_write must NOT clobber permissions on pre-existing parent directories.
    tok_path = existing_parent / "ws.token"
    token_write(tok_path)
    assert stat.S_IMODE(existing_parent.stat().st_mode) == 0o755
    assert stat.S_IMODE(tok_path.lstat().st_mode) == 0o600
    assert len(_token(SimpleNamespace(token_file=str(tok_path)))) >= 32

    # Newly created nested parent dir DOES get 0700.
    nested_tok = existing_parent / "new_subdir" / "nested.token"
    token_write(nested_tok)
    assert stat.S_IMODE((existing_parent / "new_subdir").stat().st_mode) == 0o700
    assert stat.S_IMODE(existing_parent.stat().st_mode) == 0o755

    # Refuses overwriting existing file AND broken symlinks.
    with pytest.raises(ValueError, match="Refusing to overwrite"):
        token_write(tok_path)

    broken_link = tmp_path / "broken.token"
    broken_link.symlink_to(tmp_path / "does-not-exist")
    with pytest.raises(ValueError, match="Refusing to overwrite"):
        token_write(broken_link)

    # _token rejects symlinks, directories, group/world-readable files, and short tokens.
    sym_tok = tmp_path / "sym.token"
    sym_tok.symlink_to(tok_path)
    with pytest.raises(ValueError, match="regular file"):
        _token(SimpleNamespace(token_file=str(sym_tok)))

    dir_tok = tmp_path / "dir_tok"
    dir_tok.mkdir(mode=0o700)
    os.chmod(dir_tok, 0o700)
    with pytest.raises(ValueError, match="regular file"):
        _token(SimpleNamespace(token_file=str(dir_tok)))

    short_tok = tmp_path / "short.token"
    short_tok.write_text("too-short\n", encoding="utf-8")
    os.chmod(short_tok, 0o600)
    with pytest.raises(ValueError, match="at least 32"):
        _token(SimpleNamespace(token_file=str(short_tok)))

    loose_tok = tmp_path / "loose.token"
    loose_tok.write_text(secrets.token_urlsafe(40) + "\n", encoding="utf-8")
    os.chmod(loose_tok, 0o644)
    with pytest.raises(ValueError, match="group/world-readable"):
        _token(SimpleNamespace(token_file=str(loose_tok)))


def test_cli_origins_env_arsenal_and_pre_service_validation(tmp_path: Path, monkeypatch):
    # S2-04: Origin parsing trims spaces and ignores trailing empty segments.
    assert parse_origins(" http://localhost , http://127.0.0.1 , ") == {
        "http://localhost",
        "http://127.0.0.1",
    }
    with pytest.raises(ArmoryError, match="non-empty --origin"):
        parse_origins(" , , ")

    # S2-04: ARMORY_ARSENAL env override works and validates existence.
    monkeypatch.setenv("ARMORY_ARSENAL", str(tmp_path))
    assert resolve_default_arsenal() == tmp_path.resolve()
    monkeypatch.setenv("ARMORY_ARSENAL", str(tmp_path / "missing-dir"))
    with pytest.raises(ArmoryError, match="does not exist"):
        resolve_default_arsenal()

    # S2-04: Invalid websocket CLI token fails BEFORE creating armory/.data/.
    arsenal_dir = tmp_path / "arsenal"
    (arsenal_dir / "armory").mkdir(parents=True)
    bad_tok = tmp_path / "empty.token"
    bad_tok.write_text("", encoding="utf-8")
    os.chmod(bad_tok, 0o600)

    proc = subprocess.run(
        [
            sys.executable,
            "-m",
            "armory.cli",
            "--arsenal",
            str(arsenal_dir),
            "websocket",
            "--token-file",
            str(bad_tok),
        ],
        capture_output=True,
        text=True,
    )
    assert proc.returncode == 1
    assert "32 characters" in proc.stderr
    assert not (arsenal_dir / "armory" / ".data").exists()

    # Regression: invalid PEM --cert/--key exits 1 cleanly without raw Python traceback or creating .data/.
    good_tok = tmp_path / "good.token"
    token_write(good_tok)
    bad_cert = tmp_path / "bad.crt"
    bad_cert.write_text("not a pem cert\n", encoding="utf-8")
    bad_key = tmp_path / "bad.key"
    bad_key.write_text("not a pem key\n", encoding="utf-8")
    os.chmod(bad_key, 0o600)

    pem_proc = subprocess.run(
        [
            sys.executable,
            "-m",
            "armory.cli",
            "--arsenal",
            str(arsenal_dir),
            "websocket",
            "--token-file",
            str(good_tok),
            "--cert",
            str(bad_cert),
            "--key",
            str(bad_key),
        ],
        capture_output=True,
        text=True,
    )
    assert pem_proc.returncode == 1
    assert "Invalid TLS certificate/key pair" in pem_proc.stderr
    assert "Traceback" not in pem_proc.stderr
    assert not (arsenal_dir / "armory" / ".data").exists()


# ---------------------------------------------------------------------------
# S2-05: MCP API Error Unmasking, Engage Audit Logging & Ephemeral Owner
# ---------------------------------------------------------------------------


async def test_mcp_api_engage_errors_audit_and_unique_owners(service):
    app_a = make_server(service)
    app_b = make_server(service)
    handler_a = app_a.request_handlers[CallToolRequest]
    handler_b = app_b.request_handlers[CallToolRequest]

    # S2-05: Engaging an offline capability returns explicit ArmoryError text (NOT masked).
    offline_res = await handler_a(
        CallToolRequest(
            method="tools/call",
            params=CallToolRequestParams(
                name="armory_engage",
                arguments={"target": "http://127.0.0.1:8080", "capability": "argus.validate_manifest"},
            ),
        )
    )
    assert offline_res.root.isError is True
    assert offline_res.root.content[0].text == "Only target-bearing capabilities can be engaged"

    # S2-05: Engaging target-bearing capability succeeds AND logs authorization.issued without raw secret.
    engage_a = await handler_a(
        CallToolRequest(
            method="tools/call",
            params=CallToolRequestParams(
                name="armory_engage",
                arguments={"target": "http://127.0.0.1:8080", "capability": "nuclei.web_scan", "minutes": 5},
            ),
        )
    )
    assert not engage_a.root.isError
    receipt_a = json.loads(engage_a.root.content[0].text)
    assert receipt_a["normalized_target"] == "http://127.0.0.1:8080"

    engage_b = await handler_b(
        CallToolRequest(
            method="tools/call",
            params=CallToolRequestParams(
                name="armory_engage",
                arguments={"target": "http://127.0.0.1:8080", "capability": "nuclei.web_scan", "minutes": 5},
            ),
        )
    )
    assert not engage_b.root.isError

    issued = [r for r in _audit_rows(service) if r[1] == "authorization.issued"]
    assert len(issued) == 2
    assert issued[0][0] != issued[1][0]  # Unique ephemeral owners when omitted
    assert issued[0][2]["capability"] == "nuclei.web_scan"
    assert issued[0][2]["minutes"] == 5
    assert "authorization" not in issued[0][2]
    assert "receipt" not in issued[0][2]


# ---------------------------------------------------------------------------
# S2-06: Real artifacts.read, Ownership Enforcement & Binding Validation
# ---------------------------------------------------------------------------


async def test_real_artifacts_read_ownership_and_symlink_defense(service):
    # Submit and wait for a real offline job under owner "alice".
    code = (
        'const job = await armory.capabilities.call("argus.validate_manifest", {manifest: "{}"}); '
        'let current = await armory.jobs.get(job.job_id); '
        'for (let i = 0; i < 70 && (current.status === "queued" || current.status === "running"); i++) { '
        '  current = await armory.jobs.get(job.job_id); '
        '} '
        'const artifact = await armory.artifacts.read(job.job_id); '
        'return {job_id: job.job_id, status: current.status, artifact};'
    )
    alice_res = await service.execute("alice", code)
    assert alice_res["ok"], alice_res
    val = alice_res["result"]
    assert val["status"] == "succeeded"
    artifact = val["artifact"]
    assert artifact["name"] == "result.json"
    assert artifact["length"] == len(artifact["content"])
    parsed = json.loads(artifact["content"])
    assert parsed["valid"] is False
    assert "schema_source" in parsed

    job_id = val["job_id"]

    # S2-06: Cross-session read by "bob" MUST be rejected by ownership check.
    bob_res = await service.execute("bob", f'return await armory.artifacts.read("{job_id}");')
    assert bob_res["ok"] is False
    assert "Unknown job or job belongs to another session" in bob_res["error"]

    # S2-06: Non-existent job ID, non-string ID, and path traversal are rejected cleanly (no fake placeholder!).
    for bad_script in (
        'return await armory.artifacts.read("0".repeat(32));',
        "return await armory.artifacts.read(0);",
        f'return await armory.artifacts.read("{job_id}", "../escape.json");',
    ):
        bad = await service.execute("alice", bad_script)
        assert bad["ok"] is False

    # Symlink placed inside workspace is refused.
    secret_file = service.store.root / "secret.txt"
    secret_file.write_text("SECRET", encoding="utf-8")
    (service.jobs.workspace / job_id / "leak.txt").symlink_to(secret_file)
    sym_res = await service.execute("alice", f'return await armory.artifacts.read("{job_id}", "leak.txt");')
    assert sym_res["ok"] is False
    assert "symlink" in sym_res["error"]

    # Binding payload validation turns malformed dicts into clean ArmoryError.
    with pytest.raises(ArmoryError, match="requires 'project'"):
        service.bindings("alice")["catalog.get"]({})
    with pytest.raises(ArmoryError, match="unexpected argument"):
        service.bindings("alice")["catalog.search"]({"unknown_param": 1})


# ---------------------------------------------------------------------------
# S2-07: Real MCP Stdio Transport E2E via Official mcp.client.stdio
# ---------------------------------------------------------------------------


async def test_stdio_transport_e2e_with_official_mcp_client(tmp_path: Path):
    # Isolated arsenal in tmp_path so armory/.data in the real workspace is never touched.
    (tmp_path / "nuclei").mkdir()
    (tmp_path / "nuclei" / "README.md").write_text("# Nuclei\n", encoding="utf-8")
    (tmp_path / "armory").mkdir()

    params = StdioServerParameters(
        command=sys.executable,
        args=["-m", "armory.cli", "--arsenal", str(tmp_path), "stdio"],
    )
    async with stdio_client(params) as (read, write):
        async with ClientSession(read, write) as session:
            init = await session.initialize()
            assert init.serverInfo.name == "armory"

            tools = await session.list_tools()
            tool_names = {t.name for t in tools.tools}
            assert "armory_catalog_search" in tool_names
            assert "armory_code_execute" in tool_names
            assert "armory_engage" in tool_names

            search = await session.call_tool("armory_catalog_search", {"limit": 5})
            assert not search.isError
            data = json.loads(search.content[0].text)
            assert data["total_projects"] == 35
            assert data["returned"] == 5

            bad_engage = await session.call_tool(
                "armory_engage",
                {"target": "http://127.0.0.1:8080", "capability": "argus.validate_manifest"},
            )
            assert bad_engage.isError is True
            assert bad_engage.content[0].text == "Only target-bearing capabilities can be engaged"
