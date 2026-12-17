"""Machine-readable project classifications, review status, and expansion contract."""
from __future__ import annotations
import json
from .models import CLASSIFICATIONS

def manifest() -> list[dict]:
    return [{"project_id": name,"kind": kind,"reviewer_note":notes} for name,(kind,notes) in sorted(CLASSIFICATIONS.items())]
