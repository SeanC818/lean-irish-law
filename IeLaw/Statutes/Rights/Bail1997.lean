import IeLaw.Constitution.Liberty

/-!
# IeLaw.Statutes.Rights.Bail1997

Refusal of bail to prevent a serious offence under ss. 1 and 2 of the **Bail Act 1997
(No. 16 of 1997)**, the law made under Art. 40.4.6° of the Constitution.

Sources (Law Reform Commission revised Act, "Updated to 10 August 2026", and stated on
13 December 2026 to be up to date with all changes known to be in force as of 7 December 2026):
- s. 1: https://revisedacts.lawreform.ie/eli/1997/act/16/section/1/revised/en/html
- s. 2: https://revisedacts.lawreform.ie/eli/1997/act/16/section/2/revised/en/html
  (s. 2(2) as substituted by the Criminal Justice Act 2017 (14/2017), s. 5, from 14 August 2017;
  s. 2(2A) to (2D) and (4) as inserted by the Criminal Justice (Burglary of Dwellings) Act 2015
  (56/2015), s. 1, from 17 January 2016)
- Art. 40.4.6°: `IeLaw.Constitution.Liberty`.

What the Act says:
- s. 1(1): "serious offence" means "an offence specified in the Schedule for which a person of
  full capacity and not previously convicted may be punished by a term of imprisonment for a term
  of 5 years or by a more severe penalty". Both limbs are needed.
- s. 2(1): where a person charged with a serious offence applies for bail, "a court may refuse the
  application if the court is satisfied that such refusal is reasonably considered necessary to
  prevent the commission of a serious offence by that person". This is a power, not a duty.
- s. 2(2): in exercising that jurisdiction the court "shall take into account" paragraphs (a) to
  (f) (the charge, the offence apprehended, the strength of the evidence, convictions while on
  bail, previous convictions, other pending charges). Having done so it may also take into account
  (i) addiction to a controlled drug, (ii) persistent serious offending, and (iii) danger to life,
  personal safety or the community, the last only for a person charged with an offence
  "punishable by imprisonment for a term of 10 years or by a more severe penalty".
- s. 2(3): the court need not be satisfied "that the commission of a specific offence by that
  person is apprehended".

Not modelled: the contents of the Schedule (whether an offence is listed is an input), the
burglary evidence rule in s. 2(2A) to (2D), the other sections of the Act, and refusal on grounds
that come from case law rather than the Act (such as a risk of absconding). Those other grounds
are a `Prop` parameter where they matter.

Whether the court is satisfied that refusal is reasonably considered necessary is the court's
judgment and is a parameter.
-/

namespace IeLaw.Statutes.Rights.Bail1997

open IeLaw.Constitution.Liberty

/-- The most severe penalty a person of full capacity and not previously convicted may receive
    for an offence. Terms of imprisonment are in months. -/
inductive MaxPenalty where
  | noImprisonment
  | imprisonmentMonths (n : Nat)
  | life
  deriving DecidableEq, Repr

/-- The penalty is imprisonment for at least `k` months or a more severe penalty. -/
def MaxPenalty.atLeastMonths (k : Nat) : MaxPenalty → Bool
  | .noImprisonment => false
  | .imprisonmentMonths n => decide (k ≤ n)
  | .life => true

/-- What the Act needs to know about an offence. -/
structure Offence where
  /-- Specified in the Schedule to the Act. -/
  inSchedule : Bool
  maxPenalty : MaxPenalty
  deriving DecidableEq, Repr

/-- s. 1(1): "serious offence". In the Schedule and punishable by 5 years (60 months) or more. -/
def seriousOffence (o : Offence) : Bool :=
  o.inSchedule && o.maxPenalty.atLeastMonths 60

/-- s. 2(2)(iii): the danger factor is available only for a charge punishable by 10 years
    (120 months) or more. -/
