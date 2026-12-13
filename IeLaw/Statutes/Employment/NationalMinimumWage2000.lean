import IeLaw.Statutes.Employment.RedundancyPayments

/-!
# IeLaw.Statutes.Employment.NationalMinimumWage2000

Exact integer-cent Lean 4 formalization of the **National Minimum Wage Act 2000**
(No. 5 of 2000) and the 2026 statutory rates:
- National Minimum Wage Act 2000, Law Reform Commission Revised Act
  (updated to 1 January 2026):
  https://revisedacts.lawreform.ie/eli/2000/act/5/revised/en/html
- National Minimum Wage Order 2025 (S.I. No. 472 of 2025, effective 1 January 2026):
  https://www.irishstatutebook.ie/eli/2025/si/472/made/en/print
- National Minimum Wage (Prescription of percentages of hourly rates of pay) Order 2019
  (S.I. No. 72 of 2019, effective 4 March 2019):
  https://www.irishstatutebook.ie/eli/2019/si/72/made/en/print
- Workplace Relations Commission 2026 minimum wage poster
  https://workplacerelations.ie/en/what_you_should_know/hours-and-wages/national%20minimum%20wage/national-minimum-wage-poster.pdf

Statutory provisions formalized:
- **s. 10D & S.I. No. 472 of 2025, art. 2**: National minimum hourly rate of pay
  from 1 January 2026 is **EUR 14.15** (`1_415` cents).
- **S.I. No. 472 of 2025, art. 3**: Maximum board and lodgings allowances:
  board only EUR 1.27/hour (`127` cents); lodgings only EUR 33.42/week (`3_342` cents)
  or EUR 4.77/day (`477` cents).
- **s. 14 & s. 15(1)-(4)** (as substituted by Employment (Miscellaneous Provisions)
  Act 2018, s. 18) and **S.I. No. 72 of 2019**: Age-based percentages of the national
  minimum hourly rate:
  - under age 18: 70% (2026 published rate: EUR 9.91 / hour; exact 990.5 cents)
  - age 18: 80% (2026 published rate: EUR 11.32 / hour; exact 1,132.0 cents)
  - age 19: 90% (2026 published rate: EUR 12.74 / hour; exact 1,273.5 cents)
  - age 20 and over: 100% (2026 rate: EUR 14.15 / hour)
- **s. 17**: Pro-rata entitlement for working time of less than a full hour.

Note: s. 5 exclusions (close family relatives and statutory apprentices) and s. 41
temporary Labour Court inability-to-pay exemptions are outside this rate-schedule
fragment. All monetary amounts are exact Euro cents (`Nat`) or hundredths of a cent.
Zero custom axioms.
-/

namespace IeLaw.Statutes.Employment.NationalMinimumWage2000

/-- S.I. No. 472 of 2025, art. 2 (effective 1 January 2026): Full adult rate in cents. -/
def adultRate2026Cents : Nat := 1_415 -- EUR 14.15 / hour

/-- S.I. No. 472 of 2025, art. 3(a): Maximum board-only allowance per hour worked in cents. -/
def boardOnlyHourly2026Cents : Nat := 127 -- EUR 1.27 / hour

/-- S.I. No. 472 of 2025, art. 3(b): Maximum lodgings-only allowance per week in cents. -/
def lodgingsWeekly2026Cents : Nat := 3_342 -- EUR 33.42 / week

/-- S.I. No. 472 of 2025, art. 3(b): Maximum lodgings-only allowance per day in cents. -/
def lodgingsDaily2026Cents : Nat := 477 -- EUR 4.77 / day

/-- Half-up integer division `round(a / b)` for positive `b`. -/
def divRoundHalfUp (a b : Nat) : Nat :=
  (a + b / 2) / b

/-- Section 14, s. 15, and S.I. No. 72 of 2019: Applicable percentage (70, 80, 90, or 100)
    of the national minimum hourly rate of pay for an employee of age `age` (in whole years). -/
def agePercentage (age : Nat) : Nat :=
  if age < 18 then 70
  else if age = 18 then 80
  else if age = 19 then 90
  else 100

/-- Exact unrounded statutory minimum hourly rate in hundredths of a cent
    (`baseRateCents * agePercentage age`), avoiding any rounding loss. -/
def exactHourlyRateHundredthsCent (baseRateCents age : Nat) : Nat :=
  baseRateCents * agePercentage age

/-- Half-up display convention matching the WRC table for 2026.
    The orders prescribe rates and percentages without directing this rounding. -/
def roundedHourlyRateCents (baseRateCents age : Nat) : Nat :=
  divRoundHalfUp (exactHourlyRateHundredthsCent baseRateCents age) 100

