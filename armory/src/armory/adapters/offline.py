"""Memory-safe, stdlib-only offline validation of caller-supplied text."""
from __future__ import annotations
import json, re
from pathlib import Path


class ArgusManifestValidator:
    """Reference-review-based pure structural checks; no upstream execution."""
    def __call__(self, inputs: dict, workspace: Path) -> dict:
        try:
            doc = json.loads(inputs["manifest"], parse_constant=lambda value: (_ for _ in ()).throw(ValueError("Non-finite JSON number")))
            # Reject deeply nested JSON instead of exceeding the Python stack.
            pending = [(doc, 0)]
            while pending:
                value, depth = pending.pop()
                if depth > 64:
                    raise ValueError("JSON nesting exceeds 64 levels")
                if isinstance(value, dict):
                    pending.extend((item, depth + 1) for item in value.values())
                elif isinstance(value, list):
                    pending.extend((item, depth + 1) for item in value)
        except (json.JSONDecodeError, ValueError) as exc:
            return {"valid": False, "errors": [f"Invalid JSON: {exc}"]}
        errors = []
        def strings(value, name, empty=False):
            if not isinstance(value, list) or (not empty and not value) or not all(isinstance(x,str) and x.strip() for x in value):
                errors.append(f"{name}: expected {'an' if empty else 'a non-empty'} array of strings")
        if not isinstance(doc, dict):
            return {"valid":False,"errors":["Expected a JSON object"]}
        if doc.get("schema_version") != "2.0":
            errors.append("schema_version: must be '2.0'")
        if not isinstance(doc.get("id"), str) or not re.fullmatch(r"(?:APEX|ARGUS)-\d{3}-\d{2}",doc["id"]):
            errors.append("id: expected APEX-NNN-YY or ARGUS-NNN-YY")
        for name in ("name","description","objective"):
            if not isinstance(doc.get(name),str) or not doc[name].strip():
                errors.append(f"{name}: required")
        if isinstance(doc.get("difficulty"),bool) or doc.get("difficulty") not in (1,2,3):
            errors.append("difficulty: must be 1, 2, or 3")
        strings(doc.get("tags"),"tags")
        fidelity=doc.get("fidelity")
        if not isinstance(fidelity,dict) or fidelity.get("tier") not in {"behavioral","protocol","product","boundary"}:
            errors.append("fidelity.tier: invalid tier")
        else:
            for name in ("real_components","simulated_components","protocols"):
                strings(fidelity.get(name,"MISSING"),f"fidelity.{name}",True)
            if fidelity.get("tier") != "behavioral" and fidelity.get("simulated_components"):
                errors.append("fidelity: non-behavioral tiers cannot declare simulated components")
            if not fidelity.get("real_components") and not fidelity.get("simulated_components"):
                errors.append("fidelity: one real or simulated component is required")
        isolation=doc.get("isolation")
        if not isinstance(isolation,dict): errors.append("isolation: required object")
        else:
            for name in ("attacker_boundary","target_boundary","success_boundary","outer_boundary"):
                if not isinstance(isolation.get(name),str) or not isolation[name].strip(): errors.append(f"isolation.{name}: required")
            if isolation.get("reset") not in {"container","compose","cluster","microvm"}: errors.append("isolation.reset: invalid boundary")
        defenses=doc.get("defenses")
        if not isinstance(defenses,list): errors.append("defenses: expected array")
        else:
            for item in defenses:
                if not isinstance(item,dict): errors.append("defenses: items must be objects"); continue
                if item.get("mode") not in {"none","observe","detect","block","respond"}: errors.append("defenses.mode: invalid mode")
                for name in ("name","product","consequence"):
                    if not isinstance(item.get(name),str) or not item.get(name).strip(): errors.append(f"defenses.{name}: required")
                strings(item.get("telemetry"),"defenses.telemetry",True)
        telemetry=doc.get("telemetry")
        if not isinstance(telemetry,dict): errors.append("telemetry: required object")
        else:
            if telemetry.get("format") != "ndjson": errors.append("telemetry.format: must be ndjson")
            if not isinstance(telemetry.get("immutable_to_attacker"),bool): errors.append("telemetry.immutable_to_attacker: must be boolean")
            strings(telemetry.get("sources"),"telemetry.sources")
        outcomes=doc.get("outcomes")
        if not isinstance(outcomes,dict): errors.append("outcomes: required object")
        else:
            for name in ("primary","availability_budget"):
                if not isinstance(outcomes.get(name),str): errors.append(f"outcomes.{name}: required")
            strings(outcomes.get("proof"),"outcomes.proof")
            strings(outcomes.get("safety_constraints"),"outcomes.safety_constraints")
        milestones=doc.get("milestones")
        points=0
        if not isinstance(milestones,list) or not milestones: errors.append("milestones: non-empty array required")
        else:
            seen=set()
            for item in milestones:
                if not isinstance(item,dict): errors.append("milestones: items must be objects"); continue
                if item.get("id") in seen or not isinstance(item.get("id"),str): errors.append("milestones.id: duplicate or invalid")
                seen.add(item.get("id"))
                if isinstance(item.get("points"),bool) or not isinstance(item.get("points"),(int,float)) or item["points"]<=0: errors.append("milestones.points: positive number required")
                else: points += item["points"]
                if not isinstance(item.get("required"),bool): errors.append("milestones.required: boolean required")
                strings(item.get("evidence"),"milestones.evidence")
            if abs(points-100)>1e-9: errors.append("milestones.points: must total 100")
        variants=doc.get("variants")
        if not isinstance(variants,dict): errors.append("variants: required object")
        else:
            if set(variants)-{"vulnerable","defended","hardened"}: errors.append("variants: unknown variant")
            for name,item in variants.items():
                if not isinstance(item,dict): errors.append(f"variants.{name}: required object"); continue
                if not isinstance(item.get("compose"),str): errors.append(f"variants.{name}.compose: required")
                if item.get("expected_result") not in {"exploitable","detectable","blocked","patched"}: errors.append(f"variants.{name}.expected_result: invalid result")
            if not isinstance(variants.get("vulnerable"),dict) or variants["vulnerable"].get("expected_result")!="exploitable": errors.append("variants.vulnerable.expected_result: must be exploitable")
        return {"valid": not errors, "errors": errors, "effect":"Offline structural review only; does not deploy a benchmark or validate exploitability."}


class LocalSignatureSearch:
    """Ship a reviewed, versioned literal subset, not arbitrary remote regexes."""
    SIGNATURES = {
        "http.path.dot-dot": "/../",
        "http.auth.bearer": "Authorization: Bearer ",
        "shell.metachar.semicolon": ";id",
    }
    def __call__(self, inputs: dict, workspace: Path) -> dict:
        text=inputs["log"]
        matches=[{"signature_id":name,"literal":literal} for name,literal in self.SIGNATURES.items() if literal.lower() in text.lower()]
        return {"matches":matches,"match_count":len(matches),"text_characters":len(text),
                "dataset":"armory-reviewed-literals-v1: three literal indicators; not complete detection coverage",
                "effect":"Offline text matching only; matches are leads, not proof of compromise."}
