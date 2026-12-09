"""Deterministic translation from XML projections into small kernel-checkable modules."""
import json
from collections import Counter, defaultdict
from pathlib import Path
from extract import ROOT, REPORT, SOURCE_HASH, CODE_URL, CFR_URL, OUTCOMES, read_corpus, outcome

GENERATED = ROOT / "Tax" / "Generated"
NAMESPACE = "Tax.Snapshot"
SETTINGS = "set_option autoImplicit false\nset_option maxRecDepth 6000\nset_option maxHeartbeats 10000000\n"


def keynum(s):
    b = s.encode("utf-8")
    if not b or b[0] == 0:
        raise ValueError("Empty or noncanonical address")
    return int.from_bytes(b, "big")


def num(n):
    return hex(n) if n > 999999 else str(n)


def record(xs):
    return "⟨" + ",".join(str(x) for x in xs) + "⟩"


def lean_list(xs):
    return "[" + ",".join(xs) + "]"


def chunks(xs, n):
    return (xs[i : i + n] for i in range(0, len(xs), n))


def add(a, b):
    return [x + y for x, y in zip(a, b)]


def tree(entries):
    if not entries:
        return ".nil"
    middle = len(entries) // 2
    k, ts = entries[middle]
    rows = lean_list(record(t) for t in ts)
    return f"(.node {num(k)} {rows} {tree(entries[:middle])} {tree(entries[middle+1:])})"


class Unit:
    def __init__(self, name, imports):
        self.name = name
        self.lines = [*(f"import {i}" for i in imports), "", SETTINGS, "namespace " + NAMESPACE, ""]

    def finish(self, root=False):
        path = ROOT / "Tax.lean" if root else GENERATED / (self.name + ".lean")
        path.write_text("\n".join([*self.lines, "", "end " + NAMESPACE, ""]), encoding="utf-8")


# A Ref names an already-verified child. In a join the by-exact proof relies on
# definitional equality for the independently printed aggregate statistics.
def join(u, children, prefix, mode):
    if len(children) == 1:
        return children[0]
    mid = len(children) // 2
    left = join(u, children[:mid], prefix + "l", mode)
    right = join(u, children[mid:], prefix + "r", mode)
    a, lo, cut, sa = left
    b, cut2, hi, sb = right
    if cut != cut2:
        raise ValueError("Noncontiguous shards")
    name = prefix
    totals = add(sa, sb)
    if mode == "book":
        u.lines += [
            f"def {name} : Book := .join {num(cut)} {a} {b}",
            f"theorem {name}_ok : Verified bounds {name} {num(lo)} {num(hi)} {record(totals)} :=",
            f"  .join (by decide) (by decide) {a}_ok {b}_ok",
        ]
    else:
        reg = "true" if mode == "cfr" else "false"
        u.lines += [
            f"def {name} : Outline := .join {a} {b}",
            f"theorem {name}_ok : WellFormed {reg} {name} {lo} {hi} {record(totals)} :=",
            f"  .join {a}_ok {b}_ok",
        ]
    return name, lo, hi, totals


def outline_stats(rows):
    kinds = [r[2] for r in rows]
    return [
        len(rows),
        sum(k in {1, 2, 7, 8} for k in kinds),
        sum(k in {2, 8} for k in kinds),
        kinds.count(3),
        sum(r[3] for r in rows),
        sum(r[1] == 0 for r in rows),
    ]


def outline_files(corpus, doc):
    files = []
    tops = []
    allrows = corpus.nodes[doc]
    reg = "true" if doc == "cfr" else "false"
    for mod_no, rows in enumerate(chunks(allrows, 768)):
        mod = f"{doc.upper()}{mod_no:03d}"
        u = Unit(mod, ["Tax.Generated.Bounds"])
        leaves = []
        for j, sl in enumerate(chunks(rows, 48)):
            name = f"{doc}{mod_no}_{j}"
            start = sl[0][0]
            stop = sl[-1][0] + 1
            sums = outline_stats(sl)
            raw = lean_list(record((r[1], r[2], r[3])) for r in sl)
            u.lines += [
                f"def {name}Rows : List Shape := {raw}",
                f"def {name} : Outline := .leaf {name}Rows",
                f"theorem {name}_ok : WellFormed {reg} {name} {start} {stop} {record(sums)} :=",
                "  .leaf (by decide) (by decide) (by decide)",
            ]
            leaves.append((name, start, stop, sums))
        tops.append(join(u, leaves, f"{doc}Part{mod_no}", doc))
        u.finish()
        files.append(mod)
    return files, tops


