/-!
# IeLaw.Statutes.Employment.RedundancyPayments

Exact integer-cent Lean 4 formalization of statutory redundancy lump-sum entitlements
under the **Redundancy Payments Acts 1967 to 2022**:
- Redundancy Payments Act 1967 (No. 21 of 1967), Law Reform Commission Revised Act
  (updated to 3 July 2023): https://revisedacts.lawreform.ie/eli/1967/act/21/revised/en/html
- Redundancy Payments Act 1979 (No. 7 of 1979), s. 4(2):
  https://revisedacts.lawreform.ie/eli/1979/act/7/revised/en/html
- Redundancy Payments (Lump Sum) Regulations 2004 (S.I. No. 695 of 2004), art. 2
  (effective 1 January 2005, unchanged in 2026):
  https://www.irishstatutebook.ie/eli/2004/si/695/made/en/print

Statutory provisions formalized:
- **s. 7(1) and s. 7(5) of the 1967 Act**: Statutory redundancy requires at least
  **104 weeks** (2 years) of continuous employment from age 16 in insurable employment,
  plus dismissal by reason of redundancy (s. 7(2)) or qualifying lay-off/short-time.
  Judgment-dependent conditions (genuine redundancy, insurable employment status) are
  parameterised honestly as `Prop` fields rather than invented bright lines.
- **Schedule 3, para. 1(1) of the 1967 Act** (substituted by Redundancy Payments Act 2003,
  s. 11): Statutory lump sum equals 2 weeks of normal weekly remuneration per year of
  reckonable service from age 16, plus 1 bonus week of normal weekly remuneration.
- **Schedule 3, paras. 2-3 of the 1967 Act**: Excess service beyond whole years is
  credited pro-rata (`reckonableWeeks / 52` years).
- **Schedule 3, para. 1(2) of the 1967 Act and S.I. No. 695 of 2004, art. 2**:
  Reckonable earnings are capped at **EUR 31,200 per annum** (**EUR 600.00 per week**,
  i.e. `60_000` cents).

All monetary amounts are exact Euro cents (`Nat`). Zero floats, zero custom axioms.
Note: Schedule 3, para. 4A allows a missed s. 4(2)(a) minimum notice period to count
towards the 104-week threshold where ordered, and Schedule 3, paras. 8-10 exclude
certain absences in the final 3 years; callers supply net reckonable weeks after
applying those continuity rules.
-/

namespace IeLaw.Statutes.Employment.RedundancyPayments

def weeksPerYear : Nat := 52
def requisiteServiceWeeks : Nat := 104
def minReckonableAge : Nat := 16
def weeklyPayCapCents : Nat := 60_000      -- EUR 600.00 / week (S.I. No. 695 of 2004)
def annualPayCapCents : Nat := 3_120_000   -- EUR 31,200.00 / year (S.I. No. 695 of 2004)

/-- Normal weekly remuneration capped at the statutory ceiling of EUR 600.00 (`60_000` cents). -/
def cappedWeeklyPayCents (weeklyPayCents : Nat) : Nat :=
  Nat.min weeklyPayCents weeklyPayCapCents

/-- Statutory redundancy lump sum in Euro cents under Schedule 3, paras. 1-3 of the
    Redundancy Payments Act 1967 (with S.I. No. 695 of 2004 cap).
    - Below 104 weeks of continuous reckonable service from age 16: EUR 0.
    - At or above 104 weeks: `(2 * (serviceWeeks / 52) + 1) * cappedWeeklyPayCents`
      computed pro-rata in exact integer cents as `((2 * serviceWeeks + 52) * w) / 52`.
    On exact multiples of 52 weeks (`serviceWeeks = 52 * y`), this equals
    `(2 * y + 1) * cappedWeeklyPayCents` with zero rounding remainder. -/
def statutoryLumpSumCents (serviceWeeks weeklyPayCents : Nat) : Nat :=
  if serviceWeeks < requisiteServiceWeeks then
    0
  else
    let w := cappedWeeklyPayCents weeklyPayCents
    ((2 * serviceWeeks + weeksPerYear) * w) / weeksPerYear

