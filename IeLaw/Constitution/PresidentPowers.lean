import IeLaw.Constitution.Legislation

/-!
# Powers and duties of the President

Bunreacht na hÉireann, Article 13, including the Article 12.10 review
exception and consultation under Article 32. The signature proof checks
the existing Bill transitions for Articles 24 to 27 and 46.
https://www.irishstatutebook.ie/eli/cons/en/html#article13
https://www.irishstatutebook.ie/eli/cons/ga/html#article13

Article 13.9 distinguishes Government advice from a nomination, advice or
communication from another person or body. We therefore model directed
duties separately. The President's own choices include conditional choices.
Only refusal of dissolution is expressly absolute in Article 13.
-/

namespace IeLaw.Constitution.PresidentPowers

/-- Article 13.1 and 13.2.1°. A nomination or advice about the particular
appointment, resignation, termination or summons. Dissolution is handled below. -/
inductive Direction where
  | dailNominatesTaoiseach
  | taoiseachNominatesMinister (priorDailApproval : Bool)
  | taoiseachAdvisesAcceptance
  | taoiseachAdvisesTermination
  | taoiseachAdvisesSummons
  deriving DecidableEq, Repr

/-- Acts the President is directed to perform under Article 13.1 and 13.2.1°. -/
inductive Duty where
  | appointTaoiseach | appointMinister | acceptResignation | terminateAppointment | summonDail
  deriving DecidableEq, Repr

/-- The duty triggered by each direction. A nomination lacking the necessary
prior approval triggers no appointment. -/
def requiredAct : Direction → Option Duty
  | .dailNominatesTaoiseach => some .appointTaoiseach
  | .taoiseachNominatesMinister true => some .appointMinister
  | .taoiseachNominatesMinister false => none
  | .taoiseachAdvisesAcceptance => some .acceptResignation
  | .taoiseachAdvisesTermination => some .terminateAppointment
  | .taoiseachAdvisesSummons => some .summonDail

/-- Article 13.1.2°. Only the Taoiseach's nomination with previous Dáil
approval triggers the duty to appoint another member of the Government. -/
theorem minister_appointment_iff (d : Direction) :
    requiredAct d = some .appointMinister ↔ d = .taoiseachNominatesMinister true := by
  cases d <;> simp [requiredAct]
  rename_i approved
  cases approved <;> decide

/-- Article 13.9 and 13.11. The basis for exercising a function.
The middle cases are constitutional exceptions to the default advice rule. -/
inductive Basis where
  | constitutionalDefault
  | absoluteDiscretion
  | afterCouncilConsultation
  | concerningCouncil
  | otherAdvice
  | otherNomination
  | otherCommunication
  | statutory
  deriving DecidableEq, Repr

/-- Article 13.9 and 13.11. No statutory grant inherits a constitutional exception. -/
def Basis.requiresGovernmentAdvice : Basis → Bool
  | .constitutionalDefault | .statutory => true
  | .absoluteDiscretion | .afterCouncilConsultation | .concerningCouncil
  | .otherAdvice | .otherNomination | .otherCommunication => false

/-- Article 13.2.2° to 13.7 and 13.10 to 13.11. Powers where the choice lies
with the President or the exercise requires Government advice. Appointments,
summons, ordinary dissolution and the duties concerning Bills are separate. -/
inductive Power where
  | refuseDissolution
  | conveneDail | conveneSeanad | conveneBoth
  | supremeCommand | issueCommission
  | pardon | commute | remit
  | communicateWithHouses | messageToNation
  | additionalStatutoryFunction
  deriving DecidableEq, Repr

/-- Article 13.9. Identify the applicable basis for each listed power. -/
def Power.basis : Power → Basis
  | .refuseDissolution => .absoluteDiscretion
  | .conveneDail | .conveneSeanad | .conveneBoth
  | .communicateWithHouses | .messageToNation => .afterCouncilConsultation
  | .supremeCommand | .issueCommission | .pardon | .commute | .remit => .constitutionalDefault
  | .additionalStatutoryFunction => .statutory

/-- Article 13.2.2°, 13.2.3° and 13.7. The President decides whether to act
once the applicable conditions, including any prior approval, are satisfied. -/
def ownDiscretion : List Power :=
  [.refuseDissolution, .conveneDail, .conveneSeanad, .conveneBoth,
   .communicateWithHouses, .messageToNation]

/-- Articles 13.4 to 13.6 and 13.9 to 13.11. Government advice is required. -/
def governmentAdvice : List Power :=
  [.supremeCommand, .issueCommission, .pardon, .commute, .remit, .additionalStatutoryFunction]

