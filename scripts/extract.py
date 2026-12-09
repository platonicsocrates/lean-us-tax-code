"""Project the two pinned publisher files. Run only through verify.py or from the project root."""
import csv
import gzip
import hashlib
import io
import json
import re
import zipfile
from array import array
from xml.parsers import expat
from collections import Counter, defaultdict
from contextlib import contextmanager
from pathlib import Path
from lxml import etree as ET

ROOT = Path(__file__).resolve().parents[1]
SOURCE = ROOT / "source"
REPORT = ROOT / "reports"
NS = "{http://xml.house.gov/schemas/uslm/1.0}"
HTML = "{http://www.w3.org/1999/xhtml}"
BASE = "/us/usc/t26"
DASH = str.maketrans({"–": "-", "‑": "-", "−": "-"})
STRUCT = "title subtitle chapter subchapter part subpart level section subsection paragraph subparagraph clause subclause item subitem proviso".split()
SUB = "subsection paragraph subparagraph clause subclause item subitem".split()
SKIP = {"note", "notes", "quotedContent", "sourceCredit", "toc"}
CODE_URL = "https://uscode.house.gov/download/releasepoints/us/pl/119/154/xml_usc26@119-154.zip"
CFR_URL = "https://www.govinfo.gov/bulkdata/ECFR/title-26/ECFR-title26.xml"
CODE_FILE = "usc26-119-154.zip"
SOURCE_HASH = {
    CODE_FILE: "c34378ca29f93817213ee7fcf550b09cdb74096da4ba3e059c6b7c5dce2da605",
    "usc26.xml": "6f352050ca855d7ff28ffafdb5da3a3c5b6242b563946324660c16d06b348acf",
    "ecfr26-graphics.zip": "bbef15baa5b1abf03beca8b44f678a7b6d5e619a9eb10cd16924cca85efe072f",
    "ecfr26.xml": "439478fa07d1dacde51679c7621167d6ca5ed5d8495f7f48fd021ddbc46ce616",
}
OUTCOMES = ["present", "marked", "grouped", "multiple", "absent"]


def digest(data):
    return hashlib.sha256(data).hexdigest()


def checked(name, data):
    if digest(data) != SOURCE_HASH[name]:
        raise ValueError(f"Wrong bytes for {name}. Expected {SOURCE_HASH[name]}.")
    return data


def inputs():
    archive = checked(CODE_FILE, (SOURCE / CODE_FILE).read_bytes())
    with zipfile.ZipFile(io.BytesIO(archive)) as z:
        statute = checked("usc26.xml", z.read("usc26.xml"))
    with gzip.open(SOURCE / "ecfr26.xml.gz", "rb") as f:
        regulations = checked("ecfr26.xml", f.read())
    parser = ET.XMLParser(
        resolve_entities=False, no_network=True, remove_comments=True, huge_tree=True
    )

    def parse_with_lines(raw):
        # libxml2 can report a descendant line or 65535 for elements beyond
        # the 16-bit line field. Expat counts physical opening lines exactly.
        lines = array("I")
        events = expat.ParserCreate()
        events.StartElementHandler = lambda name, attrs: lines.append(events.CurrentLineNumber)
        events.Parse(raw, True)
        return ET.fromstring(raw, parser), lines

    return parse_with_lines(statute), parse_with_lines(regulations)


def clean(s):
    return " ".join(s.split())


def text(e):
    return clean("".join(e.itertext())) if e is not None else ""


def canonical(key):
    return key.translate(DASH)


def cfr_key(number):
    return "cfr26/" + canonical(number)


def label_value(e):
    n = e.find(NS + "num")
    return (n.get("value") or text(n)) if n is not None else ""


def interval(a, b):
    """Only expand simple common-stem numeric or single-letter ranges.
    More complex ranges contribute just their two printed endpoints."""
    ma, mb = re.fullmatch(r"(.*?)([0-9]+)", a), re.fullmatch(r"(.*?)([0-9]+)", b)
    if ma and mb and ma[1] == mb[1] and str(int(ma[2])) == ma[2] and str(int(mb[2])) == mb[2]:
        low, high = int(ma[2]), int(mb[2])
        if 0 <= high - low <= 1000:
            return [ma[1] + str(x) for x in range(low, high + 1)]
    ma, mb = re.fullmatch(r"(.*?)([A-Z]?)", a), re.fullmatch(r"(.*?)([A-Z])", b)
    if ma and mb and ma[1] == mb[1]:
        lo, hi = (ord(ma[2]) if ma[2] else 64), ord(mb[2])
        if lo <= hi:
            return [ma[1] + ("" if x == 64 else chr(x)) for x in range(lo, hi + 1)]
    return [a, b]


