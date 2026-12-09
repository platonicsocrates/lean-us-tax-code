#!/usr/bin/env python3
"""Second implementation. Reads only the two publisher snapshots using Python's standard library."""

import argparse
import collections
import gzip
import hashlib
import json
import sys
import xml.etree.ElementTree as ET
import zipfile
from pathlib import Path


USLM = "{http://xml.house.gov/schemas/uslm/1.0}"
T26 = "/us/usc/t26"
CONTEXTS = ("notes", "note", "toc", "sourceCredit", "quotedContent")
HERE = Path(__file__).resolve().parent
SOURCE = HERE.parent / "source"


def count_by_multiplicity(keys, index):
    classes = collections.Counter()
    for key in keys:
        count = index[key]
        classes["absent" if count == 0 else "unique" if count == 1 else "multiple"] += 1
    return dict(sorted(classes.items()))


def phase(ancestry):
    return next((name for name in CONTEXTS if name in ancestry), "body")


def code_inventory(archive):
    with zipfile.ZipFile(archive) as z:
        raw = z.read("usc26.xml")
    root = ET.fromstring(raw)
    title = root.find(USLM + "main/" + USLM + "title")
    if title is None or title.get("identifier") != T26:
        raise ValueError("unexpected USLM title")
    record_types = collections.Counter()
    raw_counts = collections.Counter()
    statuses = collections.Counter()
    structures = collections.defaultdict(list)
    sibling_labels = collections.defaultdict(list)
    refs = []
    idrefs = []
    plain_href_count = 0
    other_links = collections.Counter()
    groups = []
    nodes_without_id = []
    sample_heads = []
    id_index = collections.Counter(n.get("id") for n in root.iter() if n.get("id"))

    def visit(n, ancestors, parent, parent_token):
        nonlocal plain_href_count
        tag = n.tag.removeprefix(USLM)
        if n.tag == "{http://www.w3.org/1999/xhtml}a":
            tag = "a"
        key = n.get("identifier")
        raw_counts[tag] += 1
        if key:
            record_types[tag] += 1
            statuses[(tag, n.get("status", "unmarked"))] += 1
            num = n.find(USLM + "num")
            if parent_token and num is not None and num.get("value") is not None:
                sibling_labels[parent_token, tag, num.get("value")].append(key)
            structures[key].append((tag, n.get("status", "unmarked")))
            if tag == "section" and ("..." in key or " " in key):
                groups.append((key, n.get("status")))
            if key == T26 + "/s45X/d/4":
                head = n.find(USLM + "heading")
                wording = " ".join("".join(head.itertext()).split())
                sample_heads.append(wording)
            parent, parent_token = key, n.get("id")
        elif tag == "proviso":
            nodes_without_id.append((tag, parent, phase(ancestors)))
        if tag in ("a", "ref"):
            href = n.get("href")
            idref = n.get("idref")
            if href is not None:
                plain_href_count += 1
                if href == T26 or href.startswith(T26 + "/"):
                    refs.append((tag, phase(ancestors), href))
                else:
                    other_links[tag] += 1
            elif idref is not None:
                idrefs.append(idref)
            else:
                raise ValueError(f"unrecognized {tag} link")
        if len(n):
            nested = ancestors + (tag,)
            for child in n:
                visit(child, nested, parent, parent_token)

    visit(title, (), None, None)
    index = collections.Counter({k: len(v) for k, v in structures.items()})
    by_material = {}
    for tag in ("ref", "a"):
        for ctx in (*CONTEXTS, "body"):
            local = [href for kind, where, href in refs if kind == tag and where == ctx]
            if local:
                by_material[f"{tag}/{ctx}"] = count_by_multiplicity(local, index)
    return {
        "xml_bytes": len(raw),
        "xml_sha256": hashlib.sha256(raw).hexdigest(),
        "zip_sha256": hashlib.sha256(archive.read_bytes()).hexdigest(),
        "release_metadata": root.findtext(USLM + "meta/" + USLM + "docPublicationName"),
        "identified_record_types": dict(sorted(record_types.items())),
        "raw_section_tags": raw_counts["section"],
        "identified_records": sum(index.values()),
        "distinct_identifier_strings": len(index),
        "section_status": {
            status: v for (kind, status), v in statuses.items() if kind == "section"
        },
        "grouped_section_records": len(groups),
        "grouped_status": dict(collections.Counter(status for k, status in groups)),
        "identifiers_appearing_more_than_once": {
            k: v for k, v in sorted(index.items()) if v > 1
        },
        "same_parent_number_groups": sorted(
            rows[0] for rows in sibling_labels.values() if len(rows) > 1
        ),
        "sample_45X_d_4_headings_in_document_order": sample_heads,
        "unnumbered_provisos": nodes_without_id,
        "raw_ref_tags": raw_counts["ref"],
        "raw_a_tags": raw_counts["a"],
        "all_hrefs": plain_href_count,
        "other_href_scope_by_tag": dict(other_links),
        "all_idrefs": len(idrefs),
        "idref_results": count_by_multiplicity(idrefs, id_index),
        "literal_same_title_uri_results_ref_and_a": count_by_multiplicity(
            [h for t, p, h in refs], index
        ),
        "literal_same_title_uri_results_by_tag_context": by_material,
    }


