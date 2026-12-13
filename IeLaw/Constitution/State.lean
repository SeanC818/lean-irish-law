import IeLaw.Kernel

/-!
# The State, public authority and property

Bunreacht na hÉireann, Articles 4 to 7 and 10.
https://www.irishstatutebook.ie/eli/cons/en/html
https://www.irishstatutebook.ie/eli/cons/ga/html

Articles 4, 5 and 7 are declarations. The tests for Articles 6 and 10 are
structural. The identity of organs, the scope of authority, jurisdiction and
title to particular interests must all be established independently.
-/

namespace IeLaw.Constitution.State

/-- Article 4. The constitutional name in each language. -/
def name : Lang → String
  | .ga => "Éire"
  | .en => "Ireland"

/-- Article 5. The attributes affirmed of the State. -/
inductive Attribute where
  | sovereign | independent | democratic
  deriving DecidableEq, Repr

/-- Articles 4 and 5 describe the same State in either language. -/
def description (language : Lang) : String × List Attribute :=
  (name language, [.sovereign, .independent, .democratic])

/-- The names differ, while every declared attribute applies in both languages. -/
theorem names_differ_attributes_agree (a : Attribute) :
    (description .ga).1 ≠ (description .en).1 ∧
    a ∈ (description .ga).2 ∧ a ∈ (description .en).2 := by
  cases a <;> decide

/-- Article 6.1 covers each branch of government. -/
inductive Power where
  | legislative | executive | judicial
  deriving DecidableEq, Repr

/-- Article 6.1. The source of all three powers and the people's reserved rights.
The common good is a standard in the declaration, with no numerical test here. -/
structure PopularMandate where
  source : String
  designateRulers : Bool
  finalDecisionOnNationalPolicyForCommonGood : Bool

/-- Article 6.1 makes the same statement for every power of government. -/
def mandate (_ : Power) : PopularMandate :=
  ⟨"ón bpobal, faoi Dhia", true, true⟩

/-- Article 6.2. An authorisation must relate to the power being exercised. -/
structure Authority (Actor : Type) where
  constitutionalOrgan : Actor → Prop
  authorises : Actor → Actor → Power → Prop

/-- Article 6.2 is a necessary condition only. An organ's particular competence
is governed elsewhere in the Constitution. -/
def Authority.withinArticle6 {Actor : Type} (a : Authority Actor) (actor : Actor) (p : Power) : Prop :=
  a.constitutionalOrgan actor ∨
    ∃ organ, a.constitutionalOrgan organ ∧ a.authorises organ actor p

/-- If no constitutional organ authorises the act, only an organ can pass
Article 6.2. Authority for a different power cannot supply the missing link. -/
theorem unauthorised_actor_must_be_organ {Actor : Type} (a : Authority Actor)
    (actor : Actor) (p : Power)
    (h : ∀ organ, a.constitutionalOrgan organ → ¬ a.authorises organ actor p) :
    a.withinArticle6 actor p ↔ a.constitutionalOrgan actor := by
  refine ⟨?_, Or.inl⟩
  rintro (direct | ⟨organ, established, grants⟩)
  · exact direct
  · exact (h organ established grants).elim

/-- Article 7. The text names colours without specifying dimensions or shades. -/
inductive FlagColour where
  | green | white | orange
  deriving DecidableEq, Repr

/-- Article 7, in the order recited in both texts. -/
def tricolour : List FlagColour := [.green, .white, .orange]

/-- Article 7 names three distinct colours, each occurring once. -/
theorem tricolour_has_three_distinct_colours (c : FlagColour) :
    tricolour.length = 3 ∧ tricolour.count c = 1 := by
  cases c <;> decide

/-- Article 10.1 covers natural resources, royalties and franchises. -/
inductive Resource where
  | air | potentialEnergy | otherNaturalResource | royalty | franchise
  deriving Repr

/-- Article 10.2 and 10.4 specify these kinds of property. A mineral, for
example, can also be a natural resource under Article 10.1. -/
inductive Holding where
  | land | mine | mineral | water
  deriving Repr

/-- Article 10.1. The State's ownership within jurisdiction is subject to
each estate or interest lawfully vested in any person or body at the time. -/
def resourceTitle {Interest : Type} (_ : Resource) (withinJurisdiction belongsToState : Prop)
    (lawfullyVested respected : Interest → Prop) : Prop :=
  withinJurisdiction → belongsToState ∧ ∀ i, lawfullyVested i → respected i

/-- State ownership alone cannot satisfy Article 10.1 if a vested interest
would be disregarded. -/
theorem vested_interest_protected {Interest : Type} (r : Resource) (owned : Prop)
    (vested respected : Interest → Prop) (i : Interest) (hv : vested i) (hr : ¬ respected i) :
    ¬ resourceTitle r True owned vested respected := by
  intro title
  exact hr ((title trivial).2 i hv)

/-- Article 10.2. For a holding belonging to Saorstát Éireann immediately
before commencement, the extent of the title passing is exactly the old one.
An interest may represent any part of the former title. -/
def succession {Interest : Type} (_ : Holding) (oldTitle transferred : Interest → Prop) : Prop :=
  (∃ i, oldTitle i) → ∀ i, transferred i ↔ oldTitle i

/-- A partial title cannot grow into a larger one by succession alone. -/
theorem succession_cannot_enlarge_title {Interest : Type} (kind : Holding)
    (oldTitle transferred : Interest → Prop) (h : succession kind oldTitle transferred)
    (held missing : Interest) (wasHeld : oldTitle held) (absent : ¬ oldTitle missing) :
    ¬ transferred missing := by
  exact fun acquired => absent ((h ⟨held, wasHeld⟩ missing).mp acquired)

/-- Articles 10.3 and 10.4 allow legislation on management and on control of
either form of alienation. They do not themselves dispose of the property. -/
inductive PropertyMeasure where
  | management | controlTemporaryAlienation | controlPermanentAlienation
  deriving Repr

/-- Articles 10.3 and 10.4. The same legislative permission extends to the
listed kinds of property acquired by the State after commencement. -/
def mayProvideByLaw (_ : PropertyMeasure) (belongsUnderArticle10 : Prop)
    (laterAcquiredByState : Prop) (kind : Option Holding) : Prop :=
  belongsUnderArticle10 ∨ (laterAcquiredByState ∧ kind.isSome = true)

end IeLaw.Constitution.State