/-- Published 2026 minimum hourly rate in Euro cents by employee age. -/
def minWage2026Cents (age : Nat) : Nat :=
  roundedHourlyRateCents adultRate2026Cents age

/-- Section 14, s. 15(2), and s. 17: Exact pay-reference-period compliance predicate
    for an employee of `age` who worked `totalMinutes` minutes and received `totalPayCents`
    reckonable pay (in Euro cents) under a declared `baseRateCents`.
    Uses cross-multiplication (`totalPayCents * 6000 ≥ totalMinutes * baseRateCents * pct`)
    to handle pro-rata fractions of an hour without division truncation. -/
def payReferenceCompliant (baseRateCents age totalMinutes totalPayCents : Nat) : Prop :=
  totalPayCents * 6000 ≥ totalMinutes * exactHourlyRateHundredthsCent baseRateCents age

instance (b a m p : Nat) : Decidable (payReferenceCompliant b a m p) := by
  unfold payReferenceCompliant
  infer_instance

/-- Section 15(4): Statutory floor constraint on any Ministerial percentage schedule
    prescribed under s. 15(1). -/
def satisfiesS15Floor (pctForAge : Nat → Nat) : Prop :=
  (∀ a, a < 18 → 70 ≤ pctForAge a) ∧
  (80 ≤ pctForAge 18) ∧
  (90 ≤ pctForAge 19)

/-- T1 (Section 14 adult rule and S.I. No. 72 of 2019 youth percentages): Verifies all four age brackets. -/
theorem age_percentage_table_exact :
    agePercentage 16 = 70 ∧
    agePercentage 17 = 70 ∧
    agePercentage 18 = 80 ∧
    agePercentage 19 = 90 ∧
    agePercentage 20 = 100 ∧
    agePercentage 35 = 100 := by
  decide

/-- T2 (Monotonicity of Prescribed Age Percentages): The percentage of the adult rate
    is monotone non-decreasing in age. -/
theorem age_percentage_monotone (a b : Nat) (h : a ≤ b) :
    agePercentage a ≤ agePercentage b := by
  unfold agePercentage
  (try split) <;> (try split) <;> (try split) <;>
  (try split) <;> (try split) <;> (try split) <;> omega

/-- T3 (Exact Monotonicity in Age for Any Declared Rate): For every declared adult rate,
    the exact unrounded statutory hourly minimum is monotone non-decreasing in age. -/
theorem exact_rate_monotone_in_age (baseRateCents a b : Nat) (h : a ≤ b) :
    exactHourlyRateHundredthsCent baseRateCents a ≤
      exactHourlyRateHundredthsCent baseRateCents b := by
  unfold exactHourlyRateHundredthsCent
  exact Nat.mul_le_mul_left baseRateCents (age_percentage_monotone a b h)

/-- T4 (Rounded Monotonicity in Age for Any Declared Rate): For every declared adult rate,
    the half-up cent-rounded statutory hourly minimum is monotone non-decreasing in age. -/
theorem rounded_rate_monotone_in_age (baseRateCents a b : Nat) (h : a ≤ b) :
    roundedHourlyRateCents baseRateCents a ≤ roundedHourlyRateCents baseRateCents b := by
  unfold roundedHourlyRateCents divRoundHalfUp
  apply Nat.div_le_div_right
  exact Nat.add_le_add_right (exact_rate_monotone_in_age baseRateCents a b h) _

/-- T5 (2026 Minimum Wage Monotonicity in Age): The 2026 national minimum hourly rate
    is monotone non-decreasing in age. -/
theorem min_wage_2026_monotone_in_age (a b : Nat) (h : a ≤ b) :
    minWage2026Cents a ≤ minWage2026Cents b :=
  rounded_rate_monotone_in_age adultRate2026Cents a b h

/-- T6 (2026 Published Rates Conformance): Matches the WRC poster
    for 2026 (EUR 9.91, 11.32, 12.74, 14.15). -/
theorem min_wage_2026_published_table_exact :
    minWage2026Cents 16 = 991 ∧
    minWage2026Cents 17 = 991 ∧
    minWage2026Cents 18 = 1_132 ∧
    minWage2026Cents 19 = 1_274 ∧
    minWage2026Cents 20 = 1_415 ∧
    minWage2026Cents 40 = 1_415 := by
  decide

/-- T7 (Strict Birthday Steps in 2026): Turning 18, 19, and 20 each strictly increases
    the 2026 hourly minimum wage (+EUR 1.41, +EUR 1.42, +EUR 1.41). -/
