#!/usr/bin/env python3
"""Compare the source-level projections and published row results without the project's extractor."""
import argparse
from array import array
from collections import Counter, defaultdict
import csv
from contextlib import contextmanager
import gzip
import hashlib
import io
import json
from pathlib import Path
import re
import xml.etree.ElementTree as ET
from xml.parsers import expat
import zipfile

ROOT = Path(__file__).resolve().parent.parent
U = "{http://xml.house.gov/schemas/uslm/1.0}"
A = "{http://www.w3.org/1999/xhtml}a"
TITLE = "/us/usc/t26"
SUB = {
    "subsection",
    "paragraph",
    "subparagraph",
    "clause",
    "subclause",
    "item",
    "subitem",
}


def ident(s):
    return s.replace("–", "-").replace("‑", "-").replace("−", "-")


def wording(n):
    return " ".join("".join(n.itertext()).split()) if n is not None else ""


def events(raw):
    # Expat exposes physical line numbers; ElementTree supplies independent element content.
    lines = array("I")
    parser = expat.ParserCreate()
    parser.StartElementHandler = lambda name, attr: lines.append(
        parser.CurrentLineNumber
    )
    parser.Parse(raw, True)
    source = ET.fromstring(raw)
    stream = iter(lines)

    def visit(n, parents):
        yield n, parents, next(stream)
        for child in n:
            yield from visit(child, (*parents, n))

    yield from visit(source, ())
    if next(stream, None) is not None:
        raise ValueError("XML event streams diverged")


def printed_interval(a, b):
    # Reconstruct policy from the two printed ends: same-stem numeric or A…Z;
    # otherwise certify only the two literal endpoints.
    ma = re.search(r"[0-9]+$", a)
    mb = re.search(r"[0-9]+$", b)
    if ma and mb and a[: ma.start()] == b[: mb.start()]:
        la, lb = ma.group(), mb.group()
        if str(int(la)) == la and str(int(lb)) == lb and 0 <= int(lb) - int(la) <= 1000:
            return [a[: ma.start()] + str(i) for i in range(int(la), int(lb) + 1)]
    if b[-1] in "ABCDEFGHIJKLMNOPQRSTUVWXYZ":
        stem = b[:-1]
        if a == stem or (
            len(a) == len(b)
            and a[:-1] == stem
            and a[-1] in "ABCDEFGHIJKLMNOPQRSTUVWXYZ"
        ):
            lo = 0 if a == stem else ord(a[-1]) - 64
            hi = ord(b[-1]) - 64
            if lo <= hi:
                return [stem + (chr(i + 64) if i else "") for i in range(lo, hi + 1)]
    return [a, b]


def rows(path):
    opener = gzip.open if path.suffix == ".gz" else open
    with opener(path, "rt", newline="", encoding="utf-8") as f:
        yield from csv.DictReader(f)


def assert_same(label, first, second):
    if first != second:
        if isinstance(first, Counter) and isinstance(second, Counter):
            msg = (
                list((first - second).items())[:2],
                list((second - first).items())[:2],
            )
        elif isinstance(first, list) and isinstance(second, list):
            msg = next(
                ((i, a, b) for i, (a, b) in enumerate(zip(first, second)) if a != b),
                ("lengths", len(first), len(second)),
            )
        else:
            msg = (first, second)
        raise AssertionError(f"{label}: {str(msg)[:1200]}")


