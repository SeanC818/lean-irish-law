import IeLaw.Constitution.Referendum

/-!
# IeLaw.Constitution.Legislation

Executable and relational model of the core procedural Constitution of Ireland:
- Articles 12–14 (President, two-term cap, Art. 14 Presidential Commission failover)
- Articles 20–27 (Oireachtas legislative lifecycle: Money Bills, Art. 23 override,
  Art. 24 urgency + 90-day sunset, Art. 25 5–7 day signing window, Art. 26 Supreme Court
  referral, Art. 27 petition)
- Article 34.3.3° (permanent constitutional immunity of Art. 26-upheld Bills)
- Article 45 (Directive Principles non-justiciability quarantine)
- Articles 46–47 (constitutional amendment gate)

**Zero custom axioms:** every judicial or officeholder judgment is passed explicitly
via `Judgment` or input `Action` events.
-/

namespace IeLaw.Constitution

abbrev Day := Nat

inductive Deadline where
  | byDay (d : Day)
  | asSoonAsMayBe -- e.g. Art. 25.1, Art. 26.3.3° (intentionally opaque)
  | forthwith     -- e.g. Art. 40.4.2°, Art. 46.5 (intentionally opaque)
  deriving DecidableEq, Repr

inductive BillKind where
  | ordinary
  | moneyBill      -- Certified by Ceann Comhairle under Art. 22.2.1°
  | amendmentBill  -- Proposal to amend the Constitution under Art. 46
  | urgentArt24    -- Seanad time abridged under Art. 24
  deriving DecidableEq, Repr

inductive Court where
  | highCourt
  | courtOfAppeal
  | supremeCourt
  deriving DecidableEq, Repr

inductive Art26Ruling where
  | notRepugnant
  | repugnant
  deriving DecidableEq, Repr

/-- Explicit parameter bundle for all non-mechanical judicial / factual determinations.
    No `axiom` is ever declared; theorems quantify over `J : Judgment`. -/
structure Judgment where
  substantivelyMoney : Nat → Prop       -- Art. 22.1.1° substance (distinct from certificate!)
  nationalImportance : Nat → Prop       -- Art. 27.4.1° Presidential decision
  singleProposal     : Nat → Prop       -- Art. 46.4°
  repugnant          : Nat → Prop       -- Art. 15.4 / Art. 26 substantive finding
  necessitatedEU     : Nat → Prop       -- Art. 29.4.6°

/-- Witness that `Judgment` is non-vacuously inhabitable (prevents vacuous proofs). -/
theorem judgment_inhabited : Nonempty Judgment :=
  ⟨{ substantivelyMoney := fun _ => False
     nationalImportance := fun _ => False
     singleProposal     := fun _ => True
     repugnant          := fun _ => False
     necessitatedEU     := fun _ => False }⟩

/-- Tracked stage of a single Bill in the constitutional lifecycle. -/
inductive BillStage where
  | inDail
  | inSeanad (sentDay : Day)
  | deemedPassed (day : Day) (viaArt23 : Bool)
  | amendmentApprovedByPeople (refDay : Day) -- Art. 46.2° & 47.1°: referendum precedes presentation
  | presented (presentDay : Day) (viaArt23 : Bool)
  | referredArt26 (presentDay : Day) (referDay : Day) (viaArt23 : Bool)
  | art26Upheld (decisionDay : Day) (viaArt23 : Bool)
  | petitionedArt27 (deemedDay : Day) (petitionDay : Day)
  | art27Declined (deemedDay : Day) (decisionDay : Day)
  | referredArt27ToPeople (deemedDay : Day) (decisionDay : Day)
  | art27Approved (approveDay : Day)
  | enacted (signDay : Day) (upheldArt26 : Bool) (extendedBeyond90 : Bool)
  | declinedArt26 (decisionDay : Day)
  | vetoedArt27
  | expiredArt24 (signDay : Day)
  deriving DecidableEq, Repr

