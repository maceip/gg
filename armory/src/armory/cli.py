"""Operator and transport entry points."""
from __future__ import annotations

import argparse
import asyncio
import contextlib
import json
import os
from pathlib import Path
import secrets
import stat
import sys

from .errors import ArmoryError
from .models import CATALOG_SPECS

# Heavy modules (MCP server, registry/adapters, service) are imported lazily
# so startup and `--help` do not pay for the full stack in a frozen binary.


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


def _corpus_platform_tag() -> str:
    import platform

    return f"{sys.platform}-{platform.machine() or 'native'}"


def _resolve_corpus_dir(candidate: Path, cache_root: Path) -> Path | None:
    """Resolve one candidate (staged manifest+archive or already materialized)."""
    from .resources import find_embedded_corpus, materialize_corpus

    embedded = find_embedded_corpus(candidate)
    if embedded is not None:
        manifest, archive = embedded
        location = materialize_corpus(
            manifest,
            archive,
            cache_root,
            platform=_corpus_platform_tag(),
        )
        return location.root
    if (candidate / "corpus-manifest.json").is_file():
        # Already materialized (extracted) corpus directory.
        return candidate
    return None


def resolve_packaged_arsenal() -> Path:
    """Resolve the immutable packaged corpus without consulting cwd or siblings."""
    from .resources import user_roots

    cache_root = user_roots(profile="jetski")["cache"].root
    env = os.environ.get("ARMORY_PACKAGED_CORPUS", "").strip()
    if env:
        candidate = Path(env).expanduser().resolve()
        if not candidate.is_dir():
            raise ArmoryError(f"ARMORY_PACKAGED_CORPUS directory does not exist: {candidate}")
        resolved = _resolve_corpus_dir(candidate, cache_root)
        if resolved is None:
            raise ArmoryError(
                f"ARMORY_PACKAGED_CORPUS contains no corpus manifest/archive: {candidate}"
            )
        return resolved
    base = Path(getattr(sys, "_MEIPASS", Path(sys.executable).resolve().parent))
    executable_dir = Path(sys.executable).resolve().parent
    roots = [
        base / "corpus",
        executable_dir / "corpus",
        base,
        executable_dir,
    ]
    for candidate in roots:
        resolved = _resolve_corpus_dir(candidate, cache_root)
        if resolved is not None:
            return resolved
    raise ArmoryError("Packaged corpus is not embedded; use --arsenal or install the complete release")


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
    mode_checked = os.name != "nt" or hasattr(os, "getuid")
    if mode_checked and stat.S_IMODE(st.st_mode) & 0o077:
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
        if getattr(args, "profile", "development") == "jetski":
            raise ArmoryError("The jet-ski profile is stdio-only; WebSocket is not opened")
        from .websocket_transport import serve_websocket

        token = ws_token if ws_token is not None else _token(args)
        origins = ws_origins if ws_origins is not None else parse_origins(args.origin)
        await serve_websocket(service, args.host, args.port, token, origins, args.cert, args.key)
    else:
        from .api import make_server

        owner = f"stdio-{secrets.token_hex(16)}"
        app = make_server(service, owner)
        idle = getattr(args, "idle_timeout", None)
        if getattr(args, "profile", "development") == "jetski" and idle is None:
            idle = 300.0
        async with _isolated_stdio_server() as (read, write):
            if idle is not None and idle > 0:
                await _run_stdio_with_idle_exit(service, app, read, write, float(idle))
            else:
                await app.run(
                    read,
                    write,
                    app.create_initialization_options(),
                    stateless=False,
                )


@contextlib.asynccontextmanager
async def _isolated_stdio_server():
    """MCP stdio transport on duplicated descriptors.

    ``mcp.server.stdio.stdio_server`` wraps ``sys.stdout.buffer`` in a
    TextIOWrapper that closes the real stdout descriptor when it is torn
    down. Under a PyInstaller one-file bootloader the final stdout flush then
    raises ``ValueError: I/O operation on closed file`` on exit. Handing the
    transport dup'ed descriptors keeps the process's own stdin/stdout open.
    """
    import anyio
    import io
    from mcp.server.stdio import stdio_server

    stdin_bin = os.fdopen(os.dup(sys.stdin.fileno()), "rb", buffering=0)
    stdout_bin = os.fdopen(os.dup(sys.stdout.fileno()), "wb", buffering=0)
    stdin_text = io.TextIOWrapper(stdin_bin, encoding="utf-8", errors="replace")
    stdout_text = io.TextIOWrapper(stdout_bin, encoding="utf-8")
    stdin_async = anyio.wrap_file(stdin_text)
    stdout_async = anyio.wrap_file(stdout_text)
    try:
        async with stdio_server(stdin=stdin_async, stdout=stdout_async) as streams:
            yield streams
    finally:
        for text in (stdin_text, stdout_text):
            try:
                text.close()
            except OSError:
                pass


async def _run_stdio_with_idle_exit(service: Service, app, read, write, idle_timeout: float) -> None:
    """Exit an inactive managed broker without a polling loop."""
    loop = asyncio.get_running_loop()
    activity = asyncio.Event()

    def on_activity(active: int, _total: int) -> None:
        try:
            loop.call_soon_threadsafe(activity.set)
        except RuntimeError:
            pass

    service.set_activity_callback(on_activity)
    original_dispatch = app._handle_request

    async def tracked_dispatch(message, req, session, lifespan_context, raise_exceptions):
        service.begin_activity()
        try:
            return await original_dispatch(message, req, session, lifespan_context, raise_exceptions)
        finally:
            service.end_activity()

    app._handle_request = tracked_dispatch  # type: ignore[method-assign]
    run_task = asyncio.create_task(app.run(read, write, app.create_initialization_options()))

    async def watchdog() -> None:
        while not run_task.done():
            activity.clear()
            try:
                await asyncio.wait_for(activity.wait(), timeout=idle_timeout)
            except asyncio.TimeoutError:
                active, _ = service.activity_snapshot()
                if active == 0:
                    run_task.cancel()
                    return
            continue

    watch_task = asyncio.create_task(watchdog())
    try:
        await run_task
    except asyncio.CancelledError:
        pass
    finally:
        watch_task.cancel()
        await asyncio.gather(watch_task, return_exceptions=True)


