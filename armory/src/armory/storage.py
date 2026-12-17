"""Durable job records, lifecycle events, consumed authorization nonces, and local secret material."""
from __future__ import annotations

from datetime import datetime, timezone
import json
import os
from pathlib import Path
import secrets
import sqlite3
import stat
import threading
from typing import Any
import uuid

from .errors import ArmoryError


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
        root.mkdir(parents=True, exist_ok=True)
        os.chmod(root, 0o700)
        self.db = sqlite3.connect(root / "state.sqlite", check_same_thread=False)
        self.lock = threading.RLock()
        with self.lock:
            self.db.executescript(
                """PRAGMA journal_mode=WAL;
                CREATE TABLE IF NOT EXISTS jobs (id TEXT PRIMARY KEY, owner TEXT, capability TEXT, status TEXT,
                  arguments TEXT, result TEXT, error TEXT, created TEXT, updated TEXT);
                CREATE TABLE IF NOT EXISTS events (id INTEGER PRIMARY KEY, job TEXT, event TEXT, detail TEXT DEFAULT '{}', created TEXT);
                CREATE TABLE IF NOT EXISTS receipts (nonce TEXT PRIMARY KEY, expires TEXT);
                CREATE TABLE IF NOT EXISTS acquisitions (id TEXT PRIMARY KEY, url TEXT, revision TEXT, path TEXT, status TEXT, created TEXT);
                CREATE TABLE IF NOT EXISTS audit (id INTEGER PRIMARY KEY, owner TEXT, action TEXT, detail TEXT, created TEXT);
                """
            )
            # Safe migration for legacy databases created before events.detail existed.
            cols = {row[1] for row in self.db.execute("PRAGMA table_info(events)").fetchall()}
            if "detail" not in cols:
                self.db.execute("ALTER TABLE events ADD COLUMN detail TEXT DEFAULT '{}'")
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
                st = os.lstat(path)

            if stat.S_ISLNK(st.st_mode) or not stat.S_ISREG(st.st_mode):
                raise ArmoryError("Authorization key must be a regular file, not a symlink")

            fd = os.open(path, os.O_RDONLY | nofollow)
            try:
                fd_st = os.fstat(fd)
                if not stat.S_ISREG(fd_st.st_mode):
                    raise ArmoryError("Authorization key must be a regular file, not a symlink")
                os.fchmod(fd, 0o600)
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

    def record_event(self, job_id: str, event: str, detail: dict[str, Any] | None = None) -> None:
        with self.lock:
            self.db.execute(
                "INSERT INTO events(job, event, detail, created) VALUES (?, ?, ?, ?)",
                (job_id, event, json.dumps(detail or {}), now()),
            )
            self.db.commit()

    def create(self, owner: str, capability: str, arguments: dict) -> str:
        job_id = uuid.uuid4().hex
        ts = now()
        with self.lock:
            self.db.execute(
                "INSERT INTO jobs VALUES (?, ?, ?, 'queued', ?, NULL, NULL, ?, ?)",
                (job_id, owner, capability, json.dumps(arguments), ts, ts),
            )
            self.db.execute(
                "INSERT INTO events(job, event, detail, created) VALUES (?, ?, ?, ?)",
                (job_id, "queued", json.dumps({"capability": capability}), ts),
            )
            self.db.execute(
                "INSERT INTO audit(owner,action,detail,created) VALUES (?,?,?,?)",
                (owner, "job.created", json.dumps({"job": job_id, "capability": capability}), ts),
            )
            self.db.commit()
        return job_id

    def claim(self, job_id: str, owner: str, expected: str = "queued") -> bool:
        with self.lock:
            ts = now()
            cur = self.db.execute(
                "UPDATE jobs SET status='running', updated=? WHERE id=? AND owner=? AND status=?",
                (ts, job_id, owner, expected),
            )
            if cur.rowcount == 1:
                self.db.execute(
                    "INSERT INTO events(job, event, detail, created) VALUES (?, ?, ?, ?)",
                    (job_id, "running", "{}", ts),
                )
            self.db.commit()
            return cur.rowcount == 1

    def finish(self, job_id: str, status: str, result: dict | None = None, error: str | None = None) -> bool:
        with self.lock:
            ts = now()
            cur = self.db.execute(
                "UPDATE jobs SET status=?, result=?, error=?, updated=? WHERE id=? AND status IN ('running','cancel_requested')",
                (status, json.dumps(result) if result is not None else None, error, ts, job_id),
            )
            if cur.rowcount == 1:
                detail = {"error": error} if error else {}
                self.db.execute(
                    "INSERT INTO events(job, event, detail, created) VALUES (?, ?, ?, ?)",
                    (job_id, status, json.dumps(detail), ts),
                )
            self.db.commit()
            return cur.rowcount == 1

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
            self.db.execute(
                "INSERT INTO events(job, event, detail, created) VALUES (?, ?, ?, ?)",
                (job_id, "cancel_requested", "{}", ts),
            )
            self.db.execute(
                "INSERT INTO audit(owner,action,detail,created) VALUES (?,?,?,?)",
                (owner, "job.cancel_requested", json.dumps({"job": job_id}), ts),
            )
            self.db.commit()
            return True

    def is_cancel_requested(self, job_id: str) -> bool:
        with self.lock:
            return bool(
                self.db.execute("SELECT 1 FROM jobs WHERE id=? AND status='cancel_requested'", (job_id,)).fetchone()
            )

    def get(self, job_id: str, owner: str) -> dict[str, Any]:
        with self.lock:
            row = self.db.execute("SELECT * FROM jobs WHERE id=? AND owner=?", (job_id, owner)).fetchone()
            if not row:
                raise ArmoryError("Unknown job or job belongs to another session")
            event_rows = self.db.execute(
                "SELECT event, detail, created FROM events WHERE job=? ORDER BY id ASC",
                (job_id,),
            ).fetchall()
            events = [
                {
                    "event": ev,
                    "detail": json.loads(det) if det else {},
                    "created_at": created,
                }
                for ev, det, created in event_rows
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

    def audit(self, owner: str, action: str, detail: dict) -> None:
        with self.lock:
            self.db.execute(
                "INSERT INTO audit(owner,action,detail,created) VALUES (?,?,?,?)",
                (owner, action, json.dumps(detail), now()),
            )
            self.db.commit()

    def close(self) -> None:
        self.db.close()
