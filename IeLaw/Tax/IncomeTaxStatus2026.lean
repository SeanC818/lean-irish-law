import IeLaw.Tax.IncomeTax2026

/-!
# IeLaw.Tax.IncomeTaxStatus2026

Irish income tax for 2026 by personal circumstances, in whole euro cents (`Nat`).

Sources, all read on 13 December 2026:

* Rate bands and credits: Revenue, "Tax rates, bands and reliefs",
  https://www.revenue.ie/en/personal-tax-credits-reliefs-and-exemptions/tax-relief-charts/index.aspx
  (2026 column). Rate bands, each at 20% with the balance at 40%:
  single without qualifying children €44,000; single qualifying for the Single Person Child Carer
  Credit €48,000; married or civil partners, one income €53,000; married or civil partners,
  two incomes €53,000 "with an increase of 35,000 max". The note under the table: "The increase in
  the rate band is capped at the lower of €35,000 or the income of the lower earner."
  Credits for 2026: single person €2,000; married person or civil partner €4,000; Single Person
  Child Carer Credit €1,900; Home Carer's Tax Credit (max.) €1,950; Employee PAYE Tax Credit
  €2,000; Earned Income Tax Credit (max.) €2,000.
* Employee tax credit: Revenue, "Employee Tax Credit",
  https://www.revenue.ie/en/personal-tax-credits-reliefs-and-exemptions/income-and-employment/employee-tax-credit/index.aspx
  "If your PAYE income is below €10,000, then the amount of the credit is capped at 20% of this
  income." and "The sum of these credits cannot be more than €2,000, if you have income that
  qualifies for: Earned Income Credit and Employee Tax Credit."
* Earned income credit: Revenue, "Earned Income Credit",
  https://www.revenue.ie/en/personal-tax-credits-reliefs-and-exemptions/income-and-employment/earned-income-credit/index.aspx
  "The credit available is the lower of: €2,000 or 20% of your qualifying earned income."
* Single Person Child Carer Credit: Revenue,
  https://www.revenue.ie/en/personal-tax-credits-reliefs-and-exemptions/children/single-person-child-carer-credit/index.aspx
  "€1,900 for 2025 and subsequent years" and "If you are due the SPCCC, then you are
  automatically due the increased rate band."
* Home Carer Tax Credit: Revenue, "Home Carer Tax Credit rates",
  https://www.revenue.ie/en/personal-tax-credits-reliefs-and-exemptions/health-and-age/home-carer-credit/home-carer-tax-credit-rates.aspx
  "€1,950 for 2026"; "If you earn more than €7,200 ... the total tax credits available will be
  reduced by one half of the difference between your income and €7,200"; "If your income is
  €11,100 or more during 2026, you cannot claim the tax credit."

Modelling choices:

* Tax is computed as gross tax minus credits, floored at zero (natural-number subtraction), as
  credits are non-refundable.
* Gross tax is floored once to whole cents, after adding the 20% and 40% parts.
* Married and civil partner couples are modelled under joint assessment only.
* The eligibility conditions for each credit that are not income tests (being an employee, having
  a qualifying child, caring for a dependent person) are taken as given by the choice of function.
  Revenue's rule on choosing between the Home Carer Tax Credit and the two-income band increase is
  not modelled; the home carer credit is given as a separate function.
-/

namespace IeLaw.Tax.IncomeTaxStatus2026

/-! ### Building blocks -/

/-- Gross tax before credits: 20% up to `band`, 40% on the balance, floored once to whole
    cents. -/
def grossTaxCents (band income : Nat) : Nat :=
  (min income band * 20 + (income - band) * 40) / 100

/-- Employee (PAYE) tax credit for 2026: €2,000, capped at 20% of PAYE income. Revenue states the
    cap for PAYE income below €10,000, and 20% of €10,000 is exactly €2,000, so the two forms
    agree. -/
def employeeCreditCents (payeIncome : Nat) : Nat :=
  min 200_000 (payeIncome * 20 / 100)

/-- Earned Income Credit for 2026: the lower of €2,000 or 20% of qualifying earned income. -/
def earnedIncomeCreditCents (earned : Nat) : Nat :=
  min 200_000 (earned * 20 / 100)

/-- Employee and Earned Income Credits together, capped at €2,000 for a person with both kinds
    of income. -/
