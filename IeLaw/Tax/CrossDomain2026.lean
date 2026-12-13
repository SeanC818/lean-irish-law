import IeLaw.Tax.TakeHome2026
import IeLaw.Tax.IncomeTaxStatus2026
import IeLaw.Tax.PRSIClassS2026
import IeLaw.Statutes.Employment.NationalMinimumWage2000
import IeLaw.Statutes.Employment.RedundancyPayments
import IeLaw.Statutes.Housing.RentCap2026

/-!
# IeLaw.Tax.CrossDomain2026

Cross-domain links connecting employment, housing and tax modules for 2026:

1. **National Minimum Wage 2026 -> 2026 PAYE Take-Home Pay**:
   Feeds `NationalMinimumWage2000.adultRate2026Cents` (€14.15/hr) into
   `TakeHome2026.takeHomeCents` for a full-time 39-hour week (52 weeks = €28,696.20/yr)
   and proves that full-time minimum-wage workers sit cleanly above the €22,100 threshold
   where every €1 raise increases take-home pay.
2. **Statutory Redundancy -> Income Tax / USC / PRSI Exemption (TCA 1997 s. 203)**:
   Under Taxes Consolidation Act 1997, s. 203, statutory redundancy lump sums calculated
   under the Redundancy Payments Acts are 100% exempt from income tax, USC and PRSI.
   Source: Revenue, "Termination payments — Statutory redundancy",
   https://www.revenue.ie/en/employing-people/what-constitutes-pay/termination-payments/index.aspx
3. **Class S PRSI -> Self-Employed Take-Home Pay (2026)**:
   Combines `IncomeTaxStatus2026.taxSingleSelfEmployed`, `IncomeTax2026.uscCents`,
   and `PRSIClassS2026.classS2026Cents` and proves the €4,999 -> €5,000 Class S cliff
   persists in combined self-employed take-home pay.
4. **Residential Rent -> Rent Tax Credit (TCA 1997 s. 473B, 2026)**:
   20% of qualifying annual rent, capped at €1,000 (single) or €2,000 (jointly assessed),
   non-refundable (bounded by income tax liability), gated on RTB registration (or exempt
   tenancy), non-receipt of State housing supports (HAP/RAS/Rent Supplement/Cost Rental),
   and non-parent/child tenancy.
   Source: Revenue, "Rent Tax Credit",
   https://www.revenue.ie/en/personal-tax-credits-reliefs-and-exemptions/land-and-property/rent-credit/index.aspx
-/

namespace IeLaw.Tax.CrossDomain2026

open IeLaw.Tax.IncomeTax2026
open IeLaw.Tax.IncomeTaxStatus2026
open IeLaw.Tax.PRSIClassS2026
open IeLaw.Tax.TakeHome2026
open IeLaw.Statutes.Employment.NationalMinimumWage2000
open IeLaw.Statutes.Employment.RedundancyPayments
open IeLaw.Statutes.Housing.RentCap2026

/-! ### 1. National Minimum Wage 2026 -> Take-Home Pay -/

/-- Annual gross pay in whole euro cents for an adult on the 2026 National Minimum Wage
    working `weeklyHours` per week across a 52-week year. -/
def fullTimeMinWageAnnualCents (weeklyHours : Nat) : Nat :=
  weeklyHours * adultRate2026Cents * 52

/-- A 39-hour full-time adult minimum-wage worker in 2026 earns €28,696.20/yr gross
    and takes home €25,347.07/yr under the single PAYE Class A model (effective
    deduction rate ~11.7%). -/
theorem min_wage_39h_2026_gross_and_take_home :
    fullTimeMinWageAnnualCents 39 = 2_869_620 ∧
    takeHomeCents (fullTimeMinWageAnnualCents 39) = 2_534_707 := by
  decide +kernel

/-- Because a 39-hour adult minimum-wage worker earns strictly more than €22,100/yr,
    `TakeHome2026.takeHome_monotone_above_22100` applies: every €1 raise above full-time
    minimum wage never lowers take-home pay. -/
theorem min_wage_39h_above_all_paye_cliffs (extraEuros : Nat) :
    takeHomeCents ((fullTimeMinWageAnnualCents 39 / 100 + extraEuros) * 100) ≤
    takeHomeCents ((fullTimeMinWageAnnualCents 39 / 100 + extraEuros + 1) * 100) := by
  have hGe : 22_100 ≤ fullTimeMinWageAnnualCents 39 / 100 + extraEuros := by
    have : fullTimeMinWageAnnualCents 39 / 100 = 28_696 := by decide
    omega
  exact takeHome_monotone_above_22100 (fullTimeMinWageAnnualCents 39 / 100 + extraEuros) hGe

/-! ### 2. Statutory Redundancy -> TCA 1997 s. 203 Tax Exemption -/

/-- Under Taxes Consolidation Act 1997, s. 203, a qualifying statutory redundancy lump sum
    is completely exempt from income tax, USC and PRSI. -/
def taxOnStatutoryRedundancyCents (_serviceWeeks _weeklyPayCents : Nat) : Nat := 0

/-- Combined annual net receipts for a single PAYE employee who also receives a qualifying
    statutory redundancy lump sum in the same tax year. -/
