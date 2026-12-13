import IeLaw.Constitution.Bilingual

/-!
# IeLaw.Constitution.Rights

Articles 41 (the Family), 42 (Education), 42A (Children), 43 (Private Property) and 44 (Religion)
of Bunreacht na hÉireann.

Source: https://www.irishstatutebook.ie/eli/cons/en/html and
https://www.irishstatutebook.ie/eli/cons/ga/html, fetched in this session and identical to the
copies hashed in `Corpus.lean`.

These Articles mostly protect values whose application is for the courts ("reasonable prospect",
"such provision as the Court considers proper", "common good", "public order and morality",
"proportionate means"). Every such
standard is a `Prop` parameter here. What is proved is the structure the text fixes: which
conditions are necessary, which bars are absolute and which are qualified, and which facts the
text makes irrelevant.

Current text notes:
- Art. 41.3.2° as it now stands has three conditions and states no period of living apart. Any
  such period now comes from "any further conditions prescribed by law" (41.3.2°.iii), so it is a
  parameter here. No statutory figure is used.
- Art. 41.2 (woman in the home) is still in the current eISB text. Its first subsection, 41.2.1°,
  is recorded verbatim as declaratory; 41.2.2° (the State's endeavour about mothers' economic
  necessity) also remains in the text and is not modelled.
-/

namespace IeLaw.Constitution.Rights

open IeLaw.Constitution

/-! ### Article 41: the Family -/

/-- A clause recorded verbatim because it is declaratory and has no rule to execute. -/
structure DeclaratoryClause where
  provision : String
  en : String
  ga : String
  deriving Repr

/-- Art. 41.2.1°, declaratory. -/
def art41_2_1 : DeclaratoryClause :=
  { provision := "41.2.1°"
    en := "In particular, the State recognises that by her life within the home, woman gives to the State a support without which the common good cannot be achieved."
    ga := "Go sonrach, admhaíonn an Stát go dtugann an bhean don Stát, trína saol sa teaghlach, cúnamh nach bhféadfaí leas an phobail a ghnóthú dá éagmais." }

/-- Facts in a divorce application. -/
structure DivorceFacts where
  courtDesignatedByLaw : Bool
  /-- How long the spouses have lived apart. The Constitution no longer uses this. -/
  monthsLivingApart : Nat
  deriving DecidableEq, Repr

/-- The findings Art. 41.3.2° requires the court to be "satisfied" of. Both are judgments. -/
structure DivorceFindings where
  /-- 41.3.2°.i: "there is no reasonable prospect of a reconciliation between the spouses" -/
  noReasonableProspectOfReconciliation : Prop
  /-- 41.3.2°.ii: "such provision as the Court considers proper having regard to the
      circumstances exists or will be made for the spouses, any children of either or both of them
      and any other person prescribed by law" -/
  properProvision : Prop

/-- 41.3.2°.iii: "any further conditions prescribed by law". The law may look at any fact. -/
abbrev DivorceLaw := DivorceFacts → Prop

/-- Art. 41.3.2°: a designated court "may grant a dissolution of marriage where, but only where"
    the three conditions hold. -/
def mayGrantDissolution (law : DivorceLaw) (f : DivorceFacts) (j : DivorceFindings) : Prop :=
  f.courtDesignatedByLaw = true ∧ j.noReasonableProspectOfReconciliation ∧ j.properProvision ∧ law f

/-- "But only where": each condition is necessary. -/
theorem art41_3_2_conditions_necessary (law : DivorceLaw) (f : DivorceFacts) (j : DivorceFindings)
    (h : mayGrantDissolution law f j) :
    f.courtDesignatedByLaw = true ∧ j.noReasonableProspectOfReconciliation ∧
    j.properProvision ∧ law f :=
  h

/-- The current Art. 41.3.2° sets no minimum period of living apart. Under a law that adds no
    further condition, a designated court satisfied of 41.3.2°.i and .ii may grant a dissolution
    with zero months apart. Any minimum period comes from law, not from the Constitution. -/
