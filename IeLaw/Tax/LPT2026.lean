/-!
# IeLaw.Tax.LPT2026

Local Property Tax basic charges for the valuation period 2026 to 2030 (Finance (Local Property
Tax) Act 2012, as amended), in whole euro cents (`Nat`) by declared market value in whole euro.

Sources, read on 13 December 2026:

* Revenue, "Valuation bands and rates",
  https://www.revenue.ie/en/property/local-property-tax/valuing-your-property/valuation-bands-rates.aspx ,
  table "Valuation bands and basic rates for the valuation period from 2026 to 2030":
  band 1 €1 to €240,000, €95; band 2 €240,001 to €315,000, €235; band 3 to €420,000, €333;
  band 4 to €525,000, €428; band 5 to €630,000, €523; band 6 to €735,000, €618; band 7 to
  €840,000, €713; band 8 to €945,000, €808; band 9 to €1,050,000, €903; band 10 to €1,155,000,
  €998; band 11 to €1,260,000, €1,094; band 12 to €1,365,000, €1,272; band 13 to €1,470,000,
  €1,535; band 14 to €1,575,000, €1,797; band 15 to €1,680,000, €2,060; band 16 to €1,785,000,
  €2,322; band 17 to €1,890,000, €2,585; band 18 to €1,995,000, €2,847; band 19 to €2,100,000,
  €3,110. Above €2.1 million the charge "is not calculated from a valuation band" and is 0.0906%
  of the first €1.26 million, 0.25% of the portion between €1.26 million and €2.1 million and
  0.3% of the portion above €2.1 million. Each local authority can increase the basic rate by up
  to 25% or decrease it by up to 15%.
* Revenue, "Valuing your property",
  https://www.revenue.ie/en/property/local-property-tax/valuing-your-property/index.aspx :
  the valuation date is 1 November 2025 and it "determines your LPT charge for the years 2026 to
  2030".

The Revenue pages do not name the amending Act that set these bands, so none is cited here.
The 2026 local adjustment factors for each local authority were not confirmed (the page shows
2027 figures), so the factor is a parameter.

Modelling choices: above €2.1 million the 0.3% slice is floored to whole cents. Exemptions,
deferrals and the local adjustment factor tables are out of scope.
-/

namespace IeLaw.Tax.LPT2026

/-- A step schedule: the charge `c` of the first `(u, c)` with `v ≤ u`, and `tail v` past the
    last band. -/
def stepFn : List (Nat × Nat) → (Nat → Nat) → Nat → Nat
  | [], tail, v => tail v
  | (u, c) :: rest, tail, v => if v ≤ u then c else stepFn rest tail v

/-- Upper limit of each band in euro and its basic charge in cents. -/
def bandTable : List (Nat × Nat) :=
  [(240_000, 9_500), (315_000, 23_500), (420_000, 33_300), (525_000, 42_800),
   (630_000, 52_300), (735_000, 61_800), (840_000, 71_300), (945_000, 80_800),
   (1_050_000, 90_300), (1_155_000, 99_800), (1_260_000, 109_400), (1_365_000, 127_200),
   (1_470_000, 153_500), (1_575_000, 179_700), (1_680_000, 206_000), (1_785_000, 232_200),
   (1_890_000, 258_500), (1_995_000, 284_700), (2_100_000, 311_000)]

/-- The charge above €2.1 million: 0.0906% of €1,260,000 is €1,141.56, 0.25% of €840,000 is
    €2,100, and 0.3% of €x is 0.3x cents. -/
def aboveTopCents (v : Nat) : Nat :=
  114_156 + 210_000 + (v - 2_100_000) * 3 / 10

/-- Basic LPT charge for 2026 in cents on a declared market value of `v` euro. -/
def lptBasicCents (v : Nat) : Nat := stepFn bandTable aboveTopCents v

/-- LPT after a local adjustment factor of `laf` percent (from −15 to +25), floored to whole
    cents. -/
def lptAdjustedCents (laf : Int) (v : Nat) : Int :=
  (lptBasicCents v : Int) * (100 + laf) / 100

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
    lptBasicCents v ≤ lptBasicCents (v + 1) ∧ lptBasicCents (v + 1) ≤ lptBasicCents v + 26_300 :=
  stepFn_step 26_300 aboveTopCents aboveTop_step bandTable (by decide) v

/-- The charge never falls as the value rises: the step from band 19 to the rate schedule above
    €2.1 million is upward, so the schedule has no reverse cliff. -/
theorem lpt_monotone (v₁ v₂ : Nat) (h : v₁ ≤ v₂) : lptBasicCents v₁ ≤ lptBasicCents v₂ := by
  induction h with
  | refl => exact Nat.le_refl _
  | step _ ih => exact Nat.le_trans ih (lpt_step _).1

/-- The largest one-euro jump is €263, reached first from €1,365,000 to €1,365,001 (band 12 to
    band 13). -/
theorem largest_jump :
    lptBasicCents 1_365_001 - lptBasicCents 1_365_000 = 26_300 := by
  decide

/-- The rate schedule at each band's midpoint, in millionths of a euro, doubled: `s` is twice the
    midpoint in euro. -/
def scheduleMicroTimesTwo (s : Nat) : Nat :=
  906 * min s 2_520_000 + 2_500 * (min s 4_200_000 - 2_520_000) + 3_000 * (s - 4_200_000)

/-- Bands as (lower, upper, charge in euro). -/
def bands : List (Nat × Nat × Nat) :=
  [(1, 240_000, 95), (240_001, 315_000, 235), (315_001, 420_000, 333), (420_001, 525_000, 428),
   (525_001, 630_000, 523), (630_001, 735_000, 618), (735_001, 840_000, 713),
   (840_001, 945_000, 808), (945_001, 1_050_000, 903), (1_050_001, 1_155_000, 998),
   (1_155_001, 1_260_000, 1_094), (1_260_001, 1_365_000, 1_272), (1_365_001, 1_470_000, 1_535),
   (1_470_001, 1_575_000, 1_797), (1_575_001, 1_680_000, 2_060), (1_680_001, 1_785_000, 2_322),
   (1_785_001, 1_890_000, 2_585), (1_890_001, 1_995_000, 2_847), (1_995_001, 2_100_000, 3_110)]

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

/-- How the bands were priced. For bands 3 to 19 the charge is within €1 of the above-€2.1 million
    rate schedule (0.0906%, then 0.25%) applied at the middle of the band. Bands 1 and 2 are not:
    they are priced €13.72 and €16.415 below it (the schedule gives €108.72 and €251.415). -/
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

/-- A local adjustment factor keeps the charge monotone, for any factor from −15% to +25%. -/
theorem adjusted_monotone (laf : Int) (hl : -15 ≤ laf) (hu : laf ≤ 25) (v₁ v₂ : Nat)
    (h : v₁ ≤ v₂) : lptAdjustedCents laf v₁ ≤ lptAdjustedCents laf v₂ := by
  have hm := lpt_monotone v₁ v₂ h
  unfold lptAdjustedCents
  have hk : (0 : Int) ≤ 100 + laf := by omega
  have : (lptBasicCents v₁ : Int) * (100 + laf) ≤ (lptBasicCents v₂ : Int) * (100 + laf) :=
    Int.mul_le_mul_of_nonneg_right (by exact_mod_cast hm) hk
  exact Int.ediv_le_ediv (by decide) this

end IeLaw.Tax.LPT2026
