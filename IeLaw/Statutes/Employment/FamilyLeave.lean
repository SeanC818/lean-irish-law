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
  - s. 10(1): At least 2 weeks before and 4 weeks after the end of the expected week of confinement.
  - s. 14(1): Up to 16 consecutive weeks optional unpaid additional maternity leave
    (total 42 weeks standard maternity leave).
- **Paternity Leave and Benefit Act 2016** (No. 11 of 2016, LRC Revised Act
  updated to 1 July 2022):
  https://revisedacts.lawreform.ie/eli/2016/act/11/revised/en/html
  - s. 6(1)-(2): Single unbroken block of 2 weeks for one relevant parent per child
    (day-one entitlement).
  - s. 8(1): Ordinary start from birth or placement through 26 weeks afterwards.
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
  - s. 7(1): Ordinary end by the second birthday or the expiry of two years
    beginning on the day of placement. Section 7(2) to (5) adjustments are external.
- **Parental Leave Act 1998** (No. 30 of 1998, LRC Revised Act updated to
  6 March 2024, as amended by Parental Leave (Amendment) Act 2019):
  https://revisedacts.lawreform.ie/eli/1998/act/30/revised/en/html
  - s. 6(1) & s. 6(1A): 26 working weeks unpaid per child per relevant parent
    (on and from 1 September 2020).
  - s. 6(2): Leave ends by the 12th birthday, or by expiry of two years from an
    adoption order at ages 10 or 11. Where the disability or long-term illness
    provision applies, use the earlier of the 16th birthday and cessation of all
    qualifying conditions. Sections 10(4) and 11(6) exceptions are outside scope.
  - s. 6(3) & s. 6(7): Requires 12 months' continuous service, except where the
    latest permissible start tests in s. 6(7)(a) and (b) apply. The pro-rata
    allowance is one week per completed month at actual commencement.
  - s. 6(6A): Up to 14 working weeks may be transferred between two parents
    employed by the same employer, subject to employer consent.

All dates below are day numbers on the same calendar. Callers supply the
applicable birthdays and period expiries. Totals assume unused entitlements
and omit scheduling, notification, postponement and fixed-term adjustments.

