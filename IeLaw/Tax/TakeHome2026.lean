import IeLaw.Tax.IncomeTax2026
import IeLaw.Tax.IncomeTaxStatus2026
import IeLaw.Tax.USCReduced2026

/-!
# IeLaw.Tax.TakeHome2026

Take-home pay for a single PAYE employee in 2026 (income tax, USC and Class A PRSI together), and
the complete list of whole-euro gross incomes from €0 to €100,000 where a €1 raise lowers
take-home pay.

The three charges are the ones already in `IeLaw.Tax.IncomeTax2026`:

* income tax: `payeAnnualCents`, which `IeLaw.Tax.IncomeTaxStatus2026.taxSinglePAYE_eq_payeAnnualCents`
  shows equal to the single PAYE model built from Revenue's 2026 rate bands and credits;
* USC: `uscAnnualCents` (Revenue, https://www.revenue.ie/en/jobs-and-pensions/usc/standard-rates-thresholds.aspx);
* Class A PRSI: `prsiWeeklyCents`, with the €352 weekly threshold and the tapered €12 weekly
  PRSI credit.

The 2026 PRSI rate change is applied by date. Revenue states for Class S that the rate is 4.2% up
to 30 September 2026 and 4.35% from 1 October 2026
(https://revenue.ie/en/self-assessment-and-self-employment/guide-to-self-assessment/prsi-need-pay.aspx);
gov.ie's "PRSI Class A Rates" page (https://www.gov.ie/en/publication/ffa563-prsi-class-a-rates)
gives the same change for Class A employees. 1 January to 30 September 2026 is exactly 273 days,
or 39 weeks, so the model charges 39 weekly pay periods at 4.2% and 13 at 4.35%.

Modelling choices:

* Pay is 52 equal weekly amounts of `gross / 52` cents (floored), and PRSI is worked out each
  week with the half-up cent rounding of the existing model.
* All amounts are whole euro cents.

## Result

In whole euro from €0 to €100,000, a €1 raise lowers take-home pay at exactly 61 incomes
(`cliffList`). Two are structural:

* €13,000 → €13,001: the USC exemption ends and USC is charged on all income, a loss of €78.84;
* €18,304 → €18,305: weekly pay passes €352 and PRSI starts, a loss of €150.47. This is the worst
  one (`worst_raise_loss`).

The other 59 lie between €18,714 and €21,834, inside the PRSI credit taper (weekly pay €352.01 to
about €424). There the credit falls by one sixth of each extra euro, so PRSI rises by about 21%
of each extra euro, and the per-week rounding of both the 4.2% or 4.35% charge and the credit
sometimes adds a cent in the same week. A €1 raise adds 1 or 2 cents to weekly pay; when both
roundings tick in all 52 weeks, PRSI rises by €1.04. Those losses are 6, 13 or 26 cents. Above
€22,100 PRSI rises by at most 52 cents per €1, and with 40% tax and 8% USC that still never
exceeds the raise, so there are no more cliffs up to €100,000 (or beyond: `takeHome_monotone_above_22100`).
-/

namespace IeLaw.Tax.TakeHome2026

open IeLaw.Tax.IncomeTax2026

/-- Annual Class A employee PRSI for 2026 on gross `g`: 39 weeks at 4.2% and 13 at 4.35%. -/
def prsiClassA2026Cents (g : Nat) : Nat :=
  39 * prsiWeeklyCents (g / 52) 420 + 13 * prsiWeeklyCents (g / 52) 435

/-- Take-home pay in cents for a single PAYE employee on gross `g` cents in 2026. -/
def takeHomeCents (g : Nat) : Nat :=
  g - payeAnnualCents g - uscAnnualCents g - prsiClassA2026Cents g

/-- A €1 raise from `e` whole euro lowers take-home pay. -/
abbrev raiseLowersTakeHome (e : Nat) : Prop :=
  takeHomeCents ((e + 1) * 100) < takeHomeCents (e * 100)

/-- Every whole-euro gross income from €0 to €100,000 where a €1 raise lowers take-home pay. -/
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

/-- Below €352 a week there is no Class A PRSI. -/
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

/-- Above €22,100 a €1 raise never lowers take-home pay. -/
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

/-- The complete list. For every whole-euro gross income `e` from €0 to €100,000, a €1 raise
    lowers take-home pay if and only if `e` is in `cliffList` (61 incomes). -/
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

/-- The worst cliff. From €0 to €100,000, no €1 raise costs more than €150.47 of take-home pay,
    and the raise from €18,304 to €18,305 costs exactly that. -/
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

theorem cliff_count : cliffList.length = 61 := rfl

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

/-! ### People on the reduced USC rates -/

/-- Take-home pay for a single PAYE employee aged 70 or over or holding a full medical card. -/
def takeHomeReducedUscCents (g : Nat) : Nat :=
  g - payeAnnualCents g - IeLaw.Tax.USCReduced2026.usc2026Cents true g - prsiClassA2026Cents g

/-- For someone on the reduced USC rates, a €1 raise from €60,000 to €60,001 cuts take-home pay by
    €312.43 (the €1 raise, less €313.03 more USC and 40 cents more income tax; PRSI is unchanged),
    and take-home pay does not get back to its €60,000 level until €60,594. -/
theorem reduced_usc_60000_take_home_cliff :
    takeHomeReducedUscCents 6_000_000 - takeHomeReducedUscCents 6_000_100 = 31_243 ∧
    takeHomeReducedUscCents 6_059_300 < takeHomeReducedUscCents 6_000_000 ∧
    takeHomeReducedUscCents 6_000_000 ≤ takeHomeReducedUscCents 6_059_400 := by
  decide +kernel

end IeLaw.Tax.TakeHome2026
