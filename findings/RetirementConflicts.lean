import PublishedRetirement

namespace Tax.Retirement
open Published

/-- Exact overlap for birthdays whose attained-age year is birth year + age. -/
theorem age_overlap_iff (birthYear : Nat) :
    (ageClauseI.applies birthYear ∧ ageClauseII.applies birthYear) ↔ birthYear = 1959 := by
  change ((2022 < birthYear + 72 ∧ birthYear + 73 < 2033) ∧
    (2032 < birthYear + 74 ∧ True)) ↔ birthYear = 1959
  constructor
  · rintro ⟨⟨_, upper⟩, lower, _⟩
    omega
  · rintro rfl
    decide

/-- No single value can satisfy both literal assignments for this birth year. -/
theorem no_single_applicable_age :
    ¬ ∃ age : Nat, (ageClauseI.applies 1959 → age = ageClauseI.assignedAge) ∧
      (ageClauseII.applies 1959 → age = ageClauseII.assignedAge) := by
  rintro ⟨age, hI, hII⟩
  obtain ⟨first, second⟩ := (age_overlap_iff 1959).2 rfl
  have : (73 : Nat) = 75 := (hI first).symm.trans (hII second)
  contradiction

/-- A July 1959 birth with retirement in 2030. Both outcomes are April 1. -/
theorem first_distribution_years :
    firstAprilYear 1959 ageClauseI.assignedAge 2030 = 2033 ∧
    firstAprilYear 1959 ageClauseII.assignedAge 2030 = 2035 := by decide

/-- All and only the days admitted by the incorporated definition but excluded
    by the locally written definition, for a residence in the disaster area. -/
theorem disputed_loan_days (d : DisasterDates) (day : Nat) :
    (incorporatedWindow.contains d day ∧ ¬ localWindow.contains d day) ↔
      (d.firstIncidentDay ≤ day ∧ day < d.applicable) := by
  simp only [LoanWindow.contains, LoanWindow.first, localWindow, incorporatedWindow]
  omega

theorem from_applicable_date_both_agree (d : DisasterDates) (day : Nat)
    (h : d.applicable ≤ day) :
    localWindow.contains d day ↔ incorporatedWindow.contains d day := by
  have hi : d.firstIncidentDay ≤ d.applicable :=
    Nat.le_trans (Nat.le_max_left _ _) (Nat.le_max_right _ _)
  simp only [LoanWindow.contains, LoanWindow.first, localWindow, incorporatedWindow]
  omega

/-- Dates in FEMA-4856-DR, expressed in days since December 29, 2022.
    The participant and loan in this example are hypothetical. -/
def losAngeles : DisasterDates := ⟨0, 740, 741⟩

theorem wildfire_first_day :
    incorporatedWindow.contains losAngeles 740 ∧ ¬ localWindow.contains losAngeles 740 := by
  decide

theorem wildfire_loan_caps :
    loanLimits.cap localWindow losAngeles 740 200000 = 50000 ∧
    loanLimits.cap incorporatedWindow losAngeles 740 200000 = 100000 := by decide

theorem wildfire_75000_loan :
    ¬ 75000 ≤ loanLimits.cap localWindow losAngeles 740 200000 ∧
    75000 ≤ loanLimits.cap incorporatedWindow losAngeles 740 200000 := by decide

/-- Look up the actual printed clause named by the indexation instruction. -/
theorem indexed_clause_contents :
    careLimits.lookup indexedClause = some (.percentOfBenefit 10) ∧
    careLimits.lookup indexedClause ≠ some (.dollars indexedBase) ∧
    careLimits.lookup "III" = some (.dollars indexedBase) ∧ indexedBase = 2500 := by decide

#print axioms age_overlap_iff
#print axioms no_single_applicable_age
#print axioms first_distribution_years
#print axioms disputed_loan_days
#print axioms from_applicable_date_both_agree
#print axioms wildfire_first_day
#print axioms wildfire_loan_caps
#print axioms wildfire_75000_loan
#print axioms indexed_clause_contents

end Tax.Retirement