/-- The lists partition all the listed powers and agree with the advice rule.
Prior Government approval of a message is distinct from acting on its advice. -/
theorem each_power_in_exactly_one_set (p : Power) :
    (p ∈ ownDiscretion ∧ p ∉ governmentAdvice ∧ p.basis.requiresGovernmentAdvice = false) ∨
    (p ∉ ownDiscretion ∧ p ∈ governmentAdvice ∧ p.basis.requiresGovernmentAdvice = true) := by
  cases p <;> decide

/-- Facts for this particular exercise of a power. Article 32 consultation
means a meeting convened beforehand on this occasion with members present
heard. Majority support and national or public importance are supplied facts. -/
structure Facts where
  governmentAdvised : Bool := false
  taoiseachAdvisedDissolution : Bool := false
  ceasedToRetainMajority : Bool := false
  councilConvenedBeforehand : Bool := false
  membersPresentHeard : Bool := false
  nationalOrPublicImportance : Bool := false
  priorGovernmentApproval : Bool := false
  commandRegulatedByLaw : Bool := false
  criminalCourtPunishment : Bool := false
  validlyConferredByLaw : Bool := false
  deriving Repr

/-- Article 13.2.2° to 13.7 and 13.9 to 13.11. These are Article 13 conditions
on exercise. For a statutory power, valid conferral includes constitutional
compatibility under Article 13.10. Other statutory conditions remain external. -/
def mayExercise (p : Power) (f : Facts) : Bool :=
  let consulted := f.councilConvenedBeforehand && f.membersPresentHeard
  let adviceMet := !p.basis.requiresGovernmentAdvice || f.governmentAdvised
  adviceMet && match p with
    | .refuseDissolution => f.taoiseachAdvisedDissolution && f.ceasedToRetainMajority
    | .conveneDail | .conveneSeanad | .conveneBoth => consulted
    | .communicateWithHouses | .messageToNation =>
      consulted && f.nationalOrPublicImportance && f.priorGovernmentApproval
    | .supremeCommand => f.commandRegulatedByLaw
    | .issueCommission | .pardon => true
    | .commute | .remit => f.criminalCourtPunishment
    | .additionalStatutoryFunction => f.validlyConferredByLaw

/-- Neither a statutory grant nor any other fact substitutes for required advice. -/
theorem advised_power_needs_advice (p : Power) (f : Facts)
    (hp : p ∈ governmentAdvice) (h : mayExercise p f = true) : f.governmentAdvised = true := by
  obtain ⟨_, absent, _⟩ | ⟨_, _, required⟩ := each_power_in_exactly_one_set p
  · exact (absent hp).elim
  · simpa [required] using (Bool.and_eq_true _ _ |>.mp h).1

/-- Article 13.2.2°. The President can refuse only on the advice to dissolve
of a Taoiseach who has ceased to retain majority support in Dáil Éireann. -/
theorem refusal_iff (f : Facts) :
    mayExercise .refuseDissolution f = true ↔
      f.taoiseachAdvisedDissolution = true ∧ f.ceasedToRetainMajority = true := by
  simp [mayExercise, Power.basis, Basis.requiresGovernmentAdvice]

/-- Articles 13.2.1° and 13.2.2°. No request, dissolution on advice, or a
discretionary refusal of a request. -/
inductive Dissolution where
  | noAdvice | dissolved | refused
  deriving DecidableEq, Repr

/-- Article 13.2. A preference to refuse has effect only where permitted. -/
def dissolution (f : Facts) (choosesRefusal : Bool) : Dissolution :=
  if !f.taoiseachAdvisedDissolution then .noAdvice
  else if choosesRefusal && mayExercise .refuseDissolution f then .refused
  else .dissolved

/-- A refusal as an outcome requires the request, loss of support and a
positive decision to refuse. -/
theorem refusal_outcome_iff (f : Facts) (choice : Bool) :
    dissolution f choice = .refused ↔
      f.taoiseachAdvisedDissolution = true ∧ f.ceasedToRetainMajority = true ∧ choice = true := by
  cases h : f.taoiseachAdvisedDissolution <;>
    simp [dissolution, h, refusal_iff, and_comm]

/-- A request must be granted if majority support has not ceased, even if the
President would prefer to refuse it. -/
theorem retained_support_requires_dissolution (f : Facts) (choice : Bool)
    (h : f.taoiseachAdvisedDissolution = true) (support : f.ceasedToRetainMajority = false) :
    dissolution f choice = .dissolved := by
  simp [dissolution, refusal_iff, h, support]

