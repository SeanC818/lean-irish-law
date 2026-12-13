import IeLaw.Statutes.Housing.TerminationGrounds

/-!
# IeLaw.Statutes.Housing.RentCap2026

The national rent control system under **ss. 19(3) to (7) of the Residential Tenancies Act 2004
(No. 27 of 2004)**, as substituted for rent settings carried out on or after **1 March 2026** by
the **Residential Tenancies (Miscellaneous Provisions) Act 2026 (No. 3 of 2026), s. 8**
(LRC Revised Act up to date as of 13 October 2026:
`https://revisedacts.lawreform.ie/eli/2004/act/27/section/19/revised/en/html`;
RTB summary: `https://rtb.ie/renting/setting-and-reviewing-private-rents/` and
`https://rtb.ie/renting/rental-law-changes-from-1-march-2/`).

- **s. 19(4)(a)**: a setting of rent (the "next setting") must neither (i) increase the rent by
  more than "the relevant percentage", nor (ii) make new rent / old rent exceed current CPI
  number / previous CPI number. The increase is therefore capped at the LOWER of the two
  limbs: 2% per year (pro rata) or CPI inflation, whichever is lower. Rent Pressure Zones ended
  on 28 February 2026 and this national system replaced them for all private and
  student-specific accommodation tenancies.
- "relevant percentage" (s. 19(4)(b)): 2 per cent of the old rent in respect of each year
  elapsed since the previous setting, and pro rata for any shorter part-year. Modelled
  exactly, with no division, as `newRent * 600 <= oldRent * (600 + elapsedMonths)`, since 2%
  per year is 1/600 per month.
- **s. 19(4)(aa)**: the 2% limb (i) does not apply to dwellings in an apartment complex or
  building for which a commencement notice or 7-day notice was submitted on or after
  **10 June 2025** (new construction, an extension of at least 25% of floor area, or a change
  of use covering at least 25%): those dwellings are capped by the CPI limb only.
- **s. 19(5)**: the cap does not apply (rent may be set at market rent) inter alia: to the
  first setting of a tenancy created on or after 1 March 2026 where the dwelling was unlet for
  2 years (1 year for a protected structure) or the most recent previous tenancy within 2 years
  ended on a s. 34 Table paragraph 1, 1A or 2 ground or was terminated by the tenant; after a
  continuous period of at least 6 years during which the cap applied and every setting complied
  (s. 19(5)(aa), the 6-year tenancy-of-minimum-duration reset); SSA 3-year resets (s. 19(5)(ab),
  (ac)); and substantial refurbishment (s. 19(5A)). For tenancies created before 1 March 2026
  no market reset is allowed for an ongoing tenancy (RTB: only after substantial
  refurbishment).
- The RTB publishes the CPI numbers (s. 19(4C)(b)) and maintains the rent increase calculator
  (s. 19(4C)(aa)).

Rents are modelled as `Nat` euro cent and CPI numbers as `Nat` index points, so every inequality
is an exact integer inequality.
-/

namespace IeLaw.Statutes.Housing.RentCap2026

open IeLaw.Statutes.Housing.TerminationGrounds

/-- 2 per cent per year expressed per month: 2/100 per 12 months = 1/600 per month. -/
def perMonthDenom : Nat := 600

/-- s. 19(4)(a)(i): the "relevant percentage" limb, exactly. An increase over `elapsedMonths`
    since the previous setting may not exceed 2% of the old rent per elapsed year, pro rata for
    part-years. `newRent * 600 <= oldRent * (600 + elapsedMonths)` is exactly
    `newRent <= oldRent * (1 + elapsedMonths / 600)`. -/
@[reducible]
def twoPercentLimb (oldRent newRent elapsedMonths : Nat) : Prop :=
  newRent * perMonthDenom ≤ oldRent * (perMonthDenom + elapsedMonths)

/-- s. 19(4)(a)(ii): the CPI limb. The ratio new rent / old rent may not exceed current CPI
    number / previous CPI number. -/
