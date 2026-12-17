"""Explicit short-lived authorization bound to one capability and resolved target."""
from __future__ import annotations
import hashlib, hmac, json, os, socket
from datetime import datetime, timezone, timedelta
from urllib.parse import urlsplit
from .errors import ArmoryError
from .models import Capability
from .storage import Store


class Policy:
    def __init__(self, store: Store, allow_unsandboxed_network: bool = False):
        self.store=store
        self.secret=store.secret()
        self.allow_unsandboxed_network=allow_unsandboxed_network

    def issue(self,target:str,capability_id:str,minutes:int=10)->dict:
        receipt=self.authorize_target(target)
        if not 1<=minutes<=30: raise ArmoryError("Authorization must expire within 30 minutes")
        payload={"target":receipt["normalized_target"],"addresses":receipt["addresses"],
            "capability_id":capability_id,"expires_at":(datetime.now(timezone.utc)+timedelta(minutes=minutes)).isoformat(),
            "nonce":os.urandom(16).hex()}
        signed=json.dumps(payload,sort_keys=True,separators=(",",":"))
        payload["receipt"]=hmac.new(self.secret,signed.encode(),hashlib.sha256).hexdigest()
        return {"authorization":json.dumps(payload,sort_keys=True,separators=(",",":")),
            "normalized_target":payload["target"],"addresses":payload["addresses"],
            "purpose":"One exact reviewed action on an explicitly authorized target; not permission for untargeted scans."}

    def authorize_target(self,target:str)->dict:
        try:
            parsed=urlsplit(target);port=parsed.port or {"http":80,"https":443}.get(parsed.scheme)
            if parsed.scheme not in {"http","https"} or not parsed.hostname or not port or parsed.username or parsed.password:
                raise ValueError("Requires HTTP(S) URI without credentials")
            host=parsed.hostname.rstrip(".").lower()
            addresses=sorted({r[4][0] for r in socket.getaddrinfo(host,port,type=socket.SOCK_STREAM)})
            if not addresses: raise ValueError("No resolved addresses")
            return {"normalized_target":parsed._replace(netloc=f"{host}:{port}").geturl(),"addresses":addresses}
        except (ValueError,OSError) as exc: raise ArmoryError(f"Invalid or unresolvable target: {exc}") from exc

    def authorize(self,capability:Capability,inputs:dict)->dict|None:
        if not capability.targets: return None
        if not self.allow_unsandboxed_network: raise ArmoryError("Network execution unavailable: externally scoped egress and a reviewed worker are prerequisites. No target was contacted.")
        current=self.authorize_target(inputs.get("target",""))
        try:
            payload=json.loads(inputs.get("authorization","")); signature=payload.pop("receipt")
            message=json.dumps(payload,sort_keys=True,separators=(",",":"))
            if not hmac.compare_digest(signature,hmac.new(self.secret,message.encode(),hashlib.sha256).hexdigest()): raise ArmoryError("Invalid authorization signature")
            if payload["capability_id"]!=capability.id or payload["target"]!=current["normalized_target"]: raise ArmoryError("Authorization does not match this exact action and target")
            if payload["addresses"]!=current["addresses"]: raise ArmoryError("Target addresses changed; authorize again")
            if datetime.fromisoformat(payload["expires_at"])<datetime.now(timezone.utc): raise ArmoryError("Authorization expired")
            self.store.consume_authorization(payload["nonce"],payload["expires_at"])
            return current
        except (ValueError,KeyError,TypeError) as exc: raise ArmoryError("Malformed authorization receipt") from exc