def dangerFactorAvailable (o : Offence) : Bool :=
  o.maxPenalty.atLeastMonths 120

/-- An application for bail, with the court's findings under s. 2. -/
structure Application where
  charged : Offence
  /-- s. 2(2)(a) to (f): the court took each mandatory matter into account. -/
  mandatoryMattersConsidered : Bool
  /-- s. 2(1): for a class `S` of offences, the court is satisfied that refusal is reasonably
      considered necessary to prevent the commission by the applicant of an offence in `S`.
      Section 2(3): no specific offence need be identified, which is why this is a class. -/
  satisfiedNecessaryToPrevent : (Offence → Prop) → Prop

/-- The serious offences, as a class. -/
def SeriousClass : Offence → Prop := fun o => seriousOffence o = true

/-- s. 2(1) and (2): the court may refuse bail on the s. 2 ground. -/
def s2RefusalAvailable (a : Application) : Prop :=
  seriousOffence a.charged = true ∧ a.mandatoryMattersConsidered = true ∧
    a.satisfiedNecessaryToPrevent SeriousClass

inductive Decision where
  | grant
  | refuse
  deriving DecidableEq, Repr

/-- Whether a decision is lawful, as far as these rules go. `otherGround` stands for any ground of
    refusal outside s. 2 (from case law or other legislation), which this module does not model. -/
def decisionLawful (otherGround : Prop) (a : Application) : Decision → Prop
  | .grant => True
  | .refuse => s2RefusalAvailable a ∨ otherGround

/-! ### The definition of serious offence -/

/-- Five years is the boundary: a Schedule offence punishable by 60 months is serious, one
    punishable by 59 months is not. -/
theorem serious_offence_five_year_boundary :
    seriousOffence ⟨true, .imprisonmentMonths 60⟩ = true ∧
    seriousOffence ⟨true, .imprisonmentMonths 59⟩ = false := by
  decide

/-- Both limbs are needed: an offence carrying life imprisonment that is not in the Schedule is not
    a serious offence under s. 1(1). -/
theorem serious_offence_needs_schedule :
    seriousOffence ⟨false, .life⟩ = false := rfl

/-- A charge can be serious under s. 1 without the s. 2(2)(iii) danger factor being available:
    a Schedule offence punishable by 7 years. -/
theorem danger_factor_needs_ten_years :
    seriousOffence ⟨true, .imprisonmentMonths 84⟩ = true ∧
    dangerFactorAvailable ⟨true, .imprisonmentMonths 84⟩ = false := by
  decide

/-- Every offence for which the danger factor is available meets the penalty limb of s. 1(1). -/
theorem danger_factor_implies_penalty_limb (o : Offence) (h : dangerFactorAvailable o = true) :
    o.maxPenalty.atLeastMonths 60 = true := by
  unfold dangerFactorAvailable at h
  cases hp : o.maxPenalty with
  | noImprisonment => rw [hp] at h; cases h
  | imprisonmentMonths n =>
    rw [hp] at h
    simp only [MaxPenalty.atLeastMonths, decide_eq_true_eq] at h ⊢
    omega
  | life => rfl

/-! ### Section 2 -/

/-- Refusal under s. 2 requires a charge of a serious offence. On a lesser charge, refusal is
    lawful only if some ground outside s. 2 applies. -/
theorem s2_refusal_requires_serious_offence (a : Application)
    (h : seriousOffence a.charged = false) : ¬ s2RefusalAvailable a := by
  intro ⟨hs, _, _⟩
  rw [h] at hs
  cases hs

theorem refusal_on_lesser_charge_needs_other_ground (other : Prop) (a : Application)
    (h : seriousOffence a.charged = false) (hRefuse : decisionLawful other a .refuse) : other :=
  hRefuse.resolve_left (s2_refusal_requires_serious_offence a h)

/-- Refusal under s. 2 also requires the court's satisfaction: a serious charge with every
    mandatory matter considered is not enough. -/