theorem art41_3_2_no_constitutional_separation_period (j : DivorceFindings)
    (hRecon : j.noReasonableProspectOfReconciliation) (hProv : j.properProvision) :
    mayGrantDissolution (fun _ => True) ⟨true, 0⟩ j :=
  ⟨rfl, hRecon, hProv, trivial⟩

/-- A law may impose a period under 41.3.2°.iii, and then no dissolution is possible below it. -/
theorem art41_3_2_law_may_impose_period (k : Nat) (f : DivorceFacts) (j : DivorceFindings)
    (hShort : f.monthsLivingApart < k) :
    ¬ mayGrantDissolution (fun g => k ≤ g.monthsLivingApart) f j := by
  intro ⟨_, _, _, hLaw⟩
  omega

/-- A party to a marriage: a sex and everything else about them. -/
structure Party (Sex Other : Type) where
  sex : Sex
  rest : Other

/-- Capacity conditions a marriage law sets for two persons. -/
abbrev MarriageLaw (Sex Other : Type) := Party Sex Other → Party Sex Other → Prop

/-- Art. 41.4: marriage "by two persons without distinction as to their sex". A marriage law
    respects this when changing either party's sex never changes the result. -/
def sexBlind {Sex Other : Type} (L : MarriageLaw Sex Other) : Prop :=
  ∀ (a b : Other) (s₁ s₂ t₁ t₂ : Sex), L ⟨s₁, a⟩ ⟨s₂, b⟩ ↔ L ⟨t₁, a⟩ ⟨t₂, b⟩

/-- Art. 41.4: a law limiting marriage to parties of different sex is incompatible with the
    current text, as soon as there are two sexes to distinguish. -/
theorem art41_4_opposite_sex_rule_not_sex_blind {Sex Other : Type} (m f : Sex) (hmf : m ≠ f)
    (o : Other) :
    ¬ sexBlind (fun (p q : Party Sex Other) => p.sex ≠ q.sex) := by
  intro h
  have := (h o o m f m m).mp hmf
  exact this rfl

/-! ### Article 42: Education -/

/-- Art. 42.2: where parents may provide education. -/
inductive EducationSetting where
  | home
  | privateSchool
  | stateRecognisedOrEstablishedSchool
  deriving DecidableEq, Repr

/-- A State education policy, as far as Art. 42.3 and 42.4 constrain it. -/
structure EducationPolicy where
  /-- Obliges parents to send children to State schools or a designated type of school. -/
  compelsSchoolType : Bool
  /-- Art. 42.3.2°: requires that children receive "a certain minimum education". -/
  requiresMinimumEducation : Bool
  /-- Art. 42.4: "shall provide for free primary education". -/
  providesFreePrimaryEducation : Bool
  deriving DecidableEq, Repr

/-- Art. 42.3 and 42.4 for one family. `objects` means the compulsion would violate the
    parents' "conscience and lawful preference" (a question of fact). -/
def art42Compliant (p : EducationPolicy) (objects : Bool) : Prop :=
  (objects = true → p.compelsSchoolType = false) ∧
  p.requiresMinimumEducation = true ∧
  p.providesFreePrimaryEducation = true

instance (p : EducationPolicy) (o : Bool) : Decidable (art42Compliant p o) := by
  unfold art42Compliant; exact inferInstance

/-- Art. 42.3.1° and 42.3.2° do not conflict: requiring a minimum education without compelling
    a type of school satisfies both for every family. -/
theorem art42_3_minimum_education_without_compulsion_compliant (objects : Bool) :
    art42Compliant ⟨false, true, true⟩ objects := by
  cases objects <;> decide

/-- Art. 42.3.1°: compelling a type of school fails for objecting parents, even with free primary
    education and a minimum standard. -/
theorem art42_3_1_compulsion_fails_for_objectors :
    ¬ art42Compliant ⟨true, true, true⟩ true := by
  decide

