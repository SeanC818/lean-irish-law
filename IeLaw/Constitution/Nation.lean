import Std.Time.Date.PlainDate

/-!
# The nation and citizenship

Bunreacht na hÉireann, Articles 1 to 3 and 9.
https://www.irishstatutebook.ie/eli/cons/en/html
https://www.irishstatutebook.ie/eli/cons/ga/html

Article 2 speaks of belonging to the nation (náisiún). Article 9.2 limits
entitlement to citizenship or nationality (saoránacht nó náisiúntacht).
The tests below leave the content of citizenship legislation to the caller.
-/

namespace IeLaw.Constitution.Nation

/-- Article 1. The last three subjects concern development according to the
nation's own genius and traditions. -/
inductive NationalChoice where
  | formOfGovernment | relationsWithOtherNations
  | politicalLife | economicLife | culturalLife
  deriving DecidableEq, Repr

/-- Article 1 is declaratory. These are the qualities of the right affirmed. -/
inductive RightQuality where
  | inalienable | indefeasible | sovereign
  deriving DecidableEq, Repr

/-- Article 1 attaches the same qualities to the entire right. -/
def affirmation : List NationalChoice × List RightQuality :=
  ([.formOfGovernment, .relationsWithOtherNations, .politicalLife, .economicLife, .culturalLife],
   [.inalienable, .indefeasible, .sovereign])

/-- Every named subject shares all the qualities, including cultural development. -/
theorem affirmation_covers_each_choice (c : NationalChoice) (q : RightQuality) :
    c ∈ affirmation.1 ∧ q ∈ affirmation.2 := by
  cases c <;> cases q <;> decide

/-- Articles 2 and 9.2.1° use the same geographical scope. -/
inductive Birthplace where
  | mainIsland | outlyingIslands | seas | elsewhere
  deriving DecidableEq, Repr

/-- Article 2 includes the islands and seas in the birthright. -/
def Birthplace.onIsland (p : Birthplace) : Bool := p != .elsewhere

/-- Article 2. Either island birth or other qualification under citizenship law suffices. -/
def entitledToNation (p : Birthplace) (otherwiseQualifiedByLaw : Bool) : Bool :=
  p.onIsland || otherwiseQualifiedByLaw

/-- Article 2 separately recognises a special affinity with people abroad. -/
def specialAffinity (irishAncestry livingAbroad sharesIdentityAndHeritage : Bool) : Bool :=
  irishAncestry && livingAbroad && sharesIdentityAndHeritage

/-- Even where the special affinity exists, the entitlement question for a
person born elsewhere still turns on qualification by law. -/
theorem affinity_alone_does_not_confer_entitlement :
    specialAffinity true true true = true ∧ entitledToNation .elsewhere false = false := by
  decide

/-- Article 3.1. The participants counted for the majority in a jurisdiction
are supplied by the caller. The text prescribes no franchise or turnout test. -/
structure Consent where
  consenting : Nat
  others : Nat
  democraticallyExpressed : Bool
  deriving Repr

/-- Article 3.1 requires a strict majority expressed democratically. -/
def Consent.majority (c : Consent) : Bool :=
  c.democraticallyExpressed && decide (c.consenting > c.others)

/-- Article 3.1, "sa dá dhlínse". Necessary conditions for unity by peaceful means.
Satisfying the conditions does not itself unite the jurisdictions. -/
def unityConditions (peaceful : Bool) (ireland northernIreland : Consent) : Bool :=
  peaceful && ireland.majority && northernIreland.majority

/-- Consent must be expressed democratically in each jurisdiction separately. -/
theorem unity_requires_both (peaceful : Bool) (a b : Consent) :
    unityConditions peaceful a b = true ↔
      peaceful = true ∧ (a.democraticallyExpressed = true ∧ a.consenting > a.others) ∧
      (b.democraticallyExpressed = true ∧ b.consenting > b.others) := by
  simp [unityConditions, Consent.majority, and_assoc]

/-- A majority in the combined counts cannot cure a tie in either jurisdiction.
An arbitrarily large surplus in the other jurisdiction makes no difference. -/
theorem pooled_majority_cannot_cure_tie (winner : Consent) (n : Nat)
    (h : winner.consenting > winner.others) :
    let tied : Consent := ⟨n, n, true⟩
    winner.consenting + tied.consenting > winner.others + tied.others ∧
    unityConditions true winner tied = false ∧ unityConditions true tied winner = false := by
  simp [unityConditions, Consent.majority, h]

/-- Article 3.1 preserves both the area and extent of application of laws until
unity. The comparison is to the Parliament immediately preceding the Constitution. -/
def applicationPreserved {Area Extent : Type} (united : Prop)
    (previous current : Area × Extent) : Prop :=
  ¬ united → current = previous

/-- Article 3.2. A shared institution may cover the whole island or any part.
The jurisdiction of each responsible authority and the purposes are factual inputs. -/
structure SharedInstitution where
  establishedByBothAuthorities : Prop
  sharedExecutivePowersAndFunctions : Prop
  purposesStated : Prop
  areaWithinIsland : Prop

