#!/usr/bin/env python3

import json
import urllib.request
from collections import deque
from pathlib import Path
from urllib.parse import unquote

URL = "https://api.dev.start.sm-komandor.ru/openapi.json"
TAG = "Mobile"

ROOT = Path(__file__).resolve().parent.parent
OUTPUT = ROOT / "lib/shared/api/openapi/mobile.openapi.json"

HTTP_METHODS = {
    "get", "post", "put", "patch",
    "delete", "options", "head", "trace",
}


def download():
    request = urllib.request.Request(
        URL,
        headers={"User-Agent": "Komandor-Mobile-Codegen"},
    )

    with urllib.request.urlopen(request, timeout=60) as response:
        return json.loads(response.read())


def refs_in(value):
    """Find local component references recursively."""
    if isinstance(value, dict):
        ref = value.get("$ref")

        if isinstance(ref, str):
            yield ref

        for child in value.values():
            yield from refs_in(child)

    elif isinstance(value, list):
        for child in value:
            yield from refs_in(child)


def component_key(ref):
    prefix = "#/components/"

    if not ref.startswith(prefix):
        return None

    parts = ref[len(prefix):].split("/")

    if len(parts) < 2:
        return None

    group = unquote(parts[0]).replace("~1", "/").replace("~0", "~")
    name = unquote(parts[1]).replace("~1", "/").replace("~0", "~")

    return group, name


def filter_schema(schema):
    # Keep only Mobile operations.
    filtered_paths = {}

    for path, path_item in schema.get("paths", {}).items():
        if not isinstance(path_item, dict):
            continue

        selected = {
            key: value
            for key, value in path_item.items()
            if key.lower() not in HTTP_METHODS
        }

        for method, operation in path_item.items():
            if method.lower() not in HTTP_METHODS:
                continue

            if TAG in operation.get("tags", []):
                selected[method] = operation

        if any(key.lower() in HTTP_METHODS for key in selected):
            filtered_paths[path] = selected

    if not filtered_paths:
        raise RuntimeError(f"No operations found with tag '{TAG}'")

    schema["paths"] = filtered_paths

    # Find component dependencies reachable from Mobile operations.
    components = schema.get("components", {})
    pending = deque()

    roots = list(filtered_paths.values())

    # Include global security requirements.
    roots.append(schema.get("security", []))

    for root in roots:
        for ref in refs_in(root):
            key = component_key(ref)
            if key:
                pending.append(key)

    kept = {group: set() for group in components}

    while pending:
        group, name = pending.popleft()

        if name in kept.get(group, set()):
            continue

        item = components.get(group, {}).get(name)

        if item is None:
            continue

        kept.setdefault(group, set()).add(name)

        for ref in refs_in(item):
            key = component_key(ref)

            if key:
                pending.append(key)

    # Remove unused components, including unrelated DTOs.
    for group in list(components):
        components[group] = {
            name: value
            for name, value in components[group].items()
            if name in kept.get(group, set())
        }

        if not components[group]:
            del components[group]

    if not components:
        schema.pop("components", None)

    # Keep only the relevant tag metadata.
    if "tags" in schema:
        schema["tags"] = [
            tag for tag in schema["tags"]
            if tag.get("name") == TAG
        ]

    return schema


def main():
    print("Downloading OpenAPI...")
    schema = download()

    print(f"Filtering operations tagged '{TAG}'...")
    schema = filter_schema(schema)

    OUTPUT.parent.mkdir(parents=True, exist_ok=True)
    OUTPUT.write_text(
        json.dumps(schema, indent=2, ensure_ascii=False) + "\n",
        encoding="utf-8",
    )

    print(f"Filtered schema: {OUTPUT}")
    print(f"Mobile endpoints: {len(schema['paths'])}")


if __name__ == "__main__":
    main()