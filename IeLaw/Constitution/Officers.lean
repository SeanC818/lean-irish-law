import IeLaw.Constitution.CourtsAndEU

/-!
# IeLaw.Constitution.Officers

Articles 30 (Attorney General), 31 (Council of State) and 33 (Comptroller and Auditor General)
of Bunreacht na hÉireann.

Source: https://www.irishstatutebook.ie/eli/cons/en/html and
https://www.irishstatutebook.ie/eli/cons/ga/html, fetched in this session and identical to the
copies hashed in `Corpus.lean`.

What is modelled:
- Art. 30.3: prosecutions outside courts of summary jurisdiction are in the name of the People at
  the suit of the Attorney General or another person authorised by law.
- Art. 30.2, 30.4 and 30.5: the Attorney General is appointed by the President on the Taoiseach's
  nomination and is not a member of the Government. The office ends by resignation, by the
  President's termination after a request is not complied with and the Taoiseach so advises, or by
  retirement on the Taoiseach's resignation (with an option to carry on duties until a successor
  Taoiseach is appointed). Nothing in Article 30 bars a later fresh appointment of the same person.
- Art. 31.2 and 31.3: the Council of State has eight ex officio members, every qualifying former
  office holder who is able and willing, and at most seven Presidential appointees at once.
- Art. 33.3 and 33.5: the Comptroller and Auditor General sits in neither House and is removed only
  for stated misbehaviour or incapacity on resolutions of both Houses.
-/

namespace IeLaw.Constitution.Officers

open IeLaw.Constitution

/-! ### Article 30: the Attorney General -/

/-- How a prosecution is styled (Art. 30.3). -/
inductive ProsecutionTitle where
  | peopleAtSuitOfAttorneyGeneral
  | peopleAtSuitOfAuthorisedPerson
  | otherTitle
  deriving DecidableEq, Repr

/-- Art. 30.3: in any Article 34 court "other than a court of summary jurisdiction", a crime is
    prosecuted in the name of the People at the suit of the Attorney General or of some other
    person authorised by law. The Article says nothing about courts of summary jurisdiction. -/
def art30_3_titleValid (summaryJurisdiction : Bool) (t : ProsecutionTitle) : Bool :=
  summaryJurisdiction || t != .otherTitle

theorem art30_3_indictable_prosecution_in_name_of_people (t : ProsecutionTitle)
    (h : art30_3_titleValid false t = true) :
    t = .peopleAtSuitOfAttorneyGeneral ∨ t = .peopleAtSuitOfAuthorisedPerson := by
  cases t <;> simp_all [art30_3_titleValid]

/-- Status of the Attorney General under Art. 30.2 and 30.5. -/
inductive AGStatus where
  /-- In office, no outstanding request to resign. -/
  | inOffice
  /-- Art. 30.5.2°: in office, the Taoiseach has requested resignation and it has not been given. -/
  | resignationRequested
  /-- Art. 30.5.3°: in office, the request was not complied with and the Taoiseach has advised the
      President to terminate the appointment. The appointment has not yet been terminated. -/
  | terminationAdvised
  /-- Art. 30.5.4°: retired on the Taoiseach's resignation, but choosing to carry on duties until a
      successor Taoiseach is appointed. -/
  | carryingOnDuties
  | outOfOffice
  deriving DecidableEq, Repr

/-- Holds the office of Attorney General (as opposed to having retired or left). -/
def AGStatus.holdsOffice : AGStatus → Bool
  | .inOffice | .resignationRequested | .terminationAdvised => true
  | .carryingOnDuties | .outOfOffice => false

inductive AGEvent where
  | appointedOnTaoiseachNomination     -- Art. 30.2
  | agResigns                          -- Art. 30.5.1°
  | taoiseachRequestsResignation       -- Art. 30.5.2°
  /-- Art. 30.5.3°: after failure to comply with the request, the Taoiseach advises termination. -/
  | taoiseachAdvisesTermination
  /-- Art. 30.5.3°: the President terminates the appointment on that advice. -/
  | presidentTerminates
  | taoiseachResigns                   -- Art. 30.5.4°
  /-- Art. 30.5.4°: the retired Attorney General stops carrying on duties ("may continue", so
      this is their choice, and it may happen at once). -/
  | stopsCarryingOn
  | successorTaoiseachAppointed        -- Art. 30.5.4°
  deriving DecidableEq, Repr