@[reducible]
def cpiLimb (oldRent newRent currCPI prevCPI : Nat) : Prop :=
  newRent * prevCPI ≤ oldRent * currCPI

/-- s. 19(4)(a): the full cap for an ordinary dwelling: BOTH limbs must hold, so the increase
    is capped at the lower of 2% per year (pro rata) and CPI inflation. -/
@[reducible]
def cappedSetting (oldRent newRent elapsedMonths currCPI prevCPI : Nat) : Prop :=
  twoPercentLimb oldRent newRent elapsedMonths ∧ cpiLimb oldRent newRent currCPI prevCPI

/-- s. 19(4)(aa): the new-build exemption (commencement notice or 7-day notice on or after
    10 June 2025): only the CPI limb applies, the 2% cap does not. -/
@[reducible]
def newBuildSetting (oldRent newRent currCPI prevCPI : Nat) : Prop :=
  cpiLimb oldRent newRent currCPI prevCPI

/-- The s. 19(4) setting rule: new-build dwellings get the CPI-only limb, all other dwellings
    get both limbs. -/
def settingAllowed (isNewBuild : Bool) (oldRent newRent elapsedMonths currCPI prevCPI : Nat) : Prop :=
  if isNewBuild then newBuildSetting oldRent newRent currCPI prevCPI
  else cappedSetting oldRent newRent elapsedMonths currCPI prevCPI

/-- The cap theorem: a capped setting after exactly one year (12 months since the previous
    setting) may raise the rent by at most 2% (s. 19(4)(a)(i), "relevant percentage" = 2% for
    one elapsed year). -/
theorem annual_two_percent_cap (oldRent newRent currCPI prevCPI : Nat)
    (h : cappedSetting oldRent newRent 12 currCPI prevCPI) :
    newRent * 100 ≤ oldRent * 102 := by
  unfold cappedSetting at h
  obtain ⟨h2, _⟩ := h
  unfold twoPercentLimb perMonthDenom at h2
  omega

/-- The CPI limb is itself an annual cap: new / old <= current / previous CPI (s. 19(4)(a)(ii)). -/
theorem annual_cpi_cap (oldRent newRent currCPI prevCPI : Nat)
    (h : cappedSetting oldRent newRent 12 currCPI prevCPI) :
    newRent * prevCPI ≤ oldRent * currCPI := by
  unfold cappedSetting at h
  exact h.2

/-- The cap grows with elapsed time: a setting that satisfies the 2% pro-rata limb for
    `elapsedMonths` months also satisfies it for any longer period (the relevant percentage
    accrues per year). -/
theorem two_percent_limb_grows_with_time (oldRent newRent elapsedMonths extra : Nat)
    (h : twoPercentLimb oldRent newRent elapsedMonths) :
    twoPercentLimb oldRent newRent (elapsedMonths + extra) := by
  unfold twoPercentLimb perMonthDenom at h ⊢
  exact Nat.le_trans h (Nat.mul_le_mul_left oldRent (by omega))

/-- Worked example, lower-of rule, CPI below 2%: old rent EUR 2,000.00 (200000 cent), one year
    elapsed, CPI +1.5% (index 1000 to 1015). The cap binds at 203000 cent (1.5%), and 203001
    cent is unlawful even though it is still under 2%. -/
theorem example_cpi_binds_when_below_two_percent :
    cappedSetting 200000 203000 12 1015 1000 ∧ ¬ cappedSetting 200000 203001 12 1015 1000 := by
  decide

/-- Worked example, lower-of rule, CPI above 2%: same rent, CPI +3% (index 1000 to 1030). The 2%
    limb now binds at 204000 cent, and 204001 cent is unlawful even though CPI would allow up
    to 206000. -/
theorem example_two_percent_binds_when_cpi_high :
    cappedSetting 200000 204000 12 1030 1000 ∧ ¬ cappedSetting 200000 204001 12 1030 1000 := by
  decide

