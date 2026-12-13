/-!
# IeLaw.Tax.LPT2026

Local Property Tax for 2026 to 2030 on a positive whole-euro chargeable value.
The valuation date is 1 November 2025. Revenue's table gives whole-euro
amounts for bands 1 to 19. Above €2.1 million the charge uses 0.0906% of the
first €1.26 million, 0.25% of the next €840,000 and 0.3% of the excess.

* Revenue, valuation date and table of valuation bands and basic rates
  https://www.revenue.ie/en/property/local-property-tax/valuing-your-property/index.aspx
  https://www.revenue.ie/en/property/local-property-tax/valuing-your-property/valuation-bands-rates.aspx
* Finance (Local Property Tax) Act 2012 (No. 52), ss. 17, 19 and 20
  https://revisedacts.lawreform.ie/eli/2012/act/52/section/17/revised/en/html
  https://revisedacts.lawreform.ie/eli/2012/act/52/section/19/revised/en/html
  https://revisedacts.lawreform.ie/eli/2012/act/52/section/20/revised/en/html
* Finance (Local Property Tax and Other Provisions) (Amendment) Act 2025
  (No. 6), ss. 8 and 9, in effect for 2026
  https://www.irishstatutebook.ie/eli/2025/act/6/enacted/en/print.html

`lptBasicCents` follows Revenue's displayed bands. `statutoryMicro` uses the
s. 17 amounts and midpoint formulas in millionths of a euro. Local variation
applies to the latter before any rounding. Flooring to cents is a model
convention. Zero is outside the bands and returns zero as a sentinel.
Section 17(8) deemed band 1 for local authorities and approved housing bodies,
exemptions, deferrals and individual council resolutions are outside scope.
-/

namespace IeLaw.Tax.LPT2026

/-- A step schedule: the charge `c` of the first `(u, c)` with `v ≤ u`, and `tail v` past the
    last band. -/
def stepFn : List (Nat × Nat) → (Nat → Nat) → Nat → Nat
  | [], tail, v => tail v
  | (u, c) :: rest, tail, v => if v ≤ u then c else stepFn rest tail v

/-- Revenue bands as (lower, upper, displayed charge), all in euro. -/
def bands : List (Nat × Nat × Nat) :=
  [(1, 240_000, 95), (240_001, 315_000, 235), (315_001, 420_000, 333), (420_001, 525_000, 428),
   (525_001, 630_000, 523), (630_001, 735_000, 618), (735_001, 840_000, 713),
   (840_001, 945_000, 808), (945_001, 1_050_000, 903), (1_050_001, 1_155_000, 998),
   (1_155_001, 1_260_000, 1_094), (1_260_001, 1_365_000, 1_272), (1_365_001, 1_470_000, 1_535),
   (1_470_001, 1_575_000, 1_797), (1_575_001, 1_680_000, 2_060), (1_680_001, 1_785_000, 2_322),
   (1_785_001, 1_890_000, 2_585), (1_890_001, 1_995_000, 2_847), (1_995_001, 2_100_000, 3_110)]

/-- Upper band limits in euro and Revenue's displayed charges in cents. -/
def bandTable : List (Nat × Nat) :=
  bands.map fun (_, upper, displayed) => (upper, displayed * 100)

/-- The charge above €2.1 million: 0.0906% of €1,260,000 is €1,141.56, 0.25% of €840,000 is
    €2,100, and 0.3% of €x is 0.3x cents. -/
def aboveTopCents (v : Nat) : Nat :=
  114_156 + 210_000 + (v - 2_100_000) * 3 / 10

/-- Displayed basic charges through band 19 and the above-band calculation
    floored to cents. A value of zero has no band. -/
def lptBasicCents (v : Nat) : Nat :=
  if v = 0 then 0 else stepFn bandTable aboveTopCents v

/-! ### Theorems -/

/-- Band edges. €1 of extra value moves a home from band 1 (€95) to band 2 (€235), a €140 rise;
    from €2,100,000 to €2,100,001 the charge leaves band 19 (€3,110) for the rate schedule
    (€3,241.56), a €131.56 rise. -/
theorem band_edges :
    lptBasicCents 240_000 = 9_500 ∧ lptBasicCents 240_001 = 23_500 ∧
    lptBasicCents 2_100_000 = 311_000 ∧ lptBasicCents 2_100_001 = 324_156 := by
  decide

/-- Each band's charge is no more than the next band's (or the schedule just past the last band),
    and no more than `J` below it. -/