theorem min_wage_2026_strict_birthday_steps :
    minWage2026Cents 17 < minWage2026Cents 18 ∧
    minWage2026Cents 18 < minWage2026Cents 19 ∧
    minWage2026Cents 19 < minWage2026Cents 20 ∧
    minWage2026Cents 18 - minWage2026Cents 17 = 141 ∧
    minWage2026Cents 19 - minWage2026Cents 18 = 142 ∧
    minWage2026Cents 20 - minWage2026Cents 19 = 141 := by
  decide

/-- T8 (Section 15(4) Statutory Floor Satisfaction): S.I. No. 72 of 2019 satisfies
    all statutory minimum percentage floors in s. 15(4). -/
theorem si_72_2019_satisfies_s15_floor :
    satisfiesS15Floor agePercentage := by
  unfold satisfiesS15Floor agePercentage
  refine ⟨?_, by decide, by decide⟩
  intro a ha
  simp [ha]

/-- Section 14 gives the full national minimum from age 20 in the covered cases. -/
theorem s14_full_rate_from_20 (age : Nat) (ha : 20 ≤ age) :
    agePercentage age = 100 := by
  unfold agePercentage
  simp [show ¬ age < 18 by omega, show age ≠ 18 by omega, show age ≠ 19 by omega]

/-- T9 (Published 2026 Cent Rates Never Underpay Exact Statutory Percentages):
    Because 70% (990.5c) and 90% (1,273.5c) of EUR 14.15 round up by half a cent
    while 80% and 100% are exact, paying `minWage2026Cents age` per hour always
    satisfies the exact statutory s. 14/s. 15/s. 17 floor for every age and hour count. -/
theorem published_2026_rate_satisfies_exact_floor (age hours : Nat) :
    payReferenceCompliant adultRate2026Cents age (hours * 60) (hours * minWage2026Cents age) := by
  unfold payReferenceCompliant minWage2026Cents roundedHourlyRateCents
    exactHourlyRateHundredthsCent divRoundHalfUp adultRate2026Cents agePercentage
  have hCent : ∀ p : Nat, (p = 70 ∨ p = 80 ∨ p = 90 ∨ p = 100) →
      1415 * p ≤ ((1415 * p + 50) / 100) * 100 := by
    intro p hp
    rcases hp with rfl | rfl | rfl | rfl <;> decide
  have hBand : (if age < 18 then 70 else if age = 18 then 80 else if age = 19 then 90 else 100) = 70 ∨
      (if age < 18 then 70 else if age = 18 then 80 else if age = 19 then 90 else 100) = 80 ∨
      (if age < 18 then 70 else if age = 18 then 80 else if age = 19 then 90 else 100) = 90 ∨
      (if age < 18 then 70 else if age = 18 then 80 else if age = 19 then 90 else 100) = 100 := by
    split
    · exact Or.inl rfl
    · split
      · exact Or.inr (Or.inl rfl)
      · split
        · exact Or.inr (Or.inr (Or.inl rfl))
        · exact Or.inr (Or.inr (Or.inr rfl))
  have hIneq := hCent _ hBand
  have h1 : hours * ((1415 * (if age < 18 then 70 else if age = 18 then 80 else if age = 19 then 90 else 100) + 100 / 2) / 100) * 6000 =
      (hours * 60) * (((1415 * (if age < 18 then 70 else if age = 18 then 80 else if age = 19 then 90 else 100) + 50) / 100) * 100) := by
    have : 100 / 2 = 50 := rfl
    rw [this]
    have h6000 : (6000 : Nat) = 60 * 100 := rfl
    rw [h6000]
    simp only [Nat.mul_assoc, Nat.mul_left_comm]
  rw [h1]
  exact Nat.mul_le_mul_left (hours * 60) hIneq

/-- T10 (Cross-Statute Finding: 2026 Minimum Wage vs 2005 Redundancy Cap):
    An adult employee earning the 2026 national minimum wage (EUR 14.15/hr) stays
    below the EUR 600/week statutory redundancy cap at 42 hours/week (EUR 594.30),
    and earns more than the cap at 43 hours (€608.45). The cap limits the
    redundancy calculation only. -/
theorem adult_min_wage_2026_43h_breaches_redundancy_cap :
    42 * adultRate2026Cents < RedundancyPayments.weeklyPayCapCents ∧
    RedundancyPayments.weeklyPayCapCents < 43 * adultRate2026Cents ∧
    RedundancyPayments.cappedWeeklyPayCents (43 * adultRate2026Cents) =
      RedundancyPayments.weeklyPayCapCents := by
  decide

end IeLaw.Statutes.Employment.NationalMinimumWage2000
