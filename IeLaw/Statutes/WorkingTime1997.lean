/-!
# IeLaw.Statutes.WorkingTime1997

Formalization of core arithmetic rules of the **Organisation of Working Time Act 1997**
(No. 20 of 1997, consolidated LRC Revised Act):
- **s. 11**: Minimum daily rest period of 11 consecutive hours in each 24-hour period.
- **s. 12**: Mandatory rest breaks (15 min after 4h 30m; 30 min after 6h; s. 12(4) prohibits
  satisfying a statutory break at the end of the working day). Note: retail-shop s. 12(3)
  variations and shift-interior placement are outside this arithmetic fragment.
- **s. 13**: Weekly rest period of 24 consecutive hours preceded by an s. 11 daily rest (35h total).
- **s. 15**: Maximum average working week of 48 hours over the reference period (s. 15(1)(c):
  standard 4 calendar months = 120–123 days; 6- and 12-month derogations excluded).
- **s. 19(1)**: Annual leave entitlement — parameterized by the employee's *own* normal
  working week (`workingWeekMin`) and `changedEmployment : Bool` (s. 19(1)(a) excludes leave
  years in which the employee changes employment; s. 19(1A) certified sick-leave accrual is
  outside this pure worked-hours fragment).

Key findings proved with standard axioms only:
1. For a **steady 52-week part-timer** working ~1,365h/yr (26h 15m/wk), s. 19(1)(a) and
   s. 19(1)(c) give the **exact same entitlement** (`s19_no_cliff_for_steady_part_timer` — no cliff!).
2. A **+50h 49m statutory jump** at 1,365h occurs specifically for a **40h/week employee who
   works part of the leave year without changing employment** (`s19_cliff_for_part_year_full_timer`).
3. Connected directly to `within48hAvg`, the maximum number of lawful 13-hour days over a
   standard 4-month reference period is **62–64 days** depending on exact calendar length
   (120–123 days).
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

/-- Section 12(1)–(4): Break compliance predicate. -/
def Shift.s12Ok (sh : Shift) : Prop :=
  (sh.workMin > s12Tier1WorkMin → sh.breakAtEnd = false ∧ sh.breakMin ≥ s12Tier1BreakMin) ∧
  (sh.workMin > s12Tier2WorkMin → sh.breakAtEnd = false ∧ sh.breakMin ≥ s12Tier2BreakMin)

instance (sh : Shift) : Decidable sh.s12Ok := by
  unfold Shift.s12Ok
  infer_instance

/-- Section 15(1): Average weekly working time over a reference period of `periodDays` days
    does not exceed 48 hours/week: `(totalWorkMin / (periodDays / 7)) ≤ 2880`, written
    in exact integer cross-multiplication as `totalWorkMin * 7 ≤ s15MaxAvgWeekMin * periodDays`. -/
def within48hAvg (totalWorkMin periodDays : Nat) : Prop :=
  totalWorkMin * 7 ≤ s15MaxAvgWeekMin * periodDays

instance (w d : Nat) : Decidable (within48hAvg w d) := by
  unfold within48hAvg
  infer_instance

/-- Section 19(1)(a) & (c): Statutory annual leave in minutes, parameterized by the employee's
    own normal working week `workingWeekMin` and whether they changed employment during the
    leave year (`changedEmployment`). -/
def s19LeaveMin (workingWeekMin hoursWorkedMin : Nat) (changedEmployment : Bool) : Nat :=
  let fourWeeks := 4 * workingWeekMin
  let eightPctCapped := Nat.min ((hoursWorkedMin * 8) / 100) fourWeeks
  if changedEmployment = false ∧ hoursWorkedMin ≥ s19ThresholdMin then
    fourWeeks
  else
    eightPctCapped

/-- T1 (s. 11): 11 consecutive hours of daily rest caps total work in any 24h window at 13h (780 min). -/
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

/-- T5 (ss. 11 & 15): Connected directly to `within48hAvg`, over a 4-calendar-month reference
    period of 120 days (e.g. Feb–May non-leap), 63 full 13-hour days comply while 64 violate 48h/wk;
    over 122 days (e.g. Mar–Jun), 64 comply while 65 violate 48h/wk. -/
theorem s15_max_13h_days_connected_to_within48hAvg :
    (within48hAvg (63 * 780) 120 ∧ ¬ within48hAvg (64 * 780) 120) ∧
    (within48hAvg (64 * 780) 122 ∧ ¬ within48hAvg (65 * 780) 122) ∧
    (within48hAvg (64 * 780) 123 ∧ ¬ within48hAvg (65 * 780) 123) := by
  decide

/-- T6 (s. 19(1) — Steady Part-Timer Has NO Cliff):
    For a steady 52-week part-timer whose normal working week is 26h 15m (1,575 min, ~1,365h/yr),
    crossing 1,364h 59m → 1,365h produces ZERO jump because 8% is already capped at 4 working weeks (105h). -/
theorem s19_no_cliff_for_steady_part_timer :
    s19LeaveMin 1575 81899 false = 6300 ∧
    s19LeaveMin 1575 81900 false = 6300 := by
  decide

/-- T7 (s. 19(1) — Narrow Part-Year Full-Timer Threshold Jump):
    For a 40h/week employee (2,400 min/wk) who works part of the leave year without changing
    employment, crossing 1,364h 59m (81,899 min) → 1,365h (81,900 min) jumps leave from
    109h 11m (6,551 min, s. 19(1)(c)) to 160h 00m (9,600 min, s. 19(1)(a)) — +3,049 min (+50h 49m). -/
theorem s19_cliff_for_part_year_full_timer :
    s19LeaveMin 2400 81899 false = 6551 ∧
    s19LeaveMin 2400 81900 false = 9600 ∧
    s19LeaveMin 2400 81900 false - s19LeaveMin 2400 81899 false = 3049 := by
  decide

/-- T8 (s. 19(1)(a) Change-of-Employment Exclusion):
    If an employee changes employment during the leave year, s. 19(1)(a) does not apply and
    annual leave remains on the s. 19(1)(c) 8%-capped formula even at 1,365 hours. -/
theorem s19_changed_employment_blocks_method_a (w h : Nat) :
    s19LeaveMin w h true = Nat.min ((h * 8) / 100) (4 * w) := by
  unfold s19LeaveMin
  simp

/-- T9 (s. 19(1) Cap): Statutory leave under s. 19(1)(a)/(c) never exceeds 4 working weeks. -/
theorem s19_never_exceeds_four_working_weeks (w h : Nat) (chg : Bool) :
    s19LeaveMin w h chg ≤ 4 * w := by
  unfold s19LeaveMin
  split
  · exact Nat.le_refl _
  · exact Nat.min_le_right _ _

end IeLaw.Statutes.WorkingTime1997
