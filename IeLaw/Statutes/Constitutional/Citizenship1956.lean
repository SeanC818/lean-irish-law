import IeLaw.Constitution.Nation

/-!
# Irish Nationality and Citizenship Act 1956: birth, descent and naturalisation

Irish Nationality and Citizenship Act 1956 (No. 26 of 1956), as revised by the
Law Reform Commission, updated to 12 June 2026 and stated to be up to date
with all changes known to be in force as of 7 December 2026.
https://revisedacts.lawreform.ie/eli/1956/act/26/revised/en/html

The sections used here are:

* s. 6(1) and (6), entitlement by birth in the island of Ireland and the
  exclusion of some children of people with diplomatic status, as
  substituted and inserted by the Irish Nationality and Citizenship Act 2004,
  ss. 3 and 4, from 1 January 2005 (S.I. No. 873 of 2004).
* s. 6A, the parent residence condition, and s. 6B, which says what
  residence is reckonable for it, both inserted by the 2004 Act, s. 4.
* s. 7, citizenship by descent, as substituted by the Irish Nationality and
  Citizenship Act 2001 and amended in 2017 and 2023.
* s. 27, the foreign births register.
* ss. 15 and 15C, naturalisation conditions and the counting of absences in
  the year of continuous residence, s. 15C as inserted by the Courts and
  Civil Law (Miscellaneous Provisions) Act 2023, s. 8, from 31 July 2023.
* s. 16, the Minister's power to dispense with the conditions.

The link is to Article 9 of the Constitution, including Article 9.2 as
inserted by the Twenty-seventh Amendment, as modelled in
`IeLaw.Constitution.Nation`.
https://www.irishstatutebook.ie/eli/cons/en/html

The model leaves to the caller every fact that turns on other law or on
judgment: a parent's status, whether a parent has diplomatic status under
the Immigration Act 2004, s. 2(1) or (1A), how many days of a parent's
residence are reckonable under s. 6B, how many days of an applicant's
residence are reckonable under s. 16A, good character, intention to reside,
and which absences the Minister accepts as necessitated by exceptional
circumstances. Where the Act speaks of years of residence, the number of
days in that many years is a parameter, because the Act does not convert
aggregated periods to days.
-/

namespace IeLaw.Statutes.Constitutional.Citizenship1956

open IeLaw.Constitution.Nation
open Std.Time

/-- Commencement of the Irish Nationality and Citizenship Act 2004 on
    1 January 2005, by S.I. No. 873 of 2004, as recorded in the revised
    Act's annotations to ss. 6 and 6A. -/
def commencement2004 : PlainDate := ⟨2005, 1, 1, by decide⟩

/-- A person born on `born` was born on or after `d`. -/
def onOrAfter (born d : PlainDate) : Bool := compare born d != .lt

/-! ## Birth in the island of Ireland, ss. 6, 6A and 6B -/

/-- A parent of the person whose citizenship is in question.

    For a parent alive at the birth, the status fields describe the parent at
    the time of the birth. For a parent who died before the birth, they
    describe the parent immediately before death, which is the time that
    s. 6A(2)(b)(ii) and (iii), (c)(ii) and (iii) and (d)(ii) and (iii) use.

    * `irishCitizen` and `entitledToBeIrish`: an Irish citizen, or entitled
      to be one.
    * `britishOrNIUnrestricted`: a British citizen, or entitled to reside in
      Northern Ireland without restriction on the period of residence
      (s. 6A(2)(c)).
    * `stateUnrestricted`: entitled to reside in the State without
      restriction on the period of residence (s. 6A(2)(d)).
    * `diplomatic`: a person referred to in s. 2(1) or (1A) of the
      Immigration Act 2004 at the time of the birth (ss. 6(6)(b) and
      6A(2)(e)(ii)).
    * `reckonableResidenceDays`: days of residence in the island of Ireland
      in the 4 years immediately before the birth that are reckonable under
      s. 6B, including any period from a parent's death to the birth that
      s. 6B(1) makes reckonable.
    * `bornInIsland` and `abroadInPublicService`: used for descent under s. 7. -/
structure Parent where
  deceasedBeforeBirth : Bool
  irishCitizen : Bool
  entitledToBeIrish : Bool
  britishOrNIUnrestricted : Bool
  stateUnrestricted : Bool
  diplomatic : Bool
  reckonableResidenceDays : Nat
  bornInIsland : Bool
  abroadInPublicService : Bool
  deriving DecidableEq, Repr

/-- A parent with none of the statuses or facts above. -/
def Parent.none : Parent := ⟨false, false, false, false, false, false, 0, false, false⟩

