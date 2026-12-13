import IeLaw.Tax.IncomeTax2026
import IeLaw.Tax.IncomeTaxStatus2026
import IeLaw.Tax.USCReduced2026

/-!
# IeLaw.Tax.TakeHome2026

One weekly pay model for a single PAYE employee eligible for Class A throughout
2026, with standard USC except in the final example. That example covers only
a full medical-card holder aged 16 to 64, never someone on reduced USC because
they are 70 or over. Assume the
income and credits in `IncomeTaxStatus2026.taxSinglePAYE_eq_payeAnnualCents`.

* Revenue's 2026 tax bands, credits and USC schedules
  https://www.revenue.ie/en/personal-tax-credits-reliefs-and-exemptions/tax-relief-charts/index.aspx
  https://www.revenue.ie/en/jobs-and-pensions/usc/standard-rates-thresholds.aspx
  https://www.revenue.ie/en/jobs-and-pensions/usc/reduced-rates.aspx
* Social Welfare Consolidation Act 2005 ss. 12 and 13(2)(a), (b) and (db).
  No employee contribution through €352 per week. From €352.01 through €424
  the €12 credit falls by one sixth of the excess over €352.01.
  https://revisedacts.lawreform.ie/eli/2005/act/26/section/12/revised/en/html
  https://revisedacts.lawreform.ie/eli/2005/act/26/section/13/revised/en/html
* Social Welfare (Miscellaneous Provisions) Act 2024 s. 3(2) and (3), table
  items 1 and 4. Class A is 4.2% through September and 4.35% from 1 October.
  https://www.irishstatutebook.ie/eli/2024/act/24/section/3/enacted/en/html
* Department of Social Protection, advance notice for January 2027, p. 8.
  The €377 weekly example rounds the credit reduction to €4.17.
  https://assets.gov.ie/static/documents/7a9ac225/202610019_Advance_notice_for_January_2027_CON_final_obs.docx_FINAL.pdf#page=8

Assume 52 weekly payments, 39 before October and 13 afterwards. For PRSI
use annual cents divided by 52 and floored, then round the weekly percentage
charge and credit reduction separately, half up. Gross pay, tax and USC use
the full annual amount including any remainder. The split and rounding are
model choices. Actual pay dates, a 53rd payment or different rounding can
change the result.

## Results for this schedule

At exactly 61 whole-euro incomes from €0 through €100,000, a €1 raise lowers
take-home pay in the standard USC model. The two largest drops are €78.84 at
€13,000 when the USC exemption ends, and €150.47 at €18,304 when weekly pay
passes €352 and the employee PRSI charge starts.

The other 59 lie between €18,714 and €21,834, inside the PRSI credit taper (weekly pay €352.01 to
about €424). There the credit falls by one sixth of each extra euro, so PRSI rises by about 21%
of each extra euro, and rounding the 4.2% or 4.35% charge and the credit
sometimes adds a cent in the same week. A €1 raise adds 1 or 2 cents to weekly pay; when both
roundings tick in all 52 weeks, PRSI rises by €1.04. Those losses are 6, 13 or 26 cents. Above
€22,100 PRSI rises by at most 52 cents per €1, and with 40% tax and 8% USC that still never
exceeds the raise, so there are no more cliffs up to €100,000 (or beyond: `takeHome_monotone_above_22100`).
-/

namespace IeLaw.Tax.TakeHome2026

open IeLaw.Tax.IncomeTax2026

/-- Class A model on annual gross `g`, assuming 39 weeks at 4.2% and 13 at 4.35%. -/
def prsiClassA2026Cents (g : Nat) : Nat :=
  39 * prsiWeeklyCents (g / 52) 420 + 13 * prsiWeeklyCents (g / 52) 435

/-- Single Class A PAYE employee on standard USC and the assumed 39/13 weekly schedule. -/
def takeHomeCents (g : Nat) : Nat :=
  g - payeAnnualCents g - uscAnnualCents g - prsiClassA2026Cents g

/-- A €1 raise from `e` whole euro lowers take-home pay. -/
abbrev raiseLowersTakeHome (e : Nat) : Prop :=
  takeHomeCents ((e + 1) * 100) < takeHomeCents (e * 100)

