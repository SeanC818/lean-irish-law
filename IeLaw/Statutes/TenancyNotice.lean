import IeLaw.Statutes.Interpretation

/-!
# IeLaw.Statutes.TenancyNotice

Executable Lean 4 formalization of **s. 66 (Tables 1 & 2) of the Residential Tenancies Act 2004
(No. 27 of 2004)** (non-default termination notice periods), grounded verbatim in the
Law Reform Commission Revised Act updated to **25 September 2026**:
- **Table 1 (Landlord, s. 66(2)(a)):** <6m → 90d; 6m–<1y → 152d; 1y–<7y → 180d; 7y–<8y → 196d; ≥8y → 224d.
- **Table 2 (Tenant, s. 66(2)(b)):** <6m → 28d; 6m–<1y → 35d; 1y–<2y → 42d; 2y–<4y → 56d; 4y–<8y → 84d; ≥8y → 112d.

Durations are whole calendar months (`Nat`, 1 year = 12 months); zero custom axioms.
-/

namespace IeLaw.Statutes.TenancyNotice

def monthsPerYear : Nat := 12

def landlordNotice (m : Nat) : Nat :=
  if m < 6 then 90
  else if m < monthsPerYear then 152
  else if m < 7 * monthsPerYear then 180
  else if m < 8 * monthsPerYear then 196
  else 224

def tenantNotice (m : Nat) : Nat :=
  if m < 6 then 28
  else if m < monthsPerYear then 35
  else if m < 2 * monthsPerYear then 42
  else if m < 4 * monthsPerYear then 56
  else if m < 8 * monthsPerYear then 84
  else 112

theorem landlord_table_exact :
    landlordNotice 0 = 90 ∧ landlordNotice 5 = 90 ∧ landlordNotice 6 = 152 ∧
    landlordNotice 11 = 152 ∧ landlordNotice 12 = 180 ∧ landlordNotice 83 = 180 ∧
    landlordNotice 84 = 196 ∧ landlordNotice 95 = 196 ∧ landlordNotice 96 = 224 := by
  decide

theorem tenant_table_exact :
    tenantNotice 0 = 28 ∧ tenantNotice 5 = 28 ∧ tenantNotice 6 = 35 ∧
    tenantNotice 11 = 35 ∧ tenantNotice 12 = 42 ∧ tenantNotice 23 = 42 ∧
    tenantNotice 24 = 56 ∧ tenantNotice 47 = 56 ∧ tenantNotice 48 = 84 ∧
    tenantNotice 95 = 84 ∧ tenantNotice 96 = 112 := by
  decide

theorem landlord_notice_total (m : Nat) :
    (m < 6 ∧ landlordNotice m = 90) ∨
    (6 ≤ m ∧ m < 12 ∧ landlordNotice m = 152) ∨
    (12 ≤ m ∧ m < 84 ∧ landlordNotice m = 180) ∨
    (84 ≤ m ∧ m < 96 ∧ landlordNotice m = 196) ∨
    (96 ≤ m ∧ landlordNotice m = 224) := by
  unfold landlordNotice monthsPerYear
  (try split) <;> (try split) <;> (try split) <;> (try split) <;> omega

theorem tenant_notice_total (m : Nat) :
    (m < 6 ∧ tenantNotice m = 28) ∨
    (6 ≤ m ∧ m < 12 ∧ tenantNotice m = 35) ∨
    (12 ≤ m ∧ m < 24 ∧ tenantNotice m = 42) ∨
    (24 ≤ m ∧ m < 48 ∧ tenantNotice m = 56) ∨
    (48 ≤ m ∧ m < 96 ∧ tenantNotice m = 84) ∨
    (96 ≤ m ∧ tenantNotice m = 112) := by
  unfold tenantNotice monthsPerYear
  (try split) <;> (try split) <;> (try split) <;> (try split) <;> (try split) <;> omega

theorem landlord_notice_monotone (a b : Nat) (h : a ≤ b) :
    landlordNotice a ≤ landlordNotice b := by
  unfold landlordNotice monthsPerYear
  (try split) <;> (try split) <;> (try split) <;> (try split) <;>
  (try split) <;> (try split) <;> (try split) <;> (try split) <;> omega

theorem tenant_notice_monotone (a b : Nat) (h : a ≤ b) :
    tenantNotice a ≤ tenantNotice b := by
  unfold tenantNotice monthsPerYear
  (try split) <;> (try split) <;> (try split) <;> (try split) <;> (try split) <;>
  (try split) <;> (try split) <;> (try split) <;> (try split) <;> (try split) <;> omega

/-- For EVERY tenancy duration covered by standard s. 66 Tables 1 & 2 (non-default notice;
    excluding s. 66(2B)–(2C) student-specific accommodation where both sides have a 28-day
    minimum, s. 66(3)/s. 69 shorter agreed periods, and ss. 67/68 breach/default notices),
    the landlord must give strictly more notice than the tenant. -/
theorem landlord_notice_strictly_exceeds_tenant (m : Nat) :
    tenantNotice m < landlordNotice m := by
  unfold landlordNotice tenantNotice monthsPerYear
  (try split) <;> (try split) <;> (try split) <;> (try split) <;> (try split) <;>
  (try split) <;> (try split) <;> (try split) <;> (try split) <;> (try split) <;>
  (try split) <;> (try split) <;> omega

theorem landlord_jump_at_6_months :
    landlordNotice 5 = 90 ∧ landlordNotice 6 = 152 ∧ landlordNotice 6 - landlordNotice 5 = 62 := by
  decide

theorem at_8_years_landlord_notice_is_double_tenant :
    landlordNotice (8 * monthsPerYear) = 2 * tenantNotice (8 * monthsPerYear) := by
  decide

/-- Link to Interpretation Act 2005 s. 18(h) (`IeLaw.Statutes.Interpretation.InPeriod`):
    an inclusive notice window of `n` days starting on `firstDay` runs through
    `firstDay + n - 1` when `n > 0`. Every day inside the tenant's notice window
    also lies inside the landlord's notice window for the same tenancy duration. -/
theorem tenant_notice_window_subset_landlord_window (m firstDay day : Nat)
    (h : IeLaw.Statutes.Interpretation.InPeriod firstDay (firstDay + tenantNotice m - 1) day) :
    IeLaw.Statutes.Interpretation.InPeriod firstDay (firstDay + landlordNotice m - 1) day := by
  have hLt := landlord_notice_strictly_exceeds_tenant m
  unfold IeLaw.Statutes.Interpretation.InPeriod at h ⊢
  omega

end IeLaw.Statutes.TenancyNotice