/-- Eligibility structure for s. 7(1) and s. 7(5) of the 1967 Act, keeping factual
    and legal judgment criteria (`genuineRedundancy`, `insurableEmployment`) explicit. -/
structure RedundancyClaim where
  ageAtTermination : Nat
  reckonableWeeksFrom16 : Nat
  weeklyPayCents : Nat
  genuineRedundancy : Prop
  insurableEmployment : Prop

/-- Section 7(1) & s. 7(5): Statutory eligibility predicate. -/
def RedundancyClaim.isEligible (c : RedundancyClaim) : Prop :=
  c.ageAtTermination ≥ minReckonableAge ∧
  c.reckonableWeeksFrom16 ≥ requisiteServiceWeeks ∧
  c.genuineRedundancy ∧
  c.insurableEmployment

/-- T1 (S.I. No. 695 of 2004 Consistency): The statutory annual ceiling of EUR 31,200
    is exactly 52 times the EUR 600 weekly ceiling. -/
theorem annual_cap_equals_52_weekly_caps :
    annualPayCapCents = weeksPerYear * weeklyPayCapCents := by
  decide

/-- T2 (Exact Whole-Year Formula): For any `y ≥ 2` whole years of reckonable service,
    the pro-rata formula reduces identically to `(2 * y + 1) * cappedWeeklyPayCents`. -/
theorem lump_sum_exact_whole_years (y weeklyPayCents : Nat) (hy : 2 ≤ y) :
    statutoryLumpSumCents (weeksPerYear * y) weeklyPayCents =
      (2 * y + 1) * cappedWeeklyPayCents weeklyPayCents := by
  unfold statutoryLumpSumCents requisiteServiceWeeks weeksPerYear
  have hNotLt : ¬ (52 * y < 104) := by omega
  simp only [hNotLt, ↓reduceIte]
  have hFactor : 2 * (52 * y) + 52 = (2 * y + 1) * 52 := by omega
  rw [hFactor, Nat.mul_right_comm]
  exact Nat.mul_div_cancel _ (by decide : 0 < 52)

/-- T3 (EUR 600 Weekly Pay Cap Binds): For any employee earning EUR 600/week or more,
    additional weekly earnings produce zero additional statutory redundancy pay. -/
theorem weekly_pay_cap_binds (serviceWeeks weeklyPayCents : Nat)
    (hCap : weeklyPayCapCents ≤ weeklyPayCents) :
    statutoryLumpSumCents serviceWeeks weeklyPayCents =
      statutoryLumpSumCents serviceWeeks weeklyPayCapCents := by
  unfold statutoryLumpSumCents cappedWeeklyPayCents
  have hMin : Nat.min weeklyPayCents weeklyPayCapCents = weeklyPayCapCents :=
    Nat.min_eq_right hCap
  have hMinSelf : Nat.min weeklyPayCapCents weeklyPayCapCents = weeklyPayCapCents :=
    Nat.min_self weeklyPayCapCents
  rw [hMin, hMinSelf]

/-- T4 (Global Upper Bound from the EUR 600 Cap): For every service length and every
    wage level, statutory redundancy never exceeds the payout at the EUR 600 ceiling. -/
theorem lump_sum_bounded_by_cap (serviceWeeks weeklyPayCents : Nat) :
    statutoryLumpSumCents serviceWeeks weeklyPayCents ≤
      statutoryLumpSumCents serviceWeeks weeklyPayCapCents := by
  unfold statutoryLumpSumCents cappedWeeklyPayCents
  split
  · exact Nat.le_refl 0
  · apply Nat.div_le_div_right
    apply Nat.mul_le_mul_left
    simp only [Nat.min_def]
    split <;> split <;> omega

/-- T5 (Service Cliff Below 104 Weeks): Any service length strictly below 104 weeks
    yields exactly EUR 0 statutory redundancy, regardless of pay. -/
theorem below_104_weeks_gets_zero (serviceWeeks weeklyPayCents : Nat)
    (hLt : serviceWeeks < requisiteServiceWeeks) :
    statutoryLumpSumCents serviceWeeks weeklyPayCents = 0 := by
  unfold statutoryLumpSumCents
  simp [hLt]

