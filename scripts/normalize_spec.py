#!/usr/bin/env python3
"""Turn Vitrin's FastAPI OpenAPI into a spec every generator accepts.

Usage: normalize_spec.py <in.json> <out.json>
Same input gives the same bytes out, so a re-run is a no-op diff.
"""
import json
import re
import sys
from collections import Counter
from typing import Any

HIDDEN_TAGS = {"internal"}
# UCP mirrors storefront routes; prefixing it always keeps storefront ids stable when a UCP route comes or goes.
NAMESPACED_TAGS = {"UCP"}


def short_id(path: str, method: str, op_id: str) -> str:
    # FastAPI ids are <function>_<path>_<method>; keep <function>.
    op_id = re.sub(f"_{method}$", "", op_id)
    suffix = re.escape(re.sub(r"\W", "_", path))
    return re.sub(f"_?(api)?{suffix}$", "", op_id)


def loosen(node: Any) -> Any:
    """Pydantic `Any | None` and unions (`int | str`) become anyOf; generators emit empty types for them."""
    if isinstance(node, dict):
        branches = [s for s in node.get("anyOf", []) if s != {"type": "null"}]
        if {} in branches or len(branches) > 1:
            return {k: v for k, v in node.items() if k in ("title", "description")}
        return {k: loosen(v) for k, v in node.items()}
    if isinstance(node, list):
        return [loosen(v) for v in node]
    return node


def unwrap_nullable_refs(schema: dict) -> None:
    """`X | None` is anyOf [$ref, null]; dart-dio emits a broken builder for it. Optional is nullable already."""
    for name, prop in schema.get("properties", {}).items():
        branches = prop.get("anyOf", [])
        if len(branches) == 2 and {"type": "null"} in branches and any("$ref" in b for b in branches):
            ref = next(b for b in branches if "$ref" in b)
            schema["properties"][name] = {"$ref": ref["$ref"]}
            if name in schema.get("required", []):
                schema["required"].remove(name)


def form_schemas(paths: dict) -> set:
    forms = ("multipart/form-data", "application/x-www-form-urlencoded")
    refs = {c["schema"].get("$ref", "") for item in paths.values() for o in item.values()
            for t, c in o.get("requestBody", {}).get("content", {}).items() if t in forms}
    return {r.rsplit("/", 1)[-1] for r in refs if r}


def normalize(spec: dict) -> dict:
    ops = []
    paths = {}
    for path, item in spec["paths"].items():
        kept = {m: o for m, o in item.items() if not HIDDEN_TAGS & set(o.get("tags", []))}
        if kept:
            paths[path] = kept
            ops += [(path, m, o) for m, o in kept.items()]
    for path, method, op in ops:
        op["operationId"] = short_id(path, method, op["operationId"])
        tag = (op.get("tags") or [""])[0]
        if tag in NAMESPACED_TAGS:
            op["operationId"] = f"{tag.lower()}_{op['operationId']}"
    taken = Counter(o["operationId"] for _, _, o in ops)
    for path, method, op in ops:
        if taken[op["operationId"]] > 1:
            tag = re.sub(r"\W", "_", (op.get("tags") or [""])[0]).lower()
            op["operationId"] = f"{tag}_{op['operationId']}"
    ids = [o["operationId"] for _, _, o in ops]
    assert len(ids) == len(set(ids)), "duplicate operationId after normalize"
    schemas = spec["components"]["schemas"]
    for name in form_schemas(paths):
        # A form field is a string on the wire; a scalar union there breaks the TS form encoder.
        for prop in schemas[name].get("properties", {}).values():
            if all(b.get("type") in ("string", "integer", "number") for b in prop.get("anyOf", [{"type": "x"}])):
                prop.pop("anyOf")
                prop["type"] = "string"
    for schema in schemas.values():
        unwrap_nullable_refs(schema)
        if schema.get("properties") and schema.get("additionalProperties") is True:
            # shortcut: Pydantic extra="allow" breaks dart-dio builders; clients drop undeclared fields until Vitrin declares them.
            del schema["additionalProperties"]
    spec["paths"] = loosen(paths)
    spec["components"] = loosen(spec["components"])
    for item in spec["paths"].values():
        for op in item.values():
            for param in op.get("parameters", []):
                # A wire value cannot be null, so optional `X | None` is just optional X; dart-dio sends a nullable one as `brand=`.
                branches = [b for b in param["schema"].get("anyOf", []) if b != {"type": "null"}]
                if not param.get("required") and len(branches) == 1 and len(param["schema"]["anyOf"]) == 2:
                    param["schema"] = {**branches[0], **{k: v for k, v in param["schema"].items() if k != "anyOf"}}
                # A query, path or header value is a string on the wire; an untyped one breaks Swift.
                if not {"type", "$ref", "enum", "anyOf", "allOf"} & set(param["schema"]):
                    param["schema"]["type"] = "string"
    return spec


if __name__ == "__main__":
    src, dst = sys.argv[1:3]
    out = normalize(json.load(open(src)))
    with open(dst, "w") as f:
        json.dump(out, f, indent=1, sort_keys=True, ensure_ascii=False)
        f.write("\n")
