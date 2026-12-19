"""Durable job records, lifecycle events, consumed authorization nonces, and local secret material."""
from __future__ import annotations

from datetime import datetime, timezone
import json
import os
from pathlib import Path
import queue
import secrets
import sqlite3
import stat
import threading
from typing import Any, Callable
import uuid

from .errors import ArmoryError
from .platform_safe import secure_directory, secure_fd


def _serialized_write(method: Callable[..., Any]) -> Callable[..., Any]:
    """Route a Store mutation through the bounded single-writer actor."""
    import functools

    @functools.wraps(method)
    def wrapper(self: "Store", *args: Any, **kwargs: Any) -> Any:
        return self._submit_write(method, self, *args, **kwargs)

    return wrapper


class _WriteRequest:
    __slots__ = ("fn", "args", "kwargs", "done", "result", "error")

    def __init__(self, fn: Callable[..., Any], args: tuple[Any, ...], kwargs: dict[str, Any]):
        self.fn = fn
        self.args = args
        self.kwargs = kwargs
        self.done = threading.Event()
        self.result: Any = None
        self.error: BaseException | None = None


def now() -> str:
    return datetime.now(timezone.utc).isoformat()


def _utc_sort_key(value: str | datetime) -> str:
    dt = datetime.fromisoformat(value) if isinstance(value, str) else value
    if dt.tzinfo is None:
        dt = dt.replace(tzinfo=timezone.utc)
    return dt.astimezone(timezone.utc).strftime("%Y-%m-%dT%H:%M:%S.%fZ")