/-- Loss of majority support opens a choice. It never compels refusal. -/
theorem refusal_is_optional (f : Facts) (h : f.taoiseachAdvisedDissolution = true)
    (loss : f.ceasedToRetainMajority = true) :
    dissolution f true = .refused ∧ dissolution f false = .dissolved := by
  simp [dissolution, refusal_iff, h, loss]

/-- Article 13.7.3°. Even completed consultation and Government advice cannot
replace prior Government approval of the particular message or address. -/
theorem communication_needs_approval (f : Facts) (h : f.priorGovernmentApproval = false) :
    mayExercise .communicateWithHouses f = false ∧ mayExercise .messageToNation f = false := by
  simp [mayExercise, h]

/-- Article 13.6 allows another authority to receive by law the power to
commute or remit a criminal punishment. The grant does not extend to pardon. -/
def mayAlsoBeConferredUnder13_6 : Power → Bool
  | .commute | .remit => true
  | _ => false

/-- Even though the President holds all three powers, only commutation and
remission fall within the express provision for other authorities. -/
theorem pardon_excluded_from_shared_powers :
    mayAlsoBeConferredUnder13_6 .pardon = false ∧
    mayAlsoBeConferredUnder13_6 .commute = true ∧
    mayAlsoBeConferredUnder13_6 .remit = true := by
  decide

/-- Article 13.3.1°. All modes of signature in the Bill procedure. -/
def signatureDay : BillAction → Option Day
  | .signBill d | .signAmendmentAfterReferendum d | .signAfterArt26Clearance d
  | .signAfterArt27Declined d | .signAfterArt27Approval d => some d
  | _ => none

/-- The signature date recorded on an enacted Bill. -/
def enactedOn : BillStage → Option Day
  | .enacted d _ _ => some d
  | _ => none

/-- Article 13.3.1°. Every transition into enactment from a non-enacted
stage requires signature on the recorded day. An Article 24 extension merely
continues a law already signed. -/
theorem new_enactment_requires_signature (before after : BillState) (act : BillAction)
    (day : Day) (step : BillStep before act after)
    (prior : enactedOn before.stage = none) (enacted : enactedOn after.stage = some day) :
    signatureDay act = some day := by
  cases step <;> simp_all [enactedOn, signatureDay]

/-- Article 13.3.2°. The President must promulgate every Oireachtas law.
The Bill transition model records signature, so promulgation is checked
separately, including for a law that subsequently expired. -/
def promulgationDutyMet (stage : BillStage) (promulgated : Bool) : Bool :=
  match stage with
  | .enacted .. | .expiredArt24 .. => promulgated
  | _ => true

/-- Article 13.8. Immunity from ordinary answerability to either House or a
court covers actual as well as purported official acts. -/
inductive Forum where
  | house | court | tribunal | otherBody
  deriving DecidableEq, Repr

/-- Distinguish ordinary answerability from the exceptional Article 12.10 review. -/
inductive Proceeding where
  | answerForOfficialAct | answerForPurportedOfficialAct
  | article12Review
  | article12Investigation (appointedOrDesignatedByHouse : Bool)
  deriving DecidableEq, Repr

/-- Article 13.8 leaves matters beyond its express rules undecided. -/
inductive ReviewRule where
  | immune | reviewPermitted | outsideRule
  deriving DecidableEq, Repr

/-- Article 13.8.2°. Either House may review behaviour for Article 12.10.
A court, tribunal or other body must be appointed or designated by a House
to investigate a charge under that section. -/
def reviewRule : Forum → Proceeding → ReviewRule
  | .house, .article12Review => .reviewPermitted
  | .court, .article12Investigation true
  | .tribunal, .article12Investigation true
  | .otherBody, .article12Investigation true => .reviewPermitted
  | .house, .answerForOfficialAct | .house, .answerForPurportedOfficialAct
  | .court, .answerForOfficialAct | .court, .answerForPurportedOfficialAct => .immune
  | _, _ => .outsideRule

/-- A court may investigate for impeachment only under the special designation
in Article 13.8.2°, despite immunity for purported as well as actual official acts. -/
theorem court_review_exception (designated : Bool) :
    reviewRule .court .answerForPurportedOfficialAct = .immune ∧
    (reviewRule .court (.article12Investigation designated) = .reviewPermitted ↔
      designated = true) := by
  cases designated <;> decide

end IeLaw.Constitution.PresidentPowers
