#!/usr/bin/env python3
"""Decode Lean's literal data and trace the three final certificates back to every leaf."""
import argparse
from collections import Counter
import csv
import gzip
import json
from pathlib import Path
import re

ROOT = Path(__file__).resolve().parent.parent
NUMBER = r"(?:0x[0-9a-f]+|[0-9]+)"


def key_text(tok):
    n = int(tok, 0)
    return n.to_bytes((n.bit_length() + 7) // 8, "big").decode("utf-8")


def rows(path):
    with gzip.open(path, "rt", encoding="utf-8", newline="") as f:
        yield from csv.DictReader(f)


def agrees(label, left, right):
    if left != right:
        if isinstance(left, Counter) and isinstance(right, Counter):
            example = (
                list((left - right).items())[:2],
                list((right - left).items())[:2],
            )
        else:
            example = "different ordered rows or set"
        raise ValueError(f"{label} mismatch: {example}")


def verify(root):
    gen = root / "Tax" / "Generated"
    targets = Counter()
    claims = Counter()
    outlines = {}
    pages = set()
    joins = {}
    for src in [*sorted(gen.glob("*.lean")), root / "Tax.lean"]:
        for line in src.read_text().splitlines():
            if "Rows : List Shape := " in line:
                name, body = line.split("Rows : List Shape := ")
                name = name.removeprefix("def ")
                shapes = re.findall(r"⟨(\d+),(\d+),(\d+)⟩", body)
                if not shapes or name in outlines:
                    raise ValueError(f"invalid outline literal {name}")
                outlines[name] = shapes
            if "Idx : Index := " in line:
                name, body = line.split("Idx : Index := ")
                name = name.removeprefix("def ")
                if name in pages:
                    raise ValueError(f"repeated page {name}")
                pages.add(name)
                nodes = re.findall(r"\(\.node (" + NUMBER + r") \[([^\]]+)\]", body)
                if len(nodes) != body.count("(.node "):
                    raise ValueError(f"unparsed index at {name}")
                for enc, entries in nodes:
                    key = key_text(enc)
                    vals = re.findall(r"⟨(\d+),(\d+),(\d+)⟩", entries)
                    if not vals or len(vals) != entries.count("⟨"):
                        raise ValueError(f"invalid targets for {key}")
                    for typ, domain, num in vals:
                        targets[
                            key,
                            ("direct", "marked", "range")[int(typ)],
                            ("usc", "cfr", "usc-note")[int(domain)],
                            num,
                        ] += 1
            if "Refs : List Query := " in line:
                name, body = line.split("Refs : List Query := ")
                entries = re.findall(r"⟨(" + NUMBER + r"),\[([0-9,]+)\],\.(\w+)⟩", body)
                if len(entries) != body.count("⟨"):
                    raise ValueError(f"invalid query list {name}")
                for encoded, ids, result in entries:
                    key = key_text(encoded)
                    for i in ids.split(","):
                        claims[i, key, result] += 1
            j = re.fullmatch(r"def (\w+) : (Book|Outline) := \.join (.+)", line)
            if j:
                if j[1] in joins:
                    raise ValueError("duplicate declaration name")
                args = j[3].split()
                if len(args) != (3 if j[2] == "Book" else 2):
                    raise ValueError("unexpected join")
                joins[j[1]] = args[-2:]

    def leaves(name):
        if name in joins:
            l, r = joins[name]
            yield from leaves(l)
            yield from leaves(r)
        elif name in pages or name in outlines:
            yield name
        else:
            raise ValueError(f"Unrecognized proof leaf {name}")

    assert set(outlines).isdisjoint(pages)
    books = list(leaves("citations"))
    assert len(books) == len(set(books)) and set(books) == pages
    stems = {
        doc: list(leaves(rootname))
        for doc, rootname in [("usc", "statute"), ("cfr", "regulations")]
    }
    order = stems["usc"] + stems["cfr"]
    assert len(order) == len(set(order)) and set(order) == set(outlines)
    for doc, names in stems.items():
        proof_rows = [x for name in names for x in outlines[name]]
        source_rows = [
            (r["parent"], r["kind_code"], r["p_blocks"])
            for r in rows(root / "reports" / "outline.csv.gz")
            if r["document"] == doc
        ]
        agrees(doc + " proof outline", source_rows, proof_rows)
    expected_targets = Counter(
        tuple(row.values()) for row in rows(root / "reports" / "targets.csv.gz")
    )
    agrees(
        "all indexed keys and all target record ordinals in proof files",
        expected_targets,
        targets,
    )
    expected_claims = Counter(
        (r["occurrence"], r["lookup_key"], r["result"])
        for r in rows(root / "reports" / "references.csv.gz")
        if r["disposition"] == "indexed"
    )
    agrees(
        "included occurrence IDs, their exact lookup addresses, and their outcomes in proofs",
        expected_claims,
        claims,
    )
    pointer = re.search(
        r"def selectedOrdinals : Nat := (0x[0-9a-f]+)", (root / "Tax.lean").read_text()
    )
    if not pointer:
        raise ValueError("Missing explicit coverage witness")
    bits = bytearray((max(int(i) for i, _, _ in expected_claims) // 8) + 1)
    for i, key, result in expected_claims:
        n = int(i)
        if bits[n // 8] & (1 << (n % 8)):
            raise ValueError(f"Repeated occurrence ID {n}")
        bits[n // 8] |= 1 << (n % 8)
    agrees(
        "complete selected occurrence bitmask",
        int.from_bytes(bits, "little"),
        int(pointer[1], 16),
    )
    counts = Counter()
    for (i, k, result), n in claims.items():
        counts[result] += n
    n_direct = Counter()
    for (key, typ, doc, i), n in targets.items():
        if typ != "range" and doc in ("usc", "cfr"):
            n_direct[key, doc] += n
    repeated = Counter(doc for (key, doc), n in n_direct.items() if n > 1)
    expected = [
        counts[k] for k in ("present", "marked", "grouped", "multiple", "absent")
    ] + [repeated["usc"], repeated["cfr"]]
    aggregate = re.search(
        r"theorem all_outcomes : citations.totals = ⟨([0-9,]+)⟩",
        (root / "Tax.lean").read_text(),
    )
    if not aggregate:
        raise ValueError("Missing final outcome theorem")
    agrees(
        "exact proved outcome and duplicate totals",
        expected,
        [int(i) for i in aggregate[1].split(",")],
    )
    return {
        "proved_counts_in_record_order": expected,
        "decoded_target_records": sum(targets.values()),
        "decoded_reference_occurrences": sum(claims.values()),
        "root_reachable_query_pages": len(books),
        "root_reachable_outline_pages": {k: len(v) for k, v in stems.items()},
        "distinct_decoded_query_addresses": len({k for _, k, _ in claims}),
    }


if __name__ == "__main__":
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("--project", type=Path, default=ROOT)
    print(json.dumps(verify(p.parse_args().project), indent=2, sort_keys=True))
