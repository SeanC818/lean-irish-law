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
- **s. 2(1)(a)**: General exclusion of employees with less than **1 year (12 months / 52 weeks)**
  of continuous service at the date of dismissal.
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
- **s. 7(1)(c) and s. 7(1A) Compensation ceilings**:
  - General financial loss ceiling: **104 weeks' remuneration** (2 years) under s. 7(1)(c)(i).
  - No financial loss ceiling: **4 weeks' remuneration** under s. 7(1)(c)(ii).
  - Protected disclosure financial loss ceiling: **260 weeks' remuneration** (5 years) under s. 7(1A).

Judgment-dependent elements ("substantial grounds justifying the dismissal" under s. 6(1),
and "just and equitable having regard to all the circumstances" under s. 7(1)(c)) are
parameterised honestly as `Prop` fields rather than approximated by invented rules.
All monetary amounts are exact Euro cents (`Nat`). Zero custom axioms.
-/

namespace IeLaw.Statutes.Employment.UnfairDismissals1977

def minContinuousServiceWeeks : Nat := 52           -- s. 2(1)(a) (1 year / 12 months)
def maxCompensationWeeksStandard : Nat := 104       -- s. 7(1)(c)(i) (2 years)
def maxCompensationWeeksNoLoss : Nat := 4           -- s. 7(1)(c)(ii)
def maxCompensationWeeksProtectedDisclosure : Nat := 260 -- s. 7(1A) (5 years)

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
  | otherGround                        -- General dismissal (tested under s. 6(1)/(4)/(6))
  deriving DecidableEq, Repr

/-- Section 6(2) and NMW Act 2000, s. 36(2): Whether a dismissal resulting wholly or mainly
    from `g` is deemed automatically unfair by statute. -/
def isAutomaticallyUnfairGround (g : DismissalGround) : Bool :=
  match g with
  | .otherGround => false
  | _ => true

/-- Whether `g` waives the s. 2(1)(a) requirement of 12 months' (52 weeks') continuous service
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

/-- Predicate: An employee with `serviceWeeks` weeks of continuous service satisfies the
    service-length gateway of s. 2(1)(a) for a dismissal on ground `g`.
    (Assumes the employee is not separately excluded under s. 2(1)(b)-(l) or s. 2(2).) -/
def meetsServiceRequirement (serviceWeeks : Nat) (g : DismissalGround) : Prop :=
  serviceWeeks ≥ minContinuousServiceWeeks ∨ waives12MonthServiceRule g = true

instance (w : Nat) (g : DismissalGround) : Decidable (meetsServiceRequirement w g) := by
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
  | j_repealed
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
  | .i_localAuthorityCEO
  | .j_repealed => true
  | .k_hseCEO
  | .l_tuslaCEO => false

/-- Section 7(1)(c) and s. 7(1A): Statutory ceiling in weeks of remuneration.
    - No financial loss (`incurredLoss = false`): 4 weeks (s. 7(1)(c)(ii)).
    - Financial loss + protected disclosure: 260 weeks / 5 years (s. 7(1A)).
    - Financial loss + any other ground: 104 weeks / 2 years (s. 7(1)(c)(i)). -/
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

/-- Maximum legally permissible compensation award in Euro cents given actual financial loss
    `financialLossCents` and `weeklyRemunerationCents`:
    - If `financialLossCents = 0`: capped at 4 weeks' remuneration (s. 7(1)(c)(ii)).
    - If `financialLossCents > 0`: capped at `min financialLossCents (capWeeks * weeklyRem)`. -/
def maxPermissibleAwardCents (g : DismissalGround)
    (financialLossCents weeklyRemunerationCents : Nat) : Nat :=
  if financialLossCents = 0 then
    maxCompensationCents g false weeklyRemunerationCents
  else
    Nat.min financialLossCents (maxCompensationCents g true weeklyRemunerationCents)

/-- Section 7(1)(c) lawful compensation award predicate, parameterising the tribunal's
    judgment (`justAndEquitable`) honestly alongside the hard statutory cap. -/
def isLawfulCompensationAward (g : DismissalGround)
    (financialLossCents weeklyRemunerationCents awardCents : Nat)
    (justAndEquitable : Prop) : Prop :=
  awardCents ≤ maxPermissibleAwardCents g financialLossCents weeklyRemunerationCents ∧
  justAndEquitable

/-! ### Machine-Checked Statutory Theorems -/

/-- T1 (12-Month Service Cliff for Ordinary Dismissals, s. 2(1)(a)):
    An employee dismissed on an ordinary ground with 51 weeks' continuous service fails
    the service threshold, while 52 weeks' service satisfies it. -/
theorem service_cliff_at_52_weeks_ordinary_dismissal :
    ¬ meetsServiceRequirement 51 .otherGround ∧
    meetsServiceRequirement 52 .otherGround := by
  decide

/-- T2 (Day-One Protection for Every Listed Service Exception):
    Whenever a dismissal falls under a statutory exception to s. 2(1)(a), any service
    duration (including 0 weeks / day one) satisfies the service requirement. -/
