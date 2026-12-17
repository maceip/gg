"""Explicit short-lived authorization bound to one capability and resolved target."""
from __future__ import annotations

from datetime import datetime, timedelta, timezone
import hashlib
import hmac
import json
import os
import socket
from urllib.parse import urlsplit

from .errors import ArmoryError
from .models import Capability
from .storage import Store

DEFAULT_PORTS: dict[str, int | None] = {
    "http": 80,
    "https": 443,
    "ssh": 22,
    "smb": 445,
    "ldap": 389,
    "ldaps": 636,
    "tcp": None,
    "udp": None,
}
DEFAULT_HTTP_SCHEMES: frozenset[str] = frozenset({"http", "https"})


class Policy:
    def __init__(self, store: Store, allow_unsandboxed_network: bool = False):
        self.store = store
        self.secret = store.secret()
        self.allow_unsandboxed_network = allow_unsandboxed_network

    def issue(
        self,
        target: str,
        capability_id: str,
        minutes: int = 10,
        *,
        allowed_schemes: frozenset[str] = DEFAULT_HTTP_SCHEMES,
    ) -> dict:
        if isinstance(minutes, bool) or not isinstance(minutes, int) or not 1 <= minutes <= 30:
            raise ArmoryError("Authorization must expire within 1 to 30 minutes")
        receipt = self.authorize_target(target, allowed_schemes=allowed_schemes)
        payload = {
            "target": receipt["normalized_target"],
            "addresses": receipt["addresses"],
            "capability_id": capability_id,
            "expires_at": (datetime.now(timezone.utc) + timedelta(minutes=minutes)).isoformat(),
            "nonce": os.urandom(16).hex(),
        }
        signed = json.dumps(payload, sort_keys=True, separators=(",", ":"))
        payload["receipt"] = hmac.new(self.secret, signed.encode("utf-8"), hashlib.sha256).hexdigest()
        return {
            "authorization": json.dumps(payload, sort_keys=True, separators=(",", ":")),
            "normalized_target": payload["target"],
            "addresses": payload["addresses"],
            "purpose": "One exact reviewed action on an explicitly authorized target; not permission for untargeted scans.",
        }

    def authorize_target(
        self,
        target: str,
        *,
        allowed_schemes: frozenset[str] = DEFAULT_HTTP_SCHEMES,
    ) -> dict:
        if not isinstance(target, str) or not target.strip():
            raise ArmoryError("Invalid or unresolvable target: target URI must be a non-empty string")
        try:
            parsed = urlsplit(target)
            scheme = parsed.scheme.lower()
            if scheme not in allowed_schemes or scheme not in DEFAULT_PORTS:
                allowed_list = ", ".join(sorted(allowed_schemes))
                raise ValueError(f"Requires scheme in {{{allowed_list}}} without credentials")
            port = parsed.port or DEFAULT_PORTS[scheme]
            if not parsed.hostname or not port or parsed.username or parsed.password:
                raise ValueError("Requires valid host and port without embedded credentials")
            host = parsed.hostname.rstrip(".").lower()
            socktype = socket.SOCK_DGRAM if scheme == "udp" else socket.SOCK_STREAM
            addresses = sorted({r[4][0] for r in socket.getaddrinfo(host, port, type=socktype)})
            if not addresses:
                raise ValueError("No resolved addresses")
            host_netloc = f"[{host}]" if ":" in host else host
            normalized = parsed._replace(scheme=scheme, netloc=f"{host_netloc}:{port}").geturl()
            return {"normalized_target": normalized, "addresses": addresses}
        except (ValueError, OSError) as exc:
            raise ArmoryError(f"Invalid or unresolvable target: {exc}") from exc

    def verify_receipt(
        self,
        capability: Capability,
        inputs: dict,
        *,
        consume: bool = True,
        allowed_schemes: frozenset[str] = DEFAULT_HTTP_SCHEMES,
    ) -> dict:
        current = self.authorize_target(inputs.get("target", ""), allowed_schemes=allowed_schemes)
        raw_auth = inputs.get("authorization")
        if not isinstance(raw_auth, str) or not raw_auth.strip():
            raise ArmoryError("Malformed authorization receipt")
        try:
            payload = json.loads(raw_auth)
            if not isinstance(payload, dict):
                raise ValueError("Receipt payload must be a JSON object")
            signature = payload.pop("receipt", None)
            if not isinstance(signature, str) or not signature:
                raise ValueError("Missing receipt signature")
            message = json.dumps(payload, sort_keys=True, separators=(",", ":"))
            expected_sig = hmac.new(self.secret, message.encode("utf-8"), hashlib.sha256).hexdigest()
            if not hmac.compare_digest(signature, expected_sig):
                raise ArmoryError("Invalid authorization signature")
            if payload.get("capability_id") != capability.id or payload.get("target") != current["normalized_target"]:
                raise ArmoryError("Authorization does not match this exact action and target")
            if payload.get("addresses") != current["addresses"]:
                raise ArmoryError("Target addresses changed; authorize again")
            expires_raw = payload.get("expires_at")
            if not isinstance(expires_raw, str):
                raise ValueError("Missing expires_at")
            expires_dt = datetime.fromisoformat(expires_raw)
            if expires_dt.tzinfo is None:
                raise ValueError("expires_at must be timezone-aware")
            if expires_dt < datetime.now(timezone.utc):
                raise ArmoryError("Authorization expired")
            nonce = payload.get("nonce")
            if not isinstance(nonce, str) or not nonce:
                raise ValueError("Missing nonce")
        except ArmoryError:
            raise
        except (ValueError, KeyError, TypeError) as exc:
            raise ArmoryError("Malformed authorization receipt") from exc

        if consume:
            self.store.consume_authorization(nonce, expires_raw)
        return current

    def authorize(self, capability: Capability, inputs: dict) -> dict | None:
        if not capability.targets:
            return None
        # Always verify receipt integrity/target/expiry; only consume nonce when network execution is enabled.
        current = self.verify_receipt(capability, inputs, consume=self.allow_unsandboxed_network)
        if not self.allow_unsandboxed_network:
            raise ArmoryError(
                "Network execution unavailable: externally scoped egress and a reviewed worker are prerequisites. No target was contacted."
            )
        return current