/-- Lawful transitions of the Attorney General's office under Art. 30.2 and 30.5. An outstanding
    request that the Attorney General has not complied with is the state `resignationRequested`;
    the model does not time how long non-compliance must last, because Art. 30.5.3° sets no
    period. -/
inductive AGStep : AGStatus → AGEvent → AGStatus → Prop where
  /-- Art. 30.2: a fresh appointment by the President on the Taoiseach's nomination. No bar on
      reappointing a former holder is stated. -/
  | appoint : AGStep .outOfOffice .appointedOnTaoiseachNomination .inOffice
  /-- Art. 30.5.1°: resignation "at any time", including after a request. -/
  | resign {s : AGStatus} (h : s.holdsOffice = true) : AGStep s .agResigns .outOfOffice
  /-- Art. 30.5.2°: the request leaves the Attorney General in office. -/
  | request : AGStep .inOffice .taoiseachRequestsResignation .resignationRequested
  /-- Art. 30.5.3°: advice on failure to comply. The advice itself ends nothing. -/
  | advise : AGStep .resignationRequested .taoiseachAdvisesTermination .terminationAdvised
  /-- Art. 30.5.3°: "shall be terminated by the President if the Taoiseach so advises". -/
  | terminate : AGStep .terminationAdvised .presidentTerminates .outOfOffice
  /-- Art. 30.5.4°: retirement on the Taoiseach's resignation, carrying on duties. -/
  | taoiseachGoesCarryOn {s : AGStatus} (h : s.holdsOffice = true) :
      AGStep s .taoiseachResigns .carryingOnDuties
  /-- Art. 30.5.4°: retirement on the Taoiseach's resignation, leaving at once. -/
  | taoiseachGoesLeaveNow {s : AGStatus} (h : s.holdsOffice = true) :
      AGStep s .taoiseachResigns .outOfOffice
  | stopCarryingOn : AGStep .carryingOnDuties .stopsCarryingOn .outOfOffice
  | successorArrives : AGStep .carryingOnDuties .successorTaoiseachAppointed .outOfOffice

/-- Art. 30.5.2° and 30.5.3°: a request by the Taoiseach does not by itself end the office. The
    Attorney General still holds office afterwards. -/
