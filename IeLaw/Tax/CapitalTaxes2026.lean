import IeLaw.Constitution.Finance
import IeLaw.Constitution.Rights

/-!
# IeLaw.Tax.CapitalTaxes2026

Standard Irish capital taxes in 2026. Inputs are in whole euro cents. Exact percentage
calculations return hundredths of a cent, so a charge of 1% on one cent is represented by 1.

## Capital Gains Tax (CGT)
The standard individual CGT rate was 33% for disposals up to and including 6 October 2026
and 31% for disposals on or after 7 October 2026 (Budget 2027 Dáil Financial Resolution
of 6 October 2026). Development land remains at 33% in both periods.
The €1,270 annual personal exemption is per individual per tax year and is not transferable
between spouses or civil partners. The calculation takes net chargeable gains after allowable
losses in one rate period and asset class; allocation across rate periods and special reliefs
are outside the model.
Sources (checked 13 December 2026):
- Taxes Consolidation Act 1997, ss. 28 and 601:
  https://www.irishstatutebook.ie/eli/1997/act/39/section/601/enacted/en/html
- Dáil Éireann Financial Resolution of 6 October 2026 (Budget 2027):
  https://www.oireachtas.ie/en/debates/debate/dail/2026-10-06/16/
- Revenue CGT calculation guidance:
  https://www.revenue.ie/en/gains-gifts-and-inheritance/transfering-an-asset/how-to-calculate-CGT.aspx

## Capital Acquisitions Tax (CAT)
CAT is charged at 33% on taxable gifts and inheritances exceeding the cumulative lifetime
group threshold (aggregating same-group benefits since 5 December 1991) under Schedule 2
of the Capital Acquisitions Tax Consolidation Act 2003.
- Through 6 October 2026 (Finance Act 2024 s. 99): Group A €400,000, Group B €40,000, Group C €20,000.
- From 7 October 2026 (Budget 2027 Dáil Financial Resolution of 6 October 2026):
  Group A €420,000, Group B €44,000, Group C €22,000.
Under CATCA 2003 s. 69 (as amended by Finance Act 2003), the small gift exemption exempts the
first €3,000 of lifetime gifts taken by a donee from any one disponer in a calendar year,
without eroding lifetime group thresholds. It applies to gifts only, not inheritances.
Group classification, spouse/civil partner exemption, reliefs and credits are outside the model.
Sources (checked 13 December 2026):
- Capital Acquisitions Tax Consolidation Act 2003, s. 69:
  https://www.irishstatutebook.ie/eli/2003/act/1/section/69/enacted/en/html
- Finance Act 2024, s. 99:
  https://www.irishstatutebook.ie/eli/2024/act/43/section/99/enacted/en/html
- Dáil Éireann Financial Resolution of 6 October 2026 (Budget 2027):
  https://www.oireachtas.ie/en/debates/debate/dail/2026-10-06/11/
- Revenue CAT thresholds, aggregation and small gift guidance:
  https://www.revenue.ie/en/gains-gifts-and-inheritance/cat-thresholds-rates-and-aggregation-rules/cat-thresholds.aspx
  https://www.revenue.ie/en/gains-gifts-and-inheritance/cat-thresholds-rates-and-aggregation-rules/cat-aggregation-rules.aspx
  https://www.revenue.ie/en/gains-gifts-and-inheritance/gift-and-inheritance-tax-cat/how-do-you-calculate-cat.aspx

## Stamp Duty
Covers ordinary residential sales, non-residential property sales and mixed-use apportionment
under Schedule 1 of the Stamp Duties Consolidation Act 1999.
- Ordinary residential (Finance Act 2024 s. 90; retained by Finance Act 2025 s. 80):
  1% up to €1,000,000; 2% from €1,000,001 to €1,500,000; 6% over €1,500,000.
  Rounded down to the whole euro.
