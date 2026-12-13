import IeLaw.Constitution.CourtsAndEU

/-!
# IeLaw.Constitution.Transitory

Articles 48 (repeal of the Saorstát Éireann Constitution) and 49 (succession to the powers of
the Saorstát executive) of Bunreacht na hÉireann.

Source: https://www.irishstatutebook.ie/eli/cons/en/html and
https://www.irishstatutebook.ie/eli/cons/ga/html, fetched in this session and identical to the
copies hashed in `Corpus.lean`.

The day the Constitution came into operation is not stated in Article 48 or 49, so it is a
parameter (`commencement`). The only date in these Articles is the one in Art. 49.1:
"immediately before the 11th day of December, 1936" ("díreach roimh an 11ú lá de Mhí Nollag,
1936").
-/

namespace IeLaw.Constitution.Transitory

open IeLaw.Constitution

/-! ### Article 48: repeal -/

/-- Laws in force before the Constitution came into operation. -/
inductive PreConstitutionLaw where
  /-- The Constitution of Saorstát Éireann in force immediately before commencement. -/
  | saorstatConstitution
  /-- The Constitution of the Irish Free State (Saorstát Éireann) Act, 1922, so far as in force. -/
  | constitutionAct1922
  /-- Any other law in force immediately before commencement (governed by Art. 50). -/
  | ordinaryLaw
  deriving DecidableEq, Repr

/-- Whether a law in force immediately before commencement is in force on day `d`. Art. 48
    repeals the first two "as on and from that date"; other laws follow Art. 50, using the
    `pre1937LawContinuesInForce` rule already in `CourtsAndEU`. -/
def inForceOn (commencement d : Day) (l : PreConstitutionLaw)
    (consistentWithConstitution repealedByLaterLaw : Bool) : Bool :=
  if d < commencement then true
  else match l with
    | .saorstatConstitution | .constitutionAct1922 => false
    | .ordinaryLaw => pre1937LawContinuesInForce consistentWithConstitution repealedByLaterLaw

/-- Art. 48: from commencement on, no part of the Saorstát Constitution or the 1922 Act is in
    force. -/
theorem art48_saorstat_constitution_repealed (commencement d : Day) (h : commencement ≤ d)
    (c r : Bool) :
    inForceOn commencement d .saorstatConstitution c r = false ∧
    inForceOn commencement d .constitutionAct1922 c r = false := by
  have : ¬ d < commencement := Nat.not_lt.mpr h
  simp [inForceOn, this]

/-- Art. 48 against Art. 50: an ordinary pre-1937 law that is consistent with the Constitution and
    unrepealed continues, but the Saorstát Constitution does not, even on the same facts. -/
theorem art48_overrides_art50_continuance (commencement d : Day) (h : commencement ≤ d) :
    inForceOn commencement d .ordinaryLaw true false = true ∧
    inForceOn commencement d .saorstatConstitution true false = false := by
  have : ¬ d < commencement := Nat.not_lt.mpr h
  simp [inForceOn, this, pre1937LawContinuesInForce]

/-! ### Article 49: succession to executive powers -/

/-- Art. 49.1: the reference date, recorded as written. -/
structure CalendarDate where
  year : Nat
  month : Nat
  day : Nat
  deriving DecidableEq, Repr

def art49_1_referenceDate : CalendarDate := ⟨1936, 12, 11⟩

/-- Organs established by the Constitution that law or the Constitution may name. -/
inductive Organ where
  | government
  | president
  | oireachtas
  | courts
  deriving DecidableEq, Repr

/-- Who exercises a former Saorstát executive power. -/
inductive Exerciser where
  | organ (o : Organ)
  | onAuthorityOfGovernment
  deriving DecidableEq, Repr

/-- Art. 49.2: if the Constitution or a law provides for an organ to exercise the power, that
    provision governs. Otherwise only the Government, or someone on its authority, may exercise
    it. `provision` is what the Constitution and law provide (a parameter). -/
def mayExercise {Power : Type} (provision : Power → Option Organ) (p : Power) (e : Exerciser) :
    Prop :=
  match provision p with
  | some o => e = .organ o
  | none => e = .organ .government ∨ e = .onAuthorityOfGovernment

/-- Art. 49.2: with no provision, the President cannot exercise a former Saorstát executive
    power in their own right. -/
theorem art49_2_unprovided_power_not_presidential {Power : Type}
    (provision : Power → Option Organ) (p : Power) (h : provision p = none) :
    ¬ mayExercise provision p (.organ .president) := by
  unfold mayExercise
  rw [h]
  intro hc
  rcases hc with hc | hc <;> cases hc

/-- Art. 49.2: with no provision, the Government may always exercise the power. -/
theorem art49_2_government_default {Power : Type}
    (provision : Power → Option Organ) (p : Power) (h : provision p = none) :
    mayExercise provision p (.organ .government) := by
  unfold mayExercise
  rw [h]
  exact Or.inl rfl

/-- Holders of property, assets, rights and liabilities. -/
inductive Holder where
  | saorstatGovernment
  | government
  | other (tag : String)
  deriving DecidableEq, Repr

/-- Art. 49.3: "The Government shall be the successors of the Government of Saorstát Éireann as
    regards all property, assets, rights and liabilities." -/
def successor : Holder → Holder
  | .saorstatGovernment => .government
  | h => h

theorem art49_3_government_succeeds :
    successor .saorstatGovernment = .government := rfl

end IeLaw.Constitution.Transitory
