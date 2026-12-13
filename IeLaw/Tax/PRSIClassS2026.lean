/-!
# IeLaw.Tax.PRSIClassS2026

PRSI Class S (self-employed) for 2026, in whole euro cents (`Nat`), and its cliff at €5,000.

Source, read on 13 December 2026: Revenue, "A guide to self-assessment: Do you need to pay PRSI?",
https://revenue.ie/en/self-assessment-and-self-employment/guide-to-self-assessment/prsi-need-pay.aspx

* "You must pay PRSI if you are self-employed and: you have a minimum annual income of €5,000
  and you are aged between 16 and 66." (The page adds that the upper age limit became 70 from
  1 January 2024.)
* "Up until 30 September 2026, the rate is 4.2% of your gross income, with a minimum payment of
  €650. From 1 October 2026, a rate of 4.35% of your gross income will apply, with a minimum
  payment of €650."
* "Your PRSI is calculated on your gross income once any capital allowances have been deducted."

Modelling choices:

* "A minimum annual income of €5,000" is read as: income of €5,000 or more is liable, and the
  charge is on all of it, not only the part above €5,000.
* The rate is a parameter in basis points (420 for 4.2%, 435 for 4.35%). The blended rate for a
  full 2026 self-assessment could not be confirmed on a primary source, so it is left out; every
  theorem below is stated for any rate in a range that covers both.
* The charge is floored to whole cents (the page gives no rounding rule).
* The age condition is taken as met.
-/

namespace IeLaw.Tax.PRSIClassS2026

/-- Annual Class S PRSI in cents on income `g` (after capital allowances) at `rateBps`. -/
def classSAnnualCents (rateBps g : Nat) : Nat :=
  if g < 500_000 then 0 else max 65_000 (g * rateBps / 10_000)

/-- Income left after Class S PRSI. -/
def netOfClassSCents (rateBps g : Nat) : Nat := g - classSAnnualCents rateBps g

/-! ### Theorems -/

/-- The €5,000 cliff. At €4,999.99 there is no Class S PRSI; at €5,000 the €650 minimum applies,
    at any rate up to 13%. -/
theorem classS_5000_cliff (r : Nat) (hr : r ≤ 1_300) :
    classSAnnualCents r 499_999 = 0 ∧ classSAnnualCents r 500_000 = 65_000 := by
  simp only [classSAnnualCents]
  constructor
  · simp
  · simp only [show ¬ (500_000 < 500_000) from by omega, ↓reduceIte, Nat.max_def]
    split <;> omega

/-- In whole euro, a €1 raise from €4,999 to €5,000 cuts income after Class S PRSI from €4,999 to
    €4,350, a loss of €649, at both 2026 rates. -/
theorem classS_5000_cliff_euro :
    netOfClassSCents 420 499_900 = 499_900 ∧ netOfClassSCents 420 500_000 = 435_000 ∧
    netOfClassSCents 435 499_900 = 499_900 ∧ netOfClassSCents 435 500_000 = 435_000 := by
  decide +kernel

/-- Dead zone. At any rate up to 13%, every income from €5,000 to €5,649.98 leaves less after
    Class S PRSI than €4,999.99 does. -/
theorem classS_dead_zone (r g : Nat) (hr : r ≤ 1_300) (hLo : 500_000 ≤ g) (hHi : g ≤ 564_998) :
    netOfClassSCents r g < netOfClassSCents r 499_999 := by
  simp only [netOfClassSCents, classSAnnualCents, Nat.max_def]
  simp only [show ¬ (g < 500_000) from by omega, show (499_999 < 500_000) from by omega,
    ↓reduceIte]
  have : g * r ≤ 564_998 * 1_300 := Nat.mul_le_mul hHi hr
  split <;> omega

/-- At any rate up to 10% (so at both 2026 rates) the dead zone ends at €5,649.99, the first
    income that leaves as much as €4,999.99 does. -/
theorem classS_recovery (r : Nat) (hr : r ≤ 1_000) :
    netOfClassSCents r 564_999 = netOfClassSCents r 499_999 := by
  simp only [netOfClassSCents, classSAnnualCents, Nat.max_def]
  simp only [show ¬ (564_999 < 500_000) from by omega, show (499_999 < 500_000) from by omega,
    ↓reduceIte]
  have : 564_999 * r ≤ 564_999 * 1_000 := Nat.mul_le_mul_left _ hr
  split <;> omega

/-- The percentage charge first reaches the €650 minimum at €15,476.20 at 4.2% and at €14,942.53
    at 4.35%. Between €5,000 and those incomes the minimum is the whole charge, an effective rate
    of 13% at €5,000. -/
theorem classS_minimum_binds_until :
    1_547_619 * 420 / 10_000 < 65_000 ∧ 1_547_620 * 420 / 10_000 = 65_000 ∧
    1_494_252 * 435 / 10_000 < 65_000 ∧ 1_494_253 * 435 / 10_000 = 65_000 ∧
    classSAnnualCents 420 1_547_619 = 65_000 ∧ classSAnnualCents 435 1_494_252 = 65_000 := by
  decide +kernel

/-- Above the threshold there is no other cliff: once income is €5,000 or more, income after
    Class S PRSI never falls on a raise, at any rate up to 100%. -/
theorem classS_net_monotone_above_threshold (r g₁ g₂ : Nat) (hr : r ≤ 10_000)
    (hLo : 500_000 ≤ g₁) (h : g₁ ≤ g₂) :
    netOfClassSCents r g₁ ≤ netOfClassSCents r g₂ := by
  simp only [netOfClassSCents, classSAnnualCents, Nat.max_def]
  simp only [show ¬ (g₁ < 500_000) from by omega, show ¬ (g₂ < 500_000) from by omega,
    ↓reduceIte]
  have h1 : g₁ * r ≤ g₂ * r := Nat.mul_le_mul_right r h
  have h2 : (g₂ - g₁) * r ≤ (g₂ - g₁) * 10_000 := Nat.mul_le_mul_left _ hr
  have h3 : (g₂ - g₁) * r = g₂ * r - g₁ * r := Nat.sub_mul g₂ g₁ r
  have h4 : g₂ * r ≤ g₂ * 10_000 := Nat.mul_le_mul_left _ hr
  split <;> split <;> omega

end IeLaw.Tax.PRSIClassS2026
