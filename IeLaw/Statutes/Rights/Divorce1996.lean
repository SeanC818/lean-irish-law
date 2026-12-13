import IeLaw.Constitution.Rights

/-!
# IeLaw.Statutes.Rights.Divorce1996

Grant of a decree of divorce and court jurisdiction under ss. 5, 38 and 39 of the **Family Law
(Divorce) Act 1996 (No. 33 of 1996)**, exercising the jurisdiction conferred by Art. 41.3.2° of
the Constitution.

Sources (Law Reform Commission revised Act, "Updated to 1 August 2022", stated on 13 December 2026
to be up to date with all changes known to be in force as of 7 December 2026):
- s. 5: https://revisedacts.lawreform.ie/eli/1996/act/33/section/5/revised/en/html
  (s. 5(1)(a) substituted and s. 5(1A) inserted from 1 December 2019 by Family Law Act 2019
  (37/2019), s. 3(1)(a)-(b), S.I. No. 585 of 2019, following the Thirty-eighth Amendment of the
  Constitution (Dissolution of Marriage) Act 2019, signed 11 June 2019)
- s. 38: https://revisedacts.lawreform.ie/eli/1996/act/33/section/38/revised/en/html
  (Circuit Family Court concurrent jurisdiction with High Court; €3,000,000 land market-value
  transfer threshold)
- s. 39: https://revisedacts.lawreform.ie/eli/1996/act/33/section/39/revised/en/html
  (domicile on institution date or ordinary residence throughout the preceding year)
- Art. 41.3.2°: `IeLaw.Constitution.Rights`.

What the Act says:
- s. 5(1): on application by either spouse, the court may grant a decree of divorce if satisfied
  that:
  (a) at the date of institution of proceedings, the spouses have lived apart for a period of, or
      periods amounting to, at least 2 years (24 months) during the previous 3 years (36 months);
  (b) there is no reasonable prospect of a reconciliation between the spouses; and
  (c) such provision as the court considers proper having regard to the circumstances exists or
      will be made for the spouses and any dependent members of the family.
- s. 5(1A)(a): spouses living in the same dwelling are considered living apart if the court is
  satisfied they do not live together as a couple in an intimate and committed relationship.
- s. 5(1A)(b): a relationship does not cease to be an intimate relationship merely because it is no
  longer sexual in nature.
- s. 38(1)-(2): the Circuit Family Court has concurrent jurisdiction with the High Court; if the
  market value of any land to which proceedings relate exceeds €3,000,000, the Circuit Family Court
  shall transfer the proceedings to the High Court on application by an interested person.
- s. 39(1): the court may grant a decree of divorce if, but only if, either spouse was domiciled in
  the State on the date of institution of proceedings, or either spouse was ordinarily resident in
  the State throughout the period of 1 year (12 months) ending on that date (subject to pending
  nullity or judicial separation proceedings under s. 39(3)-(4)).

Not modelled: the reconciliation-awareness safeguards in ss. 6-8, ancillary financial orders in
ss. 12-22, the full list of s. 20 proper-provision factors, and EU Brussels II ter jurisdiction
rules. Judicial findings (reconciliation, proper provision, and whether same-dwelling spouses live
in an intimate and committed relationship) are `Prop` parameters.
-/

namespace IeLaw.Statutes.Rights.Divorce1996

open IeLaw.Constitution.Rights

/-- s. 5(1)(a): minimum cumulative months lived apart during the previous 3 years (36 months),
    as substituted by s. 3(1)(a) of the Family Law Act 2019 from 1 December 2019. -/
def minMonthsApart : Nat := 24

/-- s. 5(1)(a): the 3-year lookback window in months. -/
def lookbackWindowMonths : Nat := 36

/-- Pre-2019 s. 5(1)(a) requirement: 4 years (48 months) during the previous 5 years. -/
def pre2019MinMonthsApart : Nat := 48

