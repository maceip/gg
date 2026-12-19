"""Bounded, fair admission and execution primitives for high-fanout MCP use."""
from __future__ import annotations

from collections import deque
from concurrent.futures import Future
from dataclasses import dataclass, field
import asyncio
import os
import threading
from typing import Any, Callable

from .errors import ArmoryError


@dataclass(frozen=True)
class ScaleProfile:
    name: str
    read_slots: int
    heavy_slots: int
    code_slots: int
    max_pending: int
    adapter_lanes: int
    job_queue: int
    principal_heavy_limit: int = 1
    principal_read_limit: int = 8

    @classmethod
    def from_name(cls, name: str | None) -> "ScaleProfile":
        profiles = {
            # Admission ceilings from armorment.md; not throughput claims.
            "small": cls("small", 16, 4, 2, 64, 4, 64),
            "medium": cls("medium", 16, 4, 2, 64, 4, 64),
            "fleet": cls("fleet", 32, 8, 2, 128, 8, 128),
        }
        selected = (name or os.environ.get("ARMORY_SCALE_PROFILE", "small")).strip().lower()
        if selected not in profiles:
            raise ArmoryError(f"Unknown scale profile: {selected!r} (expected small, medium, or fleet)")
        return profiles[selected]


@dataclass
class _Task:
    task_id: str
    principal: str
    fn: Callable[..., Any]
    args: tuple[Any, ...]
    future: Future
    cancel_event: threading.Event = field(default_factory=threading.Event)
    started: bool = False
    cancel_hook: Callable[[], None] | None = None


class BoundedTaskScheduler:
    """Fixed worker lanes, a bounded queue, per-principal fairness and cancellation."""

    def __init__(self, *, lanes: int = 2, max_queue: int = 64, principal_limit: int = 2):
        if lanes < 1 or max_queue < 1 or principal_limit < 1:
            raise ValueError("Scheduler limits must be positive")
        self.lanes = lanes
        self.max_queue = max_queue
        self.principal_limit = principal_limit
        self._cond = threading.Condition()
        self._queue: deque[_Task] = deque()
        self._queued: dict[str, _Task] = {}
        self._running: dict[str, _Task] = {}
        self._active_by_principal: dict[str, int] = {}
        self._closed = False
        self._threads = [
            threading.Thread(target=self._worker, name=f"armory-lane-{i}", daemon=True)
            for i in range(lanes)
        ]
        for thread in self._threads:
            thread.start()

    def can_accept(self) -> bool:
        with self._cond:
            return not self._closed and len(self._queue) < self.max_queue

    def submit(
        self,
        task_id: str,
        principal: str,
        fn: Callable[..., Any],
        *args: Any,
        cancel_hook: Callable[[], None] | None = None,
    ) -> Future:
        future: Future = Future()
        task = _Task(task_id, principal, fn, args, future, cancel_hook=cancel_hook)
        with self._cond:
            if self._closed:
                raise ArmoryError("Job scheduler is closed")
            if len(self._queue) >= self.max_queue:
                raise ArmoryError("Job scheduler queue is full")
            self._queue.append(task)
            self._queued[task_id] = task
            self._cond.notify()
        return future

    def _next_task(self) -> _Task | None:
        if not self._queue:
            return None
        # Choose the first waiting principal that is under its active limit,
        # rotating the queue so no principal monopolizes the lanes.
        count = len(self._queue)
        for _ in range(count):
            task = self._queue.popleft()
            if self._queued.get(task.task_id) is not task:
                continue
            active = self._active_by_principal.get(task.principal, 0)
            if active < self.principal_limit:
                return task
            self._queue.append(task)
        # All waiting principals are at their limit; allow the oldest task to
        # proceed only when no lane is active, preventing deadlock at shutdown.
        if len(self._running) == 0:
            task = self._queue.popleft()
            if self._queued.get(task.task_id) is task:
                return task
        return None

    def _worker(self) -> None:
        while True:
            with self._cond:
                task: _Task | None = None
                while task is None:
                    if self._closed and not self._queue:
                        return
                    task = self._next_task()
                    if task is None:
                        self._cond.wait(timeout=0.25)
                self._queued.pop(task.task_id, None)
                self._running[task.task_id] = task
                self._active_by_principal[task.principal] = (
                    self._active_by_principal.get(task.principal, 0) + 1
                )
                task.started = True
            try:
                if task.cancel_event.is_set():
                    task.future.set_result({"cancelled": True})
                    continue
                value = task.fn(*task.args)
                if not task.future.done():
                    task.future.set_result(value)
            except BaseException as exc:  # pragma: no cover - surfaced by future
                if not task.future.done():
                    task.future.set_exception(exc)
            finally:
                with self._cond:
                    self._running.pop(task.task_id, None)
                    remaining = self._active_by_principal.get(task.principal, 1) - 1
                    if remaining <= 0:
                        self._active_by_principal.pop(task.principal, None)
                    else:
                        self._active_by_principal[task.principal] = remaining
                    self._cond.notify_all()

    def cancel(self, task_id: str) -> bool:
        """Cancel queued work or signal a running task. Returns True if removed."""
        with self._cond:
            queued = self._queued.pop(task_id, None)
            if queued is not None:
                try:
                    self._queue.remove(queued)
                except ValueError:
                    pass
                queued.cancel_event.set()
                if not queued.future.done():
                    queued.future.set_result({"cancelled": True})
                return True
            running = self._running.get(task_id)
            if running is not None:
                running.cancel_event.set()
                hook = running.cancel_hook
            else:
                return False
        if hook is not None:
            try:
                hook()
            except Exception:
                pass
        return True

    def is_queued(self, task_id: str) -> bool:
        with self._cond:
            return task_id in self._queued

    def active_count(self) -> int:
        with self._cond:
            return len(self._running)

    def queued_count(self) -> int:
        with self._cond:
            return len(self._queued)

    def close(self, *, wait: bool = True, timeout: float = 2.0) -> None:
        with self._cond:
            self._closed = True
            queued = [task.task_id for task in self._queue]
            running = list(self._running)
            self._cond.notify_all()
        for task_id in queued:
            self.cancel(task_id)
        for task_id in running:
            self.cancel(task_id)
        if wait:
            import time

            deadline = time.monotonic() + max(0.0, timeout)
            for thread in self._threads:
                remaining = max(0.0, deadline - time.monotonic())
                thread.join(timeout=remaining)


