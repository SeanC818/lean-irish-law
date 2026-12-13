import IeLaw.Constitution.Presidency
import IeLaw.Statutes.Elections

/-!
# Presidential Elections Act 1993: nominations and the count

Presidential Elections Act 1993 (No. 28 of 1993). The Law Reform Commission
has no revised version of this Act, so the text used is the Act as enacted on
the eISB, read with the eISB list of amendments updated to 7 December 2026
(Act No. 38 of 2026 and S.I. No. 637 of 2026).
https://www.irishstatutebook.ie/eli/1993/act/28/enacted/en/print.html
https://www.irishstatutebook.ie/eli/isbc/1993_28.html

That list shows no textual amendment to ss. 14 to 17, 27 or 50, which are
the sections modelled here. Section 20 was amended by the Electoral
(Amendment) Act 2006, s. 18(a), to change the time of the ruling on
nominations to 3 p.m., and s. 51(2) was amended by s. 18(b) of that Act. The
model uses neither the time of day nor s. 51(2).
https://www.irishstatutebook.ie/eli/2006/act/33/section/18/enacted/en/html

The rules are checked against Article 12 of the Constitution as modelled in
`IeLaw.Constitution.Presidency` and `IeLaw.Constitution.Bilingual`.
https://www.irishstatutebook.ie/eli/cons/en/html

Membership of a House at the time of signing, whether a body is a council
that may nominate under s. 16 as later local government legislation reads
it, and whether a paper is regular and valid on its face are facts supplied
by the caller.
-/

namespace IeLaw.Statutes.Constitutional.PresidentialElections1993

open IeLaw.Constitution

/-! ## Nomination by members of the Oireachtas, s. 15 -/

/-- A nomination paper under s. 15. `signers` lists the people who signed it
    and were, when they signed, members of one of the Houses of the
    Oireachtas (s. 15(1)(a)). Papers are given in the order the presidential
    returning officer received them, which s. 18 fixes by consecutive
    numbering. -/
structure MembersPaper where
  candidate : Nat
  signers : List Nat
  deriving DecidableEq, Repr

/-- Section 15(4). Where a member signs two or more papers nominating
    different persons, only the signature on the first paper received is
    regarded. A signature on the paper at position `i` is regarded unless the
    same member signed an earlier paper for a different person. -/
def signatureRegarded (papers : List MembersPaper) (i member : Nat) : Bool :=
  match papers[i]? with
  | none => false
  | some p =>
    p.signers.contains member &&
      !((papers.take i).any fun q => q.candidate != p.candidate && q.signers.contains member)

/-- The number of distinct members whose signatures on paper `i` are regarded. -/
def regardedSignatures (papers : List MembersPaper) (i : Nat) : Nat :=
  match papers[i]? with
  | none => 0
  | some p => (p.signers.eraseDups.filter (signatureRegarded papers i)).length

/-- Section 15(1)(a) and (b). The nomination is made by a single paper signed
    by not less than 20 members. -/
def nominatedByMembers (papers : List MembersPaper) (candidate : Nat) : Bool :=
  (List.range papers.length).any fun i =>
    match papers[i]? with
    | none => false
    | some p => p.candidate == candidate && decide (20 ≤ regardedSignatures papers i)

/-- A members' nomination rests on one paper for the candidate with at least
    20 regarded signatures. -/
theorem nominatedByMembers_spec (papers : List MembersPaper) (candidate : Nat)
    (h : nominatedByMembers papers candidate = true) :
    ∃ i p, papers[i]? = some p ∧ p.candidate = candidate ∧ 20 ≤ regardedSignatures papers i := by
  simp only [nominatedByMembers, List.any_eq_true] at h
  obtain ⟨i, _, hi⟩ := h
  cases hp : papers[i]? with
  | none => simp [hp] at hi
  | some p =>
    simp only [hp, Bool.and_eq_true, beq_iff_eq, decide_eq_true_eq] at hi
    exact ⟨i, p, hp, hi.1, hi.2⟩

/-- The Act's threshold for members is the Article 12.4.2°(i) threshold. -/
theorem members_threshold_matches_article (n : Nat) :
    20 ≤ n ↔ validNomination (.oireachtasMembers n) := by
  simp [validNomination]

