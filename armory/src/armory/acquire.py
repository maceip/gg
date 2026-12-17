"""Explicit operator-controlled source acquisition and immutable-build records."""
from __future__ import annotations
import argparse, hashlib, json, os, re, shutil, subprocess
from pathlib import Path
from urllib.parse import urlsplit
from .errors import ArmoryError
from .storage import Store, now


class Sources:
    def __init__(self, arsenal: Path, store: Store):
        self.arsenal=arsenal; self.store=store; self.destination=arsenal/"armory"/"sources"

    def add(self,url:str,name:str,commit:str):
        if not re.fullmatch(r"[a-z0-9][a-z0-9-]{1,40}",name): raise ArmoryError("Source ID must be lowercase alphanumeric with hyphens")
        parsed=urlsplit(url)
        if parsed.scheme!="https" or not parsed.hostname or parsed.username or parsed.password: raise ArmoryError("Use a vetted HTTPS Git URL; embedded credentials are not allowed")
        # Built-in allowlist prevents --upload-pack or ext remote helpers from silently executing arbitrary programs.
        if parsed.hostname not in {"github.com","gitlab.com"}: raise ArmoryError("Allow the Git host explicitly before acquisition")
        if not re.fullmatch(r"[0-9a-f]{40}",commit): raise ArmoryError("Require an immutable, reviewed 40-character commit hash")
        self.destination.mkdir(parents=True,exist_ok=True)
        dest=self.destination/name
        if dest.exists(): raise ArmoryError("Reviewed source already exists; use an explicit new source version")
        args=["git","-c","protocol.version=2","-c","protocol.file.allow=never","-c","protocol.ext.allow=never","clone","--no-checkout","--filter=blob:none","--no-tags","--",url,str(dest)]
        environment={"PATH":"/usr/bin:/bin:/opt/homebrew/bin","HOME":os.environ.get("HOME",""),"GIT_TERMINAL_PROMPT":"0"}
        subprocess.run(args,check=True,timeout=120,stdin=subprocess.DEVNULL,env=environment)
        git=["git","-C",str(dest)]
        actual=subprocess.check_output(git+["rev-parse","HEAD"],text=True,env=environment).strip()
        if actual!=commit: raise ArmoryError(f"Fetched commit mismatch: expected {commit}, got {actual}")
        subprocess.run(git+["checkout","--detach",commit],check=True,timeout=120,env=environment)
        subprocess.run(git+["submodule","update","--init","--depth","1"],check=True,timeout=120,stdin=subprocess.DEVNULL,env=environment)
        license_present=any(p.name.lower().startswith(("license","copying")) for p in dest.iterdir() if p.is_file())
        with self.store.lock:
            self.store.db.execute("INSERT INTO acquisitions VALUES(?,?,?,?,?,?)",(name,url,commit,str(dest),"declared" if not license_present else "review_required",now()))
            self.store.db.commit()
        return {"id":name,"commit":commit,"path":str(dest),"license_present":license_present,"status":"declared" if not license_present else "review_required"}

    def verify(self,name:str):
        with self.store.lock:
            row=self.store.db.execute("SELECT url,revision,path FROM acquisitions WHERE id=?",(name,)).fetchone()
        if not row: raise ArmoryError("Source is not registered")
        url,commit,path=row
        actual=subprocess.check_output(["git","-C",path,"rev-parse","HEAD"],text=True).strip()
        dirty=subprocess.check_output(["git","-C",path,"status","--porcelain"],text=True).strip()
        return {"id":name,"commit":actual,"expected_commit":commit,"clean":not dirty,"pinned_source_present":Path(path).is_dir()}
