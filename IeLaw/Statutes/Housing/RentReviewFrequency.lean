/-!
# IeLaw.Statutes.Housing.RentReviewFrequency

Frequency of rent reviews under **ss. 20, 20A and 20B of the Residential Tenancies Act 2004
(No. 27 of 2004)** as revised, with **s. 24C** as saved by s. 20B(1) (LRC Revised Act,
consolidation updated to 25 September 2026 and stated up to date as of 7 December 2026:
`https://revisedacts.lawreform.ie/eli/2004/act/27/section/20/revised/en/html`,
`.../section/20A/revised/en/html`, `.../section/20B/revised/en/html`; text of s. 24C as
substituted by the Planning and Development Act 2024 (34/2024), s. 634(e):
`https://www.irishstatutebook.ie/eli/2024/act/34/section/634/enacted/en/html`; RTB:
`https://rtb.ie/renting/setting-and-reviewing-private-rents/`):

- **s. 20(1)**: a review may not occur more than once in each period of 12 months, nor in the
  12 months beginning on the commencement of the tenancy. **s. 20(2)**: this has effect
  despite any contrary lease term.
- **s. 20(3)**: an earlier review is allowed where a substantial change in the nature of the
  accommodation (s. 19(5A)) has occurred and the rent would, because of it, differ from the
  market rent at the time of the last review or commencement.
- **s. 20(4) to (6)**: during the "relevant period", which ends two years after the
  Residential Tenancies (Amendment) Act 2025 came into operation (20 June 2027), the 12-month
  references in s. 20(1) and (3) are read as 24 months. From the following day they cease to
  have effect.
- **Saved s. 24C** (s. 20B(1)): for a tenancy in a Rent Pressure Zone that commenced before the
  area's designation date (the s. 19(7) relevant date or the date the s. 24A order came into
  operation), the **first** review after that date is carried out under s. 20, so with the
  24-month reading while the relevant period runs; every later review is carried out as if
  s. 20(4) to (6) had not been enacted (12 months). A tenancy commencing on or after the
  designation date is reviewed on the 12-month rule from the start. The whole country has
  been a Rent Pressure Zone since 20 June 2025, so a tenancy commenced in July 2025 does not
  wait 24 months.
- **s. 20B(2)**: a tenancy commencing on or after 1 March 2026 is reviewed as if s. 20(4) to (6)
  had not been enacted.
- **s. 20A**: for a dwelling referred to in s. 3(4) (approved housing body dwellings), the
  review follows the tenancy agreement; only if the agreement makes no provision may either
  party require a review, not more than once in any 12-month period. The s. 20(2) override of
  the lease is therefore a rule for ordinary s. 20 tenancies only.

Dates are `Nat` in `yyyymmdd` form (20 June 2025 = 20250620); for valid dates numeric order is
calendar order. Gaps are in whole months. The gap function covers reviews on or after
1 March 2026 and returns `none` for earlier reviews, which earlier versions of s. 24C governed.
-/

namespace IeLaw.Statutes.Housing.RentReviewFrequency

/-- The standard review gap, s. 20(1): 12 months. -/
def standardGapMonths : Nat := 12

/-- The s. 20(4) reading during the relevant period: 24 months. -/
def legacyGapMonths : Nat := 24

/-- Last day of the s. 20(6) relevant period: two years after the 2025 Act came into operation
    on 20 June 2025. -/
def relevantPeriodEnd : Nat := 20270620

/-- 1 March 2026: commencement of the 2026 Act changes (S.I. No. 67 of 2026). -/
def march2026 : Nat := 20260301

/-- The review gap for an ordinary s. 20 tenancy (not a s. 3(4) dwelling), for a review on or
    after 1 March 2026:
    - commenced on or after 1 March 2026: 12 (s. 20B(2));
    - review after 20 June 2027: 12 (s. 20(5));
    - commenced before the area's designation date and this is the first review since that
      date: 24 (saved s. 24C(1)(a) with s. 20(4));
    - otherwise 12 (saved s. 24C(1)(b) and (2)).
    `designationDate` is the date the area became a Rent Pressure Zone (20 June 2025 at the
    latest for any area). -/
def gapFor (commenced designationDate reviewDate : Nat) (firstReviewSinceDesignation : Bool) :
    Option Nat :=
  if reviewDate < march2026 then none
  else if march2026 ≤ commenced then some standardGapMonths
  else if relevantPeriodEnd < reviewDate then some standardGapMonths
  else if commenced < designationDate && firstReviewSinceDesignation then some legacyGapMonths
  else some standardGapMonths

