import json
import struct
import subprocess
import sys
import tempfile
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "tools"))
from import_models import read_model, read_referents


def pack_string(value):
    encoded = value.encode("utf-8")
    return struct.pack("<I", len(encoded)) + encoded


def pack_refs(values):
    encoded = []
    previous = 0
    for value in values:
        delta = value - previous
        previous = value
        encoded.append(((delta << 1) ^ (delta >> 31)) & 0xFFFFFFFF)
    return b"".join(bytes((value >> shift) & 255 for value in encoded) for shift in (24, 16, 8, 0))


def chunk(tag, body):
    return tag + struct.pack("<III", 0, len(body), 0) + body


def tiny_model():
    header = b"<roblox!\x89\xff\r\n\x1a\n" + struct.pack("<HII", 0, 2, 2) + bytes(8)
    def instance(cid, class_name, ref):
        return chunk(b"INST", struct.pack("<I", cid) + pack_string(class_name) + b"\0" + struct.pack("<I", 1) + pack_refs([ref]))
    def name(cid, value):
        return chunk(b"PROP", struct.pack("<I", cid) + pack_string("Name") + b"\1" + pack_string(value))
    parents = b"\0" + struct.pack("<I", 2) + pack_refs([2, 1]) + pack_refs([1, -1])
    return header + instance(0, "Folder", 1) + instance(1, "Part", 2) + name(0, "Root") + name(1, "Test Arrow") + chunk(b"PRNT", parents) + chunk(b"END\0", b"</roblox>")


class ReferenceTests(unittest.TestCase):
    def test_referents_support_negative_deltas(self):
        values = [10, 1, -1, 20]
        self.assertEqual(read_referents(pack_refs(values), len(values), 0), values)

    def test_uncompressed_model_hierarchy(self):
        with tempfile.TemporaryDirectory() as directory:
            path = Path(directory) / "model.rbxm"
            path.write_bytes(tiny_model())
            objects, roots = read_model(path)
            self.assertEqual(roots, [1])
            self.assertEqual(objects[1]["children"], [2])
            self.assertEqual(objects[2]["name"], "Test Arrow")
            self.assertEqual(objects[2]["class"], "Part")
            path.write_bytes(tiny_model()[:-10])
            with self.assertRaises(ValueError):
                read_model(path)

    def test_snapshot_and_embedded_data(self):
        data = json.loads((ROOT / "data/reference.json").read_text(encoding="utf-8"))
        groups = data["categories"]
        self.assertEqual(len(groups["Arrows"]["entries"]), 19)
        self.assertEqual(groups["Arrows"]["entries"]["Corrosive Arrow"], {"Part": 1})
        self.assertEqual(groups["Remotes"]["entries"]["Bank"], {"RemoteFunction": 1})
        self.assertEqual(groups["Remotes"]["entries"]["Roll"], {"RemoteEvent": 1})
        self.assertEqual(sum(sum(classes.values()) for classes in groups["Workspace NPCs"]["entries"].values()), 101)
        subprocess.run([sys.executable, str(ROOT / "tools/embed_reference.py"), "--check"], check=True)


if __name__ == "__main__":
    unittest.main()