Social Protection cash benefits (Maternity/Paternity/Parent's Benefit)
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

def parentalLeaveWeeksPerChild : Nat := 26       -- Parental Leave Act 1998, s. 6(1A)(b) (from 1 Sep 2020)
def parentalLeaveServiceMonths : Nat := 12       -- Parental Leave Act 1998, s. 6(3)
def parentalLeaveProRataMinMonths : Nat := 3     -- Parental Leave Act 1998, s. 6(7)(b)
def parentalLeaveMaxTransferWeeks : Nat := 14    -- Parental Leave Act 1998, s. 6(6A)

/-! ### Maternity Protection Act 1994 -/

/-- Total statutory maternity leave in weeks (ordinary 26 weeks + optional up to 16
    unpaid additional weeks + premature birth extension under s. 8(1A)-(1B) when
    birth occurs more than 2 weeks before the expected week of confinement). -/
def maternityTotalWeeks (takeAdditional : Bool) (prematureExtensionWeeks : Nat := 0) : Nat :=
  maternityOrdinaryWeeks +
  (if takeAdditional then maternityAdditionalUnpaidWeeks else 0) +
  prematureExtensionWeeks

/-- Section 10(1): Validity of an employee's split of ordinary maternity leave
    measured on each side of the end of the expected week of confinement. -/
def maternityAllocationValid (preWeeks postWeeks : Nat) : Prop :=
  preWeeks ≥ maternityMinPreConfinementWeeks ∧
  postWeeks ≥ maternityMinPostConfinementWeeks ∧
  preWeeks + postWeeks = maternityOrdinaryWeeks

instance (a b : Nat) : Decidable (maternityAllocationValid a b) := by
  unfold maternityAllocationValid
  infer_instance

/-! ### Paternity Leave and Benefit Act 2016 -/

/-- Section 6(1) & s. 8(1): Whether paternity leave of `requestedWeeks` commencing
    `daysAfterBirth` days after birth/placement meets the ordinary duration
    and start limits. Sections 8(2), 10 and 12 to 14 are outside this test. -/
def paternityLeaveValid (requestedWeeks daysAfterBirth : Nat) : Prop :=
  requestedWeeks = paternityLeaveWeeks ∧ daysAfterBirth ≤ 7 * paternityWindowWeeks

instance (r d : Nat) : Decidable (paternityLeaveValid r d) := by
  unfold paternityLeaveValid
  infer_instance

/-- The two-week block may start exactly 26 weeks after birth or placement.
    A start one day later misses the ordinary deadline. -/
theorem paternity_start_deadline :
    paternityLeaveValid 2 (26 * 7) ∧ ¬ paternityLeaveValid 2 (26 * 7 + 1) := by decide

/-! ### Parent's Leave and Benefit Act 2019 -/

/-- Section 5(1) & s. 5(5): Parent's leave entitlement in weeks for one relevant parent
    in respect of a birth event (or simultaneous adoption) involving `childrenInEvent`
    children (at least 1). Multiple births do NOT increase the 9-week entitlement. -/
def parentsLeaveForBirthEvent (childrenInEvent : Nat) : Nat :=
  if childrenInEvent = 0 then 0 else parentsLeaveWeeks

/-- Section 7(1) end-date test. Supply the second birthday for a birth, or the
    last day of the two-year placement period for an adoption. Apply any s. 7(2)
    to (5) adjustment before passing the deadline. -/
def parentsLeaveWithinWindow (endDay deadlineDay : Nat) : Prop :=
  endDay ≤ deadlineDay

instance (e d : Nat) : Decidable (parentsLeaveWithinWindow e d) := by
  unfold parentsLeaveWithinWindow
  infer_instance

/-- The last day itself is available even when it falls after week 104. -/
theorem parents_leave_includes_deadline (deadline : Nat) :
    parentsLeaveWithinWindow deadline deadline ∧
    ¬ parentsLeaveWithinWindow (deadline + 1) deadline := by
  unfold parentsLeaveWithinWindow
  omega

/-! ### Parental Leave Act 1998 -/

/-- Supply the applicable s. 6(2) case. Paragraph (c) takes priority over (b),
    which takes priority over (a). The adoption period begins on the order date.
    Cessation means the end of all qualifying disabilities and long-term illnesses. -/
inductive ChildProfile where
  | ordinary (twelfthBirthday : Nat)
  | adoptionAt10Or11 (twoYearExpiry : Nat)
  | disabilityOrLongTermIllness (sixteenthBirthday : Nat) (cessationDay : Option Nat)
  deriving DecidableEq, Repr

/-- Last permissible end day under s. 6(2), before any exceptional postponement. -/
def ChildProfile.deadline : ChildProfile → Nat
  | .ordinary d | .adoptionAt10Or11 d | .disabilityOrLongTermIllness d none => d
  | .disabilityOrLongTermIllness d (some stop) => min d stop

/-- Section 6(2) tests the proposed last day of leave, including the deadline. -/
def ChildProfile.endsInTime (c : ChildProfile) (endDay : Nat) : Prop :=
  endDay ≤ c.deadline

instance (c : ChildProfile) (d : Nat) : Decidable (c.endsInTime d) := by
  unfold ChildProfile.endsInTime
  infer_instance

/-- Section 6(3) and (7). Supply completed continuous months at commencement,
    whether service falls short of a year at the latest start under (7)(a), and
    completed months at the latest start under (7)(b). These dates can differ. -/
def parentalLeaveEntitlementWeeks (serviceMonths : Nat)
    (shortOfYearAtLatestStart : Bool) (monthsAtLatestProRataStart : Nat) : Nat :=
  if serviceMonths ≥ parentalLeaveServiceMonths then
    parentalLeaveWeeksPerChild
  else if shortOfYearAtLatestStart = true ∧ monthsAtLatestProRataStart ≥ parentalLeaveProRataMinMonths then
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

/-- Ordinary, adoption and disability deadlines include their last day.
    Earlier cessation can cut the disability period short. -/
theorem parental_leave_age_cutoff_cliffs (birthday12 adoptionExpiry birthday16 stop : Nat)
    (h : stop < birthday16) :
    (ChildProfile.ordinary birthday12).endsInTime birthday12 ∧
    ¬ (ChildProfile.ordinary birthday12).endsInTime (birthday12 + 1) ∧
    (ChildProfile.adoptionAt10Or11 adoptionExpiry).endsInTime adoptionExpiry ∧
    ¬ (ChildProfile.adoptionAt10Or11 adoptionExpiry).endsInTime (adoptionExpiry + 1) ∧
    (ChildProfile.disabilityOrLongTermIllness birthday16 none).endsInTime birthday16 ∧
    ¬ (ChildProfile.disabilityOrLongTermIllness birthday16 none).endsInTime (birthday16 + 1) ∧
    (ChildProfile.disabilityOrLongTermIllness birthday16 (some stop)).endsInTime stop ∧
    ¬ (ChildProfile.disabilityOrLongTermIllness birthday16 (some stop)).endsInTime (stop + 1) := by
  simp [ChildProfile.endsInTime, ChildProfile.deadline, Nat.min_eq_right (Nat.le_of_lt h)]

/-- If the qualifying condition persists, leave can end after the 12th birthday
    through the 16th birthday, an extension of at most four years. -/
theorem parental_leave_disability_through_sixteenth_birthday (birthday12 birthday16 endDay : Nat)
    (hLo : birthday12 < endDay) (hHi : endDay ≤ birthday16) :
    (ChildProfile.disabilityOrLongTermIllness birthday16 none).endsInTime endDay ∧
    ¬ (ChildProfile.ordinary birthday12).endsInTime endDay :=
  ⟨hHi, Nat.not_le_of_lt hLo⟩

/-- The three-month test is at the latest permissible pro-rata start.
    The number of weeks uses service at the actual start. -/
theorem parental_leave_service_cliff_and_prorata :
    parentalLeaveEntitlementWeeks 2 true 2 = 0 ∧
    parentalLeaveEntitlementWeeks 2 true 3 = 2 ∧
    parentalLeaveEntitlementWeeks 3 true 3 = 3 ∧
    parentalLeaveEntitlementWeeks 11 true 11 = 11 ∧
    parentalLeaveEntitlementWeeks 11 false 11 = 0 ∧
    parentalLeaveEntitlementWeeks 12 false 12 = 26 ∧
    parentalLeaveEntitlementWeeks 12 false 12 - parentalLeaveEntitlementWeeks 11 true 11 = 15 := by
  decide

/-- Holding the latest-start tests fixed, longer service does not reduce the allowance. -/
theorem parental_leave_monotone_in_service (m1 m2 : Nat) (short : Bool) (latest : Nat)
    (h : m1 ≤ m2) :
    parentalLeaveEntitlementWeeks m1 short latest ≤ parentalLeaveEntitlementWeeks m2 short latest := by
  unfold parentalLeaveEntitlementWeeks parentalLeaveServiceMonths parentalLeaveWeeksPerChild
  repeat' split
  all_goals omega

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
    With a year of service, unused allowances, no transfers and no premature
    extension, the birth mother has 77 weeks (26 + 16 + 9 + 26),
    the second relevant parent has up to 37 weeks (2 + 9 + 26), and both parents
    together have up to 114 weeks of statutory family leave. -/
theorem combined_single_child_statutory_leave :
    maternityTotalWeeks true 0 + parentsLeaveWeeks + parentalLeaveWeeksPerChild = 77 ∧
    paternityLeaveWeeks + parentsLeaveWeeks + parentalLeaveWeeksPerChild = 37 ∧
    (maternityTotalWeeks true 0 + parentsLeaveWeeks + parentalLeaveWeeksPerChild) +
      (paternityLeaveWeeks + parentsLeaveWeeks + parentalLeaveWeeksPerChild) = 114 := by
  decide

end IeLaw.Statutes.Employment.FamilyLeave
