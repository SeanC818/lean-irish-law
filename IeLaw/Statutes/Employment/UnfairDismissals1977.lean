/-!
# IeLaw.Statutes.Employment.UnfairDismissals1977

Executable Lean 4 formalization of core eligibility, exception, and compensation-cap
rules of the **Unfair Dismissals Act 1977** (No. 10 of 1977), grounded in:
- Unfair Dismissals Act 1977, Law Reform Commission Revised Act (updated to 3 July 2023):
  https://revisedacts.lawreform.ie/eli/1977/act/10/revised/en/html
- Unfair Dismissals (Amendment) Act 1993 (No. 22 of 1993), s. 14:
  https://www.irishstatutebook.ie/eli/1993/act/22/section/14/enacted/en/html
- National Minimum Wage Act 2000 (No. 5 of 2000), s. 36(2):
  https://revisedacts.lawreform.ie/eli/2000/act/5/revised/en/html

Statutory provisions formalized:
- **s. 2(1)(a)**: General exclusion of employees with less than **one year**
  of continuous service at the date of dismissal. This test assumes an ordinary
  employee outside s. 4. Separate exclusions include s. 2(1)(b) for employees
  under 16 or at normal retiring age, subject to statutory exceptions.
- **Statutory exceptions waiving the 12-month service requirement**:
  - Trade union membership or permitted activities: s. 6(2)(a), waived by
    Unfair Dismissals (Amendment) Act 1993, s. 14.
  - Pregnancy, ante-natal classes, giving birth, or breastfeeding: s. 6(2)(f), waived by s. 6(2A).
  - Maternity protective leave, natal care, or breastfeeding rights: s. 6(2)(g), waived by s. 6(2A).
  - Adoptive leave or pre-adoption classes: s. 6(2)(h), waived by s. 6(2A).
  - Paternity leave or transferred paternity leave: s. 6(2)(i), waived by s. 6(2A).
  - Parent's leave or transferred parent's leave: s. 6(2)(j), waived by s. 6(2A).
  - Parental leave, force majeure, medical care, domestic violence, flexible working,
    or carer's leave: s. 6(2)(dd), waived by both s. 6(2B) (1998) and s. 6(2C) (2001).
  - Making a protected disclosure (whistleblowing): s. 6(2)(ba), waived by s. 6(2D).
  - National Minimum Wage victimisation: National Minimum Wage Act 2000, s. 36(2).
- **s. 6(2B) vs s. 6(2C) statutory drafting redundancy**: Both subsections target the
  exact same paragraph `s. 6(2)(dd)`, but s. 6(2C) (inserted by Carer's Leave Act 2001,
  s. 27(2)(b)) waives `s. 2(1)(a)-(j)`, strictly subsuming s. 6(2B) (inserted by
  Parental Leave Act 1998, s. 25(2)(b)), which only waived `s. 2(1)(a), (c), (f), (g)`.
  Section 2(1)(j) is repealed and supplies no live exclusion.
- **s. 7(1)(c) and s. 7(1A) Compensation ceilings**:
  - General financial loss ceiling: **104 weeks' remuneration** under s. 7(1)(c)(i).
  - No financial loss ceiling: **4 weeks' remuneration** under s. 7(1)(c)(ii).
  - Protected disclosure financial loss ceiling: **260 weeks' remuneration** under s. 7(1A).

The caller establishes the covered grounds and causation. The general
substantial-grounds test in s. 6(1) is outside the model. For compensation,
unfair dismissal and the choice of remedy are assumed. The caller supplies
the just and equitable assessment under s. 7 including mitigation and any
applicable reduction, and the loss attributable to the dismissal in cents.
-/

namespace IeLaw.Statutes.Employment.UnfairDismissals1977

def maxCompensationWeeksStandard : Nat := 104       -- s. 7(1)(c)(i)
def maxCompensationWeeksNoLoss : Nat := 4           -- s. 7(1)(c)(ii)
def maxCompensationWeeksProtectedDisclosure : Nat := 260 -- s. 7(1A)

