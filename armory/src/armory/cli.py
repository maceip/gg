"""Operator and transport entry points."""
from __future__ import annotations

import argparse
import asyncio
import json
import os
from pathlib import Path
import secrets
import stat
import sys

from . import docs_manifest
from .api import make_server
from .errors import ArmoryError
from .models import CATALOG_SPECS
from .registry import Registry
from .service import Service


def resolve_default_arsenal() -> Path:
    env_arsenal = os.environ.get("ARMORY_ARSENAL", "").strip()
    if env_arsenal:
        candidate = Path(env_arsenal).expanduser().resolve()
        if not candidate.is_dir():
            raise ArmoryError(f"ARMORY_ARSENAL directory does not exist: {candidate}")
        return candidate

    search_roots = [Path.cwd().resolve(), Path(__file__).resolve().parent]
    seen: set[Path] = set()
    for start in search_roots:
        for candidate in (start, *start.parents):
            if candidate in seen:
                continue
            seen.add(candidate)
            if (candidate / "armory" / "pyproject.toml").is_file():
                return candidate
            try:
                child_names = {p.name for p in candidate.iterdir() if p.is_dir()}
            except OSError:
                continue
            if "armory" in child_names and (child_names & set(CATALOG_SPECS)):
                return candidate

    raise ArmoryError("Could not locate arsenal root; pass --arsenal PATH or set ARMORY_ARSENAL")


def parse_origins(raw: str) -> set[str]:
    origins = {part.strip() for part in raw.split(",") if part.strip()}
    if not origins:
        raise ArmoryError("At least one non-empty --origin is required")
    return origins


def token_write(path: Path) -> None:
    if path.exists() or path.is_symlink():
        raise ValueError(f"Refusing to overwrite existing credentials: {path}")

    # Only chmod directories newly created by token_write(); never mutate existing parents ($HOME, /tmp).
    to_create: list[Path] = []
    cur = path.parent
    while not cur.exists():
        to_create.append(cur)
        if cur.parent == cur:
            break
        cur = cur.parent
    for directory in reversed(to_create):
        directory.mkdir(mode=0o700)
        os.chmod(directory, 0o700)

    flags = os.O_WRONLY | os.O_CREAT | os.O_EXCL | getattr(os, "O_NOFOLLOW", 0)
    fd = os.open(path, flags, 0o600)
    with os.fdopen(fd, "w", encoding="utf-8") as handle:
        handle.write(secrets.token_urlsafe(48) + "\n")
    print(
        f"WebSocket token written to {path}; keep this file private. Reference it via --token-file, not in process listings."
    )


def _token(args) -> str:
    token_file = getattr(args, "token_file", None)
    if not token_file:
        raise ValueError("--token-file is required for WebSocket")
    path = Path(token_file)
    try:
        st = os.lstat(path)
    except OSError as exc:
        raise ValueError(f"Token file cannot be accessed: {path}") from exc
    if stat.S_ISLNK(st.st_mode) or not stat.S_ISREG(st.st_mode):
        raise ValueError("Token file must be a regular file, not a symlink or directory")
    if hasattr(os, "getuid") and st.st_uid != os.getuid():
        raise ValueError("Token file must be owned by the current user")
    if stat.S_IMODE(st.st_mode) & 0o077:
        raise ValueError("Token file must not be group/world-readable (chmod 600)")
    token = path.read_text(encoding="utf-8").strip()
    if len(token) < 32:
        raise ValueError("WebSocket token must be at least 32 characters")
    return token


async def serve(
    service: Service,
    args,
    *,
    ws_token: str | None = None,
    ws_origins: set[str] | None = None,
) -> None:
    if args.command == "websocket":
        from .websocket_transport import serve_websocket

        token = ws_token if ws_token is not None else _token(args)
        origins = ws_origins if ws_origins is not None else parse_origins(args.origin)
        await serve_websocket(service, args.host, args.port, token, origins, args.cert, args.key)
    else:
        from mcp.server.stdio import stdio_server

        owner = f"stdio-{secrets.token_hex(16)}"
        app = make_server(service, owner)
        async with stdio_server() as (read, write):
            await app.run(read, write, app.create_initialization_options())


async def _run_service(
    arsenal_root: Path,
    args,
    *,
    ws_token: str | None = None,
    ws_origins: set[str] | None = None,
) -> None:
    service = Service(arsenal_root)
    try:
        await serve(service, args, ws_token=ws_token, ws_origins=ws_origins)
    finally:
        await service.close()


