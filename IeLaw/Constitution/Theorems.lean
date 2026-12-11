import IeLaw.Constitution.Legislation
import IeLaw.Constitution.Bilingual

/-!
# IeLaw.Constitution.Theorems

Zero-axiom machine-checked theorems about Bunreacht na hÉireann.
Every theorem below compiles with only Lean's standard axioms
(`propext`, `Classical.choice`, `Quot.sound`), audited by `tools/ci_check_all_axioms.lean`.
-/

namespace IeLaw.Constitution

/-- T1 (Art. 26 preamble): A certified Money Bill can never be referred to the
    Supreme Court under Article 26. -/
theorem moneyBill_cannot_be_referred_art26 (b b' : BillState) (day : Day)
    (hMoney : b.kind = .moneyBill) :
    ¬ BillStep b (.referToSupremeCourt day) b' := by
  intro hStep
  cases hStep with
  | referToSupremeCourt hElig _ _ _ _ =>
    rw [hMoney] at hElig
    contradiction

/-- T2 (Compensating Checks — "No Fourth Escape Hatch"):
    Every Bill excluded from Article 26 referral is strictly one of:
    Money Bill (Art. 22.2 Committee), Amendment Bill (Art. 47 referendum),
    or Art. 24 Urgent Bill (90-day sunset). -/
theorem no_fourth_escape_hatch_from_art26 (k : BillKind)
    (hExcluded : eligibleForArt26 k = false) :
    k = .moneyBill ∨ k = .amendmentBill ∨ k = .urgentArt24 := by
  cases k
  · simp [eligibleForArt26] at hExcluded
  · exact Or.inl rfl
  · exact Or.inr (Or.inl rfl)
  · exact Or.inr (Or.inr rfl)

/-- T3 (Art. 26.1.3°): While a Bill is pending an Article 26 Supreme Court reference,
    the President cannot lawfully sign it. -/
theorem art26_blocks_signing_while_pending (b b' : BillState) (p rDay sDay : Day) (via23 : Bool)
    (hPending : b.stage = .referredArt26 p rDay via23) :
    ¬ BillStep b (.signBill sDay) b' := by
  intro hStep
  cases hStep with
  | signBill _ hStage _ =>
    rw [hPending] at hStage
    contradiction

/-- T4 (Art. 26.3.1°): Once the Supreme Court pronounces any referred provision repugnant
    (`declinedArt26`), the Bill is permanently terminal — no subsequent lawful transition
    can ever sign or enact it. -/
theorem art26_repugnant_is_terminal (b b' : BillState) (d : Day) (a : BillAction)
    (hDeclined : b.stage = .declinedArt26 d) :
    ¬ BillStep b a b' := by
  intro hStep
  cases hStep <;> simp_all

theorem art26_repugnant_never_enacted (b b' : BillState) (d sDay : Day) (u e : Bool)
    (hDeclined : b.stage = .declinedArt26 d)
    (hReach : Reachable b b') :
    b'.stage ≠ .enacted sDay u e := by
  cases hReach with
  | refl =>
    rw [hDeclined]
    intro hEq
    contradiction
  | step hStep _ =>
    exact absurd hStep (art26_repugnant_is_terminal b _ d _ hDeclined)

/-- T5 (Art. 26 + Art. 34.3.3° Permanent Immunity — Hohfeldian Disability):
    Once a Bill is enacted after being upheld on an Article 26 reference, the `upheldArt26`
    flag is preserved across all future reachable states, and NO court may ever question
    its constitutional validity. -/
theorem art26_upheld_flag_preserved (b b' : BillState) (sDay : Day) (ext : Bool)
    (hEnacted : b.stage = .enacted sDay true ext)
    (hReach : Reachable b b') :
    ∃ sDay' ext', b'.stage = .enacted sDay' true ext' ∨ b'.stage = .expiredArt24 sDay' := by
  induction hReach generalizing sDay ext with
  | refl =>
    exact ⟨sDay, ext, Or.inl hEnacted⟩
  | step hStep hRest ih =>
    cases hStep with
    | bothHousesExtendArt24 _ hSt _ _ =>
      rw [hEnacted] at hSt
      injection hSt with h1 h2 _
      subst h1; subst h2
      exact ih sDay true rfl
    | expireArt24 _ hSt _ =>
      rw [hEnacted] at hSt
      injection hSt with h1 _ _
      subst h1
      cases hRest with
      | refl => exact ⟨sDay, false, Or.inr rfl⟩
      | step hNext _ => cases hNext <;> simp_all
    | _ => simp_all

theorem art26_upheld_confers_permanent_art34_3_3_immunity
    (b b' : BillState) (sDay : Day) (ext : Bool) (c : Court)
    (hEnacted : b.stage = .enacted sDay true ext)
    (hReach : Reachable b b') :
    ¬ courtMayQuestionValidity c b' := by
  obtain ⟨sDay', ext', hCase⟩ := art26_upheld_flag_preserved b b' sDay ext hEnacted hReach
  cases hCase with
  | inl hEn =>
    unfold courtMayQuestionValidity
    cases b'.kind <;> simp [hEn]
  | inr hExp =>
    unfold courtMayQuestionValidity
    cases b'.kind <;> simp [hExp]

/-- T5b (*Riordan v An Taoiseach* / *Finn v AG*): A validly **enacted** Constitutional Amendment
    forms part of the Constitution itself and cannot be invalidated on substantive constitutional
    grounds by any court (procedural/referendum-petition review under *Hanafin* is distinct). -/
theorem enacted_amendment_not_questionable_by_courts (b : BillState) (sDay : Day) (u e : Bool) (c : Court)
    (hAmend : b.kind = .amendmentBill)
    (hEnacted : b.stage = .enacted sDay u e) :
    ¬ courtMayQuestionValidity c b := by
  unfold courtMayQuestionValidity
  rw [hAmend, hEnacted]
  exact id

/-- T6 (Art. 25.2.1° / 25.2.2° / 25.3°): An ordinary Bill without earlier Seanad consent
    can only be signed strictly within days 5 through 7 after presentation. -/
theorem ordinary_signing_window_5_to_7 (b b' : BillState) (p sDay : Day) (via23 : Bool)
    (hOrd : b.kind = .ordinary)
    (hNoConsent : b.earlierSeanadConsent = false)
    (hPres : b.stage = .presented p via23)
    (hSign : BillStep b (.signBill sDay) b') :
    p + 5 ≤ sDay ∧ sDay ≤ p + 7 := by
  cases hSign with
  | signBill _ hSt hWin =>
    rw [hPres] at hSt
    injection hSt with hP _
    subst hP
    rw [hOrd, hNoConsent] at hWin
    unfold validSigningDay at hWin
    cases hWin with
    | inl h => exact h
    | inr h => exact absurd h.1 (by decide)

/-- T7 (Art. 24.3°): An urgent Act cannot expire before day 90, and cannot be extended
    on or after day 90. -/
theorem art24_cannot_expire_before_90 (b b' : BillState) (sDay day : Day) (u : Bool)
    (hEn : b.stage = .enacted sDay u false)
    (hEarly : day < sDay + 90) :
    ¬ BillStep b (.expireArt24 day) b' := by
  intro hStep
  cases hStep with
  | expireArt24 _ hSt hGe =>
    rw [hEn] at hSt
    injection hSt with hS _
    subst hS
    exact Nat.not_le.mpr hEarly hGe

theorem art24_cannot_extend_from_day_90 (b b' : BillState) (sDay day : Day) (u : Bool)
    (hEn : b.stage = .enacted sDay u false)
    (hLate : day ≥ sDay + 90) :
    ¬ BillStep b (.bothHousesExtendArt24 day) b' := by
  intro hStep
  cases hStep with
  | bothHousesExtendArt24 _ hSt _ hLt =>
    rw [hEn] at hSt
    injection hSt with hS _
    subst hS
    exact Nat.not_lt.mpr hLate hLt

/-- T8 (Art. 46.2° & Art. 47.1°): Every Constitutional Amendment referendum step requires
    Dáil initiation and a strict majority of votes cast. -/
theorem amendment_requires_dail_and_majority (b b' : BillState) (day : Day) (t : ReferendumTally)
    (hStep : BillStep b (.amendmentReferendumPassed day t) b') :
    b.originatedInDail = true ∧ t.inFavour > t.against := by
  cases hStep with
  | amendmentReferendumPassed _ hDail _ hApp _ =>
    exact ⟨hDail, hApp⟩

/-- T9 (Art. 14.3°): The Presidential Commission can still lawfully act if any single
    one of its three members (Chief Justice, Ceann Comhairle, Cathaoirleach) is absent. -/
theorem art14_commission_survives_single_vacancy :
    CommissionPresence.canAct ⟨false, true, true⟩ ∧
    CommissionPresence.canAct ⟨true, false, true⟩ ∧
    CommissionPresence.canAct ⟨true, true, false⟩ := by
  decide

/-- T10 (Art. 45 Quarantine): Directive Principles of Social Policy are never cognisable
    by any Irish court. -/
theorem art45_never_cognisable (c : Court) :
    ¬ courtCognisable c .directivePrincipleArt45 := by
  intro h
  exact h

/-- T11 (Art. 22.2.1° Certificate vs Substance): Under a `Judgment`, a Bill's Ceann Comhairle
    Money Bill certification can diverge from substantive Money Bill content — proving the
    model never conflates the two. -/
theorem moneyBill_certificate_may_diverge_from_substance :
    ∃ (J : Judgment) (b : BillState), b.kind = .moneyBill ∧ ¬ J.substantivelyMoney b.id := by
  refine ⟨{ substantivelyMoney := fun _ => False
            nationalImportance := fun _ => False
            singleProposal     := fun _ => True
            repugnant          := fun _ => False
            necessitatedEU     := fun _ => False },
          { id := 1, kind := .moneyBill, originatedInDail := true, stage := .inDail },
          rfl, ?_⟩
  exact False.elim

/-- T12 (Art. 26.3.2° / Art. 27.4.2° vs. Art. 27.6° Arithmetic Observation):
    Note: Art. 26.3.2° and Art. 27.4.2° expressly toll the President's 10-day Art. 27 decision
    window until 6 days after an Art. 26 clearance, whereas Art. 27.6°'s 11-day signing limit
    omits an explicit cross-reference to Art. 27.4.2°. This arithmetic witness illustrates that
    an Art. 26 clearance day (up to 60 days from referral) can exceed `deemedDay + 11`. -/
theorem art26_27_timeline_collision_exists :
    ∃ (deemedDay referDay decisionDay : Day),
      deemedDay ≤ referDay ∧
      referDay ≤ deemedDay + 7 ∧
      decisionDay ≤ referDay + 60 ∧
      decisionDay > deemedDay + 11 := by
  exact ⟨0, 5, 45, by decide, by decide, by decide, by decide⟩

/-- T13 (Art. 24.3° Temporal Soundness): An urgent Act cannot be extended on a day earlier
    than the day the President signed it. -/
theorem art24_extension_cannot_predate_enactment (b b' : BillState) (sDay day : Day) (u : Bool)
    (hEn : b.stage = .enacted sDay u false)
    (hBefore : day < sDay) :
    ¬ BillStep b (.bothHousesExtendArt24 day) b' := by
  intro hStep
  cases hStep with
  | bothHousesExtendArt24 _ hSt hGe _ =>
    rw [hEn] at hSt
    injection hSt with hS _
    subst hS
    exact Nat.not_le.mpr hBefore hGe

/-- T14 (Art. 27.5.1° Veto Terminal): Once an ordinary Bill is vetoed by the people under
    Articles 27 & 47.2°, no subsequent lawful step can revive or enact it. -/
theorem art27_vetoed_is_terminal (b b' : BillState) (a : BillAction)
    (hVeto : b.stage = .vetoedArt27) :
    ¬ BillStep b a b' := by
  intro hStep
  cases hStep <;> simp_all

/-- T15 (End-to-end Reachability — Ordinary Bill): Non-vacuous witness from `.inDail` to `.enacted`. -/
theorem reachable_ordinary_bill_enacted :
    let b0 : BillState := { id := 101, kind := .ordinary, originatedInDail := true, stage := .inDail }
    ∃ bFinal, Reachable b0 bFinal ∧ bFinal.stage = .enacted 16 false false := by
  dsimp only
  refine ⟨_,
    Reachable.step (BillStep.sendToSeanad (day := 1) rfl) <|
    Reachable.step (BillStep.bothHousesPassAgreed (day := 10) rfl (by decide) (by intro h; cases h <;> contradiction)) <|
    Reachable.step (BillStep.presentToPresident (day := 10) (by decide) rfl (by decide)) <|
    Reachable.step (BillStep.signBill (day := 16) (by decide) rfl (Or.inl ⟨by decide, by decide⟩)) <|
    Reachable.refl _, rfl⟩

/-- T16 (End-to-end Reachability — Urgent Art. 24 Bill): Reachable from `.inDail` to same-day
    enactment (Art. 25.3°) and extension before the 90-day sunset (Art. 24.3°). -/
theorem reachable_urgent_art24_extended :
    let b0 : BillState := { id := 102, kind := .urgentArt24, originatedInDail := true, stage := .inDail }
    ∃ bFinal, Reachable b0 bFinal ∧ bFinal.stage = .enacted 5 false true := by
  dsimp only
  refine ⟨_,
    Reachable.step (BillStep.sendToSeanad (day := 1) rfl) <|
    Reachable.step (BillStep.bothHousesPassAgreed (day := 5) rfl (by decide) (by intro h; cases h <;> contradiction)) <|
    Reachable.step (BillStep.presentToPresident (day := 5) (by decide) rfl (by decide)) <|
    Reachable.step (BillStep.signBill (day := 5) (by decide) rfl rfl) <|
    Reachable.step (BillStep.bothHousesExtendArt24 (day := 60) rfl rfl (by decide) (by decide)) <|
    Reachable.refl _, rfl⟩

/-- T17 (End-to-end Reachability — Art. 26 Clearance → Permanent Art. 34.3.3° Immunity): -/
theorem reachable_art26_upheld_and_immune (c : Court) :
    let b0 : BillState := { id := 103, kind := .ordinary, originatedInDail := true, stage := .inDail }
    ∃ bFinal, Reachable b0 bFinal ∧ bFinal.stage = .enacted 50 true false ∧
      ¬ courtMayQuestionValidity c bFinal := by
  dsimp only
  refine ⟨_,
    Reachable.step (BillStep.sendToSeanad (day := 1) rfl) <|
    Reachable.step (BillStep.bothHousesPassAgreed (day := 10) rfl (by decide) (by intro h; cases h <;> contradiction)) <|
    Reachable.step (BillStep.presentToPresident (day := 10) (by decide) rfl (by decide)) <|
    Reachable.step (BillStep.consultCouncilOfState rfl) <|
    Reachable.step (BillStep.referToSupremeCourt (day := 15) rfl rfl rfl (by decide) (by decide)) <|
    Reachable.step (BillStep.supremeCourtUpheld (day := 45) (bench := 5) rfl (by decide) (by decide) (by decide)) <|
    Reachable.step (BillStep.signAfterArt26Clearance (day := 50) rfl (by decide)) <|
    Reachable.refl _, rfl, by simp [courtMayQuestionValidity]⟩

/-- T18 (End-to-end Reachability — Art. 27 Petition → Art. 47.2° Referendum Veto): -/
theorem reachable_art27_vetoed_by_referendum :
    let b0 : BillState := { id := 104, kind := .ordinary, originatedInDail := true, stage := .inDail }
    ∃ bFinal, Reachable b0 bFinal ∧ bFinal.stage = .vetoedArt27 := by
  dsimp only
  let vetoTally : ReferendumTally := { inFavour := 400000, against := 1300000, register := 3600000 }
  refine ⟨_,
    Reachable.step (BillStep.sendToSeanad (day := 1) rfl) <|
    Reachable.step (BillStep.dailArt23DeemPassed (day := 100) (Or.inl rfl) rfl (by decide) (by decide)) <|
    Reachable.step (BillStep.fileArt27Petition (day := 102) (sYes := 31) (dYes := 60) (dTot := 174)
      rfl rfl (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide)) <|
    Reachable.step (BillStep.consultCouncilOfStateArt27 rfl) <|
    Reachable.step (BillStep.presidentReferArt27ToPeople (day := 108) rfl rfl (by decide) (by decide)) <|
    Reachable.step (BillStep.art27ReferendumVetoed (day := 200) (tally := vetoTally) rfl (by decide) (by decide) (by decide)) <|
    Reachable.refl _, rfl⟩

/-- T19 (End-to-end Reachability — Art. 46–47 Constitutional Amendment, faithful Art. 46.5° order):
    Passed by both Houses → approved by Referendum → signed forthwith by the President. -/
theorem reachable_amendment_bill_enacted :
    let b0 : BillState := { id := 105, kind := .amendmentBill, originatedInDail := true, stage := .inDail }
    ∃ bFinal, Reachable b0 bFinal ∧ bFinal.stage = .enacted 120 false false := by
  dsimp only
  let yesTally : ReferendumTally := { inFavour := 1429981, against := 723632, register := 3367556 }
  refine ⟨_,
    Reachable.step (BillStep.sendToSeanad (day := 1) rfl) <|
    Reachable.step (BillStep.bothHousesPassAgreed (day := 30) rfl (by decide) (by intro _; rfl)) <|
    Reachable.step (BillStep.amendmentReferendumPassed (day := 115) (tally := yesTally) rfl rfl rfl (by decide) (by decide)) <|
    Reachable.step (BillStep.signAmendmentAfterReferendum (day := 120) rfl rfl rfl (by decide)) <|
    Reachable.refl _, rfl⟩

end IeLaw.Constitution
