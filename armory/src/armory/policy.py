"""Explicit short-lived authorization bound to one capability and resolved target."""
from __future__ import annotations

from datetime import datetime, timedelta, timezone
import hashlib
import hmac
import ipaddress
import json
import os
import re
import socket
from urllib.parse import urlsplit

from .errors import ArmoryError
from .models import Capability, TargetKind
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
TCP_ENDPOINT_SCHEMES: frozenset[str] = frozenset({"tcp", "udp", "ssh", "smb", "ldap", "ldaps"})
_HOSTNAME_RE = re.compile(r"^[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?(?:\.[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?)*$")


def schemes_for_target_kind(target_kind: TargetKind) -> frozenset[str]:
    if target_kind == "http_uri":
        return DEFAULT_HTTP_SCHEMES
    if target_kind == "tcp_endpoint":
        return TCP_ENDPOINT_SCHEMES
    return DEFAULT_HTTP_SCHEMES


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
        allowed_schemes: frozenset[str] | None = None,
        target_kind: TargetKind = "http_uri",
        principal: str | None = None,
        workspace: str | None = None,
    ) -> dict:
        if isinstance(minutes, bool) or not isinstance(minutes, int) or not 1 <= minutes <= 30:
            raise ArmoryError("Authorization must expire within 1 to 30 minutes")
        receipt = self.authorize_target(
            target,
            allowed_schemes=allowed_schemes,
            target_kind=target_kind,
        )
        payload = {
            "target": receipt["normalized_target"],
            "addresses": receipt["addresses"],
            "capability_id": capability_id,
            "expires_at": (datetime.now(timezone.utc) + timedelta(minutes=minutes)).isoformat(),
            "nonce": os.urandom(16).hex(),
        }
        if principal:
            payload["principal"] = principal[:256]
        if workspace:
            payload["workspace"] = workspace[:128]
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
        allowed_schemes: frozenset[str] | None = None,
        target_kind: TargetKind = "http_uri",
    ) -> dict:
        if not isinstance(target, str) or not target.strip():
            raise ArmoryError("Invalid or unresolvable target: target URI must be a non-empty string")
        raw = target.strip()

        if target_kind == "host_or_ip":
            return self._authorize_host_or_ip(raw)

        effective_schemes = (
            allowed_schemes if allowed_schemes is not None else schemes_for_target_kind(target_kind)
        )
        try:
            parsed = urlsplit(raw)
            scheme = parsed.scheme.lower()
            if scheme not in effective_schemes or scheme not in DEFAULT_PORTS:
                allowed_list = ", ".join(sorted(effective_schemes))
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

    @staticmethod
    def _authorize_host_or_ip(raw: str) -> dict:
        if "://" in raw or any(ch in raw for ch in ("/", "?", "#", "@", " ", "\t", "\r", "\n")):
            raise ArmoryError("Invalid or unresolvable target: host_or_ip must be a bare hostname or IP literal")
        candidate = raw[1:-1] if (raw.startswith("[") and raw.endswith("]")) else raw
        try:
            ip = ipaddress.ip_address(candidate)
            normalized = f"[{ip.compressed}]" if ip.version == 6 else ip.compressed
            return {"normalized_target": normalized, "addresses": [ip.compressed]}
        except ValueError:
            host = candidate.rstrip(".").lower()
            if not host or len(host) > 253 or not _HOSTNAME_RE.fullmatch(host):
                raise ArmoryError("Invalid or unresolvable target: malformed hostname or IP literal")
            try:
                addresses = sorted({r[4][0] for r in socket.getaddrinfo(host, None, type=socket.SOCK_STREAM)})
            except OSError as exc:
                raise ArmoryError(f"Invalid or unresolvable target: {exc}") from exc
            if not addresses:
                raise ArmoryError("Invalid or unresolvable target: No resolved addresses")
            return {"normalized_target": host, "addresses": addresses}

    def verify_receipt(
        self,
        capability: Capability,
        inputs: dict,
        *,
        consume: bool = True,
        allowed_schemes: frozenset[str] | None = None,
        principal: str | None = None,
        workspace: str | None = None,
    ) -> dict:
        effective_kind: TargetKind = capability.target_kind if capability.target_kind != "none" else "http_uri"
        current = self.authorize_target(
            inputs.get("target", ""),
            allowed_schemes=allowed_schemes,
            target_kind=effective_kind,
        )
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
            if principal is not None:
                if payload.get("principal") != principal[:256]:
                    raise ArmoryError("Authorization does not match this principal")
            if workspace is not None:
                if payload.get("workspace") != workspace[:128]:
                    raise ArmoryError("Authorization does not match this workspace")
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

    def authorize(
        self,
        capability: Capability,
        inputs: dict,
        *,
        principal: str | None = None,
        workspace: str | None = None,
    ) -> dict | None:
        if not capability.targets:
            return None
        # Always verify receipt integrity/target/expiry; only consume nonce when network execution is enabled.
        current = self.verify_receipt(
            capability,
            inputs,
            consume=self.allow_unsandboxed_network,
            principal=principal,
            workspace=workspace,
        )
        if not self.allow_unsandboxed_network:
            raise ArmoryError(
                "Network execution unavailable: externally scoped egress and a reviewed worker are prerequisites. No target was contacted."
            )
        return current