class Store:
    def __init__(self, root: Path):
        self.root = root
        secure_directory(root)
        self.db = sqlite3.connect(root / "state.sqlite", check_same_thread=False)
        self.lock = threading.RLock()
        self.changed = threading.Condition(self.lock)
        self._listeners: list[Any] = []
        self._write_queue: queue.Queue[_WriteRequest | None] = queue.Queue(maxsize=256)
        self._writer_thread = threading.Thread(
            target=self._write_loop, name="armory-state-writer", daemon=True
        )
        self._writer_thread.start()
        with self.lock:
            self.db.executescript(
                """PRAGMA journal_mode=WAL;
                CREATE TABLE IF NOT EXISTS jobs (id TEXT PRIMARY KEY, owner TEXT, capability TEXT, status TEXT,
                  arguments TEXT, result TEXT, error TEXT, created TEXT, updated TEXT,
                  event_seq INTEGER DEFAULT 0, idempotency_key TEXT, partition_id TEXT DEFAULT '0', visibility TEXT DEFAULT 'private');
                CREATE TABLE IF NOT EXISTS events (id INTEGER PRIMARY KEY, job TEXT, event TEXT, detail TEXT DEFAULT '{}', created TEXT, seq INTEGER DEFAULT 0);
                CREATE TABLE IF NOT EXISTS receipts (nonce TEXT PRIMARY KEY, expires TEXT);
                CREATE TABLE IF NOT EXISTS acquisitions (id TEXT PRIMARY KEY, url TEXT, revision TEXT, path TEXT, status TEXT, created TEXT);
                CREATE TABLE IF NOT EXISTS audit (id INTEGER PRIMARY KEY, owner TEXT, action TEXT, detail TEXT, created TEXT);
                CREATE TABLE IF NOT EXISTS artifacts (job TEXT, name TEXT, path TEXT, size_bytes INTEGER, sha256 TEXT,
                  created TEXT, PRIMARY KEY (job, name));
                """
            )
            # Safe migrations for legacy databases.
            event_cols = {row[1] for row in self.db.execute("PRAGMA table_info(events)").fetchall()}
            if "detail" not in event_cols:
                self.db.execute("ALTER TABLE events ADD COLUMN detail TEXT DEFAULT '{}'")
            if "seq" not in event_cols:
                self.db.execute("ALTER TABLE events ADD COLUMN seq INTEGER DEFAULT 0")
            job_cols = {row[1] for row in self.db.execute("PRAGMA table_info(jobs)").fetchall()}
            for name, definition in (
                ("event_seq", "INTEGER DEFAULT 0"),
                ("idempotency_key", "TEXT"),
                ("partition_id", "TEXT DEFAULT '0'"),
                ("visibility", "TEXT DEFAULT 'private'"),
            ):
                if name not in job_cols:
                    self.db.execute(f"ALTER TABLE jobs ADD COLUMN {name} {definition}")
            self.db.execute(
                "CREATE UNIQUE INDEX IF NOT EXISTS idx_jobs_idempotency ON jobs(owner, idempotency_key) WHERE idempotency_key IS NOT NULL"
            )
            self.db.commit()

    def secret(self) -> bytes:
        path = self.root / "authorization.key"
        nofollow = getattr(os, "O_NOFOLLOW", 0)
        try:
            try:
                st = os.lstat(path)
            except FileNotFoundError:
                fd = os.open(path, os.O_WRONLY | os.O_CREAT | os.O_EXCL | nofollow, 0o600)
                with os.fdopen(fd, "w", encoding="utf-8") as handle:
                    handle.write(secrets.token_urlsafe(48))
                secure_fd(-1, path)
                st = os.lstat(path)

            if stat.S_ISLNK(st.st_mode) or not stat.S_ISREG(st.st_mode):
                raise ArmoryError("Authorization key must be a regular file, not a symlink")

            fd = os.open(path, os.O_RDONLY | nofollow)
            try:
                fd_st = os.fstat(fd)
                if not stat.S_ISREG(fd_st.st_mode):
                    raise ArmoryError("Authorization key must be a regular file, not a symlink")
                secure_fd(fd, path)
                with os.fdopen(fd, "rb") as handle:
                    fd = -1
                    return handle.read()
            finally:
                if fd != -1:
                    os.close(fd)
        except ArmoryError:
            raise
        except OSError as exc:
            raise ArmoryError(f"Cannot secure state: {exc}") from exc

    def _write_loop(self) -> None:
        while True:
            request = self._write_queue.get()
            if request is None:
                return
            try:
                request.result = request.fn(*request.args, **request.kwargs)
            except BaseException as exc:
                request.error = exc
            finally:
                request.done.set()

    def _submit_write(self, fn: Callable[..., Any], *args: Any, **kwargs: Any) -> Any:
        """Serialize every mutation through one bounded writer actor."""
        if threading.current_thread() is self._writer_thread:
            return fn(*args, **kwargs)
        if self._closed:
            raise ArmoryError("State store is closed")
        request = _WriteRequest(fn, args, kwargs)
        try:
            self._write_queue.put(request, timeout=2.0)
        except queue.Full as exc:
            raise ArmoryError("State writer queue is full") from exc
        request.done.wait(timeout=10.0)
        if not request.done.is_set():
            raise ArmoryError("State writer deadline exceeded")
        if request.error is not None:
            raise request.error
        return request.result

    def add_listener(self, callback: Any) -> None:
        with self.lock:
            self._listeners.append(callback)

    def _emit(self, job_id: str, event: str) -> None:
        for callback in list(self._listeners):
            try:
                callback(job_id, event)
            except Exception:
                continue

    def _next_seq(self, job_id: str) -> int:
        row = self.db.execute("SELECT COALESCE(MAX(seq), 0) FROM events WHERE job=?", (job_id,)).fetchone()
        seq = int(row[0] or 0) + 1
        self.db.execute("UPDATE jobs SET event_seq=? WHERE id=?", (seq, job_id))
        return seq

    @_serialized_write
    def record_event(self, job_id: str, event: str, detail: dict[str, Any] | None = None) -> int:
        with self.lock:
            ts = now()
            seq = self._next_seq(job_id)
            self.db.execute(
                "INSERT INTO events(job, event, detail, created, seq) VALUES (?, ?, ?, ?, ?)",
                (job_id, event, json.dumps(detail or {}), ts, seq),
            )
            self.db.commit()
            self.changed.notify_all()
            self._emit(job_id, event)
            return seq

    def find_idempotent(self, owner: str, idempotency_key: str | None) -> str | None:
        if idempotency_key is None:
            return None
        with self.lock:
            row = self.db.execute(
                "SELECT id FROM jobs WHERE owner=? AND idempotency_key=?",
                (owner, idempotency_key),
            ).fetchone()
            return row[0] if row else None

    @_serialized_write
    def create_with_status(
        self,
        owner: str,
        capability: str,
        arguments: dict,
        *,
        idempotency_key: str | None = None,
        partition_id: str = "0",
        visibility: str = "private",
    ) -> tuple[str, bool]:
        """Create a job or return an existing idempotent job id.

        The boolean is true only when this call inserted the job.
        """
        job_id = uuid.uuid4().hex
        ts = now()
        with self.lock:
            if idempotency_key is not None:
                existing = self.db.execute(
                    "SELECT id FROM jobs WHERE owner=? AND idempotency_key=?",
                    (owner, idempotency_key),
                ).fetchone()
                if existing:
                    return existing[0], False
            self.db.execute(
                "INSERT INTO jobs(id, owner, capability, status, arguments, result, error, created, updated, event_seq, idempotency_key, partition_id, visibility) "
                "VALUES (?, ?, ?, 'queued', ?, NULL, NULL, ?, ?, 0, ?, ?, ?)",
                (job_id, owner, capability, json.dumps(arguments), ts, ts, idempotency_key, partition_id, visibility),
            )
            self.db.execute(
                "INSERT INTO events(job, event, detail, created, seq) VALUES (?, ?, ?, ?, ?)",
                (job_id, "queued", json.dumps({"capability": capability}), ts, 1),
            )
            self.db.execute("UPDATE jobs SET event_seq=1 WHERE id=?", (job_id,))
            self.db.execute(
                "INSERT INTO audit(owner,action,detail,created) VALUES (?,?,?,?)",
                (owner, "job.created", json.dumps({"job": job_id, "capability": capability}), ts),
            )
            self.db.commit()
            self.changed.notify_all()
            self._emit(job_id, "queued")
        return job_id, True

    def create(
        self,
        owner: str,
        capability: str,
        arguments: dict,
        *,
        idempotency_key: str | None = None,
        partition_id: str = "0",
        visibility: str = "private",
    ) -> str:
        job_id, _created = self.create_with_status(
            owner,
            capability,
            arguments,
            idempotency_key=idempotency_key,
            partition_id=partition_id,
            visibility=visibility,
        )
        return job_id

    @_serialized_write
    def claim(self, job_id: str, owner: str, expected: str = "queued") -> bool:
        with self.lock:
            ts = now()
            cur = self.db.execute(
                "UPDATE jobs SET status='running', updated=? WHERE id=? AND owner=? AND status=?",
                (ts, job_id, owner, expected),
            )
            if cur.rowcount == 1:
                seq = self._next_seq(job_id)
                self.db.execute(
                    "INSERT INTO events(job, event, detail, created, seq) VALUES (?, ?, ?, ?, ?)",
                    (job_id, "running", "{}", ts, seq),
                )
            self.db.commit()
            if cur.rowcount == 1:
                self.changed.notify_all()
                self._emit(job_id, "running")
            return cur.rowcount == 1

    @_serialized_write
    def finish(self, job_id: str, status: str, result: dict | None = None, error: str | None = None) -> bool:
        with self.lock:
            ts = now()
            cur = self.db.execute(
                "UPDATE jobs SET status=?, result=?, error=?, updated=? WHERE id=? AND status IN ('running','cancel_requested')",
                (status, json.dumps(result) if result is not None else None, error, ts, job_id),
            )
            if cur.rowcount == 0 and status in {"failed", "cancelled"}:
                cur = self.db.execute(
                    "UPDATE jobs SET status=?, result=?, error=?, updated=? WHERE id=? AND status='queued'",
                    (status, None, error, ts, job_id),
                )
            if cur.rowcount == 1:
                detail = {"error": error} if error else {}
                seq = self._next_seq(job_id)
                self.db.execute(
                    "INSERT INTO events(job, event, detail, created, seq) VALUES (?, ?, ?, ?, ?)",
                    (job_id, status, json.dumps(detail), ts, seq),
                )
            self.db.commit()
            if cur.rowcount == 1:
                self.changed.notify_all()
                self._emit(job_id, status)
            return cur.rowcount == 1

    @_serialized_write
    def request_cancel(self, job_id: str, owner: str) -> bool:
        with self.lock:
            ts = now()
            cur = self.db.execute(
                "UPDATE jobs SET status='cancel_requested', updated=? WHERE id=? AND owner=? AND status IN ('queued','running')",
                (ts, job_id, owner),
            )
            if cur.rowcount != 1:
                self.db.commit()
                return False
            seq = self._next_seq(job_id)
            self.db.execute(
                "INSERT INTO events(job, event, detail, created, seq) VALUES (?, ?, ?, ?, ?)",
                (job_id, "cancel_requested", "{}", ts, seq),
            )
            self.db.execute(
                "INSERT INTO audit(owner,action,detail,created) VALUES (?,?,?,?)",
                (owner, "job.cancel_requested", json.dumps({"job": job_id}), ts),
            )
            self.db.commit()
            self.changed.notify_all()
            self._emit(job_id, "cancel_requested")
            return True

    def is_cancel_requested(self, job_id: str) -> bool:
        with self.lock:
            return bool(
                self.db.execute("SELECT 1 FROM jobs WHERE id=? AND status='cancel_requested'", (job_id,)).fetchone()
            )

    def terminal(self, job_id: str) -> bool:
        with self.lock:
            row = self.db.execute("SELECT status FROM jobs WHERE id=?", (job_id,)).fetchone()
            return bool(row and row[0] in {"succeeded", "failed", "cancelled"})

    def get(self, job_id: str, owner: str) -> dict[str, Any]:
        with self.lock:
            row = self.db.execute("SELECT * FROM jobs WHERE id=? AND owner=?", (job_id, owner)).fetchone()
            if not row:
                raise ArmoryError("Unknown job or job belongs to another session")
            event_rows = self.db.execute(
                "SELECT event, detail, created, seq FROM events WHERE job=? ORDER BY id ASC",
                (job_id,),
            ).fetchall()
            events = [
                {
                    "event": ev,
                    "detail": json.loads(det) if det else {},
                    "created_at": created,
                    "seq": seq,
                }
                for ev, det, created, seq in event_rows
            ]
            result: dict[str, Any] = {
                "id": row[0],
                "capability": row[2],
                "status": row[3],
                "created_at": row[7],
                "updated_at": row[8],
                "events": events,
            }
            if row[5]:
                result["result"] = json.loads(row[5])
            if row[6]:
                result["error"] = row[6]
            return result

    def wait(self, job_id: str, owner: str, timeout: float | None = None) -> dict[str, Any]:
        """Block on committed state changes rather than polling."""
        import time

        with self.lock:
            deadline = None if timeout is None else time.monotonic() + timeout
            while True:
                if self._closed:
                    # The database may already be closed; surface a bounded
                    # snapshot only if it can still be read.
                    try:
                        return self.get(job_id, owner)
                    except sqlite3.ProgrammingError:
                        return {"id": job_id, "status": "unknown", "events": [], "error": "state closed"}
                record = self.get(job_id, owner)
                if record["status"] in {"succeeded", "failed", "cancelled"}:
                    return record
                remaining = None if deadline is None else max(0.0, deadline - time.monotonic())
                if remaining == 0.0:
                    return record
                self.changed.wait(timeout=remaining)

    def list_acquisitions(self) -> list[dict[str, Any]]:
        with self.lock:
            rows = self.db.execute(
                "SELECT id, url, revision, path, status, created FROM acquisitions ORDER BY created DESC, id ASC"
            ).fetchall()
        return [
            {
                "id": row[0],
                "url": row[1],
                "commit": row[2],
                "path": row[3],
                "status": row[4],
                "created_at": row[5],
            }
            for row in rows
        ]

    @_serialized_write
    def consume_authorization(self, nonce: str, expires: str) -> None:
        now_key = _utc_sort_key(datetime.now(timezone.utc))
        expires_key = _utc_sort_key(expires)
        with self.lock:
            self.db.execute("DELETE FROM receipts WHERE expires < ?", (now_key,))
            try:
                self.db.execute("INSERT INTO receipts VALUES (?, ?)", (nonce, expires_key))
            except sqlite3.IntegrityError as exc:
                self.db.rollback()
                raise ArmoryError("Authorization receipt has already been used") from exc
            self.db.commit()

    @_serialized_write
    def audit(self, owner: str, action: str, detail: dict) -> None:
        with self.lock:
            self.db.execute(
                "INSERT INTO audit(owner,action,detail,created) VALUES (?,?,?,?)",
                (owner, action, json.dumps(detail), now()),
            )
            self.db.commit()

    @_serialized_write
    def record_artifact(self, job_id: str, name: str, path: str, size_bytes: int, sha256: str) -> None:
        with self.lock:
            self.db.execute(
                "INSERT OR REPLACE INTO artifacts(job, name, path, size_bytes, sha256, created) VALUES (?,?,?,?,?,?)",
                (job_id, name, path, size_bytes, sha256, now()),
            )
            self.db.commit()

    def list_artifact_metadata(self, job_id: str) -> list[dict[str, Any]]:
        with self.lock:
            rows = self.db.execute(
                "SELECT name, path, size_bytes, sha256 FROM artifacts WHERE job=? ORDER BY name ASC",
                (job_id,),
            ).fetchall()
        return [
            {"name": row[0], "path": row[1], "size_bytes": row[2], "sha256": row[3]}
            for row in rows
        ]

    @property
    def _closed(self) -> bool:
        return getattr(self, "_is_closed", False)

    def close(self) -> None:
        if threading.current_thread() is not self._writer_thread:
            self._write_queue.put(None)
            self._writer_thread.join(timeout=2.0)
        with self.lock:
            self._is_closed = True
            self.changed.notify_all()
            try:
                self.db.close()
            except sqlite3.Error:
                pass