def independently_compare(project):
    report = project / "reports"
    src = project / "source"
    refs = list(rows(report / "references.csv.gz"))
    trace = defaultdict(Counter)
    graphics = Counter()
    for i, row in enumerate(refs, 1):
        assert_same("occurrence sequence", i, int(row["occurrence"]))
        if row["method"].startswith("prose."):
            trace[row["document"], int(row["owner"]), int(row["xml_line"])][
                row["literal"]
            ] += 1
    evidence = defaultdict(Counter)
    structure, notes, tagged = [], [], []
    destinations = Counter()
    siblings = defaultdict(list)

    with zipfile.ZipFile(src / "usc26-119-154.zip") as z:
        usc = z.read("usc26.xml")
    with gzip.open(src / "ecfr26.xml.gz", "rb") as f:
        cfr = f.read()

    for doc, raw in [("usc", usc), ("cfr", cfr)]:
        owners = {}
        nth = 0
        for n, parents, line in events(raw):
            parent = next(
                (owners[anc] for anc in reversed(parents) if anc in owners), 0
            )
            owner = parent
            tags = {p.tag.rsplit("}", 1)[-1] for p in parents}
            t = n.tag.rsplit("}", 1)[-1]
            if doc == "usc":
                if t in {"uscDoc", "meta"} or "meta" in tags:
                    continue
                key = n.get("identifier", "")
                is_proviso = t == "proviso" and not tags.intersection(
                    {"note", "notes", "toc", "quotedContent", "sourceCredit"}
                )
                if key or is_proviso:
                    nth += 1
                    owner = owners[n] = nth
                    num = n.find(U + "num")
                    label = (
                        (num.get("value") or wording(num)) if num is not None else ""
                    )
                    state = n.get("status", "")
                    kind = {"title": 0, "section": 2 if state else 1, "proviso": 5}.get(
                        t, 3 if t in SUB else 4
                    )
                    line_row = (
                        doc,
                        str(owner),
                        str(parent),
                        str(kind),
                        "0",
                        t,
                        key,
                        label,
                        wording(n.find(U + "heading")),
                        state,
                        str(line),
                    )
                    structure.append(line_row)
                    if label:
                        siblings[doc, parent, t, label].append(line_row)
                    if key:
                        destinations[
                            ident(key), "marked" if state else "direct", doc, str(owner)
                        ] += 1
                    if t == "section" and ("," in label or " to " in label):
                        numbers = (
                            printed_interval(*label.split(" to "))
                            if " to " in label
                            else [x.strip() for x in label.split(",")]
                        )
                        for number in set(numbers):
                            destinations[
                                ident(TITLE + "/s" + number), "range", doc, str(owner)
                            ] += 1
                if n.tag == U + "note" and n.get("type") == "footnote":
                    noteid = n.get("id")
                    notes.append((str(len(notes) + 1), str(owner), noteid, str(line)))
                    destinations[
                        "#" + noteid, "direct", "usc-note", str(len(notes))
                    ] += 1
                if n.tag in (A, U + "ref"):
                    link = n.get("href", "")
                    fr = n.get("idref", "")
                    method = "xhtml.a" if n.tag == A else "uslm.ref"
                    zone = next(
                        (
                            z
                            for z in (
                                "note",
                                "notes",
                                "sourceCredit",
                                "toc",
                                "quotedContent",
                            )
                            if z in tags
                        ),
                        "body",
                    )
                    if fr:
                        method, dest, state = "uslm.idref", "#" + fr, "indexed"
                    else:
                        dest = ident(link)
                        state = (
                            "indexed"
                            if link == TITLE or link.startswith(TITLE + "/")
                            else ("external" if link else "no-target")
                        )
                    tagged.append(
                        (
                            doc,
                            str(owner),
                            str(line),
                            method,
                            zone,
                            wording(n),
                            dest,
                            state,
                        )
                    )
                block = n.tag in (U + "content", U + "chapeau", U + "continuation")
            else:
                if t == "img":
                    graphics[n.get("src")] += 1
                node = n.get("NODE")
                if node:
                    nth += 1
                    owner = owners[n] = nth
                    kind, num, hd = n.get("TYPE"), n.get("N"), wording(n.find("HEAD"))
                    sect = kind == "SECTION"
                    reserved = sect and "[reserved]" in hd.lower()
                    code = (
                        6 if kind == "TITLE" else (8 if reserved else 7) if sect else 9
                    )
                    pcount = sum(1 for _ in n.iter("P")) if sect else 0
                    line_row = (
                        doc,
                        str(owner),
                        str(parent),
                        str(code),
                        str(pcount),
                        kind,
                        node,
                        num,
                        hd,
                        "reserved" if reserved else "",
                        str(line),
                    )
                    structure.append(line_row)
                    destinations["ecfr-node/" + node, "direct", doc, str(owner)] += 1
                    if sect:
                        siblings[doc, parent, kind, num].append(line_row)
                        number = num.lstrip("§").strip()
                        destinations[
                            "cfr26/" + ident(number),
                            "marked" if reserved else "direct",
                            doc,
                            str(owner),
                        ] += 1
                        if num.startswith("§§"):
                            token = number[: number.index(".") + 1]
                            start = number.rindex(token)
                            assert start > 0
                            a = re.sub(r"(?:--|—|-)$", "", number[:start])
                            b = number[start:]
                            for v in set(printed_interval(a, b)):
                                destinations[
                                    "cfr26/" + ident(v), "range", doc, str(owner)
                                ] += 1
                if t == "XREF":
                    key = "FR:" + n.get("ID", "") + "/" + n.get("REFID", "")
                    tagged.append(
                        (
                            doc,
                            str(owner),
                            str(line),
                            "ecfr.xref",
                            "amendment",
                            wording(n),
                            key,
                            "external",
                        )
                    )
                block = t in {
                    "P",
                    "PSPACE",
                    "FP",
                    "FP-1",
                    "FP-2",
                    "TD",
                    "TH",
                } and not tags.intersection(
                    {"P", "PSPACE", "FP", "FP-1", "FP-2", "TD", "TH"}
                )
            loc = (doc, owner, line)
            if block and loc in trace:
                blocktext = wording(n)
                for literal in trace[loc]:
                    evidence[loc][literal] += blocktext.count(literal)
    graphics_zip = src / "ecfr26-graphics.zip"
    with zipfile.ZipFile(graphics_zip) as z:
        assert_same("CRC of every graphical supplement", None, z.testzip())
        assert_same(
            "all regulatory XML img paths and bundled GIFs",
            graphics,
            Counter("/graphics/" + name for name in z.namelist()),
        )
    assert_same(
        "ordered outline and provenance",
        structure,
        [tuple(x.values()) for x in rows(report / "outline.csv.gz")],
    )
    assert_same(
        "note id/link projection",
        notes,
        [tuple(x.values()) for x in rows(report / "footnotes.csv")],
    )
    assert_same(
        "entire target multiset with origin",
        destinations,
        Counter(tuple(x.values()) for x in rows(report / "targets.csv.gz")),
    )
    expected_dups = Counter(
        (doc, str(p), tag, label, occ[1], occ[6], occ[8], occ[10])
        for (doc, p, tag, label), group in siblings.items()
        if len(group) > 1
        for occ in group
    )
    assert_same(
        "duplicate sibling findings",
        expected_dups,
        Counter(tuple(x.values()) for x in rows(report / "duplicate-siblings.csv")),
    )
    row_by_id = {(r[0], r[1]): r for r in structure}
    direct_addresses = defaultdict(list)
    for (key, match, doc, rid), copies in destinations.items():
        if doc in ("cfr", "usc") and match != "range":
            direct_addresses[key, doc].extend([rid] * copies)
    expected_addresses = Counter()
    for (key, doc), ids in direct_addresses.items():
        if len(ids) > 1:
            for rid in ids:
                row = row_by_id[doc, rid]
                expected_addresses[key, doc, rid, row[10], row[7], row[8], row[9]] += 1
    assert_same(
        "duplicate address findings and source",
        expected_addresses,
        Counter(tuple(x.values()) for x in rows(report / "duplicate-addresses.csv")),
    )
    tagged_rows = [
        tuple(
            row[x]
            for x in [
                "document",
                "owner",
                "xml_line",
                "method",
                "context",
                "literal",
                "lookup_key",
                "disposition",
            ]
        )
        for row in refs
        if not row["method"].startswith("prose.")
    ]
    assert_same(
        "every publisher-tagged reference with its source and assigned scope",
        tagged,
        tagged_rows,
    )
    indexed = defaultdict(list)
    for (key, kind, doc, ordinal), copies in destinations.items():
        indexed[key].extend([kind] * copies)
    outcomes = Counter()
    for row in refs:
        dest = indexed.get(row["lookup_key"], [])
        if row["disposition"] != "indexed":
            calculated = "unchecked"
        elif len(dest) > 1:
            calculated = "multiple"
        elif not dest:
            calculated = "absent"
        else:
            calculated = {"direct": "present", "marked": "marked", "range": "grouped"}[
                dest[0]
            ]
        assert_same(
            "occurrence " + row["occurrence"] + " lookup", calculated, row["result"]
        )
        outcomes[row["method"], row["context"], row["disposition"], calculated] += 1
    report_counts = {
        tuple(x[k] for k in ("method", "context", "disposition", "result")): int(
            x["occurrences"]
        )
        for x in rows(report / "reference-counts.csv")
    }
    assert_same("summary totals", outcomes, Counter(report_counts))
    trace_fail = [
        (loc, dict(needed - evidence[loc]))
        for loc, needed in trace.items()
        if needed - evidence[loc]
    ]
    if trace_fail:
        raise AssertionError(
            f"Prose origin or multiplicity disagrees at {len(trace_fail)} source blocks, e.g. {trace_fail[:3]}"
        )
    return {
        "matched_unique_regulatory_graphics": len(graphics),
        "graphics_zip_sha256": hashlib.sha256(graphics_zip.read_bytes()).hexdigest(),
        "ordered_outline_records_and_provenance": len(structure),
        "note_records": len(notes),
        "target_records_and_aliases": sum(destinations.values()),
        "publisher_tagged_reference_rows": len(tagged),
        "duplicate_address_rows": sum(expected_addresses.values()),
        "duplicate_sibling_rows": sum(expected_dups.values()),
        "prose_rows_with_matching_text_and_origin": sum(
            c.total() for c in trace.values()
        ),
        "independently_recomputed_row_outcomes": len(refs),
        "indexed_outcomes": sum(
            v for (m, c, d, r), v in outcomes.items() if d == "indexed"
        ),
        "reference_summary_cells": len(outcomes),
        "usc_sha256": hashlib.sha256(usc).hexdigest(),
        "cfr_sha256": hashlib.sha256(cfr).hexdigest(),
    }


if __name__ == "__main__":
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("--project", type=Path, default=ROOT)
    print(
        json.dumps(
            independently_compare(p.parse_args().project), indent=2, sort_keys=True
        )
    )
