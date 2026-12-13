import IeLaw.Constitution.Rights

/-!
# IeLaw.Statutes.Rights.ChildCare1991

Emergency care orders, interim care orders, care orders, best-interests paramountcy and the views
of the child under ss. 2, 13, 17, 18, 24 and 24A of the **Child Care Act 1991 (No. 17 of 1991)**,
implementing Art. 42A of the Constitution.

Sources (Law Reform Commission revised Act, "Updated to 21 July 2026", stated on 13 December 2026
to be up to date with all changes known to be in force as of 7 December 2026):
- s. 2(1): https://revisedacts.lawreform.ie/eli/1991/act/17/section/2/revised/en/html
  (definition of "child": under 18 years other than a person who is or has been married)
- s. 13: https://revisedacts.lawreform.ie/eli/1991/act/17/section/13/revised/en/html
  (emergency care order: up to 8 days; appeal does not stay operation under s. 13(5))
- s. 17: https://revisedacts.lawreform.ie/eli/1991/act/17/section/17/revised/en/html
  (interim care order: up to 29 days, as substituted from 13 March 2013 by Child Care (Amendment)
  Act 2013 (5/2013), s. 1, or longer with consent of the Child and Family Agency and the parent
  having custody or person acting in loco parentis)
- s. 18: https://revisedacts.lawreform.ie/eli/1991/act/17/section/18/revised/en/html
  (care order: grounds in s. 18(1)(a)-(c) plus necessity limb; duration until 18 or shorter)
- s. 24: https://revisedacts.lawreform.ie/eli/1991/act/17/section/24/revised/en/html
  (substituted from 21 September 2022 by Child Care (Amendment) Act 2022 (21/2022), s. 4,
  S.I. No. 464 of 2022: best interests of the child as paramount consideration)
- s. 24A: https://revisedacts.lawreform.ie/eli/1991/act/17/section/24A/revised/en/html
  (inserted from 23 June 2026 by Child Care (Amendment) Act 2022 (21/2022), s. 5,
  S.I. No. 208 of 2026: views of the child where capable of forming views, in so far as
  practicable)
- Art. 42A: `IeLaw.Constitution.Rights`.

What the Act says:
- s. 2(1): "child" means a person under the age of 18 years other than a person who is or has been
  married.
- s. 13(1)-(2): on application of the Child and Family Agency, a District Court justice may make an
  emergency care order placing the child in the Agency's care for 8 days or a shorter specified
  period where there is reasonable cause to believe there is an immediate and serious risk to the
  child's health or welfare necessitating care, or likely to be such a risk if removed from where
  the child currently is. Under s. 13(5), an appeal does not stay the order.
- s. 17(1)-(2): where a care order application has been or is about to be made and there is
  reasonable cause to believe a s. 18(1)(a)-(c) circumstance exists or has existed and care is
  necessary pending determination, a District Court justice may make an interim care order for up
  to 29 days, or longer where both the Agency and the custodial parent (or person in loco parentis)
  consent. Extensions follow the same 29-day / consent rule.
- s. 18(1): on application of the Child and Family Agency, the court may make a care order if
  satisfied of (a) assault, ill-treatment, neglect or sexual abuse, (b) avoidable impairment or
  neglect of health, development or welfare, or (c) likelihood of such avoidable impairment or
  neglect, AND that the child requires care or protection unlikely to be received without an order.
- s. 24(1): in any proceedings under the Act in relation to the care and protection of a child
  (including High Court special care proceedings under Part IVA), the court shall regard the best
  interests of the child as the paramount consideration.
- s. 24A: in any such proceedings where the child is capable of forming his or her own views, the
  court shall, in so far as practicable, (a) determine the means to facilitate expression of those
  views and (b) give due weight to such views as the child wishes to express, having regard to age
  and maturity.

Not modelled: Garda emergency removal under s. 12, supervision orders in detail under s. 19,
special care order criteria under Part IVA, aftercare under Part VI, and prospective uncommenced
amendments under the Family Courts Act 2024 or Mental Health Act 2026. All judicial assessments
(risk, impairment, necessity, practicability, due weight) are `Prop` parameters.
-/

namespace IeLaw.Statutes.Rights.ChildCare1991

open IeLaw.Constitution.Rights

/-- s. 13(2): maximum duration of an emergency care order in days. -/
def emergencyCareMaxDays : Nat := 8