- Non-residential property: 7.5% flat rate on the entire consideration, rounded down to the whole euro.
- Mixed-use property: apportioned between residential and non-residential portions.
Higher bulk-purchase rates (15% under s. 31E for 10 or more relevant residential units in
12 months), apartment-block rules and reliefs are outside the model.
Sources (checked 13 December 2026):
- Finance Act 2025, s. 80:
  https://www.irishstatutebook.ie/eli/2025/act/18/section/80/enacted/en/html
- Revenue Stamp Duty residential and non-residential rates:
  https://www.revenue.ie/en/property/stamp-duty/residential-property/rates.aspx
  https://www.revenue.ie/en/property/stamp-duty/non-residential-property/rates.aspx
-/

namespace IeLaw.Tax.CapitalTaxes2026

open IeLaw.Constitution.Finance
open IeLaw.Constitution.Rights

/-! ### Capital Gains Tax (CGT) -/

/-- Select by disposal date for CGT or by the date the gift or inheritance is taken for CAT. -/
inductive RatePeriod where
  | throughOctober6
  | fromOctober7
  deriving DecidableEq, Repr

/-- Standard chargeable assets vs development land (which stayed at 33% from 7 October 2026). -/
inductive CgtAssetKind where
  | standard
  | developmentLand
  deriving DecidableEq, Repr

/-- CGT percentage rate for the given period and asset kind. -/
def cgtRate : RatePeriod → CgtAssetKind → Nat
  | .throughOctober6, _ => 33
  | .fromOctober7, .standard => 31
  | .fromOctober7, .developmentLand => 33

/-- Standard individual CGT rate (33% through 6 October 2026, 31% from 7 October 2026). -/
def standardCgtRate (period : RatePeriod) : Nat :=
  cgtRate period .standard

/-- Annual personal CGT exemption: €1,270 per individual per tax year (TCA 1997 s. 601). -/
def cgtAnnualExemptionCents : Nat := 127_000

/-- Exact CGT in hundredths of a cent for net chargeable gains in one rate period and asset kind. -/
def cgtHundredthsOfCent (period : RatePeriod) (kind : CgtAssetKind) (netGainsCents : Nat) : Nat :=
  (netGainsCents - cgtAnnualExemptionCents) * cgtRate period kind

/-- Exact standard-rate CGT in hundredths of a cent. -/
def standardCgtHundredthsOfCent (period : RatePeriod) (netGainsCents : Nat) : Nat :=
  cgtHundredthsOfCent period .standard netGainsCents

theorem standard_cgt_monotone (period : RatePeriod) {a b : Nat} (h : a ≤ b) :
    standardCgtHundredthsOfCent period a ≤ standardCgtHundredthsOfCent period b := by
  exact Nat.mul_le_mul_right _ (Nat.sub_le_sub_right h _)

/-- Net gains at or below the €1,270 annual exemption owe zero CGT in any period or asset class. -/
theorem cgt_within_exemption_zero (period : RatePeriod) (kind : CgtAssetKind)
    (netGainsCents : Nat) (h : netGainsCents ≤ cgtAnnualExemptionCents) :
    cgtHundredthsOfCent period kind netGainsCents = 0 := by
  unfold cgtHundredthsOfCent
  have hsub : netGainsCents - cgtAnnualExemptionCents = 0 := Nat.sub_eq_zero_of_le h
  simp [hsub]

/-- Disposing of a standard asset on or after 7 October 2026 saves exactly 2% of taxable gain
    above the €1,270 annual exemption, while development land sees no rate cut. -/
theorem cgt_oct7_rate_cut_comparison (netGainsCents : Nat) :
    standardCgtHundredthsOfCent .throughOctober6 netGainsCents =
      standardCgtHundredthsOfCent .fromOctober7 netGainsCents +
        2 * (netGainsCents - cgtAnnualExemptionCents) ∧
    cgtHundredthsOfCent .throughOctober6 .developmentLand netGainsCents =
      cgtHundredthsOfCent .fromOctober7 .developmentLand netGainsCents := by
  simp only [standardCgtHundredthsOfCent, cgtHundredthsOfCent, cgtRate]
  constructor
  · omega
  · trivial