class _Waiter:
    __slots__ = ("principal", "future")

    def __init__(self, principal: str, future: asyncio.Future):
        self.principal = principal
        self.future = future


class FairAdmissionGate:
    """Async admission gate with pending/active ceilings and per-principal fairness.

    The gate is only an admission boundary; it never performs work while held.
    """

    def __init__(self, *, slots: int, max_pending: int, per_principal: int = 2):
        self.slots = max(1, slots)
        self.max_pending = max(1, max_pending)
        self.per_principal = max(1, per_principal)
        self._active = 0
        self._active_by_principal: dict[str, int] = {}
        self._waiters: dict[str, deque[_Waiter]] = {}
        self._rotation: deque[str] = deque()
        self._pending = 0

    def _grant_available(self) -> None:
        while self._active < self.slots and self._pending > 0:
            chosen: _Waiter | None = None
            for _ in range(len(self._rotation)):
                principal = self._rotation[0]
                queue = self._waiters.get(principal)
                if not queue:
                    self._rotation.popleft()
                    self._waiters.pop(principal, None)
                    continue
                if self._active_by_principal.get(principal, 0) >= self.per_principal:
                    self._rotation.rotate(-1)
                    continue
                chosen = queue.popleft()
                self._rotation.rotate(-1)
                if queue:
                    if principal not in self._rotation:
                        self._rotation.append(principal)
                else:
                    self._waiters.pop(principal, None)
                break
            if chosen is None:
                return
            if chosen.future.done():
                self._drop_pending()
                continue
            self._pending -= 1
            self._active += 1
            self._active_by_principal[chosen.principal] = (
                self._active_by_principal.get(chosen.principal, 0) + 1
            )
            chosen.future.set_result(True)

    def _drop_pending(self) -> None:
        self._pending = max(0, self._pending - 1)

    async def acquire(self, principal: str, *, timeout: float | None = None) -> None:
        if self._active < self.slots and not self._waiters:
            self._active += 1
            self._active_by_principal[principal] = (
                self._active_by_principal.get(principal, 0) + 1
            )
            return
        if self._pending >= self.max_pending:
            raise ArmoryError("Armory admission queue is full; retry later")
        loop = asyncio.get_running_loop()
        fut: asyncio.Future = loop.create_future()
        waiter = _Waiter(principal, fut)
        queue = self._waiters.get(principal)
        if queue is None:
            queue = deque()
            self._waiters[principal] = queue
            self._rotation.append(principal)
        self._pending += 1
        queue.append(waiter)
        self._grant_available()
        if fut.done():
            return
        try:
            if timeout is None:
                await fut
            else:
                await asyncio.wait_for(fut, timeout=timeout)
        except asyncio.TimeoutError as exc:
            if not fut.done():
                fut.cancel()
                try:
                    queue.remove(waiter)
                except ValueError:
                    pass
                self._drop_pending()
            raise ArmoryError("Armory admission deadline expired") from exc
        except asyncio.CancelledError:
            if not fut.done():
                fut.cancel()
                try:
                    queue.remove(waiter)
                except ValueError:
                    pass
                self._drop_pending()
            raise

    def release(self, principal: str) -> None:
        self._active = max(0, self._active - 1)
        remaining = self._active_by_principal.get(principal, 1) - 1
        if remaining <= 0:
            self._active_by_principal.pop(principal, None)
        else:
            self._active_by_principal[principal] = remaining
        self._grant_available()

    class _Slot:
        def __init__(self, gate: "FairAdmissionGate", principal: str, timeout: float | None):
            self.gate = gate
            self.principal = principal
            self.timeout = timeout

        async def __aenter__(self) -> "FairAdmissionGate":
            await self.gate.acquire(self.principal, timeout=self.timeout)
            return self.gate

        async def __aexit__(self, *_exc: Any) -> None:
            self.gate.release(self.principal)

    def slot(self, principal: str, *, timeout: float | None = None) -> "FairAdmissionGate._Slot":
        return self._Slot(self, principal, timeout)