/-- Dismissal grounds under Unfair Dismissals Act 1977, s. 6(2), National Minimum Wage Act 2000,
    s. 36(2), and general dismissals (`otherGround`). -/
inductive DismissalGround where
  | tradeUnion                         -- s. 6(2)(a)
  | tradeUnionIR2001Assistance         -- s. 6(2)(aa)
  | religiousOrPoliticalOpinion        -- s. 6(2)(b)
  | protectedDisclosure                -- s. 6(2)(ba)
  | civilProceedings                   -- s. 6(2)(c)
  | criminalProceedings                -- s. 6(2)(d)
  | parentalOrCarersOrWorkLifeLeave    -- s. 6(2)(dd)
  | raceColourSexualOrientation        -- s. 6(2)(e)
  | age                                -- s. 6(2)(ee)
  | travellingCommunity                -- s. 6(2)(eee)
  | pregnancyOrBirthOrBreastfeeding    -- s. 6(2)(f)
  | maternityProtectiveLeave           -- s. 6(2)(g)
  | adoptiveLeave                      -- s. 6(2)(h)
  | paternityLeave                     -- s. 6(2)(i)
  | parentsLeave                       -- s. 6(2)(j)
  | nationalMinimumWageVictimisation   -- National Minimum Wage Act 2000, s. 36(2)
  | otherGround                        -- No automatic ground identified here
  deriving DecidableEq, Repr

/-- Section 6(2) and NMW Act 2000, s. 36(2): Whether a dismissal resulting wholly or mainly
    from `g` is deemed automatically unfair by statute. -/
def isAutomaticallyUnfairGround (g : DismissalGround) : Bool :=
  match g with
  | .otherGround => false
  | _ => true

/-- Whether `g` waives the s. 2(1)(a) requirement of one year's continuous service
    under s. 6(2A), s. 6(2B), s. 6(2C), s. 6(2D), Unfair Dismissals (Amendment) Act 1993 s. 14,
    or National Minimum Wage Act 2000 s. 36(2). -/
def waives12MonthServiceRule (g : DismissalGround) : Bool :=
  match g with
  | .tradeUnion                       => true -- 1993 Act, s. 14
  | .protectedDisclosure              => true -- s. 6(2D)
  | .parentalOrCarersOrWorkLifeLeave  => true -- s. 6(2B) & s. 6(2C)
  | .pregnancyOrBirthOrBreastfeeding  => true -- s. 6(2A)
  | .maternityProtectiveLeave         => true -- s. 6(2A)
  | .adoptiveLeave                    => true -- s. 6(2A)
  | .paternityLeave                   => true -- s. 6(2A)
  | .parentsLeave                     => true -- s. 6(2A)
  | .nationalMinimumWageVictimisation => true -- NMW Act 2000, s. 36(2)
  | _                                 => false

/-- Section 2(1)(a) only. Supply the statutory dismissal date and the first
    anniversary of continuous service as day numbers on the same calendar. -/
def meetsServiceRequirement (dismissalDay firstAnniversary : Nat) (g : DismissalGround) : Prop :=
  firstAnniversary ≤ dismissalDay ∨ waives12MonthServiceRule g = true

instance (d a : Nat) (g : DismissalGround) : Decidable (meetsServiceRequirement d a g) := by
  unfold meetsServiceRequirement
  infer_instance

/-- Section 2(1) statutory exclusion paragraphs (a) through (l) of the Unfair Dismissals Act 1977
    (with paragraph (j) repealed in 2013 by the Education and Training Boards Act 2013, s. 64). -/
inductive Section2Exclusion where
  | a_lessThanOneYear
  | b_retiringAgeOrUnder16
  | c_closeRelativeInHousehold
  | d_defenceForces
  | e_gardaSiochana
  | f_fasTrainee
  | g_fasApprentice
  | h_stateDismissedByGovernment
  | i_localAuthorityCEO
  | k_hseCEO
  | l_tuslaCEO
  deriving DecidableEq, Repr

