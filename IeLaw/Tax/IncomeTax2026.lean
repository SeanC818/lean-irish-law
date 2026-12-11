/-!
# IeLaw.Tax.IncomeTax2026

Exact integer-cent formalization of Ireland's **2026 personal income tax system**
(Taxes Consolidation Act 1997 + Finance Act 2025 + Social Welfare Consolidation Act 2005 s. 13,
single PAYE employee, Class A PRSI):
- **PAYE (Income Tax):** 20% up to €44,000, 40% above; €2,000 Personal + €2,000 Employee credits.
- **USC (Part 18D TCA 1997):** Exempt if annual chargeable income ≤ €13,000; if > €13,000,
  charged on entire income at 0.5% (≤ €12,012), 2% (to €28,700), 3% (to €70,044), 8% (> €70,044).
- **PRSI Class A Employee:** 0% if weekly reckonable earnings ≤ €352.00; above €352.00,
  4.20% (Jan–Sep 2026) or 4.35% (from 1 Oct 2026) rounded half-up to nearest cent, minus the
  tapered PRSI credit `max 0 (€12.00 − roundHalfUp((weekly − €352.01) / 6))` (matching the
  Department of Social Protection's published 2026 worked example at €377.00/wk → €8.57).

All amounts are exact **Euro cents (`Nat`)** — zero floats, zero custom axioms.
-/

namespace IeLaw.Tax.IncomeTax2026

/-- Half-up integer division `round(a / b)` for positive `b`. -/
def divRoundHalfUp (a b : Nat) : Nat :=
  (a + b / 2) / b

/-- Annual PAYE income tax in cents for a single PAYE employee (2026).
    Standard rate band: €44,000 (20%), higher rate: 40%, credits: €4,000 (€2k personal + €2k PAYE). -/
def payeAnnualCents (grossCents : Nat) : Nat :=
  let stdBand := 4_400_000 -- €44,000.00
  let credits := 400_000   -- €4,000.00
  let grossTax :=
    if grossCents ≤ stdBand then
      (grossCents * 20) / 100
    else
      (stdBand * 20) / 100 + ((grossCents - stdBand) * 40) / 100
  grossTax - credits

/-- Annual Universal Social Charge (USC) in cents (2026 standard rates; reduced rates for
    medical-card holders / age 70+ are outside this fragment).
    Exemption: ≤ €13,000.00 pays €0; above €13,000.00 pays on ENTIRE income from €0.
    Note: each band is floored to whole cents (`(b * rate) / 1000`), giving a model breakeven
    of €13,081.44 (exact/half-up breakeven is €13,081.45). -/
def uscAnnualCents (grossCents : Nat) : Nat :=
  if grossCents ≤ 1_300_000 then
    0
  else
    let b1 := min grossCents 1_201_200
    let b2 := if grossCents > 1_201_200 then min (grossCents - 1_201_200) (2_870_000 - 1_201_200) else 0
    let b3 := if grossCents > 2_870_000 then min (grossCents - 2_870_000) (7_004_400 - 2_870_000) else 0
    let b4 := if grossCents > 7_004_400 then grossCents - 7_004_400 else 0
    (b1 * 5) / 1000 + (b2 * 20) / 1000 + (b3 * 30) / 1000 + (b4 * 80) / 1000

/-- Tapered weekly PRSI Class A credit in cents (`max 0 (€12 − roundHalfUp((w − €352.01) / 6))`).
    With half-up cent rounding, this hits €0 at €423.98/wk (one cent after €423.97/wk = €0.01). -/
def prsiCreditWeeklyCents (weeklyCents : Nat) : Nat :=
  if weeklyCents ≤ 35_200 then
    0
  else
    1_200 - divRoundHalfUp (weeklyCents - 35_201) 6

/-- Weekly PRSI Class A employee charge in cents given `rateBps` (420 = 4.20%, 435 = 4.35%).
    Matches Department of Social Protection worked-example rounding:
    - ≤ €352.00/wk: €0.
    - > €352.00/wk: gross PRSI rounded half-up to nearest cent, minus `prsiCreditWeeklyCents`. -/
def prsiWeeklyCents (weeklyCents : Nat) (rateBps : Nat) : Nat :=
  if weeklyCents ≤ 35_200 then
    0
  else
    let grossPrsi := divRoundHalfUp (weeklyCents * rateBps) 10_000
    grossPrsi - prsiCreditWeeklyCents weeklyCents

/-- Net annual take-home pay in cents (single PAYE employee, assuming uniform weekly pay
    and a single effective PRSI rate `prsiRateBps` across 52 weeks). -/
def netAnnualCents (grossCents : Nat) (prsiRateBps : Nat := 435) : Nat :=
  let weekly := grossCents / 52
  grossCents - payeAnnualCents grossCents - uscAnnualCents grossCents - 52 * prsiWeeklyCents weekly prsiRateBps

/-! ### Machine-Checked Tax Theorems (Zero Custom Axioms) -/

/-- **Conformance check against Department of Social Protection published 2026 worked example:**
    At €377.00/week and 4.35% PRSI, gross charge rounds to €16.40, tapered credit is €7.83,
    and net employee PRSI is exactly **€8.57** (857 cents). -/
theorem prsi_dept_worked_example_377 :
    prsiWeeklyCents 37_700 435 = 857 := by
  decide

/-- **T1 (Real 2026 USC €13,000 Cliff-Edge):**
    Earning €13,000.00/year gives €13,000.00 net; earning €13,001.00/year (+€1 raise)
    drops net take-home pay to €12,921.16 — a net loss of **€78.84** from a **€1 raise**. -/
theorem usc_13000_cliff_edge :
    netAnnualCents 1_300_000 = 1_300_000 ∧
    netAnnualCents 1_300_100 = 1_292_116 ∧
    netAnnualCents 1_300_100 < netAnnualCents 1_300_000 := by
  decide

/-- **T2 (Complete Cent-by-Cent USC Dead Zone Characterization):**
    EVERY SINGLE CENT `g` from €13,000.01 (`1_300_001`) through €13,081.43 (`1_308_143`)
    yields strictly LESS net pay than €13,000.00 (`1_300_000`), and the exact first
    cent of recovery is **€13,081.44** (`1_308_144`). -/
theorem usc_dead_zone_every_cent_1300001_to_1308143 (g : Nat)
    (hLo : 1_300_001 ≤ g) (hHi : g ≤ 1_308_143) :
    netAnnualCents g < netAnnualCents 1_300_000 := by
  have hNet0 : netAnnualCents 1_300_000 = 1_300_000 := by decide
  rw [hNet0]
  dsimp only [netAnnualCents, payeAnnualCents, uscAnnualCents, prsiWeeklyCents]
  have hW : g / 52 ≤ 35_200 := by omega
  have hStd : g ≤ 4_400_000 := by omega
  have hNotEx : ¬ (g ≤ 1_300_000) := by omega
  have hGt1 : g > 1_201_200 := by omega
  have hLe2 : ¬ (g > 2_870_000) := by omega
  have hLe3 : ¬ (g > 7_004_400) := by omega
  simp only [hW, hStd, hNotEx, hGt1, hLe2, hLe3, ↓reduceIte]
  omega

theorem usc_first_recovery_cent_is_1308144 :
    netAnnualCents 1_308_143 < netAnnualCents 1_300_000 ∧
    netAnnualCents 1_308_144 ≥ netAnnualCents 1_300_000 := by
  decide

/-- **T3 (Real 2026 PRSI Class A €352/week Cliff-Edge — Oct 2026 4.35% rate):**
    A 1-cent weekly raise (€352.00 → €352.01) triggers €3.31/wk PRSI after the €12 credit,
    reducing weekly take-home pay by **€3.30/week**. -/
theorem prsi_352_cliff_edge_oct2026 :
    prsiWeeklyCents 35_200 435 = 0 ∧
    prsiWeeklyCents 35_201 435 = 331 ∧
    (35_201 - prsiWeeklyCents 35_201 435) < (35_200 - prsiWeeklyCents 35_200 435) := by
  decide

/-- **T4 (Real 2026 PRSI Class A €352/week Cliff-Edge — Jan–Sep 2026 4.20% rate):**
    At the 4.20% rate, crossing €352.00 → €352.01 triggers €2.78/wk PRSI,
    reducing weekly take-home pay by **€2.77/week**. -/
theorem prsi_352_cliff_edge_jan2026 :
    prsiWeeklyCents 35_200 420 = 0 ∧
    prsiWeeklyCents 35_201 420 = 278 ∧
    (35_201 - prsiWeeklyCents 35_201 420) < (35_200 - prsiWeeklyCents 35_200 420) := by
  decide

/-- **T5 (Exact First PRSI Credit Exhaustion Cent):**
    Under half-up cent rounding of the 1/6 taper from €352.01, the €12/wk PRSI credit is €0.01
    at €423.97/wk and first reaches **€0.00 at €423.98/wk** (exact unrounded zero is €424.01/wk). -/
theorem prsi_credit_first_exhausted_at_42398 :
    prsiCreditWeeklyCents 42_397 = 1 ∧
    prsiCreditWeeklyCents 42_398 = 0 ∧
    prsiWeeklyCents 42_398 435 = divRoundHalfUp (42_398 * 435) 10_000 := by
  decide

/-- **T6 (Global Monotonicity of PAYE Alone):**
    PAYE income tax alone NEVER creates a cliff-edge for any `g₁ ≤ g₂`. -/
theorem paye_net_is_globally_monotonic (g₁ g₂ : Nat) (h : g₁ ≤ g₂) :
    g₁ - payeAnnualCents g₁ ≤ g₂ - payeAnnualCents g₂ := by
  dsimp only [payeAnnualCents]
  split <;> split <;> omega

end IeLaw.Tax.IncomeTax2026
