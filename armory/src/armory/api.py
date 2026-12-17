"""Official MCP SDK used for both framing-independent transports."""
from __future__ import annotations

import logging
import secrets
from typing import Any

from mcp.server.lowlevel import Server
from mcp.types import CallToolResult, TextContent, Tool

from .errors import ArmoryError
from .models import (
    VALID_CAPABILITY_REVIEW_STATES,
    VALID_EXECUTION_MODES,
    VALID_KINDS,
    VALID_NIST_PHASES,
    VALID_PLATFORM_CLASSES,
    VALID_REVIEW_STATES,
)
from .service import Service

logger = logging.getLogger(__name__)


def make_server(service: Service, owner: str | None = None) -> Server:
    session_owner = owner if isinstance(owner, str) and owner.strip() else f"session-{secrets.token_hex(16)}"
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
        "armory_capability_call": {
            "type": "object",
            "additionalProperties": False,
            "required": ["capability", "arguments"],
            "properties": {
                "capability": {"type": "string", "minLength": 1, "maxLength": 128},
                "arguments": {"type": "object"},
            },
        },
        "armory_job_get": {
            "type": "object",
            "additionalProperties": False,
            "required": ["job_id"],
            "properties": {"job_id": {"type": "string", "minLength": 32, "maxLength": 32}},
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
        try:
            # The SDK validates its tool input schema before entering this adapter.
            if name == "armory_code_execute":
                result = await service.execute(session_owner, arguments["code"], arguments.get("sdk", False))
            elif name == "armory_catalog_search":
                result = service.registry.search(**arguments)
            elif name == "armory_capability_call":
                result = service.jobs.submit(session_owner, arguments["capability"], arguments["arguments"])
            elif name == "armory_job_get":
                result = service.jobs.get(session_owner, arguments["job_id"])
            elif name == "armory_job_cancel":
                result = service.jobs.cancel(session_owner, arguments["job_id"])
            elif name == "armory_engage":
                capability = service.registry.capability(arguments["capability"])
                if not capability.targets:
                    raise ArmoryError("Only target-bearing capabilities can be engaged")
                minutes = arguments.get("minutes", 10)
                target_kind = capability.target_kind if capability.target_kind != "none" else "http_uri"
                result = service.policy.issue(
                    arguments["target"],
                    arguments["capability"],
                    minutes,
                    target_kind=target_kind,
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
