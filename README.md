# U.S. tax code in Lean

Lean 4 checked the structure of both federal Title 26 publications and the results of 97,020 citation lookups. The statutory snapshot is the Internal Revenue Code through Public Law 119-154, December 2, 2026. The regulatory snapshot is the GovInfo eCFR Title 26 XML file timestamped December 8, 2026. Each volume’s printed amendment date is recorded separately. The original XML and all 374 referenced regulatory graphics are included. [House release](https://uscode.house.gov/download.html) · [GovInfo regulatory release](https://www.govinfo.gov/bulkdata/ECFR/title-26)

The corpus proof covers numbering, parentage and citation targets. Separate models cover the § 11(b) corporate rate and specific retirement provisions in §§ 72 and 401. A formal interpretation of taxpayer liability across the entire Code remains open. The structural approach follows the Canadian reference project. [Canadian project](https://github.com/richardsondx/lean-canadian-law) · [Author’s corrections](https://github.com/richardsondx/lean-canadian-law/blob/main/CORRECTIONS.md)

## Retirement rules with conflicting outcomes

For a July 1959 birth and retirement in 2030, two clauses of § 401(a)(9)(C) give the ordinary first distribution deadline as April 1, 2033 and April 1, 2035. Treasury has proposed age 73 for this cohort. For a hypothetical loan on the first day of the 2025 Los Angeles wildfire incident, two definitions of the disaster-loan period produce ceilings of $50,000 and $100,000 under the stated assumptions. A third finding identifies the long-term-care inflation instruction that directs readers to a 10% formula for a $2,500 base amount. The study includes the formal statements, source passages, regulatory context and proposed corrections. [Proofs and sources](findings/README.md) · [Verification record](reports/retirement-proofs.json)

## One address, two paragraphs

Look up **26 U.S.C. § 45X(d)(4)** in this edition. One paragraph concerns sales of integrated components. The other restricts the credit in connection with prohibited foreign entities. The House editors flag the double numbering in a footnote. The theorem `two_paragraphs_45X_d_4` returns the two distinct statutory records at that exact address. [Read § 45X(d)(4) in the House edition](https://uscode.house.gov/us/usc/119-154/t26/s45X/)

## Coverage

| Measure | Result |
| --- | ---: |
| Code section records in the statutory outline | 2,162 |
| Code section records without a status marker | 1,900 |
| Code records marked repealed / renumbered / reserved / omitted | 241 / 17 / 2 / 2 |
| Numbered Code subdivisions, from subsection through subitem | 56,231 |
| All Code outline nodes, including its one unnumbered proviso | 58,933 |
| Regulatory volumes | 22 |
| Regulatory section records | 6,164 |
| Regulatory section headings containing “[Reserved]” | 145 |
| Regulatory section records covering a range | 35 |
| Regulatory outline nodes | 6,673 |
| Regulatory XML paragraph blocks within sections | 165,004 |
| Repeated direct Code addresses, counted once per address | 17 |
| Repeated direct regulatory addresses | 0 |

A section record can represent a range. For example, the House uses one record for a group of repealed sections. A scan for every XML element named “section” would add 115 sections embedded in quoted ancillary material. The statute has one root, and the regulatory file has one root for each of its 22 volume wrappers. The parser preserves all these records and keeps the status the publisher supplied. A regulatory paragraph block can also contain an example, quoted material or a table. The electronic file gives many paragraph designations in the prose.

Seventeen Code addresses repeat. Fourteen groups repeat a designation under the same actual parent and element type. A duplicated parent can cause its children's full addresses to repeat although each child has a different parent record. A repeated address can also involve a repealed chapter. The address count is kernel-checked, and the sibling count is independently recounted from XML. [Repeat addresses](reports/duplicate-addresses.csv) · [Same-parent groups](reports/duplicate-siblings.csv)

## Citation results

| Lookup result | Occurrences | Interpretation |
| --- | ---: | --- |
| One unmarked direct target | 94,015 | One addressable record or footnote anchor matched. |
| One marked direct target | 609 | The publisher tagged the record or marked the regulatory heading reserved. |
| Covered by a grouped record | 110 | A grouped repeal or reserved-range record supplies the address. |
| Multiple target records | 30 | More than one record supplies the address. |
| Absent from this index | 2,256 | No direct target or recognized range alias matched the candidate address. |
| **Total** | **97,020** | **21,600 distinct lookup keys** |

The source ledger holds 204,867 occurrences. It inventories every one of the 119,791 House USLM reference tags, eight embedded XHTML links and three GovInfo amendment links. There are 15,116 in-scope tagged lookups, including 344 footnote references. The other 81,904 lookups come from explicitly recognized citation patterns in prose. The ledger keeps all external and withheld occurrences identifiable. [Counts by method, context and outcome](reports/reference-counts.csv) · [Occurrence ledger](reports/references.csv.gz)

### Three misses you can trace to the text

The **2,256** misses are lookup occurrences involving **1,319** distinct candidate addresses. Repeated citations to the same missing address count each time. The following rows in the [occurrence ledger](reports/references.csv.gz) show why a lookup can miss.

| Occurrence | What the source actually says |
| ---: | --- |
| 168719 | **Historical citation.** The rollover rule in 26 CFR § 1.401(a)(31)-1 expressly refers readers to temporary § 1.401(a)(31)-1T as it appeared on April 1, 1995. The lookup searches the December 2026 snapshot. [GovInfo text, A-1(c)(2)](https://www.govinfo.gov/content/pkg/CFR-2024-title26-vol6/xhtml/CFR-2024-title26-vol6-sec1-401a31-1.html) |
| 4224 | **Parser mistake.** The sentence in § 26(b)(2)(V) puts “of section 409A” after two designations. The parser attached the first, (a)(1)(B)(i), to § 26. The intended § 409A(a)(1)(B)(i) exists in this edition. [Citing section](https://uscode.house.gov/us/usc/119-154/t26/s26/) · [Target section](https://uscode.house.gov/us/usc/119-154/t26/s409A/) |
| 4868 | **Drafting mistake.** Section 30C(f)(1)(A) refers to the requirements of subsection (a)(2). Subsection (a) has no numbered paragraphs. The House editors explicitly flag the missing (a)(2) in a footnote. [House text and footnote](https://uscode.house.gov/us/usc/119-154/t26/s30C/) |

The second designation in the § 26 sentence reveals a separate problem in the statute. Section 26(b)(2)(V) still cites § 409A(b)(4)(A). The House editors trace its redesignation as § 409A(b)(5)(A) to Public Law 109-280 in 2006. Row 4224 records the parser’s choice for the first designation. [House References in Text note](https://uscode.house.gov/us/usc/119-154/t26/s26/)

These are individually checked examples. An overall count of drafting errors would require adjudicating the remaining misses. [Independent prose spot-checks](audit/prose-spot-checks.csv)

### Two more results in the source text

| Occurrence | Kernel result | Source check |
| ---: | --- | --- |
| 42586 | One target | The inflation adjustment in § 401(a)(39)(B)(ii) locates a $2,500 base amount at (i)(II). That clause sets a 10% limit. The dollar amount appears in adjacent clause (i)(III), as the House footnote indicates. The proof establishes that the printed address exists. Reading the two clauses reveals the discrepancy. [§ 401(a)(39)](https://uscode.house.gov/us/usc/119-154/t26/s401/) |
| 122454 | Absent | Section 6043(d)(2) prints § 6652(1), using the numeral one. Subsection (l), lowercase L, expressly covers failure to file the § 6043(c) return and sets a $500 daily penalty capped at $100,000 per return, subject to the reasonable-cause exception. The House footnote identifies the letter as the likely intended citation. [§ 6043(d)](https://uscode.house.gov/us/usc/119-154/t26/s6043/) · [§ 6652(l)](https://uscode.house.gov/us/usc/119-154/t26/s6652/) |

### What enters a lookup

- The statutory address index uses the printed Title 26 identifiers, including every addressable level down to subitems. The hierarchy also preserves the unnumbered proviso in § 3231(d). Every statutory note ID beginning with `fn` is available for footnote lookups.
- The statute prose recognizer reads operative content, introductions and continuations. It extracts the first explicit section designator in a citation phrase and selected relative subdivision citations. It uses the owner’s actual ancestor chain, retains printed pinpoints, and withholds recognized external or indirectly qualified references.
- The regulatory prose recognizer reads specified paragraph and table elements. It recognizes explicit U.S. Code citations headed “26 U.S.C.” and regulatory section citations introduced by a section sign. A final regulatory paragraph suffix stays in the literal. The lookup establishes the regulatory **section** only. Parentheses inside a section number, as in § 1.401(a)(9)-1, remain part of the key.
- Direct keys preserve case. Three typographical hyphen variants map to the ASCII hyphen. Grouped records contribute aliases for explicit endpoints and for simple numeric or same-stem letter ranges. More complex ranges contribute only their printed endpoints.
- The closed index covers these two Title 26 sources and local statutory footnotes. Citations to other U.S. Code titles, public laws, the Statutes at Large and the Federal Register are inventoried when tagged. Untagged lists, indirect references and other prose can contain further citations. A match certifies membership for the chosen key. Determining the intended legal referent of free text requires interpretation.

## Proofs and source checks

The final module assembles certificates for all 65,606 outline nodes. Lean checks that every nonroot has a positive parent ordinal earlier in its own document and that each document's ordinals are contiguous. It computes the section and subdivision counts from those rows. For each citation, a separate target index holds its source record and status. The kernel checks the search tree, its disjoint key ranges, the record bounds and the lookup verdict. [Shared definitions and proofs](Tax/Kernel.lean) · [Snapshot theorems](Tax.lean)

`exact_lookup` proves that a search returns a record exactly when that record occurs under that key anywhere in the complete index. `no_occurrence_lost_or_repeated` checks the individual occurrence IDs against a second representation assembled in original ledger order. Every selected ID appears exactly once across all proof partitions. `all_outcomes` proves the totals above. The clean build records dependencies for the headline theorems, including the standard Lean logical principles used. [Build record](reports/kernel-run.json)

The XML parser, the selection of text patterns and the interpretation of legal prose sit outside the kernel. The independent reviewer compared both original XML files with the emitted outlines, tagged links and target records, decoded the generated Lean inputs, and checked a stratified sample of prose candidates. A second clean Lean build and false-claim tests are documented in the review. [Independent review](audit/REVIEW.md)

The § 11(b) example parses the complete operative sentence in the pinned source and imports its 21% rate into Lean. For any nonnegative taxable income expressed in cents, the model computes the unrounded amount in hundredths of a cent. Lean proves additivity and an exact decomposition into whole cents and a remainder. The input assumes § 11(a) already applies and taxable income has already been determined. [House text](https://uscode.house.gov/us/usc/119-154/t26/s11/) · [Rate proof](Tax/Section11.lean)

## Reproduce

Use Lean 4.19.0 and Python 3.10 or later. Full regeneration also needs the Python package `lxml`. All inputs are bundled so a replay can run offline once those tools are available. From this directory, run

```sh
python3 scripts/verify.py --jobs 6
```

The command verifies the source digests, regenerates the ledgers and proofs, compiles every module into a fresh temporary directory, rejects proof placeholders and checks the reported axiom dependencies. Supply `--lean /path/to/lean` for a standalone Lean executable. To replay the already-generated Lean files with Python's standard library, pass `--proof-only`. The independent checks use

```sh
python3 audit/inventory.py --check audit/source-inventory.json
python3 audit/concordance.py
python3 audit/proof_inputs.py
python3 audit/replay.py --jobs 5
```

The compact tables are ordinary UTF-8 CSV files compressed with gzip. In `outline.csv.gz`, the document and record number identify the row. The parent field points to an earlier row in the same document. Each reference row gives its owner, its physical XML opening line, the literal text, its candidate address, its disposition and the result. The target table identifies each supporting source record. [Outline](reports/outline.csv.gz) · [Targets](reports/targets.csv.gz) · [Source hashes and summary](reports/summary.json)
