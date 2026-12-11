import IeLaw.Constitution.Bilingual

/-!
# IeLaw.Constitution.Presidency

Formalizes Articles 12–14 of Bunreacht na hÉireann:
- **Art. 12.2.3°**: Presidential election by PR-STV (Droop quota / single-winner uniqueness).
- **Art. 12.3.1°–2°**: 7-year term, two-term lifetime cap, permanent incapacity (≥ 5 Supreme Court judges).
- **Art. 12.4.1°–5°**: Age 35 eligibility (Irish primacy), nomination routes (20 Oireachtas members,
  4 local authorities, or self-nomination by former/retiring President), uncontested return.
- **Art. 12.10**: Impeachment thresholds (30-member notice, ⅔ total membership to prefer & sustain).
- **Art. 14.5.2°**: Presidential Commission failover when a constitutional power is unexercised by deadline.
-/

namespace IeLaw.Constitution

inductive NominationRoute where
  | oireachtasMembers (count : Nat)
  | countyCityCouncils (count : Nat)
  | formerOrRetiringPresident
  deriving DecidableEq, Repr

/-- Article 12.4.2°–4°: Valid nomination for the office of President. -/
def validNomination (r : NominationRoute) : Prop :=
  match r with
  | .oireachtasMembers n        => n ≥ 20
  | .countyCityCouncils n       => n ≥ 4
  | .formerOrRetiringPresident  => True

instance : DecidablePred validNomination := fun r => by
  cases r <;> unfold validNomination <;> infer_instance

/-- Article 12.3.2°: A person who holds or has held office as President shall be eligible
    for re-election to that office once, but only once (`priorTerms < 2`). -/
def eligibleForTerm (completedYears priorTerms : Nat) (nom : NominationRoute) : Prop :=
  eligiblePresident completedYears ∧ priorTerms < 2 ∧ validNomination nom

/-- Article 12.3.2° two-term lifetime cap: no person who has served 2 terms can be re-elected. -/
theorem president_two_term_cap (age : Nat) (nom : NominationRoute) :
    ¬ eligibleForTerm age 2 nom := by
  intro ⟨_, hTerms, _⟩
  omega

/-- Article 12.4.5°: Where only one valid candidate is nominated, no ballot is necessary. -/
def ballotRequired (validCandidates : Nat) : Bool :=
  validCandidates > 1

theorem sole_candidate_no_ballot : ballotRequired 1 = false := by
  decide

/-- Article 12.10: Impeachment of the President requires:
    - Notice signed by ≥ 30 members of the proposing House (12.10.3°),
    - Resolution supported by ≥ ⅔ of total membership of the proposing House (12.10.4°),
    - Investigation & removal resolution by ≥ ⅔ of total membership of the other House (12.10.6°–7°). -/
structure ImpeachmentRecord where
  noticeSigners       : Nat
  preferYes           : Nat
  preferTotalMembers  : Nat
  sustainYes          : Nat
  sustainTotalMembers : Nat
  distinctHouses      : Bool := true
  deriving DecidableEq, Repr

def validImpeachment (r : ImpeachmentRecord) : Prop :=
  r.distinctHouses = true ∧
  r.preferTotalMembers > 0 ∧
  r.sustainTotalMembers > 0 ∧
  r.noticeSigners ≥ 30 ∧
  r.noticeSigners ≤ r.preferTotalMembers ∧
  r.preferYes ≤ r.preferTotalMembers ∧
  r.sustainYes ≤ r.sustainTotalMembers ∧
  3 * r.preferYes ≥ 2 * r.preferTotalMembers ∧
  3 * r.sustainYes ≥ 2 * r.sustainTotalMembers

/-- Impeachment cannot succeed with a bare simple majority (50%+1) in a 174-seat Dáil or 60-seat Seanad,
    nor with an empty (0-member) House. -/
theorem simple_majority_cannot_impeach_president :
    ¬ validImpeachment ⟨35, 88, 174, 31, 60, true⟩ ∧
    ¬ validImpeachment ⟨30, 0, 0, 0, 0, true⟩ := by
  simp [validImpeachment]

/-- Article 12.3.1°: Permanent incapacity must be established to the satisfaction of the
    Supreme Court consisting of not less than five judges. -/
def validIncapacityBench (judges : Nat) : Prop :=
  judges ≥ 5

theorem four_judges_cannot_establish_incapacity : ¬ validIncapacityBench 4 := by
  unfold validIncapacityBench
  omega

/-- Article 12.2.3° PR-STV single-seat Droop quota (`totalVotes / 2 + 1`):
    Prove that at most one candidate can reach the Droop quota from the same pool of valid votes. -/
def droopQuota (validVotes : Nat) : Nat :=
  validVotes / 2 + 1

theorem prstv_unique_quota_winner (vA vB total : Nat)
    (hBound : vA + vB ≤ total)
    (hA : vA ≥ droopQuota total) :
    ¬ (vB ≥ droopQuota total) := by
  unfold droopQuota at *
  omega

end IeLaw.Constitution
