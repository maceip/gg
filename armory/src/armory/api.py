"""Official MCP SDK used for both framing-independent transports."""
from __future__ import annotations

import logging
import secrets
from typing import Any

from mcp.server.lowlevel import Server
from mcp.server.lowlevel.server import request_ctx
from mcp.types import CallToolResult, TextContent, Tool

from .errors import ArmoryError
from .models import (
    VALID_CAPABILITY_REVIEW_STATES,
    VALID_EXECUTION_MODES,
    VALID_KINDS,
    VALID_NIST_PHASES,
    VALID_PLATFORM_CLASSES,
    VALID_REVIEW_STATES,
    VALID_RISKS,
)
from .service import Service

logger = logging.getLogger(__name__)


def _trusted_identity(fallback_owner: str) -> str:
    """Resolve broker-supplied principal metadata; the model never controls it.

    Workspace and principal are trusted deployment context.  A direct caller
    without broker metadata keeps the original owner behavior for development.
    """
    try:
        ctx = request_ctx.get()
    except Exception:
        return fallback_owner
    meta = getattr(ctx, "meta", None)
    extra = getattr(meta, "model_extra", None) or {}
    workspace = extra.get("armory_workspace_id") if isinstance(extra, dict) else None
    principal = extra.get("armory_principal_id") if isinstance(extra, dict) else None
    if isinstance(workspace, str) and workspace.strip() and isinstance(principal, str) and principal.strip():
        return f"ws:{workspace.strip():128}|principal:{principal.strip():128}"
    if isinstance(principal, str) and principal.strip():
        return f"principal:{principal.strip():128}"
    return fallback_owner


def _progress_state(ctx: Any) -> dict[str, int]:
    return {"seq": 0}


async def _progress(ctx: Any, record: dict[str, Any], state: dict[str, int]) -> None:
    """Emit coalesced lifecycle progress only when the client requested a token."""
    try:
        meta = getattr(ctx, "meta", None)
        token = getattr(meta, "progressToken", None)
        session = getattr(ctx, "session", None)
        if token is None or session is None:
            return
        events = record.get("events", [])
        latest = events[-1] if events else None
        seq = int(latest.get("seq", 0)) if latest else 0
        if seq <= state["seq"]:
            return
        state["seq"] = seq
        await session.send_progress_notification(
            token,
            progress=float(seq),
            total=None,
            message=str(latest.get("event", "job")),
        )
    except Exception:
        return