def chainOK (J : Nat) : List (Nat × Nat) → (Nat → Nat) → Bool
  | [], _ => true
  | (u, c) :: rest, tail =>
      decide (c ≤ stepFn rest tail (u + 1)) && decide (stepFn rest tail (u + 1) ≤ c + J) &&
        chainOK J rest tail

theorem stepFn_step (J : Nat) (tail : Nat → Nat)
    (ht : ∀ v, tail v ≤ tail (v + 1) ∧ tail (v + 1) ≤ tail v + J) :
    ∀ l, chainOK J l tail = true →
      ∀ v, stepFn l tail v ≤ stepFn l tail (v + 1) ∧ stepFn l tail (v + 1) ≤ stepFn l tail v + J
  | [], _, v => ht v
  | (u, c) :: rest, h, v => by
    simp only [chainOK, Bool.and_eq_true, decide_eq_true_eq] at h
    obtain ⟨⟨h1, h2⟩, h3⟩ := h
    have ih := stepFn_step J tail ht rest h3
    simp only [stepFn]
    by_cases hv : v + 1 ≤ u
    · have hv' : v ≤ u := by omega
      simp only [hv, hv', ↓reduceIte]
      omega
    · by_cases hu : v = u
      · subst hu
        simp only [Nat.le_refl, hv, ↓reduceIte]
        exact ⟨h1, h2⟩
      · have hv' : ¬ v ≤ u := by omega
        simp only [hv, hv', ↓reduceIte]
        exact ih v

theorem aboveTop_step (v : Nat) :
    aboveTopCents v ≤ aboveTopCents (v + 1) ∧ aboveTopCents (v + 1) ≤ aboveTopCents v + 26_300 := by
  simp only [aboveTopCents]
  omega

/-- One euro more of value never lowers the charge, and never raises it by more than €263. -/
theorem lpt_step (v : Nat) :
    lptBasicCents v ≤ lptBasicCents (v + 1) ∧ lptBasicCents (v + 1) ≤ lptBasicCents v + 26_300 := by
  by_cases hv : v = 0
  · subst v
    decide
  · simpa only [lptBasicCents, hv, Nat.succ_ne_zero, ↓reduceIte] using
      stepFn_step 26_300 aboveTopCents aboveTop_step bandTable (by decide) v

/-- The charge never falls as the value rises: the step from band 19 to the rate schedule above
    €2.1 million is upward, so the schedule has no reverse cliff. -/
theorem lpt_monotone (v₁ v₂ : Nat) (h : v₁ ≤ v₂) : lptBasicCents v₁ ≤ lptBasicCents v₂ := by
  induction h with
  | refl => exact Nat.le_refl _
  | step _ ih => exact Nat.le_trans ih (lpt_step _).1

/-- Revenue's displayed charges attain the €263 bound between bands 12 and 13. -/
theorem largest_jump :
    lptBasicCents 1_365_001 - lptBasicCents 1_365_000 = 26_300 := by
  decide

/-- The rate schedule at each band's midpoint, in millionths of a euro, doubled: `s` is twice the
    midpoint in euro. -/
def scheduleMicroTimesTwo (s : Nat) : Nat :=
  906 * min s 2_520_000 + 2_500 * (min s 4_200_000 - 2_520_000) + 3_000 * (s - 4_200_000)

/-- Whether a band's charge is within €1 of the rate schedule at the band's midpoint. -/
def nearSchedule (b : Nat × Nat × Nat) : Bool :=
  let s := b.1 - 1 + b.2.1
  let f := scheduleMicroTimesTwo s
  let c := b.2.2 * 2_000_000
  decide (c ≤ f + 2_000_000) && decide (f ≤ c + 2_000_000)

/-- The `bands` table matches `lptBasicCents` at both ends of every band. -/
theorem bands_match_function :
    bands.all (fun b => lptBasicCents b.1 == b.2.2 * 100 && lptBasicCents b.2.1 == b.2.2 * 100)
      = true := by
  decide

/-- Revenue's whole-euro amounts for bands 3 to 19 are within €1 of the s. 17
    midpoint products. Applying that schedule hypothetically to bands 1 and 2
    gives €108.72 and €251.415, €13.72 and €16.415 above the fixed amounts. -/
theorem bands_follow_schedule_except_lowest_two :
    (bands.drop 2).all nearSchedule = true ∧
    (bands.take 2).all (fun b => !nearSchedule b) = true ∧
    scheduleMicroTimesTwo 240_000 = 217_440_000 ∧
    scheduleMicroTimesTwo 555_000 = 502_830_000 := by
  decide

/-- Effective rate on a €240,000 home: €95 is under 0.04% of its value, against 0.0906% on the
    first €1.26 million of a home over €2.1 million. -/
theorem band1_effective_rate : lptBasicCents 240_000 * 10_000 < 4 * 240_000 * 100 := by
  decide

/-! ### Statutory products and fractional local adjustments -/

/-- Section 17(2) to (5). Bands 1 and 2 have fixed amounts. The midpoints
    in the statutory table for the rest are halfway between successive upper
    bounds, so twice the midpoint is the lower bound minus one plus the upper. -/
def statutoryBandTable : List (Nat × Nat) :=
  bands.map fun (lower, upper, amount) =>
    (upper, if upper ≤ 315_000 then amount * 1_000_000
            else scheduleMicroTimesTwo (lower - 1 + upper) / 2)

/-- Section 17(6) above €2.1 million, in millionths of a euro. -/
def aboveTopMicro (v : Nat) : Nat :=
  1_260_000 * 906 + 840_000 * 2_500 + (v - 2_100_000) * 3_000

/-- Unrounded section 17 amount in millionths of a euro, before local variation. -/
def statutoryMicro (v : Nat) : Nat :=
  if v = 0 then 0 else stepFn statutoryBandTable aboveTopMicro v

/-- Band 3 gives €332.955 before rounding. The band 12 to 13 increase is
    €262.50 before rounding and €263 in the published whole-euro table. -/
theorem statutory_and_displayed_charges :
    statutoryMicro 0 = 0 ∧ lptBasicCents 0 = 0 ∧
    statutoryMicro 315_001 = 332_955_000 ∧ lptBasicCents 315_001 = 33_300 ∧
    statutoryMicro 1_365_001 - statutoryMicro 1_365_000 = 262_500_000 ∧
    lptBasicCents 1_365_001 - lptBasicCents 1_365_000 = 26_300 := by decide

/-- The statutory products also increase monotonically across band boundaries. -/
theorem statutory_monotone (v₁ v₂ : Nat) (h : v₁ ≤ v₂) :
    statutoryMicro v₁ ≤ statutoryMicro v₂ := by
  have ht (v : Nat) : aboveTopMicro v ≤ aboveTopMicro (v + 1) ∧
      aboveTopMicro (v + 1) ≤ aboveTopMicro v + 262_500_000 := by
    unfold aboveTopMicro
    omega
  induction h with
  | refl => exact Nat.le_refl _
  | @step v _ ih =>
    apply Nat.le_trans ih
    by_cases hz : v = 0
    · simp [statutoryMicro, hz]
    · simpa only [statutoryMicro, hz, Nat.succ_ne_zero, ↓reduceIte] using
        (stepFn_step 262_500_000 aboveTopMicro ht statutoryBandTable (by decide) v).1

/-- Section 20(5) allows at most a 25% increase or a 15% decrease. The Act
    does not say whether the percentage must be whole. Revenue's 2027 table
    lists −7.5%, so the factor here is a fraction: numerator −15 and
    denominator 2 give −7.5%. -/
structure LocalAdjustment where
  numerator : Int
  denominator : Int
  positive : 0 < denominator
  lower : -15 * denominator ≤ numerator
  upper : numerator ≤ 25 * denominator

/-- Sections 19 and 20 vary each fixed amount and each rate by the same
    percentage. Scale the unrounded product and floor once to cents. -/
def lptAdjustedCents (laf : LocalAdjustment) (v : Nat) : Int :=
  (statutoryMicro v : Int) * (100 * laf.denominator + laf.numerator) /
    (1_000_000 * laf.denominator)

/-- Revenue lists −7.5% for South Dublin County Council for 2027. Applying
    that factor to band 3 as an illustration gives €307.98 after the model's cent floor. -/
theorem fractional_adjustment_example :
    lptAdjustedCents ⟨-15, 2, by decide, by decide, by decide⟩ 315_001 = 30_798 := by decide

/-- Every permitted fractional adjustment preserves monotonicity. -/
theorem adjusted_monotone (laf : LocalAdjustment) (v₁ v₂ : Nat)
    (h : v₁ ≤ v₂) : lptAdjustedCents laf v₁ ≤ lptAdjustedCents laf v₂ := by
  have hm := statutory_monotone v₁ v₂ h
  have := laf.positive
  have := laf.lower
  unfold lptAdjustedCents
  apply Int.ediv_le_ediv (by omega)
  exact Int.mul_le_mul_of_nonneg_right (by exact_mod_cast hm) (by omega)

end IeLaw.Tax.LPT2026
