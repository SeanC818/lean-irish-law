/-!
# State revenues, estimates and appropriations

Bunreacht na hÉireann, Articles 11 and 17, with the presentation of estimates
under Article 28.4.4°.
https://www.irishstatutebook.ie/eli/cons/en/html
https://www.irishstatutebook.ie/eli/cons/ga/html

The name of the single fund comes from the Constitution (Consequential
Provisions) Act 1937, s. 6(1).
https://www.irishstatutebook.ie/eli/1937/act/40/section/6/enacted/en/html
-/

namespace IeLaw.Constitution.Finance

/-- Article 11. The destination of a receipt of State revenue. -/
inductive Fund where
  | centralFund
  | other (name : String)
  deriving DecidableEq, Repr

/-- Article 11. A statutory exception must cover this particular receipt.
The source of the revenue makes no difference. -/
structure Receipt where
  destination : Fund
  exceptionByLaw : Bool
  deriving Repr

/-- Article 11, "aon chiste amháin". Every non-excepted receipt must go to the
Central Fund. The disposition of excepted receipts is left to the relevant law. -/
def oneFund (receipts : List Receipt) : Bool :=
  receipts.all fun r => r.exceptionByLaw || r.destination == .centralFund

/-- A compliant ledger cannot split non-excepted revenues between funds. -/
theorem single_destination (receipts : List Receipt) (h : oneFund receipts = true)
    (a b : Receipt) (ha : a ∈ receipts) (hb : b ∈ receipts)
    (ea : a.exceptionByLaw = false) (eb : b.exceptionByLaw = false) :
    a.destination = b.destination ∧ a.destination = .centralFund := by
  have allCentral := List.all_eq_true.mp h
  have ca : a.destination = .centralFund := by simpa [ea] using allCentral a ha
  have cb : b.destination = .centralFund := by simpa [eb] using allCentral b hb
  exact ⟨ca.trans cb.symm, ca⟩

/-- Article 11 separately requires appropriations to follow the purpose,
manner, charges and liabilities specified by law. -/
structure AppropriationTerms where
  purposeDeterminedByLaw : Bool
  mannerDeterminedByLaw : Bool
  statutoryChargesObserved : Bool
  statutoryLiabilitiesObserved : Bool
  deriving Repr

/-- Article 11. These conditions concern the appropriation of State revenues. -/
def AppropriationTerms.complies (t : AppropriationTerms) : Bool :=
  t.purposeDeterminedByLaw && t.mannerDeterminedByLaw &&
    t.statutoryChargesObserved && t.statutoryLiabilitiesObserved

/-- Articles 17.1.1° and 28.4.4°. After presentation to the Dáil of the year's
receipts and expenditure estimates, the Dáil must consider them as soon as
possible. Times order the events. The promptness standard is a supplied judgment. -/
def estimatesConsidered (presented : Nat) (considered : Option Nat)
    (asSoonAsPossible : Nat → Nat → Prop) : Prop :=
  ∃ t, considered = some t ∧ presented < t ∧ asSoonAsPossible presented t

/-- Article 17.1.2°. Apply to each piece of legislation needed to implement
the year's Financial Resolutions. The exception must cover this particular case. -/
def resolutionTiming (resolutionYear enactmentYear : Nat) (specificException : Bool) : Bool :=
  specificException || resolutionYear == enactmentYear

/-- Enactment in another year requires the specific statutory exception. -/
theorem different_year_requires_exception (y z : Nat) (e : Bool) (hne : y ≠ z) :
    resolutionTiming y z e = true ↔ e = true := by
  simp [resolutionTiming, hne]

/-- Article 17.2 covers all these acts. -/
inductive Step where
  | dailVote | dailResolution | enactment
  deriving Repr

/-- Article 17.2 extends beyond State revenues. -/
inductive PublicMoney where
  | revenue | otherPublicMoney
  deriving Repr

/-- Article 17.2. The purposes are identifiers for the substantive purposes
recommended. Deciding what a particular message recommends is an input. -/
structure Message (Purpose : Type) where
  fromGovernment : Bool
  signedByTaoiseach : Bool
  receivedByDail : Bool
  recommended : List Purpose
  deriving Repr

/-- Article 17.2. All requirements must hold for the same message. -/
def Message.supports {Purpose : Type} [DecidableEq Purpose] (m : Message Purpose)
    (purpose : Purpose) : Bool :=
  m.fromGovernment && m.signedByTaoiseach && m.receivedByDail &&
    decide (purpose ∈ m.recommended)

/-- Article 17.2. Check at the time of the proposed appropriation, against
only prior messages. The restriction applies regardless of step or money type. -/
def moneyMessage {Purpose : Type} [DecidableEq Purpose] (_ : Step) (_ : PublicMoney)
    (purpose : Purpose) (prior : List (Message Purpose)) : Bool :=
  prior.any (·.supports purpose)

/-- A signature on a different recommendation cannot cure an unsigned one.
A single prior message must meet every condition for this purpose. -/
theorem matching_signed_message_iff {Purpose : Type} [DecidableEq Purpose] (step : Step)
    (funds : PublicMoney) (p : Purpose) (prior : List (Message Purpose)) :
    moneyMessage step funds p prior = true ↔
      ∃ m ∈ prior, m.fromGovernment = true ∧ m.signedByTaoiseach = true ∧
        m.receivedByDail = true ∧ p ∈ m.recommended := by
  simp [moneyMessage, Message.supports, List.any_eq_true, and_assoc]

/-- Even full compliance with Article 11 cannot replace the Article 17.2
message for a vote, resolution or law appropriating revenue. -/
theorem appropriation_terms_cannot_replace_message {Purpose : Type} [DecidableEq Purpose]
    (step : Step) (p : Purpose) (terms : AppropriationTerms) :
    (terms.complies && moneyMessage step .revenue p []) = false := by
  simp [moneyMessage]

end IeLaw.Constitution.Finance