def code_aliases(key):
    if " " in key:
        return key.split()
    if "..." in key:
        first, last = key.removeprefix(BASE + "/s").split("...")
        return [BASE + "/s" + v for v in interval(first, last)]
    return []


def cfr_aliases(number):
    # The second identifier starts with the same CFR part number and a dot.
    part = number.split(".")[0]
    pair = re.fullmatch(r"(.+?)(?:—|--|-)(%s\..+)" % re.escape(part), number)
    if pair:
        return [cfr_key(v) for v in interval(*pair.groups())]
    return []


@contextmanager
def compressed_csv(path, headers):
    with path.open("wb") as binary, gzip.GzipFile(
        filename="", mode="wb", mtime=0, fileobj=binary
    ) as gz, io.TextIOWrapper(gz, encoding="utf-8", newline="") as utf:
        w = csv.writer(utf, lineterminator="\n")
        w.writerow(headers)
        yield w


def write_csv(name, headers, rows):
    with (REPORT / name).open("w", newline="", encoding="utf-8") as f:
        w = csv.writer(f, lineterminator="\n")
        w.writerow(headers)
        w.writerows(rows)


# Each expression captures the first explicit designator. Lookahead prevents
# recognising a single digit from a longer or differently punctuated number.
STAT_NUM = r"[0-9]+[A-Za-z]*(?:[-–][0-9A-Za-z]+)*"
PIN = r"(?:\([A-Za-z0-9]+\))*"
SEC_RE = re.compile(r"\b(?i:sections?)\s+(" + STAT_NUM + r")(" + PIN + r")(?![\w(–-]|\.\d)")
REL_RE = re.compile(
    r"\b(?i:(subsections?|subparagraphs?|paragraphs?|subclauses?|clauses?|subitems?|items?))\s+(\([A-Za-z0-9]+\)"
    + PIN
    + r")(?![\w(])"
)
USC_RE = re.compile(
    r"\b26\s+U\.?\s*S\.?\s*C\.?\s*§*\s*(" + STAT_NUM + r")(" + PIN + r")(?![\w(–-]|\.\d)", re.I
)
# Parentheses preceding a hyphen can form part of the regulation's SECTION
# number, e.g. 1.401(a)(9)-1. A final parenthesised suffix is a pinpoint.
REG_ID = r"[0-9]+\.[0-9]+[A-Za-z]*(?:(?:\([A-Za-z0-9]+\))*[-–][A-Za-z0-9]+)*"
REG_RE = re.compile(r"§{1,2}\s*(" + REG_ID + r")(" + PIN + r")(?![\w(–-]|\.\d)")
FOREIGN = re.compile(
    r"^\s+of\s+(?:title\s+(?!26\b)\d|(?:the\s+)?(?:[\w’\'-]+\s+){0,10}(?:Act|Constitution|Treaty)\b)",
    re.I,
)
# Ignore any intervening enumerated siblings when examining the qualifier.
LIST_SEP = r"(?:\s*,\s*(?:(?:and|or)\s+)?|\s+(?:and|or|through|to)\s+)"
SEC_LIST = re.compile(r"(?:" + LIST_SEP + STAT_NUM + PIN + r")*", re.I)
REL_LIST = re.compile(r"(?:" + LIST_SEP + r"\([A-Za-z0-9]+\)" + PIN + r")*", re.I)
OTHER_TITLE = re.compile(r"^\s+of\s+(?:(?:such|that)\s+title\b|(?:the\s+)?[A-Z]{2,}\b)")
QUAL_REL = re.compile(r"^\s+(?:of|under)\s+(?!this\b)", re.I)


def parts(pins):
    return "".join("/" + x for x in re.findall(r"\(([A-Za-z0-9]+)\)", pins))


def flat_without_links(e):
    # A boundary marker prevents a regex from swallowing an already linked
    # designator and the parser from joining text on opposite sides of a note.
    buf = [e.text or ""]
    for child in e:
        tag = ET.QName(child).localname
        buf.append(" | " if tag in SKIP | {"a", "ref"} else flat_without_links(child))
        buf.append(child.tail or "")
    return "".join(buf)


