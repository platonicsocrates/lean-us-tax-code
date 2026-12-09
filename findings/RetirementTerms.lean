import Std

namespace Tax.Retirement

/-- The comparisons are by calendar year. Crossing December 31 is strict;
    being before January 1 excludes the whole named year. -/
structure AgeRule where
  ageAfter : Nat
  afterYear : Nat
  before : Option (Nat × Nat)
  assignedAge : Nat

abbrev AgeRule.applies (r : AgeRule) (birthYear : Nat) : Prop :=
  r.afterYear < birthYear + r.ageAfter ∧
    match r.before with
    | none => True
    | some (age, year) => birthYear + age < year

instance (r : AgeRule) (birthYear : Nat) : Decidable (r.applies birthYear) := by
  unfold AgeRule.applies
  cases r.before with
  | none => infer_instance
  | some bound => cases bound; infer_instance

/-- § 401(a)(9)(C)(i), for an employee subject to the ordinary later-of rule. -/
def firstAprilYear (birthYear age retirementYear : Nat) : Nat :=
  max (birthYear + age) retirementYear + 1

/-- Day numbers share an origin and increase by one per calendar day. -/
structure DisasterDates where
  enactment : Nat
  firstIncidentDay : Nat
  declaration : Nat

def DisasterDates.applicable (d : DisasterDates) : Nat :=
  max d.enactment (max d.firstIncidentDay d.declaration)

inductive StartDay where
  | applicable
  | incident

structure LoanWindow where
  start : StartDay
  daysAfterApplicable : Nat

def LoanWindow.first (w : LoanWindow) (d : DisasterDates) : Nat :=
  match w.start with
  | .applicable => d.applicable
  | .incident => d.firstIncidentDay

abbrev LoanWindow.contains (w : LoanWindow) (d : DisasterDates) (day : Nat) : Prop :=
  w.first d ≤ day ∧ day ≤ d.applicable + w.daysAfterApplicable

/-- Whole-dollar limits for an otherwise qualifying loan, with no prior or
    outstanding plan loans. The enhanced limit assumes the plan adopted it. -/
structure LoanLimits where
  ordinaryCeiling : Nat
  disasterCeiling : Nat
  benefitFloor : Nat

def LoanLimits.cap (limits : LoanLimits) (w : LoanWindow) (d : DisasterDates)
    (day vestedBenefit : Nat) : Nat :=
  if w.contains d day then
    min limits.disasterCeiling (max vestedBenefit limits.benefitFloor)
  else
    min limits.ordinaryCeiling (max (vestedBenefit / 2) limits.benefitFloor)

/-- The two statutory long-term-care subclauses inspected by the index. -/
inductive LimitTerm where
  | percentOfBenefit (percent : Nat)
  | dollars (amount : Nat)
  deriving DecidableEq, Repr

end Tax.Retirement
