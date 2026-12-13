import IeLaw.Constitution.Finance
import IeLaw.Constitution.Legislation

/-!
# IeLaw.Statutes.SocialWelfare2026

Core 2026 Irish social welfare payment rates under the Social Welfare Consolidation Act 2005,
as amended by the Social Welfare (Miscellaneous Provisions) Act 2024 (No. 24 of 2024) and the
Social Welfare and Automatic Enrolment Retirement Savings System (Amendment) Act 2025.

All monetary amounts are in whole euro cents (`Nat`).

## Schemes modelled (2026 rates, checked 13 December 2026)
1. **State Pension (Contributory)** (SWCA 2005 Part 2 Ch. 18, maximum personal weekly rate):
   - Aged under 80: €299.30 per week (`29_930` cents).
   - Aged 80 and over: €309.30 per week (`30_930` cents, reflecting the €10.00 age-80 increase).
   Qualified adult and child support increases, reduced PRSI band rates and Living Alone
   Allowance are outside the model.
2. **Jobseeker's Benefit (standard)** (SWCA 2005 Part 2 Ch. 12, maximum personal weekly rate):
   - €254.00 per week (`25_400` cents).
   Graduated lower-earnings bands and dependant increases are outside the model.
3. **Jobseeker's Pay-Related Benefit (JPRB)** (SWCA 2005 Part 2 Ch. 12AA, ss. 68KB to 68KD,
   inserted by Social Welfare (Miscellaneous Provisions) Act 2024 s. 13, commenced 31 March 2025):
   - Applies to fully unemployed claimants meeting contribution conditions.
   - 260 or more paid PRSI contributions (5+ years), up to 39 weeks:
     - Weeks 1 to 13: 60% of prior average weekly gross earnings, capped at €450.00/week.
     - Weeks 14 to 26: 55% of prior average weekly gross earnings, capped at €375.00/week.
     - Weeks 27 to 39: 50% of prior average weekly gross earnings, capped at €300.00/week.
   - 104 to 259 paid PRSI contributions (2 to 5 years), up to 26 weeks:
     - Weeks 1 to 26: 50% of prior average weekly gross earnings, capped at €300.00/week.
   - Minimum weekly floor: €125.00/week (`12_500` cents) for eligible claimants within duration.
   - Under 104 paid PRSI contributions: not eligible (0).
4. **Child Benefit** (SWCA 2005 Part 4, universal monthly payment):
   - Standard rate: €140.00 per month per child (`14_000` cents).
   - Twins: 1.5 times the standard rate per child (€210.00 per month per child).
   - Triplets and other multiple births: double the standard rate per child (€280.00 per month
     per child).

Primary sources (checked 13 December 2026):
- Social Welfare and Automatic Enrolment Retirement Savings System (Amendment) Act 2025:
  https://www.irishstatutebook.ie/
- Social Welfare (Miscellaneous Provisions) Act 2024 (No. 24 of 2024), s. 13 (Ch. 12AA):
  https://www.irishstatutebook.ie/eli/2024/act/24/section/13/enacted/en/html
- Gov.ie / Citizens Information 2026 social welfare rates:
  https://www.gov.ie/en/department-of-social-protection/
  https://www.citizensinformation.ie/en/social-welfare/social-welfare-payments/
-/

namespace IeLaw.Statutes.SocialWelfare2026

open IeLaw.Constitution.Finance
open IeLaw.Constitution

/-! ### State Pension (Contributory) 2026 -/

/-- Maximum personal weekly State Pension (Contributory) rate in cents for 2026. -/
def statePensionContributoryMaxWeeklyCents (age : Nat) : Nat :=
  if age < 80 then 29_930 else 30_930

/-- Turning 80 adds exactly €10.00 per week to the maximum State Pension (Contributory). -/
theorem spc_age_80_increase :
    statePensionContributoryMaxWeeklyCents 80 =
      statePensionContributoryMaxWeeklyCents 79 + 1_000 := by
  decide