/-- s. 20(1): a review is allowed only once the gap has elapsed since the last setting or
    review AND since the commencement of the tenancy. -/
@[reducible]
def reviewAllowed (gap sinceLastSetting sinceCommencement : Nat) : Prop :=
  gap ≤ sinceLastSetting ∧ gap ≤ sinceCommencement

/-- s. 20(3): a substantial change in the nature of the accommodation (s. 19(5A)) that would
    make the rent differ from the market rent at the last review or commencement allows a
    review before the gap has elapsed. -/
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

/-- Once a review is allowed, waiting longer keeps it allowed. -/
theorem review_allowed_persists (gap sinceLast sinceComm : Nat)
    (h : reviewAllowed gap sinceLast sinceComm) :
    reviewAllowed gap (sinceLast + 1) (sinceComm + 1) := by
  unfold reviewAllowed at h ⊢
  omega

/-- A review allowed under the 24-month reading is allowed under the 12-month rule. -/
theorem legacy_gap_implies_standard (sinceLast sinceComm : Nat)
    (h : reviewAllowed legacyGapMonths sinceLast sinceComm) :
    reviewAllowed standardGapMonths sinceLast sinceComm := by
  simp only [reviewAllowed, legacyGapMonths, standardGapMonths] at h ⊢
  omega

/-- The 24-month gap needs all three: a tenancy older than the designation, the first review
    since designation, and a review within the relevant period.
    - A January 2024 tenancy, area designated 20 June 2025, first review in December 2026: 24.
    - The same tenancy at its second review: 12.
    - The same first review in July 2027, after the relevant period: 12.
    - A tenancy commenced 1 July 2025, after the June 2025 designation: 12.
    - A tenancy commenced on or after 1 March 2026: 12.
    - A review before 1 March 2026: outside this model. -/
theorem gap_for_rules :
    gapFor 20240115 20250620 20261201 true = some 24 ∧
    gapFor 20240115 20250620 20261201 false = some 12 ∧
    gapFor 20240115 20250620 20270701 true = some 12 ∧
    gapFor 20250701 20250620 20260701 true = some 12 ∧
    gapFor 20260401 20250620 20270401 true = some 12 ∧
    gapFor 20240115 20250620 20251201 true = none := by
  decide

/-- The sunset: after 20 June 2027 every gap this model returns is 12 months. -/
theorem gap_after_relevant_period (commenced designation reviewDate : Nat) (first : Bool)
    (h : relevantPeriodEnd < reviewDate) :
    gapFor commenced designation reviewDate first = some 12 := by
  unfold gapFor relevantPeriodEnd march2026 standardGapMonths at *
  have h1 : ¬ reviewDate < 20260301 := by omega
  simp only [h1, ite_false, h, ite_true]
  split <;> rfl

/-- s. 20(3): the substantial-change exception needs BOTH a substantial change and a rent that
    would differ from market rent. -/
theorem substantial_change_needs_both_conditions :
    reviewAllowedAfterSubstantialChange 12 3 3 true true ∧
    ¬ reviewAllowedAfterSubstantialChange 12 3 3 true false ∧
    ¬ reviewAllowedAfterSubstantialChange 12 3 3 false true := by
  decide

/-- s. 20A: review of rent for a s. 3(4) dwelling. Where the tenancy agreement provides for
    review, it governs (`agreementPermitsNow`); otherwise either party may require a review,
    not more than once in any 12 months (whole months since the last such review). -/
def ahbReviewAllowed (agreementProvidesForReview agreementPermitsNow : Bool)
    (monthsSinceLastReview : Nat) : Bool :=
  if agreementProvidesForReview then agreementPermitsNow
  else decide (12 ≤ monthsSinceLastReview)

/-- The lease override is scoped: for an ordinary tenancy a lease cannot bring a review
    forward to month 6 (s. 20(1), (2)), while for a s. 3(4) dwelling whose agreement provides
    for a review at month 6, the agreement governs (s. 20A(1)); without such a provision the
    12-month fallback applies (s. 20A(2), (3)). -/
theorem lease_governs_only_for_s3_4_dwellings :
    ¬ reviewAllowed standardGapMonths 6 6 ∧
    ahbReviewAllowed true true 6 = true ∧
    ahbReviewAllowed false false 6 = false ∧
    ahbReviewAllowed false false 12 = true := by
  decide

end IeLaw.Statutes.Housing.RentReviewFrequency
