"""Operator and transport entry points."""
from __future__ import annotations
import argparse, asyncio, os, secrets, stat
from pathlib import Path
from . import docs_manifest
from .service import Service
from .api import make_server


def token_write(path: Path):
    if path.exists(): raise ValueError(f"Refusing to overwrite existing credentials: {path}")
    path.parent.mkdir(parents=True,exist_ok=True); os.chmod(path.parent,0o700)
    fd=os.open(path,os.O_WRONLY|os.O_CREAT|os.O_EXCL,0o600)
    with os.fdopen(fd,"w") as f: f.write(secrets.token_urlsafe(48)+"\n")
    print(f"WebSocket token written to {path}; keep this file private. Reference it via --token-file, not in process listings.")

async def serve(service: Service,args):
    if args.command=="websocket":
        from .websocket_transport import serve_websocket
        await serve_websocket(service,args.host,args.port,_token(args),set(args.origin.split(",")),args.cert,args.key)
    else:
        import secrets
        from mcp.server.stdio import stdio_server
        owner = f"stdio-{secrets.token_hex(16)}"
        app = make_server(service, owner)
        async with stdio_server() as (read, write): await app.run(read, write, app.create_initialization_options())

def _token(args):
    if not args.token_file: raise ValueError("--token-file is required for WebSocket")
    path=Path(args.token_file)
    if stat.S_IMODE(path.stat().st_mode)&0o077: raise ValueError("Token file must not be group/world-readable (chmod 600)")
    return path.read_text().strip()

def main():
    parser=argparse.ArgumentParser(prog="armory",description="Local Code Mode arsenal control plane")
    parser.set_defaults(arsenal=Path(__file__).resolve().parents[3])
    parser.add_argument("--arsenal",type=Path)
    commands=parser.add_subparsers(dest="command",required=True)
    stdio=commands.add_parser("stdio"); stdio.set_defaults(handler="serve")
    ws=commands.add_parser("websocket")
    ws.add_argument("--host",default="127.0.0.1");ws.add_argument("--port",type=int,default=8765)
    ws.add_argument("--token-file",required=True);ws.add_argument("--origin",default="http://localhost")
    ws.add_argument("--cert",type=Path);ws.add_argument("--key",type=Path)
    init=commands.add_parser("init");init.add_argument("path",type=Path)
    catalog=commands.add_parser("catalog")
    catalog.add_argument("--query",default="")
    catalog.add_argument("--kind",default=None)
    catalog.add_argument("--limit",type=int,default=50)
    catalog.add_argument("--offset",type=int,default=0)
    commands.add_parser("manifest")
    args=parser.parse_args()
    if args.command=="init": token_write(args.path);return
    service=Service(args.arsenal.resolve())
    if args.command=="catalog":
        import json
        try:
            print(json.dumps(service.registry.search(query=args.query,kind=args.kind,limit=args.limit,offset=args.offset),indent=2))
        finally:
            service.jobs.close()
            service.store.close()
        return
    if args.command=="manifest":
        import json
        try:
            print(json.dumps(docs_manifest.manifest(service.registry),indent=2))
        finally:
            service.jobs.close()
            service.store.close()
        return
    try:
        asyncio.run(serve(service, args))
    finally:
        asyncio.run(service.close())

if __name__=="__main__": main()