def _packaged_corpus_loader():
    from .cli import resolve_packaged_arsenal

    return resolve_packaged_arsenal()


async def _run_service(
    arsenal_root: Path | None,
    args,
    *,
    ws_token: str | None = None,
    ws_origins: set[str] | None = None,
) -> None:
    profile = getattr(args, "profile", "development")
    state_root = getattr(args, "state_dir", None)
    cleanup_state = False
    if profile == "jetski":
        from .resources import user_roots

        if getattr(args, "retain_state", False):
            state_root = user_roots(profile="jetski")["state"].root / f"partition-{getattr(args, 'partition', '0')}"
        elif state_root is None:
            # Defer temporary-state creation until a stateful request; the
            # broker's initialize/tools/list path must remain write-free.
            cleanup_state = True
    from .service import Service

    service = Service(
        arsenal_root,
        data_dir=state_root,
        lazy=profile == "jetski",
        profile=profile,
        scale_profile=getattr(args, "scale_profile", None),
        arsenal_loader=_packaged_corpus_loader if profile == "jetski" and arsenal_root is None else None,
        cleanup_state_root=cleanup_state,
    )
    try:
        await serve(service, args, ws_token=ws_token, ws_origins=ws_origins)
    finally:
        await service.close()


def main() -> None:
    from .workers import dispatch_private_role

    private_result = dispatch_private_role(sys.argv)
    if private_result is not None:
        raise SystemExit(private_result)
    parser = argparse.ArgumentParser(prog="armory", description="Local Code Mode arsenal control plane")
    parser.add_argument("--arsenal", type=Path, default=None)
    default_profile = "jetski" if getattr(sys, "frozen", False) else "development"
    parser.add_argument("--profile", choices=("development", "jetski"), default=default_profile)
    parser.add_argument("--partition", default="0", help="jet-ski state partition identifier")
    parser.add_argument("--state-dir", type=Path, default=None, help="explicit per-user state directory")
    parser.add_argument(
        "--scale-profile",
        choices=("small", "medium", "fleet"),
        default=None,
        help="bounded admission profile (default: ARMORY_SCALE_PROFILE or small)",
    )
    parser.add_argument(
        "--idle-timeout",
        type=float,
        default=None,
        help="seconds of inactivity before the jet-ski broker exits (default: 300)",
    )
    parser.add_argument(
        "--retain-state",
        action="store_true",
        default=False,
        help="retain jet-ski session state under the per-user state root (default: ephemeral temp state)",
    )
    commands = parser.add_subparsers(dest="command", required=True)
    commands.add_parser("stdio")
    descriptor = commands.add_parser("descriptor", help="emit the armory.mcp-stdio-child/v1 launch descriptor")
    descriptor.add_argument("--binary", type=Path, default=None)
    descriptor.add_argument("--workspace", type=Path, default=None)
    descriptor.add_argument("--partition-id", default="0")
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
    corpus = commands.add_parser("corpus", help="build a content-addressed offline corpus snapshot")
    corpus.add_argument("--source", type=Path, required=True)
    corpus.add_argument("--destination", type=Path, required=True)
    corpus.add_argument("--snapshot-id", required=True)
    corpus.add_argument("--lock", type=Path, default=None)
    args = parser.parse_args()

    if args.command == "descriptor":
        from . import __version__
        from .workers import private_descriptor

        print(
            json.dumps(
                private_descriptor(
                    executable=args.binary or Path(sys.executable),
                    binary_version=__version__,
                    partition_id=args.partition_id,
                    workspace_path=args.workspace,
                ),
                indent=2,
            )
        )
        return

    if args.command == "corpus":
        from .corpus_build import build_with_armory_defaults

        try:
            result = build_with_armory_defaults(
                args.source,
                args.destination,
                snapshot_id=args.snapshot_id,
                lock_path=args.lock,
            )
            print(json.dumps({"snapshot_id": result["snapshot_id"], "files": len(result["files"])}, indent=2))
        except (ArmoryError, OSError) as exc:
            print(f"error: {exc}", file=sys.stderr)
            sys.exit(1)
        return

    if args.command == "init":
        try:
            token_write(args.path)
        except (ValueError, OSError) as exc:
            print(f"error: {exc}", file=sys.stderr)
            sys.exit(1)
        return

    try:
        if args.profile == "jetski" and args.arsenal is None and args.command == "stdio":
            # Defer corpus materialization until the first request that needs
            # content; initialize and tools/list remain write-free.
            arsenal_root = None
        elif args.profile == "jetski" and args.arsenal is None:
            arsenal_root = resolve_packaged_arsenal()
        else:
            arsenal_root = args.arsenal.resolve() if args.arsenal is not None else resolve_default_arsenal()
    except ArmoryError as exc:
        print(f"error: {exc}", file=sys.stderr)
        sys.exit(1)

    if args.command == "catalog":
        from .registry import Registry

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
        from . import docs_manifest
        from .registry import Registry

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
        from .registry import Registry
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
