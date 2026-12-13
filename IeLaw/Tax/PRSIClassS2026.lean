/-!
# IeLaw.Tax.PRSIClassS2026

Class S PRSI on ordinary self-assessed income for 2026. Money is in cents.

* Social Welfare Consolidation Act 2005 (No. 26), ss. 2 and 20(1)(a).
  The ordinary age test runs from 16 to pensionable age (66). At 66 or over
  the person must be born on or after 1 January 1958, under 70 and have no
  award of a State pension (contributory).
  https://revisedacts.lawreform.ie/eli/2005/act/26/section/2/revised/en/html
  https://revisedacts.lawreform.ie/eli/2005/act/26/section/20/revised/en/html
* Section 21(1)(a) and Revenue's self-assessment guide. For annual reckonable
  income of at least €5,000 after capital allowances, apply the percentage to
  the full amount, with a €650 minimum.
  https://revisedacts.lawreform.ie/eli/2005/act/26/section/21/revised/en/html
  https://www.revenue.ie/en/self-assessment-and-self-employment/guide-to-self-assessment/prsi-need-pay.aspx
* Social Welfare (Miscellaneous Provisions) Act 2024 (No. 24), s. 3(2) and (3),
  table item 9, and s. 9 inserting s. 38BA of the 2005 Act. For a full 2026
  contribution year subject to both rates, s. 38BA(3) weights 4.2% by nine
  months and 4.35% by three months from 1 October. The minimum is unchanged.
  https://www.irishstatutebook.ie/eli/2024/act/24/section/3/enacted/en/html
  https://revisedacts.lawreform.ie/eli/2005/act/26/section/38BA/revised/en/html

Assume one self-employed income source, no other exclusions under Schedule 1
Part 3, no special s. 21 case and no PAYE emoluments under s. 38BA(2).
The caller supplies age and pension facts that yield the same eligibility
throughout the year. Changes of status during the year are outside scope.
Floor the percentage charge to cents as a model convention.
-/

namespace IeLaw.Tax.PRSIClassS2026

/-- Completed years, calendar year of birth and contributory State pension award.
    The year suffices for the 1 January cut-off. -/
structure Contributor where
  age : Nat
  birthYear : Nat
  statePensionAwarded : Bool
  deriving DecidableEq, Repr

/-- Section 20(1)(a) age and pension test only. -/
def Contributor.meetsAgeAndPensionTest (p : Contributor) : Bool :=
  decide (16 ≤ p.age ∧ (p.age < 66 ∨
    (1958 ≤ p.birthYear ∧ p.age < 70 ∧ p.statePensionAwarded = false)))

/-- Apply the income threshold and minimum at a supplied fraction of income.
    This arithmetic helper assumes age, pension and other conditions are met. -/
private def chargeCents (numerator denominator g : Nat) : Nat :=
  if g < 500_000 then 0 else max 65_000 (g * numerator / denominator)

/-- Full-year percentage expressed in millionths, retaining the fractional
    basis point from the statutory weighting. -/
def fullYearRateMillionths : Nat := (9 * 42_000 + 3 * 43_500) / 12

/-- Ordinary full-year 2026 Class S assessment under ss. 20, 21 and 38BA. -/
def classS2026Cents (p : Contributor) (g : Nat) : Nat :=
  if p.meetsAgeAndPensionTest then chargeCents fullYearRateMillionths 1_000_000 g else 0

/-- Constant-rate comparison in whole basis points for an otherwise eligible
    person. Use `classS2026Cents` for the two-rate contribution year. -/
def classSAnnualCents (rateBps g : Nat) : Nat := chargeCents rateBps 10_000 g

/-- Income left in the constant-rate comparison. -/
def netOfClassSCents (rateBps g : Nat) : Nat := g - classSAnnualCents rateBps g

/-- The extension requires all three conditions at pensionable age. -/
theorem classS_age_and_pension_boundaries :
    (Contributor.mk 15 2011 false).meetsAgeAndPensionTest = false ∧
    (Contributor.mk 16 2010 false).meetsAgeAndPensionTest = true ∧
    (Contributor.mk 65 1961 false).meetsAgeAndPensionTest = true ∧
    (Contributor.mk 66 1960 false).meetsAgeAndPensionTest = true ∧
    (Contributor.mk 66 1960 true).meetsAgeAndPensionTest = false ∧
    (Contributor.mk 68 1957 false).meetsAgeAndPensionTest = false ∧
    (Contributor.mk 68 1958 false).meetsAgeAndPensionTest = true ∧
    (Contributor.mk 70 1958 false).meetsAgeAndPensionTest = false := by decide

/-- Someone outside the age or pension conditions owes zero in this model. -/
theorem classS_ineligible_zero (p : Contributor) (g : Nat)
    (h : p.meetsAgeAndPensionTest = false) : classS2026Cents p g = 0 := by
  simp [classS2026Cents, h]

/-- At the full-year 4.2375% rate the percentage first reaches €650 at €15,339.24.
    The weighted numerator is exactly divisible by twelve. -/
theorem classS_full_year_rate_and_minimum :
    fullYearRateMillionths = 42_375 ∧
    12 * fullYearRateMillionths = 9 * 42_000 + 3 * 43_500 ∧
    1_533_923 * fullYearRateMillionths / 1_000_000 < 65_000 ∧
    1_533_924 * fullYearRateMillionths / 1_000_000 = 65_000 := by decide +kernel