def outcome(targets):
    if not targets:
        return "absent"
    if len(targets) > 1:
        return "multiple"
    return ["present", "marked", "grouped"][targets[0][0]]


class Corpus:
    def __init__(self):
        self.nodes = {"usc": [], "cfr": []}
        self.targets = defaultdict(list)
        self.references = []
        self.siblings = defaultdict(list)
        self.source_counts = {}
        self.footnotes = []
        self.target_origin = {}
        self.volume_dates = []

    def add_node(self, doc, line, parent, kind, tag, key, label, heading, status, ps=0):
        row = (len(self.nodes[doc]) + 1, parent, kind, ps, tag, key, label, heading, status, line)
        self.nodes[doc].append(row)
        return row[0]

    def target(self, key, mark, record, doc):
        key = canonical(key)
        self.targets[key].append((mark, record))
        self.target_origin[key] = doc

    def ref(self, doc, owner, line, method, context, literal, target=None, disposition="indexed"):
        self.references.append(
            (
                len(self.references) + 1,
                doc,
                owner,
                line,
                method,
                context,
                clean(literal),
                canonical(target) if target is not None else "",
                disposition,
            )
        )

    def read_code(self, root, lines):
        ancestors, owners = {}, {}
        blocked = set()
        sections = Counter()
        rate_nodes = root.xpath('//*[@identifier="/us/usc/t26/s11/b"]')
        if len(rate_nodes) != 1:
            raise ValueError("Section 11(b) needs one distinct source row.")
        clause = text(rate_nodes[0].find(NS + "content"))
        match = re.fullmatch(
            r"The amount of the tax imposed by subsection \(a\) shall be ([0-9]+) percent of taxable income\.",
            clause,
        )
        if not match:
            raise ValueError("Section 11(b) changed; review its mathematical specification.")
        self.source_counts["section_11b"] = {"text": clause, "percent": int(match[1])}
        title = root.find(NS + "main/" + NS + "title")
        assert title is not None and title.get("identifier") == BASE
        self.source_counts["usc_tag_ref"] = sum(1 for _ in root.iter(NS + "ref"))
        self.source_counts["usc_xhtml_a"] = sum(1 for _ in root.iter(HTML + "a"))
        in_title = False
        for e, line in zip(root.iter(), lines, strict=True):
            if e is title:
                in_title = True
            if not in_title:
                continue
            parent = e.getparent()
            owner = owners.get(parent, 0)
            tag = ET.QName(e).localname
            is_blocked = tag in SKIP or parent in blocked
            if is_blocked:
                blocked.add(e)
            if e.tag.startswith(NS) and tag in STRUCT and not is_blocked:
                key = e.get("identifier", "")
                status = e.get("status", "")
                num = label_value(e)
                k = (
                    0
                    if tag == "title"
                    else (2 if status else 1)
                    if tag == "section"
                    else 3
                    if tag in SUB
                    else 5
                    if tag == "proviso"
                    else 4
                )
                n = self.add_node(
                    "usc", line, owner, k, tag, key, num, text(e.find(NS + "heading")), status
                )
                ancestors[n] = {**ancestors.get(owner, {}), tag: n}
                if key:
                    self.target(key, int(bool(status)), n, "usc")
                if tag == "section":
                    sections[status or "unmarked"] += 1
                    for alias in set(code_aliases(key)):
                        self.target(alias, 2, n, "usc")
                if num:
                    self.siblings[("usc", owner, tag, num)].append(n)
                owner = n
            owners[e] = owner
            if e.get("id", "").startswith("fn") and tag == "note":
                n = len(self.footnotes) + 1
                self.footnotes.append((n, owner, e.get("id"), line))
                self.target("#" + e.get("id"), 0, n, "usc-note")
            if e.tag in {NS + "ref", HTML + "a"}:
                lineage = {ET.QName(a).localname for a in e.iterancestors()}
                zone = next(
                    (
                        z
                        for z in ("note", "notes", "sourceCredit", "toc", "quotedContent")
                        if z in lineage
                    ),
                    "body",
                )
                m = "uslm.ref" if e.tag == NS + "ref" else "xhtml.a"
                href, idref = e.get("href"), e.get("idref")
                if href == BASE or (href and href.startswith(BASE + "/")):
                    self.ref("usc", owner, line, m, zone, text(e), href)
                elif idref:
                    self.ref("usc", owner, line, "uslm.idref", zone, text(e), "#" + idref)
                else:
                    self.ref(
                        "usc",
                        owner,
                        line,
                        m,
                        zone,
                        text(e),
                        href,
                        "external" if href else "no-target",
                    )
            if e.tag in {NS + "content", NS + "chapeau", NS + "continuation"} and not is_blocked:
                chain = ancestors.get(owner, {})
                if "section" not in chain:
                    continue
                s = clean(flat_without_links(e))
                for m in SEC_RE.finditer(s):
                    end = SEC_LIST.match(s, m.end()).end()
                    after = s[end:]
                    external = bool(FOREIGN.match(after) or OTHER_TITLE.match(after))
                    self.ref(
                        "usc",
                        owner,
                        line,
                        "prose.usc.section",
                        "body",
                        m[0],
                        BASE + "/s" + m[1] + parts(m[2]),
                        "explicit-other-law" if external else "indexed",
                    )
                for m in REL_RE.finditer(s):
                    noun = m[1].lower().removesuffix("s")
                    level = SUB.index(noun)
                    anchors = list(reversed(SUB[:level])) + ["section"]
                    nearest = next((chain[a] for a in anchors if a in chain), None)
                    if not nearest:
                        continue
                    key = self.nodes["usc"][nearest - 1][5] + parts(m[2])
                    self.ref(
                        "usc",
                        owner,
                        line,
                        "prose.usc.relative",
                        "body",
                        m[0],
                        key,
                        "qualified-relative"
                        if QUAL_REL.match(s[REL_LIST.match(s, m.end()).end() :])
                        else "indexed",
                    )
        self.source_counts["usc_sections_by_xml_status"] = dict(sorted(sections.items()))
        self.source_counts["usc_all_section_elements"] = sum(1 for _ in root.iter(NS + "section"))

    def read_cfr(self, root, lines):
        owners = {}
        for vol in root.iter("ECFRBRWS"):
            self.volume_dates.append((vol.find("DIV1").get("N"), text(vol.find("AMDDATE"))))
        for e, line in zip(root.iter(), lines, strict=True):
            tag = ET.QName(e).localname
            parent = owners.get(e.getparent(), 0)
            owner = parent
            if re.fullmatch(r"DIV\d+", tag):
                typ, node, num = (e.attrib[k] for k in ("TYPE", "NODE", "N"))
                head = text(e.find("HEAD"))
                section = typ == "SECTION"
                reserved = section and "[reserved]" in head.lower()
                ps = sum(1 for _ in e.iter("P")) if section else 0
                kind = (8 if reserved else 7) if section else 6 if typ == "TITLE" else 9
                owner = self.add_node(
                    "cfr",
                    line,
                    parent,
                    kind,
                    typ,
                    node,
                    num,
                    head,
                    "reserved" if reserved else "",
                    ps,
                )
                self.target("ecfr-node/" + node, 0, owner, "cfr")
                if section:
                    number = num.lstrip("§").strip()
                    self.target(cfr_key(number), int(reserved), owner, "cfr")
                    if num.startswith("§§"):
                        aliases = cfr_aliases(number)
                        if not aliases:
                            raise ValueError(f"Unparsed grouped CFR section {num}")
                        for alias in set(aliases):
                            self.target(alias, 2, owner, "cfr")
                    self.siblings[("cfr", parent, typ, num)].append(owner)
            owners[e] = owner
            if tag == "XREF":
                self.ref(
                    "cfr",
                    owner,
                    line,
                    "ecfr.xref",
                    "amendment",
                    text(e),
                    "FR:" + e.get("ID", "") + "/" + e.get("REFID", ""),
                    "external",
                )
            if tag not in {"P", "PSPACE", "FP", "FP-1", "FP-2", "TD", "TH"}:
                continue
            # Process the inner block only when a bulk-data table cell wraps P.
            if any(
                a.tag in {"P", "PSPACE", "FP", "FP-1", "FP-2", "TD", "TH"}
                for a in e.iterancestors()
            ):
                continue
            s = text(e)
            if not s:
                continue
            zone = (
                "authority"
                if any(a.tag in {"AUTH", "SECAUTH", "PARAUTH"} for a in e.iterancestors())
                else "text"
            )
            for m in USC_RE.finditer(s):
                self.ref(
                    "cfr",
                    owner,
                    line,
                    "prose.cfr.usc",
                    zone,
                    m[0],
                    BASE + "/s" + m[1] + parts(m[2]),
                )
            for m in REG_RE.finditer(s):
                other = re.search(
                    r"(\d+)\s+C\.?\s*F\.?\s*R\.?\s*$", s[max(0, m.start() - 25) : m.start()], re.I
                )
                self.ref(
                    "cfr",
                    owner,
                    line,
                    "prose.cfr.section",
                    zone,
                    m[0],
                    cfr_key(m[1]),
                    "explicit-other-title" if other and other[1] != "26" else "indexed",
                )
        self.source_counts["cfr_external_amendment_tags"] = sum(1 for _ in root.iter("XREF"))
        image_files = Counter(e.attrib["src"].removeprefix("/graphics/") for e in root.iter("img"))
        graphics = checked("ecfr26-graphics.zip", (SOURCE / "ecfr26-graphics.zip").read_bytes())
        with zipfile.ZipFile(io.BytesIO(graphics)) as archive:
            if archive.testzip() or Counter(archive.namelist()) != image_files:
                raise ValueError("The figures in the regulatory XML and companion archive differ.")
        self.source_counts["cfr_image_elements"] = sum(image_files.values())
        self.source_counts["matching_graphics_archive_members"] = len(image_files)
        self.source_counts["cfr_volume_amendment_labels"] = self.volume_dates

    def export(self):
        REPORT.mkdir(exist_ok=True)
        with compressed_csv(
            REPORT / "outline.csv.gz",
            [
                "document",
                "record",
                "parent",
                "kind_code",
                "p_blocks",
                "xml_kind",
                "publisher_identifier",
                "designation",
                "heading",
                "source_status",
                "xml_line",
            ],
        ) as w:
            for doc, rows in self.nodes.items():
                w.writerows((doc, *r) for r in rows)
        with compressed_csv(
            REPORT / "targets.csv.gz", ["key", "match_kind", "document", "record"]
        ) as w:
            for key, rs in sorted(self.targets.items()):
                w.writerows(
                    (key, ["direct", "marked", "range"][mark], self.target_origin[key], i)
                    for mark, i in rs
                )
        write_csv("footnotes.csv", ["note_record", "owner", "xml_id", "xml_line"], self.footnotes)
        breakdown = Counter()
        queries = Counter()
        with compressed_csv(
            REPORT / "references.csv.gz",
            [
                "occurrence",
                "document",
                "owner",
                "xml_line",
                "method",
                "context",
                "literal",
                "lookup_key",
                "disposition",
                "result",
            ],
        ) as w:
            for r in self.references:
                result = outcome(self.targets.get(r[7], [])) if r[8] == "indexed" else "unchecked"
                breakdown[(r[4], r[5], r[8], result)] += 1
                if r[8] == "indexed":
                    queries[(r[7], result)] += 1
                w.writerow((*r, result))
        write_csv(
            "reference-counts.csv",
            ["method", "context", "disposition", "result", "occurrences"],
            [(*k, n) for k, n in sorted(breakdown.items())],
        )
        write_csv(
            "duplicate-addresses.csv",
            [
                "address",
                "document",
                "record",
                "xml_line",
                "designation",
                "heading",
                "source_status",
            ],
            [
                (key, doc, i, rows[i - 1][9], rows[i - 1][6], rows[i - 1][7], rows[i - 1][8])
                for doc, rows in self.nodes.items()
                for key, rs in sorted(self.targets.items())
                if self.target_origin[key] == doc and len([r for r in rs if r[0] != 2]) > 1
                for mark, i in rs
                if mark != 2
            ],
        )
        write_csv(
            "duplicate-siblings.csv",
            [
                "document",
                "parent",
                "xml_kind",
                "designation",
                "record",
                "address",
                "heading",
                "xml_line",
            ],
            [
                (
                    doc,
                    p,
                    tag,
                    num,
                    i,
                    self.nodes[doc][i - 1][5],
                    self.nodes[doc][i - 1][7],
                    self.nodes[doc][i - 1][9],
                )
                for (doc, p, tag, num), ids in self.siblings.items()
                if len(ids) > 1
                for i in ids
            ],
        )
        return queries


def read_corpus():
    statute, regulations = inputs()
    model = Corpus()
    model.read_code(*statute)
    model.read_cfr(*regulations)
    return model