def employeeAndEarnedCreditCents (payeIncome earned : Nat) : Nat :=
  min 200_000 (employeeCreditCents payeIncome + earnedIncomeCreditCents earned)

/-- Home Carer Tax Credit for 2026 by the home carer's own income: €1,950 in full up to €7,200,
    reduced by half of the excess over €7,200, and nil at €11,100 or more. The half is floored
    to whole cents, in the claimant's favour. -/
def homeCarerCreditCents (carerIncome : Nat) : Nat :=
  if carerIncome ≤ 720_000 then 195_000
  else if 1_110_000 ≤ carerIncome then 0
  else 195_000 - (carerIncome - 720_000) / 2

/-! ### Rate bands -/

def bandSingle : Nat := 4_400_000
def bandSingleChildCarer : Nat := 4_800_000
def bandMarriedOneIncome : Nat := 5_300_000

/-- Two-income couple: €53,000 plus the lower of €35,000 and the lower earner's income. -/
def bandMarriedTwoIncomes (a b : Nat) : Nat :=
  5_300_000 + min 3_500_000 (min a b)

/-! ### Tax by personal circumstances -/

/-- Single PAYE employee: €2,000 personal credit plus the employee credit. -/
def taxSinglePAYE (g : Nat) : Nat :=
  grossTaxCents bandSingle g - (200_000 + employeeCreditCents g)

/-- Single self-employed person: €2,000 personal credit plus the Earned Income Credit. -/
def taxSingleSelfEmployed (g : Nat) : Nat :=
  grossTaxCents bandSingle g - (200_000 + earnedIncomeCreditCents g)

/-- Single PAYE employee with both PAYE income `p` and self-employed income `s`. -/
def taxSingleMixed (p s : Nat) : Nat :=
  grossTaxCents bandSingle (p + s) - (200_000 + employeeAndEarnedCreditCents p s)

/-- Single PAYE employee who qualifies for the Single Person Child Carer Credit: band €48,000,
    credits €2,000 personal, €1,900 SPCCC and the employee credit. -/
def taxSingleChildCarerPAYE (g : Nat) : Nat :=
  grossTaxCents bandSingleChildCarer g - (200_000 + 190_000 + employeeCreditCents g)

/-- Married couple or civil partners, jointly assessed, one PAYE income: band €53,000,
    €4,000 married personal credit plus one employee credit. -/
def taxMarriedOneIncomePAYE (g : Nat) : Nat :=
  grossTaxCents bandMarriedOneIncome g - (400_000 + employeeCreditCents g)

/-- Married couple or civil partners, jointly assessed, both with PAYE income `a` and `b`. -/
def taxMarriedTwoIncomesPAYE (a b : Nat) : Nat :=
  grossTaxCents (bandMarriedTwoIncomes a b) (a + b) -
    (400_000 + employeeCreditCents a + employeeCreditCents b)

/-! ### Theorems -/

/-- The single PAYE model here agrees with the earlier flat-credit model in
    `IeLaw.Tax.IncomeTax2026.payeAnnualCents` at every income, so the 20% cap on the employee
    credit never changes a single employee's tax. -/
theorem taxSinglePAYE_eq_payeAnnualCents (g : Nat) :
    taxSinglePAYE g = IeLaw.Tax.IncomeTax2026.payeAnnualCents g := by
  unfold taxSinglePAYE IeLaw.Tax.IncomeTax2026.payeAnnualCents grossTaxCents employeeCreditCents
    bandSingle
  simp only [Nat.min_def]
  repeat' split
  all_goals omega

/-- In 2026 the Earned Income Credit and the employee credit have the same formula, so a single
    self-employed person and a single PAYE employee on the same income pay the same income tax. -/
theorem selfEmployed_eq_PAYE_single (g : Nat) :
    taxSingleSelfEmployed g = taxSinglePAYE g := rfl

/-- The €2,000 combined cap bites: €10,000 of PAYE income and €10,000 of self-employed income
    earn €2,000 of credit in total, not €4,000. -/
theorem mixed_income_credit_capped :
    employeeCreditCents 1_000_000 + earnedIncomeCreditCents 1_000_000 = 400_000 ∧
    employeeAndEarnedCreditCents 1_000_000 1_000_000 = 200_000 := by
  decide +kernel

/-! #### Helper lemmas for monotonicity -/

