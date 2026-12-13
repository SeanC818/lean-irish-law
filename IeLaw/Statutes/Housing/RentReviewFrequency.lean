/-!
# IeLaw.Statutes.Housing.RentReviewFrequency

Frequency of rent reviews under **ss. 20 and 20B of the Residential Tenancies Act 2004
(No. 27 of 2004)** as revised (LRC Revised Act up to date as of 13 October 2026:
`https://revisedacts.lawreform.ie/eli/2004/act/27/section/20/revised/en/html` and
`.../section/20B/revised/en/html`; RTB:
`https://rtb.ie/renting/setting-and-reviewing-private-rents/` and
`https://rtb.ie/rtb-rent-calculator/`):

- **s. 20(1)**: a review of rent may not occur more frequently than once in each period of
  12 months, nor in the 12 months beginning on the commencement of the tenancy.
  **s. 20(2)**: this overrides any contrary lease term.
- **s. 20(3)**: an early review is allowed where a substantial change in the nature of the
  accommodation (s. 19(5A)) has occurred and the rent would then differ from the market rent
  at the time of the last review or commencement.
- **s. 20(4) to (6)** (transitional, as substituted 20 June 2025 by the Residential Tenancies
  (Amendment) Act 2025 (5/2025)): during the "relevant period" (ending two years after that
  Act's commencement, i.e. 20 June 2027), the 12-month references in s. 20(1) are read as
  24 months for tenancies in areas that became a Rent Pressure Zone within that period;
  since 20 June 2025 the whole country is covered, so for such tenancies the first review
  cannot happen until 24 months after the rent was last set or reviewed, and after the first
  review rent can be reviewed once every 12 months.
- **s. 20B** (inserted 1 March 2026 by the Residential Tenancies (Miscellaneous Provisions)
  Act 2026 (3/2026), s. 9): tenancies to which s. 24C applied immediately before 1 March 2026
  keep that rule (s. 20B(1)); a tenancy commencing on or after 1 March 2026 is reviewed under
  the plain 12-month rule (s. 20B(2)).

Time is modelled in whole months (`Nat`, 1 year = 12 months).
-/

namespace IeLaw.Statutes.Housing.RentReviewFrequency

/-- The standard review gap, s. 20(1): 12 months. -/
def standardGapMonths : Nat := 12

/-- The transitional gap for tenancies in areas that became an RPZ within the relevant
    period, s. 20(4) to (6): 24 months. -/
def legacyGapMonths : Nat := 24

/-- The gap that applies to a tenancy, combining s. 20(4)-(6) with s. 20B: a tenancy
    commencing on or after 1 March 2026 always gets the plain 12-month rule (s. 20B(2));
    an older tenancy in an area that became an RPZ within the relevant period gets 24 months
    until that period ends (20 June 2027), otherwise 12. -/
def gapFor (commencedOnOrAfter1Mar2026 areaBecameRPZWithinRelevantPeriod : Bool) : Nat :=
  if commencedOnOrAfter1Mar2026 then standardGapMonths
  else if areaBecameRPZWithinRelevantPeriod then legacyGapMonths
  else standardGapMonths

/-- s. 20(1): a review is allowed only once the gap has elapsed since the last setting or
    review AND since the commencement of the tenancy. -/
@[reducible]
def reviewAllowed (gap sinceLastSetting sinceCommencement : Nat) : Prop :=
  gap ≤ sinceLastSetting ∧ gap ≤ sinceCommencement

/-- s. 20(3): a substantial change in the nature of the accommodation (s. 19(5A)) that would
    change the market rent allows a review before the gap has elapsed. -/
@[reducible]
def reviewAllowedAfterSubstantialChange (gap sinceLastSetting sinceCommencement : Nat)
    (substantialChange : Bool) (rentWouldDifferFromMarket : Bool) : Prop :=
  (substantialChange = true ∧ rentWouldDifferFromMarket = true) ∨
    reviewAllowed gap sinceLastSetting sinceCommencement

/-- The 12-month cliff: at 11 months since the last setting no review; at 12 months yes.
    The same gap applies since commencement. -/
theorem review_cliff :
    ¬ reviewAllowed standardGapMonths 11 12 ∧
    ¬ reviewAllowed standardGapMonths 12 11 ∧
    reviewAllowed standardGapMonths 12 12 := by
  decide

/-- Once a review is allowed, waiting longer keeps it allowed (monotonicity). -/
theorem review_allowed_persists (gap sinceLast sinceComm : Nat)
    (h : reviewAllowed gap sinceLast sinceComm) :
    reviewAllowed gap (sinceLast + 1) (sinceComm + 1) := by
  unfold reviewAllowed at h ⊢
  omega

/-- The legacy 24-month gap implies the standard 12-month gap: a tenancy that may be reviewed
    under the transitional rule may certainly be reviewed under the standard rule. -/
theorem legacy_gap_implies_standard (sinceLast sinceComm : Nat)
    (h : reviewAllowed legacyGapMonths sinceLast sinceComm) :
    reviewAllowed standardGapMonths sinceLast sinceComm := by
  simp only [reviewAllowed, legacyGapMonths, standardGapMonths] at h ⊢
  omega

theorem gap_for_rules :
    gapFor true false = 12 ∧ gapFor true true = 12 ∧
    gapFor false true = 24 ∧ gapFor false false = 12 := by
  decide

/-- s. 20(3): the substantial-change exception needs BOTH a substantial change and a rent
    that would differ from market rent; with neither, an early review is not allowed. -/
theorem substantial_change_needs_both_conditions :
    reviewAllowedAfterSubstantialChange 12 3 3 true true ∧
    ¬ reviewAllowedAfterSubstantialChange 12 3 3 true false ∧
    ¬ reviewAllowedAfterSubstantialChange 12 3 3 false true := by
  decide

/-- s. 20(2): the statutory gap overrides the lease, so a lease term purporting to allow more
    frequent reviews does not change `reviewAllowed`. Modelled by the gap being a fixed
    constant, not a parameter of the tenancy agreement: the 12-month rule holds for every
    tenancy that is not under the legacy 24-month reading. -/
theorem standard_gap_is_statutory :
    standardGapMonths = 12 ∧ legacyGapMonths = 24 ∧ standardGapMonths ≤ legacyGapMonths := by
  decide

end IeLaw.Statutes.Housing.RentReviewFrequency