/-- Any of the four statuses listed in s. 6(6)(a) and s. 6A(2)(e)(i). -/
def Parent.listedStatus (p : Parent) : Bool :=
  p.irishCitizen || p.entitledToBeIrish || p.britishOrNIUnrestricted || p.stateUnrestricted

/-- Section 6(6). For a birth on or after 1 January 2005, "person" in s. 6
    excludes someone neither of whose parents had a listed status at the
    time of the birth and at least one of whose parents then had diplomatic
    status. Section 6(6) speaks only of the time of the birth, so only parents
    alive at the birth are read as having a status then. -/
def excludedBy6_6 (born : PlainDate) (parents : List Parent) : Bool :=
  onOrAfter born commencement2004 &&
    !(parents.any fun p => !p.deceasedBeforeBirth && p.listedStatus) &&
    parents.any fun p => !p.deceasedBeforeBirth && p.diplomatic

/-- Section 6A(2)(b), (c) and (d). Some parent was an Irish citizen or
    entitled to be one, was British or entitled to reside in Northern Ireland
    without restriction, or was entitled to reside in the State without
    restriction, at the birth or, if dead by then, immediately before death. -/
def exemptFrom6A (parents : List Parent) : Bool :=
  parents.any Parent.listedStatus

/-- Section 6A(1) and (2). The residence condition applies to a birth on or
    after 1 January 2005 that no exemption in s. 6A(2)(b) to (e) covers. The
    s. 6A(2)(e) class is the class s. 6(6) removes from s. 6 altogether. -/
def residenceConditionApplies (born : PlainDate) (parents : List Parent) : Bool :=
  onOrAfter born commencement2004 && !exemptFrom6A parents && !excludedBy6_6 born parents

/-- Section 6A(1). A parent was resident in the island of Ireland for not
    less than 3 years, or periods adding up to 3 years, in the 4 years
    immediately before the birth. `threeYearsDays` is the number of days
    taken as 3 years. -/
def residenceConditionMet (threeYearsDays : Nat) (parents : List Parent) : Bool :=
  parents.any fun p => decide (threeYearsDays ≤ p.reckonableResidenceDays)

/-- Sections 6(1), 6(6) and 6A. A person born in the island of Ireland is
    entitled to be an Irish citizen unless s. 6(6) excludes them or the
    s. 6A residence condition applies and is not met. Entitlement becomes
    citizenship from birth under s. 6(2) or (3), which this model does not
    track. -/
def entitledByBirth (threeYearsDays : Nat) (bornInIsland : Bool) (born : PlainDate)
    (parents : List Parent) : Bool :=
  bornInIsland && !excludedBy6_6 born parents &&
    (!residenceConditionApplies born parents || residenceConditionMet threeYearsDays parents)

/-! ## Link to Article 9.2 -/

/-- A parent as Article 9.2.1° sees them: an Irish citizen or entitled to be
    one at the time of the birth. A parent who died before the birth is
    given neither status, so the links below do not rely on a reading of
    Article 9.2.1° that counts a deceased parent. -/
def Parent.toArticle9 (p : Parent) : ParentAtBirth :=
  ⟨p.irishCitizen && !p.deceasedBeforeBirth, p.entitledToBeIrish && !p.deceasedBeforeBirth⟩

/-- For parents alive at the birth, the exemption in s. 6A(2)(b) is the
    Article 9.2.1° parent test word for word: at least one parent who is an
    Irish citizen or entitled to be an Irish citizen. -/
theorem exemption_b_is_article_9_2_test (parents : List Parent)
    (alive : ∀ p ∈ parents, p.deceasedBeforeBirth = false) :
    (parents.any fun p => p.irishCitizen || p.entitledToBeIrish) =
      (parents.map Parent.toArticle9).any ParentAtBirth.qualifies := by
  induction parents with
  | nil => rfl
  | cons p ps ih =>
    have hp := alive p (List.mem_cons_self ..)
    have hps : ∀ q ∈ ps, q.deceasedBeforeBirth = false :=
      fun q hq => alive q (List.mem_cons_of_mem _ hq)
    simp [List.any_cons, ParentAtBirth.qualifies, Parent.toArticle9, hp, ih hps]

/-- Link to Article 9.2. The Act never withholds entitlement from a person
    born in the island whose parent passes the Article 9.2.1° test. Whatever
    the residence threshold, such a person is entitled under s. 6. -/