/-- s. 38(2): land market-value threshold in euro above which the Circuit Family Court must
    transfer proceedings to the High Court on application. -/
def circuitLandThresholdEur : Nat := 3000000

/-- s. 39(1)(b): continuous ordinary residence period in months (1 year) ending on the date of
    institution of proceedings. -/
def minOrdinaryResidenceMonths : Nat := 12

/-- Courts that may be approached for a decree of divorce. -/
inductive Court where
  | circuitFamilyCourt
  | highCourt
  | otherCourt
  deriving DecidableEq, Repr

/-- s. 38(1): the Circuit Family Court and the High Court are designated to hear divorce
    proceedings. -/
def courtHasDivorceJurisdiction : Court → Bool
  | .circuitFamilyCourt | .highCourt => true
  | .otherCourt => false

/-- s. 38(2): mandatory transfer from the Circuit Family Court to the High Court where land market
    value exceeds €3,000,000 and an interested person applies. -/
def mustTransferToHighCourt (c : Court) (landMarketValueEur : Nat) (transferApplied : Bool) :
    Bool :=
  decide (c = .circuitFamilyCourt) &&
  decide (circuitLandThresholdEur < landMarketValueEur) &&
  transferApplied

/-- Territorial jurisdiction facts under s. 39. -/
structure JurisdictionFacts where
  /-- s. 39(1)(a): either spouse domiciled in the State on the date of institution of proceedings. -/
  eitherSpouseDomiciledInState : Bool
  /-- s. 39(1)(b): longest continuous period (in months) of ordinary residence in the State
      ending on the date of institution of proceedings, across either spouse. -/
  maxContinuousOrdinaryResidenceMonths : Nat
  /-- s. 39(3)-(4): pending nullity or judicial separation proceedings in which the court has or
      had jurisdiction. -/
  pendingNullityOrJudicialSeparation : Bool
  deriving DecidableEq, Repr

/-- s. 39: whether the court has territorial jurisdiction to grant a decree of divorce. -/
def hasTerritorialJurisdiction (j : JurisdictionFacts) : Bool :=
  j.eitherSpouseDomiciledInState ||
  decide (minOrdinaryResidenceMonths ≤ j.maxContinuousOrdinaryResidenceMonths) ||
  j.pendingNullityOrJudicialSeparation

/-- Sum of non-overlapping spells (in months) lived apart within the 3-year lookback window. -/
def totalMonthsApart (spells : List Nat) : Nat :=
  spells.foldl (· + ·) 0

/-- s. 5(1)(a): whether the spouses meet the 2-of-3-years living-apart threshold. -/
def s5LivingApartMet (monthsApartInLast3Years : Nat) : Bool :=
  decide (minMonthsApart ≤ monthsApartInLast3Years)

/-- Facts for determining whether spouses living in the same dwelling are living apart under
    s. 5(1A). -/
structure SameDwellingFacts where
  sameDwelling : Bool
  /-- s. 5(1A)(a): court is satisfied that while in the same dwelling, the spouses do not live
      together as a couple in an intimate and committed relationship. A judgment. -/
  notIntimateAndCommitted : Prop
  /-- Whether the relationship is currently sexual in nature. Under s. 5(1A)(b), this being
      `false` does not by itself establish `notIntimateAndCommitted`. -/
  sexualRelationship : Bool

/-- s. 5(1A): spouses are considered living apart if they live in separate dwellings, or if they
    live in the same dwelling and the court is satisfied of s. 5(1A)(a). -/
def consideredLivingApart (s : SameDwellingFacts) : Prop :=
  s.sameDwelling = false ∨ s.notIntimateAndCommitted

/-- An application for a decree of divorce under s. 5 of the 1996 Act. -/
structure DivorceApplication where
  court : Court
  jurisdiction : JurisdictionFacts
  /-- Cumulative months lived apart during the 3 years preceding institution of proceedings. -/
  monthsApartInLast3Years : Nat
  /-- s. 5(1)(b): court is satisfied there is no reasonable prospect of reconciliation. -/
  noReasonableProspectOfReconciliation : Prop
  /-- s. 5(1)(c): court is satisfied proper provision exists or will be made for the spouses and
      any dependent members of the family. -/
  properProvision : Prop

