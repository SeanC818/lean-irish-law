import IeLaw.Statutes.WorkingTime1997

/-!
# IeLaw.Statutes.Employment.WorkingTimeHolidaysAndWeeklyLimit

Executable Lean 4 formalization extending `IeLaw.Statutes.WorkingTime1997` (without
modifying it) to cover public holidays and the complete s. 15 reference-period
averaging rules under the **Organisation of Working Time Act 1997** (No. 20 of 1997):
- Organisation of Working Time Act 1997, Law Reform Commission Revised Act
  (updated to 20 January 2025):
  https://revisedacts.lawreform.ie/eli/1997/act/20/revised/en/html
- Organisation of Working Time (Covid-19 Commemoration) Regulations 2022
  (S.I. No. 50 of 2022, regs. 4-5):
  https://www.irishstatutebook.ie/eli/2022/si/50/made/en/print

Statutory provisions formalized:
- **Second Schedule, para. 1 and S.I. No. 50 of 2022, regs. 4-5**: Enumeration of
  all **10 current Irish statutory public holidays**, including **St Brigid's Day**
  (prescribed from 2023 onwards as the first Monday in February, or 1 February
  itself whenever 1 February falls on a Friday). Good Friday is not a statutory
  public holiday.
- **s. 21(1)-(4)**: The four employer-determined public holiday entitlements
  (paid day off on the day, paid day off within a month, additional day of annual
  leave, or additional day's pay), the proviso omitting option (a) when the holiday
  falls on an already non-working/paid-off day, the 21-day request / 14-day notice
  default rule, and the 40-hour-in-5-weeks qualification threshold for part-time
  employees.
- **s. 15(1), (3), (4), (5)**: The 48-hour maximum average working week across all
  three statutory reference period tiers (4 months general, 6 months for Article
  17(2.1) / s. 5 sectors, and up to 12 months by Labour Court approved collective
  agreement under s. 24), together with the s. 15(4) rule excluding statutory annual
  leave, family/protective leave, and sick leave from the averaging denominator.

Reuses `WorkingTime1997.within48hAvg` and `WorkingTime1997.s15MaxAvgWeekMin` directly.
Zero custom axioms.
-/

namespace IeLaw.Statutes.Employment.WorkingTimeHolidaysAndWeeklyLimit

open IeLaw.Statutes.WorkingTime1997

/-! ### Part 1: Public Holidays (Second Schedule & S.I. No. 50 of 2022) -/

/-- The 10 current statutory public holidays in Ireland under the Second Schedule,
    para. 1 of the Organisation of Working Time Act 1997 and S.I. No. 50 of 2022. -/
inductive PublicHoliday where
  | newYearsDay         -- 1 January (Second Schedule, para. 1(f))
  | stBrigidsDay        -- First Monday in February, or 1 Feb if Friday (S.I. No. 50 of 2022, regs. 4-5)
  | stPatricksDay       -- 17 March (Second Schedule, para. 1(c))
  | easterMonday        -- Easter Monday (Second Schedule, para. 1(d))
  | mayBankHoliday      -- First Monday in May (Second Schedule, para. 1(d))
  | juneBankHoliday     -- First Monday in June (Second Schedule, para. 1(d))
  | augustBankHoliday   -- First Monday in August (Second Schedule, para. 1(d))
  | octoberBankHoliday  -- Last Monday in October (Second Schedule, para. 1(e))
  | christmasDay        -- 25 December (Second Schedule, para. 1(a))
  | stStephensDay       -- 26 December (Second Schedule, para. 1(b))
  deriving DecidableEq, Repr

/-- Complete calendar-ordered list of Ireland's 10 current statutory public holidays. -/
def allPublicHolidays : List PublicHoliday :=
  [ .newYearsDay,
    .stBrigidsDay,
    .stPatricksDay,
    .easterMonday,
    .mayBankHoliday,
    .juneBankHoliday,
    .augustBankHoliday,
    .octoberBankHoliday,
    .christmasDay,
    .stStephensDay ]

/-- Days of the week, used to resolve the St Brigid's Day Friday rule in S.I. No. 50 of 2022. -/
inductive Weekday where
  | mon | tue | wed | thu | fri | sat | sun
  deriving DecidableEq, Repr

/-- S.I. No. 50 of 2022, regs. 4-5: Day of February (1 to 7) on which the St Brigid's Day
    public holiday falls, given the weekday of 1 February in that year.
    If 1 February is a Friday, 1 February itself is prescribed; otherwise the first Monday
    in February is prescribed. -/
def stBrigidsDayOfFebruary (feb1 : Weekday) : Nat :=
  match feb1 with
  | .mon => 1
  | .tue => 7
  | .wed => 6
  | .thu => 5
  | .fri => 1
  | .sat => 3
  | .sun => 2

/-- Weekday on which the St Brigid's Day public holiday is observed under S.I. No. 50 of 2022. -/
def stBrigidsObservedWeekday (feb1 : Weekday) : Weekday :=
  match feb1 with
  | .fri => .fri
  | _ => .mon

/-- Section 21(1)(a)-(d): The four statutory forms of public holiday entitlement. -/
inductive PublicHolidayBenefit where
  | paidDayOffOnDay          -- s. 21(1)(a)
  | paidDayOffWithinMonth    -- s. 21(1)(b)
  | additionalDayAnnualLeave -- s. 21(1)(c)
  | additionalDaysPay        -- s. 21(1)(d)
  deriving DecidableEq, Repr

/-- Proviso to s. 21(1): When the public holiday falls on a day the employee would
    already be entitled to a paid day off (or is not required to work, s. 21(6)),
    option (a) (`paidDayOffOnDay`) is omitted. -/
def isPermissibleBenefit (alreadyOffDay : Bool) (b : PublicHolidayBenefit) : Bool :=
  if alreadyOffDay = true ∧ b = .paidDayOffOnDay then false else true

/-- Section 21(2)-(3): Default statutory entitlement when an employee makes a timely
    request (>= 21 days before) and the employer fails to notify a determination
    at least 14 days before the public holiday. -/
def defaultEmployerDetermination (alreadyOffDay : Bool) : PublicHolidayBenefit :=
  if alreadyOffDay then .additionalDaysPay else .paidDayOffOnDay

def partTimeQualifyingHoursIn5Weeks : Nat := 40  -- s. 21(4)

/-- Section 21(4): Qualification predicate for public holiday entitlement
    (excluding Third Schedule long-absence disqualifications).
    Full-time employees qualify immediately; part-time employees must have worked
    at least 40 hours in the 5 weeks ending on the day before the public holiday. -/
def qualifiesForPublicHoliday (isFullTime : Bool) (hoursInPrior5Weeks : Nat) : Prop :=
  isFullTime = true ∨ hoursInPrior5Weeks ≥ partTimeQualifyingHoursIn5Weeks

instance (ft : Bool) (h : Nat) : Decidable (qualifiesForPublicHoliday ft h) := by
  unfold qualifiesForPublicHoliday
  infer_instance

/-! ### Part 2: Section 15 Average 48-Hour Working Week & Reference Periods -/

/-- Section 15(1)(a)-(c) and s. 15(5): Statutory categories of averaging reference period. -/
inductive ReferencePeriodKind where
  | standard4Months             -- s. 15(1)(a): general employees (max 4 months)
  | extended6Months             -- s. 15(1)(b): Article 17(2.1) sectors / s. 5 impracticability (max 6 months)
  | collectiveAgreement12Months -- s. 15(1)(c) & s. 15(5): Labour Court approved collective agreement (max 12 months)
  deriving DecidableEq, Repr

/-- Maximum duration in calendar months permitted by s. 15(1) & s. 15(5). -/
def maxReferencePeriodMonths (k : ReferencePeriodKind) : Nat :=
  match k with
  | .standard4Months             => 4
  | .extended6Months             => 6
  | .collectiveAgreement12Months => 12

/-- Section 15(1) & s. 15(4): Average 48-hour weekly working time compliance over a
    calendar span of `totalPeriodDays` days containing `excludedLeaveDays` days of
    excluded statutory leave (minimum annual leave, maternity/adoptive/parental/carer's/
    work-life leave, or sick leave under s. 15(4)).
    Excluded leave days are removed from the averaging denominator so that leave cannot
    be used to dilute excessive working hours. -/
def s15CompliantWithExclusions (totalWorkMin totalPeriodDays excludedLeaveDays : Nat) : Prop :=
  excludedLeaveDays < totalPeriodDays ∧
  within48hAvg totalWorkMin (totalPeriodDays - excludedLeaveDays)

instance (w d e : Nat) : Decidable (s15CompliantWithExclusions w d e) := by
  unfold s15CompliantWithExclusions
  infer_instance

/-! ### Machine-Checked Statutory Theorems -/

/-- T1 (Count of Current Public Holidays = 10): Ireland has exactly 10 distinct
    statutory public holidays, including St Brigid's Day. -/
theorem public_holiday_count_is_10 :
    allPublicHolidays.length = 10 ∧
    allPublicHolidays.Nodup ∧
    PublicHoliday.stBrigidsDay ∈ allPublicHolidays := by
  refine ⟨by decide, by decide, by decide⟩

/-- T2 (Completeness of Public Holiday Enumeration): Every constructor of `PublicHoliday`
    appears in `allPublicHolidays`, and removing St Brigid's Day yields the 9 pre-2023
    Second Schedule public holidays. -/
theorem all_public_holidays_complete_and_pre2023_count_9 :
    (∀ h : PublicHoliday, h ∈ allPublicHolidays) ∧
    (allPublicHolidays.filter (fun h => decide (h ≠ .stBrigidsDay))).length = 9 := by
  constructor
  · intro h
    cases h <;> decide
  · decide

/-- T3 (S.I. No. 50 of 2022 St Brigid's Day Rule): For every weekday of 1 February,
    the St Brigid's Day public holiday falls between 1 and 7 February, falls on
    1 February if and only if 1 February is Monday or Friday, and is observed on
    a Monday in every non-Friday year. Also confirms 2023 (Wed 1 Feb -> 6 Feb) and
    2026 (Sun 1 Feb -> 2 Feb). -/
theorem st_brigids_day_rule_verified :
    (∀ d : Weekday, 1 ≤ stBrigidsDayOfFebruary d ∧ stBrigidsDayOfFebruary d ≤ 7) ∧
    (∀ d : Weekday, stBrigidsDayOfFebruary d = 1 ↔ (d = .mon ∨ d = .fri)) ∧
    (∀ d : Weekday, d ≠ .fri → stBrigidsObservedWeekday d = .mon) ∧
    stBrigidsDayOfFebruary .wed = 6 ∧
    stBrigidsDayOfFebruary .sun = 2 ∧
    stBrigidsDayOfFebruary .fri = 1 := by
  refine ⟨?_, ?_, ?_, by decide, by decide, by decide⟩
  · intro d; cases d <;> decide
  · intro d; cases d <;> decide
  · intro d hd; cases d <;> simp_all [stBrigidsObservedWeekday]

/-- T4 (Section 21(1)-(3) Proviso Soundness): The statutory default determination
    when an employer fails to respond to a timely request is always permissible
    under the s. 21(1) proviso, and option (a) is barred whenever the holiday falls
    on an already non-working day. -/
theorem s21_default_determination_always_permissible (alreadyOff : Bool) :
    isPermissibleBenefit alreadyOff (defaultEmployerDetermination alreadyOff) = true ∧
    isPermissibleBenefit true .paidDayOffOnDay = false := by
  cases alreadyOff <;> decide

/-- T5 (Section 21(4) Part-Time 40-Hour Qualification Cliff): Full-time employees
    qualify with 0 prior hours; part-time employees fail at 39 hours in the prior
    5 weeks and qualify at 40 hours. -/
theorem s21_part_time_cliff_at_40_hours :
    qualifiesForPublicHoliday true 0 ∧
    ¬ qualifiesForPublicHoliday false 39 ∧
    qualifiesForPublicHoliday false 40 := by
  decide

/-- T6 (Section 15 Reference Period Tier Hierarchy): Standard (4 months) < Extended
    (6 months) < Labour Court Approved Collective Agreement (12 months). -/
theorem s15_reference_period_hierarchy :
    maxReferencePeriodMonths .standard4Months = 4 ∧
    maxReferencePeriodMonths .extended6Months = 6 ∧
    maxReferencePeriodMonths .collectiveAgreement12Months = 12 ∧
    maxReferencePeriodMonths .standard4Months < maxReferencePeriodMonths .extended6Months ∧
    maxReferencePeriodMonths .extended6Months < maxReferencePeriodMonths .collectiveAgreement12Months := by
  decide

/-- T7 (Section 15(4) Leave Exclusion Never Loosens the 48-Hour Limit):
    Excluding statutory annual leave, family leave, or sick leave days shrinks the
    averaging denominator and therefore tightens (never relaxes) the total work limit. -/
theorem s15_excluded_leave_tightens_cap (workMin totalDays excl1 excl2 : Nat)
    (hMoreExcl : excl1 ≤ excl2)
    (hComp2 : s15CompliantWithExclusions workMin totalDays excl2) :
    s15CompliantWithExclusions workMin totalDays excl1 := by
  rcases hComp2 with ⟨hLt2, hAvg2⟩
  unfold s15CompliantWithExclusions within48hAvg s15MaxAvgWeekMin at *
  constructor
  · omega
  · omega

/-- T8 (Monotonicity and Additivity of the s. 15 48-Hour Average):
    - Working fewer minutes or extending the reference period preserves compliance.
    - Concatenating two s. 15-compliant reference periods yields a compliant combined period. -/
theorem s15_monotone_and_additive :
    (∀ w1 w2 d1 d2, w1 ≤ w2 → d1 ≤ d2 → within48hAvg w2 d1 → within48hAvg w1 d2) ∧
    (∀ w1 d1 w2 d2, within48hAvg w1 d1 → within48hAvg w2 d2 →
      within48hAvg (w1 + w2) (d1 + d2)) := by
  constructor
  · intro w1 w2 d1 d2 hw hd hComp
    unfold within48hAvg s15MaxAvgWeekMin at *
    omega
  · intro w1 d1 w2 d2 h1 h2
    unfold within48hAvg s15MaxAvgWeekMin at *
    omega

/-- T9 (Peak-Week Averaging Under s. 15): Working four consecutive 60-hour weeks
    exceeds 48h/week over those 28 days, yet satisfies s. 15 over a 17-week (119-day)
    window inside a 4-month reference period when followed by thirteen 40-hour weeks
    (760 hours total, average 44.7h/week). -/
theorem s15_averaging_permits_60h_peak_weeks :
    ¬ within48hAvg (4 * 60 * 60) (4 * 7) ∧
    within48hAvg ((4 * 60 + 13 * 40) * 60) (17 * 7) := by
  decide

/-- T10 (Exact Whole-Hour Maxima Across 4-Month, 6-Month, and 12-Month Reference Periods):
    Verifies the exact tight integer hour thresholds for 120d (4m), 181d (6m),
    365d (12m standard year), and 366d (12m leap year). -/
theorem s15_exact_whole_hour_ceilings_across_periods :
    (within48hAvg (822 * 60) 120 ∧ ¬ within48hAvg (823 * 60) 120) ∧
    (within48hAvg (1241 * 60) 181 ∧ ¬ within48hAvg (1242 * 60) 181) ∧
    (within48hAvg (2502 * 60) 365 ∧ ¬ within48hAvg (2503 * 60) 365) ∧
    (within48hAvg (2509 * 60) 366 ∧ ¬ within48hAvg (2510 * 60) 366) := by
  decide

end IeLaw.Statutes.Employment.WorkingTimeHolidaysAndWeeklyLimit
