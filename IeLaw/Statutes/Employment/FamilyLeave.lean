/-!
# IeLaw.Statutes.Employment.FamilyLeave

Executable Lean 4 formalization of Ireland's four core statutory family leave
regimes, grounded in the Law Reform Commission Revised Acts and eISB Statutory
Instruments:
- **Maternity Protection Act 1994** (No. 34 of 1994, LRC Revised Act updated to
  20 November 2024; extended by S.I. No. 51 of 2006):
  https://revisedacts.lawreform.ie/eli/1994/act/34/revised/en/html
  - s. 8(1): 26 consecutive weeks minimum maternity leave (day-one entitlement).
  - s. 8(1A)-(1B): Additional weeks equal to premature birth period when birth
    occurs more than 2 weeks before the expected week of confinement.
  - s. 10(1): At least 2 weeks before and 4 weeks after expected week of confinement.
  - s. 14(1): Up to 16 consecutive weeks optional unpaid additional maternity leave
    (total 42 weeks standard maternity leave).
- **Paternity Leave and Benefit Act 2016** (No. 11 of 2016, LRC Revised Act
  updated to 1 July 2022):
  https://revisedacts.lawreform.ie/eli/2016/act/11/revised/en/html
  - s. 6(1)-(2): Single unbroken block of 2 weeks for one relevant parent per child
    (day-one entitlement).
  - s. 8(1): Must commence within 26 weeks of birth or adoption placement.
- **Parent's Leave and Benefit Act 2019** (No. 35 of 2019, LRC Revised Act
  updated to 1 August 2024) and **Parent's Leave and Benefit Act 2019 (Extension
  of Periods of Leave) Order 2024** (S.I. No. 300 of 2024, effective 1 August 2024):
  https://revisedacts.lawreform.ie/eli/2019/act/35/revised/en/html
  https://www.irishstatutebook.ie/eli/2024/si/300/made/en/print
  - s. 5(1) (as amended by S.I. No. 300 of 2024, art. 3): 9 weeks per relevant
    parent (day-one entitlement), unchanged in 2026.
  - s. 5(4): Non-transferable between parents (save s. 16 death of other parent).
  - s. 5(5): Multiple births do not multiply the 9-week entitlement.
  - s. 5(8): Statutory cap of 9 weeks on ministerial extension orders.
  - s. 7(1): Must end within 2 years (104 weeks) of birth or adoption placement.
- **Parental Leave Act 1998** (No. 30 of 1998, LRC Revised Act updated to
  6 March 2024, as amended by Parental Leave (Amendment) Act 2019):
  https://revisedacts.lawreform.ie/eli/1998/act/30/revised/en/html
  - s. 6(1) & s. 6(1A): 26 working weeks unpaid per child per relevant parent
    (on and from 1 September 2020).
  - s. 6(2): Child must be under age 12, or under age 16 if the child has a
    disability or long-term illness, or within 2 years of an adoption order made
    when the child was aged 10 or 11.
  - s. 6(3) & s. 6(7): Requires 12 months' continuous service, except where the
    child would age out before 12 months is completed and the employee has at
    least 3 months' service (1 week per completed month pro-rata).
  - s. 6(6A): Up to 14 working weeks may be transferred between two parents
    employed by the same employer, subject to employer consent.