/-- s. 5(1), s. 38(1) and s. 39: conditions under which the court may grant a decree of divorce. -/
def mayGrantDivorce (a : DivorceApplication) : Prop :=
  courtHasDivorceJurisdiction a.court = true ∧
  hasTerritorialJurisdiction a.jurisdiction = true ∧
  s5LivingApartMet a.monthsApartInLast3Years = true ∧
  a.noReasonableProspectOfReconciliation ∧
  a.properProvision

/-! ### Statutory boundaries and worked examples -/

/-- s. 5(1)(a) boundary: 24 months apart in the previous 3 years satisfies the living-apart rule;
    23 months does not. -/
theorem s5_two_year_boundary :
    s5LivingApartMet 24 = true ∧ s5LivingApartMet 23 = false := by
  decide

/-- s. 5(1)(a) allows cumulative periods: two separate spells of 14 and 10 months within the
    previous 3 years meet the threshold, whereas 14 and 9 months do not. -/
theorem s5_cumulative_periods_example :
    s5LivingApartMet (totalMonthsApart [14, 10]) = true ∧
    s5LivingApartMet (totalMonthsApart [14, 9]) = false := by
  decide

/-- Effect of the Family Law Act 2019 amendment: 24 months apart meets the current s. 5(1)(a)
    threshold, whereas it fell 24 months short of the pre-2019 4-year (48-month) requirement. -/
theorem s5_2019_amendment_widens_access :
    s5LivingApartMet 24 = true ∧ ¬ (pre2019MinMonthsApart ≤ 24) := by
  decide

/-- s. 5(1A)(a): spouses living under the same roof are considered living apart when the court is
    satisfied they do not live together as a couple in an intimate and committed relationship. -/
theorem s5_1A_same_dwelling_can_be_apart (hNotIntimate : Prop) (hp : hNotIntimate) (sex : Bool) :
    consideredLivingApart ⟨true, hNotIntimate, sex⟩ :=
  Or.inr hp

/-- s. 5(1A)(b): a non-sexual relationship does not by itself establish that spouses in the same
    dwelling are living apart if the court is not satisfied of s. 5(1A)(a). -/
theorem s5_1A_b_non_sexual_alone_insufficient :
    ¬ consideredLivingApart ⟨true, False, false⟩ := by
  intro h
  cases h with
  | inl hEq => cases hEq
  | inr hF => exact hF

/-- s. 38(2) boundary: land valued at exactly €3,000,000 does not trigger mandatory transfer;
    €3,000,001 triggers transfer when an application is made, and not otherwise. -/
theorem s38_2_transfer_boundary :
    mustTransferToHighCourt .circuitFamilyCourt 3000000 true = false ∧
    mustTransferToHighCourt .circuitFamilyCourt 3000001 true = true ∧
    mustTransferToHighCourt .circuitFamilyCourt 3000001 false = false := by
  decide

/-- s. 39(1)(b) boundary: 12 months continuous ordinary residence confers jurisdiction without
    domicile; 11 months does not. -/
theorem s39_residence_boundary :
    hasTerritorialJurisdiction ⟨false, 12, false⟩ = true ∧
    hasTerritorialJurisdiction ⟨false, 11, false⟩ = false := by
  decide

/-- s. 39(1)(a): domicile in the State on the institution date confers jurisdiction even with zero
    months of ordinary residence. -/
theorem s39_domicile_suffices_without_residence :
    hasTerritorialJurisdiction ⟨true, 0, false⟩ = true := rfl

/-- Monotonicity: more months lived apart within the 3-year window never disqualifies an
    otherwise eligible divorce application. -/
