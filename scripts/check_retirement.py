#!/usr/bin/env python3
"""Bind the retirement proofs to the pinned statute and replay them in an empty Lean directory."""
import argparse
import hashlib
import json
import os
from pathlib import Path
import re
import shutil
import subprocess
import tempfile
import xml.etree.ElementTree as ET
from zipfile import ZipFile

ROOT = Path(__file__).resolve().parents[1]
FINDINGS = ROOT / "findings"
NS = "{http://xml.house.gov/schemas/uslm/1.0}"
MODULES = ("RetirementTerms", "PublishedRetirement", "RetirementConflicts")
HEADLINES = (
    "age_overlap_iff", "no_single_applicable_age", "first_distribution_years",
    "disputed_loan_days", "from_applicable_date_both_agree", "wildfire_first_day",
    "wildfire_loan_caps", "wildfire_75000_loan", "indexed_clause_contents",
)


def operative_text(element):
    """Preserve statutory inline markup and omit only the publisher's footnote apparatus."""
    out = [element.text or ""]
    for child in element:
        if child.tag != NS + "note" and child.get("class") != "footnoteRef":
            out.append(operative_text(child))
        out.append(child.tail or "")
    return "".join(out)


def published_inputs():
    archive = ROOT / "source/usc26-119-154.zip"
    with ZipFile(archive) as z:
        xml = z.read("usc26.xml")
    source_hash = hashlib.sha256(xml).hexdigest()
    expected = json.loads((ROOT / "reports/summary.json").read_text())["sources"]["sha256"]
    if source_hash != expected["usc26.xml"]:
        raise ValueError("Unexpected Title 26 source digest")
    root = ET.fromstring(xml)
    passages = {}

    def passage(key, tag="content"):
        nodes = root.findall('.//*[@identifier="/us/usc/t26/' + key + '"]')
        if len(nodes) != 1 or len(nodes[0].findall(NS + tag)) != 1:
            raise ValueError("Missing or ambiguous statutory source: " + key)
        wording = " ".join(operative_text(nodes[0].find(NS + tag)).split())
        passages[key + "/" + tag] = wording
        return wording

    def match(key, pattern, tag="content"):
        actual = passage(key, tag)
        result = re.fullmatch(pattern, actual)
        if not result:
            raise ValueError(f"Unrecognized language at {key}: {actual}")
        return result.groups()

    def require(key, wording, tag="content"):
        match(key, re.escape(wording), tag)

    age = "s401/a/9/C/"
    a1, y1, a2, y2, r1 = match(
        age + "v/I", r"In the case of an individual who attains age (\d+) after December 31, (\d+), "
        r"and age (\d+) before January 1, (\d+), the applicable age is (\d+)\.")
    a3, y3, r2 = match(
        age + "v/II", r"In the case of an individual who attains age (\d+) after December 31, (\d+), "
        r"the applicable age is (\d+)\.")
    require(age + "i", "The term “required beginning date” means April 1 of the calendar year following the later of—", "chapeau")
    require(age + "i/I", "the calendar year in which the employee attains the applicable age, or")
    require(age + "i/II", "the calendar year in which the employee retires.")

    loan = "s72/p/6/"
    require(loan + "A", "In the case of any loan from a qualified employer plan to a qualified individual made during the applicable period—", "chapeau")
    require(loan + "C/i/I", "whose principal place of abode at any time during the incident period of any qualified disaster is located in the qualified disaster area with respect to such qualified disaster, and")
    require(loan + "C/i/II", "who has sustained an economic loss by reason of such qualified disaster.")
    require(loan + "C/ii", "The applicable period with respect to any disaster is the period—", "chapeau")
    require(loan + "C/ii/I", "beginning on the applicable date with respect to such disaster, and")
    (local_days,) = match(loan + "C/ii/II", r"ending on the date that is (\d+) days after such applicable date\.")
    require(loan + "C/iii/I", "the terms “applicable date”, “qualified disaster”, “qualified disaster area”, and “incident period” have the meaning given such terms under subsection (t)(11), and")
    require(loan + "C/iii/II", "the term “applicable period” has the meaning given such term under subsection (t)(8).")
    (imported_days,) = match(
        "s72/t/8/F/iii", r"For purposes of this subparagraph, the term “applicable period” means, in the case of a principal residence "
        r"in a qualified disaster area with respect to any qualified disaster, the period beginning on the first day of the incident "
        r"period of such qualified disaster and ending on the date which is (\d+) days after the applicable date with respect to such disaster\.")
    date_key = "s72/t/11/F/iii"
    require(date_key, "The term “applicable date” means the latest of—", "chapeau")
    require(date_key + "/I", "the date of the enactment of this paragraph,")
    require(date_key + "/II", "the first day of the incident period with respect to the qualified disaster, or")
    require(date_key + "/III", "the date of the disaster declaration with respect to the qualified disaster.")

    ordinary = "s72/p/2/A"
    require(ordinary, "Paragraph (1) shall not apply to any loan to the extent that such loan (when added to the outstanding balance of all other loans from such plan whether made on, before, or after August 13, 1982), does not exceed the lesser of—", "chapeau")
    (base,) = match(ordinary + "/i", r"\$([\d,]+), reduced by the excess \(if any\) of—", "chapeau")
    require(ordinary + "/i/I", "the highest outstanding balance of loans from the plan during the 1-year period ending on the day before the date on which such loan was made, over")
    require(ordinary + "/i/II", "the outstanding balance of loans from the plan on the date on which such loan was made, or")
    require(ordinary, "For purposes of clause (ii), the present value of the nonforfeitable accrued benefit shall be determined without regard to any accumulated deductible employee contributions (as defined in subsection (o)(5)(B)).", "continuation")
    (floor,) = match(ordinary + "/ii", r"the greater of \(I\) one-half of the present value of the nonforfeitable accrued benefit of the employee under the plan, or \(II\) \$([\d,]+)\.")
    raised, replaced = match(loan + "A/i", r"clause \(i\) of paragraph \(2\)\(A\) shall be applied by substituting “\$([\d,]+)” for “\$([\d,]+)”, and")
    if replaced != base:
        raise ValueError("Disaster loan substitution no longer names the ordinary ceiling")
    require(loan + "A/ii", "clause (ii) of such paragraph shall be applied by substituting “the present value of the nonforfeitable accrued benefit of the employee under the plan” for “one-half of the present value of the nonforfeitable accrued benefit of the employee under the plan”.")

    care = "s401/a/39/B/"
    (percent,) = match(care + "i/II", r"An amount equal to (\d+) percent of the present value of the nonforfeitable accrued benefit of the employee under the plan\.")
    (fixed,) = match(care + "i/III", r"\$([\d,]+)\.")
    amount, clause = match(
        care + "ii", r"In the case of taxable years beginning after December 31, 2024, the \$([\d,]+) amount in clause \(i\)\(([IVX]+)\) shall be increased by an amount equal to—", "chapeau")
    lines = [
        "import RetirementTerms", "", "-- Generated by scripts/check_retirement.py from the pinned House XML.",
        "namespace Tax.Retirement.Published", "",
        f"def ageClauseI : AgeRule := ⟨{a1}, {y1}, some ({a2}, {y2}), {r1}⟩",
        f"def ageClauseII : AgeRule := ⟨{a3}, {y3}, none, {r2}⟩", "",
        f"def localWindow : LoanWindow := ⟨.applicable, {local_days}⟩",
        f"def incorporatedWindow : LoanWindow := ⟨.incident, {imported_days}⟩",
        f"def loanLimits : LoanLimits := ⟨{base.replace(',', '')}, {raised.replace(',', '')}, {floor.replace(',', '')}⟩", "",
        "def careLimits : List (String × LimitTerm) :=",
        f'  [("II", .percentOfBenefit {percent}), ("III", .dollars {fixed.replace(",", "")})]',
        f'def indexedClause : String := "{clause}"', f'def indexedBase : Nat := {amount.replace(",", "")}',
        "", "end Tax.Retirement.Published", "",
    ]
    return "\n".join(lines), passages, source_hash