/-- s. 17(2)(a): maximum duration of an interim care order (or extension) in days without consent
    of both the Child and Family Agency and the custodial parent / person in loco parentis. -/
def interimCareMaxDaysWithoutConsent : Nat := 29

/-- What s. 2(1) needs to know to decide whether a person is a "child". -/
structure Person where
  ageYears : Nat
  isOrHasBeenMarried : Bool
  deriving DecidableEq, Repr

/-- s. 2(1): a person under 18 who is not and has not been married. -/
def isChild (p : Person) : Bool :=
  decide (p.ageYears < 18) && !p.isOrHasBeenMarried

/-! ### Section 13: Emergency care order -/

/-- Application by the Child and Family Agency for an emergency care order under s. 13. -/
structure EmergencyCareApplication where
  subject : Person
  /-- s. 13(1)(a): reasonable cause to believe there is an immediate and serious risk to the
      child's health or welfare necessitating placement in the Agency's care. -/
  immediateAndSeriousRisk : Prop
  /-- s. 13(1)(b): reasonable cause to believe there is likely to be such a risk if the child is
      removed from the place where the child currently is. -/
  likelyRiskIfRemoved : Prop
  /-- Requested duration in days (s. 13(2): at most 8 days). -/
  requestedDays : Nat

/-- s. 13(1)-(2): conditions under which the District Court may make an emergency care order. -/
def emergencyCareOrderAvailable (a : EmergencyCareApplication) : Prop :=
  isChild a.subject = true ∧
  (a.immediateAndSeriousRisk ∨ a.likelyRiskIfRemoved) ∧
  a.requestedDays ≤ emergencyCareMaxDays

/-- s. 13(5): an appeal from an emergency care order does not stay its operation. -/
def emergencyOrderRemainsInForceOnAppeal (_appealLodged : Bool) : Bool := true

/-! ### Section 18: Care order -/

/-- Application by the Child and Family Agency for a care order under s. 18. -/
structure CareOrderApplication where
  subject : Person
  /-- s. 18(1)(a): the child has been or is being assaulted, ill-treated, neglected or sexually
      abused. -/
  assaultedIllTreatedNeglectedOrAbused : Prop
  /-- s. 18(1)(b): the child's health, development or welfare has been or is being avoidably
      impaired or neglected. -/
  avoidablyImpairedOrNeglected : Prop
  /-- s. 18(1)(c): the child's health, development or welfare is likely to be avoidably impaired
      or neglected. -/
  likelyAvoidablyImpairedOrNeglected : Prop
  /-- s. 18(1) necessity limb: the child requires care or protection which the child is unlikely
      to receive unless the court makes a care order. -/
  requiresCareUnlikelyWithoutOrder : Prop
  /-- Included only to prove irrelevance: s. 18 does not depend on whether the parents are
      married. -/
  parentsMarried : Bool

/-- Disjunction of the three threshold grounds in s. 18(1)(a), (b) and (c). -/
def s18ThresholdGround (a : CareOrderApplication) : Prop :=
  a.assaultedIllTreatedNeglectedOrAbused ∨
  a.avoidablyImpairedOrNeglected ∨
  a.likelyAvoidablyImpairedOrNeglected

/-- s. 18(1): both a threshold ground in (a)-(c) and the necessity limb are required. -/
def careOrderAvailable (a : CareOrderApplication) : Prop :=
  isChild a.subject = true ∧
  s18ThresholdGround a ∧
  a.requiresCareUnlikelyWithoutOrder

/-! ### Section 17: Interim care order -/

/-- Application by the Child and Family Agency for an interim care order under s. 17. -/
structure InterimCareApplication where
  subject : Person
  /-- s. 17(1)(a): an application for a care order has been or is about to be made. -/
  careOrderApplicationPending : Bool
  /-- s. 17(1)(b) first limb: reasonable cause to believe a s. 18(1)(a)-(c) circumstance exists or
      has existed. -/
  reasonableCauseS18Ground : Prop
  /-- s. 17(1)(b) second limb: necessary for the protection of the child's health or welfare
      pending determination of the care order application. -/
  necessaryPendingDetermination : Prop
  /-- Requested duration in days. -/
  requestedDays : Nat
  /-- s. 17(2)(b): both the Child and Family Agency and the parent having custody (or person
      acting in loco parentis) consent to a period exceeding 29 days. -/
  agencyAndParentConsent : Bool

