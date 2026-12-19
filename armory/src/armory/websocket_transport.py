"""Authenticated loopback WebSocket MCP transport."""
from __future__ import annotations

from contextlib import asynccontextmanager
import hmac
from http import HTTPStatus
import ipaddress
import os
from pathlib import Path
import ssl
import stat
from typing import AsyncIterator

import anyio
from mcp.shared.message import SessionMessage
from mcp.types import JSONRPCMessage
from websockets.asyncio.server import Server, ServerConnection, serve
from websockets.exceptions import ConnectionClosed
from websockets.http11 import Request, Response

from .api import make_server
from .service import Service

MAX_MESSAGE_BYTES = 1_000_000


def validate_loopback_host(host: str) -> str:
    if not isinstance(host, str) or not host.strip():
        raise ValueError("WebSocket host must be a non-empty loopback address")
    candidate = host.strip()
    if candidate.lower() == "localhost":
        return "localhost"
    try:
        ip = ipaddress.ip_address(candidate)
    except ValueError as exc:
        raise ValueError(
            f"WebSocket host must be loopback ('localhost' or loopback IP), got {host!r}"
        ) from exc
    if not ip.is_loopback:
        raise ValueError("WebSocket host must be loopback; remote binding is not configured")
    return candidate


def normalize_origins(origins: set[str] | list[str] | tuple[str, ...]) -> frozenset[str]:
    cleaned = frozenset(o.strip() for o in origins if isinstance(o, str) and o.strip())
    if not cleaned:
        raise ValueError("At least one non-empty allowed Origin is required")
    return cleaned


def build_tls_context(cert: Path | None, key: Path | None) -> ssl.SSLContext | None:
    if bool(cert) != bool(key):
        raise ValueError("Both --cert and --key are required for TLS")
    if cert is None or key is None:
        return None

    for label, path in (("TLS certificate", cert), ("TLS private key", key)):
        try:
            st = os.lstat(path)
        except OSError as exc:
            raise ValueError(f"{label} cannot be accessed: {path}") from exc
        if stat.S_ISLNK(st.st_mode) or not stat.S_ISREG(st.st_mode):
            raise ValueError(f"{label} must be a regular file, not a symlink: {path}")
        mode_checked = os.name != "nt" or hasattr(os, "getuid")
        if label == "TLS private key" and mode_checked and (stat.S_IMODE(st.st_mode) & 0o077):
            raise ValueError("TLS private key must not be group/world-readable (chmod 600)")

    context = ssl.SSLContext(ssl.PROTOCOL_TLS_SERVER)
    context.minimum_version = ssl.TLSVersion.TLSv1_2
    try:
        context.load_cert_chain(str(cert), str(key))
    except (ssl.SSLError, OSError) as exc:
        raise ValueError(f"Invalid TLS certificate/key pair: {exc}") from exc
    return context


def _single_header(headers, name: str) -> str | None:
    if hasattr(headers, "get_all"):
        values = headers.get_all(name)
        if len(values) != 1:
            return None
        return values[0]
    value = headers.get(name)
    return value if isinstance(value, str) else None


def _build_process_request(token: str, allowed_origins: frozenset[str]):
    expected_auth = f"Bearer {token}"

    def process_request(connection: ServerConnection, request: Request | None) -> Response | None:
        if request is None:
            return connection.respond(HTTPStatus.BAD_REQUEST, "Missing handshake request\n")
        origin = _single_header(request.headers, "Origin")
        if origin not in allowed_origins:
            return connection.respond(HTTPStatus.FORBIDDEN, "Origin not allowed\n")
        auth = _single_header(request.headers, "Authorization") or ""
        if not hmac.compare_digest(auth, expected_auth):
            return connection.respond(HTTPStatus.UNAUTHORIZED, "Unauthorized\n")
        return None

    return process_request


def _build_handler(service: Service, token: str, allowed_origins: frozenset[str]):
    expected_auth = f"Bearer {token}"

    async def handler(connection: ServerConnection) -> None:
        # Defense-in-depth fail-closed checks (even though process_request rejects before 101).
        request = connection.request
        if request is None:
            await connection.close(1008, "Missing handshake request")
            return
        if _single_header(request.headers, "Origin") not in allowed_origins:
            await connection.close(1008, "Origin not allowed")
            return
        auth = _single_header(request.headers, "Authorization") or ""
        if not hmac.compare_digest(auth, expected_auth):
            await connection.close(1008, "Unauthorized")
            return

        owner = f"ws-{connection.id.hex}"
        service.store.audit(owner, "websocket.connected", {})
        app = make_server(service, owner)

        incoming_send, incoming_receive = anyio.create_memory_object_stream[SessionMessage | Exception](0)
        write_send, write_receive = anyio.create_memory_object_stream[SessionMessage](0)

        async def reader() -> None:
            async with incoming_send:
                try:
                    async for raw in connection:
                        if isinstance(raw, bytes):
                            await connection.close(1003, "Binary frames not supported")
                            return
                        if len(raw.encode("utf-8")) > MAX_MESSAGE_BYTES:
                            await connection.close(1009, "Message too big")
                            return
                        try:
                            message = JSONRPCMessage.model_validate_json(raw)
                        except Exception as exc:
                            await incoming_send.send(exc)
                            continue
                        await incoming_send.send(SessionMessage(message))
                except ConnectionClosed:
                    return

        async def writer() -> None:
            async with write_receive:
                async for message in write_receive:
                    try:
                        await connection.send(
                            message.message.model_dump_json(by_alias=True, exclude_none=True)
                        )
                    except ConnectionClosed:
                        return

        try:
            async with anyio.create_task_group() as task_group:
                task_group.start_soon(reader)
                task_group.start_soon(writer)
                await app.run(incoming_receive, write_send, app.create_initialization_options())
                task_group.cancel_scope.cancel()
        finally:
            service.store.audit(owner, "websocket.disconnected", {})

    return handler


@asynccontextmanager
async def websocket_server(
    service: Service,
    host: str,
    port: int,
    token: str,
    origins: set[str],
    cert: Path | None = None,
    key: Path | None = None,
) -> AsyncIterator[Server]:
    validated_host = validate_loopback_host(host)
    if not isinstance(token, str) or len(token) < 32:
        raise ValueError("WebSocket token must be at least 32 characters")
    allowed_origins = normalize_origins(origins)
    context = build_tls_context(cert, key)

    process_request = _build_process_request(token, allowed_origins)
    handler = _build_handler(service, token, allowed_origins)

    async with serve(
        handler,
        validated_host,
        port,
        ssl=context,
        process_request=process_request,
        max_size=1_100_000,
        max_queue=8,
        open_timeout=5,
        close_timeout=1,
    ) as server:
        yield server


async def serve_websocket(
    service: Service,
    host: str,
    port: int,
    token: str,
    origins: set[str],
    cert: Path | None = None,
    key: Path | None = None,
) -> None:
    async with websocket_server(service, host, port, token, origins, cert, key):
        scheme = "wss" if cert else "ws"
        print(f"Armory WebSocket MCP listening on {scheme}://{host}:{port}", flush=True)
        await anyio.sleep_forever()