/-- Article 12.4.3°. No person may subscribe to the nomination of more than
    one candidate. Under s. 15(4), any two regarded signatures of the same
    member are on papers for the same candidate. -/
theorem member_regarded_for_one_candidate (papers : List MembersPaper)
    (i k member : Nat) (p q : MembersPaper)
    (hp : papers[i]? = some p) (hq : papers[k]? = some q)
    (hi : signatureRegarded papers i member = true)
    (hk : signatureRegarded papers k member = true) :
    p.candidate = q.candidate := by
  simp only [signatureRegarded, hp, hq, Bool.and_eq_true, Bool.not_eq_true',
    List.any_eq_false] at hi hk
  have earlier : ∀ {a b : Nat} {x y : MembersPaper}, papers[a]? = some x → a < b →
      (∀ r ∈ papers.take b, ¬ ((r.candidate != y.candidate) = true ∧ r.signers.contains member = true)) →
      x.signers.contains member = true → x.candidate = y.candidate := by
    intro a b x y hx hab hall hmem
    have hin : x ∈ papers.take b :=
      List.mem_of_getElem? (i := a) (by rw [List.getElem?_take]; simp [hab, hx])
    have := hall x hin
    simp only [bne_iff_ne, ne_eq, hmem, and_true] at this
    exact Classical.byContradiction this
  rcases Nat.lt_trichotomy i k with h | h | h
  · exact earlier hp h hk.2 hi.1
  · subst h; rw [hp] at hq; cases hq; rfl
  · exact (earlier hq h hi.2 hk.1).symm

/-! ## Nomination by councils, s. 16 -/

/-- A council nomination paper under s. 16(3) that is regular and valid on
    its face. `resolutionDay` is the day the council passed the resolution
    to which the paper gives effect. -/
structure CouncilPaper where
  council : Nat
  candidate : Nat
  resolutionDay : Nat
  deriving DecidableEq, Repr

/-- Section 16(7). Where one council's papers nominate different persons,
    papers on resolutions passed on the same day are invalid, as are papers
    on resolutions of a later day, and only the paper on the earliest
    resolution is regarded. A council's paper for `candidate` is therefore
    regarded when every paper of that council for anyone else rests on a
    resolution passed on a strictly later day. -/
def councilRegardedFor (papers : List CouncilPaper) (council candidate : Nat) : Bool :=
  papers.any fun p =>
    p.council == council && p.candidate == candidate &&
      papers.all fun q =>
        q.council != council || q.candidate == candidate || decide (p.resolutionDay < q.resolutionDay)

/-- Article 12.4.3°. No Council may subscribe to the nomination of more than
    one candidate. Under s. 16(7), a council's papers are regarded for at
    most one candidate. -/
theorem council_regarded_for_one_candidate (papers : List CouncilPaper)
    (council c d : Nat)
    (hc : councilRegardedFor papers council c = true)
    (hd : councilRegardedFor papers council d = true) : c = d := by
  simp only [councilRegardedFor, List.any_eq_true, List.all_eq_true, Bool.and_eq_true,
    Bool.or_eq_true, beq_iff_eq, bne_iff_ne, ne_eq, decide_eq_true_eq] at hc hd
  obtain ⟨p, hpMem, ⟨hpCouncil, hpCand⟩, hpAll⟩ := hc
  obtain ⟨q, hqMem, ⟨hqCouncil, hqCand⟩, hqAll⟩ := hd
  apply Classical.byContradiction
  intro hne
  have h1 := hpAll q hqMem
  have h2 := hqAll p hpMem
  rcases h1 with (h1 | h1) | h1
  · exact h1 hqCouncil
  · exact hne (hqCand ▸ h1).symm
  · rcases h2 with (h2 | h2) | h2
    · exact h2 hpCouncil
    · exact hne (hpCand ▸ h2)
    · omega

/-- Section 16(8). Four valid papers from four different councils for the
    same person are needed. -/
def councilsRegarded (papers : List CouncilPaper) (candidate : Nat) : Nat :=
  ((papers.map (·.council)).eraseDups.filter fun k => councilRegardedFor papers k candidate).length