/-- The €649 net loss and recovery at €5,649.99 also hold for the full-year
    assessment. Recovery is measured against €4,999.99. -/
theorem classS_full_year_cliff_and_recovery (p : Contributor)
    (h : p.meetsAgeAndPensionTest = true) :
    classS2026Cents p 499_999 = 0 ∧ classS2026Cents p 500_000 = 65_000 ∧
    (499_900 - classS2026Cents p 499_900) - (500_000 - classS2026Cents p 500_000) = 64_900 ∧
    564_998 - classS2026Cents p 564_998 < 499_999 ∧
    564_999 - classS2026Cents p 564_999 = 499_999 ∧
    classS2026Cents p 10_000_000 = 423_750 := by
  simp only [classS2026Cents, h, ↓reduceIte]
  decide +kernel

/-! ### Constant-rate comparisons for otherwise eligible contributors -/

/-- The €5,000 cliff. At €4,999.99 there is no Class S PRSI; at €5,000 the €650 minimum applies,
    at any rate up to 13%. -/
theorem classS_5000_cliff (r : Nat) (hr : r ≤ 1_300) :
    classSAnnualCents r 499_999 = 0 ∧ classSAnnualCents r 500_000 = 65_000 := by
  simp only [classSAnnualCents, chargeCents]
  constructor
  · simp
  · simp only [show ¬ (500_000 < 500_000) from by omega, ↓reduceIte, Nat.max_def]
    split <;> omega

/-- In whole euro, a €1 raise from €4,999 to €5,000 cuts income after Class S PRSI from €4,999 to
    €4,350, a loss of €649, at both 2026 rates. -/
theorem classS_5000_cliff_euro :
    netOfClassSCents 420 499_900 = 499_900 ∧ netOfClassSCents 420 500_000 = 435_000 ∧
    netOfClassSCents 435 499_900 = 499_900 ∧ netOfClassSCents 435 500_000 = 435_000 := by
  decide +kernel

/-- Dead zone. At any rate up to 13%, every income from €5,000 to €5,649.98 leaves less after
    Class S PRSI than €4,999.99 does. -/
theorem classS_dead_zone (r g : Nat) (hr : r ≤ 1_300) (hLo : 500_000 ≤ g) (hHi : g ≤ 564_998) :
    netOfClassSCents r g < netOfClassSCents r 499_999 := by
  simp only [netOfClassSCents, classSAnnualCents, chargeCents, Nat.max_def]
  simp only [show ¬ (g < 500_000) from by omega, show (499_999 < 500_000) from by omega,
    ↓reduceIte]
  have : g * r ≤ 564_998 * 1_300 := Nat.mul_le_mul hHi hr
  split <;> omega

/-- At any rate up to 10% (so at both 2026 rates) the dead zone ends at €5,649.99, the first
    income that leaves as much as €4,999.99 does. -/
theorem classS_recovery (r : Nat) (hr : r ≤ 1_000) :
    netOfClassSCents r 564_999 = netOfClassSCents r 499_999 := by
  simp only [netOfClassSCents, classSAnnualCents, chargeCents, Nat.max_def]
  simp only [show ¬ (564_999 < 500_000) from by omega, show (499_999 < 500_000) from by omega,
    ↓reduceIte]
  have : 564_999 * r ≤ 564_999 * 1_000 := Nat.mul_le_mul_left _ hr
  split <;> omega

/-- The percentage charge first reaches the €650 minimum at €15,476.20 at 4.2% and at €14,942.53
    at 4.35%. Between €5,000 and those incomes the minimum is the whole charge, an effective rate
    of 13% at €5,000. -/
theorem classS_minimum_binds_until :
    1_547_619 * 420 / 10_000 < 65_000 ∧ 1_547_620 * 420 / 10_000 = 65_000 ∧
    1_494_252 * 435 / 10_000 < 65_000 ∧ 1_494_253 * 435 / 10_000 = 65_000 ∧
    classSAnnualCents 420 1_547_619 = 65_000 ∧ classSAnnualCents 435 1_494_252 = 65_000 := by
  decide +kernel

/-- Above the threshold there is no other cliff: once income is €5,000 or more, income after
    Class S PRSI never falls on a raise, at any rate up to 100%. -/
theorem classS_net_monotone_above_threshold (r g₁ g₂ : Nat) (hr : r ≤ 10_000)
    (hLo : 500_000 ≤ g₁) (h : g₁ ≤ g₂) :
    netOfClassSCents r g₁ ≤ netOfClassSCents r g₂ := by
  simp only [netOfClassSCents, classSAnnualCents, chargeCents, Nat.max_def]
  simp only [show ¬ (g₁ < 500_000) from by omega, show ¬ (g₂ < 500_000) from by omega,
    ↓reduceIte]
  have h1 : g₁ * r ≤ g₂ * r := Nat.mul_le_mul_right r h
  have h2 : (g₂ - g₁) * r ≤ (g₂ - g₁) * 10_000 := Nat.mul_le_mul_left _ hr
  have h3 : (g₂ - g₁) * r = g₂ * r - g₁ * r := Nat.sub_mul g₂ g₁ r
  have h4 : g₂ * r ≤ g₂ * 10_000 := Nat.mul_le_mul_left _ hr
  split <;> split <;> omega

end IeLaw.Tax.PRSIClassS2026
