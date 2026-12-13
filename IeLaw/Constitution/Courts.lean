import IeLaw.Constitution.CourtsAndEU

/-!
# IeLaw.Constitution.Courts

Articles 36, 37, 38 and 39 of Bunreacht na hÉireann.

Source: https://www.irishstatutebook.ie/eli/cons/en/html and
https://www.irishstatutebook.ie/eli/cons/ga/html, fetched in this session and identical to the
copies hashed in `Corpus.lean`.

What is modelled:
- Art. 36: matters of court organisation left to law, "subject to the foregoing provisions". The
  example worked here is judicial pay, where a law under Art. 36.i must respect Art. 35.5.
- Art. 37.1: non-judges may exercise limited functions of a judicial nature only in non-criminal
  matters. Whether a function is "limited" is a judicial question, so it is a parameter.
- Art. 37.2: an adoption order made by a body designated by Oireachtas law is not invalid only
  because that body is not a court.
- Art. 38: the four modes of trial (summary, special court, military tribunal, jury) as an
  exhaustive case split. Whether an offence is "minor" and whether the ordinary courts are
  "inadequate" are inputs decided under law or by the courts, never bright lines here.
- Art. 39: the closed list of conduct that is treason.
-/

namespace IeLaw.Constitution.Courts

open IeLaw.Constitution

/-! ### Article 36: regulation of courts by law -/

/-- The matters Art. 36 leaves to law, in the order of its three paragraphs. -/
inductive CourtMatter where
  | numberOfSuperiorJudges          -- 36.i
  | superiorJudgesRemuneration      -- 36.i
  | superiorJudgesRetirementAge     -- 36.i
  | superiorJudgesPensions          -- 36.i
  | numberOfOtherJudges             -- 36.ii
  | otherJudgesTermsOfAppointment   -- 36.ii
  | constitutionAndOrganisation     -- 36.iii
  | distributionOfJurisdiction      -- 36.iii
  | procedure                       -- 36.iii
  deriving DecidableEq, Repr

def art36Matters : List CourtMatter :=
  [ .numberOfSuperiorJudges, .superiorJudgesRemuneration, .superiorJudgesRetirementAge,
    .superiorJudgesPensions, .numberOfOtherJudges, .otherJudgesTermsOfAppointment,
    .constitutionAndOrganisation, .distributionOfJurisdiction, .procedure ]

theorem art36_lists_nine_matters : art36Matters.length = 9 := rfl

/-- A law under Art. 36.i that touches the pay of serving judges. -/
structure JudicialPayLaw where
  reducesPayOfServingJudges : Bool
  /-- Art. 35.5.2°: a tax, levy or other charge imposed on persons generally or on a class. -/
  generalTaxOrLevy : Bool
  /-- Art. 35.5.3°: reductions made by law to public-money pay of classes of persons, with the law
      stating they are in the public interest. -/
  publicPayCutLawStatingPublicInterest : Bool
  /-- Art. 35.5.3°: whether the judges' reduction is "proportionate" is a judicial question. -/
  proportionate : Prop

/-- Art. 36 is "subject to the foregoing provisions", so a pay law made under Art. 36.i is valid
    only if it fits Art. 35.5. -/
def art36PayLawValid (l : JudicialPayLaw) : Prop :=
  l.reducesPayOfServingJudges = false ∨
  l.generalTaxOrLevy = true ∨
  (l.publicPayCutLawStatingPublicInterest = true ∧ l.proportionate)

/-- Art. 36 and 35.5.1°: a law that just cuts serving judges' pay, without a general tax or a
    public pay reduction stated to be in the public interest, is invalid however proportionate it
    is. -/
theorem art36_bare_judicial_pay_cut_invalid (p : Prop) :
    ¬ art36PayLawValid ⟨true, false, false, p⟩ := by
  intro h
  rcases h with h | h | ⟨h, _⟩ <;> simp at h

/-- Art. 35.5.3° route: a public pay cut stated to be in the public interest supports a judicial
    pay cut only if the court finds it proportionate. -/
theorem art36_public_interest_cut_needs_proportionality (p : Prop) :
    art36PayLawValid ⟨true, false, true, p⟩ ↔ p := by
  unfold art36PayLawValid
  simp

/-! ### Article 37: limited functions of a judicial nature -/

inductive MatterKind where
  | criminal
  | nonCriminal
  deriving DecidableEq, Repr

/-- An exercise of judicial-type power by a person or body that is not a court. -/
structure NonCourtAdjudication where
  matter : MatterKind
  authorisedByLaw : Bool
  /-- Whether the functions and powers are "limited" is decided by the courts. -/
  limited : Prop

/-- Art. 37.1: the conditions under which the Constitution does not invalidate the exercise. -/
def savedByArt37_1 (a : NonCourtAdjudication) : Prop :=
  a.matter = .nonCriminal ∧ a.authorisedByLaw = true ∧ a.limited

