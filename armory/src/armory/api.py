"""Official MCP SDK used for both framing-independent transports."""
from __future__ import annotations
from typing import Any
from mcp.server.lowlevel import Server
from mcp.types import CallToolResult, TextContent, Tool
from .models import VALID_KINDS
from .service import Service


def make_server(service: Service, owner: str="studio-local") -> Server:
    app=Server("armory",version="0.1.0",instructions="Discovery is not execution. Active actions require explicit operator authorization. Use armory code to compose bounded capability calls.")
    schemas={
      "armory_code_execute":{"type":"object","additionalProperties":False,"required":["code"],"properties":{"code":{"type":"string","maxLength":200000},"sdk":{"type":"boolean","default":False}}},
      "armory_catalog_search":{"type":"object","additionalProperties":False,"properties":{"query":{"type":"string","maxLength":200},"kind":{"type":["string","null"],"enum":[*sorted(VALID_KINDS),None]},"limit":{"type":"integer","minimum":1,"maximum":100,"default":50},"offset":{"type":"integer","minimum":0,"default":0}}},
      "armory_capability_call":{"type":"object","additionalProperties":False,"required":["capability","arguments"],"properties":{"capability":{"type":"string"},"arguments":{"type":"object"}}},
      "armory_job_get":{"type":"object","additionalProperties":False,"required":["job_id"],"properties":{"job_id":{"type":"string","minLength":32,"maxLength":32}}},
      "armory_job_cancel":{"type":"object","additionalProperties":False,"required":["job_id"],"properties":{"job_id":{"type":"string","minLength":32,"maxLength":32}}},
      "armory_engage":{"type":"object","additionalProperties":False,"required":["target","capability"],"properties":{"target":{"type":"string","format":"uri"},"capability":{"type":"string"},"minutes":{"type":"integer","minimum":1,"maximum":30,"default":10}}},
      "armory_engagement_plan":{"type":"object","additionalProperties":False,"required":["objective"],"properties":{"objective":{"type":"string","maxLength":2000}}},
    }
    @app.list_tools()
    async def tools():
        return [Tool(name=name,description=description,inputSchema=schema) for name,description,schema in [
            ("armory_code_execute","Compose reviewed arsenal operations in an isolated, capability-only JavaScript sandbox.",schemas["armory_code_execute"]),
            ("armory_catalog_search","Find projects, documented capabilities, categories, and truthful operational status without listing all tool definitions.",schemas["armory_catalog_search"]),
            ("armory_capability_call","Submit a reviewed typed capability to the durable policy and job boundary.",schemas["armory_capability_call"]),
            ("armory_job_get","Read a bounded, sanitized result for a job owned by this session.",schemas["armory_job_get"]),
            ("armory_job_cancel","Request cooperative cancellation of this session's pending work.",schemas["armory_job_cancel"]),
            ("armory_engage","After confirming operator authorization, authorize exactly one HTTP(S) target and reviewed action.",schemas["armory_engage"]),
            ("armory_engagement_plan","Show which operational stages are actually available; never invent findings or footholds.",schemas["armory_engagement_plan"])]]
    @app.call_tool()
    async def call(name: str, arguments: dict[str,Any]):
        try:
            # The SDK validates its tool input schema before entering this adapter.
            if name=="armory_code_execute": result=await service.execute(owner,arguments["code"],arguments.get("sdk",False))
            elif name=="armory_catalog_search": result=service.registry.search(**arguments)
            elif name=="armory_capability_call": result=service.jobs.submit(owner,arguments["capability"],arguments["arguments"])
            elif name=="armory_job_get": result=service.jobs.get(owner,arguments["job_id"])
            elif name=="armory_job_cancel": result=service.jobs.cancel(owner,arguments["job_id"])
            elif name=="armory_engage":
                capability=service.registry.capability(arguments["capability"])
                if not capability.targets:
                    raise ValueError("Only target-bearing capabilities can be engaged")
                result=service.policy.issue(arguments["target"],arguments["capability"],arguments.get("minutes",10))
            elif name=="armory_engagement_plan": result=service.plan(arguments["objective"])
            else: raise ValueError("Unknown tool")
            return result
        except Exception as exc:
            from .errors import ArmoryError
            text=str(exc) if isinstance(exc,ArmoryError) else "Operation rejected; inspect local service logs"
            return CallToolResult(isError=True,content=[TextContent(type="text",text=text)])
    return app
