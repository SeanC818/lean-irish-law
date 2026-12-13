/-!
# IeLaw.Statutes.Employment.MinimumNotice1973

Executable Lean 4 formalization of the statutory minimum notice table under the
**Minimum Notice and Terms of Employment Act 1973** (No. 4 of 1973), grounded in
the Law Reform Commission Revised Act (updated to 14 October 2020):
- Primary source: https://revisedacts.lawreform.ie/eli/1973/act/4/revised/en/html

Statutory provisions formalized:
- **s. 4(1)-(2)**: Employer minimum notice for an employee with at least 13 weeks of
  continuous service:
  - less than 13 weeks: 0 weeks statutory notice
  - 13 weeks to less than 2 years: 1 week
  - 2 years to less than 5 years: 2 weeks
  - 5 years to less than 10 years: 4 weeks
  - 10 years to less than 15 years: 6 weeks
  - 15 years or more: 8 weeks
- **s. 4(5)**: A contractual term providing shorter notice than s. 4(2) takes effect
  as if it provided for the statutory minimum.
- **s. 6**: Employee minimum notice to employer is 1 week once continuous service
  reaches 13 weeks (and does not scale further with service).
- **s. 8**: Misconduct preserves either party's right to terminate without notice
  (modeled honestly via a `misconduct : Bool` parameter rather than inventing a
  bright-line definition of misconduct).

Continuous service is represented in whole weeks (`Nat`) with 1 year = 52 weeks
(calendar-year leap-day differences and First Schedule continuity disputes are
outside this whole-week arithmetic fragment). Zero custom axioms.
-/

namespace IeLaw.Statutes.Employment.MinimumNotice1973

def weeksPerYear : Nat := 52
def qualifyingWeeks : Nat := 13
def maxStatutoryNoticeWeeks : Nat := 8

/-- Section 4(1)-(2): Statutory minimum notice in weeks required from an employer
    to terminate the contract of an employee with `serviceWeeks` weeks of continuous
    service (1 year = 52 weeks). -/
def employerNoticeWeeks (serviceWeeks : Nat) : Nat :=
  if serviceWeeks < qualifyingWeeks then 0
  else if serviceWeeks < 2 * weeksPerYear then 1
  else if serviceWeeks < 5 * weeksPerYear then 2
  else if serviceWeeks < 10 * weeksPerYear then 4
  else if serviceWeeks < 15 * weeksPerYear then 6
  else 8

/-- Section 6: Statutory minimum notice in weeks required from an employee with
    `serviceWeeks` weeks of continuous service (1 week once service reaches 13 weeks). -/
def employeeNoticeWeeks (serviceWeeks : Nat) : Nat :=
  if serviceWeeks < qualifyingWeeks then 0 else 1

/-- Section 4(5): Effective employer notice combining a contractual notice period
    (`contractualWeeks`) with the s. 4(2) statutory floor. -/
def effectiveEmployerNoticeWeeks (serviceWeeks contractualWeeks : Nat) : Nat :=
  Nat.max contractualWeeks (employerNoticeWeeks serviceWeeks)

/-- Section 8: Employer notice required, accounting for the misconduct exception
    (when `misconduct = true`, the Act does not affect termination without notice). -/
def employerNoticeWithMisconduct (serviceWeeks : Nat) (misconduct : Bool) : Nat :=
  if misconduct then 0 else employerNoticeWeeks serviceWeeks

/-- T1 (s. 4(1)-(2) Exact Boundary Table): Every threshold and immediately preceding
    week matches the statutory table. -/
theorem employer_notice_table_exact :
    employerNoticeWeeks 0 = 0 ∧
    employerNoticeWeeks 12 = 0 ∧
    employerNoticeWeeks 13 = 1 ∧
    employerNoticeWeeks 103 = 1 ∧
    employerNoticeWeeks 104 = 2 ∧
    employerNoticeWeeks 259 = 2 ∧
    employerNoticeWeeks 260 = 4 ∧
    employerNoticeWeeks 519 = 4 ∧
    employerNoticeWeeks 520 = 6 ∧
    employerNoticeWeeks 779 = 6 ∧
    employerNoticeWeeks 780 = 8 := by
  decide

/-- T2 (s. 4(1)-(2) Exhaustive Band Classification): Every continuous service duration
    falls into exactly one of the six statutory notice bands. -/
theorem employer_notice_total (w : Nat) :
    (w < 13 ∧ employerNoticeWeeks w = 0) ∨
    (13 ≤ w ∧ w < 104 ∧ employerNoticeWeeks w = 1) ∨
    (104 ≤ w ∧ w < 260 ∧ employerNoticeWeeks w = 2) ∨
    (260 ≤ w ∧ w < 520 ∧ employerNoticeWeeks w = 4) ∨
    (520 ≤ w ∧ w < 780 ∧ employerNoticeWeeks w = 6) ∨
    (780 ≤ w ∧ employerNoticeWeeks w = 8) := by
  unfold employerNoticeWeeks qualifyingWeeks weeksPerYear
  (try split) <;> (try split) <;> (try split) <;> (try split) <;> (try split) <;> omega