/-- Art. 37.1 never saves a criminal matter, however limited the function and whatever law
    authorises it. -/
theorem art37_1_never_saves_criminal (a : NonCourtAdjudication) (h : a.matter = .criminal) :
    ¬ savedByArt37_1 a := by
  intro ⟨hm, _, _⟩
  rw [h] at hm
  contradiction

/-- An adoption order made outside the courts. -/
structure AdoptionOrder where
  takesEffectAfterCommencement : Bool
  underOireachtasLaw : Bool
  byDesignatedBody : Bool
  /-- Any defect other than the maker not being a judge or court. -/
  otherDefect : Prop

def AdoptionOrder.coveredByArt37_2 (a : AdoptionOrder) : Bool :=
  a.takesEffectAfterCommencement && a.underOireachtasLaw && a.byDesignatedBody

/-- Grounds of invalidity of an adoption order, given whether not being made by a court would
    otherwise be a ground (`nonCourtGround`). -/
def adoptionInvalid (a : AdoptionOrder) (nonCourtGround : Prop) : Prop :=
  if a.coveredByArt37_2 then a.otherDefect else (a.otherDefect ∨ nonCourtGround)

/-- Art. 37.2: for a covered order, the maker not being a court is removed as a ground, and
    only other defects remain. The saver is "by reason only", so it cures nothing else. -/
theorem art37_2_only_other_defects_count (a : AdoptionOrder) (g : Prop)
    (h : a.coveredByArt37_2 = true) :
    adoptionInvalid a g ↔ a.otherDefect := by
  unfold adoptionInvalid
  rw [h]
  rfl

/-! ### Article 38: trial of offences -/

/-- The facts and classifications Art. 38 turns on. Each is decided under law or by the courts
    and is supplied as an input. -/
structure Charge where
  /-- Art. 38.2: a minor offence (a judicial classification). -/
  minorOffence : Bool
  /-- Art. 38.3.1°: determined, in accordance with the law establishing a special court, that the
      ordinary courts are inadequate. -/
  specialCourtDetermination : Bool
  /-- Art. 38.4.1°: an offence against military law alleged against a person while subject to
      military law. -/
  militaryLawOffenceBySubject : Bool
  /-- Art. 38.4.1°: military tribunals may also deal with a state of war or armed rebellion. -/
  warOrArmedRebellion : Bool
  /-- Art. 38.4.2°: a member of the Defence Forces not on active service. -/
  defenceForcesNotOnActiveService : Bool
  /-- Art. 38.4.2°: the offence is cognisable by the civil courts. -/
  cognisableByCivilCourts : Bool
  /-- Art. 38.4.2°: the offence is within a court-martial's jurisdiction under a law for the
      enforcement of military discipline. -/
  withinMilitaryDisciplineLaw : Bool
  deriving DecidableEq, Repr

inductive TrialMode where
  | summaryCourt      -- Art. 38.2
  | specialCourt      -- Art. 38.3
  | militaryTribunal  -- Art. 38.4
  | jury              -- Art. 38.5
  deriving DecidableEq, Repr

/-- Art. 38.4.2°: the bar on trying "a member of the Defence Forces not on active service" by
    military tribunal for an offence cognisable by the civil courts, unless the offence is within
    military tribunal jurisdiction under a law for the enforcement of military discipline. -/
def art38_4_2_bars (c : Charge) : Bool :=
  c.defenceForcesNotOnActiveService && c.cognisableByCivilCourts && !c.withinMilitaryDisciplineLaw

def militaryTribunalAvailable (c : Charge) : Bool :=
  (c.militaryLawOffenceBySubject || c.warOrArmedRebellion) && !art38_4_2_bars c

/-- Art. 38.2 to 38.5: whether a mode of trial is permitted for a charge. Trial by jury is never
    excluded by Art. 38. -/
def permittedMode (c : Charge) : TrialMode → Bool
  | .summaryCourt => c.minorOffence
  | .specialCourt => c.specialCourtDetermination
  | .militaryTribunal => militaryTribunalAvailable c
  | .jury => true

/-- Exhaustive case split for Art. 38.5: every permitted non-jury trial rests on exactly the
    section that authorises it. -/
theorem art38_5_non_jury_needs_exception (c : Charge) (m : TrialMode)
    (hPerm : permittedMode c m = true) (hNotJury : m ≠ .jury) :
    (m = .summaryCourt ∧ c.minorOffence = true) ∨
    (m = .specialCourt ∧ c.specialCourtDetermination = true) ∨
    (m = .militaryTribunal ∧ militaryTribunalAvailable c = true) := by
  cases m with
  | summaryCourt => exact Or.inl ⟨rfl, hPerm⟩
  | specialCourt => exact Or.inr (Or.inl ⟨rfl, hPerm⟩)
  | militaryTribunal => exact Or.inr (Or.inr ⟨rfl, hPerm⟩)
  | jury => exact absurd rfl hNotJury

