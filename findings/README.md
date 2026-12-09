# Conflicting rules in §§ 401 and 72

These studies use the House text of Title 26 through Public Law 119-154, December 2, 2026. The companion regulatory file was retrieved December 9. Two statutory provisions assign different results to the same facts. A third points to a clause containing a percentage where its instruction specifies a fixed dollar amount. The analysis below distinguishes each literal result from the published administrative treatment. [House edition](https://uscode.house.gov/download/releasepoints/us/pl/119/154/xml_usc26@119-154.zip) · [Lean theorems](RetirementConflicts.lean)

## Required minimum distributions for the 1959 birth cohort

Section 401(a)(9)(C)(v)(I) assigns age 73 if someone turns 72 after the end of 2022 and 73 before the start of 2033. Subclause (II) assigns age 75 if they turn 74 after the end of 2032. Lean proves that the predicates overlap exactly at birth year 1959 under ordinary anniversary-year arithmetic. It also proves that a single applicable age cannot satisfy both assignments for that year. [§ 401(a)(9)(C)](https://uscode.house.gov/us/usc/119-154/t26/s401/) · [Treasury’s explanation, footnote 7](https://www.govinfo.gov/content/pkg/FR-2024-07-19/html/2024-14542.htm)

Consider a plan participant born July 1, 1959 who retires in 2030 and is subject to the ordinary later-of-age-or-retirement rule in § 401(a)(9)(C)(i). That birthday avoids any January 1 age-attainment issue. The first subclause points to April 1, 2033. The second points to April 1, 2035. These are the consequences of applying each printed assignment separately. Treasury and the IRS expressly identified the overlap and proposed age 73. Paragraph (b)(2)(v) of 26 CFR § 1.401(a)(9)-2 is reserved in the bundled edition. The December 8 Senate package proposes to amend the statute. The proof establishes the conflict in the text, with no inference of a taxpayer election between deadlines. [Proposed regulation, section B](https://www.govinfo.gov/content/pkg/FR-2024-07-19/html/2024-14543.htm) · [December 8 Senate announcement](https://www.finance.senate.gov/chairmans-news/crapo-highlights-bipartisan-finance-committee-priorities-in-government-funding-bill/) · [Legislative proposal, § 311(d)](https://www.appropriations.senate.gov/imo/media/doc/authorizing_extensions_2027_text.pdf#page=429)

## Two start dates for disaster-related retirement-plan loans

The increased loan ceiling in § 72(p)(6)(A) applies during an “applicable period.” Section 72(p)(6)(C)(ii) starts it on the latest of enactment, the first incident day and the declaration date. Section 72(p)(6)(C)(iii)(II) imports the definition in § 72(t)(8). For a principal residence in the disaster area, § 72(t)(8)(F)(iii) starts the period on the first incident day. Both definitions include the same final day, 180 days after the applicable date. Lean proves that they disagree precisely on the days from the first incident day through the day before that later applicable date. [§ 72(p)(6) and (t)(8), (11)](https://uscode.house.gov/us/usc/119-154/t26/s72/)

FEMA’s Los Angeles County wildfire incident began January 7, 2025. The major disaster was declared January 8. Those dates are days 740 and 741 after the December 29, 2022 enactment. Consider an otherwise qualified employee whose principal residence was in the disaster area, who suffered an economic loss, whose plan adopted the optional increase and whose nonforfeitable accrued benefit had a present value of $200,000 for § 72(p)(2)(A), after excluding accumulated deductible employee contributions. Assume no prior-year or outstanding plan loans and that the other loan terms are satisfied. For a hypothetical January 7 loan, Lean computes a $50,000 ceiling using the local window and $100,000 using the incorporated window. A $75,000 loan exceeds only the first ceiling. On January 8 both windows include the loan date. The modeled loan is hypothetical. [FEMA declaration for Los Angeles County](https://www.govinfo.gov/content/pkg/FR-2025-08-19/html/2025-15716.htm) · [IRS explanation of optional plan adoption](https://www.irs.gov/newsroom/disaster-relief-frequent-asked-questions-retirement-plans-and-iras-under-the-secure-20-act-of-2022)

The December 8 Senate package would delete the cross-reference that imports the earlier start date. It is a proposed correction. The formal comparison uses the two definitions in the pinned Code. [Legislative proposal, § 311(m)](https://www.appropriations.senate.gov/imo/media/doc/authorizing_extensions_2027_text.pdf#page=434)

## The long-term-care insurance cap

Section 401(a)(39)(B)(ii) instructs the reader to adjust a $2,500 base amount for inflation and expressly points to (i)(II). That clause uses 10% of the present value of the employee’s vested accrued benefit. Clause (i)(III) supplies the fixed $2,500 term. The structural lookup succeeds because (II) exists. Comparing the types and contents of the two terms in Lean proves the named clause lacks the fixed amount and the adjacent clause contains it. The House footnote identifies the likely intended clause. IRS Notice 2026-33 retains the percentage test and gives the inflation-adjusted dollar limit as $2,600 for 2026. [§ 401(a)(39)](https://uscode.house.gov/us/usc/119-154/t26/s401/) · [IRS Notice 2026-33, § II.A and Q&A B-3](https://www.irs.gov/irb/2026-24_IRB)

## Reproduce

From the root of the repository, run

```sh
python3 scripts/check_retirement.py --lean /path/to/lean
```

The checker reads the bundled House XML, verifies its digest, extracts the operative age tests, date definitions, dollar ceilings, percentage and cited clause, and compares the resulting Lean inputs with the checked-in copy. It compiles all three study modules in an empty directory using Lean 4.19.0 at trust level zero. It checks the axiom report for each theorem and requires Lean to reject three deliberately false claims. The main verification command also runs these checks. [Source extraction and verification](../scripts/check_retirement.py) · [Typed model](RetirementTerms.lean) · [Source-derived inputs](PublishedRetirement.lean) · [Run record](../reports/retirement-proofs.json)

The formal statements concern these specific statutory readings and assumptions. Source-to-model translation, the FEMA dates, legal interpretation, future amendments and actual plan administration are documented separately from the kernel proofs.