/-- Art. 42.3.2° is a duty, not a permission: a policy requiring no minimum education fails. -/
theorem art42_3_2_minimum_education_is_mandatory (c f o : Bool) :
    ¬ art42Compliant ⟨c, false, f⟩ o := by
  intro ⟨_, h, _⟩
  cases h

/-! ### Article 42A: Children -/

/-- Art. 42A.2.1°: the elements of a State intervention to supply the place of parents. -/
structure InterventionCase where
  exceptionalCase : Prop
  parentsFailInDuty : Prop
  safetyOrWelfareLikelyPrejudiced : Prop
  meansProportionateAsProvidedByLaw : Prop
  /-- "but always with due regard for the natural and imprescriptible rights of the child" -/
  dueRegardForChildRights : Prop
  parentsMarried : Bool

/-- Art. 42A.2.1°: the selected conditions under which the State "shall ... endeavour to supply
    the place of the parents". This is a screen of necessary elements, not a full test of a lawful
    intervention: the governing law's own conditions are outside the model. -/
def stateMayIntervene (c : InterventionCase) : Prop :=
  c.exceptionalCase ∧ c.parentsFailInDuty ∧ c.safetyOrWelfareLikelyPrejudiced ∧
  c.meansProportionateAsProvidedByLaw ∧ c.dueRegardForChildRights

/-- Art. 42A.2.1°: "regardless of their marital status". -/
theorem art42A_2_1_marital_status_irrelevant (c : InterventionCase) (b : Bool) :
    stateMayIntervene { c with parentsMarried := b } ↔ stateMayIntervene c :=
  Iff.rfl

/-- Art. 42A.2.1°: without proportionate means there is no lawful intervention, however serious
    the failure. -/
theorem art42A_2_1_proportionality_necessary (c : InterventionCase)
    (h : ¬ c.meansProportionateAsProvidedByLaw) : ¬ stateMayIntervene c :=
  fun ⟨_, _, _, hp, _⟩ => h hp

/-- Art. 42A.2.1°: an intervention without due regard for the child's own rights is not within
    the Article, however serious the parents' failure. -/
theorem art42A_2_1_due_regard_necessary (c : InterventionCase)
    (h : ¬ c.dueRegardForChildRights) : ¬ stateMayIntervene c :=
  fun ⟨_, _, _, _, hr⟩ => h hr

/-- Art. 42A.2.2°: adoption where parents have failed for a period prescribed by law and the
    child's best interests require it. The period is a parameter set by law. -/
def adoptionOnFailureAvailable (prescribedMonths failedMonths : Nat) (bestInterests : Prop) :
    Prop :=
  prescribedMonths ≤ failedMonths ∧ bestInterests

theorem art42A_2_2_monotone_in_failure (p m n : Nat) (bi : Prop) (hmn : m ≤ n)
    (h : adoptionOnFailureAvailable p m bi) : adoptionOnFailureAvailable p n bi :=
  ⟨Nat.le_trans h.1 hmn, h.2⟩

/-- Art. 42A.4.1°: kinds of proceedings. -/
inductive ChildProceeding where
  /-- 42A.4.1°.i: brought by the State, as guardian of the common good, "for the purpose of
      preventing the safety and welfare of any child from being prejudicially affected". -/
  | stateChildProtection
  /-- Proceedings brought by the State for any other purpose: not within 42A.4.1°.i. -/
  | stateOtherPurpose
  | adoption               -- 42A.4.1°.ii
  | guardianship           -- 42A.4.1°.ii
  | custody                -- 42A.4.1°.ii
  | access                 -- 42A.4.1°.ii
  | otherProceeding
  deriving DecidableEq, Repr

/-- Art. 42A.4.1°: the proceedings in which law must make the best interests of the child "the
    paramount consideration". -/
def bestInterestsParamount : ChildProceeding → Bool
  | .stateOtherPurpose | .otherProceeding => false
  | _ => true

/-- Art. 42A.4.2°: the duty about the child's views applies in the same proceedings, and only for
    a child "capable of forming his or her own views". -/