/-- s. 17(2): duration is permitted if it does not exceed 29 days, or if both the Agency and the
    custodial parent / person in loco parentis consent. -/
def interimDurationPermitted (days : Nat) (agencyAndParentConsent : Bool) : Bool :=
  decide (days ≤ interimCareMaxDaysWithoutConsent) || agencyAndParentConsent

/-- s. 17(1)-(2): conditions under which the District Court may make an interim care order. -/
def interimCareOrderAvailable (a : InterimCareApplication) : Prop :=
  isChild a.subject = true ∧
  a.careOrderApplicationPending = true ∧
  a.reasonableCauseS18Ground ∧
  a.necessaryPendingDetermination ∧
  interimDurationPermitted a.requestedDays a.agencyAndParentConsent = true

/-! ### Sections 24 and 24A: Best interests paramountcy and views of the child -/

/-- Proceedings under the Child Care Act 1991 in relation to the care and protection of a child. -/
inductive CareProceedingKind where
  | emergencyCareOrder
  | interimCareOrder
  | careOrder
  | supervisionOrder
  | specialCare
  deriving DecidableEq, Repr

/-- s. 24(1): in every care and protection proceeding under the Act, the best interests of the
    child are the paramount consideration. -/
def s24BestInterestsParamount (_ : CareProceedingKind) : Bool := true

/-- How a court handled the child's views under s. 24A. -/
structure S24AViewsCompliance where
  /-- Whether ascertaining and facilitating the child's views is practicable. -/
  practicable : Prop
  /-- s. 24A(a): court determined the means by which to facilitate expression of the child's
      views. -/
  meansDeterminedToFacilitateExpression : Prop
  /-- s. 24A(b): court gave due weight to such views as the child wishes to express, having
      regard to age and maturity. -/
  dueWeightGivenByAgeAndMaturity : Prop

/-- s. 24A: where the child is capable of forming his or her own views, the court shall, in so far
    as practicable, satisfy paragraphs (a) and (b). -/
def s24ACompliant (capableOfFormingViews : Bool) (v : S24AViewsCompliance) : Prop :=
  capableOfFormingViews = true → v.practicable →
    v.meansDeterminedToFacilitateExpression ∧ v.dueWeightGivenByAgeAndMaturity

/-! ### Statutory boundaries and structural theorems -/

/-- s. 2(1) boundary: an unmarried 17-year-old is a child; an 18-year-old is not; a married
    17-year-old is not. -/
theorem s2_child_age_boundary :
    isChild ⟨17, false⟩ = true ∧
    isChild ⟨18, false⟩ = false ∧
    isChild ⟨17, true⟩ = false := by
  decide

/-- s. 13(2) boundary: an emergency care order of 8 days is within the statutory cap; 9 days is
    not. -/
theorem s13_emergency_care_eight_day_boundary :
    let child : Person := ⟨10, false⟩
    emergencyCareOrderAvailable ⟨child, True, False, 8⟩ ∧
    ¬ emergencyCareOrderAvailable ⟨child, True, False, 9⟩ := by
  refine ⟨⟨rfl, Or.inl trivial, by decide⟩, ?_⟩
  intro ⟨_, _, hDays⟩
  exact absurd hDays (by decide)

/-- s. 17(2) boundary: 29 days is permitted without consent; 30 days is barred without consent
    and permitted with consent of both the Agency and the custodial parent. -/
theorem s17_interim_care_twenty_nine_day_boundary :
    interimDurationPermitted 29 false = true ∧
    interimDurationPermitted 30 false = false ∧
    interimDurationPermitted 30 true = true := by
  decide

/-- s. 17(1)(a): an interim care order cannot be made unless a care order application has been or
    is about to be made. -/
theorem s17_requires_pending_care_order_application (a : InterimCareApplication)
    (h : a.careOrderApplicationPending = false) : ¬ interimCareOrderAvailable a := by
  intro ⟨_, hPend, _, _, _⟩
  rw [h] at hPend
  cases hPend

/-- s. 18(1): establishing a threshold ground in (a)-(c) alone is not enough for a care order
    without the necessity limb. -/
theorem s18_necessity_limb_required (a : CareOrderApplication)
    (h : ¬ a.requiresCareUnlikelyWithoutOrder) : ¬ careOrderAvailable a :=
  fun ⟨_, _, hNec⟩ => h hNec