theorem s5_monotone_in_months_apart (a : DivorceApplication) (m : Nat)
    (hm : a.monthsApartInLast3Years ≤ m) (h : mayGrantDivorce a) :
    mayGrantDivorce { a with monthsApartInLast3Years := m } := by
  refine ⟨h.1, h.2.1, ?_, h.2.2.2.1, h.2.2.2.2⟩
  have h24 := h.2.2.1
  simp only [s5LivingApartMet, decide_eq_true_eq] at h24 ⊢
  omega

/-! ### Link to Article 41.3.2° -/

/-- Project a statutory divorce application to the constitutional `DivorceFacts` record. -/
def toConstitutionalFacts (a : DivorceApplication) : DivorceFacts :=
  { courtDesignatedByLaw := courtHasDivorceJurisdiction a.court
    monthsLivingApart := a.monthsApartInLast3Years }

/-- Project the court's statutory findings to the constitutional `DivorceFindings` record.
    Under s. 5(1)(c), proper provision for spouses and dependent members of the family implements
    Art. 41.3.2°.ii. -/
def toConstitutionalFindings (a : DivorceApplication) : DivorceFindings :=
  { noReasonableProspectOfReconciliation := a.noReasonableProspectOfReconciliation
    properProvision := a.properProvision }

/-- The additional living-apart condition prescribed by law under Art. 41.3.2°.iii via s. 5(1)(a)
    of the 1996 Act (as amended by the Family Law Act 2019). -/
def s5PeriodLaw : DivorceLaw :=
  fun f => minMonthsApart ≤ f.monthsLivingApart

/-- **Link theorem.** Every divorce decree permitted under s. 5 of the Family Law (Divorce) Act
    1996 satisfies Art. 41.3.2° of the Constitution under the statutory living-apart condition
    `s5PeriodLaw`. -/
theorem s5_satisfies_art41_3_2 (a : DivorceApplication) (h : mayGrantDivorce a) :
    mayGrantDissolution s5PeriodLaw (toConstitutionalFacts a) (toConstitutionalFindings a) := by
  refine ⟨h.1, h.2.2.2.1, h.2.2.2.2, ?_⟩
  have hApart := h.2.2.1
  simp only [s5LivingApartMet, decide_eq_true_eq] at hApart
  exact hApart

/-- **Link theorem.** Following the 38th Amendment, Art. 41.3.2° itself imposes no living-apart
    period, so the 2-year restriction comes solely from s. 5(1)(a) under Art. 41.3.2°.iii:
    a couple apart for 12 months would satisfy Art. 41.3.2° under a law with no period, yet
    cannot obtain a divorce under the 1996 Act. -/
theorem s5_stricter_than_constitution_alone :
    let a : DivorceApplication :=
      { court := .circuitFamilyCourt
        jurisdiction := ⟨true, 12, false⟩
        monthsApartInLast3Years := 12
        noReasonableProspectOfReconciliation := True
        properProvision := True }
    mayGrantDissolution (fun _ => True) (toConstitutionalFacts a) (toConstitutionalFindings a) ∧
    ¬ mayGrantDivorce a := by
  refine ⟨⟨rfl, trivial, trivial, trivial⟩, ?_⟩
  intro ⟨_, _, hApart, _, _⟩
  cases hApart

/-- **Link theorem.** Because `s5PeriodLaw` requires 24 months apart, any application with fewer
    than 24 months apart is barred both under s. 5 and under Art. 41.3.2° read with `s5PeriodLaw`. -/
theorem s5_bars_dissolution_below_two_years (a : DivorceApplication)
    (hShort : a.monthsApartInLast3Years < minMonthsApart) :
    ¬ mayGrantDissolution s5PeriodLaw (toConstitutionalFacts a) (toConstitutionalFindings a) :=
  art41_3_2_law_may_impose_period minMonthsApart (toConstitutionalFacts a)
    (toConstitutionalFindings a) hShort

end IeLaw.Statutes.Rights.Divorce1996