/-- Section 16(8). -/
def nominatedByCouncils (papers : List CouncilPaper) (candidate : Nat) : Bool :=
  decide (4 ≤ councilsRegarded papers candidate)

/-- The Act's threshold for councils is the Article 12.4.2°(ii) threshold. -/
theorem councils_threshold_matches_article (n : Nat) :
    4 ≤ n ↔ validNomination (.countyCityCouncils n) := by
  simp [validNomination]

/-- Two councils resolving on the same day for different people both lose
    their papers, while a council that resolved first keeps its paper. -/
theorem same_day_resolutions_cancel :
    let papers : List CouncilPaper := [⟨1, 10, 5⟩, ⟨1, 11, 5⟩, ⟨2, 10, 5⟩, ⟨2, 11, 6⟩]
    councilRegardedFor papers 1 10 = false ∧ councilRegardedFor papers 1 11 = false ∧
    councilRegardedFor papers 2 10 = true ∧ councilRegardedFor papers 2 11 = false := by
  decide

/-! ## Former or retiring President, re-election and eligibility -/

/-- Section 14(5). A paper nominating a person who has been re-elected once
    is invalid. Being elected a second time is being re-elected once. -/
def reElectedOnce (timesElected : Nat) : Bool := decide (2 ≤ timesElected)

/-- Link to Article 12.3.2°. The Act's bar on a twice-elected person is the
    Article's cap on terms, with each term counted as one election. -/
theorem reelection_bar_matches_article (timesElected : Nat) :
    reElectedOnce timesElected = false ↔ timesElected < 2 := by
  simp [reElectedOnce]

/-- A person whose nomination is examined at the ruling on nominations.
    `ownPaper` records a paper under s. 17(1) signed by the person.
    `completedYears` is the person's age in completed years. Section 27(1)
    makes the person's eligibility for election open at the ruling, and the
    Act leaves eligibility to the Constitution. -/
structure Person where
  id : Nat
  citizen : Bool
  completedYears : Nat
  timesElected : Nat
  formerOrRetiringPresident : Bool
  ownPaper : Bool
  deriving DecidableEq, Repr

/-- Article 12.4.1° eligibility by age is decidable. -/
instance : DecidablePred eligiblePresident := fun n =>
  inferInstanceAs (Decidable (n ≥ 35))

/-- Sections 15 to 17. The routes by which a person is nominated. -/
def nominatedOnPapers (m : List MembersPaper) (c : List CouncilPaper) (x : Person) : Bool :=
  nominatedByMembers m x.id || nominatedByCouncils c x.id ||
    (x.formerOrRetiringPresident && x.ownPaper)

/-- Sections 14(5), 20(1)(c) and (f) and 27(1). The person stands nominated
    when a route applies, the s. 14(5) bar does not, and the person is
    eligible for election. Eligibility means a citizen with 35 completed
    years, the reading of Article 12.4.1° in `Bilingual`. -/
def standsNominated (m : List MembersPaper) (c : List CouncilPaper) (x : Person) : Bool :=
  nominatedOnPapers m c x && !reElectedOnce x.timesElected && x.citizen &&
    decide (eligiblePresident x.completedYears)

/-- Link to Article 12.3.2° and 12.4. Anyone who stands nominated under the
    Act is a citizen with a nomination route that the Article accepts, is
    eligible for a further term under the two-term cap, and has reached 35. -/
