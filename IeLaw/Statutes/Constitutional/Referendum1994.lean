import IeLaw.Constitution.Referendum
import IeLaw.Constitution.Legislation

/-!
# Referendum Act 1994: the provisional referendum certificate

Referendum Act 1994 (No. 12 of 1994), as revised by the Law Reform
Commission, updated to 1 October 2025 and stated to be up to date with all
changes known to be in force as of 7 December 2026.
https://revisedacts.lawreform.ie/eli/1994/act/12/revised/en/html

The sections used here are:

* s. 2(1), which defines a constitutional referendum as a referendum on a
  proposal for the amendment of the Constitution, an ordinary referendum as a
  referendum on any other proposal, and an elector as a presidential elector.
* s. 35(1), under which invalid ballot papers are rejected and the local
  returning officer counts the votes for and against the proposal.
* s. 37(1), under which each constituency reports the valid votes for and
  against.
* s. 40(1)(a) and (b), which say what the provisional referendum certificate
  states for each kind of referendum.

The certificate is checked here against Article 47 of the Constitution, as
modelled in `IeLaw.Constitution.Referendum`, and against the Bill steps in
`IeLaw.Constitution.Legislation` that consume a referendum result.
https://www.irishstatutebook.ie/eli/cons/en/html

The model takes the national totals that s. 40(1) is prepared from. It does
not model the count, recounts, petitions under Part IV, or when the
certificate becomes final under s. 40(2) to (4).
-/

namespace IeLaw.Statutes.Constitutional.Referendum1994

open IeLaw.Constitution

/-- Referendum Act 1994, s. 2(1). -/
inductive Kind where
  /-- A referendum on a proposal for the amendment of the Constitution. -/
  | constitutional
  /-- A referendum on a proposal other than a proposal for the amendment of
      the Constitution. -/
  | ordinary
  deriving DecidableEq, Repr

/-- The national figures in a provisional referendum certificate.
    `inFavour` and `against` are the valid votes recorded for and against the
    proposal, totalled from the constituency reports under s. 37(1).
    `presidentialElectors` is the total number of presidential electors on the
    register of electors for the time being in force, which s. 40(1)(b) makes
    the base for the one-third test in an ordinary referendum. -/
structure Count where
  inFavour : Nat
  against : Nat
  presidentialElectors : Nat
  deriving DecidableEq, Repr

/-- Valid votes recorded. Ballot papers rejected as invalid under s. 35(1)
    are not in either total. -/
def Count.votesRecorded (c : Count) : Nat := c.inFavour + c.against

/-- Section 40(1)(a). In a constitutional referendum the certificate states
    whether a majority of the votes recorded was or was not recorded in favour
    of the proposal. A majority of the votes recorded means more than half of
    them. -/
def majorityInFavour (c : Count) : Bool :=
  decide (c.votesRecorded < 2 * c.inFavour)

/-- Section 40(1)(b). Where the votes against exceed the votes in favour, the
    certificate states whether the votes against are or are not less than
    thirty-three and one third per cent of the presidential electors on the
    register. Thirty-three and one third per cent is exactly one third, so
    `against < electors / 3` over the rationals is `3 * against < electors`
    over the naturals. -/
def againstBelowOneThird (c : Count) : Bool :=
  decide (3 * c.against < c.presidentialElectors)

/-- Section 40(1)(b). The certificate states in any case whether the proposal
    was or was not vetoed. The Act reports the veto in the terms of Article
    47.2.1°: more votes against than for, and the votes against not less than
    one third of the register. -/
def vetoed (c : Count) : Bool :=
  decide (c.inFavour < c.against) && !againstBelowOneThird c

/-- The per cent wording in s. 40(1)(b) and the integer test agree:
    `against` is less than 33⅓ per cent of `electors` exactly when
    `against * 300 < electors * 100`. -/
theorem one_third_per_cent_form (c : Count) :
    againstBelowOneThird c = true ↔ c.against * 300 < c.presidentialElectors * 100 := by
  simp [againstBelowOneThird]
  omega

/-- The tally the Constitution model uses. The register in Article 47.2.1° is
    "the voters on the register"; s. 40(1)(b) counts presidential electors on
    the register of electors. The link theorems below take the Act's figure
    as the Article's register. -/
def Count.toTally (c : Count) : ReferendumTally :=
  ⟨c.inFavour, c.against, c.presidentialElectors⟩

/-- Link to Article 47.1. The certificate's majority statement holds exactly
    when the Article 47.1 model holds the proposal approved. -/