/-- Art. 38.5: a non-minor offence with no special court determination and no military tribunal
    jurisdiction can only be tried by a jury. -/
theorem art38_5_non_minor_ordinary_offence_requires_jury (c : Charge) (m : TrialMode)
    (hMinor : c.minorOffence = false)
    (hSpecial : c.specialCourtDetermination = false)
    (hMil : militaryTribunalAvailable c = false) :
    permittedMode c m = true ↔ m = .jury := by
  cases m <;> simp [permittedMode, hMinor, hSpecial, hMil]

/-- Art. 38.4.2°: a member of the Defence Forces not on active service, charged with an offence
    cognisable by the civil courts and outside military discipline law, cannot be tried by
    military tribunal, even in a state of war. -/
theorem art38_4_2_not_on_active_service_not_court_martialled (c : Charge)
    (h1 : c.defenceForcesNotOnActiveService = true)
    (h2 : c.cognisableByCivilCourts = true)
    (h3 : c.withinMilitaryDisciplineLaw = false) :
    permittedMode c .militaryTribunal = false := by
  simp [permittedMode, militaryTribunalAvailable, art38_4_2_bars, h1, h2, h3]

/-- Art. 38.6: Articles 34 and 35 (courts in public, judicial independence, appointment and
    removal of judges) do not apply to special courts or military tribunals. -/
def arts34And35Apply : TrialMode → Bool
  | .specialCourt | .militaryTribunal => false
  | .summaryCourt | .jury => true

/-- Art. 38.6 combined with Art. 35.4: the removal protection of judges in `CourtsAndEU` does not
    reach members of a special court. -/
theorem art38_6_special_courts_outside_34_35 :
    arts34And35Apply .specialCourt = false ∧ arts34And35Apply .militaryTribunal = false := by
  decide

/-! ### Article 39: treason -/

/-- Facts about conduct. The first five fields are the limbs of Art. 39. The rest are facts a
    reader might expect to matter but which Art. 39 does not mention. -/
structure Conduct where
  /-- "levying war against the State" -/
  levyingWar : Bool
  /-- "assisting any State or person ... to levy war against the State" -/
  assistingToLevyWar : Bool
  /-- "inciting or conspiring with any person to levy war against the State" -/
  incitingOrConspiringToLevyWar : Bool
  /-- "attempting by force of arms or other violent means to overthrow the organs of government
      established by this Constitution" -/
  attemptingViolentOverthrow : Bool
  /-- "taking part or being concerned in or inciting or conspiring with any person to make or to
      take part or be concerned in any such attempt" -/
  concernedInOverthrowAttempt : Bool
  isCitizen : Bool
  espionage : Bool
  disloyalSpeech : Bool
  deriving DecidableEq, Repr

/-- Art. 39: "Treason shall consist only in" the listed conduct. -/
def isTreason (c : Conduct) : Bool :=
  c.levyingWar || c.assistingToLevyWar || c.incitingOrConspiringToLevyWar ||
  c.attemptingViolentOverthrow || c.concernedInOverthrowAttempt

/-- The closed list: anything that is treason falls under one of the five limbs. -/
theorem art39_treason_closed_list (c : Conduct) (h : isTreason c = true) :
    c.levyingWar = true ∨ c.assistingToLevyWar = true ∨
    c.incitingOrConspiringToLevyWar = true ∨ c.attemptingViolentOverthrow = true ∨
    c.concernedInOverthrowAttempt = true := by
  unfold isTreason at h
  cases h1 : c.levyingWar <;> cases h2 : c.assistingToLevyWar <;>
    cases h3 : c.incitingOrConspiringToLevyWar <;> cases h4 : c.attemptingViolentOverthrow <;>
    cases h5 : c.concernedInOverthrowAttempt <;> simp_all

/-- Art. 39 has no allegiance or citizenship element: changing citizenship never changes whether
    conduct is treason. -/
theorem art39_no_citizenship_element (c : Conduct) (b : Bool) :
    isTreason { c with isCitizen := b } = isTreason c := rfl

/-- Espionage and disloyal speech, without any of the five limbs, are not treason under Art. 39. -/
theorem art39_espionage_and_speech_alone_not_treason (cit : Bool) :
    isTreason ⟨false, false, false, false, false, cit, true, true⟩ = false := rfl

/-- Plotting a violent overthrow of the organs of government is treason even with no war. -/
theorem art39_conspiracy_to_overthrow_is_treason (c : Conduct)
    (h : c.concernedInOverthrowAttempt = true) : isTreason c = true := by
  simp [isTreason, h]

end IeLaw.Constitution.Courts