/-- The 39/13 weekly model’s whole-euro incomes through €100,000 where a €1 raise cuts net pay. -/
def cliffList : List Nat :=
  [13_000, 18_304, 18_714, 19_073, 19_407, 19_419, 19_766, 19_778, 20_100, 20_125, 20_149,
   20_162, 20_174, 20_187, 20_199, 20_212, 20_224, 20_249, 20_274, 20_496, 20_521, 20_546,
   20_558, 20_571, 20_583, 20_596, 20_608, 20_633, 20_658, 20_880, 20_905, 20_929, 20_942,
   20_954, 20_967, 20_979, 20_992, 21_004, 21_029, 21_054, 21_276, 21_301, 21_326, 21_338,
   21_351, 21_363, 21_376, 21_388, 21_413, 21_438, 21_660, 21_685, 21_709, 21_722, 21_734,
   21_747, 21_759, 21_772, 21_784, 21_809, 21_834]

/-! ### Step bounds for each charge on a €1 raise -/

/-- Income tax rises by at most 40 cents on a €1 raise. -/
theorem paye_step (g : Nat) : payeAnnualCents (g + 100) ≤ payeAnnualCents g + 40 := by
  dsimp only [payeAnnualCents]
  split <;> split <;> omega

/-- USC between €13,000 and €28,700 in closed form. -/
theorem usc_b (g : Nat) (h1 : 1_300_000 < g) (h2 : g ≤ 2_870_000) :
    uscAnnualCents g = 6_006 + (g - 1_201_200) * 20 / 1000 := by
  have c1 : ¬ (g ≤ 1_300_000) := by omega
  have d1 : g > 1_201_200 := by omega
  have e1 : ¬ (g > 2_870_000) := by omega
  have f1 : ¬ (g > 7_004_400) := by omega
  simp only [uscAnnualCents, c1, d1, e1, f1, ↓reduceIte, Nat.min_def]
  split <;> split <;> omega

/-- USC between €28,700 and €70,044 in closed form. -/
theorem usc_c (g : Nat) (h1 : 2_870_000 < g) (h2 : g ≤ 7_004_400) :
    uscAnnualCents g = 39_382 + (g - 2_870_000) * 30 / 1000 := by
  have c1 : ¬ (g ≤ 1_300_000) := by omega
  have d1 : g > 1_201_200 := by omega
  have e1 : g > 2_870_000 := by omega
  have f1 : ¬ (g > 7_004_400) := by omega
  simp only [uscAnnualCents, c1, d1, e1, f1, ↓reduceIte, Nat.min_def]
  split <;> split <;> split <;> omega

/-- USC above €70,044 in closed form. -/
theorem usc_d (g : Nat) (h1 : 7_004_400 < g) :
    uscAnnualCents g = 163_414 + (g - 7_004_400) * 80 / 1000 := by
  have c1 : ¬ (g ≤ 1_300_000) := by omega
  have d1 : g > 1_201_200 := by omega
  have e1 : g > 2_870_000 := by omega
  have f1 : g > 7_004_400 := by omega
  simp only [uscAnnualCents, c1, d1, e1, f1, ↓reduceIte, Nat.min_def]
  split <;> split <;> split <;> omega