def viewsDutyApplies (k : ChildProceeding) (capableOfFormingViews : Bool) : Bool :=
  bestInterestsParamount k && capableOfFormingViews

/-- How a proceeding handled the child's views. `practicable` is a judgment for the law and the
    courts, so it is a parameter. -/
structure ViewsHandling where
  /-- Ascertaining the child's views is practicable in this proceeding. -/
  practicable : Prop
  ascertained : Prop
  /-- The views were given "due weight having regard to the age and maturity of the child". -/
  dueWeightByAgeAndMaturity : Prop

/-- Art. 42A.4.2°: what law must secure "as far as practicable": where the duty applies and it is
    practicable, the views are ascertained and given due weight by age and maturity. The Article
    is a direction to make provision by law; this predicate records the result that law must aim
    at, not a rule the Article applies directly to each case. -/
def viewsDutyMet (k : ChildProceeding) (capable : Bool) (h : ViewsHandling) : Prop :=
  viewsDutyApplies k capable = true → h.practicable →
    h.ascertained ∧ h.dueWeightByAgeAndMaturity

theorem art42A_4_listed_proceedings_paramount :
    [ChildProceeding.stateChildProtection, .adoption, .guardianship, .custody, .access].all
      bestInterestsParamount = true := by
  decide

/-- Art. 42A.4.1°.i covers State proceedings only when brought for the protective purpose. -/
theorem art42A_4_1_state_proceedings_need_protective_purpose :
    bestInterestsParamount .stateOtherPurpose = false := rfl

theorem art42A_4_2_views_only_where_capable (k : ChildProceeding) :
    viewsDutyApplies k false = false := by
  cases k <;> rfl

/-- Art. 42A.4.2° is qualified by "as far as practicable": where ascertaining the child's views
    is not practicable, the duty does not require it, even for a capable child in a covered
    proceeding. -/
theorem art42A_4_2_qualified_by_practicability (k : ChildProceeding) (capable : Bool)
    (h : ViewsHandling) (hNot : ¬ h.practicable) : viewsDutyMet k capable h :=
  fun _ hp => absurd hp hNot

/-- Art. 42A.4.2° asks for due weight by age and maturity, not only for the views to be heard:
    ascertaining views without due weight fails the duty where it applies and is practicable. -/
theorem art42A_4_2_hearing_without_due_weight_fails (k : ChildProceeding)
    (hk : bestInterestsParamount k = true) (h : ViewsHandling) (hp : h.practicable)
    (hNoWeight : ¬ h.dueWeightByAgeAndMaturity) : ¬ viewsDutyMet k true h := by
  intro hm
  have hApp : viewsDutyApplies k true = true := by simp [viewsDutyApplies, hk]
  exact hNoWeight (hm hApp hp).2

/-! ### Article 43: Private Property -/

/-- A law affecting property rights. -/
structure PropertyLaw where
  /-- Art. 43.1.2°: attempts to abolish the right of private ownership. -/
  abolishesPrivateOwnership : Bool
  /-- Art. 43.1.2°: attempts to abolish the general right to transfer, bequeath and inherit. -/
  abolishesGeneralRightToTransferBequeathInherit : Bool
  /-- Art. 43.2.2°: delimits the exercise of those rights. -/
  delimitsExercise : Bool
  /-- Art. 43.2: whether the delimitation reconciles the rights with "the exigencies of the
      common good", in line with "the principles of social justice". A judicial question. -/
  reconcilesWithCommonGood : Prop

def art43Valid (l : PropertyLaw) : Prop :=
  l.abolishesPrivateOwnership = false ∧
  l.abolishesGeneralRightToTransferBequeathInherit = false ∧
  (l.delimitsExercise = true → l.reconcilesWithCommonGood)

/-- Art. 43.1.2° is absolute: no common-good justification saves a law abolishing private
    ownership. -/
theorem art43_abolition_never_saved (l : PropertyLaw) (h : l.abolishesPrivateOwnership = true) :
    ¬ art43Valid l := by
  intro ⟨h', _, _⟩
  rw [h] at h'
  contradiction

