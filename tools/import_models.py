#!/usr/bin/env python3
"""Extract direct-child names/classes from two Roblox binary model snapshots.

This intentionally does not deserialize scripts, attributes, values, or assets.
Install zstandard and lz4 for compressed files; uncompressed files need no packages.
"""
import argparse
import hashlib
import json
import struct
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
FOLDERS = {
    "ReplicatedStorage": ("Arrows", "Accessories", "Armors", "Helmets", "Materials", "Tools", "Techniques", "Skills", "Remotes"),
    "Workspace": ("NPCs", "Map"),
}


def uint(data, offset):
    return struct.unpack_from("<I", data, offset)[0]


def read_string(data, offset):
    length = uint(data, offset)
    end = offset + 4 + length
    if end > len(data):
        raise ValueError("Truncated string")
    return data[offset + 4:end].decode("utf-8"), end


def read_referents(data, count, offset):
    if offset + 4 * count > len(data):
        raise ValueError("Truncated referents")
    result = []
    previous = 0
    for i in range(count):
        encoded = int.from_bytes(bytes(data[offset + j * count + i] for j in range(4)), "big")
        previous += (encoded >> 1) ^ -(encoded & 1)
        result.append(previous)
    return result


def decompress(data, length):
    if data.startswith(b"\x28\xb5\x2f\xfd"):
        try:
            import zstandard
        except ImportError as exc:
            raise ValueError("Install the zstandard package to read this model") from exc
        result = zstandard.ZstdDecompressor().decompress(data, max_output_size=length)
    else:
        try:
            import lz4.block
        except ImportError as exc:
            raise ValueError("Install the lz4 package to read this model") from exc
        result = lz4.block.decompress(data, uncompressed_size=length)
    if len(result) != length:
        raise ValueError("Invalid decompressed chunk size")
    return result


def read_model(path):
    data = path.read_bytes()
    if len(data) < 32 or data[:16] != b"<roblox!\x89\xff\r\n\x1a\n\x00\x00":
        raise ValueError(f"{path}: not a version 0 Roblox binary model")
    class_count, instance_count = struct.unpack_from("<II", data, 16)
    classes, objects, parents = {}, {}, None
    offset = 32
    found_end = False
    while offset + 16 <= len(data):
        tag = data[offset:offset + 4]
        compressed, size, _ = struct.unpack_from("<III", data, offset + 4)
        offset += 16
        length = compressed or size
        if offset + length > len(data):
            raise ValueError("Truncated chunk")
        chunk = data[offset:offset + length]
        offset += length
        if compressed:
            chunk = decompress(chunk, size)
        if tag == b"INST":
            cid = uint(chunk, 0)
            classname, pos = read_string(chunk, 4)
            count = uint(chunk, pos + 1)
            ids = read_referents(chunk, count, pos + 5)
            if cid in classes or any(ref in objects for ref in ids) or len(set(ids)) != len(ids):
                raise ValueError("Duplicate class or instance referent")
            classes[cid] = ids
            objects.update({ref: {"class": classname, "name": classname} for ref in ids})
        elif tag == b"PROP":
            cid = uint(chunk, 0)
            name, pos = read_string(chunk, 4)
            if name == "Name":
                if chunk[pos] != 1 or cid not in classes:
                    raise ValueError("Invalid Name property")
                pos += 1
                for ref in classes[cid]:
                    objects[ref]["name"], pos = read_string(chunk, pos)
        elif tag == b"PRNT":
            count = uint(chunk, 1)
            children = read_referents(chunk, count, 5)
            parent_ids = read_referents(chunk, count, 5 + 4 * count)
            parents = list(zip(children, parent_ids))
        elif tag == b"END\x00":
            found_end = True
            break
    if not found_end or parents is None or len(classes) != class_count or len(objects) != instance_count or len(parents) != instance_count:
        raise ValueError("Incomplete model")
    for obj in objects.values():
        obj["children"] = []
    roots = []
    for child, parent in parents:
        if child not in objects:
            raise ValueError("Unknown child referent")
        if parent == -1:
            roots.append(child)
        elif parent in objects:
            objects[parent]["children"].append(child)
        else:
            raise ValueError("Unknown parent referent")
    return objects, roots


def make_snapshot(paths):
    snapshot = {
        "description": "Direct children from the supplied Roblox binary models; names/classes only. Not proof of current live availability.",
        "sources": {},
        "categories": {},
    }
    for root_name, folders in FOLDERS.items():
        path = paths[root_name]
        objects, roots = read_model(path)
        matching = [ref for ref in roots if objects[ref]["name"] == root_name and objects[ref]["class"] == root_name]
        if len(matching) != 1:
            raise ValueError(f"Expected exactly one {root_name} root in {path}")
        root = objects[matching[0]]
        snapshot["sources"][root_name] = {"file": path.name, "sha256": hashlib.sha256(path.read_bytes()).hexdigest()}
        for folder in folders:
            matches = [ref for ref in root["children"] if objects[ref]["name"] == folder]
            if len(matches) != 1:
                raise ValueError(f"Expected exactly one {root_name}.{folder} folder")
            entries = {}
            for ref in objects[matches[0]]["children"]:
                obj = objects[ref]
                classes = entries.setdefault(obj["name"], {})
                classes[obj["class"]] = classes.get(obj["class"], 0) + 1
            category = folder if root_name == "ReplicatedStorage" else f"Workspace {folder}"
            snapshot["categories"][category] = {"path": f"{root_name}.{folder}", "entries": dict(sorted(entries.items()))}
    return snapshot


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--replicated-storage", type=Path, required=True)
    parser.add_argument("--workspace", type=Path, required=True)
    parser.add_argument("--output", type=Path, default=ROOT / "data/reference.json")
    args = parser.parse_args()
    try:
        snapshot = make_snapshot({"ReplicatedStorage": args.replicated_storage, "Workspace": args.workspace})
        args.output.write_text(json.dumps(snapshot, indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
    except (ValueError, OSError, struct.error, UnicodeError) as exc:
        parser.error(str(exc))


if __name__ == "__main__":
    main()
