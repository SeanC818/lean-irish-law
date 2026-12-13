import IeLaw.Statutes.Interpretation

/-!
# Ordinary civil limitation periods

The claim types below represent the ordinary rules for actions to which the cited
provisions apply. In particular, the tort category uses the general tort rule,
the deed category covers actions on an instrument under seal within section 11(5)(a),
and the land categories cover the ordinary recovery rules for private claimants
and State authorities. Section 13 has separate rules for the foreshore and for
rights first accruing to a State authority and then passing to a private claimant.

The inputs account for the applicable accrual and expiry dates. Applying special
rules about suspension, disability, postponement, or court filing requires those
dates to be determined under the relevant provisions.
-/

namespace IeLaw.Statutes.Limitations

inductive ClaimKind where
  | simpleContract
  | ordinaryTort
  | personalInjury
  | privateLandRecovery
  | stateLandRecovery
  | deed
  deriving DecidableEq, Repr

/-- Ordinary limits in calendar years.
    * Statute of Limitations 1957, ss. 11(1)(a), 11(2)(a) and 11(5)(a)
      https://revisedacts.lawreform.ie/eli/1957/act/6/section/11/revised/en/html
    * Statute of Limitations 1957, ss. 13(1)(a) and 13(2)(a)
      https://revisedacts.lawreform.ie/eli/1957/act/6/section/13/revised/en/html
    * Land and Conveyancing Law Reform Act 2009, s. 64(3), gives a deed
      executed under that section the effect of an instrument under seal.
      https://www.irishstatutebook.ie/eli/2009/act/27/section/64/enacted/en/html
    * Statute of Limitations (Amendment) Act 1991, s. 3(1), as amended
      by Civil Liability and Courts Act 2004, s. 7(a), for personal injuries
      caused by negligence, nuisance or breach of duty within s. 3(1).
      https://revisedacts.lawreform.ie/eli/1991/act/18/section/3/revised/en/html
      https://www.irishstatutebook.ie/eli/2004/act/31/section/7/enacted/en/html -/
def limitYears : ClaimKind → Nat
  | .simpleContract | .ordinaryTort => 6
  | .personalInjury => 2
  | .privateLandRecovery | .deed => 12
  | .stateLandRecovery => 30

/-- For personal injury the period runs from accrual or the injured person's
    date of knowledge, whichever is later. The date of knowledge is supplied
    under the actual and constructive knowledge tests in the 1991 Act, s. 2.
    For land recovery, pass the date the right of action first accrued under s. 13.
    https://revisedacts.lawreform.ie/eli/1991/act/18/section/2/revised/en/html
    https://revisedacts.lawreform.ie/eli/1991/act/18/section/3/revised/en/html
    https://revisedacts.lawreform.ie/eli/1957/act/6/section/13/revised/en/html -/
def periodStart (kind : ClaimKind) (accrualDay knowledgeDay : Nat) : Nat :=
  match kind with
  | .personalInjury => max accrualDay knowledgeDay
  | _ => accrualDay

/-- The filing day is after the last day of the ordinary period.
    `lastDayOfPeriod start years` supplies the applicable calendar deadline. -/
def BarredOn (lastDayOfPeriod : Nat → Nat → Nat) (kind : ClaimKind)
    (accrualDay knowledgeDay filingDay : Nat) : Prop :=
  lastDayOfPeriod (periodStart kind accrualDay knowledgeDay) (limitYears kind) < filingDay

/-- When elapsed time is already known, a claim is barred if its full statutory
    period has expired. `expiredYears` counts anniversaries of the applicable
    period that have expired, including the final one only after its last day. -/
def BarredAfterYears (kind : ClaimKind) (expiredYears : Nat) : Prop :=
  limitYears kind ≤ expiredYears

/-- From six expired years up to twelve, ordinary tort and contract claims and
    personal injury claims are barred. Deed and both land recovery claims remain
    within their ordinary periods for the same elapsed time. -/
theorem barred_between_six_and_twelve_years (years : Nat) (hSix : 6 ≤ years) (hTwelve : years < 12) :
    BarredAfterYears .simpleContract years ∧ BarredAfterYears .ordinaryTort years ∧
    BarredAfterYears .personalInjury years ∧ ¬ BarredAfterYears .deed years ∧
    ¬ BarredAfterYears .privateLandRecovery years ∧ ¬ BarredAfterYears .stateLandRecovery years := by
  simp only [BarredAfterYears, limitYears]
  omega

/-- From twelve expired years up to thirty, only ordinary State land recovery
    remains within its period among the modelled claim types. -/
theorem only_state_land_recovery_within_limit (kind : ClaimKind) (years : Nat)
    (hTwelve : 12 ≤ years) (hThirty : years < 30) :
    ¬ BarredAfterYears kind years ↔ kind = .stateLandRecovery := by
  cases kind <;> simp [BarredAfterYears, limitYears] <;> omega

/-- For personal injuries, later knowledge moves the starting date to the day of
    knowledge. Filing on the resulting last day is within the period, and filing
    the next day is beyond it. -/
theorem personal_injury_later_knowledge_boundary (lastDayOfPeriod : Nat → Nat → Nat)
    (accrualDay knowledgeDay : Nat) (h : accrualDay ≤ knowledgeDay) :
    ¬ BarredOn lastDayOfPeriod .personalInjury accrualDay knowledgeDay
      (lastDayOfPeriod knowledgeDay 2) ∧
    BarredOn lastDayOfPeriod .personalInjury accrualDay knowledgeDay
      (lastDayOfPeriod knowledgeDay 2 + 1) := by
  simp [BarredOn, periodStart, limitYears, Nat.max_eq_right h]

/-- Link to Interpretation Act 2005 s. 18(h) (`IeLaw.Statutes.Interpretation.InPeriod`):
    for any filing on or after the limitation start day, the filing falls within
    the inclusive statutory window iff the claim is not barred. -/
theorem within_interpretation_period_iff_not_barred
    (lastDayOfPeriod : Nat → Nat → Nat) (kind : ClaimKind)
    (accrualDay knowledgeDay filingDay : Nat)
    (hAfterStart : periodStart kind accrualDay knowledgeDay ≤ filingDay) :
    IeLaw.Statutes.Interpretation.InPeriod
      (periodStart kind accrualDay knowledgeDay)
      (lastDayOfPeriod (periodStart kind accrualDay knowledgeDay) (limitYears kind))
      filingDay ↔
      ¬ BarredOn lastDayOfPeriod kind accrualDay knowledgeDay filingDay := by
  unfold IeLaw.Statutes.Interpretation.InPeriod BarredOn
  omega

/-- Link to Rules of the Superior Courts O. 122 r. 3 (`TimelyOnNextOpenDay`):
    a filing saved by the closed-office extension occurs strictly after the ordinary
    calendar expiry day, so the ordinary bar would otherwise have bitten. -/
theorem closed_office_extension_rescues_post_expiry_filing
    (lastDayOfPeriod : Nat → Nat → Nat) (kind : ClaimKind)
    (accrualDay knowledgeDay actDay : Nat)
    (isOpen : Nat → Prop) (closurePreventsAct : Prop)
    (hExt : IeLaw.Statutes.Interpretation.TimelyOnNextOpenDay isOpen closurePreventsAct
      (lastDayOfPeriod (periodStart kind accrualDay knowledgeDay) (limitYears kind)) actDay) :
    BarredOn lastDayOfPeriod kind accrualDay knowledgeDay actDay := by
  exact hExt.2.2.1

end IeLaw.Statutes.Limitations