def make_server(service: Service, owner: str | None = None) -> Server:
    fallback_owner = owner if isinstance(owner, str) and owner.strip() else f"session-{secrets.token_hex(16)}"
    app = Server(
        "armory",
        version="0.1.0",
        instructions="Discovery is not execution. Active actions require explicit operator authorization. Use armory code to compose bounded capability calls.",
    )
    schemas = {
        "armory_code_execute": {
            "type": "object",
            "additionalProperties": False,
            "required": ["code"],
            "properties": {
                "code": {"type": "string", "maxLength": 200000},
                "sdk": {"type": "boolean", "default": False},
            },
        },
        "armory_catalog_search": {
            "type": "object",
            "additionalProperties": False,
            "properties": {
                "query": {"type": "string", "maxLength": 200},
                "kind": {"type": ["string", "null"], "enum": [*sorted(VALID_KINDS), None]},
                "limit": {"type": "integer", "minimum": 1, "maximum": 100, "default": 50},
                "offset": {"type": "integer", "minimum": 0, "default": 0},
                "platform_class": {"type": ["string", "null"], "enum": [*sorted(VALID_PLATFORM_CLASSES), None]},
                "mitre_tactic": {"type": ["string", "null"], "maxLength": 100},
                "mitre_technique": {"type": ["string", "null"], "maxLength": 64},
                "nist_phase": {"type": ["string", "null"], "enum": [*sorted(VALID_NIST_PHASES), None]},
                "review_state": {
                    "type": ["string", "null"],
                    "enum": [*sorted(VALID_REVIEW_STATES | VALID_CAPABILITY_REVIEW_STATES), None],
                },
                "execution_mode": {"type": ["string", "null"], "enum": [*sorted(VALID_EXECUTION_MODES), None]},
                "project_id": {"type": ["string", "null"], "maxLength": 128},
            },
        },
        "armory_capability_describe": {
            "type": "object",
            "additionalProperties": False,
            "required": ["capability"],
            "properties": {
                "capability": {"type": "string", "minLength": 1, "maxLength": 128},
            },
        },
        "armory_skill_search": {
            "type": "object",
            "additionalProperties": False,
            "properties": {
                "query": {"type": "string", "maxLength": 200},
                "risk": {"type": ["string", "null"], "enum": [*sorted(VALID_RISKS), None]},
                "project_id": {"type": ["string", "null"], "maxLength": 128},
                "limit": {"type": "integer", "minimum": 1, "maximum": 100, "default": 50},
                "offset": {"type": "integer", "minimum": 0, "default": 0},
            },
        },
        "armory_capability_call": {
            "type": "object",
            "additionalProperties": False,
            "required": ["capability", "arguments"],
            "properties": {
                "capability": {"type": "string", "minLength": 1, "maxLength": 128},
                "arguments": {"type": "object"},
                "idempotency_key": {"type": ["string", "null"], "maxLength": 128},
            },
        },
        "armory_job_get": {
            "type": "object",
            "additionalProperties": False,
            "required": ["job_id"],
            "properties": {
                "job_id": {"type": "string", "minLength": 32, "maxLength": 32},
                "wait": {"type": "boolean", "default": False},
                "timeout_seconds": {"type": ["number", "null"], "minimum": 0, "maximum": 300},
                "after_sequence": {"type": "integer", "minimum": 0, "default": 0},
            },
        },
        "armory_job_cancel": {
            "type": "object",
            "additionalProperties": False,
            "required": ["job_id"],
            "properties": {"job_id": {"type": "string", "minLength": 32, "maxLength": 32}},
        },
        "armory_engage": {
            "type": "object",
            "additionalProperties": False,
            "required": ["target", "capability"],
            "properties": {
                "target": {"type": "string", "format": "uri", "maxLength": 2048},
                "capability": {"type": "string", "minLength": 1, "maxLength": 128},
                "minutes": {"type": "integer", "minimum": 1, "maximum": 30, "default": 10},
            },
        },
        "armory_engagement_plan": {
            "type": "object",
            "additionalProperties": False,
            "required": ["objective"],
            "properties": {"objective": {"type": "string", "maxLength": 2000}},
        },
    }

    @app.list_tools()
    async def tools():
        return [
            Tool(name=name, description=description, inputSchema=schema)
            for name, description, schema in [
                (
                    "armory_code_execute",
                    "Compose reviewed arsenal operations in an isolated, capability-only JavaScript sandbox.",
                    schemas["armory_code_execute"],
                ),
                (
                    "armory_catalog_search",
                    "Find projects, documented capabilities, categories, and truthful operational status without listing all tool definitions.",
                    schemas["armory_catalog_search"],
                ),
                (
                    "armory_capability_describe",
                    "Read the complete descriptor and input schema for one capability.",
                    schemas["armory_capability_describe"],
                ),
                (
                    "armory_skill_search",
                    "Search declared capability metadata by intent or risk without executing anything.",
                    schemas["armory_skill_search"],
                ),
                (
                    "armory_capability_call",
                    "Submit a reviewed typed capability to the durable policy and job boundary.",
                    schemas["armory_capability_call"],
                ),
                (
                    "armory_job_get",
                    "Read a bounded, sanitized result for a job owned by this session.",
                    schemas["armory_job_get"],
                ),
                (
                    "armory_job_cancel",
                    "Request cooperative cancellation of this session's pending work.",
                    schemas["armory_job_cancel"],
                ),
                (
                    "armory_engage",
                    "After confirming operator authorization, authorize exactly one HTTP(S) target and reviewed action.",
                    schemas["armory_engage"],
                ),
                (
                    "armory_engagement_plan",
                    "Show which operational stages are actually available; never invent findings or footholds.",
                    schemas["armory_engagement_plan"],
                ),
            ]
        ]

    @app.call_tool()
    async def call(name: str, arguments: dict[str, Any]):
        session_owner = _trusted_identity(fallback_owner)
        try:
            async with service.admit(session_owner, name):
                try:
                    ctx = request_ctx.get()
                except Exception:
                    ctx = None
                # The SDK validates its tool input schema before entering this adapter.
                if name == "armory_code_execute":
                    result = await service.execute(session_owner, arguments["code"], arguments.get("sdk", False))
                elif name == "armory_catalog_search":
                    result = service.registry.search(**arguments)
                elif name == "armory_capability_describe":
                    result = service.registry.capability_describe(arguments["capability"])
                elif name == "armory_skill_search":
                    result = service.registry.skill_search(**arguments)
                elif name == "armory_capability_call":
                    job = service.jobs.submit(
                        session_owner,
                        arguments["capability"],
                        arguments["arguments"],
                        idempotency_key=arguments.get("idempotency_key"),
                    )
                    if service.profile == "jetski":
                        state = _progress_state(ctx)

                        def observe(record: dict[str, Any]) -> Any:
                            return _progress(ctx, record, state)

                        result = await service.wait_for_job(session_owner, job["job_id"], on_state=observe)
                    else:
                        result = job
                elif name == "armory_job_get":
                    if arguments.get("wait"):
                        timeout = arguments.get("timeout_seconds")
                        state = _progress_state(ctx)
                        state["seq"] = int(arguments.get("after_sequence", 0) or 0)

                        def observe_get(record: dict[str, Any]) -> Any:
                            return _progress(ctx, record, state)

                        result = await service.wait_for_job(
                            session_owner,
                            arguments["job_id"],
                            timeout=timeout,
                            on_state=observe_get,
                        )
                    else:
                        result = service.jobs.get(session_owner, arguments["job_id"])
                elif name == "armory_job_cancel":
                    result = service.jobs.cancel(session_owner, arguments["job_id"])
                elif name == "armory_engage":
                    capability = service.registry.capability(arguments["capability"])
                    if not capability.targets:
                        raise ArmoryError("Only target-bearing capabilities can be engaged")
                    minutes = arguments.get("minutes", 10)
                    target_kind = capability.target_kind if capability.target_kind != "none" else "http_uri"
                    workspace_id, principal_id = service.identity_parts(session_owner)
                    result = service.policy.issue(
                        arguments["target"],
                        arguments["capability"],
                        minutes,
                        target_kind=target_kind,
                        principal=principal_id,
                        workspace=workspace_id,
                    )
                    service.store.audit(
                        session_owner,
                        "authorization.issued",
                        {
                            "capability": arguments["capability"],
                            "normalized_target": result["normalized_target"],
                            "addresses": result["addresses"],
                            "minutes": minutes,
                        },
                    )
                elif name == "armory_engagement_plan":
                    result = service.plan(arguments["objective"])
                else:
                    raise ArmoryError(f"Unknown tool: {name}")
                return result
        except ArmoryError as exc:
            return CallToolResult(isError=True, content=[TextContent(type="text", text=str(exc))])
        except Exception:
            logger.exception("Unhandled MCP tool error for %s", name)
            return CallToolResult(
                isError=True,
                content=[TextContent(type="text", text="Operation rejected; inspect local service logs")],
            )

    return app