theorem s2_refusal_requires_necessity (a : Application)
    (h : ¬ a.satisfiedNecessaryToPrevent SeriousClass) : ¬ s2RefusalAvailable a :=
  fun ⟨_, _, hn⟩ => h hn

/-- s. 2(2): a refusal under s. 2 without taking the mandatory matters into account is not within
    the section. -/
theorem s2_refusal_requires_mandatory_matters (a : Application)
    (h : a.mandatoryMattersConsidered = false) : ¬ s2RefusalAvailable a := by
  intro ⟨_, hm, _⟩
  rw [h] at hm
  cases hm

/-- s. 2(1) says "may": where the s. 2 ground is made out, granting bail is still lawful. -/
theorem s2_is_a_power_not_a_duty (other : Prop) (a : Application) :
    decisionLawful other a .grant := trivial

/-- s. 2(3): no specific offence need be apprehended. Here the court is satisfied that refusal
    is necessary to prevent some serious offence (any offence in the serious class), but not that
    it is necessary to prevent any one named offence, and refusal is still available. -/
theorem s2_3_no_specific_offence_needed :
    let o : Offence := ⟨true, .imprisonmentMonths 120⟩
    let a : Application :=
      { charged := o
        mandatoryMattersConsidered := true
        satisfiedNecessaryToPrevent := fun S => ∀ x, SeriousClass x → S x }
    s2RefusalAvailable a ∧ ¬ a.satisfiedNecessaryToPrevent (fun x => x = o) := by
  refine ⟨⟨rfl, rfl, fun _ h => h⟩, ?_⟩
  intro h
  have := h ⟨true, .life⟩ rfl
  cases this

/-! ### Link to Article 40.4.6° -/

/-- The refusal that s. 2 allows, stated in the Constitution's terms. -/
def toPreventiveRefusal (a : Application) : PreventiveRefusal Offence :=
  ⟨a.charged, a.satisfiedNecessaryToPrevent⟩

/-- The preventive bail law s. 2 makes: refusal on a serious charge where the court is satisfied
    that it is necessary to prevent a serious offence. (The mandatory matters only narrow it.) -/
def s2Law : PreventiveBailLaw Offence :=
  fun r => seriousOffence r.charged = true ∧ r.necessaryToPrevent SeriousClass

theorem s2_refusal_is_s2Law (a : Application) (h : s2RefusalAvailable a) :
    s2Law (toPreventiveRefusal a) :=
  ⟨h.1, h.2.2⟩

/-- **Link theorem.** Reading "serious offence" in Art. 40.4.6° as the Act defines it, every
    refusal s. 2 allows is one the Article permits. -/
theorem s2_within_art40_4_6 : withinArt40_4_6 SeriousClass s2Law :=
  fun _ h => h

/-- The same for any wider reading of "serious offence" in the Article: if every offence the Act
    calls serious is serious in the Article's sense, and the court's necessity judgment is
    coherent (`JudgmentMonotone`), the refusal is within 40.4.6°. If the courts read the Article
    more narrowly than the Act, this theorem says nothing. -/
theorem s2_within_art40_4_6_any_wider_reading (serious : Offence → Prop)
    (hWider : ∀ o, SeriousClass o → serious o) (r : PreventiveRefusal Offence)
    (hCoherent : JudgmentMonotone r) (h : s2Law r) : art40_4_6_permits serious r :=
  ⟨hWider _ h.1, hCoherent _ _ hWider h.2⟩

/-- Every actual s. 2 refusal of bail is within Art. 40.4.6° on the Act's reading. -/
theorem s2_refusal_within_art40_4_6 (a : Application) (h : s2RefusalAvailable a) :
    art40_4_6_permits SeriousClass (toPreventiveRefusal a) :=
  s2_within_art40_4_6 _ (s2_refusal_is_s2Law a h)

end IeLaw.Statutes.Rights.Bail1997