/-- USC rises by at most 8 cents on a €1 raise from a whole-euro income other than €13,000. -/
theorem usc_step (g : Nat) (hm : g % 100 = 0) (hne : g ≠ 1_300_000) :
    uscAnnualCents (g + 100) ≤ uscAnnualCents g + 8 := by
  by_cases ha : g ≤ 1_300_000
  · have ha' : g + 100 ≤ 1_300_000 := by omega
    simp only [uscAnnualCents, ha, ha', ↓reduceIte]
    omega
  by_cases hb : g ≤ 2_870_000
  · rw [usc_b g (by omega) hb]
    by_cases hb' : g + 100 ≤ 2_870_000
    · rw [usc_b (g + 100) (by omega) hb']; omega
    · rw [usc_c (g + 100) (by omega) (by omega)]; omega
  by_cases hc : g ≤ 7_004_400
  · rw [usc_c g (by omega) hc]
    by_cases hc' : g + 100 ≤ 7_004_400
    · rw [usc_c (g + 100) (by omega) hc']; omega
    · rw [usc_d (g + 100) (by omega)]; omega
  · rw [usc_d g (by omega), usc_d (g + 100) (by omega)]; omega

/-- Through €352 a week there is no employee Class A PRSI. -/
theorem prsi_zero (g : Nat) (h : g / 52 ≤ 35_200) : prsiClassA2026Cents g = 0 := by
  simp [prsiClassA2026Cents, prsiWeeklyCents, h]

/-- Once the PRSI credit is used up, PRSI rises by at most 52 cents on a €1 raise: weekly pay rises
    by 1 or 2 cents and each week's rounded charge by at most 1 cent. -/
theorem prsi_step_high (g : Nat) (h : 2_210_000 ≤ g) :
    prsiClassA2026Cents (g + 100) ≤ prsiClassA2026Cents g + 52 := by
  have w1 : ¬ (g / 52 ≤ 35_200) := by omega
  have w2 : ¬ ((g + 100) / 52 ≤ 35_200) := by omega
  have c1 : prsiCreditWeeklyCents (g / 52) = 0 := by
    simp only [prsiCreditWeeklyCents, divRoundHalfUp, w1, ↓reduceIte]; omega
  have c2 : prsiCreditWeeklyCents ((g + 100) / 52) = 0 := by
    simp only [prsiCreditWeeklyCents, divRoundHalfUp, w2, ↓reduceIte]; omega
  simp only [prsiClassA2026Cents, prsiWeeklyCents, w1, w2, c1, c2, ↓reduceIte, divRoundHalfUp,
    Nat.sub_zero]
  omega

/-- The step argument: if the three charges together rise by no more than the €1 raise, take-home
    pay does not fall. -/
theorem takeHome_step_of (g : Nat)
    (h : payeAnnualCents (g + 100) + uscAnnualCents (g + 100) + prsiClassA2026Cents (g + 100) ≤
      payeAnnualCents g + uscAnnualCents g + prsiClassA2026Cents g + 100) :
    takeHomeCents g ≤ takeHomeCents (g + 100) := by
  simp only [takeHomeCents]
  omega

/-- From €22,100 in whole euros a €1 raise never lowers take-home pay in this model. -/
theorem takeHome_monotone_above_22100 (e : Nat) (h : 22_100 ≤ e) :
    takeHomeCents (e * 100) ≤ takeHomeCents ((e + 1) * 100) := by
  have := paye_step (e * 100)
  have := usc_step (e * 100) (by omega) (by omega)
  have := prsi_step_high (e * 100) (by omega)
  rw [show (e + 1) * 100 = e * 100 + 100 by omega]
  exact takeHome_step_of _ (by omega)

/-- Up to €18,303, apart from €13,000, a €1 raise never lowers take-home pay. -/
theorem takeHome_monotone_below_18304 (e : Nat) (h : e < 18_304) (hne : e ≠ 13_000) :
    takeHomeCents (e * 100) ≤ takeHomeCents ((e + 1) * 100) := by
  have := paye_step (e * 100)
  have := usc_step (e * 100) (by omega) (by omega)
  have h1 := prsi_zero (e * 100) (by omega)
  have h2 := prsi_zero (e * 100 + 100) (by omega)
  rw [show (e + 1) * 100 = e * 100 + 100 by omega]
  exact takeHome_step_of _ (by omega)

/-! ### The PRSI credit taper, checked income by income -/

/-- `p` holds at `lo, lo + 1, …, lo + n - 1`. -/
def allFrom (p : Nat → Bool) (lo : Nat) : Nat → Bool
  | 0 => true
  | n + 1 => p (lo + n) && allFrom p lo n

theorem allFrom_spec (p : Nat → Bool) (lo : Nat) :
    ∀ n, allFrom p lo n = true → ∀ i, i < n → p (lo + i) = true
  | 0, _, i, hi => absurd hi (Nat.not_lt_zero i)
  | n + 1, h, i, hi => by
    simp only [allFrom, Bool.and_eq_true] at h
    rcases Nat.lt_succ_iff_lt_or_eq.mp hi with hi | rfl
    · exact allFrom_spec p lo n h.2 i hi
    · exact h.1

/-- At `e`, the raise lowers take-home pay exactly when `e` is listed, and by at most €150.47. -/
def taperCheck (e : Nat) : Bool :=
  (decide (raiseLowersTakeHome e) == cliffList.contains e) &&
    decide (takeHomeCents (e * 100) - takeHomeCents ((e + 1) * 100) ≤ 15_047)

set_option maxRecDepth 20000 in
/-- Every whole-euro income from €18,300 to €22,099 passes `taperCheck`, by kernel evaluation. -/
theorem taper_checked : allFrom taperCheck 18_300 3_800 = true := by
  decide +kernel

/-! ### The complete list and the worst cliff -/

theorem cliff_13000 :
    takeHomeCents (13_000 * 100) = 1_300_000 ∧ takeHomeCents ((13_000 + 1) * 100) = 1_292_116 := by
  decide +kernel

/-- For standard USC and the 39/13 weekly model, a €1 raise from a whole-euro income
    through €100,000 cuts take-home pay exactly at the 61 incomes in `cliffList`. -/
theorem raise_lowers_iff_mem_cliffList (e : Nat) (he : e ≤ 100_000) :
    raiseLowersTakeHome e ↔ e ∈ cliffList := by
  by_cases hT : 18_300 ≤ e ∧ e < 22_100
  · have := allFrom_spec taperCheck 18_300 3_800 taper_checked (e - 18_300) (by omega)
    rw [show 18_300 + (e - 18_300) = e by omega] at this
    simp only [taperCheck, Bool.and_eq_true, beq_iff_eq] at this
    rw [← List.elem_iff, List.elem_eq_contains, ← this.1, decide_eq_true_iff]
  · have hnot : e ∉ cliffList ∨ e = 13_000 := by
      by_cases h13 : e = 13_000
      · exact Or.inr h13
      · left
        simp only [cliffList, List.mem_cons, List.not_mem_nil, or_false]
        omega
    rcases hnot with hnot | rfl
    · simp only [raiseLowersTakeHome, hnot, iff_false, Nat.not_lt]
      by_cases hlo : e < 18_304
      · exact takeHome_monotone_below_18304 e hlo (by
          intro h; apply hnot; subst h; simp [cliffList])
      · exact takeHome_monotone_above_22100 e (by omega)
    · simp only [raiseLowersTakeHome, cliffList, List.mem_cons, true_or, iff_true]
      have := cliff_13000
      omega

/-- In this weekly model the worst €1 raise from a whole-euro income through €100,000
    is from €18,304 to €18,305. Take-home pay falls by €150.47. -/
theorem worst_raise_loss :
    (∀ e, e ≤ 100_000 → takeHomeCents (e * 100) - takeHomeCents ((e + 1) * 100) ≤ 15_047) ∧
    takeHomeCents 1_830_400 - takeHomeCents 1_830_500 = 15_047 := by
  refine ⟨fun e he => ?_, by decide +kernel⟩
  by_cases hT : 18_300 ≤ e ∧ e < 22_100
  · have := allFrom_spec taperCheck 18_300 3_800 taper_checked (e - 18_300) (by omega)
    rw [show 18_300 + (e - 18_300) = e by omega] at this
    simp only [taperCheck, Bool.and_eq_true, decide_eq_true_eq] at this
    exact this.2
  · by_cases h13 : e = 13_000
    · subst h13
      have := cliff_13000
      omega
    · by_cases hlo : e < 18_304
      · have := takeHome_monotone_below_18304 e hlo h13
        omega
      · have := takeHome_monotone_above_22100 e (by omega)
        omega

/-- The list for the assumed weekly pay schedule has 61 entries. -/
theorem cliff_count : cliffList.length = 61 := rfl

/-- Each starting income occurs only once, so the 61 entries count distinct drops. -/
theorem cliff_list_nodup : cliffList.Nodup := by decide +kernel

/-- What a €1 raise from `e` euro costs in take-home pay, in cents (0 if it does not lower it). -/
def raiseLoss (e : Nat) : Nat := takeHomeCents (e * 100) - takeHomeCents ((e + 1) * 100)

/-- The size of each cliff, in cents and in list order: €78.84 at €13,000, €150.47 at €18,304,
    then 6 cents six times (€18,714 to €19,778), and 13 cents at every later one except 26 cents at
    €20,125 and €21,834. -/
theorem cliff_sizes :
    cliffList.map raiseLoss =
      [7884, 15047, 6, 6, 6, 6, 6, 6, 13, 26, 13, 13, 13, 13, 13, 13, 13, 13, 13, 13, 13, 13, 13,
       13, 13, 13, 13, 13, 13, 13, 13, 13, 13, 13, 13, 13, 13, 13, 13, 13, 13, 13, 13, 13, 13, 13,
       13, 13, 13, 13, 13, 13, 13, 13, 13, 13, 13, 13, 13, 13, 26] := by
  decide +kernel

/-! ### Full medical card and Class A eligibility throughout 2026 -/

/-- The person in the medical-card example, with age in completed years on
    31 December 2026. -/
structure MedicalCardEmployee where
  ageAtYearEnd : Nat
  fullMedicalCard : Bool
  classAEmploymentAllYear : Bool
  deriving DecidableEq, Repr

/-- Who `takeHomeReducedUscCents` describes. Aged 16 to 64 throughout 2026,
    the employee is over 16 and under pensionable age, so Social Welfare
    Consolidation Act 2005 s. 12(1)(a)(i) makes them a Class A contributor.
    Below 65 no Age Tax Credit or age exemption applies, so `payeAnnualCents`
    is the right income tax. The route to reduced USC is the full medical card.
    The age-70 route is out of scope: at 70 s. 12(1)(a) no longer applies, so
    Class A would be wrong. -/
def MedicalCardEmployee.inScope (p : MedicalCardEmployee) : Bool :=
  p.fullMedicalCard && p.classAEmploymentAllYear &&
    decide (17 ≤ p.ageAtYearEnd) && decide (p.ageAtYearEnd < 65)

/-- Nobody aged 65 or over, and so nobody on the age-70 USC route, is in scope.
    Everyone in scope holds a full medical card. -/
theorem medical_card_example_scope (p : MedicalCardEmployee) (h : p.inScope = true) :
    p.fullMedicalCard = true ∧ p.classAEmploymentAllYear = true ∧ p.ageAtYearEnd < 65 := by
  simp only [MedicalCardEmployee.inScope, Bool.and_eq_true, decide_eq_true_eq] at h
  exact ⟨h.1.1.1, h.1.1.2, h.2⟩

/-- Take-home pay for a single PAYE employee for whom
    `MedicalCardEmployee.inScope` holds, on the 39/13 weekly model. USC uses
    the reduced rates up to €60,000 and the standard rates above it. -/
def takeHomeReducedUscCents (g : Nat) : Nat :=
  g - payeAnnualCents g - IeLaw.Tax.USCReduced2026.usc2026Cents true g - prsiClassA2026Cents g

/-- For a Class A medical-card holder aged 16 to 64, a €1 raise from €60,000 cuts take-home
    pay by €312.43. USC rises by €313.03, income tax by €0.40 and PRSI is
    unchanged. At €60,593 net pay is still lower and at €60,594 it recovers. -/
theorem reduced_usc_60000_take_home_cliff :
    takeHomeReducedUscCents 6_000_000 - takeHomeReducedUscCents 6_000_100 = 31_243 ∧
    takeHomeReducedUscCents 6_059_300 < takeHomeReducedUscCents 6_000_000 ∧
    takeHomeReducedUscCents 6_000_000 ≤ takeHomeReducedUscCents 6_059_400 := by
  decide +kernel

/-- No earlier whole-euro income above €60,000 restores this medical-card
    holder's net pay. Above the USC ceiling the standard model applies. -/
theorem reduced_usc_no_earlier_recovery (e : Nat) (lo : 60_000 < e) (hi : e < 60_594) :
    takeHomeReducedUscCents (e * 100) < takeHomeReducedUscCents 6_000_000 := by
  have standard (n : Nat) (hn : 60_000 < n) :
      takeHomeReducedUscCents (n * 100) = takeHomeCents (n * 100) := by
    simp [takeHomeReducedUscCents, takeHomeCents, IeLaw.Tax.USCReduced2026.usc2026Cents,
      show ¬ (n * 100 ≤ 6_000_000) by omega]
  have mono (n : Nat) (h : e ≤ n) : takeHomeCents (e * 100) ≤ takeHomeCents (n * 100) := by
    induction h with
    | refl => exact Nat.le_refl _
    | step h ih =>
      exact Nat.le_trans ih (takeHome_monotone_above_22100 _ (Nat.le_trans (by omega : 22_100 ≤ e) h))
  rw [standard e lo]
  apply Nat.lt_of_le_of_lt (mono 60_593 (by omega))
  rw [← standard 60_593 (by decide)]
  exact reduced_usc_60000_take_home_cliff.2.1

end IeLaw.Tax.TakeHome2026