/-- Art. 43.2.2° is qualified: a law that only delimits is valid exactly when it serves the common
    good. -/
theorem art43_delimitation_valid_iff_common_good (p : Prop) :
    art43Valid ⟨false, false, true, p⟩ ↔ p := by
  unfold art43Valid
  simp

/-! ### Article 44: Religion -/

/-- A State measure, as far as Art. 44.2.1° to 44.2.3° constrain it. -/
structure ReligionMeasure where
  /-- Art. 44.2.2°: "The State guarantees not to endow any religion." -/
  endowsReligion : Bool
  /-- Art. 44.2.3°: imposes disabilities or discriminates on religious profession, belief or
      status. -/
  discriminatesOnReligion : Bool
  /-- Art. 44.2.1°: restricts freedom of conscience or the free profession and practice of
      religion. -/
  restrictsPractice : Bool
  /-- Art. 44.2.1°: the restriction is required by "public order and morality". -/
  publicOrderAndMorality : Prop

def art44Valid (m : ReligionMeasure) : Prop :=
  m.endowsReligion = false ∧ m.discriminatesOnReligion = false ∧
  (m.restrictsPractice = true → m.publicOrderAndMorality)

/-- Art. 44.2.2° is absolute: the public order and morality qualifier of 44.2.1° cannot save an
    endowment of religion. -/
theorem art44_2_2_endowment_never_saved (p : Prop) (d r : Bool) :
    ¬ art44Valid ⟨true, d, r, p⟩ := by
  intro ⟨h, _, _⟩
  cases h

/-- Art. 44.2.1° is qualified: a restriction on practice that neither endows nor discriminates is
    valid exactly when public order and morality require it. -/
theorem art44_2_1_restriction_qualified (p : Prop) :
    art44Valid ⟨false, false, true, p⟩ ↔ p := by
  unfold art44Valid
  simp

/-- Art. 44.2.4°: a school aid scheme, as a function of a school's denomination and its other
    features. -/
def schoolAidNonDiscriminatory {Denomination Features : Type}
    (aid : Denomination → Features → Nat) : Prop :=
  ∀ d e f, aid d f = aid e f

/-- Art. 44.2.4°: a scheme that pays two otherwise identical schools differently because of
    their denominations is invalid. -/
theorem art44_2_4_unequal_aid_invalid {Denomination Features : Type}
    (aid : Denomination → Features → Nat) (d e : Denomination) (f : Features)
    (h : aid d f ≠ aid e f) : ¬ schoolAidNonDiscriminatory aid :=
  fun hN => h (hN d e f)

/-- Art. 44.2.6°: property of a religious denomination or educational institution may be
    diverted only "for necessary works of public utility and on payment of compensation". -/
def mayDivertProperty (necessaryPublicUtility : Prop) (compensationPaid : Bool) : Prop :=
  necessaryPublicUtility ∧ compensationPaid = true

theorem art44_2_6_compensation_alone_insufficient :
    ¬ mayDivertProperty False true := fun h => h.1

theorem art44_2_6_necessity_alone_insufficient (p : Prop) :
    ¬ mayDivertProperty p false := fun h => by cases h.2

/-- A wording lead for a reader to check, not a finding: the English verb is "endow" while the
    Irish verb is "maoiniú" (to fund or finance), and the object is "aon chóras creidimh" (any
    system of belief). Under Art. 25.5.4° the Irish text prevails if they conflict. -/
def art44_2_2_wording_lead : DivergenceObligation :=
  { article := "44.2.2°"
    summary := "English 'endow any religion'; Irish 'gan aon chóras creidimh a mhaoiniú'. Possible difference in the verb's scope; a lead, not a finding."
    enExcerpt := "The State guarantees not to endow any religion."
    gaExcerpt := "Ráthaíonn an Stát gan aon chóras creidimh a mhaoiniú." }

end IeLaw.Constitution.Rights
