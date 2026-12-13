/-!
# Statutory redundancy service and lump sums

Redundancy Payments Act 1967 (No. 21, revised to 3 July 2023), ss. 7, 12 and Schedule 3
https://revisedacts.lawreform.ie/eli/1967/act/21/revised/en/html
Schedule 3 paras. 1 to 3 as substituted by Redundancy Payments Act 2003 s. 11
https://www.irishstatutebook.ie/eli/2003/act/14/section/11/enacted/en/html
Redundancy Payments Act 1979 (No. 7) s. 4(2) and S.I. 695/2004 art. 2, from 1 January 2005
https://revisedacts.lawreform.ie/eli/1979/act/7/revised/en/html
https://www.irishstatutebook.ie/eli/2004/si/695/made/en/print
The Department confirms the weekly ceiling and formula
https://enterprise.gov.ie/en/what-we-do/workplace-and-skills/redundancy-payments/

Section 7(5) tests 104 continuous weeks from age 16. The lump sum instead uses
reckonable service from 16. Callers apply the continuity rules (including any
para. 4A order for missed notice) and the separate reckonability rules in paras.
7 to 12. For example, lay-off can preserve continuity under para. 5 while para.
8(c) excludes the absence in the final three years from reckonable service.

Schedule 3 gives two weeks' normal remuneration per reckonable year plus one
bonus week. Para. 3 divides weeks by 52 and para. 2 credits excess days pro rata.
Here a day contributes one seventh of a week, with a single floor to cents at the
end. These are calculation conventions. All examples below are our calculations.
Normal weekly remuneration, insurance, qualifying events, notices, time limits
and any other bars to recovery must be determined separately.
-/

namespace IeLaw.Statutes.Employment.RedundancyPayments

def weeksPerYear : Nat := 52
def requisiteServiceWeeks : Nat := 104
def weeklyPayCapCents : Nat := 60_000
def annualPayCapCents : Nat := 3_120_000

/-- Normal weekly remuneration capped at €600. -/
def cappedWeeklyPayCents (weeklyPayCents : Nat) : Nat :=
  Nat.min weeklyPayCents weeklyPayCapCents

/-- Section 7 service test and Schedule 3 calculation assuming all other conditions.
    Both service counts start at age 16. Only the first is measured in complete weeks. -/
def lumpSumForServiceCents (continuousWeeks reckonableDays weeklyPayCents : Nat) : Nat :=
  if continuousWeeks < requisiteServiceWeeks then 0
  else
    let daysPerYear := 7 * weeksPerYear
    ((2 * reckonableDays + daysPerYear) * cappedWeeklyPayCents weeklyPayCents) / daysPerYear

/-- Whole-week examples only, with every day of continuous service reckonable.
    Use `lumpSumForServiceCents` for exclusions or excess days. -/
def statutoryLumpSumCents (serviceWeeks weeklyPayCents : Nat) : Nat :=
  lumpSumForServiceCents serviceWeeks (7 * serviceWeeks) weeklyPayCents

/-- Inputs for the s. 7 tests. Supply the s. 7(1)(b) insurance test including its
    alternative route, and the complete conditions for each applicable event. -/
structure RedundancyClaim where
  continuousWeeksFrom16 : Nat
  reckonableDaysFrom16 : Nat
  weeklyPayCents : Nat
  dismissedForRedundancy : Prop
  qualifyingLayoffOrShortTime : Prop
  insurableEmployment : Prop

/-- Section 7(1) and (5) only. The second route includes the s. 7(3) minimum
    period and the applicable claim and counter-notice conditions. -/
def RedundancyClaim.isEligible (c : RedundancyClaim) : Prop :=
  requisiteServiceWeeks ≤ c.continuousWeeksFrom16 ∧
  (c.dismissedForRedundancy ∨ c.qualifyingLayoffOrShortTime) ∧ c.insurableEmployment

/-- The annual and weekly caps agree under the Schedule 3 divisor. -/
theorem annual_cap_equals_52_weekly_caps :
    annualPayCapCents = weeksPerYear * weeklyPayCapCents := by decide

/-- For whole reckonable years, the bonus week and two weeks per year are exact. -/
theorem lump_sum_exact_whole_years (y weeklyPayCents : Nat) (hy : 2 ≤ y) :
    statutoryLumpSumCents (weeksPerYear * y) weeklyPayCents =
      (2 * y + 1) * cappedWeeklyPayCents weeklyPayCents := by
  unfold statutoryLumpSumCents lumpSumForServiceCents requisiteServiceWeeks weeksPerYear
  rw [ite_eq_right (by omega)]
  have hFactor : 2 * (7 * (52 * y)) + 7 * 52 = (2 * y + 1) * (7 * 52) := by omega
  dsimp only
  rw [hFactor, Nat.mul_right_comm]
  exact Nat.mul_div_cancel _ (by decide : 0 < 7 * 52)

