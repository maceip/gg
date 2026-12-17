"""Durable job records, consumed authorization nonces, and local secret material."""
from __future__ import annotations
import json, os, secrets, sqlite3, threading, uuid
from datetime import datetime, timezone
from pathlib import Path
from .errors import ArmoryError


def now() -> str:
    return datetime.now(timezone.utc).isoformat()


class Store:
    def __init__(self, root: Path):
        self.root = root
        root.mkdir(parents=True, exist_ok=True)
        os.chmod(root, 0o700)
        self.db = sqlite3.connect(root / "state.sqlite", check_same_thread=False)
        self.lock = threading.RLock()
        with self.lock:
            self.db.executescript("""PRAGMA journal_mode=WAL;
            CREATE TABLE IF NOT EXISTS jobs (id TEXT PRIMARY KEY, owner TEXT, capability TEXT, status TEXT,
              arguments TEXT, result TEXT, error TEXT, created TEXT, updated TEXT);
            CREATE TABLE IF NOT EXISTS events (id INTEGER PRIMARY KEY, job TEXT, event TEXT, created TEXT);
            CREATE TABLE IF NOT EXISTS receipts (nonce TEXT PRIMARY KEY, expires TEXT);
            CREATE TABLE IF NOT EXISTS acquisitions (id TEXT PRIMARY KEY, url TEXT, revision TEXT, path TEXT, status TEXT, created TEXT);
            CREATE TABLE IF NOT EXISTS audit (id INTEGER PRIMARY KEY, owner TEXT, action TEXT, detail TEXT, created TEXT);
            """)
            self.db.commit()

    def secret(self) -> bytes:
        path = self.root / "authorization.key"
        try:
            if not path.exists():
                fd = os.open(path, os.O_WRONLY | os.O_CREAT | os.O_EXCL, 0o600)
                with os.fdopen(fd, "w") as f:
                    f.write(secrets.token_urlsafe(48))
            os.chmod(path, 0o600)
            if path.is_symlink() or not path.is_file():
                raise ArmoryError("Authorization key must be a regular file, not a symlink")
            return path.read_bytes()
        except OSError as exc:
            raise ArmoryError(f"Cannot secure state: {exc}") from exc

    def create(self, owner: str, capability: str, arguments: dict) -> str:
        job_id = uuid.uuid4().hex
        with self.lock:
            self.db.execute("INSERT INTO jobs VALUES (?, ?, ?, 'queued', ?, NULL, NULL, ?, ?)",
                            (job_id, owner, capability, json.dumps(arguments), now(), now()))
            self.db.commit()
        self.audit(owner, "job.created", {"job":job_id,"capability":capability})
        return job_id

    def claim(self, job_id: str, owner: str, expected: str = "queued") -> bool:
        with self.lock:
            cur = self.db.execute("UPDATE jobs SET status='running', updated=? WHERE id=? AND owner=? AND status=?",
                                  (now(), job_id, owner, expected))
            self.db.commit()
            return cur.rowcount == 1

    def finish(self, job_id: str, status: str, result: dict | None = None, error: str | None = None) -> None:
        with self.lock:
            self.db.execute(
                "UPDATE jobs SET status=?, result=?, error=?, updated=? WHERE id=? AND status IN ('running','cancel_requested')",
                (status, json.dumps(result) if result is not None else None, error, now(), job_id),
            )
            self.db.commit()

    def request_cancel(self, job_id: str, owner: str) -> bool:
        with self.lock:
            self.db.execute("UPDATE jobs SET status='cancel_requested', updated=? WHERE id=? AND owner=? AND status IN ('queued','running')", (now(), job_id, owner))
            self.db.commit()
            self.db.execute("INSERT INTO audit(owner,action,detail,created) VALUES (?,?,?,?)", (owner,'job.cancel_requested','{}',now()))
            cancel = self.db.execute("SELECT 1 FROM jobs WHERE id=? AND owner=? AND status='cancel_requested'", (job_id,owner)).fetchone()
            return bool(cancel)

    def is_cancel_requested(self, job_id: str) -> bool:
        with self.lock:
            return bool(self.db.execute("SELECT 1 FROM jobs WHERE id=? AND status='cancel_requested'", (job_id,)).fetchone())

    def get(self, job_id: str, owner: str) -> dict:
        with self.lock:
            row = self.db.execute("SELECT * FROM jobs WHERE id=? AND owner=?", (job_id,owner)).fetchone()
            if not row:
                raise ArmoryError("Unknown job or job belongs to another session")
            result = {"id":row[0],"capability":row[2],"status":row[3],"created_at":row[7],"updated_at":row[8]}
            if row[5]: result["result"] = json.loads(row[5])
            if row[6]: result["error"] = row[6]
            return result

    def consume_authorization(self, nonce: str, expires: str) -> None:
        with self.lock:
            self.db.execute("DELETE FROM receipts WHERE expires < ?", (now(),))
            self.db.execute("INSERT INTO receipts VALUES (?, ?)", (nonce, expires))
            self.db.commit()

    def audit(self, owner: str, action: str, detail: dict) -> None:
        with self.lock:
            self.db.execute("INSERT INTO audit(owner,action,detail,created) VALUES (?,?,?,?)",
                            (owner,action,json.dumps(detail),now()))
            self.db.commit()

    def close(self) -> None:
        self.db.close()
