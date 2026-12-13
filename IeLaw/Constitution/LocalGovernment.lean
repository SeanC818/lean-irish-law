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
- Art. 28A.4: "Every citizen who has the right to vote at an election for members of Dáil
  Éireann and such other persons as may be determined by law shall have the right to vote" at
  elections for those local authorities that law designates. The constitutional guarantee covers
  citizens with a Dáil vote only. Some Dáil electors are not citizens (British citizens under s.8(2)
  of the Electoral Act 1992, https://www.irishstatutebook.ie/eli/1992/act/23/section/8/enacted/en/html),
  and their local vote, if any, comes from law, not from Art. 28A.4.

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

/-- Gregorian leap year. -/
def isLeapYear (y : Nat) : Bool :=
  y % 4 == 0 && (y % 100 != 0 || y % 400 == 0)

/-- Days in calendar year `y`: 366 in a leap year, otherwise 365. -/
def daysInYear (y : Nat) : Nat :=
  if isLeapYear y then 366 else 365

/-- Day-level reading of the calendar-year rule. A date is a calendar year plus a day of that year
    (1 to 365, or 366 in a leap year). Validity is a separate check, `CalDate.valid`. -/
structure CalDate where
  year : Nat
  dayOfYear : Nat
  deriving DecidableEq, Repr

/-- A real date: the day number is between 1 and the number of days in that year. -/
def CalDate.valid (d : CalDate) : Prop :=
  1 ≤ d.dayOfYear ∧ d.dayOfYear ≤ daysInYear d.year

instance (d : CalDate) : Decidable d.valid :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- The last day of calendar year `y` (day 365, or day 366 in a leap year). -/
def lastDayOf (y : Nat) : CalDate := ⟨y, daysInYear y⟩

/-- `a` is strictly earlier than `b`. -/
def CalDate.before (a b : CalDate) : Prop :=
  a.year < b.year ∨ (a.year = b.year ∧ a.dayOfYear < b.dayOfYear)

/-- Art. 28A.3 at day level: only the year of the next election matters. The predicate itself
    does not check that the dates are real or in order; the theorems below assume that
    explicitly where it matters. -/
def electionDateInTime (last next : CalDate) : Prop :=
  electionInTime last.year next.year

instance (a b : CalDate) : Decidable (electionDateInTime a b) :=
  inferInstanceAs (Decidable (electionInTime a.year b.year))

theorem lastDayOf_valid (y : Nat) : (lastDayOf y).valid := by
  unfold lastDayOf CalDate.valid daysInYear
  constructor <;> split <;> simp

/-- The cliff in Art. 28A.3. Because the deadline is "the end of the fifth year after the year"
    of the last election, an election on the first day of year `y` permits the next one as late as
    the last day of year `y + 5` (day 365, or day 366 if `y + 5` is a leap year), which is almost
    six years later. Moving the second date to the first day of year `y + 6` makes it late,
    however early in year `y` the first election was. All three dates are real dates in order. -/
theorem art28A_3_almost_six_years (y : Nat) :
    (⟨y, 1⟩ : CalDate).valid ∧ (lastDayOf (y + 5)).valid ∧ (⟨y + 6, 1⟩ : CalDate).valid ∧
    CalDate.before ⟨y, 1⟩ (lastDayOf (y + 5)) ∧
    CalDate.before (lastDayOf (y + 5)) ⟨y + 6, 1⟩ ∧
    electionDateInTime ⟨y, 1⟩ (lastDayOf (y + 5)) ∧
    ¬ electionDateInTime ⟨y, 1⟩ ⟨y + 6, 1⟩ := by
  refine ⟨?_, lastDayOf_valid _, ?_, ?_, ?_, ?_, ?_⟩ <;>
    simp only [CalDate.valid, CalDate.before, lastDayOf, daysInYear, electionDateInTime,
      electionInTime, electionDeadlineYear] <;>
    (try split) <;> omega

/-- Worked example with a leap deadline year: if the last election was in 2019, the deadline year
    is 2024, a leap year, so day 366 of 2024 (31 December) is a real date and still in time. Day
    366 of a common year is not a real date. The years are illustrative inputs. -/
theorem art28A_3_leap_deadline_year_example :
    (⟨2024, 366⟩ : CalDate).valid ∧ electionDateInTime ⟨2019, 1⟩ ⟨2024, 366⟩ ∧
    ¬ (⟨2023, 366⟩ : CalDate).valid := by
  decide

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

/-- Art. 28A.4: who has a right to vote at an election to authority `a`, given the law's choices.
    The constitutional branch needs both citizenship and a Dáil vote. Everyone else with a local
    vote has it only because law says so (`extraVoters`). -/
def hasLocalVote {Authority Person : Type} (L : LocalFranchiseLaw Authority Person)
    (citizen dailVoter : Person → Prop) (a : Authority) (p : Person) : Prop :=
  L.designated a ∧ ((citizen p ∧ dailVoter p) ∨ L.extraVoters a p)

/-- Art. 28A.4: no law can take away the local vote of a citizen who has a Dáil vote at a
    designated authority, whatever extra voters it adds or omits. -/
theorem art28A_4_citizen_dail_voter_has_local_vote {Authority Person : Type}
    (L : LocalFranchiseLaw Authority Person) (citizen dailVoter : Person → Prop)
    (a : Authority) (p : Person) (hDes : L.designated a) (hCit : citizen p)
    (hDail : dailVoter p) :
    hasLocalVote L citizen dailVoter a p :=
  ⟨hDes, Or.inl ⟨hCit, hDail⟩⟩

/-- Art. 28A.4 gives a Dáil elector who is not a citizen (for example a British citizen registered
    under s.8(2) of the Electoral Act 1992) no constitutional local vote: a law that names no extra
    voters leaves them without one, even at a designated authority. -/
theorem art28A_4_noncitizen_dail_voter_not_guaranteed {Authority Person : Type}
    (designated : Authority → Prop) (citizen dailVoter : Person → Prop)
    (a : Authority) (p : Person) (hNotCit : ¬ citizen p) :
    ¬ hasLocalVote ⟨designated, fun _ _ => False⟩ citizen dailVoter a p := by
  intro ⟨_, h⟩
  rcases h with ⟨hc, _⟩ | h
  · exact hNotCit hc
  · exact h

/-- Art. 28A.4 does not limit the local franchise to citizen Dáil voters: for any other person
    there is a law that gives them a local vote at a designated authority. -/
theorem art28A_4_franchise_extensible {Authority Person : Type}
    (citizen dailVoter : Person → Prop) (a : Authority) (p : Person) :
    ∃ L : LocalFranchiseLaw Authority Person, hasLocalVote L citizen dailVoter a p :=
  ⟨⟨fun _ => True, fun _ _ => True⟩, trivial, Or.inr trivial⟩

end IeLaw.Constitution.LocalGovernment