/-- Article 3.2 does not impose Article 3.1's unity conditions on such institutions. -/
def SharedInstitution.withinArticle3 (i : SharedInstitution) : Prop :=
  i.establishedByBothAuthorities ∧ i.sharedExecutivePowersAndFunctions ∧
  i.purposesStated ∧ i.areaWithinIsland

/-- Article 9.1.1° guarantees continuity at commencement for every person who
was a citizen of Saorstát Éireann immediately beforehand. -/
def citizenshipContinues (wasCitizen nowCitizen : Bool) : Bool :=
  !wasCitizen || nowCitizen

/-- Article 9.1.2° and 3°. For either nationality or citizenship, acquisition
and loss must follow the law, and exclusion on grounds of sex is prohibited. -/
def changeComplies (accordingToLaw exclusionBySex : Bool) : Bool :=
  accordingToLaw && !exclusionBySex

/-- Even a purported statutory basis cannot cure exclusion on grounds of sex. -/
theorem sex_exclusion_fails (accordingToLaw : Bool) :
    changeComplies accordingToLaw true = false := by
  simp [changeComplies]

/-- Article 9.2.2°. Date of enactment of the Twenty-seventh Amendment of the
Constitution Act 2004, s. 1 and Schedule, Parts 1 and 2.
https://www.irishstatutebook.ie/eli/2004/ca/27/enacted/en/html
https://www.irishstatutebook.ie/2004/en/act/cam/0027/sched.html -/
def article9Enactment : Std.Time.PlainDate := ⟨2004, 6, 24, by decide⟩

/-- Article 9.2.1°. Only the parent's status at the time of birth is relevant here. -/
structure ParentAtBirth where
  citizen : Bool
  entitled : Bool
  deriving Repr

/-- Article 9.2.1° counts a parent who was entitled even without citizenship. -/
def ParentAtBirth.qualifies (p : ParentAtBirth) : Bool := p.citizen || p.entitled

/-- Article 9.2.1° and 2°. A true result bars entitlement to citizenship or
nationality. A false result leaves entitlement open. The parent list must be
complete and the statutory provision must cover this person and entitlement. -/
def article9Bars (place : Birthplace) (born : Std.Time.PlainDate)
    (parents : List ParentAtBirth) (providedByLaw : Bool) : Bool :=
  place.onIsland && (compare born article9Enactment != .lt) &&
    !(parents.any ParentAtBirth.qualifies) && !providedByLaw

/-- Article 9.2. The bar applies exactly when all four conditions hold. Every
parent must lack both citizenship and entitlement at the time of birth. -/
theorem citizenship_bar_iff (p : Birthplace) (d : Std.Time.PlainDate)
    (ps : List ParentAtBirth) (law : Bool) :
    article9Bars p d ps law = true ↔ p.onIsland = true ∧ compare d article9Enactment ≠ .lt ∧
      (∀ parent ∈ ps, parent.citizen = false ∧ parent.entitled = false) ∧ law = false := by
  simp [article9Bars, List.any_eq_false, ParentAtBirth.qualifies, and_assoc]

/-- Article 9.2.2° exempts every earlier birth, regardless of parental status. -/
theorem earlier_birth_exempt (p : Birthplace) (d : Std.Time.PlainDate)
    (ps : List ParentAtBirth) (law : Bool) (h : compare d article9Enactment = .lt) :
    article9Bars p d ps law = false := by
  simp [article9Bars, h]

/-- The constitutional restriction starts on the day of enactment itself.
A birth at sea within Article 2 illustrates that belonging to the nation can
coexist with the Article 9.2 bar. -/
theorem birthright_and_citizenship_diverge :
    entitledToNation .seas false = true ∧
    article9Bars .seas ⟨2004, 6, 23, by decide⟩ [⟨false, false⟩] false = false ∧
    article9Bars .seas article9Enactment [⟨false, false⟩] false = true := by
  decide

/-- A single qualifying parent anywhere in the list removes the Article 9.2 bar. -/
theorem qualifying_parent_lifts_bar (p : Birthplace) (d : Std.Time.PlainDate)
    (ps : List ParentAtBirth) (law : Bool) (parent : ParentAtBirth) (h : parent ∈ ps)
    (hq : parent.citizen = true ∨ parent.entitled = true) :
    article9Bars p d ps law = false := by
  have found : ps.any ParentAtBirth.qualifies = true :=
    List.any_eq_true.mpr ⟨parent, h, by simpa [ParentAtBirth.qualifies] using hq⟩
  simp [article9Bars, found]

/-- Provision by law removes this bar even without a qualifying parent. -/
theorem statutory_exception_lifts_bar (p : Birthplace) (d : Std.Time.PlainDate)
    (ps : List ParentAtBirth) : article9Bars p d ps true = false := by
  simp [article9Bars]

/-- Article 9.3 states fundamental political duties for all citizens.
This is a test of compliance with duties, never a condition of citizenship. -/
def citizenDutiesMet (citizen faithfulToNation loyalToState : Bool) : Bool :=
  !citizen || (faithfulToNation && loyalToState)

end IeLaw.Constitution.Nation