def book_files(corpus):
    refs = defaultdict(list)
    for r in corpus.references:
        if r[8] == "indexed":
            refs[r[7]].append(r[0])
    keys = sorted(set(refs) | set(corpus.targets), key=keynum)
    if len({keynum(k) for k in keys}) != len(keys):
        raise ValueError("Address encoding collision")
    # Keep proof time bounded even for frequently cited addresses.
    pages = []
    page = []
    cost = 0
    for k in keys:
        w = 1 + len(refs.get(k, [])) // 8
        if page and (len(page) >= 96 or cost + w > 140):
            pages.append(page)
            page = []
            cost = 0
        page.append(k)
        cost += w
    if page:
        pages.append(page)
    files = []
    tops = []
    domain = {"usc": 0, "cfr": 1, "usc-note": 2}
    for mod_no, page_group in enumerate(chunks(pages, 9)):
        mod = f"Lookup{mod_no:03d}"
        u = Unit(mod, ["Tax.Generated.Bounds"])
        leaves = []
        for j, page in enumerate(page_group):
            pos = 9 * mod_no + j
            lo = keynum(page[0]) if pos else 0
            hi = keynum(pages[pos + 1][0]) if pos + 1 < len(pages) else keynum(page[-1]) + 1
            name = f"look{mod_no}_{j}"
            idx = []
            qs = []
            sums = [0] * 7
            for k in page:
                key = keynum(k)
                ts = corpus.targets.get(k, [])
                if ts:
                    doc = domain[corpus.target_origin[k]]
                    idx.append((key, [(m, doc, i) for m, i in ts]))
                    if doc in (0, 1) and sum(m != 2 for m, i in ts) > 1:
                        sums[5 + doc] += 1
                result = outcome(ts)
                occurrences = refs.get(k, [])
                sums[OUTCOMES.index(result)] += len(occurrences)
                for ids in chunks(occurrences, 24):
                    qs.append(record((num(key), lean_list(map(str, ids)), "." + result)))
            u.lines += [
                f"def {name}Idx : Index := {tree(idx)}",
                f"def {name}Refs : List Query := {lean_list(qs)}",
                f"def {name} : Book := .leaf {name}Idx {name}Refs",
                f"theorem {name}_ok : Verified bounds {name} {num(lo)} {num(hi)} {record(sums)} :=",
                "  .leaf (by decide) (by decide) (by decide)",
            ]
            leaves.append((name, lo, hi, sums))
        tops.append(join(u, leaves, f"lookPart{mod_no}", "book"))
        u.finish()
        files.append(mod)
    return files, tops