/-- Worked example: €11,270 net standard gain yields €10,000 taxable gain, so €3,300 CGT through
    6 October 2026 and €3,100 CGT from 7 October 2026. -/
theorem cgt_worked_example_11270 :
    standardCgtHundredthsOfCent .throughOctober6 1_127_000 = 33_000_000 ∧
    standardCgtHundredthsOfCent .fromOctober7 1_127_000 = 31_000_000 := by
  decide

/-! ### Capital Acquisitions Tax (CAT) -/

inductive CatGroup where
  | a | b | c
  deriving DecidableEq, Repr

/-- Whether a benefit is a lifetime gift or an inheritance (matters for s. 69 small gift exemption). -/
inductive CatBenefitKind where
  | gift
  | inheritance
  deriving DecidableEq, Repr

/-- CAT lifetime group thresholds in cents. -/
def catThresholdCents : RatePeriod → CatGroup → Nat
  | .throughOctober6, .a => 40_000_000
  | .throughOctober6, .b => 4_000_000
  | .throughOctober6, .c => 2_000_000
  | .fromOctober7, .a => 42_000_000
  | .fromOctober7, .b => 4_400_000
  | .fromOctober7, .c => 2_200_000

/-- CATCA 2003 s. 69 small gift exemption: €3,000 per disponer per calendar year (gifts only). -/
def smallGiftExemptionCents : Nat := 300_000

/-- Taxable benefit after applying the €3,000 small gift exemption to a single-disponer gift
    in a calendar year. Inheritances receive no small gift exemption. -/
def taxableBenefitAfterSmallGift (kind : CatBenefitKind) (grossBenefitCents : Nat) : Nat :=
  match kind with
  | .gift => grossBenefitCents - smallGiftExemptionCents
  | .inheritance => grossBenefitCents

/-- Apply 33% to the current taxable benefit above the unused same-group threshold. -/
def catHundredthsOfCent (period : RatePeriod) (group : CatGroup)
    (priorCents benefitCents : Nat) : Nat :=
  (benefitCents - (catThresholdCents period group - priorCents)) * 33

/-- Full CAT calculation on a single benefit from one disponer, including s. 69 small gift relief. -/
def catOnBenefitHundredthsOfCent (period : RatePeriod) (group : CatGroup)
    (kind : CatBenefitKind) (priorCents grossBenefitCents : Nat) : Nat :=
  catHundredthsOfCent period group priorCents (taxableBenefitAfterSmallGift kind grossBenefitCents)

theorem cat_monotone (period : RatePeriod) (group : CatGroup) {prior prior' benefit benefit' : Nat}
    (hPrior : prior ≤ prior') (hBenefit : benefit ≤ benefit') :
    catHundredthsOfCent period group prior benefit ≤
      catHundredthsOfCent period group prior' benefit' := by
  unfold catHundredthsOfCent
  omega

/-- A lifetime gift of €3,000 or less from one disponer in a calendar year owes zero CAT
    regardless of prior lifetime aggregation (CATCA 2003 s. 69). -/
theorem small_gift_fully_exempt (period : RatePeriod) (group : CatGroup)
    (priorCents grossGiftCents : Nat) (h : grossGiftCents ≤ smallGiftExemptionCents) :
    catOnBenefitHundredthsOfCent period group .gift priorCents grossGiftCents = 0 := by
  unfold catOnBenefitHundredthsOfCent taxableBenefitAfterSmallGift catHundredthsOfCent
  have hsub : grossGiftCents - smallGiftExemptionCents = 0 := Nat.sub_eq_zero_of_le h
  simp [hsub]

/-- When a donee's lifetime threshold is already exhausted, a €3,000 lifetime gift owes €0 CAT
    whereas a €3,000 inheritance owes €990 CAT (33% of €3,000). -/