theorem stands_nominated_meets_article_12 (m : List MembersPaper) (c : List CouncilPaper)
    (x : Person) (h : standsNominated m c x = true) :
    x.citizen = true ∧ 35 ≤ x.completedYears ∧
      ∃ r : NominationRoute, eligibleForTerm x.completedYears x.timesElected r := by
  simp only [standsNominated, nominatedOnPapers, Bool.and_eq_true, Bool.or_eq_true,
    Bool.not_eq_true', decide_eq_true_eq] at h
  obtain ⟨⟨⟨hRoute, hBar⟩, hCit⟩, hAge⟩ := h
  have hTerms : x.timesElected < 2 := (reelection_bar_matches_article _).mp hBar
  refine ⟨hCit, (art12_4_1_primacy_requires_35 _).mp hAge, ?_⟩
  rcases hRoute with (hMem | hCouncil) | hSelf
  · obtain ⟨i, p, _, _, hCount⟩ := nominatedByMembers_spec m x.id hMem
    exact ⟨.oireachtasMembers (regardedSignatures m i), hAge, hTerms,
      (members_threshold_matches_article _).mp hCount⟩
  · refine ⟨.countyCityCouncils (councilsRegarded c x.id), hAge, hTerms, ?_⟩
    simp only [nominatedByCouncils, decide_eq_true_eq] at hCouncil
    exact (councils_threshold_matches_article _).mp hCouncil
  · exact ⟨.formerOrRetiringPresident, hAge, hTerms, trivial⟩

/-- Article 12.4.1° in the Irish text, which prevails, needs 35 completed
    years. A person aged 34 does not stand nominated whatever the papers. -/
theorem aged_34_never_stands (m : List MembersPaper) (c : List CouncilPaper) (x : Person)
    (hAge : x.completedYears = 34) : standsNominated m c x = false := by
  have : ¬ eligiblePresident x.completedYears := by
    rw [hAge]; exact art12_4_1_irish_excludes_34
  simp [standsNominated, this]

/-- A former President who has been elected once may nominate themself. One
    who has been elected twice cannot stand, even on 20 members' signatures. -/
theorem second_reelection_barred :
    let papers : List MembersPaper := [⟨7, List.range 20⟩]
    let once : Person := ⟨7, true, 70, 1, true, true⟩
    let twice : Person := ⟨7, true, 70, 2, true, true⟩
    standsNominated [] [] once = true ∧ standsNominated papers [] twice = false := by
  decide

/-! ## The count, ss. 50 and 51 -/

/-- Section 50(2). Divide the valid ballot papers by 2, disregard any
    fraction and add one. -/
def quota (validBallots : Nat) : Nat := validBallots / 2 + 1

/-- Link to Article 12.2.3°. The Act's quota is the single-seat case of the
    Droop quota in `Presidency` and in the Electoral Act 1992, s. 120(1). -/
theorem quota_matches_models (v : Nat) :
    quota v = droopQuota v ∧ quota v = Statutes.Elections.droopQuota v 1 := by
  simp [quota, droopQuota, Statutes.Elections.droopQuota]

/-- Section 50(3). At most one candidate can reach the quota at any count,
    because the tallies at a count never exceed the valid ballot papers. -/
theorem at_most_one_reaches_quota (validBallots : Nat) (tallies : List Nat)
    (h : tallies.sum ≤ validBallots) :
    (tallies.filter fun v => decide (quota validBallots ≤ v)).length ≤ 1 := by
  have := Statutes.Elections.at_most_seats_reach_quota validBallots 1 tallies h
  unfold quota
  exact this

/-- Section 50(4). A continuing candidate is deemed elected if that
    candidate's votes exceed the total for all the other continuing
    candidates. With `continuing` the total for every continuing candidate,
    including this one, the test is `votes > continuing - votes`. -/
def exceedsOthers (votes continuing : Nat) : Bool :=
  decide (continuing - votes < votes)

/-- The s. 50(4) test is the quota test applied to the votes still with
    continuing candidates, rather than to the valid ballot papers. -/
theorem exceeds_others_iff_quota_of_continuing (votes continuing : Nat)
    (h : votes ≤ continuing) :
    exceedsOthers votes continuing = true ↔ quota continuing ≤ votes := by
  simp [exceedsOthers, quota]
  omega

/-- At most one continuing candidate can pass the s. 50(4) test at a count. -/
theorem at_most_one_exceeds_others (tallies : List Nat) :
    (tallies.filter fun v => decide (quota tallies.sum ≤ v)).length ≤ 1 :=
  at_most_one_reaches_quota tallies.sum tallies (Nat.le_refl _)

/-- Section 50(4) can elect a candidate below the quota. Of 100 valid
    ballot papers, if 30 have become non-transferable and the two continuing
    candidates hold 40 and 30, the first is elected with 40 votes against a
    quota of 51. These are illustrative figures. -/
theorem elected_below_quota_after_exhaustion :
    quota 100 = 51 ∧ exceedsOthers 40 70 = true ∧ 40 < quota 100 := by
  decide

end IeLaw.Statutes.Constitutional.PresidentialElections1993