structure BillState where
  id                   : Nat
  kind                 : BillKind
  originatedInDail     : Bool
  stage                : BillStage
  earlierSeanadConsent : Bool := false -- Art. 25.2.2° (Government request + prior Seanad concurrence)
  councilConsulted     : Bool := false -- Art. 26.1.1° / Art. 27.4.1° Council of State consultation
  deriving DecidableEq, Repr

/-- Eligibility for Article 26 Supreme Court referral (Art. 26 preamble). -/
def eligibleForArt26 (k : BillKind) : Bool :=
  match k with
  | .ordinary      => true
  | .moneyBill     => false
  | .amendmentBill => false
  | .urgentArt24   => false

/-- Eligibility for Article 27 petition (only Bills deemed passed under Art. 23,
    excluding Money Bills, Amendment Bills, and Art. 24 Bills). -/
def eligibleForArt27 (b : BillState) : Bool :=
  b.kind == .ordinary

/-- Lawful signing day condition under Article 25.2.1°, 25.2.2°, and 25.3°
    (Art. 25.3° verbatim: "Every Bill the time for the consideration of which by Seanad Éireann
    shall have been abridged under Article 24 of this Constitution shall be signed by the
    President on the day on which such Bill is presented to him for signature"). -/
def validSigningDay (k : BillKind) (earlierConsent : Bool) (presentDay signDay : Day) : Prop :=
  match k with
  | .urgentArt24 => signDay = presentDay
  | _ =>
    (presentDay + 5 ≤ signDay ∧ signDay ≤ presentDay + 7)
    ∨ (earlierConsent = true ∧ presentDay ≤ signDay ∧ signDay < presentDay + 5)

instance (k : BillKind) (c : Bool) (p s : Day) : Decidable (validSigningDay k c p s) := by
  cases k <;> unfold validSigningDay <;> infer_instance

/-- Actions driving transitions of a Bill's constitutional lifecycle. -/
inductive BillAction where
  | sendToSeanad (day : Day)
  | bothHousesPassAgreed (day : Day)
  | seanadMoneyTimeout21 (day : Day)
  | dailArt23DeemPassed (day : Day)
  | presentToPresident (day : Day)
  | amendmentReferendumPassed (day : Day) (tally : ReferendumTally)
  | grantEarlierConsent
  | consultCouncilOfState
  | signBill (day : Day)
  | referToSupremeCourt (day : Day)
  | supremeCourtDecide (day : Day) (benchSize : Nat) (ruling : Art26Ruling)
  | signAfterArt26Clearance (day : Day)
  | fileArt27Petition (day : Day) (seanadYes dailYes dailTotal : Nat)
  | presidentDeclineArt27Petition (day : Day)
  | signAfterArt27Declined (day : Day)
  | presidentReferArt27ToPeople (day : Day)
  | art27ReferendumDecides (day : Day) (tally : ReferendumTally)
  | dailResolutionAfterDissolution (day : Day)
  | signAfterArt27Approval (day : Day)
  | bothHousesExtendArt24 (day : Day)
  | expireArt24 (day : Day)
  | signAmendmentAfterReferendum (day : Day)
  deriving DecidableEq, Repr

/-- Single lawful procedural transition under Bunreacht na hÉireann. -/
inductive BillStep : BillState → BillAction → BillState → Prop where
  | sendToSeanad {b day} :
      b.stage = .inDail →
      BillStep b (.sendToSeanad day) { b with stage := .inSeanad day }

  -- Art. 20 / 21 / 24 / 46: Both Houses agree on the Bill text (ordinary, Money, urgent, or amendment).
  -- Money Bills (Art. 21.1.1°) and Amendment Bills (Art. 46.2°) must originate in Dáil Éireann.
  | bothHousesPassAgreed {b sentDay day} :
      b.stage = .inSeanad sentDay →
      sentDay ≤ day →
      ((b.kind = .moneyBill ∨ b.kind = .amendmentBill) → b.originatedInDail = true) →
      BillStep b (.bothHousesPassAgreed day) { b with stage := .deemedPassed day false }

  -- Art. 21.1.1° & 21.2.1°: Money Bill originated in Dáil, not returned (or recommendations rejected),
  -- deemed passed at day + 21
  | seanadMoneyTimeout21 {b sentDay day} :
      b.kind = .moneyBill →
      b.originatedInDail = true →
      b.stage = .inSeanad sentDay →
      day = sentDay + 21 →
      BillStep b (.seanadMoneyTimeout21 day) { b with stage := .deemedPassed day false }

  -- Art. 23.1.1°–2° & Art. 46.2°: Ordinary Bill (or Amendment Bill originated in Dáil) deemed passed
  -- by Dáil resolution after 90-day stated period and within 180 days thereafter (exclusive upper bound)
  | dailArt23DeemPassed {b sentDay day} :
      (b.kind = .ordinary ∨ (b.kind = .amendmentBill ∧ b.originatedInDail = true)) →
      b.stage = .inSeanad sentDay →
      sentDay + 90 ≤ day →
      day < sentDay + 90 + 180 →
      BillStep b (.dailArt23DeemPassed day) { b with stage := .deemedPassed day true }

  -- Art. 25.1°: Non-amendment Bills are presented by the Taoiseach to the President after passage
  | presentToPresident {b passDay day via23} :
      b.kind ≠ .amendmentBill →
      b.stage = .deemedPassed passDay via23 →
      passDay ≤ day →
      BillStep b (.presentToPresident day) { b with stage := .presented day via23 }

  -- Art. 46.2° & 47.1°: Amendment Bill is submitted to the people by Referendum BEFORE presentation
  | amendmentReferendumPassed {b passDay day via23 tally} :
      b.kind = .amendmentBill →
      b.originatedInDail = true →
      b.stage = .deemedPassed passDay via23 →
      amendmentApproved tally →
      passDay ≤ day →
      BillStep b (.amendmentReferendumPassed day tally)
        { b with stage := .amendmentApprovedByPeople day }

  | grantEarlierConsent {b p via23} :
      b.stage = .presented p via23 →
      BillStep b .grantEarlierConsent { b with earlierSeanadConsent := true }

  | consultCouncilOfState {b p via23} :
      b.stage = .presented p via23 →
      BillStep b .consultCouncilOfState { b with councilConsulted := true }

  | consultCouncilOfStateArt27 {b d p} :
      b.stage = .petitionedArt27 d p →
      BillStep b .consultCouncilOfState { b with councilConsulted := true }

  -- Art. 25.2 / 25.3: Direct presidential signature (non-amendment Bills)
  | signBill {b p day via23} :
      b.kind ≠ .amendmentBill →
      b.stage = .presented p via23 →
      validSigningDay b.kind b.earlierSeanadConsent p day →
      BillStep b (.signBill day) { b with stage := .enacted day false false }

  -- Art. 46.5°: Once approved by Referendum, the Amendment Bill is signed forthwith by the President
  | signAmendmentAfterReferendum {b refDay day} :
      b.kind = .amendmentBill →
      b.originatedInDail = true →
      b.stage = .amendmentApprovedByPeople refDay →
      refDay ≤ day →
      BillStep b (.signAmendmentAfterReferendum day)
        { b with stage := .enacted day false false }

  -- Art. 26.1.1°–2°: Referral after Council of State consultation, within 7 days of presentation
  | referToSupremeCourt {b p day via23} :
      eligibleForArt26 b.kind = true →
      b.councilConsulted = true →
      b.stage = .presented p via23 →
      p ≤ day →
      day ≤ p + 7 →
      BillStep b (.referToSupremeCourt day) { b with stage := .referredArt26 p day via23 }

  -- Art. 26.2.1° & 26.3.1°: Bench ≥ 5 judges, within 60 days of reference
  | supremeCourtUpheld {b p rDay day bench via23} :
      b.stage = .referredArt26 p rDay via23 →
      bench ≥ 5 →
      rDay ≤ day →
      day ≤ rDay + 60 →
      BillStep b (.supremeCourtDecide day bench .notRepugnant)
        { b with stage := .art26Upheld day via23 }

  | supremeCourtRepugnant {b p rDay day bench via23} :
      b.stage = .referredArt26 p rDay via23 →
      bench ≥ 5 →
      rDay ≤ day →
      day ≤ rDay + 60 →
      BillStep b (.supremeCourtDecide day bench .repugnant)
        { b with stage := .declinedArt26 day }

  -- Art. 26.3.3°: President signs after Art. 26 clearance (confers Art. 34.3.3° immunity)
  | signAfterArt26Clearance {b decDay day via23} :
      b.stage = .art26Upheld decDay via23 →
      decDay ≤ day →
      BillStep b (.signAfterArt26Clearance day) { b with stage := .enacted day true false }

  -- Art. 27.1–27.3 & Art. 18.1: Joint petition by majority of the 60-member Seanad (≥ 31)
  -- AND ≥ 1/3 of Dáil Éireann within 4 days of deemed passage
  | fileArt27Petition {b passDay day sYes dYes dTot} :
      eligibleForArt27 b = true →
      b.stage = .deemedPassed passDay true →
      passDay ≤ day →
      day ≤ passDay + 4 →
      sYes ≤ 60 →
      2 * sYes > 60 →
      dTot > 0 →
      dYes ≤ dTot →
      3 * dYes ≥ dTot →
      BillStep b (.fileArt27Petition day sYes dYes dTot)
        { b with stage := .petitionedArt27 passDay day }

  -- Art. 27.4.1°–2° & 27.6°: After consulting Council of State, President declines within 10 days
  | presidentDeclineArt27Petition {b deemedDay pDay day} :
      b.stage = .petitionedArt27 deemedDay pDay →
      b.councilConsulted = true →
      pDay ≤ day →
      day ≤ deemedDay + 10 →
      BillStep b (.presidentDeclineArt27Petition day)
        { b with stage := .art27Declined deemedDay day }

  -- Art. 27.6°: After declining Art. 27 petition, President signs within 11 days of deemed passage
  | signAfterArt27Declined {b deemedDay decDay day} :
      b.stage = .art27Declined deemedDay decDay →
      decDay ≤ day →
      day ≤ deemedDay + 11 →
      BillStep b (.signAfterArt27Declined day) { b with stage := .enacted day false false }

  -- Art. 27.4.1°–2°: After consulting Council of State, President decides Bill is of national importance
  -- and declines to sign until the will of the people is ascertained (within 10 days of deemed passage)
  | presidentReferArt27ToPeople {b deemedDay pDay day} :
      b.stage = .petitionedArt27 deemedDay pDay →
      b.councilConsulted = true →
      pDay ≤ day →
      day ≤ deemedDay + 10 →
      BillStep b (.presidentReferArt27ToPeople day)
        { b with stage := .referredArt27ToPeople deemedDay day }

  -- Art. 27.5.1°(i) & Art. 47.2°: Referendum within 18 months (548 days) vetoes Bill
  | art27ReferendumVetoed {b deemedDay decDay day tally} :
      b.stage = .referredArt27ToPeople deemedDay decDay →
      decDay ≤ day →
      day ≤ decDay + 548 →
      ordinaryBillVetoed tally →
      BillStep b (.art27ReferendumDecides day tally) { b with stage := .vetoedArt27 }

  -- Art. 27.5.1°(i) & Art. 47.2°: Referendum within 18 months does NOT meet veto threshold → approved
  | art27ReferendumApproved {b deemedDay decDay day tally} :
      b.stage = .referredArt27ToPeople deemedDay decDay →
      decDay ≤ day →
      day ≤ decDay + 548 →
      ¬ ordinaryBillVetoed tally →
      BillStep b (.art27ReferendumDecides day tally) { b with stage := .art27Approved day }

  -- Art. 27.5.1°(ii): Resolution of newly reassembled Dáil after dissolution within 18 months → approved
  | dailResolutionAfterDissolution {b deemedDay decDay day} :
      b.stage = .referredArt27ToPeople deemedDay decDay →
      decDay ≤ day →
      day ≤ decDay + 548 →
      BillStep b (.dailResolutionAfterDissolution day) { b with stage := .art27Approved day }

  -- Art. 27.5.2°: Once the will of the people is ascertained in favour, President signs as soon as may be
  | signAfterArt27Approval {b approveDay day} :
      b.stage = .art27Approved approveDay →
      approveDay ≤ day →
      BillStep b (.signAfterArt27Approval day) { b with stage := .enacted day false false }

  -- Art. 24.3°: Extension of urgent Act before 90-day sunset by resolutions of both Houses
  | bothHousesExtendArt24 {b sDay day u} :
      b.kind = .urgentArt24 →
      b.stage = .enacted sDay u false →
      sDay ≤ day →
      day < sDay + 90 →
      BillStep b (.bothHousesExtendArt24 day) { b with stage := .enacted sDay u true }

  -- Art. 24.3°: Expiry at 90-day boundary if not extended
  | expireArt24 {b sDay day u} :
      b.kind = .urgentArt24 →
      b.stage = .enacted sDay u false →
      day ≥ sDay + 90 →
      BillStep b (.expireArt24 day) { b with stage := .expiredArt24 sDay }

/-- Reflexive-transitive reachability over constitutional Bill steps. -/
inductive Reachable : BillState → BillState → Prop where
  | refl (s : BillState) : Reachable s s
  | step {s₁ s₂ s₃ : BillState} {a : BillAction} :
      BillStep s₁ a s₂ → Reachable s₂ s₃ → Reachable s₁ s₃

/-- Article 34.3.3° & *Riordan*/*Finn* Substantive Court Disability: no court may question the
    substantive constitutional validity of (i) a law enacted after clearance on an Article 26
    reference (Art. 34.3.3°), or (ii) a validly **enacted** Constitutional Amendment (which forms
    part of the Constitution itself; procedural/referendum petitions remain separately reviewable
    under *Hanafin v Minister for the Environment* [1996] 2 IR 321). -/
def courtMayQuestionValidity (_c : Court) (b : BillState) : Prop :=
  match b.kind, b.stage with
  | .amendmentBill, .enacted _ _ _           => False
  | _,              .enacted _ upheldArt26 _ => upheldArt26 = false
  | _,              _                        => False

/-- Article 45 Non-Justiciability: Directive Principles of Social Policy are for the
    general guidance of the Oireachtas exclusively and are not cognisable by any court. -/
inductive LegalGround where
  | constitutionalArticle (art : Nat)
  | directivePrincipleArt45
  deriving DecidableEq, Repr

def courtCognisable (_c : Court) (g : LegalGround) : Prop :=
  match g with
  | .directivePrincipleArt45 => False
  | .constitutionalArticle n => n ≠ 45

/-- Article 14.2–14.3 Presidential Commission: Chief Justice, Ceann Comhairle, Cathaoirleach.
    Any two may act, even during a vacancy. -/
structure CommissionPresence where
  chiefJustice  : Bool
  ceannComhairle : Bool
  cathaoirleach : Bool
  deriving DecidableEq, Repr

def CommissionPresence.presentCount (p : CommissionPresence) : Nat :=
  (if p.chiefJustice then 1 else 0) +
  (if p.ceannComhairle then 1 else 0) +
  (if p.cathaoirleach then 1 else 0)

def CommissionPresence.canAct (p : CommissionPresence) : Prop :=
  p.presentCount ≥ 2

instance : DecidablePred CommissionPresence.canAct := fun p =>
  inferInstanceAs (Decidable (p.presentCount ≥ 2))

end IeLaw.Constitution
