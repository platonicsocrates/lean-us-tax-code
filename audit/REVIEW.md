# Independent review of the Title 26 verification

**Verdict — pass for the stated structural, finite-lookup and § 11(b) arithmetic claims.** I independently matched the source data to the Lean inputs and rebuilt every proof. A complete formal specification of taxpayer liability across all statutes and regulations remains an open project.

The independent reviewer downloaded the House archive and GovInfo XML again on December 9, 2026. Both downloads matched the bundled snapshots byte for byte after removing transport compression. GovInfo returned a last-modified time of December 8 at 22:21 UTC. The House XML identifies the release as Online@119-154. [House archive](https://uscode.house.gov/download/releasepoints/us/pl/119/154/xml_usc26@119-154.zip) · [GovInfo Title 26](https://www.govinfo.gov/bulkdata/ECFR/title-26)

## Independent recount

A separate Python program parses the publisher files directly. Its inputs are the original documents. The count includes every identified element in the statutory title's structural tree and every regulation section element. The House document wrapper shares a URI with the title itself and is counted once for this model.

| Source measure | Result |
| --- | ---: |
| U.S. Code section records with publisher identifiers | 2,162 |
| Section records with no status marker | 1,900 |
| Repealed / renumbered / reserved / omitted records | 241 / 17 / 2 / 2 |
| Numbered units from subsection through subitem | 56,231 |
| Distinct raw statutory identifiers / structural records | 58,914 / 58,932 |
| Repeated statutory identifier strings / repeated groups under the same actual parent, kind and number | 17 / 14 |
| Regulatory volumes / section records | 22 / 6,164 |
| Distinct regulatory section labels / section headings containing “[Reserved]” | 6,164 / 145 |
| Distinct regulatory division NODE values / division records | 6,673 / 6,673 |

The House XML contains 115 additional section-shaped elements in ancillary material, 45 grouped repeal records, and one unnumbered proviso in § 3231(d). GovInfo has 35 section labels covering ranges, all with reserved headings. Determining which provisions apply to a taxpayer also requires rules for effective dates, eligibility and exceptions. [House release](https://uscode.house.gov/download.html) · [GovInfo bulk data](https://www.govinfo.gov/bulkdata/ECFR/title-26)

The two statutory paragraphs labeled § 45X(d)(4) address the sale of integrated components and restrictions involving prohibited foreign entities. The independent reviewer read both paragraphs and the House editorial footnote in the pinned XML, and verified the footnote in the dated HTML. [26 U.S.C. § 45X](https://uscode.house.gov/us/usc/119-154/t26/s45X/)

## Link scope

The statutory snapshot contains 119,791 USLM ref tags and eight links in embedded XHTML tables. Of the 14,767 USLM ref links explicitly targeting this title, 11,774 occur in notes or footnotes, 2,987 in tables of contents, and six in the remaining body. The embedded XHTML adds another five same-title links. All 344 USLM IDREF footnote links have exactly one XML id target. The government markup routinely prints substantive citations in plain text, including the citation to § 7703 in § 1(a)(1).

A literal comparison of the 14,772 combined same-title link occurrences with raw identifiers finds 14,432 unique matches, two multiple matches, and 338 misses. This is a narrowly defined baseline. Grouped repeals and historical notes explain some misses. These are evidence about markup, and the counts alone cannot establish how many legislative drafting errors exist. A broader resolver can validly report a different number by expanding grouped designations.

The eCFR XML includes three XREF elements, each pointing to a Federal Register amendment notice. Paragraph labels and most substantive citations appear in text. The snapshot also has 374 image elements. Each path maps to one GIF in the accompanying GovInfo archive. I checked every filename and ZIP member checksum. An image may contain a formula or table. The check covers the file relationship, while interpreting the visual content remains outside the formal model.

## Reproduction

Run the following commands with Python 3.10 or later from the project directory.

```sh
python3 audit/inventory.py --check audit/source-inventory.json
python3 audit/inventory.py
```

The JSON preserves full SHA-256 hashes, all repeated identifiers, the two source headings at § 45X(d)(4), membership results split by location and tag, and the regulatory file's complete XREF list.

## Source-to-proof checks

The second implementation used Python’s standard-library XML tree parser and a separate Expat event pass for physical opening-tag lines. It compared source ordinals, actual parents, publisher identifiers, status, headings, designators, paragraph counts and line locations for **all 65,606 structural rows**. It independently expanded the specified classes of printed ranges and compared all **72,408 index entries**, including their status and target record number. Every row of both duplicate registers matched, including groups where children of different parent records inherited their parent’s duplicate address.

All 119,802 publisher-tagged occurrences matched the source in order. For each, the second implementation checked the literal citation, location, owner, key and assigned scope. The 85,065 prose candidate rows were compared with the literal wording in their recorded source blocks. A separate lookup recomputed all 204,867 ledger outcomes, including the rows explicitly outside the index. This establishes an independent source trace for the chosen projection. Identification of every possible citation in unmarked legal prose remains open.

A further check decoded the integer keys and row lists in the generated Lean **source itself**, without executing the production generator. It traversed the three final proof trees, compared every encoded structural row and target, and matched all 97,020 accepted occurrence IDs with their individual ledger keys and outcomes. It checked the explicit bitmask of selected source ordinals against those IDs. The theorem’s seven reported totals correspond to 94,015 unique unmarked matches, 609 unique source-marked matches, 110 unique range matches, 30 multiple matches, 2,256 absences from this index, and 17 and zero repeated direct addresses in the statutory and regulatory indexes respectively. The 97,020 lookups use 21,600 distinct keys.

## Corrections during review

- The first build used libxml2 locations. After line 65,535 some locations identified descendant text or stopped at the limit. For example, regulation § 1.166-6 begins on line 65,536. A separate Expat pass fixed this, and the final exhaustive comparison matched the original physical lines.
- The first note index included all 18,899 identified note elements. The final footnote table contains the 325 notes explicitly typed as footnotes, independently matched to the original source. The 344 footnote-reference occurrences all resolve.
- The first prose pass attached the first listed subparagraph in § 1442(c)(1) to the host provision, although the list refers to § 881(b)(1). Other material explicitly cited CERCLA, Title 38, or a different subsection. Four examples spotted in the stratified reading now have withheld dispositions. [26 U.S.C. § 1442](https://uscode.house.gov/us/usc/119-154/t26/s1442/)

The reviewer read 16 deterministic, stratified samples of four prose methods, originally drawn from present and absent outcomes. Two sampled absences referred explicitly to historical editions of regulations. A match for regulation § 1.704-1(b) proves presence of the section at the regulator’s section-level granularity. Verifying the cited paragraph and its meaning requires finer modeling. [Recorded readings](prose-spot-checks.csv)

The one arithmetic model uses nonnegative taxable income already within § 11(a), in cents, and expresses the unrounded output in hundredths of a cent. The number 21 in its Lean input agrees with the full operative sentence at § 11(b). Deciding which corporations, years, exceptions, credits and other tax provisions apply lies outside that arithmetic claim. [26 U.S.C. § 11](https://uscode.house.gov/us/usc/119-154/t26/s11/)

## Source checks on individual citations

The 2,256 unmatched occurrences represent 1,319 distinct candidate addresses. I checked the three README examples against the original XML. Row 168719 cites the April 1995 regulatory edition. In row 4224, the parser interpreted an explicit § 409A reference as relative to § 26. The second citation in § 26(b)(2)(V) still gives § 409A(b)(4)(A), which Congress redesignated § 409A(b)(5)(A) in 2006 under § 116(a) of Public Law 109-280. In row 4868, the § 30C(f)(1)(A) footnote confirms that the cited § 30C(a)(2) is missing. In the December 2026 edition, the first § 45X(d)(4) treats the integrated component as sold to an unrelated person when the second eligible component is sold to an unrelated person. The other § 45X(d)(4) restricts the credit for specified foreign entities and certain foreign-influenced taxpayers. The index returns both statutory record identifiers, 4676 and 4677. [Rollover provision](https://www.govinfo.gov/content/pkg/CFR-2024-title26-vol6/xhtml/CFR-2024-title26-vol6-sec1-401a31-1.html) · [§ 26](https://uscode.house.gov/us/usc/119-154/t26/s26/) · [§ 409A](https://uscode.house.gov/us/usc/119-154/t26/s409A/) · [§ 30C](https://uscode.house.gov/us/usc/119-154/t26/s30C/) · [§ 45X](https://uscode.house.gov/us/usc/119-154/t26/s45X/)

## Clean kernel replay and negative controls

I built all **179 Lean modules** from a fresh source copy in an empty object directory using the pinned Lean 4.19.0 compiler with trust level zero and warnings treated as errors. The second build took 142.3 seconds. Its SHA-256 fingerprint of the Lean source tree matches the original build exactly.

```text
dc5a27a5e6ab60d7fe146d690437e268192c605f194c789c879c8d96b34739d2
```

The statute outline, regulatory outline and main reference certificate each report zero axiom dependencies. The other reported theorems use standard Lean logical foundations as listed in the run record. I reviewed the total and exact-lookup proofs, the disjoint occurrence-coverage bitmask, the two § 45X(d)(4) witness ordinals, and the four § 11(b) arithmetic theorems. [Direct output](second-kernel-run.json)

I supplied three false propositions. Lean rejected a unique-target claim for § 45X(d)(4), a self-parenting statutory row, and a 22 percent result for an input of 100 cents. In a separate experiment I built three real project modules as positive controls, changed their source in temporary copies, and recompiled. Lean rejected a parent changed on an actual regulation volume root, a real query switched from present to absent, and a 22 substituted for 21 inside the rate proof. [Actual mutation diagnostics](mutation-run.json)

To repeat the independent checks from the project directory, place Lean 4.19.0 on the executable path and run the following commands.

```sh
python3 audit/inventory.py --check audit/source-inventory.json
python3 audit/concordance.py
python3 audit/proof_inputs.py
python3 audit/replay.py --lean lean --jobs 5
python3 audit/mutations.py --lean lean
```

The XML parser, projection policy, the government’s metadata, and the correspondence of formal definitions to legal meaning are part of the audit’s trust boundary. The independent comparison gives evidence of transcription fidelity for these snapshots. Applying every tax rule to real taxpayers requires formalizing additional substantive rules and validating the interpretations, dates and exceptions.

**Signed by the independent verification agent, December 9, 2026.**

## Independent addendum on retirement provisions

**Pass for all nine focused theorems.** I rebuilt the three modules from source in an empty directory with Lean 4.19.0, `--trust=0` and warnings treated as errors. Five theorems reported no axiom dependencies. The remaining four used only Lean’s standard logical foundations. I separately read the original House XML and checked the signs of the age comparisons, the date endpoints, the loan limits and their units. The project’s reproduction command also passed. [Theorems](../findings/RetirementConflicts.lean) · [Source and assumptions](../findings/README.md)

Under ordinary anniversary-year arithmetic, 1959 is the only year satisfying both age assignments. For the example of a July 1959 birth and retirement in 2030, the two readings give April 1, 2033 and April 1, 2035. Treasury acknowledged the overlap and proposed age 73. I found the 1959 paragraph reserved in the bundled regulation. [Final rule, note 7](https://www.govinfo.gov/content/pkg/FR-2024-07-19/html/2024-14542.htm) · [Proposed rule](https://www.govinfo.gov/content/pkg/FR-2024-07-19/html/2024-14543.htm)

The wildfire declaration confirms the January 7, 2025 incident and January 8 declaration. I independently calculated days 740 and 741 after enactment. Both statutory loan windows end July 7. For the hypothetical qualified participant, the model assumes residence in the disaster area, economic loss, plan adoption, qualifying loan terms and no prior-year or outstanding loans. The $200,000 is the present value of the nonforfeitable accrued benefit after excluding accumulated deductible employee contributions. A January 7 loan of $75,000 exceeds the $50,000 ordinary ceiling and falls within the $100,000 enhanced ceiling. Which ceiling the model selects depends on the statutory start date. [Federal declaration](https://www.govinfo.gov/content/pkg/FR-2025-08-19/html/2025-15716.htm) · [IRS loan guidance](https://www.irs.gov/newsroom/disaster-relief-frequent-asked-questions-retirement-plans-and-iras-under-the-secure-20-act-of-2022)

I rebuilt four altered copies. Changing the age threshold from 74 to 73 defeated the overlap proof. Giving both loan windows the same start defeated the January 7 counterexample. Shortening the imported window by a day defeated agreement on the closing date. Correcting the long-term-care citation to clause (III) defeated the finding about the missing dollar base in clause (II). In separate copies of the XML, the age and end-date edits each produced the expected changed input. Lean rejected the old witness and accepted the revised one in each case. Rewording the imported start date triggered the source checker’s rejection at the exact clause. These checks cover the literal statutory models and their stated assumptions. Administrative guidance and actual participant eligibility require separate evidence.

```text
Verified 9 theorems using 29 statutory passages; Lean rejected 3 false controls.
```

**Signed by the independent verification agent, December 9, 2026.**