/-- s. 18(1): establishing necessity alone is not enough without one of the threshold grounds
    (a), (b) or (c). -/
theorem s18_threshold_ground_required (a : CareOrderApplication)
    (h : ¬ s18ThresholdGround a) : ¬ careOrderAvailable a :=
  fun ⟨_, hGround, _⟩ => h hGround

/-- s. 18(1) is independent of parental marital status. -/
theorem s18_marital_status_irrelevant (a : CareOrderApplication) (b : Bool) :
    careOrderAvailable { a with parentsMarried := b } ↔ careOrderAvailable a :=
  Iff.rfl

/-- s. 24A: where a child is not capable of forming his or her own views, s. 24A imposes no
    requirement. -/
theorem s24A_incapable_child_vacuously_compliant (v : S24AViewsCompliance) :
    s24ACompliant false v := by
  intro hCap _
  cases hCap

/-- s. 24A: determining means to facilitate expression without giving due weight by age and
    maturity fails s. 24A when the child is capable and it is practicable. -/
theorem s24A_expression_without_due_weight_fails (v : S24AViewsCompliance)
    (hp : v.practicable) (hNoWeight : ¬ v.dueWeightGivenByAgeAndMaturity) :
    ¬ s24ACompliant true v := by
  intro hComp
  exact hNoWeight (hComp rfl hp).2

/-! ### Links to Article 42A -/

/-- Every care and protection proceeding under the Child Care Act 1991 is a State child-protection
    proceeding within Art. 42A.4.1°.i. -/
def toConstitutionalProceeding (_ : CareProceedingKind) : ChildProceeding :=
  .stateChildProtection

/-- **Link theorem (Art. 42A.4.1°).** Section 24(1) makes the child's best interests paramount in
    every care and protection proceeding under the Act, matching Art. 42A.4.1°.i. -/
theorem s24_implements_art42A_4_1 (k : CareProceedingKind) :
    s24BestInterestsParamount k = bestInterestsParamount (toConstitutionalProceeding k) :=
  rfl

/-- **Link theorem (Art. 42A.4.2°).** Compliance with s. 24A satisfies Art. 42A.4.2°'s views duty
    (`viewsDutyMet`) whenever facilitating expression under s. 24A(a) ascertains the child's
    views. -/
theorem s24A_satisfies_art42A_4_2 (k : CareProceedingKind) (capable : Bool)
    (v : S24AViewsCompliance) (h : ViewsHandling)
    (hPracticable : h.practicable → v.practicable)
    (hAscertained : v.meansDeterminedToFacilitateExpression → h.ascertained)
    (hWeight : v.dueWeightGivenByAgeAndMaturity → h.dueWeightByAgeAndMaturity)
    (hComp : s24ACompliant capable v) :
    viewsDutyMet (toConstitutionalProceeding k) capable h := by
  intro hApp hp
  have hCap : capable = true := by
    simp [toConstitutionalProceeding, viewsDutyApplies, bestInterestsParamount] at hApp
    exact hApp
  have ⟨hExpr, hDue⟩ := hComp hCap (hPracticable hp)
  exact ⟨hAscertained hExpr, hWeight hDue⟩

/-- **Link theorem (Art. 42A.2.1°).** A care order made under s. 18 stays within Art. 42A.2.1°
    (`stateMayIntervene`) whenever the constitutional elements of exceptional case, parental
    failure, proportionality and due regard for the child's rights hold, with the statutory s. 18
    threshold ground supplying the prejudice to safety or welfare, regardless of parental marital
    status. -/
theorem care_order_within_art42A_2_1 (a : CareOrderApplication) (hOrder : careOrderAvailable a)
    (exceptionalCase parentsFailInDuty proportionate dueRegard : Prop)
    (hEx : exceptionalCase) (hFail : parentsFailInDuty)
    (hProp : proportionate) (hDue : dueRegard) :
    stateMayIntervene
      { exceptionalCase := exceptionalCase
        parentsFailInDuty := parentsFailInDuty
        safetyOrWelfareLikelyPrejudiced := s18ThresholdGround a
        meansProportionateAsProvidedByLaw := proportionate
        dueRegardForChildRights := dueRegard
        parentsMarried := a.parentsMarried } :=
  ⟨hEx, hFail, hOrder.2.1, hProp, hDue⟩

end IeLaw.Statutes.Rights.ChildCare1991