def cfr_inventory(path):
    if path.suffix == ".gz":
        with gzip.open(path, "rb") as f:
            raw = f.read()
    else:
        raw = path.read_bytes()
    root = ET.fromstring(raw)
    if root.findtext(".//IDNO[@TYPE='title']", "").strip() != "26":
        raise ValueError("unexpected eCFR title")
    sections = [n for n in root.iter() if n.get("TYPE") == "SECTION"]
    by_type = collections.Counter(n.get("TYPE") for n in root.iter() if n.get("NODE"))
    ids = collections.Counter(n.get("NODE") for n in root.iter() if n.get("NODE"))
    nos = collections.Counter(n.get("N") for n in sections)
    reserved = sum(
        "[reserved]" in "".join(n.find("HEAD").itertext()).lower() for n in sections
    )
    return {
        "xml_bytes": len(raw),
        "xml_sha256": hashlib.sha256(raw).hexdigest(),
        "hierarchy_types": dict(sorted(by_type.items())),
        "hierarchy_records": sum(ids.values()),
        "distinct_NODEs": len(ids),
        "raw_section_records": len(sections),
        "distinct_section_designations": len(nos),
        "section_headings_containing_reserved": reserved,
        "section_designations_starting_double_section_sign": sum(
            v for k, v in nos.items() if k.startswith("§§")
        ),
        "p_elements_anywhere": sum(1 for n in root.iter("P")),
        "p_elements_inside_sections": sum(
            sum(1 for p in n.iter("P")) for n in sections
        ),
        "untyped_DIV_elements": sum(1 for n in root.iter("DIV")),
        "img_elements": sum(1 for n in root.iter("img")),
        "all_XREF": [
            dict(n.attrib, text=" ".join("".join(n.itertext()).split()))
            for n in root.iter("XREF")
        ],
    }


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--usc", type=Path, default=SOURCE / "usc26-119-154.zip")
    parser.add_argument("--cfr", type=Path, default=SOURCE / "ecfr26.xml.gz")
    parser.add_argument(
        "--check", type=Path, help="compare with a previously recorded JSON audit"
    )
    args = parser.parse_args()
    audit = {"USC": code_inventory(args.usc), "CFR": cfr_inventory(args.cfr)}
    output = json.dumps(audit, ensure_ascii=False, sort_keys=True, indent=2)
    if args.check:
        if json.loads(args.check.read_text()) != json.loads(output):
            print("Independent inventories differ.", file=sys.stderr)
            return 1
        print("Independent inventories match.")
    else:
        print(output)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