def main() -> None:
    parser = argparse.ArgumentParser(prog="armory", description="Local Code Mode arsenal control plane")
    parser.add_argument("--arsenal", type=Path, default=None)
    commands = parser.add_subparsers(dest="command", required=True)
    commands.add_parser("stdio")
    ws = commands.add_parser("websocket")
    ws.add_argument("--host", default="127.0.0.1")
    ws.add_argument("--port", type=int, default=8765)
    ws.add_argument("--token-file", required=True)
    ws.add_argument("--origin", default="http://localhost")
    ws.add_argument("--cert", type=Path)
    ws.add_argument("--key", type=Path)
    init = commands.add_parser("init")
    init.add_argument("path", type=Path)
    catalog = commands.add_parser("catalog")
    catalog.add_argument("--query", default="")
    catalog.add_argument("--kind", default=None)
    catalog.add_argument("--limit", type=int, default=50)
    catalog.add_argument("--offset", type=int, default=0)
    catalog.add_argument("--platform-class", default=None)
    catalog.add_argument("--mitre-tactic", default=None)
    catalog.add_argument("--mitre-technique", default=None)
    catalog.add_argument("--nist-phase", default=None)
    catalog.add_argument("--review-state", default=None)
    catalog.add_argument("--execution-mode", default=None)
    catalog.add_argument("--project-id", default=None)
    manifest_cmd = commands.add_parser("manifest")
    manifest_cmd.add_argument("--output", type=Path, default=None)
    engage_cmd = commands.add_parser("engage")
    engage_cmd.add_argument("--target", required=True)
    engage_cmd.add_argument("--capability", required=True)
    engage_cmd.add_argument("--minutes", type=int, default=10)
    source_cmd = commands.add_parser("source")
    source_sub = source_cmd.add_subparsers(dest="source_command", required=True)
    source_add = source_sub.add_parser("add")
    source_add.add_argument("--name", required=True)
    source_add.add_argument("--url", required=True)
    source_add.add_argument("--commit", required=True)
    source_add.add_argument("--init-submodules", action="store_true", default=False)
    source_verify = source_sub.add_parser("verify")
    source_verify.add_argument("--name", required=True)
    source_sub.add_parser("list")
    args = parser.parse_args()

    if args.command == "init":
        try:
            token_write(args.path)
        except (ValueError, OSError) as exc:
            print(f"error: {exc}", file=sys.stderr)
            sys.exit(1)
        return

    try:
        arsenal_root = args.arsenal.resolve() if args.arsenal is not None else resolve_default_arsenal()
    except ArmoryError as exc:
        print(f"error: {exc}", file=sys.stderr)
        sys.exit(1)

    if args.command == "catalog":
        try:
            registry = Registry(arsenal_root)
            print(
                json.dumps(
                    registry.search(
                        query=args.query,
                        kind=args.kind,
                        limit=args.limit,
                        offset=args.offset,
                        platform_class=args.platform_class,
                        mitre_tactic=args.mitre_tactic,
                        mitre_technique=args.mitre_technique,
                        nist_phase=args.nist_phase,
                        review_state=args.review_state,
                        execution_mode=args.execution_mode,
                        project_id=args.project_id,
                    ),
                    indent=2,
                )
            )
        except ArmoryError as exc:
            print(f"error: {exc}", file=sys.stderr)
            sys.exit(1)
        return

    if args.command == "manifest":
        try:
            registry = Registry(arsenal_root)
            payload = json.dumps(docs_manifest.manifest(registry), indent=2) + "\n"
            if args.output is not None:
                out_path = args.output
                if out_path.is_symlink():
                    raise ArmoryError(f"Refusing to write manifest through symlink: {out_path}")
                out_path.parent.mkdir(parents=True, exist_ok=True)
                out_path.write_text(payload, encoding="utf-8")
            else:
                print(payload, end="")
        except (ArmoryError, OSError) as exc:
            print(f"error: {exc}", file=sys.stderr)
            sys.exit(1)
        return

    if args.command == "engage":
        from .policy import Policy
        from .storage import Store

        registry = Registry(arsenal_root)
        try:
            capability = registry.capability(args.capability)
            if not capability.targets:
                raise ArmoryError("Only target-bearing capabilities can be engaged")
            target_kind = capability.target_kind if capability.target_kind != "none" else "http_uri"
            store = Store(arsenal_root / "armory" / ".data")
            try:
                policy = Policy(store)
                receipt = policy.issue(args.target, args.capability, args.minutes, target_kind=target_kind)
                store.audit(
                    "cli-operator",
                    "authorization.issued",
                    {
                        "capability": args.capability,
                        "normalized_target": receipt["normalized_target"],
                        "addresses": receipt["addresses"],
                        "minutes": args.minutes,
                    },
                )
                print(json.dumps(receipt, indent=2))
            finally:
                store.close()
        except ArmoryError as exc:
            print(f"error: {exc}", file=sys.stderr)
            sys.exit(1)
        return

    if args.command == "source":
        from .acquire import Sources
        from .storage import Store

        store = Store(arsenal_root / "armory" / ".data")
        try:
            sources = Sources(arsenal_root, store)
            if args.source_command == "add":
                out = sources.add(
                    args.url,
                    args.name,
                    args.commit,
                    init_submodules=args.init_submodules,
                )
            elif args.source_command == "verify":
                out = sources.verify(args.name)
            else:
                out = {"acquisitions": sources.list()}
            print(json.dumps(out, indent=2))
        except ArmoryError as exc:
            print(f"error: {exc}", file=sys.stderr)
            sys.exit(1)
        finally:
            store.close()
        return

    ws_token: str | None = None
    ws_origins: set[str] | None = None
    if args.command == "websocket":
        # Validate token, origins, loopback host, and TLS pairing BEFORE creating Service / .data/.
        try:
            from .websocket_transport import build_tls_context, validate_loopback_host

            validate_loopback_host(args.host)
            ws_token = _token(args)
            ws_origins = parse_origins(args.origin)
            build_tls_context(args.cert, args.key)
        except (ValueError, ArmoryError, OSError) as exc:
            print(f"error: {exc}", file=sys.stderr)
            sys.exit(1)

    try:
        asyncio.run(_run_service(arsenal_root, args, ws_token=ws_token, ws_origins=ws_origins))
    except (ValueError, ArmoryError) as exc:
        print(f"error: {exc}", file=sys.stderr)
        sys.exit(1)


if __name__ == "__main__":
    main()
