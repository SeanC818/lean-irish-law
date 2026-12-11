/-!
# IeLaw.Statutes.WorkingTime1997

Formalization of core arithmetic rules of the **Organisation of Working Time Act 1997**
(No. 20 of 1997, consolidated LRC Revised Act):
- **s. 11**: Minimum daily rest period of 11 consecutive hours in each 24-hour period
  (bounding the non-rest window at 13h = 780 min before subtracting unpaid s. 12 breaks).
- **s. 12**: Mandatory rest breaks (15 min after 4h 30m; 30 min after 6h; s. 12(4) prohibits
  satisfying a statutory break at the end of the working day). Note: retail-shop s. 12(3)
  variations and shift-interior timing are outside this total-minutes fragment.
- **s. 13**: Weekly rest period of 24 consecutive hours preceded by an s. 11 daily rest (35h total).
- **s. 15(1)(a)**: Maximum average working week of 48 hours over the standard 4-calendar-month
  reference period (120–123 days; s. 15(1)(b) 6-month & s. 15(1)(c) collective-agreement periods
  outside this fragment).
- **s. 19(1)(a)–(c) + greatest-entitlement proviso**: Complete three-limb annual leave model
  parameterized by the employee's own normal working week (`workingWeekMin`), total hours worked
  (`hoursWorkedMin`), number of qualifying months with ≥ 117h (`qualifyingMonths117`), and
  `changedEmployment : Bool` (noting s. 19(1A) certified sick-leave accrual separately):
  - **(a)** `4 * workingWeekMin` if `hoursWorkedMin ≥ 1,365h` and `changedEmployment = false`
  - **(b)** `min (qualifyingMonths117 * workingWeekMin / 3) (4 * workingWeekMin)` (1/3 working week per qualifying month)
  - **(c)** `min (hoursWorkedMin * 8 / 100) (4 * workingWeekMin)` (8% of hours worked, capped at 4 working weeks)
  - Proviso: the employee receives the **maximum** of all applicable limbs.
-/

namespace IeLaw.Statutes.WorkingTime1997

def dayMin           : Nat := 24 * 60   -- 1440 min
def s11DailyRestMin  : Nat := 11 * 60   -- 660 min
def s12Tier1WorkMin  : Nat := 270       -- 4h 30m
def s12Tier1BreakMin : Nat := 15
def s12Tier2WorkMin  : Nat := 360       -- 6h 00m
def s12Tier2BreakMin : Nat := 30
def s13WeeklyRestMin : Nat := 24 * 60   -- 1440 min
def s15MaxAvgWeekMin : Nat := 48 * 60   -- 2880 min
def s19ThresholdMin  : Nat := 1365 * 60 -- 81900 min (1,365 hours)

structure Shift where
  workMin      : Nat
  breakMin     : Nat
  breakAtEnd   : Bool := false
  deriving DecidableEq, Repr

/-- Section 12(1)–(4): Break duration & non-end-of-day compliance predicate. -/
def Shift.s12Ok (sh : Shift) : Prop :=
  (sh.workMin > s12Tier1WorkMin → sh.breakAtEnd = false ∧ sh.breakMin ≥ s12Tier1BreakMin) ∧
  (sh.workMin > s12Tier2WorkMin → sh.breakAtEnd = false ∧ sh.breakMin ≥ s12Tier2BreakMin)

instance (sh : Shift) : Decidable sh.s12Ok := by
  unfold Shift.s12Ok
  infer_instance

/-- Section 15(1)(a): Average weekly working time over a reference period of `periodDays` days
    does not exceed 48 hours/week: `totalWorkMin * 7 ≤ s15MaxAvgWeekMin * periodDays`. -/
def within48hAvg (totalWorkMin periodDays : Nat) : Prop :=
  totalWorkMin * 7 ≤ s15MaxAvgWeekMin * periodDays

instance (w d : Nat) : Decidable (within48hAvg w d) := by
  unfold within48hAvg
  infer_instance

/-- Complete 3-limb OWTA 1997 s. 19(1)(a)–(c) statutory annual leave in minutes,
    applying the statutory proviso ("whichever of those periods is the greater"). -/
def s19LeaveMin (workingWeekMin hoursWorkedMin qualifyingMonths117 : Nat)
    (changedEmployment : Bool) : Nat :=
  let fourWeeks := 4 * workingWeekMin
  let methodA := if changedEmployment = false ∧ hoursWorkedMin ≥ s19ThresholdMin then fourWeeks else 0
  let methodB := Nat.min ((qualifyingMonths117 * workingWeekMin) / 3) fourWeeks
  let methodC := Nat.min ((hoursWorkedMin * 8) / 100) fourWeeks
  Nat.max methodA (Nat.max methodB methodC)

/-- T1 (s. 11): 11 consecutive hours of daily rest caps the non-rest window in 24h at 13h (780 min). -/
theorem s11_daily_rest_caps_work_at_13h (work rest : Nat)
    (hDay : work + rest ≤ dayMin)
    (hRest : rest ≥ s11DailyRestMin) :
    work ≤ 780 := by
  unfold dayMin s11DailyRestMin at *
  omega

/-- T2 (s. 12(4)): A break placed at the end of the working day never satisfies s. 12. -/
theorem s12_end_of_day_break_does_not_count :
    ¬ Shift.s12Ok ⟨400, 30, true⟩ := by
  decide