/-- Additional earnings above the cap cannot increase the payment. -/
theorem weekly_pay_cap_binds (continuousWeeks reckonableDays pay : Nat)
    (hCap : weeklyPayCapCents ≤ pay) :
    lumpSumForServiceCents continuousWeeks reckonableDays pay =
      lumpSumForServiceCents continuousWeeks reckonableDays weeklyPayCapCents := by
  simp [lumpSumForServiceCents, cappedWeeklyPayCents, Nat.min_eq_right hCap]

/-- At fixed service, a pay rise never reduces the lump sum. -/
theorem lump_sum_monotone_in_pay (w d p1 p2 : Nat) (h : p1 ≤ p2) :
    lumpSumForServiceCents w d p1 ≤ lumpSumForServiceCents w d p2 := by
  unfold lumpSumForServiceCents cappedWeeklyPayCents
  split
  · exact Nat.le_refl _
  · apply Nat.div_le_div_right
    apply Nat.mul_le_mul_left
    simp only [Nat.min_def]
    split <;> split <;> omega

/-- The payout at the cap is an upper bound at any given service counts. -/
theorem lump_sum_bounded_by_cap (w d pay : Nat) :
    lumpSumForServiceCents w d pay ≤ lumpSumForServiceCents w d weeklyPayCapCents := by
  rcases Nat.le_total pay weeklyPayCapCents with h | h
  · exact lump_sum_monotone_in_pay w d _ _ h
  · exact Nat.le_of_eq (weekly_pay_cap_binds w d pay h)

/-- Below 104 continuous weeks the other service count cannot create a payment. -/
theorem below_104_weeks_gets_zero (w d pay : Nat) (hLt : w < requisiteServiceWeeks) :
    lumpSumForServiceCents w d pay = 0 := by
  simp [lumpSumForServiceCents, hLt]

/-- If all service counts for both tests, week 104 gives five weeks of capped pay. -/
theorem service_cliff_at_104_weeks (weeklyPayCents : Nat) :
    statutoryLumpSumCents 103 weeklyPayCents = 0 ∧
    statutoryLumpSumCents 104 weeklyPayCents = 5 * cappedWeeklyPayCents weeklyPayCents :=
  ⟨below_104_weeks_gets_zero 103 _ _ (by decide), lump_sum_exact_whole_years 2 _ (by decide)⟩

/-- With fully reckonable service at the cap, week 104 gives €3,000 and
    week 105 adds €23.07 after flooring. -/
theorem cliff_at_104_vs_marginal_week_at_cap :
    statutoryLumpSumCents 103 60_000 = 0 ∧
    statutoryLumpSumCents 104 60_000 = 300_000 ∧
    statutoryLumpSumCents 105 60_000 - statutoryLumpSumCents 104 60_000 = 2_307 := by
  decide

/-- Calculations at and above the cap for 2, 5 and 10 fully reckonable 52-week years. -/
theorem capped_lump_sum_examples :
    statutoryLumpSumCents (2 * 52) 60_000 = 300_000 ∧
    statutoryLumpSumCents (5 * 52) 60_000 = 660_000 ∧
    statutoryLumpSumCents (10 * 52) 60_000 = 1_260_000 ∧
    statutoryLumpSumCents (10 * 52) 120_000 = 1_260_000 := by
  decide

/-- Increasing either service count while holding the other fixed cannot reduce payment. -/
theorem lump_sum_monotone_in_service (w1 w2 d1 d2 pay : Nat) (hw : w1 ≤ w2) (hd : d1 ≤ d2) :
    lumpSumForServiceCents w1 d1 pay ≤ lumpSumForServiceCents w2 d2 pay := by
  unfold lumpSumForServiceCents
  split
  · exact Nat.zero_le _
  · split
    · omega
    · apply Nat.div_le_div_right
      apply Nat.mul_le_mul_right
      omega

/-- The five-week bound requires 104 reckonable weeks as well as qualification. -/
theorem five_capped_weeks_with_104_reckonable_weeks (c : RedundancyClaim)
    (hElig : c.isEligible) (hd : 7 * 104 ≤ c.reckonableDaysFrom16) :
    5 * cappedWeeklyPayCents c.weeklyPayCents ≤
      lumpSumForServiceCents c.continuousWeeksFrom16 c.reckonableDaysFrom16 c.weeklyPayCents := by
  rw [← (service_cliff_at_104_weeks c.weeklyPayCents).2]
  exact lump_sum_monotone_in_service _ _ _ _ _ hElig.1 hd

/-- Four excluded weeks leave €2,907.69 at the cap despite 104 continuous weeks.
    One extra reckonable day raises the result to €2,910.98. -/
theorem excluded_weeks_and_excess_day :
    lumpSumForServiceCents 104 (7 * 100) 60_000 = 290_769 ∧
    lumpSumForServiceCents 104 (7 * 100 + 1) 60_000 = 291_098 := by decide

end IeLaw.Statutes.Employment.RedundancyPayments