Note: Social Protection cash benefits (Maternity/Paternity/Parent's Benefit)
depend on PRSI contribution records and are governed by the Social Welfare
Consolidation Act 2005 rather than these employment-leave statutes.
Zero custom axioms.
-/

namespace IeLaw.Statutes.Employment.FamilyLeave

/-! ### Statutory Duration and Threshold Constants (in Weeks / Years / Months) -/

def maternityOrdinaryWeeks : Nat := 26           -- Maternity Protection Act 1994, s. 8(1)
def maternityAdditionalUnpaidWeeks : Nat := 16   -- Maternity Protection Act 1994, s. 14(1)
def maternityMinPreConfinementWeeks : Nat := 2   -- Maternity Protection Act 1994, s. 10(1)
def maternityMinPostConfinementWeeks : Nat := 4  -- Maternity Protection Act 1994, s. 10(1)

def paternityLeaveWeeks : Nat := 2               -- Paternity Leave and Benefit Act 2016, s. 6(1)
def paternityWindowWeeks : Nat := 26             -- Paternity Leave and Benefit Act 2016, s. 8(1)

def parentsLeaveWeeks : Nat := 9                 -- Parent's Leave and Benefit Act 2019, s. 5(1) & S.I. 300/2024
def parentsLeaveMinisterialCapWeeks : Nat := 9   -- Parent's Leave and Benefit Act 2019, s. 5(8)
def parentsLeaveWindowWeeks : Nat := 104         -- Parent's Leave and Benefit Act 2019, s. 7(1) (2 years)

def parentalLeaveWeeksPerChild : Nat := 26       -- Parental Leave Act 1998, s. 6(1A)(b) (from 1 Sep 2020)
def parentalLeaveMaxAgeStandard : Nat := 12      -- Parental Leave Act 1998, s. 6(2)(a)
def parentalLeaveMaxAgeDisability : Nat := 16    -- Parental Leave Act 1998, s. 6(2)(c)
def parentalLeaveServiceMonths : Nat := 12       -- Parental Leave Act 1998, s. 6(3)
def parentalLeaveProRataMinMonths : Nat := 3     -- Parental Leave Act 1998, s. 6(7)(b)
def parentalLeaveMaxTransferWeeks : Nat := 14    -- Parental Leave Act 1998, s. 6(6A)

/-! ### Maternity Protection Act 1994 -/

/-- Total statutory maternity leave in weeks (ordinary 26 weeks + optional up to 16
    unpaid additional weeks + premature birth extension under s. 8(1A)-(1B) when
    birth occurs more than 2 weeks before expected confinement). -/
def maternityTotalWeeks (takeAdditional : Bool) (prematureExtensionWeeks : Nat := 0) : Nat :=
  maternityOrdinaryWeeks +
  (if takeAdditional then maternityAdditionalUnpaidWeeks else 0) +
  prematureExtensionWeeks

/-- Section 10(1): Validity of an employee's split of ordinary maternity leave
    (`preWeeks` before expected confinement, `postWeeks` after expected confinement). -/
def maternityAllocationValid (preWeeks postWeeks : Nat) : Prop :=
  preWeeks ≥ maternityMinPreConfinementWeeks ∧
  postWeeks ≥ maternityMinPostConfinementWeeks ∧
  preWeeks + postWeeks = maternityOrdinaryWeeks

instance (a b : Nat) : Decidable (maternityAllocationValid a b) := by
  unfold maternityAllocationValid
  infer_instance

/-! ### Paternity Leave and Benefit Act 2016 -/

/-- Section 6(1) & s. 8(1): Whether paternity leave of `requestedWeeks` commencing
    `weeksAfterBirth` weeks after birth/placement complies with statutory bounds. -/
def paternityLeaveValid (requestedWeeks weeksAfterBirth : Nat) : Prop :=
  requestedWeeks = paternityLeaveWeeks ∧ weeksAfterBirth ≤ paternityWindowWeeks

instance (r w : Nat) : Decidable (paternityLeaveValid r w) := by
  unfold paternityLeaveValid
  infer_instance

/-! ### Parent's Leave and Benefit Act 2019 -/

/-- Section 5(1) & s. 5(5): Parent's leave entitlement in weeks for one relevant parent
    in respect of a birth event (or simultaneous adoption) involving `childrenInEvent`
    children (at least 1). Multiple births do NOT increase the 9-week entitlement. -/
def parentsLeaveForBirthEvent (childrenInEvent : Nat) : Nat :=
  if childrenInEvent = 0 then 0 else parentsLeaveWeeks

/-- Section 5(1) & s. 7(1): Whether a parent's leave period ending `endWeekAfterBirth`
    weeks after birth/placement falls within the 2-year (104-week) statutory window. -/
def parentsLeaveWithinWindow (endWeekAfterBirth : Nat) : Prop :=
  endWeekAfterBirth ≤ parentsLeaveWindowWeeks

instance (w : Nat) : Decidable (parentsLeaveWithinWindow w) := by
  unfold parentsLeaveWithinWindow
  infer_instance

/-! ### Parental Leave Act 1998 -/

/-- Child eligibility profile under Parental Leave Act 1998, s. 6(2). -/
structure ChildProfile where
  ageYears : Nat
  hasDisabilityOrLongTermIllness : Bool := false
  adoptedBetween10And12 : Bool := false
  yearsSinceAdoptionOrder : Nat := 0
  deriving DecidableEq, Repr

/-- Section 6(2)(a)-(c): Whether a child is within the statutory age limit for
    taking parental leave. -/
def ChildProfile.isAgeEligible (c : ChildProfile) : Prop :=
  c.ageYears < parentalLeaveMaxAgeStandard ∨
  (c.hasDisabilityOrLongTermIllness = true ∧ c.ageYears < parentalLeaveMaxAgeDisability) ∨
  (c.adoptedBetween10And12 = true ∧ c.yearsSinceAdoptionOrder < 2)

instance (c : ChildProfile) : Decidable c.isAgeEligible := by
  unfold ChildProfile.isAgeEligible
  infer_instance

/-- Section 6(1A), s. 6(3), and s. 6(7): Statutory parental leave entitlement in working
    weeks per eligible child, given completed continuous service in whole months
    (`serviceMonths`) and whether the child would age out before the employee reaches
    12 months of service (`childAgesOutBefore12Months`). -/
def parentalLeaveEntitlementWeeks (serviceMonths : Nat)
    (childAgesOutBefore12Months : Bool) : Nat :=
  if serviceMonths ≥ parentalLeaveServiceMonths then
    parentalLeaveWeeksPerChild
  else if childAgesOutBefore12Months = true ∧ serviceMonths ≥ parentalLeaveProRataMinMonths then
    serviceMonths
  else
    0

/-- Section 6(4): Total parental leave in working weeks for one relevant parent with
    at least 12 months' service across `numChildren` eligible children. -/
def parentalLeaveForMultipleChildren (numChildren : Nat) : Nat :=
  numChildren * parentalLeaveWeeksPerChild

/-- Section 6(6A): Parental leave split `(donorWeeks, recipientWeeks)` after transferring
    `transferWeeks` (capped at 14) between two eligible parents employed by the same
    employer with employer consent. -/
def parentalLeaveAfterSameEmployerTransfer (sameEmployer employerConsent : Bool)
    (transferWeeks : Nat) : Nat × Nat :=
  let actualTransfer :=
    if sameEmployer = true ∧ employerConsent = true then
      Nat.min transferWeeks parentalLeaveMaxTransferWeeks
    else
      0
  (parentalLeaveWeeksPerChild - actualTransfer, parentalLeaveWeeksPerChild + actualTransfer)

/-! ### Machine-Checked Statutory Theorems -/

/-- T1 (Maternity Protection Act 1994, ss. 8 & 14): Ordinary maternity leave is
    26 weeks and maximum standard maternity leave (with 16 optional unpaid weeks)
    is 42 weeks. -/
theorem maternity_standard_totals :
    maternityTotalWeeks false 0 = 26 ∧
    maternityTotalWeeks true 0 = 42 ∧
    maternityTotalWeeks true 0 - maternityTotalWeeks false 0 = 16 := by
  decide

/-- T2 (Statutory Ordering Across All Four Regimes): Strict ordering of single-child
    per-parent statutory entitlements: Paternity (2w) < Parent's (9w) < Ordinary
    Maternity (26w) = Parental (26w) < Full Maternity with Unpaid Additional (42w). -/
theorem family_leave_duration_ordering :
    paternityLeaveWeeks < parentsLeaveWeeks ∧
    parentsLeaveWeeks < maternityOrdinaryWeeks ∧
    maternityOrdinaryWeeks = parentalLeaveWeeksPerChild ∧
    parentalLeaveWeeksPerChild < maternityTotalWeeks true 0 := by
  decide

/-- T3 (Parent's Leave Ministerial Ceiling Reached): S.I. No. 300 of 2024 brought
    Parent's Leave to 9 weeks, hitting the exact statutory ceiling in s. 5(8) of
    the 2019 Act (so further extension requires primary Oireachtas legislation). -/
theorem parents_leave_at_ministerial_order_ceiling :
    parentsLeaveWeeks = parentsLeaveMinisterialCapWeeks := by
  decide

/-- T4 (Parental Leave Age Cutoff Cliffs, s. 6(2)):
    - Standard child: eligible at age 11, ineligible at age 12.
    - Child with disability or long-term illness: eligible at ages 12 to 15,
      ineligible at age 16.
    - Adopted child aged 10-11 at order: eligible 1 year after adoption even at
      age 12, ineligible 2 years after adoption. -/
theorem parental_leave_age_cutoff_cliffs :
    ChildProfile.isAgeEligible ⟨11, false, false, 0⟩ ∧
    ¬ ChildProfile.isAgeEligible ⟨12, false, false, 0⟩ ∧
    ChildProfile.isAgeEligible ⟨12, true, false, 0⟩ ∧
    ChildProfile.isAgeEligible ⟨15, true, false, 0⟩ ∧
    ¬ ChildProfile.isAgeEligible ⟨16, true, false, 0⟩ ∧
    ChildProfile.isAgeEligible ⟨12, false, true, 1⟩ ∧
    ¬ ChildProfile.isAgeEligible ⟨12, false, true, 2⟩ := by
  decide

/-- T5 (Parental Leave Disability Extension Adds Four Full Years, s. 6(2)):
    Every child with a disability or long-term illness aged 12 to 15 is eligible
    where a non-disabled, non-late-adopted child of the same age is not. -/
theorem parental_leave_disability_extends_window_12_to_15 (age : Nat)
    (hLo : 12 ≤ age) (hHi : age < 16) :
    ChildProfile.isAgeEligible ⟨age, true, false, 0⟩ ∧
    ¬ ChildProfile.isAgeEligible ⟨age, false, false, 0⟩ := by
  unfold ChildProfile.isAgeEligible parentalLeaveMaxAgeStandard parentalLeaveMaxAgeDisability
  constructor
  · exact Or.inr (Or.inl ⟨rfl, hHi⟩)
  · intro h
    dsimp only at h
    rcases h with h1 | ⟨h2, _⟩ | ⟨h3, _⟩
    · omega
    · exact Bool.noConfusion h2
    · exact Bool.noConfusion h3

/-- T6 (Parental Leave Service Cliff and Pro-Rata Rule, s. 6(3) & s. 6(7)):
    - Under 3 months service yields 0 weeks even if the child is aging out.
    - Between 3 and 11 months service with aging-out child yields 1 week per
      completed month (at most 11 weeks, strictly less than half the full 26 weeks).
    - Crossing from month 11 to month 12 jumps entitlement from at most 11 weeks
      to 26 weeks (a +15-week cliff even under the pro-rata saving, or +26 weeks
      otherwise). -/
theorem parental_leave_service_cliff_and_prorata :
    parentalLeaveEntitlementWeeks 2 true = 0 ∧
    parentalLeaveEntitlementWeeks 3 true = 3 ∧
    parentalLeaveEntitlementWeeks 11 true = 11 ∧
    parentalLeaveEntitlementWeeks 11 false = 0 ∧
    parentalLeaveEntitlementWeeks 12 true = 26 ∧
    parentalLeaveEntitlementWeeks 12 false = 26 ∧
    parentalLeaveEntitlementWeeks 12 true - parentalLeaveEntitlementWeeks 11 true = 15 := by
  decide

/-- T7 (Parental Leave Monotonicity in Continuous Service): More completed months
    of continuous service never reduces parental leave entitlement. -/
theorem parental_leave_monotone_in_service (m1 m2 : Nat) (agesOut : Bool) (h : m1 ≤ m2) :
    parentalLeaveEntitlementWeeks m1 agesOut ≤ parentalLeaveEntitlementWeeks m2 agesOut := by
  unfold parentalLeaveEntitlementWeeks parentalLeaveServiceMonths
    parentalLeaveProRataMinMonths parentalLeaveWeeksPerChild
  cases agesOut <;> simp only [Bool.false_eq_true, false_and, true_and, ↓reduceIte] <;>
    (try split) <;> (try split) <;> (try split) <;> (try split) <;> omega

/-- T8 (Same-Employer Transfer Conservation and Bounds, s. 6(6A)):
    Transferring leave between two parents employed by the same employer conserves
    their combined 52-week entitlement, caps the recipient at 40 weeks, and leaves
    the transferor at least 12 weeks. -/
theorem parental_leave_transfer_conserves_total (sameEmp consent : Bool) (t : Nat) :
    let p := parentalLeaveAfterSameEmployerTransfer sameEmp consent t
    p.1 + p.2 = 2 * parentalLeaveWeeksPerChild ∧
    p.1 ≥ 12 ∧
    p.2 ≤ 40 := by
  unfold parentalLeaveAfterSameEmployerTransfer parentalLeaveWeeksPerChild
    parentalLeaveMaxTransferWeeks
  dsimp only
  split
  · have hMin : Nat.min t 14 ≤ 14 := Nat.min_le_right t 14
    omega
  · omega

/-- T9 (Multiple Birth Asymmetry: Parent's Leave s. 5(5) vs Parental Leave s. 6(4)):
    For any multiple birth of `n ≥ 2` children (e.g. twins `n = 2`), Parent's Leave
    remains capped at 9 weeks per parent whereas Parental Leave scales as `26 * n`
    weeks per parent (52 weeks per parent for twins). -/
theorem multiple_birth_asymmetry_parents_vs_parental (n : Nat) (hn : 2 ≤ n) :
    parentsLeaveForBirthEvent n = 9 ∧
    parentalLeaveForMultipleChildren n = 26 * n ∧
    parentsLeaveForBirthEvent n < parentalLeaveForMultipleChildren n := by
  unfold parentsLeaveForBirthEvent parentalLeaveForMultipleChildren
    parentsLeaveWeeks parentalLeaveWeeksPerChild
  have hNe : ¬ n = 0 := by omega
  simp only [hNe, ↓reduceIte]
  refine ⟨trivial, Nat.mul_comm n 26, ?_⟩
  omega

/-- T10 (Combined Statutory Leave for a Single Child Across All Four Acts):
    With 12+ months service, a birth mother has up to 77 weeks (26 + 16 + 9 + 26),
    the second relevant parent has up to 37 weeks (2 + 9 + 26), and both parents
    together have up to 114 weeks of statutory family leave. -/
theorem combined_single_child_statutory_leave :
    maternityTotalWeeks true 0 + parentsLeaveWeeks + parentalLeaveWeeksPerChild = 77 ∧
    paternityLeaveWeeks + parentsLeaveWeeks + parentalLeaveWeeksPerChild = 37 ∧
    (maternityTotalWeeks true 0 + parentsLeaveWeeks + parentalLeaveWeeksPerChild) +
      (paternityLeaveWeeks + parentsLeaveWeeks + parentalLeaveWeeksPerChild) = 114 := by
  decide

end IeLaw.Statutes.Employment.FamilyLeave