theorem exception_bypasses_12_month_rule (g : DismissalGround) (serviceWeeks : Nat)
    (hEx : waives12MonthServiceRule g = true) :
    meetsServiceRequirement serviceWeeks g :=
  Or.inr hEx

/-- T3 (Concrete Verification of Listed Day-One Exceptions):
    Pregnancy, trade union membership, maternity leave, adoptive leave, paternity leave,
    parent's leave, parental/carer's leave, protected disclosures, and NMW victimisation
    all satisfy the service gateway with 0 weeks of continuous service. -/
theorem listed_exceptions_qualify_at_zero_weeks :
    meetsServiceRequirement 0 .pregnancyOrBirthOrBreastfeeding ∧
    meetsServiceRequirement 0 .tradeUnion ∧
    meetsServiceRequirement 0 .maternityProtectiveLeave ∧
    meetsServiceRequirement 0 .adoptiveLeave ∧
    meetsServiceRequirement 0 .paternityLeave ∧
    meetsServiceRequirement 0 .parentsLeave ∧
    meetsServiceRequirement 0 .parentalOrCarersOrWorkLifeLeave ∧
    meetsServiceRequirement 0 .protectedDisclosure ∧
    meetsServiceRequirement 0 .nationalMinimumWageVictimisation := by
  decide

/-- T4 (Automatically Unfair Does Not Always Waive the 12-Month Rule):
    Certain s. 6(2) automatically unfair grounds (religious/political opinion, civil or
    criminal proceedings, race/colour/sexual orientation, age, Traveller membership)
    are deemed unfair once qualified, yet do NOT waive the 12-month service threshold
    under s. 2(1)(a) of the 1977 Act itself. -/
theorem some_s6_2_grounds_still_require_12_months :
    (isAutomaticallyUnfairGround .religiousOrPoliticalOpinion = true ∧
      ¬ meetsServiceRequirement 26 .religiousOrPoliticalOpinion) ∧
    (isAutomaticallyUnfairGround .raceColourSexualOrientation = true ∧
      ¬ meetsServiceRequirement 26 .raceColourSexualOrientation) ∧
    (isAutomaticallyUnfairGround .age = true ∧
      ¬ meetsServiceRequirement 26 .age) ∧
    (isAutomaticallyUnfairGround .travellingCommunity = true ∧
      ¬ meetsServiceRequirement 26 .travellingCommunity) := by
  decide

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

/-- T6 (Standard 2-Year / 104-Week Compensation Cap, s. 7(1)(c)(i)):
    For every ground other than a protected disclosure, maximum permissible compensation
    never exceeds 104 weeks' remuneration. -/
theorem standard_compensation_capped_at_104_weeks (g : DismissalGround)
    (hNotPD : g ≠ .protectedDisclosure) (loss weeklyRem : Nat) :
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
    maxPermissibleAwardCents g 0 weeklyRem = 4 * weeklyRem ∧
    (0 < weeklyRem → maxPermissibleAwardCents g 0 weeklyRem < 104 * weeklyRem) := by
  unfold maxPermissibleAwardCents maxCompensationCents maxCompensationWeeks
    maxCompensationWeeksNoLoss
  simp only [↓reduceIte]
  constructor
  · trivial
  · intro hPos
    omega

/-- T8 (Protected Disclosure 5-Year / 260-Week Ceiling, s. 7(1A)):
    Dismissal for making a protected disclosure lifts the financial-loss ceiling from
    104 weeks (2 years) to 260 weeks (5 years), exactly 2.5 times the standard cap. -/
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

/-- T9 (Actual Financial Loss Binds Below the Statutory Cap):
    Because s. 7(1)(c)(i) compensates financial loss up to the cap rather than awarding
    a flat sum, any positive loss strictly below the ceiling caps recovery at actual loss. -/
theorem actual_loss_binds_below_cap (g : DismissalGround) (loss weeklyRem : Nat)
    (hPos : 0 < loss) (hBelow : loss ≤ maxCompensationCents g true weeklyRem) :
    maxPermissibleAwardCents g loss weeklyRem = loss := by
  unfold maxPermissibleAwardCents
  have hNe : ¬ loss = 0 := by omega
  simp only [hNe, ↓reduceIte]
  exact Nat.min_eq_left hBelow

/-- T10 (Monotonicity of Compensation Ceiling in Weekly Remuneration):
    Higher weekly remuneration never lowers the statutory compensation ceiling. -/
theorem compensation_cap_monotone_in_remuneration (g : DismissalGround) (incurredLoss : Bool)
    (r1 r2 : Nat) (h : r1 ≤ r2) :
    maxCompensationCents g incurredLoss r1 ≤ maxCompensationCents g incurredLoss r2 := by
  unfold maxCompensationCents
  exact Nat.mul_le_mul_left _ h

end IeLaw.Statutes.Employment.UnfairDismissals1977