theorem article_9_parent_gives_entitlement (threeYearsDays : Nat) (born : PlainDate)
    (parents : List Parent) (p : Parent) (hp : p ∈ parents)
    (hq : (p.toArticle9).qualifies = true) :
    entitledByBirth threeYearsDays true born parents = true := by
  have hAlive : p.deceasedBeforeBirth = false := by
    cases h : p.deceasedBeforeBirth <;> simp_all [Parent.toArticle9, ParentAtBirth.qualifies]
  have hStatus : p.listedStatus = true := by
    simp_all [Parent.toArticle9, ParentAtBirth.qualifies, Parent.listedStatus]
  have hExempt : exemptFrom6A parents = true := List.any_eq_true.mpr ⟨p, hp, hStatus⟩
  have hLiving : (parents.any fun q => !q.deceasedBeforeBirth && q.listedStatus) = true :=
    List.any_eq_true.mpr ⟨p, hp, by simp [hAlive, hStatus]⟩
  simp [entitledByBirth, excludedBy6_6, residenceConditionApplies, hExempt, hLiving]

/-- Link to Article 9.2. When the Act grants entitlement by birth to someone
    with no parent passing the Article 9.2.1° test, the grant is the "unless
    provided for by law" exception, and it rests on one of the routes the Act
    lists: a birth before 1 January 2005, a deceased parent who was Irish
    or entitled before death, a British or Northern Ireland parent, a parent
    entitled to reside in the State without restriction, or 3 years'
    reckonable residence by a parent. -/