/-- The maximum State Pension (Contributory) weekly rate is monotone in age. -/
theorem spc_monotone_in_age {a b : Nat} (h : a ≤ b) :
    statePensionContributoryMaxWeeklyCents a ≤ statePensionContributoryMaxWeeklyCents b := by
  unfold statePensionContributoryMaxWeeklyCents
  split <;> split <;> omega

/-! ### Jobseeker's Benefit (standard) 2026 -/

/-- Maximum personal weekly Jobseeker's Benefit (standard) rate in cents for 2026. -/
def jobseekersBenefitMaxWeeklyCents : Nat := 25_400

/-! ### Jobseeker's Pay-Related Benefit (JPRB) 2026 -/

/-- Minimum weekly floor for eligible Jobseeker's Pay-Related Benefit claimants (€125.00). -/
def jprbMinWeeklyCents : Nat := 12_500

/-- Percentage rate (60, 55, 50, or 0) for JPRB given paid PRSI weeks and 1-indexed claim week. -/
def jprbRatePercent (prsiWeeks claimWeek : Nat) : Nat :=
  if claimWeek = 0 then 0
  else if 260 ≤ prsiWeeks then
    if claimWeek ≤ 13 then 60
    else if claimWeek ≤ 26 then 55
    else if claimWeek ≤ 39 then 50
    else 0
  else if 104 ≤ prsiWeeks then
    if claimWeek ≤ 26 then 50
    else 0
  else 0

/-- Maximum weekly cap in cents for JPRB given paid PRSI weeks and 1-indexed claim week. -/
def jprbCapCents (prsiWeeks claimWeek : Nat) : Nat :=
  if claimWeek = 0 then 0
  else if 260 ≤ prsiWeeks then
    if claimWeek ≤ 13 then 45_000
    else if claimWeek ≤ 26 then 37_500
    else if claimWeek ≤ 39 then 30_000
    else 0
  else if 104 ≤ prsiWeeks then
    if claimWeek ≤ 26 then 30_000
    else 0
  else 0

/-- Weekly JPRB payment in whole cents (floored at €125, capped at tier cap, integer floor on
    percentage). Returns 0 when not eligible or outside the maximum duration. -/
def jprbWeeklyCents (prsiWeeks claimWeek avgWeeklyEarningsCents : Nat) : Nat :=
  let pct := jprbRatePercent prsiWeeks claimWeek
  let cap := jprbCapCents prsiWeeks claimWeek
  if pct = 0 then 0
  else max jprbMinWeeklyCents (min cap ((avgWeeklyEarningsCents * pct) / 100))

/-- Whenever a claimant is entitled to JPRB, the weekly payment lies between €125 and €450. -/
theorem jprb_bounds_while_entitled (prsiWeeks claimWeek earnings : Nat)
    (hEntitled : 0 < jprbRatePercent prsiWeeks claimWeek) :
    12_500 ≤ jprbWeeklyCents prsiWeeks claimWeek earnings ∧
    jprbWeeklyCents prsiWeeks claimWeek earnings ≤ 45_000 := by
  unfold jprbWeeklyCents jprbMinWeeklyCents
  have hne : jprbRatePercent prsiWeeks claimWeek ≠ 0 := by omega
  simp only [hne, ↓reduceIte]
  unfold jprbCapCents
  split <;> (try split) <;> (try split) <;> (try split) <;> (try split) <;> omega

/-- Higher previous average weekly earnings never reduce JPRB. -/
theorem jprb_monotone_in_earnings (prsiWeeks claimWeek : Nat) {e₁ e₂ : Nat} (h : e₁ ≤ e₂) :
    jprbWeeklyCents prsiWeeks claimWeek e₁ ≤ jprbWeeklyCents prsiWeeks claimWeek e₂ := by
  unfold jprbWeeklyCents
  dsimp only
  split
  · exact Nat.le_refl 0
  · have hmul : e₁ * jprbRatePercent prsiWeeks claimWeek ≤
        e₂ * jprbRatePercent prsiWeeks claimWeek := Nat.mul_le_mul_right _ h
    have hdiv : (e₁ * jprbRatePercent prsiWeeks claimWeek) / 100 ≤
        (e₂ * jprbRatePercent prsiWeeks claimWeek) / 100 := Nat.div_le_div_right hmul
    omega