/-- Gross tax rises by no more than income does. -/
theorem grossTax_lipschitz (B T T' : Nat) (h : T ≤ T') :
    grossTaxCents B T' + T ≤ grossTaxCents B T + T' := by
  simp only [grossTaxCents]
  omega

/-- Gross tax never exceeds income. -/
theorem grossTax_le (B T : Nat) : grossTaxCents B T ≤ T := by
  simp only [grossTaxCents]
  omega

/-- A wider band never raises gross tax. -/
theorem grossTax_band_anti (B B' T : Nat) (h : B ≤ B') :
    grossTaxCents B' T ≤ grossTaxCents B T := by
  simp only [grossTaxCents]
  omega

theorem employeeCredit_mono (x y : Nat) (h : x ≤ y) :
    employeeCreditCents x ≤ employeeCreditCents y := by
  simp only [employeeCreditCents, Nat.min_def]
  split <;> split <;> omega

/-- Abstract step: if income rises, credits do not fall, and gross tax rises by no more than
    income, then income less tax does not fall. -/
theorem net_mono_of (T T' G G' C C' : Nat) (hT : T ≤ T') (hC : C ≤ C')
    (hG : G' + T ≤ G + T') (hGT : G ≤ T) :
    T - (G - C) ≤ T' - (G' - C') := by
  omega

/-! #### Monotonicity by personal circumstances -/

/-- Net income after income tax never falls when gross income rises, for a single PAYE
    employee. -/
theorem single_net_monotone (g₁ g₂ : Nat) (h : g₁ ≤ g₂) :
    g₁ - taxSinglePAYE g₁ ≤ g₂ - taxSinglePAYE g₂ := by
  simp only [taxSinglePAYE]
  have := employeeCredit_mono g₁ g₂ h
  exact net_mono_of _ _ _ _ _ _ h (by omega) (grossTax_lipschitz _ _ _ h) (grossTax_le _ _)

/-- The same for a single person with the Single Person Child Carer Credit. -/
theorem singleChildCarer_net_monotone (g₁ g₂ : Nat) (h : g₁ ≤ g₂) :
    g₁ - taxSingleChildCarerPAYE g₁ ≤ g₂ - taxSingleChildCarerPAYE g₂ := by
  simp only [taxSingleChildCarerPAYE]
  have := employeeCredit_mono g₁ g₂ h
  exact net_mono_of _ _ _ _ _ _ h (by omega) (grossTax_lipschitz _ _ _ h) (grossTax_le _ _)

/-- The same for a married couple with one income. -/
theorem marriedOneIncome_net_monotone (g₁ g₂ : Nat) (h : g₁ ≤ g₂) :
    g₁ - taxMarriedOneIncomePAYE g₁ ≤ g₂ - taxMarriedOneIncomePAYE g₂ := by
  simp only [taxMarriedOneIncomePAYE]
  have := employeeCredit_mono g₁ g₂ h
  exact net_mono_of _ _ _ _ _ _ h (by omega) (grossTax_lipschitz _ _ _ h) (grossTax_le _ _)

/-- A two-income couple's joint net income never falls when either partner's income rises, even
    though the lower earner's raise also widens the band. Stated for the first partner; the
    model is symmetric (`marriedTwoIncomes_symm`). -/
theorem marriedTwoIncomes_net_monotone (a₁ a₂ b : Nat) (h : a₁ ≤ a₂) :
    (a₁ + b) - taxMarriedTwoIncomesPAYE a₁ b ≤ (a₂ + b) - taxMarriedTwoIncomesPAYE a₂ b := by
  simp only [taxMarriedTwoIncomesPAYE]
  have hc := employeeCredit_mono a₁ a₂ h
  have hB : bandMarriedTwoIncomes a₁ b ≤ bandMarriedTwoIncomes a₂ b := by
    simp only [bandMarriedTwoIncomes, Nat.min_def]
    repeat' split
    all_goals omega
  have h1 := grossTax_band_anti _ _ (a₂ + b) hB
  have h2 := grossTax_lipschitz (bandMarriedTwoIncomes a₁ b) (a₁ + b) (a₂ + b) (by omega)
  exact net_mono_of _ _ _ _ _ _ (by omega) (by omega) (by omega) (grossTax_le _ _)

/-- The two-income model is symmetric in the partners. -/
theorem marriedTwoIncomes_symm (a b : Nat) :
    taxMarriedTwoIncomesPAYE a b = taxMarriedTwoIncomesPAYE b a := by
  simp only [taxMarriedTwoIncomesPAYE, bandMarriedTwoIncomes, Nat.min_comm a b, Nat.add_comm a b]
  omega

/-- A two-income couple where one partner has no income is taxed exactly as a one-income couple. -/
theorem marriedTwoIncomes_zero (a : Nat) :
    taxMarriedTwoIncomesPAYE a 0 = taxMarriedOneIncomePAYE a := by
  simp [taxMarriedTwoIncomesPAYE, taxMarriedOneIncomePAYE, bandMarriedTwoIncomes,
    bandMarriedOneIncome, employeeCreditCents]

/-- The cost of a single income. A couple on €88,000 split €44,000 and €44,000 pays €9,600 of
    income tax; the same €88,000 earned by one partner costs €18,600, which is €9,000 more:
    €7,000 from the €35,000 band increase (taxed at 20% instead of 40%) and €2,000 from the
    second employee credit. -/
theorem one_income_penalty_at_88000 :
    taxMarriedTwoIncomesPAYE 4_400_000 4_400_000 = 960_000 ∧
    taxMarriedOneIncomePAYE 8_800_000 = 1_860_000 ∧
    taxMarriedOneIncomePAYE 8_800_000 - taxMarriedTwoIncomesPAYE 4_400_000 4_400_000 = 900_000 := by
  decide +kernel

/-- The band increase is worth at most €7,000: for any income split, gross tax on the couple's
    total under the two-income band is no more than under the one-income band, and no more than
    €7,000 less. -/
theorem band_increase_worth_at_most_7000 (a b : Nat) :
    grossTaxCents (bandMarriedTwoIncomes a b) (a + b) ≤ grossTaxCents bandMarriedOneIncome (a + b) ∧
    grossTaxCents bandMarriedOneIncome (a + b) ≤
      grossTaxCents (bandMarriedTwoIncomes a b) (a + b) + 700_000 := by
  simp only [grossTaxCents, bandMarriedTwoIncomes, bandMarriedOneIncome, Nat.min_def]
  repeat' split
  all_goals omega

/-- Above €48,000, the Single Person Child Carer Credit is worth exactly €2,700 a year to a PAYE
    employee: the €1,900 credit plus €4,000 more taxed at 20% instead of 40%. -/
theorem singleChildCarer_saving_above_48000 (g : Nat) (h : 4_800_000 ≤ g) :
    taxSinglePAYE g = taxSingleChildCarerPAYE g + 270_000 := by
  simp only [taxSinglePAYE, taxSingleChildCarerPAYE, grossTaxCents, employeeCreditCents,
    bandSingle, bandSingleChildCarer, Nat.min_def]
  repeat' split
  all_goals omega

/-- The home carer credit has no cliff at its €11,100 limit: the taper already reaches nil there,
    so the "€11,100 or more" rule never removes any credit the taper would have given. -/
theorem homeCarer_upper_limit_is_redundant (c : Nat) (h : 720_000 < c) :
    homeCarerCreditCents c = 195_000 - (c - 720_000) / 2 := by
  simp only [homeCarerCreditCents]
  repeat' split
  all_goals omega

/-- Each extra cent of the home carer's income takes away at most one cent of credit (half a cent
    on average, as the taper is one half), so the credit never makes a raise for the home carer
    cost the couple more in credit than the raise itself. -/
theorem homeCarer_taper_at_most_one_for_one (c : Nat) :
    homeCarerCreditCents c ≤ homeCarerCreditCents (c + 1) + 1 ∧
    homeCarerCreditCents (c + 1) ≤ homeCarerCreditCents c := by
  simp only [homeCarerCreditCents]
  repeat' split
  all_goals omega

/-- Worked points on the home carer taper: full at €7,200, €1,750 at €7,600, one cent at
    €11,099.99 and nil at €11,100. -/
theorem homeCarer_worked_points :
    homeCarerCreditCents 720_000 = 195_000 ∧
    homeCarerCreditCents 760_000 = 175_000 ∧
    homeCarerCreditCents 1_109_999 = 1 ∧
    homeCarerCreditCents 1_110_000 = 0 := by decide +kernel

end IeLaw.Tax.IncomeTaxStatus2026