/-- s. 19(4)(aa): the new-build exemption lifts the 2% cap. With CPI +3%, a new-build dwelling
    (commencement notice on or after 10 June 2025) may go from 200000 to 206000 cent (CPI limb
    only), which the ordinary two-limb cap forbids. -/
theorem new_build_allows_cpi_only_increase :
    newBuildSetting 200000 206000 1030 1000 ∧ ¬ cappedSetting 200000 206000 12 1030 1000 := by
  decide

/-- s. 19(5)(aa): the market-rent reset after a continuous period of at least 6 years
    (72 months) during which the cap applied and every setting complied, for a tenancy created
    on or after 1 March 2026. -/
def sixYearResetAllowed (createdOnOrAfter1Mar2026 : Bool) (restrictedMonths : Nat)
    (allSettingsCompliant : Bool) : Bool :=
  if createdOnOrAfter1Mar2026 then
    (if 72 ≤ restrictedMonths then allSettingsCompliant else false)
  else false

/-- The 6-year cliff: 71 months of capped settings is not enough; 72 months is. -/
theorem six_year_reset_cliff :
    sixYearResetAllowed true 71 true = false ∧ sixYearResetAllowed true 72 true = true := by
  decide

theorem six_year_reset_needs_compliance_and_post2026_tenancy :
    sixYearResetAllowed true 72 false = false ∧ sixYearResetAllowed false 72 true = false := by
  decide

/-- s. 19(5)(a): the first setting of a tenancy created on or after 1 March 2026 may be at market
    rent where the dwelling was unlet for 2 years (1 year for a protected structure), or the
    most recent previous tenancy within 2 years ended on a s. 34 Table paragraph 1, 1A or 2
    ground (tenant fault or needs) or was terminated by the tenant. After a no-fault landlord
    termination (paragraphs 3 to 6) the reset is NOT allowed. -/
def marketResetAtNewTenancy (createdOnOrAfter1Mar2026 : Bool) (vacantMonths : Nat)
    (protectedStructure : Bool) (prevEndedOnFaultOrNeedsGroundOrByTenant : Bool) : Bool :=
  if createdOnOrAfter1Mar2026 then
    if protectedStructure then
      if 12 ≤ vacantMonths then true else prevEndedOnFaultOrNeedsGroundOrByTenant
    else
      if 24 ≤ vacantMonths then true else prevEndedOnFaultOrNeedsGroundOrByTenant
  else false

theorem market_reset_vacancy_rules :
    marketResetAtNewTenancy true 24 false false = true ∧
    marketResetAtNewTenancy true 23 false false = false ∧
    marketResetAtNewTenancy true 12 true false = true ∧
    marketResetAtNewTenancy true 11 true false = false ∧
    marketResetAtNewTenancy false 48 false false = false ∧
    marketResetAtNewTenancy true 0 false true = true := by
  decide

/-- Anti-circumvention: the s. 19(5)(a)(iii) reset flag lines up with the s. 34 Table. No-fault
    grounds (paragraphs 3 to 6) never permit a market reset; only tenant-fault or
    unsuitability grounds, or a tenancy ended by the tenant, do. -/
def resetAllowedAfterPreviousGround (g : TerminationGround) : Bool :=
  match g with
  | .breachOfObligations | .rentArrears | .noLongerSuitable => true
  | _ => false

theorem no_fault_ground_never_allows_reset (g : TerminationGround) (h : isNoFaultGround g = true) :
    resetAllowedAfterPreviousGround g = false := by
  cases g
  · simp [isNoFaultGround] at h
  · simp [isNoFaultGround] at h
  · simp [isNoFaultGround] at h
  · decide
  · decide
  · decide
  · decide

theorem fault_ground_allows_reset :
    resetAllowedAfterPreviousGround .breachOfObligations = true ∧
    resetAllowedAfterPreviousGround .rentArrears = true ∧
    resetAllowedAfterPreviousGround .noLongerSuitable = true := by
  decide

end IeLaw.Statutes.Housing.RentCap2026
