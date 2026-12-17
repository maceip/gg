"""Authenticated loopback WebSocket MCP transport."""
from __future__ import annotations
import hmac, ipaddress, ssl
from pathlib import Path
import anyio
from mcp.shared.message import SessionMessage
from mcp.types import JSONRPCMessage
from websockets.asyncio.server import ServerConnection, serve
from .service import Service
from .api import make_server


async def serve_websocket(
    service: Service,
    host: str,
    port: int,
    token: str,
    origins: set[str],
    cert: Path | None = None,
    key: Path | None = None,
) -> None:
    if not ipaddress.ip_address(host).is_loopback:
        raise ValueError("WebSocket host must be loopback; remote binding is not configured")
    if len(token) < 32:
        raise ValueError("WebSocket token must be at least 32 characters")

    async def handler(connection: ServerConnection) -> None:
        request = connection.request
        if request and request.headers.get("Origin") not in origins:
            await connection.close(1008, "Origin not allowed")
            return
        if request and not hmac.compare_digest(request.headers.get("Authorization", ""), "Bearer " + token):
            await connection.close(1008, "Unauthorized")
            return

        incoming_send, incoming_receive = anyio.create_memory_object_stream[SessionMessage | Exception](0)
        write_send, write_receive = anyio.create_memory_object_stream[SessionMessage](0)
        session = connection.id.hex
        service.store.audit(session, "websocket.connected", {})
        app = make_server(service, "ws-" + session)

        async def reader() -> None:
            async with incoming_send:
                async for raw in connection:
                    if isinstance(raw, bytes) or len(raw) > 1_000_000:
                        continue
                    try:
                        message = JSONRPCMessage.model_validate_json(raw)
                    except Exception as exc:
                        await incoming_send.send(exc)
                        continue
                    await incoming_send.send(SessionMessage(message))

        async def writer() -> None:
            async with write_receive:
                async for message in write_receive:
                    await connection.send(message.message.model_dump_json(by_alias=True, exclude_none=True))

        async with anyio.create_task_group() as task_group:
            task_group.start_soon(reader)
            task_group.start_soon(writer)
            await app.run(incoming_receive, write_send, app.create_initialization_options())
            task_group.cancel_scope.cancel()

    context = None
    if cert:
        context = ssl.SSLContext(ssl.PROTOCOL_TLS_SERVER)
        context.load_cert_chain(cert, key)
    async with serve(handler, host, port, ssl=context, max_size=1_100_000, max_queue=8, open_timeout=5, close_timeout=1):
        scheme = "wss" if context else "ws"
        print(f"Armory WebSocket MCP listening on {scheme}://{host}:{port}", flush=True)
        await anyio.sleep_forever()