def verify(lean):
    generated, passages, source_hash = published_inputs()
    if generated != (FINDINGS / "PublishedRetirement.lean").read_text():
        raise ValueError("The checked-in Lean inputs disagree with the pinned source")
    exe = shutil.which(str(lean))
    if not exe:
        raise RuntimeError("Lean 4.19.0 is required")
    version = subprocess.check_output([exe, "--version"], text=True).strip()
    if "version 4.19.0," not in version:
        raise ValueError("Unexpected Lean version: " + version)
    with tempfile.TemporaryDirectory(prefix="retirement-proof-") as directory:
        work = Path(directory)
        env = {**os.environ, "LEAN_PATH": str(work)}
        sources = {}
        for mod in MODULES:
            filename = mod + ".lean"
            src = (FINDINGS / filename).read_bytes()
            if re.search(rb"\b(sorry|admit|axiom|native_decide|ofReduceBool|run_tac|unsafe|implemented_by|extern)\b", src):
                raise ValueError("Forbidden proof shortcut in " + filename)
            sources[filename] = hashlib.sha256(src).hexdigest()
            (work / filename).write_bytes(src)
            cmd = [exe, "--trust=0", "-DwarningAsError=true", "-j1", "-o", mod + ".olean", filename]
            result = subprocess.run(cmd, cwd=work, env=env, capture_output=True, text=True, check=False)
            if result.returncode or not (work / (mod + ".olean")).is_file():
                raise RuntimeError(result.stdout + result.stderr)
        reports = result.stdout.strip().splitlines()
        if len(reports) != len(HEADLINES):
            raise ValueError("Unexpected theorem dependency report")
        for name, line in zip(HEADLINES, reports):
            prefix = "'Tax.Retirement." + name + "' "
            if not line.startswith(prefix):
                raise ValueError("Missing theorem dependency report for " + name)
            detail = line[len(prefix):]
            if detail != "does not depend on any axioms":
                found = re.fullmatch(r"depends on axioms: \[(.+)\]", detail)
                if not found or set(found[1].split(", ")) - {"propext", "Quot.sound", "Classical.choice"}:
                    raise ValueError("Unexpected proof dependency: " + line)
        controls = {
            "only_the_earlier_age_clause_applies": "¬ ageClauseII.applies 1959",
            "the_two_loan_windows_agree_on_january_7": "localWindow.contains losAngeles 740 ↔ incorporatedWindow.contains losAngeles 740",
            "the_printed_clause_contains_the_indexed_dollar_base": "careLimits.lookup indexedClause = some (.dollars indexedBase)",
        }
        for name, claim in controls.items():
            test = work / (name + ".lean")
            test.write_text("import RetirementConflicts\nopen Tax.Retirement Tax.Retirement.Published\nexample : " + claim + " := by decide\n")
            result = subprocess.run([exe, "--trust=0", "-DwarningAsError=true", test.name], cwd=work, env=env, capture_output=True, text=True)
            if result.returncode == 0 or "false" not in result.stdout or "decide" not in result.stdout:
                raise ValueError("Negative control did not fail as a false proposition: " + name + "\n" + result.stdout)
    return {"lean_version": version, "trust": 0, "source_xml_sha256": source_hash,
            "source_passages": sorted(passages), "module_sha256": sources, "theorems": reports,
            "rejected_false_claims": list(controls)}


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--lean", default="lean")
    parser.add_argument("--record", type=Path)
    parser.add_argument("--regenerate-inputs", action="store_true")
    args = parser.parse_args()
    if args.regenerate_inputs:
        (FINDINGS / "PublishedRetirement.lean").write_text(published_inputs()[0])
    record = verify(args.lean)
    if args.record:
        args.record.write_text(json.dumps(record, indent=2) + "\n")
    print(f"Verified {len(record['theorems'])} theorems using {len(record['source_passages'])} statutory passages; "
          f"Lean rejected {len(record['rejected_false_claims'])} false controls.")