/-- Section 6(2B) (inserted by Parental Leave Act 1998, s. 25(2)(b)):
    Exclusions under s. 2(1) overridden for a s. 6(2)(dd) dismissal. -/
def overriddenByS6_2B (e : Section2Exclusion) : Bool :=
  match e with
  | .a_lessThanOneYear
  | .c_closeRelativeInHousehold
  | .f_fasTrainee
  | .g_fasApprentice => true
  | _ => false

/-- Section 6(2C) (inserted by Carer's Leave Act 2001, s. 27(2)(b)):
    Exclusions under s. 2(1) overridden for the exact same s. 6(2)(dd) dismissal paragraph. -/
def overriddenByS6_2C (e : Section2Exclusion) : Bool :=
  match e with
  | .a_lessThanOneYear
  | .b_retiringAgeOrUnder16
  | .c_closeRelativeInHousehold
  | .d_defenceForces
  | .e_gardaSiochana
  | .f_fasTrainee
  | .g_fasApprentice
  | .h_stateDismissedByGovernment
  | .i_localAuthorityCEO => true
  | .k_hseCEO
  | .l_tuslaCEO => false

/-- Section 7(1)(c) and s. 7(1A): Statutory ceiling in weeks of remuneration.
    - No financial loss (`incurredLoss = false`): 4 weeks (s. 7(1)(c)(ii)).
    - Financial loss + protected disclosure: 260 weeks (s. 7(1A)).
    - Financial loss + any other ground: 104 weeks (s. 7(1)(c)(i)). -/
def maxCompensationWeeks (g : DismissalGround) (incurredLoss : Bool) : Nat :=
  if incurredLoss = false then
    maxCompensationWeeksNoLoss
  else
    match g with
    | .protectedDisclosure => maxCompensationWeeksProtectedDisclosure
    | _ => maxCompensationWeeksStandard

/-- Statutory maximum compensation in Euro cents for a given ground, loss indicator,
    and weekly remuneration (in Euro cents). -/
def maxCompensationCents (g : DismissalGround) (incurredLoss : Bool)
    (weeklyRemunerationCents : Nat) : Nat :=
  maxCompensationWeeks g incurredLoss * weeklyRemunerationCents

/-- Section 7(3) financial loss in cents. Supply non-overlapping amounts
    attributable to dismissal, disregarding the payments in s. 7(2A). The rights
    fields value both complete loss and diminution of the corresponding rights. -/
structure FinancialLoss where
  actualIncome : Nat := 0
  estimatedProspectiveIncome : Nat := 0
  redundancyRights : Nat := 0
  superannuationRights : Nat := 0
  deriving DecidableEq, Repr

/-- Financial loss assessed under s. 7(3), including future income and lost rights. -/
def FinancialLoss.totalCents (loss : FinancialLoss) : Nat :=
  loss.actualIncome + loss.estimatedProspectiveIncome +
    loss.redundancyRights + loss.superannuationRights

/-- Section 7(1)(c) and (1A) upper bound before discretionary reductions.
    Only zero total loss invokes the four-week branch. -/
def maxPermissibleAwardCents (g : DismissalGround)
    (loss : FinancialLoss) (weeklyRemunerationCents : Nat) : Nat :=
  if loss.totalCents = 0 then
    maxCompensationCents g false weeklyRemunerationCents
  else
    Nat.min loss.totalCents (maxCompensationCents g true weeklyRemunerationCents)

/-- Compensation test given a finding of unfair dismissal, compensation as
    the chosen remedy and the tribunal's assessment of this particular award. -/
def isLawfulCompensationAward (g : DismissalGround) (loss : FinancialLoss)
    (weeklyRemunerationCents awardCents : Nat) (justAndEquitable : Prop) : Prop :=
  awardCents ≤ maxPermissibleAwardCents g loss weeklyRemunerationCents ∧
  justAndEquitable

/-- An ordinary dismissal fails the service test the day before the first
    anniversary and meets it on the anniversary itself. -/
theorem service_cliff_at_first_anniversary_ordinary_dismissal (dayBefore : Nat) :
    ¬ meetsServiceRequirement dayBefore (dayBefore + 1) .otherGround ∧
    meetsServiceRequirement (dayBefore + 1) (dayBefore + 1) .otherGround := by
  simp [meetsServiceRequirement, waives12MonthServiceRule]

/-- Every listed service waiver works independently of the dismissal date. -/
theorem exception_bypasses_12_month_rule (g : DismissalGround) (dismissalDay anniversary : Nat)
    (hEx : waives12MonthServiceRule g = true) :
    meetsServiceRequirement dismissalDay anniversary g :=
  Or.inr hEx

/-- Day-one examples with a common service start and first anniversary. -/
theorem listed_exceptions_qualify_at_zero_weeks (start anniversary : Nat) :
    meetsServiceRequirement start anniversary .pregnancyOrBirthOrBreastfeeding ∧
    meetsServiceRequirement start anniversary .tradeUnion ∧
    meetsServiceRequirement start anniversary .maternityProtectiveLeave ∧
    meetsServiceRequirement start anniversary .adoptiveLeave ∧
    meetsServiceRequirement start anniversary .paternityLeave ∧
    meetsServiceRequirement start anniversary .parentsLeave ∧
    meetsServiceRequirement start anniversary .parentalOrCarersOrWorkLifeLeave ∧
    meetsServiceRequirement start anniversary .protectedDisclosure ∧
    meetsServiceRequirement start anniversary .nationalMinimumWageVictimisation := by
  simp [meetsServiceRequirement, waives12MonthServiceRule]

/-- T4 (Automatically Unfair Does Not Always Waive the 12-Month Rule):
    Certain s. 6(2) automatically unfair grounds (religious/political opinion, civil or
    criminal proceedings, race/colour/sexual orientation, age, Traveller membership)
    are deemed unfair once qualified, yet do NOT waive the 12-month service threshold
    under s. 2(1)(a) of the 1977 Act itself. -/
theorem some_s6_2_grounds_still_require_12_months (d a : Nat) (h : d < a) :
    (isAutomaticallyUnfairGround .religiousOrPoliticalOpinion = true ∧
      ¬ meetsServiceRequirement d a .religiousOrPoliticalOpinion) ∧
    (isAutomaticallyUnfairGround .raceColourSexualOrientation = true ∧
      ¬ meetsServiceRequirement d a .raceColourSexualOrientation) ∧
    (isAutomaticallyUnfairGround .age = true ∧
      ¬ meetsServiceRequirement d a .age) ∧
    (isAutomaticallyUnfairGround .travellingCommunity = true ∧
      ¬ meetsServiceRequirement d a .travellingCommunity) := by
  simp [isAutomaticallyUnfairGround, meetsServiceRequirement, waives12MonthServiceRule, h]

/-- T5 (Real Statutory Drafting Redundancy: s. 6(2B) Strictly Subsumed by s. 6(2C)):
    Every s. 2(1) exclusion overridden by s. 6(2B) (Parental Leave Act 1998) for a
    s. 6(2)(dd) dismissal is also overridden by s. 6(2C) (Carer's Leave Act 2001),
    and s. 6(2C) strictly covers additional categories such as Defence Forces and Gardaí. -/
theorem s6_2B_strictly_subsumed_by_s6_2C :
    (∀ e : Section2Exclusion, overriddenByS6_2B e = true → overriddenByS6_2C e = true) ∧
    (overriddenByS6_2B .e_gardaSiochana = false ∧ overriddenByS6_2C .e_gardaSiochana = true) ∧
    (overriddenByS6_2B .d_defenceForces = false ∧ overriddenByS6_2C .d_defenceForces = true) := by
  refine ⟨?_, by decide, by decide⟩
  intro e h
  cases e <;> simp_all [overriddenByS6_2B, overriddenByS6_2C]

/-- T6 (Standard 104-week Compensation Cap, s. 7(1)(c)(i)):
    For every ground other than a protected disclosure, maximum permissible compensation
    never exceeds 104 weeks' remuneration. -/
theorem standard_compensation_capped_at_104_weeks (g : DismissalGround)
    (hNotPD : g ≠ .protectedDisclosure) (loss : FinancialLoss) (weeklyRem : Nat) :
    maxPermissibleAwardCents g loss weeklyRem ≤ 104 * weeklyRem := by
  unfold maxPermissibleAwardCents maxCompensationCents maxCompensationWeeks
    maxCompensationWeeksNoLoss maxCompensationWeeksStandard
  split
  · simp only [↓reduceIte]
    exact Nat.mul_le_mul_right weeklyRem (by decide : 4 ≤ 104)
  · simp only [Bool.true_eq_false, ↓reduceIte]
    cases g <;> first | exact absurd rfl hNotPD | exact Nat.min_le_right _ _

/-- T7 (No-Financial-Loss 4-Week Cap, s. 7(1)(c)(ii)):
    When an unfairly dismissed employee suffers zero financial loss, maximum statutory
    compensation is 4 weeks' remuneration (strictly below the 104-week cap for positive pay). -/
theorem no_financial_loss_capped_at_4_weeks (g : DismissalGround) (weeklyRem : Nat) :
    maxPermissibleAwardCents g {} weeklyRem = 4 * weeklyRem ∧
    (0 < weeklyRem → maxPermissibleAwardCents g {} weeklyRem < 104 * weeklyRem) := by
  change 4 * weeklyRem = 4 * weeklyRem ∧ (0 < weeklyRem → 4 * weeklyRem < 104 * weeklyRem)
  omega

/-- T8 (Protected disclosure 260-week Ceiling, s. 7(1A)):
    Dismissal for making a protected disclosure lifts the financial-loss ceiling from
    104 weeks to 260 weeks, exactly 2.5 times the standard cap. -/
theorem protected_disclosure_cap_is_260_weeks_and_2_5x_standard (weeklyRem : Nat) :
    maxCompensationCents .protectedDisclosure true weeklyRem = 260 * weeklyRem ∧
    2 * maxCompensationCents .protectedDisclosure true weeklyRem =
      5 * maxCompensationCents .otherGround true weeklyRem := by
  unfold maxCompensationCents maxCompensationWeeks
    maxCompensationWeeksProtectedDisclosure maxCompensationWeeksStandard
  simp only [Bool.true_eq_false, ↓reduceIte]
  constructor
  · trivial
  · omega

/-- Positive statutory financial loss bounds the award when below the weeks ceiling. -/
theorem financial_loss_binds_below_cap (g : DismissalGround) (loss : FinancialLoss) (weeklyRem : Nat)
    (hPos : 0 < loss.totalCents) (hBelow : loss.totalCents ≤ maxCompensationCents g true weeklyRem) :
    maxPermissibleAwardCents g loss weeklyRem = loss.totalCents := by
  simp [maxPermissibleAwardCents, Nat.ne_of_gt hPos, Nat.min_eq_left hBelow]

/-- With no past income loss, future income and lost rights can still give
    an upper bound above four weeks of pay. -/
theorem prospective_loss_and_rights_count :
    let loss : FinancialLoss := {
      estimatedProspectiveIncome := 200_000
      redundancyRights := 30_000
      superannuationRights := 20_000 }
    maxPermissibleAwardCents .otherGround loss 50_000 = 250_000 ∧
    maxPermissibleAwardCents .otherGround {} 50_000 = 200_000 := by decide

/-- T10 (Monotonicity of Compensation Ceiling in Weekly Remuneration):
    Higher weekly remuneration never lowers the statutory compensation ceiling. -/
theorem compensation_cap_monotone_in_remuneration (g : DismissalGround) (incurredLoss : Bool)
    (r1 r2 : Nat) (h : r1 ≤ r2) :
    maxCompensationCents g incurredLoss r1 ≤ maxCompensationCents g incurredLoss r2 := by
  unfold maxCompensationCents
  exact Nat.mul_le_mul_left _ h

end IeLaw.Statutes.Employment.UnfairDismissals1977