theorem inheritance_gets_no_small_gift_exemption (period : RatePeriod) (group : CatGroup) :
    catOnBenefitHundredthsOfCent period group .gift (catThresholdCents period group) 300_000 = 0 ∧
    catOnBenefitHundredthsOfCent period group .inheritance
      (catThresholdCents period group) 300_000 = 9_900_000 := by
  cases period <;> cases group <;> decide

/-- Raising all three CAT thresholds on 7 October 2026 never increases CAT liability. -/
theorem cat_oct7_threshold_increase_nonincreasing_tax (group : CatGroup)
    (priorCents benefitCents : Nat) :
    catHundredthsOfCent .fromOctober7 group priorCents benefitCents ≤
      catHundredthsOfCent .throughOctober6 group priorCents benefitCents := by
  cases group <;> simp only [catHundredthsOfCent, catThresholdCents] <;> omega

/-! ### Stamp Duty -/

def firstStampBandCents : Nat := 100_000_000
def secondStampBandCents : Nat := 150_000_000

/-- Exact ordinary residential duty before the statutory whole-euro rounding. -/
def residentialStampHundredthsOfCent (considerationCents : Nat) : Nat :=
  min considerationCents firstStampBandCents +
    2 * min (considerationCents - firstStampBandCents)
      (secondStampBandCents - firstStampBandCents) +
    6 * (considerationCents - secondStampBandCents)

/-- Payable residential schedule amount in whole euros. One euro is 10,000 hundredths of a cent. -/
def residentialStampDutyEuro (considerationCents : Nat) : Nat :=
  residentialStampHundredthsOfCent considerationCents / 10_000

/-- Non-residential flat rate (7.5%) payable in whole euros, rounded down.
    Since 7.5% = 75 / 1,000 and 1 euro = 100 cents, whole-euro duty is `(cents * 75) / 100_000`. -/
def nonResidentialStampDutyEuro (considerationCents : Nat) : Nat :=
  (considerationCents * 75) / 100_000

/-- Mixed-use property stamp duty: residential portion at tiered residential rates plus
    non-residential portion at the 7.5% flat rate. -/
def mixedUseStampDutyEuro (residentialCents nonResidentialCents : Nat) : Nat :=
  residentialStampDutyEuro residentialCents + nonResidentialStampDutyEuro nonResidentialCents

/-- Highest percentage rate reached at the upper end of an increase in residential consideration. -/
def stampMarginalRate (upperConsiderationCents : Nat) : Nat :=
  if upperConsiderationCents ≤ firstStampBandCents then 1
  else if upperConsiderationCents ≤ secondStampBandCents then 2
  else 6

theorem residential_stamp_monotone {a b : Nat} (h : a ≤ b) :
    residentialStampHundredthsOfCent a ≤ residentialStampHundredthsOfCent b := by
  simp only [residentialStampHundredthsOfCent]
  omega

theorem residential_stamp_duty_monotone {a b : Nat} (h : a ≤ b) :
    residentialStampDutyEuro a ≤ residentialStampDutyEuro b :=
  Nat.div_le_div_right (residential_stamp_monotone h)

theorem non_residential_stamp_monotone {a b : Nat} (h : a ≤ b) :
    nonResidentialStampDutyEuro a ≤ nonResidentialStampDutyEuro b := by
  unfold nonResidentialStampDutyEuro
  exact Nat.div_le_div_right (Nat.mul_le_mul_right 75 h)

/-- Because the top residential marginal rate is 6% and non-residential is a flat 7.5%,
    non-residential stamp duty is never less than ordinary residential stamp duty for the
    same consideration. -/
theorem non_residential_ge_residential (considerationCents : Nat) :
    residentialStampDutyEuro considerationCents ≤ nonResidentialStampDutyEuro considerationCents := by
  unfold residentialStampDutyEuro nonResidentialStampDutyEuro
  have hbound : residentialStampHundredthsOfCent considerationCents * 10 ≤
      considerationCents * 75 := by
    simp only [residentialStampHundredthsOfCent, firstStampBandCents, secondStampBandCents]
    omega
  have hdiv : (residentialStampHundredthsOfCent considerationCents * 10) / 100_000 ≤
      (considerationCents * 75) / 100_000 := Nat.div_le_div_right hbound
  have heq : residentialStampHundredthsOfCent considerationCents / 10_000 =
      (residentialStampHundredthsOfCent considerationCents * 10) / 100_000 := by
    omega
  omega

