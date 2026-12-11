import IeLaw.Constitution.Legislation

/-!
# IeLaw.Constitution.Government

Formalizes Article 28 of Bunreacht na hÉireann:
- **Article 28.1**: Government consists of not less than 7 and not more than 15 members.
- **Article 28.7.1°**: Taoiseach, Tánaiste, and Minister for Finance must be members of Dáil Éireann.
- **Article 28.7.2°**: Other members must be members of the Dáil or Seanad, with at most 2 Senators.
- **Article 28.10 & 28.11**: Caretaker continuity safety + proved non-liveness of Government formation.
-/

namespace IeLaw.Constitution

structure CabinetComposition where
  dailMembers       : Nat
  seanadMembers     : Nat
  taoiseachInDail   : Bool
  tanaisteInDail    : Bool
  financeInDail     : Bool
  deriving DecidableEq, Repr

def CabinetComposition.total (c : CabinetComposition) : Nat :=
  c.dailMembers + c.seanadMembers

/-- Well-formedness predicate encoding Articles 28.1 and 28.7. -/
def validCabinet (c : CabinetComposition) : Prop :=
  7 ≤ c.total ∧
  c.total ≤ 15 ∧
  c.taoiseachInDail = true ∧
  c.tanaisteInDail = true ∧
  c.financeInDail = true ∧
  c.seanadMembers ≤ 2

/-- Derived consequence of Articles 28.1 + 28.7.2°: every valid Irish Government must
    contain at least 5 TDs (Dáil members). -/
theorem valid_cabinet_has_at_least_five_tds (c : CabinetComposition)
    (h : validCabinet c) :
    c.dailMembers ≥ 5 := by
  obtain ⟨hMin, _, _, _, _, hMaxSeanad⟩ := h
  unfold CabinetComposition.total at hMin
  omega

/-- Caretaker executive continuity state machine (Articles 28.10–28.11). -/
inductive ExecutiveStatus where
  | fullGovernment (taoiseachId : Nat)
  | caretakerGovernment (outgoingTaoiseachId : Nat) (failedNominations : Nat)
  deriving DecidableEq, Repr

inductive GovAction where
  | taoiseachResigns                  -- Art. 28.9 / 28.10: outgoing Government enters caretaker role (28.11)
  | dailFailsToNominate               -- Repeated failed Dáil votes (e.g., 2016 / 2020)
  | dailNominatesAndAppoints (newId : Nat)
  deriving DecidableEq, Repr

inductive GovStep : ExecutiveStatus → GovAction → ExecutiveStatus → Prop where
  | resign {id} :
      GovStep (.fullGovernment id) .taoiseachResigns (.caretakerGovernment id 0)
  | failNom {id k} :
      GovStep (.caretakerGovernment id k) .dailFailsToNominate (.caretakerGovernment id (k + 1))
  | appoint {oldId newId k} :
      GovStep (.caretakerGovernment oldId k) (.dailNominatesAndAppoints newId) (.fullGovernment newId)

inductive GovReachable : ExecutiveStatus → ExecutiveStatus → Prop where
  | refl (s : ExecutiveStatus) : GovReachable s s
  | step {s₁ s₂ s₃ a} : GovStep s₁ a s₂ → GovReachable s₂ s₃ → GovReachable s₁ s₃

/-- Every ExecutiveStatus has an active holder of executive power (full or caretaker). -/
def hasActiveExecutive : ExecutiveStatus → Prop
  | .fullGovernment _          => True
  | .caretakerGovernment _ _   => True

/-- Safety theorem (Art. 28.11): executive authority never vanishes across any lawful trace. -/
theorem executive_continuity_safety (s s' : ExecutiveStatus) (_h : GovReachable s s') :
    hasActiveExecutive s' := by
  cases s' <;> trivial

/-- Proved non-liveness: for ANY number `n` of rounds, there is a lawful trace from a
    resigned Government that remains in caretaker status after `n` failed Dáil nominations —
    the Constitution guarantees continuity, not that the Dáil will elect a Taoiseach. -/
theorem caretaker_unbounded_non_liveness (id n : Nat) :
    GovReachable (.caretakerGovernment id 0) (.caretakerGovernment id n) := by
  induction n with
  | zero => exact GovReachable.refl _
  | succ k ih =>
    have hLast : GovReachable (.caretakerGovernment id k) (.caretakerGovernment id (k + 1)) :=
      GovReachable.step GovStep.failNom (GovReachable.refl _)
    -- Compose `ih` with `hLast`
    clear hLast
    have recComp : ∀ {a b c : ExecutiveStatus}, GovReachable a b → GovReachable b c → GovReachable a c := by
      intro a b c hab hbc
      induction hab with
      | refl => exact hbc
      | step hs _ ihc => exact GovReachable.step hs (ihc hbc)
    exact recComp ih (GovReachable.step GovStep.failNom (GovReachable.refl _))

end IeLaw.Constitution
