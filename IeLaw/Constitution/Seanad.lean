import IeLaw.Constitution.Oireachtas

/-!
# Direct election in substitution for Seanad panel seats

Bunreacht na hÉireann, Article 19 and Article 18.1, 18.4.1° and 18.7.2°.
https://www.irishstatutebook.ie/eli/cons/en/html
https://www.irishstatutebook.ie/eli/cons/ga/html

This checks a proposed substitution against an existing panel allocation.
Whether such a law is in force and which electors qualify are separate questions.
-/

namespace IeLaw.Constitution.Seanad

/-- Article 19 allows functional or vocational bodies to elect directly. -/
inductive Basis where
  | functional | vocational
  deriving Repr

/-- Article 19. Each of the bodies may have either basis. -/
inductive Elector where
  | group (basis : Basis)
  | association (basis : Basis)
  | council (basis : Basis)
  deriving Repr

/-- Article 19. The number fixed by law is absent if no law authorises this
body's direct election. The available seats and correspondence to the elector
are inputs about the affected Article 18 panels. -/
structure Substitution where
  elector : Elector
  fixedByLaw : Option Nat
  directlyElected : Nat
  displaced : Nat
  fromCorrespondingPanels : Bool
  availableOnThosePanels : Nat
  deriving Repr

/-- Article 19, "in ionad an oiread chéanna". Each new direct seat must replace
a seat available from the corresponding panels, one for one. -/
def valid (s : SeanadComposition) (r : Substitution) : Prop :=
  r.fixedByLaw = some r.directlyElected ∧
  r.fromCorrespondingPanels = true ∧
  r.directlyElected = r.displaced ∧
  r.displaced ≤ r.availableOnThosePanels ∧ r.availableOnThosePanels ≤ s.panel

instance (s : SeanadComposition) (r : Substitution) : Decidable (valid s r) := by
  unfold valid
  infer_instance

/-- Count the remaining panel seats and the new directly elected seats separately. -/
def totalAfter (s : SeanadComposition) (r : Substitution) : Nat :=
  s.nominated + s.university + (s.panel - r.displaced) + r.directlyElected

/-- A valid substitution preserves the size of the Seanad for any starting
allocation. The availability check prevents subtraction from truncating. -/
theorem substitution_preserves_size (s : SeanadComposition) (r : Substitution)
    (h : valid s r) : totalAfter s r = s.total := by
  unfold valid at h
  unfold totalAfter SeanadComposition.total
  omega

/-- Article 18.1 and 18.4.1° fix the original total at sixty and allocate
forty-three seats to panels. No Article 19 scheme can add a seat or take one
from the nominated or university allocations. -/
theorem substitution_bounds (r : Substitution) (h : valid {} r) :
    totalAfter {} r = 60 ∧ r.directlyElected ≤ 43 := by
  refine ⟨(substitution_preserves_size _ _ h).trans seanad_constitutional_total_is_60, ?_⟩
  obtain ⟨_, _, equal, available, panels⟩ := h
  rw [equal]
  exact Nat.le_trans available panels

/-- The five-seat floor in Article 18.7.2° is expressly subject to Article 19.
If a law replaces all five seats of a corresponding panel, no seat remains to
be filled from it, even though the Seanad as a whole keeps its size. -/
theorem replacement_can_exhaust_minimum_panel (body : Elector) :
    let r : Substitution := ⟨body, some 5, 5, 5, true, 5⟩
    valid {} r ∧ r.availableOnThosePanels - r.displaced = 0 ∧ totalAfter {} r = 60 := by
  simp [valid, totalAfter]

end IeLaw.Constitution.Seanad
