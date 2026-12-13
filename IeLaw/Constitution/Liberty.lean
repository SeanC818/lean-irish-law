/-!
# IeLaw.Constitution.Liberty

Article 40.4 of Bunreacht na hÉireann (personal liberty), as far as the Bail Act 1997 needs it:
40.4.1° (no deprivation of liberty save in accordance with law) and 40.4.6° (refusal of bail to
prevent a serious offence).

Source: https://www.irishstatutebook.ie/eli/cons/en/html#article40, the copy hashed in
`Corpus.lean` (checked 13 December 2026).

40.4.6° was added to Article 40.4 as subsection 7° by the Sixteenth Amendment of the
Constitution Act 1996 (signed 12 December 1996,
https://www.irishstatutebook.ie/eli/1996/ca/16/enacted/en/print). The current text numbers it
6°, with the same English words:

  "Provision may be made by law for the refusal of bail by a court to a person charged with a
  serious offence where it is reasonably considered necessary to prevent the commission of a
  serious offence by that person."

The Constitution does not define "serious offence". Here it is a parameter `serious` on offences,
so a statute's definition can be checked against any reading of it. Whether refusal "is
reasonably considered necessary" is a judgment, so it is a `Prop`. The judgment is about a class
of offences ("a serious offence"), not about one specific offence, so it takes the class as its
argument.

The other grounds on which bail may be refused (for example a risk of absconding) come from case
law, not from the text, and are not modelled.
-/

namespace IeLaw.Constitution.Liberty

/-- Art. 40.4.1°: "No citizen shall be deprived of his personal liberty save in accordance with
    law." A deprivation is permitted only when it is in accordance with law. -/
def deprivationPermitted (inAccordanceWithLaw : Prop) : Prop := inAccordanceWithLaw

/-- A refusal of bail on the preventive ground, as 40.4.6° describes it. -/
structure PreventiveRefusal (Offence : Type) where
  /-- The offence the person is charged with. -/
  charged : Offence
  /-- For a class `S` of offences: the refusal is reasonably considered necessary to prevent the
      commission by that person of an offence in `S`. A judgment. -/
  necessaryToPrevent : (Offence → Prop) → Prop

/-- Art. 40.4.6°: the refusals that law may provide for, where `serious` is the reading of
    "serious offence" in use. -/
def art40_4_6_permits {Offence : Type} (serious : Offence → Prop)
    (r : PreventiveRefusal Offence) : Prop :=
  serious r.charged ∧ r.necessaryToPrevent serious

/-- A law providing for preventive refusal of bail: the refusals it allows. -/
abbrev PreventiveBailLaw (Offence : Type) := PreventiveRefusal Offence → Prop

/-- A preventive bail law stays within 40.4.6° when every refusal it allows is one the Article
    permits. -/
def withinArt40_4_6 {Offence : Type} (serious : Offence → Prop)
    (law : PreventiveBailLaw Offence) : Prop :=
  ∀ r, law r → art40_4_6_permits serious r

/-- A coherent necessity judgment: if refusal is necessary to prevent an offence in a class `S`,
    it is necessary to prevent an offence in any wider class. -/
def JudgmentMonotone {Offence : Type} (r : PreventiveRefusal Offence) : Prop :=
  ∀ S T : Offence → Prop, (∀ o, S o → T o) → r.necessaryToPrevent S → r.necessaryToPrevent T

/-- Art. 40.4.6° reaches only a person charged with a serious offence: however strong the case
    for prevention, the Article does not support preventive refusal on a lesser charge. -/
theorem art40_4_6_needs_serious_charge {Offence : Type} (serious : Offence → Prop)
    (r : PreventiveRefusal Offence) (h : ¬ serious r.charged) :
    ¬ art40_4_6_permits serious r :=
  fun hp => h hp.1

/-- Art. 40.4.6° also needs the necessity judgment: a serious charge alone is not enough. -/
theorem art40_4_6_needs_necessity {Offence : Type} (serious : Offence → Prop)
    (r : PreventiveRefusal Offence) (h : ¬ r.necessaryToPrevent serious) :
    ¬ art40_4_6_permits serious r :=
  fun hp => h hp.2

/-- A law that allows refusal on a charge outside the reading of "serious offence" is outside
    40.4.6°. -/
theorem law_outside_art40_4_6_if_allows_lesser_charge {Offence : Type}
    (serious : Offence → Prop) (law : PreventiveBailLaw Offence) (r : PreventiveRefusal Offence)
    (hAllows : law r) (hNot : ¬ serious r.charged) : ¬ withinArt40_4_6 serious law :=
  fun hW => art40_4_6_needs_serious_charge serious r hNot (hW r hAllows)

end IeLaw.Constitution.Liberty
