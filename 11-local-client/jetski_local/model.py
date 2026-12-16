"""Model interface.

Deliberately provider-agnostic: the reverse engineering established that Jetski
selects between several backends (CCPA / AICode / BAIC / Gemini / Anthropic /
OpenAI-compatible) behind `MergedModelProvider`. That routing layer is *out of*
scope here — the local orchestration code calls `Model` and nothing more.

Mirrors: `modelapiinterface`, `jetski/model_api/backends`, `PlannerModel`.
"""
from __future__ import annotations

from dataclasses import dataclass, field
from typing import Callable, Protocol, runtime_checkable


@dataclass(frozen=True)
class ModelRequest:
    """A single completion request as Cortex issues it."""
    system: str = ""
    prompt: str = ""
    tier: str = "inherit"          # inherit | flash_lite | flash | pro
    thinking_level: str = "MODEL_DEFAULT"
    max_output_tokens: int = 32768


@dataclass
class ModelResponse:
    text: str
    input_tokens: int = 0
    output_tokens: int = 0
    tier_used: str = "inherit"
    finish_reason: str = "STOP"


@runtime_checkable
class Model(Protocol):
    """The only thing Cortex needs from the outside world."""
    def complete(self, req: ModelRequest) -> ModelResponse: ...


@dataclass
class FunctionModel:
    """Adapter around a plain callable -> Model.

    Lets an analyst plug in a real LLM, a stub, or a recorded fixture without
    any provider-specific code entering this package.
    """
    fn: Callable[[ModelRequest], str]
    name: str = "function-model"

    def complete(self, req: ModelRequest) -> ModelResponse:
        text = self.fn(req)
        return ModelResponse(
            text=text,
            input_tokens=len(req.system) + len(req.prompt),
            output_tokens=len(text),
            tier_used=req.tier,
        )


@dataclass
class ScriptedModel:
    """Replays a fixed queue of responses. For tests and dry-runs."""
    responses: list = field(default_factory=list)
    name: str = "scripted"
    _i: int = 0

    def complete(self, req: ModelRequest) -> ModelResponse:
        if self._i < len(self.responses):
            text = self.responses[self._i]
        else:
            text = ""
        self._i += 1
        return ModelResponse(text=text, output_tokens=len(text), tier_used=req.tier)


# Tier aliases recovered from: `unsupported model: %q, must be one of
# 'inherit', 'flash', 'pro', 'flash_lite'`.
MODEL_TIERS = ("inherit", "flash_lite", "flash", "pro")

# `subagent %q requested inherit but the parent plan model is unspecified`
UNSPECIFIED = "__unspecified__"