/-- T6 (Exact Service Cliff at 104 Weeks): Crossing from 103 weeks to 104 weeks
    jumps statutory redundancy from EUR 0 directly to 5 weeks of capped pay
    (a EUR 3,000.00 cliff for any employee at or above the EUR 600 cap). -/
theorem service_cliff_at_104_weeks (weeklyPayCents : Nat) :
    statutoryLumpSumCents 103 weeklyPayCents = 0 ∧
    statutoryLumpSumCents 104 weeklyPayCents = 5 * cappedWeeklyPayCents weeklyPayCents := by
  constructor
  · exact below_104_weeks_gets_zero 103 weeklyPayCents (by decide)
  · have h := lump_sum_exact_whole_years 2 weeklyPayCents (by decide)
    simpa [weeksPerYear] using h

/-- T7 (Concrete EUR 3,000 Cliff vs Week-105 Marginal Gain): At the EUR 600 cap,
    crossing week 103 to week 104 jumps payout by EUR 3,000.00 (`300_000` cents),
    whereas the next week (104 to 105) adds only EUR 23.07 (`2_307` cents). -/
theorem cliff_at_104_vs_marginal_week_at_cap :
    statutoryLumpSumCents 103 60_000 = 0 ∧
    statutoryLumpSumCents 104 60_000 = 300_000 ∧
    statutoryLumpSumCents 105 60_000 - statutoryLumpSumCents 104 60_000 = 2_307 := by
  decide

/-- T8 (Conformance with Official Citizens Information / DETE Worked Examples):
    At or above EUR 600/wk: 2 years -> EUR 3,000; 5 years -> EUR 6,600; 10 years -> EUR 12,600
    (and EUR 1,200/wk over 10 years still yields EUR 12,600 due to the cap). -/
theorem official_worked_examples :
    statutoryLumpSumCents (2 * 52) 60_000 = 300_000 ∧
    statutoryLumpSumCents (5 * 52) 60_000 = 660_000 ∧
    statutoryLumpSumCents (10 * 52) 60_000 = 1_260_000 ∧
    statutoryLumpSumCents (10 * 52) 120_000 = 1_260_000 := by
  decide

/-- T9 (Monotonicity in Service): More reckonable weeks never reduces the statutory
    redundancy lump sum. -/
theorem lump_sum_monotone_in_service (s1 s2 pay : Nat) (h : s1 ≤ s2) :
    statutoryLumpSumCents s1 pay ≤ statutoryLumpSumCents s2 pay := by
  unfold statutoryLumpSumCents
  split
  · exact Nat.zero_le _
  · split
    · omega
    · apply Nat.div_le_div_right
      apply Nat.mul_le_mul_right
      omega

/-- T10 (Monotonicity in Pay): Higher weekly pay never reduces the statutory
    redundancy lump sum. -/
theorem lump_sum_monotone_in_pay (s p1 p2 : Nat) (h : p1 ≤ p2) :
    statutoryLumpSumCents s p1 ≤ statutoryLumpSumCents s p2 := by
  unfold statutoryLumpSumCents cappedWeeklyPayCents
  split
  · exact Nat.le_refl 0
  · apply Nat.div_le_div_right
    apply Nat.mul_le_mul_left
    simp only [Nat.min_def]
    split <;> split <;> omega

/-- T11 (Eligibility Implies Non-Zero Entitlement When Pay Is Positive): Any eligible
    claimant with positive weekly pay receives at least 5 weeks of capped pay. -/
theorem eligible_claim_gets_at_least_five_capped_weeks (c : RedundancyClaim)
    (hElig : c.isEligible) :
    5 * cappedWeeklyPayCents c.weeklyPayCents ≤
      statutoryLumpSumCents c.reckonableWeeksFrom16 c.weeklyPayCents := by
  have h104 : 104 ≤ c.reckonableWeeksFrom16 := hElig.2.1
  have hMono := lump_sum_monotone_in_service 104 c.reckonableWeeksFrom16 c.weeklyPayCents h104
  rw [(service_cliff_at_104_weeks c.weeklyPayCents).2] at hMono
  exact hMono

end IeLaw.Statutes.Employment.RedundancyPayments