theorem majority_statement_iff_article_47_1 (c : Count) :
    majorityInFavour c = true ↔ amendmentApproved c.toTally := by
  unfold majorityInFavour amendmentApproved Count.toTally Count.votesRecorded
  rw [decide_eq_true_iff]
  dsimp only
  omega

/-- Link to Article 47.2.1°. The certificate's veto statement holds exactly
    when the Article 47.2.1° model holds the proposal vetoed. -/
theorem veto_statement_iff_article_47_2 (c : Count) :
    vetoed c = true ↔ ordinaryBillVetoed c.toTally := by
  simp only [vetoed, againstBelowOneThird, ordinaryBillVetoed, Count.toTally,
    Bool.and_eq_true, Bool.not_eq_true', decide_eq_true_iff, decide_eq_false_iff_not]
  omega

/-- Link to Article 47.2.2°. An ordinary proposal that the certificate does
    not report as vetoed is approved under the Article model. -/
theorem not_vetoed_iff_article_47_2_approval (c : Count) :
    vetoed c = false ↔ ordinaryBillApproved c.toTally := by
  have h := veto_statement_iff_article_47_2 c
  unfold ordinaryBillApproved
  cases hv : vetoed c <;> simp_all

/-- The same figures can approve nothing in one kind of referendum and
    everything in the other. With 900,000 against and 100,000 for on a
    register of 3,000,000, a constitutional proposal fails, while an ordinary
    proposal is not vetoed because 900,000 is less than one third of
    3,000,000. These are illustrative figures. -/
theorem same_count_differs_by_kind :
    let c : Count := ⟨100_000, 900_000, 3_000_000⟩
    majorityInFavour c = false ∧ vetoed c = false := by
  decide

/-- A tie is not a majority in favour, so a constitutional proposal fails,
    and it is not a majority against, so an ordinary proposal is not vetoed. -/
theorem tie_fails_amendment_and_passes_ordinary (n electors : Nat) :
    majorityInFavour ⟨n, n, electors⟩ = false ∧ vetoed ⟨n, n, electors⟩ = false := by
  have h : ¬ (n + n < 2 * n) := by omega
  simp [majorityInFavour, vetoed, Count.votesRecorded, h]

/-- The register test is on the number of electors, not on turnout. Adding
    electors who did not vote can turn a veto into an approval, with the
    votes unchanged. -/
theorem abstainers_can_lift_veto :
    vetoed ⟨100, 300, 900⟩ = true ∧ vetoed ⟨100, 300, 901⟩ = false := by
  decide

/-- Link to the Bill lifecycle. For a Bill containing a proposal to amend the
    Constitution, initiated in Dáil Éireann and passed or deemed passed, a
    certificate with a majority in favour supplies the tally for the
    Article 46.2 and 47.1 step to approval by the people. -/
theorem majority_certificate_enables_amendment_step (b : BillState) (c : Count)
    (passDay day : Day) (via23 : Bool)
    (hKind : b.kind = .amendmentBill) (hDail : b.originatedInDail = true)
    (hStage : b.stage = .deemedPassed passDay via23) (hDay : passDay ≤ day)
    (hMaj : majorityInFavour c = true) :
    BillStep b (.amendmentReferendumPassed day c.toTally)
      { b with stage := .amendmentApprovedByPeople day } :=
  BillStep.amendmentReferendumPassed hKind hDail hStage
    ((majority_statement_iff_article_47_1 c).mp hMaj) hDay

/-- Link to Article 27.5.1°. For a Bill referred to the people under Article
    27 and decided within the 548-day window modelled in `Legislation`, the
    certificate picks out exactly one of the two referendum outcomes: veto when
    the certificate says vetoed, and approval otherwise. -/
theorem certificate_decides_article_27_referral (b : BillState) (c : Count)
    (deemedDay decDay day : Day)
    (hStage : b.stage = .referredArt27ToPeople deemedDay decDay)
    (hFrom : decDay ≤ day) (hTo : day ≤ decDay + 548) :
    (vetoed c = true →
      BillStep b (.art27ReferendumDecides day c.toTally) { b with stage := .vetoedArt27 }) ∧
    (vetoed c = false →
      BillStep b (.art27ReferendumDecides day c.toTally) { b with stage := .art27Approved day }) := by
  constructor
  · intro hv
    exact BillStep.art27ReferendumVetoed hStage hFrom hTo ((veto_statement_iff_article_47_2 c).mp hv)
  · intro hv
    exact BillStep.art27ReferendumApproved hStage hFrom hTo ((not_vetoed_iff_article_47_2_approval c).mp hv)

end IeLaw.Statutes.Constitutional.Referendum1994
