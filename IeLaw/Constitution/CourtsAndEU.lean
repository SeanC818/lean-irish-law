import IeLaw.Constitution.Legislation

/-!
# IeLaw.Constitution.CourtsAndEU

Formalizes the structural boundaries of:
- **Article 29.5–29.6**: Dualism — international agreements are NOT domestic law unless
  the Oireachtas so determines.
- **Article 29.4.6°**: EU necessity shield (parameterized over `Judgment.necessitatedEU`).
- **Article 34.3.2°**: Constitutional validity jurisdiction (High Court, Court of Appeal,
  Supreme Court only — lower courts are disabled).
- **Article 35.4**: Judicial removal requires resolutions of BOTH Houses of the Oireachtas.
- **Article 40.3.1°**: Open-world Fundamental Rights catalogue (unenumerated rights cannot
  be closed) + Heaney proportionality argument schema.
- **Article 50**: Continuance of pre-1937 laws iff consistent with the Constitution and unrepealed.
-/

namespace IeLaw.Constitution

/-! ### Article 29.5–29.6: International Treaty Dualism -/

structure InternationalAgreement where
  laidBeforeDail        : Bool
  approvedByDail        : Bool
  enactedByOireachtas   : Bool
  deriving DecidableEq, Repr

/-- Article 29.6: No international agreement shall be part of the domestic law of the State
    save as may be determined by the Oireachtas. -/
def isDomesticLaw (t : InternationalAgreement) : Prop :=
  t.enactedByOireachtas = true

/-- Dualism invariant: laying and approving a treaty in the Dáil does NOT make it domestic law
    without an Oireachtas enactment. -/
theorem treaty_not_domestic_law_without_oireachtas (t : InternationalAgreement)
    (hNoAct : t.enactedByOireachtas = false) :
    ¬ isDomesticLaw t := by
  unfold isDomesticLaw
  rw [hNoAct]
  decide

/-! ### Article 29.4.6°: EU Necessity Shield (Parameterized, Zero Axioms) -/

/-- Under Article 29.4.6°, no provision of the Constitution invalidates a law or measure
    that is necessitated by the obligations of EU membership. -/
def survivesDomesticReview (J : Judgment) (measureId : Nat) : Prop :=
  ¬ J.repugnant measureId ∨ J.necessitatedEU measureId

theorem eu_necessitated_measure_survives_domestic_review (J : Judgment) (m : Nat)
    (hNec : J.necessitatedEU m) :
    survivesDomesticReview J m :=
  Or.inr hNec

/-! ### Article 34.3.2° & 35.4: Court Hierarchy & Judicial Removal -/

inductive IrishCourt where
  | districtCourt
  | circuitCourt
  | highCourt
  | courtOfAppeal
  | supremeCourt
  deriving DecidableEq, Repr

/-- Article 34.3.2°: Validity of any law having regard to the Constitution may ONLY be raised
    in the High Court, Court of Appeal, or Supreme Court. -/
def mayDecideConstitutionalValidity (c : IrishCourt) : Bool :=
  match c with
  | .highCourt | .courtOfAppeal | .supremeCourt => true
  | .districtCourt | .circuitCourt              => false

theorem lower_courts_disabled_from_validity_review :
    mayDecideConstitutionalValidity .districtCourt = false ∧
    mayDecideConstitutionalValidity .circuitCourt = false := by
  decide

/-- Article 35.4.1°: A judge of the Superior Courts shall not be removed from office except for
    stated misbehaviour or incapacity, and then ONLY upon resolutions passed by BOTH Houses. -/
structure JudicialRemovalVote where
  statedMisbehaviourOrIncapacity : Bool
  dailResolutionPassed           : Bool
  seanadResolutionPassed         : Bool
  deriving DecidableEq, Repr

def validJudicialRemoval (v : JudicialRemovalVote) : Prop :=
  v.statedMisbehaviourOrIncapacity = true ∧
  v.dailResolutionPassed = true ∧
  v.seanadResolutionPassed = true

theorem single_house_cannot_remove_judge (b : Bool) :
    ¬ validJudicialRemoval ⟨true, true, false⟩ ∧
    ¬ validJudicialRemoval ⟨true, false, b⟩ ∧
    ¬ validJudicialRemoval ⟨false, true, true⟩ := by
  unfold validJudicialRemoval
  refine ⟨?_, ?_, ?_⟩ <;> intro h <;> simp_all

/-! ### Article 40.3.1°: Open-World Rights & Heaney Proportionality Schema -/

inductive EnumeratedRight where
  | life
  | person
  | goodName
  | propertyRights
  | liberty
  | inviolabilityOfDwelling
  | freeExpression
  | assembly
  | association
  | family
  | education
  | religion
  deriving DecidableEq, Repr

/-- Open-world rights type: always extensible with unenumerated/derived rights recognized by
    the Courts under Article 40.3.1° (e.g. Ryan v AG, McGee, N.H.V.). -/
inductive PersonalRight where
  | enumerated (r : EnumeratedRight)
  | derived (caseTag : String)
  deriving DecidableEq, Repr

structure RightsCatalogue where
  recognized : PersonalRight → Prop
  includesEnumerated : ∀ e, recognized (.enumerated e)

/-- Open-world theorem: for ANY unenumerated right tag, there exists a valid constitutional
    `RightsCatalogue` recognizing it — preventing false closed-world proofs. -/
theorem rights_catalogue_is_open (tag : String) :
    ∃ C : RightsCatalogue, C.recognized (.derived tag) :=
  ⟨{ recognized := fun _ => True, includesEnumerated := fun _ => trivial }, trivial⟩

/-- Structured Heaney v Ireland [1994] proportionality test schema (all 3 limbs explicit). -/
structure HeaneyProportionality where
  rationallyConnectedToObjective : Prop
  impairsRightAsLittleAsPossible : Prop
  effectsProportionateToObjective : Prop

def HeaneyProportionality.satisfied (h : HeaneyProportionality) : Prop :=
  h.rationallyConnectedToObjective ∧
  h.impairsRightAsLittleAsPossible ∧
  h.effectsProportionateToObjective

/-! ### Article 50.1: Continuity of Pre-1937 Laws -/

def pre1937LawContinuesInForce (consistentWithConstitution repealed : Bool) : Bool :=
  consistentWithConstitution && !repealed

theorem inconsistent_pre1937_law_does_not_continue (rep : Bool) :
    pre1937LawContinuesInForce false rep = false := by
  rfl

end IeLaw.Constitution
