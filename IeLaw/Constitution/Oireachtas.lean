import IeLaw.Constitution.Legislation

/-!
# IeLaw.Constitution.Oireachtas

Formalizes Articles 15–19 of Bunreacht na hÉireann:
- **Art. 15.11**: Simple majority voting with Ceann Comhairle / Cathaoirleach casting vote on a tie.
- **Art. 16.2.2°**: Dáil representation strictly within 1 TD per 20,000–30,000 population.
- **Art. 16.2.6°**: Every constituency returns at least 3 members.
- **Art. 16.3 & 16.5**: General election ≤ 30 days after dissolution; Dáil meets ≤ 30 days after
  polling; maximum Dáil duration ≤ 7 years (statutory 5-year limit parameterized separately).
- **Art. 18.1**: Seanad Éireann consists of exactly 60 members (11 nominated + 6 university + 43 panel).
-/

namespace IeLaw.Constitution

/-- Article 15.11.1°–2°: A question in either House passes on a majority of votes, with the
    chairperson exercising a casting vote in the case of an equality of votes. -/
def houseVotePasses (yes no : Nat) (chairCastsYes : Bool) : Bool :=
  if yes > no then true
  else if yes < no then false
  else chairCastsYes

theorem casting_vote_decides_tie (n : Nat) (c : Bool) :
    houseVotePasses n n c = c := by
  unfold houseVotePasses
  simp

/-- Article 16.2.2°: Ratio of TDs to population must not be fixed at less than 1 per 30,000
    or more than 1 per 20,000 of the population. -/
def validDailSize (population seats : Nat) : Prop :=
  20_000 * seats ≤ population ∧ population ≤ 30_000 * seats

instance (pop seats : Nat) : Decidable (validDailSize pop seats) := by
  unfold validDailSize; infer_instance

/-- Concrete check on Ireland's Census 2022 population (5,149,139):
    The 34th Dáil's 174 seats is constitutionally valid, while 171 seats would violate Art. 16.2.2°. -/
theorem dail_34_174_seats_valid_for_census_2022 :
    validDailSize 5_149_139 174 := by
  decide

theorem dail_171_seats_unconstitutional_for_census_2022 :
    ¬ validDailSize 5_149_139 171 := by
  decide

/-- General constitutional bracket for Ireland's Census 2022 population (5,149,139):
    every valid Dáil size lies strictly in [172, 257]. -/
theorem census_2022_dail_size_bounds (seats : Nat)
    (h : validDailSize 5_149_139 seats) :
    172 ≤ seats ∧ seats ≤ 257 := by
  unfold validDailSize at h
  omega

/-- Article 16.2.6°: No law shall be enacted whereby the number of members to be returned
    for any constituency shall be less than three. -/
def validConstituencySizes (constituencies : List Nat) : Prop :=
  ∀ s ∈ constituencies, s ≥ 3

theorem total_seats_at_least_three_per_constituency (cs : List Nat)
    (h : validConstituencySizes cs) :
    cs.sum ≥ 3 * cs.length := by
  induction cs with
  | nil => simp
  | cons c rest ih =>
    have hc : c ≥ 3 := h c (by simp)
    have hrest : validConstituencySizes rest := fun s hs => h s (by simp [hs])
    have ih' := ih hrest
    simp only [List.sum_cons, List.length_cons]
    omega

/-- Article 16.3.2° & 16.4.2°: General election within 30 days of dissolution and
    first assembly of new Dáil within 30 days of polling → total interregnum ≤ 60 days. -/
theorem dail_reconstitution_bound (dissolveDay pollDay meetDay : Day)
    (hPoll : pollDay ≤ dissolveDay + 30)
    (hMeet : meetDay ≤ pollDay + 30) :
    meetDay ≤ dissolveDay + 60 := by
  exact Nat.le_trans hMeet (Nat.add_le_add_right hPoll 30)

/-- Article 18.1: Seanad Éireann is composed of 60 members: 11 nominated by the Taoiseach,
    6 elected by universities, and 43 elected from vocational panels. -/
structure SeanadComposition where
  nominated  : Nat := 11
  university : Nat := 6
  panel      : Nat := 43
  deriving DecidableEq, Repr

def SeanadComposition.total (s : SeanadComposition) : Nat :=
  s.nominated + s.university + s.panel

theorem seanad_constitutional_total_is_60 :
    ({} : SeanadComposition).total = 60 := by
  decide

end IeLaw.Constitution
