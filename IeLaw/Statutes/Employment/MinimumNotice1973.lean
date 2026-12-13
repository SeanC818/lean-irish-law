import IeLaw.Statutes.Interpretation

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
  reaches 13 weeks. This ordinary case excludes the employee's rights under
  Redundancy Payments Act 1967 ss. 10 and 12 to give counter-notice or notice of
  intention to claim for lay-off or short-time.
  https://revisedacts.lawreform.ie/eli/1967/act/21/revised/en/html
- **s. 8**: Misconduct preserves either party's right to terminate without notice
  (modeled honestly via a `misconduct : Bool` parameter rather than inventing a
  bright-line definition of misconduct).

Supply completed weeks for the 13-week test and completed calendar years
for the anniversary tests, both for the same continuous service after any
First Schedule adjustments. A 52-week interval can end before an anniversary.
-/

namespace IeLaw.Statutes.Employment.MinimumNotice1973

def qualifyingWeeks : Nat := 13
def maxStatutoryNoticeWeeks : Nat := 8

/-- Section 4(1) and (2) employer notice in weeks, using completed anniversaries. -/
def employerNoticeWeeks (serviceWeeks completedYears : Nat) : Nat :=
  if serviceWeeks < qualifyingWeeks then 0
  else if completedYears < 2 then 1
  else if completedYears < 5 then 2
  else if completedYears < 10 then 4
  else if completedYears < 15 then 6
  else 8

/-- Section 6 employee notice outside the redundancy exceptions described above. -/
def employeeNoticeWeeks (serviceWeeks : Nat) : Nat :=
  if serviceWeeks < qualifyingWeeks then 0 else 1

/-- Section 4(5) preserves a longer contractual period. -/
def effectiveEmployerNoticeWeeks (serviceWeeks completedYears contractualWeeks : Nat) : Nat :=
  Nat.max contractualWeeks (employerNoticeWeeks serviceWeeks completedYears)

/-- Section 8 preserves an existing right to terminate for misconduct without notice. -/
def employerNoticeWithMisconduct (serviceWeeks completedYears : Nat) (misconduct : Bool) : Nat :=
  if misconduct then 0 else employerNoticeWeeks serviceWeeks completedYears

/-- The same completed week count can straddle the second anniversary. -/
theorem employer_notice_table_exact :
    employerNoticeWeeks 0 0 = 0 ∧
    employerNoticeWeeks 12 0 = 0 ∧
    employerNoticeWeeks 13 0 = 1 ∧
    employerNoticeWeeks 104 1 = 1 ∧
    employerNoticeWeeks 104 2 = 2 ∧
    employerNoticeWeeks 260 4 = 2 ∧
    employerNoticeWeeks 260 5 = 4 ∧
    employerNoticeWeeks 521 9 = 4 ∧
    employerNoticeWeeks 521 10 = 6 ∧
    employerNoticeWeeks 782 14 = 6 ∧
    employerNoticeWeeks 782 15 = 8 := by decide

/-- Every length of service falls into one of the six bands. -/
theorem employer_notice_total (w y : Nat) :
    (w < 13 ∧ employerNoticeWeeks w y = 0) ∨
    (13 ≤ w ∧ y < 2 ∧ employerNoticeWeeks w y = 1) ∨
    (13 ≤ w ∧ 2 ≤ y ∧ y < 5 ∧ employerNoticeWeeks w y = 2) ∨
    (13 ≤ w ∧ 5 ≤ y ∧ y < 10 ∧ employerNoticeWeeks w y = 4) ∨
    (13 ≤ w ∧ 10 ≤ y ∧ y < 15 ∧ employerNoticeWeeks w y = 6) ∨
    (13 ≤ w ∧ 15 ≤ y ∧ employerNoticeWeeks w y = 8) := by
  unfold employerNoticeWeeks qualifyingWeeks
  repeat' split
  all_goals omega