/-- Taper for 260+ PRSI claimants: weekly benefit in weeks 14 to 26 never exceeds weeks 1 to 13,
    and weeks 27 to 39 never exceed weeks 14 to 26. -/
theorem jprb_taper_nonincreasing (prsiWeeks earnings : Nat) (hPrsi : 260 ≤ prsiWeeks) :
    jprbWeeklyCents prsiWeeks 14 earnings ≤ jprbWeeklyCents prsiWeeks 1 earnings ∧
    jprbWeeklyCents prsiWeeks 27 earnings ≤ jprbWeeklyCents prsiWeeks 14 earnings := by
  unfold jprbWeeklyCents jprbRatePercent jprbCapCents jprbMinWeeklyCents
  simp [hPrsi]
  constructor <;> omega

/-- PRSI 260-week cliff: at €750/week prior earnings in week 1, 259 paid PRSI weeks yields
    €300/week while 260 paid PRSI weeks yields €450/week (a €150/week jump from 1 extra week). -/
theorem jprb_prsi_260_cliff :
    jprbWeeklyCents 259 1 75_000 = 30_000 ∧
    jprbWeeklyCents 260 1 75_000 = 45_000 := by
  decide

/-- Crossover with standard Jobseeker's Benefit (€254/week): in week 1 with 260+ PRSI weeks,
    €500/week prior earnings pays €300 under JPRB (above standard JB), whereas €200/week prior
    earnings hits the €125 JPRB floor (below the maximum standard JB rate). -/
theorem jprb_vs_standard_jb_examples :
    jobseekersBenefitMaxWeeklyCents < jprbWeeklyCents 260 1 50_000 ∧
    jprbWeeklyCents 260 1 20_000 < jobseekersBenefitMaxWeeklyCents := by
  decide

/-! ### Child Benefit 2026 -/

/-- Birth multiplicity for monthly Child Benefit per-child rates. -/
inductive BirthMultiplicity where
  | single
  | twins
  | tripletsOrMore
  deriving DecidableEq, Repr

/-- Monthly Child Benefit per child in cents for 2026 (€140 standard, 1.5x twins, 2x triplets+). -/
def childBenefitMonthlyPerChildCents : BirthMultiplicity → Nat
  | .single => 14_000
  | .twins => 21_000
  | .tripletsOrMore => 28_000

/-- Multiple-birth Child Benefit per-child rates strictly increase with multiplicity. -/
theorem child_benefit_multiple_birth_ordering :
    childBenefitMonthlyPerChildCents .single < childBenefitMonthlyPerChildCents .twins ∧
    childBenefitMonthlyPerChildCents .twins < childBenefitMonthlyPerChildCents .tripletsOrMore := by
  decide

/-- Twelve months of standard Child Benefit for one child equals €1,680.00. -/
theorem child_benefit_annual_single :
    12 * childBenefitMonthlyPerChildCents .single = 168_000 := by
  decide

/-! ### Constitutional links (Articles 17.2 and 45) -/

/-- Article 17.2: appropriating State revenue to fund social welfare schemes cannot proceed
    without a prior Government message signed by the Taoiseach and received by Dáil Éireann,
    even if Article 11 `AppropriationTerms` are satisfied. -/
theorem social_welfare_appropriation_needs_money_message (terms : AppropriationTerms) :
    (terms.complies && moneyMessage .enactment .revenue "SocialWelfare2026" []) = false :=
  appropriation_terms_cannot_replace_message .enactment "SocialWelfare2026" terms

/-- Article 45 quarantine: the Directive Principles of Social Policy are not cognisable by any
    court; enforceable entitlement to 2026 social welfare payments therefore rests on Oireachtas
    legislation (SWCA 2005 as amended), not on direct judicial enforcement of Article 45. -/
theorem social_welfare_art45_not_court_cognisable (c : Court) :
    ¬ courtCognisable c .directivePrincipleArt45 := by
  intro h
  exact h

end IeLaw.Statutes.SocialWelfare2026
