/-!
# IeLaw.Tax.IncomeTax2026

Exact integer-cent formalization of Ireland's **2026 personal income tax system**
(Taxes Consolidation Act 1997 + Finance Act 2025, single PAYE employee, Class A PRSI):
- **PAYE (Income Tax):** 20% up to €44,000, 40% above; €2,000 Personal + €2,000 Employee credits.
- **USC (Part 18D TCA 1997):** Exempt if annual income ≤ €13,000; if > €13,000, charged on
  entire income at 0.5% (≤ €12,012), 2% (to €28,700), 3% (to €70,044), 8% (> €70,044).
- **PRSI Class A Employee:** 0% if weekly earnings ≤ €352.00; above €352.00, 4.20% (Jan–Sep 2026)
  or 4.35% (from 1 Oct 2026) on full earnings minus the tapered PRSI credit
  `max 0 (€12 − (weekly − €352) / 6)` (phases out to €0 at €424/week).

All amounts are represented in exact **Euro cents (`Nat`)** — zero floating-point error,
zero custom axioms. Lean 4 proves two real take-home-pay cliff-edges in live 2026 Irish law,
and proves that PAYE alone is globally monotonic.
-/

namespace IeLaw.Tax.IncomeTax2026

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

/-- Annual Universal Social Charge (USC) in cents (2026 standard rates).
    Exemption: ≤ €13,000.00 pays €0; above €13,000.00 pays on ENTIRE income from €0. -/
def uscAnnualCents (grossCents : Nat) : Nat :=
  if grossCents ≤ 1_300_000 then
    0
  else
    let b1 := min grossCents 1_201_200                                      -- 0.5% up to €12,012
    let b2 := if grossCents > 1_201_200 then min (grossCents - 1_201_200) (2_870_000 - 1_201_200) else 0 -- 2% to €28,700
    let b3 := if grossCents > 2_870_000 then min (grossCents - 2_870_000) (7_004_400 - 2_870_000) else 0 -- 3% to €70,044
    let b4 := if grossCents > 7_004_400 then grossCents - 7_004_400 else 0  -- 8% over €70,044
    (b1 * 5) / 1000 + (b2 * 20) / 1000 + (b3 * 30) / 1000 + (b4 * 80) / 1000

/-- Weekly PRSI Class A employee charge in cents given `rateBps` (420 = 4.20%, 435 = 4.35%).
    Threshold: ≤ €352.00/wk pays €0. Above €352.00/wk: full rate minus tapered €12 credit
    reduced by 1/6 of earnings over €352.00 (reaches €0 at €424.00/wk). -/
def prsiWeeklyCents (weeklyCents : Nat) (rateBps : Nat) : Nat :=
  if weeklyCents ≤ 35_200 then
    0
  else
    let grossPrsi := (weeklyCents * rateBps) / 10_000
    let taperReduction := (weeklyCents - 35_200) / 6
    let credit := 1_200 - taperReduction
    grossPrsi - credit

/-- Net annual take-home pay in cents (single PAYE employee, 52-week PRSI at `rateBps`). -/
def netAnnualCents (grossCents : Nat) (prsiRateBps : Nat := 435) : Nat :=
  let weekly := grossCents / 52
  grossCents - payeAnnualCents grossCents - uscAnnualCents grossCents - 52 * prsiWeeklyCents weekly prsiRateBps

/-! ### Machine-Checked Tax Theorems (Zero Custom Axioms) -/

/-- T1 (Real 2026 USC €13,000 Cliff-Edge):
    Earning €13,000.00/year gives €13,000.00 net take-home pay.
    Earning €13,001.00/year (+€1 raise) drops net take-home pay to €12,921.16 —
    a net loss of **€78.84** from a **€1 raise**. -/
theorem usc_13000_cliff_edge :
    netAnnualCents 1_300_000 = 1_300_000 ∧
    netAnnualCents 1_300_100 = 1_292_116 ∧
    netAnnualCents 1_300_100 < netAnnualCents 1_300_000 := by
  decide

/-- T2 (Real 2026 USC €81 Dead Zone):
    Even after an €81 annual raise (€13,081 gross), net take-home pay (€12,999.56)
    is STILL strictly below the €13,000.00 net pay of someone earning €13,000 gross. -/
theorem usc_dead_zone_persists_at_13081 :
    netAnnualCents 1_308_100 = 1_299_956 ∧
    netAnnualCents 1_308_100 < netAnnualCents 1_300_000 := by
  decide

/-- T3 (Real 2026 PRSI Class A €352/week Cliff-Edge — Oct 2026 4.35% rate):
    Because the €12/wk PRSI credit was not indexed when employee PRSI rose to 4.35%,
    a 1-cent weekly raise from €352.00 to €352.01 triggers €3.31/wk PRSI, reducing
    weekly take-home pay by **€3.30/week** (€171.60/year). -/
theorem prsi_352_cliff_edge_oct2026 :
    prsiWeeklyCents 35_200 435 = 0 ∧
    prsiWeeklyCents 35_201 435 = 331 ∧
    (35_201 - prsiWeeklyCents 35_201 435) < (35_200 - prsiWeeklyCents 35_200 435) := by
  decide

/-- T4 (Real 2026 PRSI Class A €352/week Cliff-Edge — Jan–Sep 2026 4.20% rate):
    Even at the 4.20% rate, crossing €352.00 → €352.01 triggers €2.78/wk PRSI,
    reducing weekly take-home pay by **€2.77/week**. -/
theorem prsi_352_cliff_edge_jan2026 :
    prsiWeeklyCents 35_200 420 = 0 ∧
    prsiWeeklyCents 35_201 420 = 278 ∧
    (35_201 - prsiWeeklyCents 35_201 420) < (35_200 - prsiWeeklyCents 35_200 420) := by
  decide

/-- T5 (PRSI Credit Exhaustion): At €424.00/week, the tapered €12 PRSI credit reaches €0. -/
theorem prsi_credit_exhausted_at_424 :
    prsiWeeklyCents 42_400 435 = (42_400 * 435) / 10_000 := by
  decide

/-- T6 (Global Monotonicity of PAYE Alone):
    Unlike USC and PRSI, PAYE income tax alone NEVER creates a cliff-edge — for EVERY
    pair of gross incomes `g₁ ≤ g₂`, net pay after PAYE is non-decreasing. -/
theorem paye_net_is_globally_monotonic (g₁ g₂ : Nat) (h : g₁ ≤ g₂) :
    g₁ - payeAnnualCents g₁ ≤ g₂ - payeAnnualCents g₂ := by
  dsimp only [payeAnnualCents]
  split <;> split <;> omega

end IeLaw.Tax.IncomeTax2026
