import IeLaw.Constitution.Legislation

/-!
# IeLaw.Constitution.LocalGovernment

Article 28A of Bunreacht na hÉireann (local government).

Source: the official text on eISB, https://www.irishstatutebook.ie/eli/cons/en/html
(English) and https://www.irishstatutebook.ie/eli/cons/ga/html (Irish). Both pages were
fetched in this session and match byte for byte the copies hashed in `Corpus.lean`.

- Art. 28A.3: elections "not later than the end of the fifth year after the year in which they
  were last held". Irish: "tráth nach déanaí ná deireadh an cúigiú bliain tar éis na bliana ina
  ndearnadh go deireanach iad". The deadline is counted in calendar years, not in days.
- Art. 28A.4: every citizen with a Dáil vote, and such other persons as law determines, has a vote
  at elections for those local authorities that law designates.

Which local authorities exist, and which of them carry the 28A.4 franchise, is left to law
(Art. 28A.2 and 28A.4). Those choices are parameters here, not invented facts.
-/

namespace IeLaw.Constitution.LocalGovernment

/-- Art. 28A.3: the last calendar year in which the next local election may be held. -/
def electionDeadlineYear (lastHeldYear : Nat) : Nat :=
  lastHeldYear + 5

/-- Art. 28A.3: an election held in calendar year `nextYear` is in time. -/
def electionInTime (lastHeldYear nextYear : Nat) : Prop :=
  nextYear ≤ electionDeadlineYear lastHeldYear

instance (a b : Nat) : Decidable (electionInTime a b) :=
  inferInstanceAs (Decidable (b ≤ a + 5))

/-- The boundary of Art. 28A.3: an election in the fifth calendar year after the last one is in
    time, and one in the sixth is not. -/
theorem art28A_3_fifth_year_boundary (y : Nat) :
    electionInTime y (y + 5) ∧ ¬ electionInTime y (y + 6) := by
  unfold electionInTime electionDeadlineYear
  omega

/-- Day-level reading of the calendar-year rule. A date is a calendar year plus a day of that year
    (1 to 365, or 366 in a leap year). -/
structure CalDate where
  year : Nat
  dayOfYear : Nat
  deriving DecidableEq, Repr

/-- Art. 28A.3 at day level: only the year of the next election matters. -/
def electionDateInTime (last next : CalDate) : Prop :=
  electionInTime last.year next.year

/-- The cliff in Art. 28A.3. Because the deadline is "the end of the fifth year after the year"
    of the last election, an election on the first day of year `y` permits the next one as late as
    the last day of year `y + 5`, which is almost six years later. Moving the second date one day
    into year `y + 6` makes it late, however early in year `y` the first election was. -/
theorem art28A_3_almost_six_years (y : Nat) :
    electionDateInTime ⟨y, 1⟩ ⟨y + 5, 365⟩ ∧ ¬ electionDateInTime ⟨y, 1⟩ ⟨y + 6, 1⟩ := by
  unfold electionDateInTime electionInTime electionDeadlineYear
  simp only
  omega

/-- The rule does not depend on the day of the last election at all. -/
theorem art28A_3_day_of_last_election_irrelevant (y d₁ d₂ : Nat) (next : CalDate) :
    electionDateInTime ⟨y, d₁⟩ next ↔ electionDateInTime ⟨y, d₂⟩ next :=
  Iff.rfl

/-- Art. 28A.4: the franchise, parameterised by what law determines. -/
structure LocalFranchiseLaw (Authority Person : Type) where
  /-- The local authorities law designates for the purposes of 28A.4. -/
  designated : Authority → Prop
  /-- The other persons law gives a local vote to (for example non-citizen residents). -/
  extraVoters : Authority → Person → Prop

/-- Art. 28A.4: who has a constitutional right to vote at an election to authority `a`. -/
def hasLocalVote {Authority Person : Type} (L : LocalFranchiseLaw Authority Person)
    (dailVoter : Person → Prop) (a : Authority) (p : Person) : Prop :=
  L.designated a ∧ (dailVoter p ∨ L.extraVoters a p)

/-- Art. 28A.4: no law can take away the local vote of a Dáil voter at a designated authority,
    whatever extra voters it adds or omits. -/
theorem art28A_4_dail_voter_has_local_vote {Authority Person : Type}
    (L : LocalFranchiseLaw Authority Person) (dailVoter : Person → Prop)
    (a : Authority) (p : Person) (hDes : L.designated a) (hDail : dailVoter p) :
    hasLocalVote L dailVoter a p :=
  ⟨hDes, Or.inl hDail⟩

/-- Art. 28A.4 does not limit the local franchise to Dáil voters: for any non-Dáil voter there is
    a law that gives them a local vote at a designated authority. -/
theorem art28A_4_franchise_extensible {Authority Person : Type}
    (dailVoter : Person → Prop) (a : Authority) (p : Person) :
    ∃ L : LocalFranchiseLaw Authority Person, hasLocalVote L dailVoter a p :=
  ⟨⟨fun _ => True, fun _ _ => True⟩, trivial, Or.inr trivial⟩

end IeLaw.Constitution.LocalGovernment
