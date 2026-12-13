import IeLaw.Constitution.Oireachtas

/-!
# Dáil voting age, candidate age and quota

The age predicates isolate the age requirement. The other conditions for
registration, voting, nomination, and membership remain applicable.
-/

namespace IeLaw.Statutes.Elections

/-- The minimum voting age is eighteen.
    Electoral Act 1992, s. 8, sets the age for registration as a Dáil elector.
    Electoral Reform Act 2022, s. 84, provides for applicants who reach that age
    by polling day. Section 84(2) requires the registration authority to receive
    the application before the closing date.
    https://www.irishstatutebook.ie/eli/1992/act/23/section/8/enacted/en/html
    https://www.irishstatutebook.ie/eli/2022/act/30/section/84/enacted/en/html
    https://www.gov.ie/en/department-of-housing-local-government-and-heritage/collections/voting-and-elections-in-ireland/ -/
def MeetsVotingAge (ageOnPollingDay : Nat) : Prop :=
  18 ≤ ageOnPollingDay

/-- The minimum age for Dáil membership is twenty-one. The applicable day is
    polling day, or the general polling day where s. 58(b) applies.
    Electoral Act 1992, s. 41(b), as substituted by Electoral (Amendment) Act
    2001, s. 15. See also [Article 16.1.1° in the corpus](../Constitution/Corpus.lean).
    https://www.irishstatutebook.ie/eli/1992/act/23/section/41/enacted/en/html
    https://www.irishstatutebook.ie/eli/2001/act/38/section/15/enacted/en/html
    https://www.irishstatutebook.ie/eli/cons/en/html#article16_1_1 -/
def MeetsCandidateAge (ageOnPollingDay : Nat) : Prop :=
  21 ≤ ageOnPollingDay

/-- The age gap is exactly the ages from eighteen up to twenty-one. -/
theorem voting_age_without_candidate_age (age : Nat) :
    MeetsVotingAge age ∧ ¬ MeetsCandidateAge age ↔ 18 ≤ age ∧ age < 21 := by
  simp [MeetsVotingAge, MeetsCandidateAge, Nat.not_le]

/-- Electoral Act 1992, s. 120(1). Divide the number of valid ballot papers
    by one more than the vacancies to be filled, discard the remainder and add one.
    https://www.irishstatutebook.ie/eli/1992/act/23/section/120/enacted/en/html -/
def droopQuota (validVotes seats : Nat) : Nat :=
  validVotes / (seats + 1) + 1

/-- The quota is the smallest per-candidate total for which one more candidate
    than there are seats would require more than the valid votes. -/
theorem droop_quota_le_iff (validVotes seats perCandidate : Nat) :
    droopQuota validVotes seats ≤ perCandidate ↔
      validVotes < perCandidate * (seats + 1) := by
  unfold droopQuota
  rw [← Nat.div_lt_iff_lt_mul (by omega : 0 < seats + 1)]
  omega

private theorem quota_mul_count_le_sum (quota : Nat) (tallies : List Nat) :
    (tallies.filter (fun votes => decide (quota ≤ votes))).length * quota ≤ tallies.sum := by
  induction tallies with
  | nil => simp
  | cons votes tallies ih =>
    by_cases h : quota ≤ votes
    · simpa [List.filter_cons, h, Nat.add_mul, Nat.add_comm] using Nat.add_le_add ih h
    · simpa [List.filter_cons, h] using Nat.le_trans ih (Nat.le_add_left _ _)

/-- At most as many candidates as seats can reach the quota from a common pool of
    valid votes. The list supplies one tally per candidate from a count whose
    tallies spend at most that pool, including when some ballots are exhausted. -/
theorem at_most_seats_reach_quota (validVotes seats : Nat) (tallies : List Nat)
    (hValid : tallies.sum ≤ validVotes) :
    (tallies.filter (fun votes => decide (droopQuota validVotes seats ≤ votes))).length ≤ seats := by
  let quota := droopQuota validVotes seats
  let count := (tallies.filter (fun votes => decide (quota ≤ votes))).length
  change count ≤ seats
  have hCount : count * quota ≤ validVotes := Nat.le_trans (quota_mul_count_le_sum quota tallies) hValid
  apply Nat.le_of_not_gt
  intro hTooMany
  have hAffordable : (seats + 1) * quota ≤ validVotes :=
    Nat.le_trans (Nat.mul_le_mul_right quota (by omega : seats + 1 ≤ count)) hCount
  have hQuota : validVotes < quota * (seats + 1) :=
    (droop_quota_le_iff validVotes seats quota).mp (Nat.le_refl quota)
  rw [Nat.mul_comm] at hAffordable
  omega

/-- Link to Article 16.2.6° (`IeLaw.Constitution.validConstituencySizes`):
    in any constitutionally valid constituency (at least 3 seats), the Droop quota
    is strictly smaller than one-quarter of the valid votes plus one. -/
theorem valid_constituency_droop_quota_upper_bound (validVotes seats : Nat)
    (hConst : IeLaw.Constitution.validConstituencySizes [seats]) :
    droopQuota validVotes seats ≤ validVotes / 4 + 1 := by
  have hSeats : seats ≥ 3 := hConst seats (by simp)
  unfold droopQuota
  have hDiv : validVotes / (seats + 1) ≤ validVotes / 4 :=
    Nat.div_le_div_left (by omega) (by omega)
  omega

end IeLaw.Statutes.Elections