def netWithStatutoryRedundancyCents (annualPayCents serviceWeeks weeklyPayCents : Nat) : Nat :=
  takeHomeCents annualPayCents +
    (statutoryLumpSumCents serviceWeeks weeklyPayCents -
      taxOnStatutoryRedundancyCents serviceWeeks weeklyPayCents)

/-- Adding a statutory redundancy lump sum increases net receipts euro-for-euro by the
    exact statutory lump sum, regardless of the employee's income tax band. -/
theorem statutory_redundancy_fully_exempt_s203
    (annualPayCents serviceWeeks weeklyPayCents : Nat) :
    netWithStatutoryRedundancyCents annualPayCents serviceWeeks weeklyPayCents =
      takeHomeCents annualPayCents + statutoryLumpSumCents serviceWeeks weeklyPayCents := by
  simp [netWithStatutoryRedundancyCents, taxOnStatutoryRedundancyCents]

/-! ### 3. Self-Employed Class S PRSI -> Full 2026 Take-Home Pay -/

/-- Combined 2026 take-home pay (whole euro cents) for a single self-employed individual
    under standard USC, single self-employed income tax, and full-year Class S PRSI. -/
def selfEmployedTakeHome2026Cents (p : Contributor) (grossCents : Nat) : Nat :=
  grossCents - taxSingleSelfEmployed grossCents - uscAnnualCents grossCents - classS2026Cents p grossCents

/-- At €4,999 vs €5,000, both income tax and USC are €0, so the €650 Class S PRSI
    minimum charge translates directly into a €649.00 drop in combined self-employed
    take-home pay. -/
theorem self_employed_take_home_cliff_at_5000 (p : Contributor)
    (hElig : p.meetsAgeAndPensionTest = true) :
    selfEmployedTakeHome2026Cents p 499_900 = 499_900 ∧
    selfEmployedTakeHome2026Cents p 500_000 = 435_000 ∧
    selfEmployedTakeHome2026Cents p 499_900 - selfEmployedTakeHome2026Cents p 500_000 = 64_900 := by
  unfold selfEmployedTakeHome2026Cents classS2026Cents
  simp only [hElig, ↓reduceIte]
  decide +kernel

/-! ### 4. Housing Rent -> Rent Tax Credit (TCA 1997 s. 473B, 2026) -/

/-- Eligibility gates for the 2026 Rent Tax Credit under TCA 1997 s. 473B. -/
structure RentCreditEligibility where
  /-- Tenancy registered with RTB (or exempt tenancy such as digs / rent-a-room). -/
  rtbRegisteredOrExempt : Bool
  /-- Tenant does NOT receive HAP, RAS, Rent Supplement or Cost Rental support. -/
  noStateHousingSupport : Bool
  /-- Landlord is NOT a parent or child of the claimant. -/
  notParentOrChildLandlord : Bool
  /-- Jointly assessed married couple / civil partners (cap €2,000 vs €1,000 single). -/
  jointlyAssessed : Bool
  deriving DecidableEq, Repr

/-- Maximum 2026 Rent Tax Credit cap in euro cents: €1,000 single, €2,000 jointly assessed. -/
def rentCreditCap2026Cents (jointlyAssessed : Bool) : Nat :=
  if jointlyAssessed then 200_000 else 100_000

/-- 2026 Rent Tax Credit in euro cents: 20% of qualifying annual rent paid, capped at
    €1,000 (single) / €2,000 (jointly assessed), and non-refundable (capped at income tax). -/
def rentTaxCredit2026Cents (e : RentCreditEligibility)
    (annualRentCents incomeTaxLiabilityCents : Nat) : Nat :=
  if e.rtbRegisteredOrExempt && e.noStateHousingSupport && e.notParentOrChildLandlord then
    min incomeTaxLiabilityCents (min (rentCreditCap2026Cents e.jointlyAssessed) (annualRentCents * 20 / 100))
  else
    0

/-- A single qualifying tenant paying at least €5,000/yr rent (with at least €1,000 income
    tax liability) already hits the €1,000 Rent Tax Credit cap. Any further rent increase
    (including a 2% capped increase under `RentCap2026`) yields €0 extra tax credit. -/
theorem rent_credit_saturated_above_5000_single
    (annualRentCents newAnnualRentCents taxLiabilityCents : Nat)
    (hRent : 500_000 ≤ annualRentCents)
    (hInc : annualRentCents ≤ newAnnualRentCents)
    (hTax : 100_000 ≤ taxLiabilityCents) :
    let e : RentCreditEligibility := ⟨true, true, true, false⟩
    rentTaxCredit2026Cents e annualRentCents taxLiabilityCents = 100_000 ∧
    rentTaxCredit2026Cents e newAnnualRentCents taxLiabilityCents = 100_000 := by
  simp only [rentTaxCredit2026Cents, rentCreditCap2026Cents, Bool.and_self, ↓reduceIte, Bool.false_eq_true]
  constructor <;> omega

/-- State housing support (e.g. HAP) disqualifies the Rent Tax Credit completely. -/
theorem hap_disqualifies_rent_credit (rtb nonFam joint : Bool) (rent tax : Nat) :
    rentTaxCredit2026Cents ⟨rtb, false, nonFam, joint⟩ rent tax = 0 := by
  simp [rentTaxCredit2026Cents]

end IeLaw.Tax.CrossDomain2026