/-- T3 (s. 12): A single 30-minute mid-shift break satisfies both the 4.5h and 6h statutory rungs. -/
theorem s12_single_30min_break_satisfies_both_rungs :
    Shift.s12Ok ⟨400, 30, false⟩ := by
  decide

/-- T4 (ss. 11 & 13): Combined weekly rest (24h) + preceding daily rest (11h) = 35h (2,100 min). -/
theorem s13_weekly_rest_plus_daily_rest_is_35h (weekly daily : Nat)
    (hw : weekly ≥ s13WeeklyRestMin)
    (hd : daily ≥ s11DailyRestMin) :
    weekly + daily ≥ 2100 := by
  unfold s13WeeklyRestMin s11DailyRestMin at *
  omega

/-- T5 (ss. 11 & 15(1)(a)): Connected directly to `within48hAvg`, over every possible 4-calendar-month
    span (120, 121, 122, or 123 days), the maximum count of 780-min (13h non-rest) workdays is
    **63 days** (for 120–121d spans) or **64 days** (for 122–123d spans). -/
theorem s15_max_13h_days_connected_to_within48hAvg :
    (within48hAvg (63 * 780) 120 ∧ ¬ within48hAvg (64 * 780) 120) ∧
    (within48hAvg (63 * 780) 121 ∧ ¬ within48hAvg (64 * 780) 121) ∧
    (within48hAvg (64 * 780) 122 ∧ ¬ within48hAvg (65 * 780) 122) ∧
    (within48hAvg (64 * 780) 123 ∧ ¬ within48hAvg (65 * 780) 123) := by
  decide

/-- T6 (s. 19(1) Cap): Statutory annual leave under s. 19(1)(a)–(c) never exceeds 4 working weeks. -/
theorem s19_never_exceeds_four_working_weeks (w h m : Nat) (chg : Bool) :
    s19LeaveMin w h m chg ≤ 4 * w := by
  unfold s19LeaveMin
  dsimp only
  apply Nat.max_le.mpr
  refine ⟨?_, Nat.max_le.mpr ⟨Nat.min_le_right _ _, Nat.min_le_right _ _⟩⟩
  split
  · exact Nat.le_refl _
  · exact Nat.zero_le _

/-- T7 (s. 19(1) — Steady Part-Timer Has NO Cliff):
    For a steady 52-week part-timer (26h 15m/wk = 1,575 min/wk, any qualifying month count `m`),
    crossing 1,364h 59m → 1,365h produces ZERO jump because method (c) is already capped at 4 working weeks (105h). -/
theorem s19_no_cliff_for_steady_part_timer (m : Nat) :
    s19LeaveMin 1575 81899 m false = 6300 ∧
    s19LeaveMin 1575 81900 m false = 6300 := by
  constructor
  · apply Nat.le_antisymm
    · exact s19_never_exceeds_four_working_weeks 1575 81899 m false
    · unfold s19LeaveMin; dsimp only
      exact Nat.le_trans (by decide : 6300 ≤ Nat.min ((81899 * 8) / 100) (4 * 1575))
        (Nat.le_trans (Nat.le_max_right _ _) (Nat.le_max_right _ _))
  · apply Nat.le_antisymm
    · exact s19_never_exceeds_four_working_weeks 1575 81900 m false
    · unfold s19LeaveMin; dsimp only
      exact Nat.le_trans (by decide : 6300 ≤ Nat.min ((81900 * 8) / 100) (4 * 1575))
        (Nat.le_trans (Nat.le_max_right _ _) (Nat.le_max_right _ _))

/-- T7 (s. 19(1)(b) Reduces the Jump for 9+ Qualifying Months):
    For a 40h/wk employee with 9 qualifying months (≥ 117h each) and 1,364h 59m worked,
    method (b) grants **120h** (7,200 min) — beating method (c)'s 109h 11m (6,551 min) and
    reducing the 1,365h jump to **40h** (2,400 min). -/
theorem s19_method_b_beats_c_for_9_months :
    s19LeaveMin 2400 81899 9 false = 7200 ∧
    s19LeaveMin 2400 81900 9 false = 9600 ∧
    s19LeaveMin 2400 81900 9 false - s19LeaveMin 2400 81899 9 false = 2400 := by
  decide

/-- T8 (s. 19(1) — Exact Narrow Condition for the +50h 49m Jump):
    For a 40h/wk employee who works part of the leave year without changing employment AND
    has at most 8 qualifying months (e.g. 8 intensive months of ~170h), method (c) dominates (b)
    and crossing 1,364h 59m → 1,365h jumps leave by **+50h 49m** (3,049 min). -/
theorem s19_cliff_when_at_most_8_qualifying_months :
    s19LeaveMin 2400 81899 8 false = 6551 ∧
    s19LeaveMin 2400 81900 8 false = 9600 ∧
    s19LeaveMin 2400 81900 8 false - s19LeaveMin 2400 81899 8 false = 3049 := by
  decide

/-- T9 (s. 19(1)(a) Change-of-Employment Exclusion STILL Preserves Method (b)):
    Changing employment excludes method (a), but a 40h/wk employee with 12 qualifying months
    (≥ 117h each) STILL receives 4 full working weeks (160h = 9,600 min) under method (b). -/
theorem s19_changed_employment_still_allows_method_b :
    s19LeaveMin 2400 (1404 * 60) 12 true = 9600 := by
  decide

end IeLaw.Statutes.WorkingTime1997
