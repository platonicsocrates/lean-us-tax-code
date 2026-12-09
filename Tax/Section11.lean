import Tax.PublishedRate
import Std

namespace Tax.Section11

/-- § 11(b). The input is nonnegative taxable income in cents, after the
    applicability of § 11(a) has been established. The output unit is one
    hundredth of a cent, so the mathematical amount retains every fraction. -/
def exactTax (taxableCents : Nat) : Nat := Tax.PublishedRate.section11b * taxableCents

/-- Adding taxable incomes adds their unrounded amounts under this rate. -/
theorem additive (a b : Nat) : exactTax (a + b) = exactTax a + exactTax b :=
  Nat.mul_add 21 a b

/-- Independently express the rate as one fifth plus one hundredth. -/
theorem rate (income : Nat) : exactTax income = 20 * income + income := by
  simp [exactTax, Tax.PublishedRate.section11b, Nat.succ_mul]

theorem splitWithoutLoss (income : Nat) :
    100 * (exactTax income / 100) + (exactTax income % 100) = exactTax income :=
  Nat.div_add_mod (exactTax income) 100

theorem fractionalBound (income : Nat) : exactTax income % 100 < 100 :=
  Nat.mod_lt _ (by decide)

example : exactTax 10000000 / 100 = 2100000 := by decide
example : exactTax 1 % 100 = 21 := by decide

end Tax.Section11