/-- The exact residential charge on an added euro is at most the highest marginal rate it reaches,
    including when the increase crosses a band boundary. -/
theorem residential_stamp_one_euro_bound (cents : Nat) :
    residentialStampHundredthsOfCent (cents + 100) ≤
      residentialStampHundredthsOfCent cents + 100 * stampMarginalRate (cents + 100) := by
  have hband : firstStampBandCents ≤ secondStampBandCents := by decide
  unfold residentialStampHundredthsOfCent stampMarginalRate
  by_cases h1 : cents + 100 ≤ firstStampBandCents
  · simp only [h1, ↓reduceIte]; omega
  · by_cases h2 : cents + 100 ≤ secondStampBandCents
    · simp only [h1, h2, ↓reduceIte]; omega
    · simp only [h1, h2, ↓reduceIte]; omega

/-- The same increase can cross at most one whole-euro rounding boundary. -/
theorem residential_stamp_duty_one_euro_bound (cents : Nat) :
    residentialStampDutyEuro (cents + 100) ≤ residentialStampDutyEuro cents + 1 := by
  have h := residential_stamp_one_euro_bound cents
  unfold residentialStampDutyEuro
  unfold stampMarginalRate at h
  split at h <;> (try split at h) <;> omega

/-- From €1,500,016 to €1,500,017, the exact charge rises by six cents and the
    amount payable rises by one euro because of rounding. -/
theorem residential_stamp_rounding_example :
    residentialStampHundredthsOfCent 150_001_700 =
      residentialStampHundredthsOfCent 150_001_600 + 600 ∧
    residentialStampDutyEuro 150_001_700 = residentialStampDutyEuro 150_001_600 + 1 := by
  decide

/-- Worked non-residential example: €1,000,000 commercial purchase owes €75,000 stamp duty
    versus €10,000 for an ordinary €1,000,000 residential purchase. -/
theorem stamp_duty_one_million_comparison :
    residentialStampDutyEuro 100_000_000 = 10_000 ∧
    nonResidentialStampDutyEuro 100_000_000 = 75_000 := by
  decide

/-! ### Constitutional links (Articles 11, 17.1.2° and 43) -/

/-- Article 11: CGT, CAT and Stamp Duty receipts paid into the Central Fund without a statutory
    exception satisfy the single-fund rule (`oneFund`). -/
theorem capital_tax_receipts_satisfy_art11 :
    oneFund [
      { destination := .centralFund, exceptionByLaw := false },
      { destination := .centralFund, exceptionByLaw := false },
      { destination := .centralFund, exceptionByLaw := false }
    ] = true := by
  decide

/-- Article 17.1.2°: legislation enacting the Dáil Financial Resolutions of 6 October 2026
    within the 2026 financial year complies with the same-year rule without needing a specific
    statutory exception. -/
theorem october_2026_resolution_art17_timing :
    resolutionTiming 2026 2026 false = true := by
  decide

/-- Article 43: capital taxes delimit the exercise of property rights without abolishing private
    ownership or the general right to transfer, bequeath and inherit; under Art. 43.2.2°, their
    validity reduces to whether the delimitation reconciles with the common good. -/
theorem capital_taxes_art43_delimitation (reconcilesWithCommonGood : Prop) :
    art43Valid {
      abolishesPrivateOwnership := false
      abolishesGeneralRightToTransferBequeathInherit := false
      delimitsExercise := true
      reconcilesWithCommonGood := reconcilesWithCommonGood
    } ↔ reconcilesWithCommonGood :=
  art43_delimitation_valid_iff_common_good reconcilesWithCommonGood

end IeLaw.Tax.CapitalTaxes2026