/-- Employer notice cannot fall as continuous service grows. -/
theorem employer_notice_monotone (a b y z : Nat) (hw : a ≤ b) (hy : y ≤ z) :
    employerNoticeWeeks a y ≤ employerNoticeWeeks b z := by
  unfold employerNoticeWeeks
  repeat' split
  all_goals omega

/-- Employee notice cannot fall as continuous service grows. -/
theorem employee_notice_monotone (a b : Nat) (h : a ≤ b) :
    employeeNoticeWeeks a ≤ employeeNoticeWeeks b := by
  unfold employeeNoticeWeeks
  split <;> split <;> omega

/-- Ordinary employer notice is at least ordinary employee notice. -/
theorem employer_notice_ge_employee_notice (w y : Nat) :
    employeeNoticeWeeks w ≤ employerNoticeWeeks w y := by
  unfold employerNoticeWeeks employeeNoticeWeeks
  repeat' split
  all_goals omega

/-- From the second anniversary the employer owes strictly more ordinary notice. -/
theorem employer_notice_strictly_exceeds_employee_from_2_years (w y : Nat)
    (hw : qualifyingWeeks ≤ w) (hy : 2 ≤ y) :
    employeeNoticeWeeks w < employerNoticeWeeks w y := by
  unfold employerNoticeWeeks employeeNoticeWeeks
  repeat' split
  all_goals omega

/-- A shorter contract cannot reduce the employer's statutory notice. -/
theorem contract_cannot_undercut_statutory_minimum (w y c : Nat) :
    employerNoticeWeeks w y ≤ effectiveEmployerNoticeWeeks w y c ∧
    (c < employerNoticeWeeks w y → effectiveEmployerNoticeWeeks w y c = employerNoticeWeeks w y) :=
  ⟨Nat.le_max_right _ _, fun h => Nat.max_eq_right (Nat.le_of_lt h)⟩

/-- The statutory table never requires more than eight weeks. -/
theorem employer_notice_bounded_by_8_weeks (w y : Nat) :
    employerNoticeWeeks w y ≤ maxStatutoryNoticeWeeks := by
  unfold employerNoticeWeeks maxStatutoryNoticeWeeks
  repeat' split
  all_goals omega

/-- At 13 weeks the ordinary notice obligation starts for both parties. -/
theorem service_cliff_at_13_weeks :
    employerNoticeWeeks 12 0 = 0 ∧ employerNoticeWeeks 13 0 = 1 ∧
    employeeNoticeWeeks 12 = 0 ∧ employeeNoticeWeeks 13 = 1 := by decide

/-- The first two increases are one week each. The next three add two weeks each. -/
theorem notice_step_jumps :
    employerNoticeWeeks 13 0 - employerNoticeWeeks 12 0 = 1 ∧
    employerNoticeWeeks 104 2 - employerNoticeWeeks 104 1 = 1 ∧
    employerNoticeWeeks 260 5 - employerNoticeWeeks 260 4 = 2 ∧
    employerNoticeWeeks 521 10 - employerNoticeWeeks 521 9 = 2 ∧
    employerNoticeWeeks 782 15 - employerNoticeWeeks 782 14 = 2 := by decide

/-- Link to Interpretation Act 2005 s. 18(h) (`IeLaw.Statutes.Interpretation.InPeriod`):
    expressing statutory notice in days (`7 * weeks`), every day inside the employee's
    minimum notice window also falls within the employer's minimum notice window. -/
theorem employee_notice_days_subset_employer_days (w y firstDay day : Nat)
    (h : IeLaw.Statutes.Interpretation.InPeriod firstDay
      (firstDay + 7 * employeeNoticeWeeks w) day) :
    IeLaw.Statutes.Interpretation.InPeriod firstDay
      (firstDay + 7 * employerNoticeWeeks w y) day := by
  have hGe := employer_notice_ge_employee_notice w y
  unfold IeLaw.Statutes.Interpretation.InPeriod at h ⊢
  omega

end IeLaw.Statutes.Employment.MinimumNotice1973