class AdmissionManager:
    """Separate bounded lanes for reads, heavy work, code and control operations."""

    def __init__(
        self,
        *,
        read_slots: int = 16,
        heavy_slots: int = 4,
        code_slots: int = 2,
        max_pending: int = 64,
        principal_read_limit: int = 8,
        principal_heavy_limit: int = 1,
    ):
        self.read = FairAdmissionGate(
            slots=read_slots, max_pending=max_pending, per_principal=principal_read_limit
        )
        self.heavy = FairAdmissionGate(
            slots=heavy_slots, max_pending=max_pending, per_principal=principal_heavy_limit
        )
        self.code = FairAdmissionGate(slots=code_slots, max_pending=max_pending, per_principal=1)
        self.control = FairAdmissionGate(slots=max(2, heavy_slots), max_pending=max_pending, per_principal=4)
        self.workspace_quota = max_pending * 2

    @classmethod
    def from_profile(cls, profile: ScaleProfile) -> "AdmissionManager":
        return cls(
            read_slots=profile.read_slots,
            heavy_slots=profile.heavy_slots,
            code_slots=profile.code_slots,
            max_pending=profile.max_pending,
            principal_read_limit=profile.principal_read_limit,
            principal_heavy_limit=profile.principal_heavy_limit,
        )

    def classify(self, tool_name: str) -> str:
        if tool_name == "armory_code_execute":
            return "code"
        if tool_name in {"armory_capability_call", "armory_engage"}:
            return "heavy"
        if tool_name in {"armory_job_get", "armory_job_cancel"}:
            return "control"
        return "read"

    def gate(self, lane: str) -> FairAdmissionGate:
        return getattr(self, lane)