def make():
    GENERATED.mkdir(parents=True, exist_ok=True)
    c = read_corpus()
    q = c.export()
    boundrows = [len(c.nodes["usc"]), len(c.nodes["cfr"]), len(c.footnotes), len(c.references)]
    (ROOT / "Tax" / "PublishedRate.lean").write_text(
        "/-- Parsed from the complete operative sentence at 26 USC § 11(b). -/\n"
        "def Tax.PublishedRate.section11b : Nat := "
        + str(c.source_counts["section_11b"]["percent"])
        + "\n"
    )
    u = Unit("Bounds", ["Tax.Kernel"])
    u.lines.append("def bounds : Bounds := " + record(boundrows))
    u.finish()
    modules = []
    tops = {}
    for doc in ("usc", "cfr"):
        mods, tops[doc] = outline_files(c, doc)
        modules += mods
    mods, tops["book"] = book_files(c)
    modules += mods
    u = Unit("Tax", ["Tax.Section11", *["Tax.Generated." + m for m in modules]])
    combined = {}
    for mode in ("usc", "cfr", "book"):
        combined[mode] = join(
            u, tops[mode], {"usc": "statute", "cfr": "regulations", "book": "citations"}[mode], mode
        )
    book, lo, hi, sums = combined["book"]
    u.lines += [
        f"theorem every_included_query {{q : Query}} (hq : {book}.containsQuery q) :",
        f"    classify ({book}.find q.key) = q.verdict :=",
        f"  ({book}_ok.sound hq).2.2.2",
        f"theorem all_outcomes : {book}.totals = {record(sums)} := {book}_ok.totals",
    ]
    u.lines += [
        f"theorem exact_lookup {{k : Key}} {{t : Target}} : t ∈ {book}.find k ↔ {book}.hasTarget k t :=",
        f"  {book}_ok.lookup_iff",
        f"theorem repeated_code_addresses : {book}.totals.duplicateStatute = {sums[5]} := by",
        "  rw [all_outcomes]",
        f"theorem repeated_regulation_addresses : {book}.totals.duplicateRegulation = {sums[6]} := by",
        "  rw [all_outcomes]",
    ]
    # This second input traverses the original-order ledger. Its ordinal bit set
    # must equal the union of every individual ID in the shuffled lookup pages.
    expected_mask = bytearray((len(c.references) + 8) // 8)
    for row in c.references:
        if row[8] == "indexed":
            i = row[0]
            expected_mask[i // 8] |= 1 << (i % 8)
    u.lines += [
        f'def selectedOrdinals : Nat := {hex(int.from_bytes(expected_mask,"little"))}',
        "set_option maxHeartbeats 0 in",
        f"theorem no_occurrence_lost_or_repeated : {book}.coverage = ⟨selectedOrdinals, true⟩ := by decide",
    ]
    case_key = "/us/usc/t26/s45X/d/4"
    witnesses = c.targets[case_key]
    assert len(witnesses) == 2 and all(m == 0 for m, _ in witnesses)
    u.lines += [
        "",
        "/-- Two distinct source rows occupy this one paragraph address. -/",
        f'theorem two_paragraphs_45X_d_4 : {book}.find (encodeKey "{case_key}") =',
        f"    {lean_list(record((m,0,i)) for m,i in witnesses)} := by decide",
        f'theorem ambiguous_45X_d_4 : classify ({book}.find (encodeKey "{case_key}")) = .multiple := by',
        "  rw [two_paragraphs_45X_d_4]",
        "  rfl",
        "",
        "#print axioms statute_ok",
        "#print axioms regulations_ok",
        "#print axioms citations_ok",
        "#print axioms every_included_query",
        "#print axioms exact_lookup",
        "#print axioms repeated_code_addresses",
        "#print axioms no_occurrence_lost_or_repeated",
        "#print axioms all_outcomes",
        "#print axioms two_paragraphs_45X_d_4",
        "#print axioms Tax.Section11.additive",
        "#print axioms Tax.Section11.rate",
        "#print axioms Tax.Section11.splitWithoutLoss",
        "#print axioms Tax.Section11.fractionalBound",
    ]
    u.finish(root=True)
    status = Counter((r[4], r[8]) for r in c.references)
    summary = {
        "sources": {
            "usc_url": CODE_URL,
            "usc_release": "Public Law 119-154, December 2, 2026",
            "cfr_url": CFR_URL,
            "cfr_graphics_url": CFR_URL.replace(".xml", "-graphics.zip"),
            "cfr_http_last_modified": "2026-12-08T22:21:00Z",
            "downloaded_utc": "2026-12-09",
            "sha256": SOURCE_HASH,
        },
        "raw_source": c.source_counts,
        "inventory_columns": [
            "nodes",
            "section_records",
            "marked_section_records",
            "numbered_statutory_subdivisions",
            "regulatory_P_blocks",
            "roots",
        ],
        "usc": combined["usc"][3],
        "cfr": combined["cfr"][3],
        "included_occurrences": sum(sums[:5]),
        "outcomes": dict(zip(OUTCOMES, sums[:5])),
        "duplicate_direct_addresses": {"usc": sums[5], "cfr": sums[6]},
        "occurrences_by_method": {
            m: {d: n for (t, d), n in sorted(status.items()) if t == m}
            for m in sorted({m for m, d in status})
        },
        "all_occurrences_in_ledger": len(c.references),
        "distinct_lookup_keys_queried": len(q),
        "duplicate_45X_d_4_source_records": [i for _, i in witnesses],
        "footnote_targets": len(c.footnotes),
        "proof_data_modules": len(modules),
    }
    (REPORT / "summary.json").write_text(json.dumps(summary, indent=2) + "\n")
    (GENERATED / "modules.json").write_text(json.dumps(modules) + "\n")
    # Keep incremental working directories reproducible if a new snapshot uses fewer partitions.
    used = {"Bounds", *modules}
    for f in GENERATED.glob("*.lean"):
        if f.stem not in used:
            f.unlink()
    return modules


if __name__ == "__main__":
    print(f"Generated {len(make())} proof data modules.")
