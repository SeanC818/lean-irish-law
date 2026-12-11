/-!
# IeLaw.Constitution.Referendum

Exact formalization of Article 47 of Bunreacht na hÉireann:
- **Article 47.1**: Constitutional amendment proposal is approved iff a majority of votes
  cast are in favour (`inFavour > against`).
- **Article 47.2**: Ordinary Bill referred under Article 27 is vetoed iff a majority of
  votes cast are against **and** those against-votes are at least 33⅓% of the registered
  electorate (`against > inFavour ∧ 3 * against ≥ register`). Otherwise it is deemed approved.
-/

namespace IeLaw.Constitution

structure ReferendumTally where
  inFavour : Nat
  against  : Nat
  register : Nat
  deriving DecidableEq, Repr

/-- Article 47.1: Approval of a Constitutional Amendment proposal. -/
def amendmentApproved (t : ReferendumTally) : Prop :=
  t.inFavour > t.against

instance : DecidablePred amendmentApproved := fun t =>
  inferInstanceAs (Decidable (t.inFavour > t.against))

/-- Article 47.2.1°: Veto of an ordinary Bill referred under Article 27. -/
def ordinaryBillVetoed (t : ReferendumTally) : Prop :=
  t.against > t.inFavour ∧ 3 * t.against ≥ t.register

instance : DecidablePred ordinaryBillVetoed := fun t =>
  inferInstanceAs (Decidable (t.against > t.inFavour ∧ 3 * t.against ≥ t.register))

/-- Article 47.2.2°: An ordinary Bill is deemed approved unless vetoed under 47.2.1°. -/
def ordinaryBillApproved (t : ReferendumTally) : Prop :=
  ¬ ordinaryBillVetoed t

instance : DecidablePred ordinaryBillApproved := fun t =>
  inferInstanceAs (Decidable (¬ ordinaryBillVetoed t))

/-- A tie rejects a constitutional amendment under Article 47.1. -/
theorem amendment_tie_fails (n reg : Nat) :
    ¬ amendmentApproved ⟨n, n, reg⟩ := by
  simp [amendmentApproved]

/-- A tie approves an ordinary Bill under Article 47.2.2°. -/
theorem ordinary_tie_approves (n reg : Nat) :
    ordinaryBillApproved ⟨n, n, reg⟩ := by
  simp [ordinaryBillApproved, ordinaryBillVetoed]

/-- If total turnout is strictly below one-third of the register, no ordinary Bill
    can ever be vetoed under Article 47.2.1°, even if 100% of voters vote No. -/
theorem low_turnout_cannot_veto (t : ReferendumTally)
    (hLow : 3 * (t.inFavour + t.against) < t.register) :
    ordinaryBillApproved t := by
  unfold ordinaryBillApproved ordinaryBillVetoed
  omega

/-- Counterintuitive asymmetry of Article 47: a majority No vote can still legally
    approve an ordinary Bill if the No votes fall short of one-third of the register. -/
theorem majority_no_can_still_approve_ordinary_bill :
    ∃ t : ReferendumTally, t.against > t.inFavour ∧ ordinaryBillApproved t := by
  refine ⟨⟨100_000, 900_000, 3_000_000⟩, ?_, ?_⟩ <;> decide

/-- Conversely, the same tally rejects a constitutional amendment under Article 47.1. -/
theorem same_tally_rejects_amendment :
    ¬ amendmentApproved ⟨100_000, 900_000, 3_000_000⟩ := by
  decide

end IeLaw.Constitution