/-- T3 (s. 4(1)-(2) Monotonicity): Employer statutory minimum notice is monotone
    non-decreasing in length of continuous service. -/
theorem employer_notice_monotone (a b : Nat) (h : a ≤ b) :
    employerNoticeWeeks a ≤ employerNoticeWeeks b := by
  unfold employerNoticeWeeks qualifyingWeeks weeksPerYear
  (try split) <;> (try split) <;> (try split) <;> (try split) <;> (try split) <;>
  (try split) <;> (try split) <;> (try split) <;> (try split) <;> (try split) <;> omega

/-- T4 (s. 6 Monotonicity): Employee statutory minimum notice is monotone
    non-decreasing in length of continuous service. -/
theorem employee_notice_monotone (a b : Nat) (h : a ≤ b) :
    employeeNoticeWeeks a ≤ employeeNoticeWeeks b := by
  unfold employeeNoticeWeeks qualifyingWeeks
  split <;> split <;> omega

/-- T5 (ss. 4 & 6 Asymmetry): For every service duration, the employer's statutory
    minimum notice is at least the employee's statutory minimum notice. -/
theorem employer_notice_ge_employee_notice (w : Nat) :
    employeeNoticeWeeks w ≤ employerNoticeWeeks w := by
  unfold employerNoticeWeeks employeeNoticeWeeks qualifyingWeeks weeksPerYear
  (try split) <;> (try split) <;> (try split) <;> (try split) <;> (try split) <;>
  (try split) <;> omega

/-- T6 (ss. 4 & 6 Strict Asymmetry from 2 Years): Once an employee reaches 2 years
    (104 weeks) of continuous service, employer notice strictly exceeds employee notice. -/
theorem employer_notice_strictly_exceeds_employee_from_2_years (w : Nat)
    (h : 2 * weeksPerYear ≤ w) :
    employeeNoticeWeeks w < employerNoticeWeeks w := by
  unfold employerNoticeWeeks employeeNoticeWeeks qualifyingWeeks weeksPerYear at *
  (try split) <;> (try split) <;> (try split) <;> (try split) <;> (try split) <;>
  (try split) <;> omega

/-- T7 (s. 4(5) Statutory Floor): No employment contract can reduce employer notice
    below the s. 4(2) statutory minimum; any shorter contractual term is lifted to
    the statutory minimum. -/
theorem contract_cannot_undercut_statutory_minimum (w c : Nat) :
    employerNoticeWeeks w ≤ effectiveEmployerNoticeWeeks w c ∧
    (c < employerNoticeWeeks w → effectiveEmployerNoticeWeeks w c = employerNoticeWeeks w) := by
  unfold effectiveEmployerNoticeWeeks
  constructor
  · exact Nat.le_max_right _ _
  · intro hlt
    exact Nat.max_eq_right (Nat.le_of_lt hlt)

/-- T8 (s. 4(1)-(2) Cap): Employer statutory minimum notice never exceeds 8 weeks. -/
theorem employer_notice_bounded_by_8_weeks (w : Nat) :
    employerNoticeWeeks w ≤ maxStatutoryNoticeWeeks := by
  unfold employerNoticeWeeks maxStatutoryNoticeWeeks qualifyingWeeks weeksPerYear
  (try split) <;> (try split) <;> (try split) <;> (try split) <;> (try split) <;> omega

/-- T9 (13-Week Threshold Cliff): Crossing from 12 to 13 weeks of continuous service
    moves both employer and employee statutory notice from 0 weeks to 1 week. -/
theorem service_cliff_at_13_weeks :
    employerNoticeWeeks 12 = 0 ∧ employerNoticeWeeks 13 = 1 ∧
    employeeNoticeWeeks 12 = 0 ∧ employeeNoticeWeeks 13 = 1 := by
  decide

/-- T10 (Step Sizes at Year Thresholds): The step jumps double from +1 week at
    13 weeks and 2 years to +2 weeks at 5, 10, and 15 years. -/
theorem notice_step_jumps :
    employerNoticeWeeks 13 - employerNoticeWeeks 12 = 1 ∧
    employerNoticeWeeks 104 - employerNoticeWeeks 103 = 1 ∧
    employerNoticeWeeks 260 - employerNoticeWeeks 259 = 2 ∧
    employerNoticeWeeks 520 - employerNoticeWeeks 519 = 2 ∧
    employerNoticeWeeks 780 - employerNoticeWeeks 779 = 2 := by
  decide

end IeLaw.Statutes.Employment.MinimumNotice1973
