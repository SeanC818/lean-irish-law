import IeLaw.Tax.IncomeTax2026

/-!
# IeLaw.Tax.USCReduced2026

The reduced rates of Universal Social Charge for 2026, in whole euro cents (`Nat`), and the cliff
at the €60,000 income limit.

Sources, read on 13 December 2026:

* Revenue, "Reduced rates of USC",
  https://www.revenue.ie/en/jobs-and-pensions/usc/reduced-rates.aspx :
  "Reduced rates of USC will apply if your income is €60,000 or less and: you are aged 70 or
  older, or hold a full Medical Card (not a GP visit card)." "If your income is more than
  €60,000, the standard rates of USC apply." "The reduced rates for 2026 are: 0.5% on the first
  €12,012 and 2% on the balance."
* Revenue, "Standard rates and thresholds",
  https://www.revenue.ie/en/jobs-and-pensions/usc/standard-rates-thresholds.aspx :
  2026 standard rates 0.5% on the first €12,012, 2% on the next €16,688, 3% on the next €41,344
  and 8% on the balance. These are `IeLaw.Tax.IncomeTax2026.uscAnnualCents`.
* Revenue, "Exempt payments and income",
  https://www.revenue.ie/en/jobs-and-pensions/usc/exempt-payments-income.aspx :
  "The exemption limit for 2026 is €13,000." The reduced rates sit inside that exemption, so an
  eligible person on €13,000 or less pays no USC, as with the standard rates. (The page says
  "less than the exemption limit"; the existing standard-rate model exempts exactly €13,000,
  and this file follows it. The statute, TCA 1997 s. 531AN, could not be fetched to settle it.)

Modelling choices:

* Eligibility (aged 70 or over, or a full medical card holder) is a `Bool` the caller supplies.
* The €60,000 test is applied to the same income figure that USC is charged on. Revenue's page
  says only "your income"; for a single person whose income is all chargeable to USC these are
  the same.
* Each rate slice is floored to whole cents, as in the standard-rate model.
-/

namespace IeLaw.Tax.USCReduced2026

open IeLaw.Tax.IncomeTax2026 (uscAnnualCents)

/-- USC at the 2026 reduced rates: nil up to €13,000, otherwise 0.5% on the first €12,012 and
    2% on the balance. -/
def uscReducedAnnualCents (g : Nat) : Nat :=
  if g ≤ 1_300_000 then 0
  else min g 1_201_200 * 5 / 1000 + (g - 1_201_200) * 20 / 1000

/-- USC for 2026 for a person who is or is not aged 70 or over or a full medical card holder. -/
def usc2026Cents (eligible : Bool) (g : Nat) : Nat :=
  if eligible && decide (g ≤ 6_000_000) then uscReducedAnnualCents g else uscAnnualCents g

/-- Income left after USC alone. -/
def netOfUscCents (eligible : Bool) (g : Nat) : Nat := g - usc2026Cents eligible g

/-! ### Theorems -/

/-- Values at the edge. On €60,000 an eligible person pays €1,019.82 of USC. On €60,000.01 they
    pay the standard €1,332.82, and on €60,001 they pay €1,332.85. -/
theorem usc_at_60000_edge :
    usc2026Cents true 6_000_000 = 101_982 ∧
    usc2026Cents true 6_000_001 = 133_282 ∧
    usc2026Cents true 6_000_100 = 133_285 := by
  decide +kernel

/-- The €60,000 cliff. For an eligible person, a €1 raise from €60,000 to €60,001 raises USC by
    €313.03 and so cuts income after USC by €312.03. -/
theorem usc_60000_cliff :
    usc2026Cents true 6_000_100 - usc2026Cents true 6_000_000 = 31_303 ∧
    netOfUscCents true 6_000_000 - netOfUscCents true 6_000_100 = 31_203 := by
  decide +kernel

/-- Up to €60,000 the reduced rates never cost more than the standard rates. -/
theorem reduced_le_standard (g : Nat) : uscReducedAnnualCents g ≤ uscAnnualCents g := by
  simp only [uscReducedAnnualCents, uscAnnualCents]
  repeat' split
  all_goals omega

/-- Dead zone. Every income from one cent over €60,000 up to €60,322.67 leaves an eligible person
    with less after USC than €60,000 does. -/
theorem usc_60000_dead_zone (g : Nat) (hLo : 6_000_001 ≤ g) (hHi : g ≤ 6_032_267) :
    netOfUscCents true g < netOfUscCents true 6_000_000 := by
  have h0 : netOfUscCents true 6_000_000 = 5_898_018 := by decide +kernel
  rw [h0]
  have hn : ¬ (g ≤ 6_000_000) := by omega
  simp only [netOfUscCents, usc2026Cents, uscAnnualCents, hn, decide_false, Bool.and_false,
    Bool.false_eq_true, ↓reduceIte]
  have h1 : ¬ (g ≤ 1_300_000) := by omega
  have h2 : g > 1_201_200 := by omega
  have h3 : g > 2_870_000 := by omega
  have h4 : ¬ (g > 7_004_400) := by omega
  simp only [h1, h2, h3, h4, ↓reduceIte]
  omega

/-- The dead zone ends exactly at €60,322.68, and €60,323 is the first whole-euro income above
    €60,000 that leaves as much after USC as €60,000 does. -/
theorem usc_60000_recovery :
    netOfUscCents true 6_032_267 < netOfUscCents true 6_000_000 ∧
    netOfUscCents true 6_000_000 ≤ netOfUscCents true 6_032_268 ∧
    netOfUscCents true 6_032_200 < netOfUscCents true 6_000_000 ∧
    netOfUscCents true 6_000_000 ≤ netOfUscCents true 6_032_300 := by
  decide +kernel

/-- Between the two edges the reduced rates have a top marginal rate of 2%, so income after USC
    never falls on a raise from above €13,000 up to €60,000. The two cliffs at €13,000 and
    €60,000 are the only places a raise can cost an eligible person more than it gives. -/
theorem reduced_net_monotone_between_edges (g₁ g₂ : Nat) (h : g₁ ≤ g₂)
    (h1 : 1_300_000 < g₁) (h2 : g₂ ≤ 6_000_000) :
    netOfUscCents true g₁ ≤ netOfUscCents true g₂ := by
  have h1' : g₁ ≤ 6_000_000 := by omega
  simp only [netOfUscCents, usc2026Cents, uscReducedAnnualCents, h1', h2, decide_true,
    Bool.and_self, ↓reduceIte]
  repeat' split
  all_goals omega

/-- The €13,000 exemption cliff is the same at the reduced rates: a €1 raise from €13,000 to
    €13,001 costs an eligible person €79.84 of USC. -/
theorem reduced_13000_cliff :
    usc2026Cents true 1_300_000 = 0 ∧ usc2026Cents true 1_300_100 = 7_984 := by
  decide +kernel

end IeLaw.Tax.USCReduced2026
