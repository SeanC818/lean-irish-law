import IeLaw.Constitution.CourtsAndEU

/-!
# IeLaw.Constitution.Transitory

Articles 48 (repeal of the Saorstát Éireann Constitution), 49 (succession to the powers of
the Saorstát executive) and 50 (continuance of laws) of Bunreacht na hÉireann.

Source: https://www.irishstatutebook.ie/eli/cons/en/html and
https://www.irishstatutebook.ie/eli/cons/ga/html, fetched in this session and identical to the
copies hashed in `Corpus.lean`.

The day the Constitution came into operation is not stated in Articles 48 to 50, so it is a
parameter (`commencement`). The eISB cover page gives it as "In operation as from 29th December,
1937" (enacted by the People on 1 July 1937). Pre-1937 law below is shorthand for a law in force
immediately before that day, which includes laws made earlier in 1937. The only date in these
Articles is the one in Art. 49.1: "immediately before the 11th day of December, 1936" ("díreach
roimh an 11ú lá de Mhí Nollag, 1936").

Art. 50.1 works provision by provision: laws in force immediately before commencement continue
"to the extent to which they are not inconsistent" with the Constitution, "until the same or any
of them shall have been repealed or amended by enactment of the Oireachtas". So a law can continue
in part, and Art. 50.1 carries a provision only while it is unchanged; an amended provision's
later force comes from the amending enactment, which this file does not model. Art. 50.2 deals
separately with laws enacted before commencement but expressed to come into force after it.
-/

namespace IeLaw.Constitution.Transitory

open IeLaw.Constitution

/-! ### Article 48: repeal -/

/-- Laws in force immediately before the Constitution came into operation. -/
inductive PreConstitutionLaw where
  /-- The Constitution of Saorstát Éireann in force immediately before commencement. -/
  | saorstatConstitution
  /-- The Constitution of the Irish Free State (Saorstát Éireann) Act, 1922, so far as in force. -/
  | constitutionAct1922
  /-- Any other law in force immediately before commencement (governed by Art. 50.1). -/
  | ordinaryLaw
  deriving DecidableEq, Repr

/-- One provision of an ordinary law in force immediately before commencement, as at a given day
    on or after commencement. Consistency with the Constitution is a judgment for the courts, so it
    is an input. -/
structure Pre1937Provision where
  consistentWithConstitution : Bool
  /-- Repealed or amended by an enactment of the Oireachtas on or before the day in question. -/
  repealedOrAmendedByOireachtas : Bool
  deriving DecidableEq, Repr

/-- Art. 50.1: the provision is carried forward, unchanged, by Art. 50.1 itself. -/
def Pre1937Provision.continuesUnderArt50 (p : Pre1937Provision) : Bool :=
  p.consistentWithConstitution && !p.repealedOrAmendedByOireachtas

/-- Art. 50.1 for a whole law: the provisions it carries forward. Continuance is "to the extent to
    which they are not inconsistent", so the consistent, unchanged provisions continue even when
    others in the same law do not. -/
def continuingProvisions (law : List Pre1937Provision) : List Pre1937Provision :=
  law.filter (·.continuesUnderArt50)

/-- Whether a provision of a law in force immediately before commencement is in force on day `d`
    by virtue of Arts. 48 and 50.1. Art. 48 repeals the first two kinds "as on and from that
    date"; provisions of other laws follow Art. 50.1. -/
def inForceOn (commencement d : Day) (l : PreConstitutionLaw) (p : Pre1937Provision) : Bool :=
  if d < commencement then true
  else match l with
    | .saorstatConstitution | .constitutionAct1922 => false
    | .ordinaryLaw => p.continuesUnderArt50

/-- Art. 48: from commencement on, no part of the Saorstát Constitution or the 1922 Act is in
    force. -/
theorem art48_saorstat_constitution_repealed (commencement d : Day) (h : commencement ≤ d)
    (p : Pre1937Provision) :
    inForceOn commencement d .saorstatConstitution p = false ∧
    inForceOn commencement d .constitutionAct1922 p = false := by
  have : ¬ d < commencement := Nat.not_lt.mpr h
  simp [inForceOn, this]

/-- Art. 48 against Art. 50.1: a provision of an ordinary pre-1937 law that is consistent with the
    Constitution and neither repealed nor amended continues, but the Saorstát Constitution does
    not, even on the same facts. -/
theorem art48_overrides_art50_continuance (commencement d : Day) (h : commencement ≤ d) :
    inForceOn commencement d .ordinaryLaw ⟨true, false⟩ = true ∧
    inForceOn commencement d .saorstatConstitution ⟨true, false⟩ = false := by
  have : ¬ d < commencement := Nat.not_lt.mpr h
  simp [inForceOn, this, Pre1937Provision.continuesUnderArt50]

/-- Art. 50.1, partial inconsistency: in a law with one consistent and one inconsistent provision,
    the consistent one continues and the inconsistent one does not. A single flag for the whole law
    could not express this. -/
theorem art50_1_partial_continuance :
    continuingProvisions [⟨true, false⟩, ⟨false, false⟩] = [⟨true, false⟩] := by
  decide

/-- Art. 50.1: once the Oireachtas repeals or amends a provision, Art. 50.1 no longer carries it,
    however consistent it is. -/
theorem art50_1_amendment_ends_art50_carriage (c : Bool) :
    (⟨c, true⟩ : Pre1937Provision).continuesUnderArt50 = false := by
  cases c <;> rfl

/-- Art. 50.2: a law enacted before commencement but "expressed to come into force after" it comes
    into force "in accordance with the terms thereof", "unless otherwise enacted by the
    Oireachtas". `oireachtasOverride` is what any such later enactment provides for day `d` (a
    parameter); with none, the law's own start day governs. Such laws are outside Art. 50.1,
    which covers only laws in force immediately before commencement. -/
def art50_2_inForceOn (ownStart d : Day) (oireachtasOverride : Option Bool) : Bool :=
  match oireachtasOverride with
  | some b => b
  | none => decide (ownStart ≤ d)

/-- Art. 50.2: without an Oireachtas enactment saying otherwise, a later-start law is not in
    force before its own start day, even though the Constitution is already in operation. -/
theorem art50_2_own_terms_govern (commencement ownStart d : Day)
    (_hAfter : commencement ≤ d) (hEarly : d < ownStart) :
    art50_2_inForceOn ownStart d none = false := by
  simp [art50_2_inForceOn]
  omega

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