theorem art30_5_request_alone_does_not_remove (s s' : AGStatus)
    (h : AGStep s .taoiseachRequestsResignation s') : s'.holdsOffice = true := by
  cases h
  rfl

/-- Art. 30.5.3°: the Taoiseach's advice does not itself end the office; the President's
    termination does. Advice is only possible once a request is outstanding and not complied
    with. -/
theorem art30_5_3_advice_alone_does_not_remove (s s' : AGStatus)
    (h : AGStep s .taoiseachAdvisesTermination s') :
    s = .resignationRequested ∧ s'.holdsOffice = true := by
  cases h
  exact ⟨rfl, rfl⟩

/-- Art. 30.5.3°: the President terminates only an appointment the Taoiseach has advised
    terminating after a request. -/
theorem art30_5_3_termination_needs_request_and_advice (s s' : AGStatus)
    (h : AGStep s .presidentTerminates s') : s = .terminationAdvised ∧ s' = .outOfOffice := by
  cases h
  exact ⟨rfl, rfl⟩

/-- Art. 30.5.4°: retirement on the Taoiseach's resignation is mandatory. Whatever the Attorney
    General chooses, they no longer hold office afterwards. -/
theorem art30_5_4_retires_on_taoiseach_resignation (s s' : AGStatus)
    (h : AGStep s .taoiseachResigns s') : s'.holdsOffice = false := by
  cases h <;> rfl

/-- Art. 30.5.4°: carrying on is optional. The Attorney General may leave at once when the
    Taoiseach resigns, without waiting for a successor. -/
theorem art30_5_4_immediate_exit_allowed :
    AGStep .inOffice .taoiseachResigns .outOfOffice :=
  .taoiseachGoesLeaveNow rfl

/-- Art. 30.5.4°: once a successor Taoiseach is appointed, an Attorney General who was carrying
    on duties stops carrying on. -/
theorem art30_5_4_carry_on_ends_with_successor (s : AGStatus)
    (h : AGStep .carryingOnDuties .successorTaoiseachAppointed s) : s = .outOfOffice := by
  cases h
  rfl

/-- Leaving office is final only for that appointment: the one lawful way back is a fresh
    appointment under Art. 30.2, by the President on the Taoiseach's nomination. -/
theorem art30_out_of_office_only_by_new_appointment (e : AGEvent) (s : AGStatus)
    (h : AGStep .outOfOffice e s) : e = .appointedOnTaoiseachNomination ∧ s = .inOffice := by
  cases h
  · exact ⟨rfl, rfl⟩
  all_goals contradiction

/-- Art. 30.2 states no bar on reappointment: a former Attorney General, however they left, can
    be appointed again. -/
theorem art30_2_reappointment_not_barred :
    AGStep .outOfOffice .appointedOnTaoiseachNomination .inOffice :=
  .appoint

/-! ### Article 31: the Council of State -/

/-- Art. 31.2.i: the ex officio members. -/
inductive ExOfficioMember where
  | taoiseach
  | tanaiste
  | chiefJustice
  | presidentOfCourtOfAppeal
  | presidentOfHighCourt
  | chairmanOfDail
  | chairmanOfSeanad
  | attorneyGeneral
  deriving DecidableEq, Repr

def exOfficioMembers : List ExOfficioMember :=
  [ .taoiseach, .tanaiste, .chiefJustice, .presidentOfCourtOfAppeal, .presidentOfHighCourt,
    .chairmanOfDail, .chairmanOfSeanad, .attorneyGeneral ]

theorem art31_2_eight_ex_officio_members : exOfficioMembers.length = 8 := rfl

theorem art31_2_ex_officio_list_complete (m : ExOfficioMember) : m ∈ exOfficioMembers := by
  cases m <;> simp [exOfficioMembers]

/-- Art. 31.2.ii: offices whose former holders qualify. -/
inductive FormerOffice where
  | president
  | taoiseach
  | chiefJustice
  | presidentOfExecutiveCouncil
  deriving DecidableEq, Repr

/-- A former office holder counts only if able and willing to act (Art. 31.2.ii). -/
structure FormerHolder where
  office : FormerOffice
  able : Bool
  willing : Bool
  deriving DecidableEq, Repr

def FormerHolder.qualifies (f : FormerHolder) : Bool :=
  f.able && f.willing

/-- A snapshot of the Council of State's membership titles. One person who qualifies under two
    heads (say a former Taoiseach who is now Tánaiste) holds two titles, so `seats` counts titles,
    which is an upper bound on distinct people. -/
structure CouncilOfState where
  formerHolders : List FormerHolder
  appointees : Nat
  deriving DecidableEq, Repr

def CouncilOfState.formerMembers (c : CouncilOfState) : Nat :=
  (c.formerHolders.filter FormerHolder.qualifies).length

def CouncilOfState.seats (c : CouncilOfState) : Nat :=
  exOfficioMembers.length + c.formerMembers + c.appointees

/-- Art. 31.3: "not more than seven persons so appointed shall be members of the Council of State
    at the same time". Irish: "ní dleathach thar mórsheisear". -/
def CouncilOfState.valid (c : CouncilOfState) : Prop :=
  c.appointees ≤ 7

instance (c : CouncilOfState) : Decidable c.valid :=
  inferInstanceAs (Decidable (c.appointees ≤ 7))

/-- Count theorem for Art. 31.2 and 31.3: a lawful Council has between 8 and 15 seats plus one
    seat for each able and willing former President, Taoiseach, Chief Justice or President of the
    Executive Council. -/
theorem art31_council_seat_bounds (c : CouncilOfState) (h : c.valid) :
    8 + c.formerMembers ≤ c.seats ∧ c.seats ≤ 15 + c.formerMembers := by
  unfold CouncilOfState.seats
  rw [art31_2_eight_ex_officio_members]
  unfold CouncilOfState.valid at h
  omega

/-- Art. 31.3: an eighth concurrent appointment is unlawful. -/
theorem art31_3_eighth_appointee_unlawful (fs : List FormerHolder) :
    ¬ (CouncilOfState.mk fs 8).valid := by
  unfold CouncilOfState.valid
  simp

/-- Art. 31.2 and 31.3: the President's own appointees can never outnumber the ex officio
    members. -/
theorem art31_appointees_never_outnumber_ex_officio (c : CouncilOfState) (h : c.valid) :
    c.appointees < exOfficioMembers.length := by
  rw [art31_2_eight_ex_officio_members]
  unfold CouncilOfState.valid at h
  omega

/-- A former officer who is unwilling to act holds no seat (Art. 31.2.ii). -/
theorem art31_2_unwilling_former_holder_not_counted (o : FormerOffice) (able : Bool) :
    FormerHolder.qualifies ⟨o, able, false⟩ = false := by
  cases able <;> rfl

/-- Art. 31.2.i: the Attorney General is always an ex officio member of the Council of State,
    although Art. 30.4 keeps them out of the Government. Only the Council membership is proved
    here; Government membership is not modelled in this file. -/
theorem art30_4_ag_in_council_not_government :
    ExOfficioMember.attorneyGeneral ∈ exOfficioMembers := by
  simp [exOfficioMembers]

/-! ### Article 33: the Comptroller and Auditor General -/

/-- Art. 33.3: the C&AG may not be a member of either House or hold any other office or position
    of emolument. -/
def art33_3_eligible (memberOfEitherHouse holdsOtherEmolumentOffice : Bool) : Bool :=
  !memberOfEitherHouse && !holdsOtherEmolumentOffice

/-- Art. 33.5.1°: removal only "for stated misbehaviour or incapacity, and then only upon
    resolutions passed by Dáil Éireann and by Seanad Éireann calling for his removal". -/
structure CAGRemovalVote where
  statedMisbehaviourOrIncapacity : Bool
  dailResolutionPassed : Bool
  seanadResolutionPassed : Bool
  deriving DecidableEq, Repr

def validCAGRemoval (v : CAGRemovalVote) : Prop :=
  v.statedMisbehaviourOrIncapacity = true ∧
  v.dailResolutionPassed = true ∧
  v.seanadResolutionPassed = true

instance (v : CAGRemovalVote) : Decidable (validCAGRemoval v) := by
  unfold validCAGRemoval; exact inferInstance

/-- Art. 33.5.1°: the Dáil alone, the Seanad alone, or both Houses without a stated ground cannot
    remove the C&AG. -/
theorem art33_5_both_houses_required (b : Bool) :
    ¬ validCAGRemoval ⟨true, true, false⟩ ∧
    ¬ validCAGRemoval ⟨true, false, b⟩ ∧
    ¬ validCAGRemoval ⟨false, true, true⟩ := by
  cases b <;> decide

/-- Art. 33.5.1° uses the same test as Art. 35.4.1° for judges of the superior courts. -/
theorem art33_5_matches_judicial_removal (v : CAGRemovalVote) :
    validCAGRemoval v ↔
      validJudicialRemoval ⟨v.statedMisbehaviourOrIncapacity, v.dailResolutionPassed,
        v.seanadResolutionPassed⟩ :=
  Iff.rfl

/-- Art. 33.5.3°: once notified of both resolutions, the President "shall forthwith" remove the
    C&AG. The duty has no discretionary input. -/
def presidentMustRemoveCAG (v : CAGRemovalVote) (notifiedWithCertifiedCopies : Bool) : Prop :=
  validCAGRemoval v ∧ notifiedWithCertifiedCopies = true

/-- Contrast between Art. 30.5 and Art. 33.5: the Attorney General can be put out of office with
    no stated cause and no vote of either House (request, advice on failure to comply, then the
    President's termination), while the C&AG cannot be removed without both. -/
theorem ag_removable_without_houses_cag_not :
    (AGStep .inOffice .taoiseachRequestsResignation .resignationRequested ∧
      AGStep .resignationRequested .taoiseachAdvisesTermination .terminationAdvised ∧
      AGStep .terminationAdvised .presidentTerminates .outOfOffice) ∧
    (∀ v : CAGRemovalVote, v.dailResolutionPassed = false → ¬ validCAGRemoval v) := by
  refine ⟨⟨.request, .advise, .terminate⟩, ?_⟩
  intro v hD hV
  rw [hV.2.1] at hD
  contradiction

end IeLaw.Constitution.Officers