theorem grant_without_article_9_parent_uses_listed_route (threeYearsDays : Nat)
    (born : PlainDate) (parents : List Parent)
    (hGrant : entitledByBirth threeYearsDays true born parents = true) :
    onOrAfter born commencement2004 = false ∨ exemptFrom6A parents = true ∨
      residenceConditionMet threeYearsDays parents = true := by
  simp only [entitledByBirth, residenceConditionApplies, Bool.true_and, Bool.and_eq_true,
    Bool.not_eq_true', Bool.or_eq_true, Bool.and_eq_false_iff] at hGrant
  rcases hGrant with ⟨_, (((h | h) | h) | h)⟩
  · exact Or.inl h
  · exact Or.inr (Or.inl (by simpa using h))
  · simp_all
  · exact Or.inr (Or.inr h)

/-- Births from 24 June 2004, the day Article 9.2 was enacted, to 31
    December 2004 fall under Article 9.2 but before s. 6A. On 1 September
    2004, a child born in the island to parents with no status at all is
    barred by Article 9.2.1° unless the law provides otherwise, and the Act
    does provide: s. 6A(2)(a) and s. 6(6) do not reach the birth, so s. 6(1)
    gives entitlement. -/
theorem births_late_2004_entitled_by_law (threeYearsDays : Nat) :
    let born : PlainDate := ⟨2004, 9, 1, by decide⟩
    article9Bars .mainIsland born [Parent.none.toArticle9] false = true ∧
      entitledByBirth threeYearsDays true born [Parent.none] = true ∧
      article9Bars .mainIsland born [Parent.none.toArticle9]
        (entitledByBirth threeYearsDays true born [Parent.none]) = false := by
  have hBefore : onOrAfter ⟨2004, 9, 1, by decide⟩ commencement2004 = false := by decide
  have hEnt : entitledByBirth threeYearsDays true ⟨2004, 9, 1, by decide⟩ [Parent.none] = true := by
    simp [entitledByBirth, excludedBy6_6, residenceConditionApplies, hBefore]
  refine ⟨by decide, hEnt, ?_⟩
  rw [hEnt]
  decide

/-- The s. 6A cliff. A child born in the island on 1 January 2005 to a
    single parent with no listed status and fewer reckonable days than the
    3-year threshold is not entitled by birth, whatever that threshold is,
    while the same parent one day over the threshold passes it. -/
theorem residence_cliff (threeYearsDays : Nat) (h : 0 < threeYearsDays) :
    let parent (days : Nat) : Parent := { Parent.none with reckonableResidenceDays := days }
    entitledByBirth threeYearsDays true commencement2004 [parent (threeYearsDays - 1)] = false ∧
      entitledByBirth threeYearsDays true commencement2004 [parent threeYearsDays] = true := by
  simp [entitledByBirth, excludedBy6_6, residenceConditionApplies, exemptFrom6A,
    residenceConditionMet, Parent.listedStatus, Parent.none, onOrAfter, commencement2004]
  omega

/-! ## Descent, ss. 7 and 27 -/

/-- Section 7(1) and (3). A parent through whom the person is an Irish
    citizen from birth without registration: the parent was an Irish citizen
    (or, if dead, was one immediately before death, which the model takes as
    "would if alive have been" under s. 7(1)), and either the person was born
    in the island, or the parent was born in the island, or the parent was
    abroad in the public service at the birth (s. 7(3)(b), (3A) and (3B)).
    The person's own `bornInIsland` should be the deemed value under s. 7(3A)
    or (3B) where those apply. -/
def descentWithoutRegistration (personBornInIsland : Bool) (p : Parent) : Bool :=
  p.irishCitizen && (personBornInIsland || p.bornInIsland || p.abroadInPublicService)

/-- The cut-off in the proviso to s. 7(3). -/
def registrationCutoff : PlainDate := ⟨1986, 7, 1, by decide⟩

/-- Sections 7 and 27. The date from which a person is an Irish citizen by
    descent, if they are one. Without a qualifying route the person must be
    registered in the foreign births register, and citizenship of a person
    registered after 1 July 1986 starts on the date of registration. -/
def descentCitizenFrom (personBornInIsland : Bool) (born : PlainDate)
    (registeredOn : Option PlainDate) (parents : List Parent) : Option PlainDate :=
  if parents.any (descentWithoutRegistration personBornInIsland) then some born
  else if parents.any (·.irishCitizen) then
    match registeredOn with
    | none => none
    | some r => if compare r registrationCutoff == .gt then some r else some born
  else none

/-- A grandchild born abroad to an Irish citizen parent who was also born
    abroad, not in the public service, is not a citizen until registered, and
    a registration in 2026 makes them a citizen only from that date. -/
theorem foreign_births_register_dates :
    let parent : Parent := { Parent.none with irishCitizen := true }
    let born : PlainDate := ⟨2000, 3, 15, by decide⟩
    let reg : PlainDate := ⟨2026, 5, 1, by decide⟩
    descentCitizenFrom false born none [parent] = none ∧
      descentCitizenFrom false born (some reg) [parent] = some reg := by
  decide

/-- The same person with a parent born in the island is a citizen from birth
    with no registration. -/
theorem island_born_parent_citizen_from_birth :
    let parent : Parent := { Parent.none with irishCitizen := true, bornInIsland := true }
    let born : PlainDate := ⟨2000, 3, 15, by decide⟩
    descentCitizenFrom false born none [parent] = some born := by
  decide

/-- Link to Article 9.2. A living Irish citizen parent through whom s. 7
    applies is also a qualifying parent under Article 9.2.1°, so Article 9.2
    never bars a person who takes citizenship by descent from such a parent. -/
theorem descent_parent_lifts_article_9_bar (place : Birthplace) (born : PlainDate)
    (parents : List Parent) (p : Parent) (hp : p ∈ parents)
    (hAlive : p.deceasedBeforeBirth = false) (hIrish : p.irishCitizen = true)
    (law : Bool) :
    article9Bars place born (parents.map Parent.toArticle9) law = false :=
  qualifying_parent_lifts_bar place born _ law p.toArticle9 (List.mem_map_of_mem hp)
    (Or.inl (by simp [Parent.toArticle9, hAlive, hIrish]))

/-- Section 6(6) reads status at the time of birth, so a child born in the
    island to a mother with diplomatic status and an Irish father who died
    before the birth falls outside s. 6. Section 7(1) still makes the child
    an Irish citizen from birth, because the father would if alive have been
    an Irish citizen. -/
theorem posthumous_irish_parent_still_citizen (threeYearsDays : Nat) :
    let father : Parent := { Parent.none with deceasedBeforeBirth := true, irishCitizen := true }
    let mother : Parent := { Parent.none with diplomatic := true }
    let born : PlainDate := ⟨2010, 4, 2, by decide⟩
    entitledByBirth threeYearsDays true born [father, mother] = false ∧
      descentCitizenFrom true born none [father, mother] = some born := by
  constructor
  · have hExcl : excludedBy6_6 ⟨2010, 4, 2, by decide⟩
        [{ Parent.none with deceasedBeforeBirth := true, irishCitizen := true },
         { Parent.none with diplomatic := true }] = true := by decide
    simp [entitledByBirth, hExcl]
  · decide

/-! ## Naturalisation, ss. 15, 15C and 16 -/

/-- An application for a certificate of naturalisation under s. 15.

    * `fullAge`, `goodCharacter`, `intendsToReside` and
      `declarationAndUndertaking` are s. 15(1)(a), (b), (d) and (e).
    * `finalYearResident` says the applicant resided in the State through
      the year immediately before the application apart from the absences
      counted next, and that the residence is reckonable under s. 16A.
    * `absentDays` counts whole days (s. 15C(5)) in that year on which the
      applicant was not present in the State.
    * `exceptionalDays` counts those of the absent days that the Minister is
      satisfied were necessitated by exceptional circumstances (s. 15C(3)(b)).
    * `priorEightYearsDays` counts days of reckonable residence in the 8 years
      immediately before that year.
    * `sex` is carried so that a theorem can show the rule does not use it. -/
structure Application where
  fullAge : Bool
  goodCharacter : Bool
  finalYearResident : Bool
  absentDays : Nat
  exceptionalDays : Nat
  priorEightYearsDays : Nat
  intendsToReside : Bool
  declarationAndUndertaking : Bool
  sex : Nat
  deriving DecidableEq, Repr

/-- Section 15C(1) and (3). Absences in the year are reckoned as residence
    if they come to no more than 70 days, plus up to 30 more days that the
    Minister accepts as exceptional. -/
def absencesReckoned (a : Application) : Bool :=
  decide (a.absentDays ≤ 70 + min a.exceptionalDays 30)

/-- Section 15(1)(c). One year's continuous residence immediately before the
    application, and 4 years' total residence in the 8 years before that.
    `fourYearsDays` is the number of days taken as 4 years. -/
def residenceCondition (fourYearsDays : Nat) (a : Application) : Bool :=
  a.finalYearResident && absencesReckoned a && decide (fourYearsDays ≤ a.priorEightYearsDays)

/-- Section 15(1). The conditions for naturalisation. -/
def conditionsMet (fourYearsDays : Nat) (a : Application) : Bool :=
  a.fullAge && a.goodCharacter && residenceCondition fourYearsDays a &&
    a.intendsToReside && a.declarationAndUndertaking

/-- Sections 15(1) and 16. The Minister may grant the application, in his
    or her absolute discretion, if the conditions are met or if the case is
    one of those in s. 16 and the Minister dispenses with the conditions.
    A true result means the Minister may grant, never that the Minister
    must. -/
def ministerMayGrant (fourYearsDays : Nat) (a : Application) (section16Dispensation : Bool) : Bool :=
  conditionsMet fourYearsDays a || section16Dispensation

/-- The 70-day allowance. With no exceptional days accepted, 70 days abroad
    keep the year continuous and 71 do not. -/
theorem seventy_day_allowance (a : Application) (h : a.exceptionalDays = 0) :
    (a.absentDays = 70 → absencesReckoned a = true) ∧
      (a.absentDays = 71 → absencesReckoned a = false) := by
  simp [absencesReckoned, h]
  omega

/-- The most days abroad that can ever be reckoned in the year is 100:
    70 plus 30 exceptional days. -/
theorem at_most_hundred_days_absence (a : Application) :
    absencesReckoned a = true → a.absentDays ≤ 100 := by
  simp [absencesReckoned]
  omega

/-- Without a s. 16 dispensation, the year of continuous residence alone
    never suffices. An applicant who meets every other condition but has
    fewer reckonable days in the earlier 8 years than the 4-year figure may
    not be granted naturalisation. -/
theorem final_year_alone_insufficient (fourYearsDays : Nat) (a : Application)
    (h : a.priorEightYearsDays < fourYearsDays) :
    ministerMayGrant fourYearsDays a false = false := by
  have : ¬ fourYearsDays ≤ a.priorEightYearsDays := by omega
  simp [ministerMayGrant, conditionsMet, residenceCondition, this]

/-- Link to Article 9.1.3°. The conditions for naturalisation do not depend
    on the applicant's sex, so they do not exclude anyone from citizenship by
    reason of sex, and a change of citizenship under them complies with
    Article 9.1.2° and 3° as modelled in `Nation`. -/
theorem naturalisation_sex_neutral (fourYearsDays : Nat) (a : Application)
    (s : Nat) (d : Bool) :
    ministerMayGrant fourYearsDays { a with sex := s } d = ministerMayGrant fourYearsDays a d ∧
      changeComplies true false = true := by
  exact ⟨rfl, rfl⟩

/-- Link to Article 9.3. The conditions for naturalisation include a
    declaration of fidelity to the nation and loyalty to the State, the
    duties Article 9.3 places on all citizens. -/
theorem conditions_include_article_9_3_declaration (fourYearsDays : Nat) (a : Application)
    (h : conditionsMet fourYearsDays a = true) : a.declarationAndUndertaking = true := by
  simp only [conditionsMet, Bool.and_eq_true] at h
  exact h.2

end IeLaw.Statutes.Constitutional.Citizenship1956
