"""Authenticated, bounded WebSocket framing of MCP SessionMessage objects."""
from __future__ import annotations
import hmac, ipaddress, logging, ssl
from pathlib import Path
import anyio
from mcp.server.stdio import stdio_server
from mcp.shared.message import SessionMessage
from mcp.types import JSONRPCMessage
from websockets.asyncio.server import ServerConnection, serve
from websockets.datastructures import Headers
from .service import Service
from .api import make_server

log=logging.getLogger("armory.websocket")

async def serve_websocket(service: Service, host: str, port: int, token: str, origins: set[str], cert: Path|None=None,key: Path|None=None) -> None:
    if ipaddress.ip_address(host).is_loopback is False:
        raise ValueError("WebSocket host must be loopback; explicit remote binding is not configured")
    if len(token)<32: raise ValueError("WebSocket token must be at least 32 characters")
    async def handler(connection: ServerConnection):
        request=connection.request
        if request and request.headers.get("Origin") not in origins:
            await connection.close(1008,"Origin not allowed"); return
        authorization=request.headers.get("Authorization","") if request else ""
        if not hmac.compare_digest(authorization,"Bearer "+token):
            await connection.close(1008,"Unauthorized"); return
        incoming,outgoing=anyio.create_memory_object_stream[SessionMessage|Exception](0)
        send,write=anyio.create_memory_object_stream[SessionMessage](0)
        client=connection.id.hex
        await service.store.audit(client,"websocket.connected",{})
        async def reader():
            async with incoming:
                async for raw in connection:
                    if isinstance(raw,bytes): continue
                    if len(raw)>1_000_000: continue
                    try: message=JSONRPCMessage.model_validate_json(raw)
                    except Exception as exc: await incoming.send(exc); continue
                    await incoming.send(SessionMessage(message))
        async def writer():
            async with write:
                async for message in write:
                    await connection.send(message.message.model_dump_json(by_alias=True,exclude_none=True))
        app=make_server(service,"ws-"+client)
        try:
            async with anyio.create_task_group() as tg:
                tg.start_soon(reader); tg.start_soon(writer)
                await app.run(incoming,send,app.create_initialization_options())
                tg.cancel_scope.cancel()
        except Exception as exc: log.info("WebSocket session ended: %s",type(exc).__name__)
    context=None
    if cert:
        context=ssl.SSLContext(ssl.PROTOCOL_TLS_SERVER); context.load_cert_chain(cert,key)
    async with serve(handler,host,port,ssl=context,max_size=1_100_000,max_queue=8,open_timeout=5,close_timeout=1):
        scheme="wss" if context else "ws"
        print(f"Armory WebSocket MCP listening on {scheme}://{host}:{port}",flush=True)
        await anyio.sleep_forever()
