#!/usr/bin/env python3
"""Embed the curated JSON snapshot in the standalone Luau script."""
import argparse
import json
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
DATA = ROOT / "data/reference.json"
SCRIPT = ROOT / "Kimpilgrammed.lua"
START = "-- BEGIN GENERATED REFERENCE DATA (tools/embed_reference.py)"
END = "-- END GENERATED REFERENCE DATA"


def quote(value):
    # JSON string escapes for this dataset are valid Luau string escapes.
    return json.dumps(value, ensure_ascii=False)


def render(data):
    lines = [START, "local ReferenceData = {"]
    for category, group in data["categories"].items():
        lines.append(f"    [{quote(category)}] = {{")
        lines.append(f"        path = {quote(group['path'])},")
        lines.append("        entries = {")
        for name, classes in sorted(group["entries"].items()):
            entries = ", ".join(f"[{quote(cls)}] = {count}" for cls, count in sorted(classes.items()))
            lines.append(f"            [{quote(name)}] = {{{entries}}},")
        lines.extend(["        },", "    },"])
    return "\n".join(lines + ["}", END])


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--check", action="store_true")
    args = parser.parse_args()
    source = SCRIPT.read_text(encoding="utf-8")
    before, rest = source.split(START, 1)
    _, after = rest.split(END, 1)
    output = before + render(json.loads(DATA.read_text(encoding="utf-8"))) + after
    if args.check:
        if output != source:
            raise SystemExit("Embedded reference data is out of date; run tools/embed_reference.py")
    else:
        SCRIPT.write_text(output, encoding="utf-8")


if __name__ == "__main__":
    main()
