/-!
# IeLaw.Statutes.WorkingTime1997

Executable Lean 4 formalization of the everyday working-time rules of the
**Organisation of Working Time Act 1997 (No. 20 of 1997)**, grounded verbatim in the
Law Reform Commission Revised Act updated to **20 January 2025**:
- **s. 11** — daily rest: ≥ 11 consecutive hours in each 24-hour period.
- **s. 12** — rest breaks: ≥ 15 min past 4h 30m (s. 12(1)), ≥ 30 min past 6h (s. 12(2), may
  include the 15-min break); end-of-day break excluded (s. 12(4)).
- **s. 13(2)** — weekly rest: ≥ 24 consecutive hours immediately preceded by an 11-hour daily rest (35h).
- **s. 15(1)** — max 48-hour weekly average over a 4-month (≤ 17-week) reference period.
- **s. 19(1)** — annual leave, greatest of: (a) 4 working weeks at ≥ 1,365h, (b) ⅓ working week per
  month with ≥ 117h, (c) 8% of hours worked capped at 4 working weeks.

All durations are exact integer **minutes (`Nat`)**; zero custom axioms.
-/

namespace IeLaw.Statutes.WorkingTime1997

def dayMin : Nat := 24 * 60
def dailyRestMin : Nat := 11 * 60
def s12WorkMax1Min : Nat := 4 * 60 + 30
def s12Break1Min : Nat := 15
def s12WorkMax2Min : Nat := 6 * 60
def s12Break2Min : Nat := 30
def weekMin : Nat := 7 * 24 * 60
def weeklyRestMin : Nat := 24 * 60
def maxAvgWeeklyHours : Nat := 48
def maxWeeksIn4Months : Nat := 17
def s19ThresholdMin : Nat := 1365 * 60
def s19MonthMin : Nat := 117 * 60
def s19Percent : Nat := 8
def s19Weeks : Nat := 4
def workingWeekMin : Nat := 5 * 8 * 60

structure Shift where
  workMin    : Nat
  breakMin   : Nat
  breakAtEnd : Bool
  deriving DecidableEq, Repr

def Shift.s12Ok (s : Shift) : Prop :=
  (s.workMin ≤ s12WorkMax1Min ∨ (s.breakAtEnd = false ∧ s12Break1Min ≤ s.breakMin)) ∧
  (s.workMin ≤ s12WorkMax2Min ∨ (s.breakAtEnd = false ∧ s12Break2Min ≤ s.breakMin))

instance (s : Shift) : Decidable s.s12Ok := by
  unfold Shift.s12Ok
  infer_instance

def leaveMethodA (ww hoursWorkedMin : Nat) : Nat :=
  if s19ThresholdMin ≤ hoursWorkedMin then s19Weeks * ww else 0

def leaveMethodB (ww qualifyingMonths : Nat) : Nat :=
  qualifyingMonths * (ww / 3)

def leaveMethodC (ww hoursWorkedMin : Nat) : Nat :=
  min (hoursWorkedMin * s19Percent / 100) (s19Weeks * ww)

def annualLeave (ww hoursWorkedMin qualifyingMonths : Nat) : Nat :=
  max (leaveMethodA ww hoursWorkedMin)
    (max (leaveMethodB ww qualifyingMonths) (leaveMethodC ww hoursWorkedMin))

def within48hAvg (weeks totalMin : Nat) : Prop :=
  totalMin ≤ maxAvgWeeklyHours * 60 * weeks

theorem s11_daily_rest_caps_work_at_13h (work rest : Nat)
    (htotal : work + rest ≤ dayMin) (hrest : dailyRestMin ≤ rest) :
    work ≤ 13 * 60 := by
  unfold dayMin dailyRestMin at *
  omega

theorem s12_past_6h_needs_30min_break (w b : Nat) (e : Bool)
    (hw : s12WorkMax2Min < w) (h : Shift.s12Ok ⟨w, b, e⟩) :
    e = false ∧ s12Break2Min ≤ b := by
  simp only [Shift.s12Ok] at h
  rcases h.2 with h2 | h2
  · unfold s12WorkMax2Min at hw h2; omega
  · exact h2

theorem s12_single_30min_break_satisfies_both_rungs : Shift.s12Ok ⟨400, 30, false⟩ := by
  decide

theorem s12_end_of_day_break_does_not_count : ¬ Shift.s12Ok ⟨400, 30, true⟩ := by
  decide

theorem s13_weekly_rest_plus_daily_rest_is_35h (weekly daily : Nat)
    (hw : weeklyRestMin ≤ weekly) (hd : dailyRestMin ≤ daily) :
    35 * 60 ≤ weekly + daily := by
  unfold weeklyRestMin dailyRestMin at *
  omega

theorem s15_max_13h_days_in_4_month_reference_period :
    62 * 13 ≤ maxAvgWeeklyHours * maxWeeksIn4Months ∧
    63 * 13 > maxAvgWeeklyHours * maxWeeksIn4Months := by
  decide

/-- **s. 19(1) 1,365-hour annual-leave cliff:** working 1 extra minute (1,364h 59m → 1,365h 00m)
    jumps paid annual leave from 6,551 min (~109.2h) to 9,600 min (160h) = **+50.8 hours**! -/
theorem s19_1365h_cliff :
    annualLeave workingWeekMin 81899 0 = 6551 ∧
    annualLeave workingWeekMin 81900 0 = s19Weeks * workingWeekMin ∧
    annualLeave workingWeekMin 81899 0 < annualLeave workingWeekMin 81900 0 := by
  decide

theorem s19_methods_diverge_1365h_to_2000h (h : Nat) (h1 : s19ThresholdMin ≤ h)
    (h2 : h < 120000) :
    leaveMethodC workingWeekMin h < s19Weeks * workingWeekMin ∧
    leaveMethodA workingWeekMin h = s19Weeks * workingWeekMin := by
  have hA : leaveMethodA workingWeekMin h = s19Weeks * workingWeekMin := by
    unfold leaveMethodA s19Weeks
    split
    · rfl
    · unfold s19ThresholdMin at h1; omega
  have hC : leaveMethodC workingWeekMin h < s19Weeks * workingWeekMin := by
    unfold leaveMethodC s19Percent s19Weeks workingWeekMin
    omega
  exact ⟨hC, hA⟩

theorem s19_methods_agree_from_2000h (h : Nat) (hh : 120000 ≤ h) :
    leaveMethodC workingWeekMin h = s19Weeks * workingWeekMin := by
  unfold leaveMethodC s19Percent s19Weeks workingWeekMin
  omega

theorem s19_twelve_months_equal_four_weeks :
    12 * (workingWeekMin / 3) = s19Weeks * workingWeekMin ∧
    s19ThresholdMin ≤ 12 * s19MonthMin := by
  decide

end IeLaw.Statutes.WorkingTime1997
