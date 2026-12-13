import IeLaw.Statutes.Housing.TerminationGrounds

/-!
# IeLaw.Statutes.Housing.RentCap2026

The national rent control system under **ss. 19(1) and (3) to (7) of the Residential Tenancies
Act 2004 (No. 27 of 2004)**, as substituted for rent settings carried out on or after
**1 March 2026** by the **Residential Tenancies (Miscellaneous Provisions) Act 2026 (No. 3 of
2026), s. 8** (LRC Revised Act, consolidation updated to 25 September 2026 and stated up to date
as of 7 December 2026:
`https://revisedacts.lawreform.ie/eli/2004/act/27/section/19/revised/en/html`;
RTB summary: `https://rtb.ie/renting/setting-and-reviewing-private-rents/` and
`https://rtb.ie/renting/rental-law-changes-from-1-march-2/`; RTB calculator:
`https://rtb.ie/rtb-rent-calculator/`).

- **s. 19(1)**: no setting may exceed the market rent. This ceiling applies to every setting,
  including one exempt from the cap.
- **s. 19(3), (6)**: subsections (4) to (7) govern settings carried out on or after
  1 March 2026, except that where a s. 22(2) rent review notice was served before 1 March 2026,
  the section applies to the new rent stated in it as if s. 8 of the 2026 Act had not been
  enacted. Those saved earlier rules are not modelled: the verdict is `outsideModel`.
- **s. 19(4)(a)**: a setting must not result in an increase that (i) exceeds the old rent by
  more than the relevant percentage, or (ii) makes new rent / old rent exceed current CPI
  number / previous CPI number. Both limbs are about increases: a setting that does not raise
  the rent never breaches them, even if CPI fell.
- "relevant percentage" (s. 19(4)(b)): 2 per cent of the old rent for each year elapsed since
  the previous setting, pro rata for a shorter additional period. **Approximation:** elapsed
  time is counted in whole months, each treated as one twelfth of a year, giving
  `newRent * 600 <= oldRent * (600 + elapsedMonths)`. Part-months are not modelled; the RTB
  calculator works from dates.
- **Which CPI months** (s. 19(4)(b)): the caller supplies the numbers. The current CPI number
  is for the month before the setting (one month further back if not yet published). The
  previous CPI number is for the month of the previous setting where that setting was before
  1 March 2026, otherwise the month before it (or one further back). For a new tenancy the old
  rent and previous setting are those of the immediately preceding tenancy (s. 19(4)(c)).
- **s. 19(4)(aa)**: the 2% limb does not apply where the dwelling is in an apartment complex or
  in a s. 3(1A) student accommodation building, a commencement notice or 7-day notice was
  given on or after 10 June 2025, the Building Control Act 1990 s. 6(2) regulations were
  complied with, and the works were construction of the building, a permanent extension of at
  least 25% of its floor area, or a change of use where the result occupies at least 25% of the
  structure's pre-works floor area. Other buildings never get this relief.
- **s. 19(5)**: subsection (4) does not apply (market rent may be set, still under s. 19(1)):
  - (a) to the rent first set under a tenancy created on or after 1 March 2026 where
    (i) the dwelling is in, or is, a protected or proposed protected structure and no tenancy
    subsisted in the prior year; (ii) for any other dwelling no tenancy subsisted in the prior
    2 years; (iii) for a dwelling other than student accommodation, the most recent previous
    tenancy within the prior 2 years was ended by the landlord citing Table paragraph 1, 1A or
    2 (or, for a non-Part 4 tenancy, a s. 62(1)(da)(i) to (iii) reason); or (iv) for a dwelling
    other than student accommodation, the most recent previous tenancy was ended by the tenant
    (no express time limit);
  - (aa) to a rent set after at least 6 years of capped, compliant settings, for a tenancy
    created on or after 1 March 2026, but not for student accommodation and not for a tenancy
    to which s. 5(4) of the Residential Tenancies (Amendment) Act 2021 applies (the statutory
    successor of an old fixed-cycle tenancy);
  - (ab) for student accommodation tenancies created from 1 March 2026 to 28 February 2029,
    after at least 3 years of capped, compliant settings; (ac) a separate regime for student
    accommodation tenancies created from 1 March 2029 (first-setting reset where the dwelling
    was let for at least 6 months in each of the 3 prior years, and 3-year resets), stated
    here but not modelled;
  - (b) after a substantial change in the nature of the accommodation (meeting s. 19(5A)) that
    would raise the rent above the market rent when it was last set.
  For tenancies created before 1 March 2026 there is no periodic reset (RTB).
- **s. 19(5B)**: a landlord relying on (5) must serve a prescribed notice with supporting
  information on the RTB and the tenant, stating the new and previous rent, within one month
  of the setting.
- The RTB maintains the rent increase calculator (s. 19(4C)(aa)) and the CPI table (s. 19(4C)(b)).
- Cost rental tenancies are outside Part 3 entirely (Affordable Housing Act 2021, s. 33(1)).

Rents are `Nat` euro cent and CPI numbers `Nat` index points, so every inequality is an exact
integer inequality. Whether a s. 19(5) route applies is decided by the route functions below and
passed to `settingVerdict` as a prequalified input.
-/

namespace IeLaw.Statutes.Housing.RentCap2026

open IeLaw.Statutes.Housing.TerminationGrounds

/-! ## The two limbs of s. 19(4)(a) -/

/-- 2 per cent per year expressed per month, with a month as one twelfth of a year:
    2/100 per 12 months = 1/600 per month. -/
def perMonthDenom : Nat := 600

/-- s. 19(4)(a)(i): the "relevant percentage" limb, months as twelfths of a year.
    `newRent * 600 <= oldRent * (600 + elapsedMonths)` is
    `newRent <= oldRent * (1 + elapsedMonths / 600)`. A setting that does not raise the rent
    satisfies it automatically. -/
@[reducible]
def twoPercentLimb (oldRent newRent elapsedMonths : Nat) : Prop :=
  newRent * perMonthDenom ≤ oldRent * (perMonthDenom + elapsedMonths)

/-- s. 19(4)(a)(ii): the CPI limb. It bars only an increase whose ratio new / old exceeds
    current CPI / previous CPI, so a setting with no increase passes even if CPI fell. -/
@[reducible]
def cpiLimb (oldRent newRent currCPI prevCPI : Nat) : Prop :=
  newRent ≤ oldRent ∨ newRent * prevCPI ≤ oldRent * currCPI

/-- s. 19(4)(a): both limbs, so an increase is capped at the lower of 2% per year (pro rata)
    and CPI inflation. This is the cap test alone: the market ceiling is in `settingAllowed`. -/
@[reducible]
def cappedSetting (oldRent newRent elapsedMonths currCPI prevCPI : Nat) : Prop :=
  twoPercentLimb oldRent newRent elapsedMonths ∧ cpiLimb oldRent newRent currCPI prevCPI

/-- s. 19(4)(aa): where the works relief applies only the CPI limb binds. -/
@[reducible]
def newBuildSetting (oldRent newRent currCPI prevCPI : Nat) : Prop :=
  cpiLimb oldRent newRent currCPI prevCPI

/-- The cap theorem: after 12 months the 2% limb allows at most a 2% rise. -/
theorem annual_two_percent_cap (oldRent newRent currCPI prevCPI : Nat)
    (h : cappedSetting oldRent newRent 12 currCPI prevCPI) :
    newRent * 100 ≤ oldRent * 102 := by
  unfold cappedSetting at h
  obtain ⟨h2, _⟩ := h
  unfold twoPercentLimb perMonthDenom at h2
  omega

/-- The CPI limb caps an increase at CPI inflation: for a real increase,
    new / old <= current / previous CPI (s. 19(4)(a)(ii)). -/
theorem annual_cpi_cap (oldRent newRent currCPI prevCPI : Nat)
    (h : cappedSetting oldRent newRent 12 currCPI prevCPI) (hinc : oldRent < newRent) :
    newRent * prevCPI ≤ oldRent * currCPI := by
  rcases h.2 with h' | h'
  · omega
  · exact h'

/-- The limbs address increases only: keeping or lowering the rent always passes both, whatever
    the elapsed time or CPI movement. -/
theorem no_increase_passes_both_limbs (oldRent newRent m currCPI prevCPI : Nat)
    (h : newRent ≤ oldRent) : cappedSetting oldRent newRent m currCPI prevCPI := by
  refine ⟨?_, Or.inl h⟩
  unfold twoPercentLimb perMonthDenom
  exact Nat.le_trans (Nat.mul_le_mul_right 600 h) (Nat.mul_le_mul_left oldRent (by omega))

/-- With CPI falling from 1000 to 990, an unchanged rent of EUR 2,000 is lawful under the cap
    and a rise of one cent is not. -/
theorem falling_cpi_does_not_force_a_cut :
    cappedSetting 200000 200000 12 990 1000 ∧ ¬ cappedSetting 200000 200001 12 990 1000 := by
  decide

/-- The 2% limb grows with elapsed time. -/
theorem two_percent_limb_grows_with_time (oldRent newRent elapsedMonths extra : Nat)
    (h : twoPercentLimb oldRent newRent elapsedMonths) :
    twoPercentLimb oldRent newRent (elapsedMonths + extra) := by
  unfold twoPercentLimb perMonthDenom at h ⊢
  exact Nat.le_trans h (Nat.mul_le_mul_left oldRent (by omega))

/-- Worked example, cap limbs only, CPI below 2%: old rent EUR 2,000.00 (200000 cent), one year
    elapsed, CPI +1.5% (index 1000 to 1015). The cap binds at 203000 cent (1.5%), and 203001
    cent fails the cap though under 2%. The market ceiling is a separate test. -/
theorem example_cpi_binds_when_below_two_percent :
    cappedSetting 200000 203000 12 1015 1000 ∧ ¬ cappedSetting 200000 203001 12 1015 1000 := by
  decide

/-- Worked example, cap limbs only, CPI above 2%: same rent, CPI +3% (index 1000 to 1030). The
    2% limb binds at 204000 cent, and 204001 cent fails though CPI alone would allow 206000. -/
theorem example_two_percent_binds_when_cpi_high :
    cappedSetting 200000 204000 12 1030 1000 ∧ ¬ cappedSetting 200000 204001 12 1030 1000 := by
  decide

/-- Where the s. 19(4)(aa) relief applies, only the CPI limb binds: with CPI +3% the rent may go
    from 200000 to 206000 cent, which the two-limb cap forbids. -/
theorem new_build_allows_cpi_only_increase :
    newBuildSetting 200000 206000 1030 1000 ∧ ¬ cappedSetting 200000 206000 12 1030 1000 := by
  decide

/-! ## Who gets the s. 19(4)(aa) works relief -/

/-- The kind of building the dwelling is in. -/
inductive BuildingKind
  | apartmentComplex
  /-- a building or part of a building referred to in s. 3(1A): student accommodation -/
  | studentAccommodation
  | other
  deriving DecidableEq, Repr

/-- The works under s. 19(4)(aa)(ii). Areas are in any consistent unit. -/
inductive Works
  | construction
  /-- extension: whether permanent, floor area added, floor area immediately before -/
  | extension (permanent : Bool) (addedArea priorArea : Nat)
  /-- change of use: resulting floor area of the building, floor area of the structure before -/
  | changeOfUse (resultingArea priorStructureArea : Nat)
  | noWorks
  deriving DecidableEq, Repr

/-- s. 19(4)(aa)(ii)(I) to (III): at least 25% is `100 * area >= 25 * base`. -/
def worksQualify : Works → Bool
  | .construction => true
  | .extension permanent added prior => permanent && decide (25 * prior ≤ 100 * added)
  | .changeOfUse resulting prior => decide (25 * prior ≤ 100 * resulting)
  | .noWorks => false

/-- The facts that decide the works relief. -/
structure WorksFacts where
  kind : BuildingKind
  /-- commencement notice or 7-day notice given on or after 10 June 2025 -/
  noticeOnOrAfter10Jun2025 : Bool
  /-- Building Control Act 1990 s. 6(2) regulations complied with -/
  buildingRegsComplied : Bool
  works : Works
  deriving Repr

/-- s. 19(4)(aa): the relief needs an apartment complex or student accommodation building, a
    notice on or after 10 June 2025, building control compliance and qualifying works. -/
def worksReliefApplies (w : WorksFacts) : Bool :=
  let eligibleBuilding := match w.kind with
    | .apartmentComplex | .studentAccommodation => true
    | .other => false
  eligibleBuilding && w.noticeOnOrAfter10Jun2025 && w.buildingRegsComplied && worksQualify w.works

/-- A dwelling outside an apartment complex or student accommodation (for example a new house)
    never gets the works relief, however recent or large the works. -/
theorem other_building_never_gets_works_relief (w : WorksFacts) (h : w.kind = .other) :
    worksReliefApplies w = false := by
  simp [worksReliefApplies, h]

/-- The 25% extension cliff, and the date and compliance gates. -/
theorem works_relief_cliffs :
    worksReliefApplies ⟨.apartmentComplex, true, true, .extension true 24 100⟩ = false ∧
    worksReliefApplies ⟨.apartmentComplex, true, true, .extension true 25 100⟩ = true ∧
    worksReliefApplies ⟨.apartmentComplex, true, true, .extension false 50 100⟩ = false ∧
    worksReliefApplies ⟨.studentAccommodation, true, true, .construction⟩ = true ∧
    worksReliefApplies ⟨.apartmentComplex, false, true, .construction⟩ = false ∧
    worksReliefApplies ⟨.apartmentComplex, true, false, .construction⟩ = false := by
  decide

/-! ## The setting test -/

/-- One rent setting. Rents in cent; `elapsedMonths` whole months since the previous setting;
    CPI numbers chosen as described in the module docstring. -/
structure Setting where
  oldRent : Nat
  newRent : Nat
  marketRent : Nat
  elapsedMonths : Nat
  currCPI : Nat
  prevCPI : Nat
  deriving Repr

/-- s. 19(1) and (4) for a setting governed by the 2026 rules: the new rent is within market
    rent, and, unless a s. 19(5) route applies, within the cap (CPI only where the works relief
    applies). `s19_5Exempt` and `worksRelief` are prequalified inputs. -/
@[reducible]
def settingAllowed (s19_5Exempt worksRelief : Bool) (s : Setting) : Prop :=
  s.newRent ≤ s.marketRent ∧
    (s19_5Exempt = true ∨
      (if worksRelief then newBuildSetting s.oldRent s.newRent s.currCPI s.prevCPI
       else cappedSetting s.oldRent s.newRent s.elapsedMonths s.currCPI s.prevCPI))

/-- s. 19(3) and (6): the 2026 rules govern a setting on or after 1 March 2026 unless a s. 22(2)
    notice stating that rent was served before 1 March 2026. -/
def rules2026Govern (settingOnOrAfter1Mar2026 preMarchS22Notice : Bool) : Bool :=
  settingOnOrAfter1Mar2026 && !preMarchS22Notice

/-- The verdict on a setting: allowed or forbidden under the 2026 rules, or outside this model
    because the earlier rules govern it. -/
inductive Verdict
  | allowed
  | forbidden
  | outsideModel
  deriving DecidableEq, Repr

def settingVerdict (settingOnOrAfter1Mar2026 preMarchS22Notice s19_5Exempt worksRelief : Bool)
    (s : Setting) : Verdict :=
  if rules2026Govern settingOnOrAfter1Mar2026 preMarchS22Notice then
    if settingAllowed s19_5Exempt worksRelief s then .allowed else .forbidden
  else .outsideModel

/-- s. 19(6): a s. 22(2) notice served before 1 March 2026 takes the rent out of the 2026
    rules, whatever the figures. -/
theorem pre_march_notice_saves_earlier_rules (exempt relief : Bool) (s : Setting) :
    settingVerdict true true exempt relief s = .outsideModel := by
  simp [settingVerdict, rules2026Govern]

/-- s. 19(1): the market ceiling binds every allowed setting, including one exempt from the cap
    under s. 19(5) and one with the works relief. -/
theorem market_ceiling_always_binds (a b exempt relief : Bool) (s : Setting)
    (h : settingVerdict a b exempt relief s = .allowed) : s.newRent ≤ s.marketRent := by
  unfold settingVerdict at h
  split at h
  · split at h
    · rename_i hs
      exact hs.1
    · cases h
  · cases h

/-- Worked example with the works relief: CPI +3% would allow EUR 2,060, but if the market rent
    is EUR 2,050 the setting at EUR 2,060 is forbidden and EUR 2,050 is allowed. -/
theorem works_relief_still_under_market_rent :
    settingVerdict true false false true ⟨200000, 206000, 205000, 12, 1030, 1000⟩ = .forbidden ∧
    settingVerdict true false false true ⟨200000, 205000, 205000, 12, 1030, 1000⟩ = .allowed := by
  decide

/-! ## s. 19(5) routes -/

/-- s. 19(5)(aa): the 6-year route. Tenancy created on or after 1 March 2026, not student
    accommodation, not a statutory successor under 2021 Act s. 5(4), after a continuous period
    of at least 6 years (72 whole months) in which s. 19(4) applied to the rent under the
    tenancy and every setting complied. -/
def sixYearResetAllowed (createdOnOrAfter1Mar2026 isStudentAccommodation isStatutorySuccessor : Bool)
    (restrictedMonths : Nat) (allSettingsCompliant : Bool) : Bool :=
  createdOnOrAfter1Mar2026 && !isStudentAccommodation && !isStatutorySuccessor &&
    decide (72 ≤ restrictedMonths) && allSettingsCompliant

/-- The 6-year cliff: 71 months of capped settings is not enough; 72 months is. -/
theorem six_year_reset_cliff :
    sixYearResetAllowed true false false 71 true = false ∧
    sixYearResetAllowed true false false 72 true = true := by
  decide

theorem six_year_reset_needs_compliance_and_post2026_tenancy :
    sixYearResetAllowed true false false 72 false = false ∧
    sixYearResetAllowed false false false 72 true = false := by
  decide

/-- Student accommodation and s. 5(4) statutory successors never take the 6-year route, even
    if created on or after 1 March 2026. -/
theorem six_year_reset_excludes_ssa_and_successors (created compliant : Bool) (m : Nat) :
    sixYearResetAllowed created true false m compliant = false ∧
    sixYearResetAllowed created false true m compliant = false := by
  simp [sixYearResetAllowed]

/-- s. 19(5)(ab): student accommodation tenancies created from 1 March 2026 to 28 February
    2029: a reset after at least 3 years (36 whole months) of capped, compliant settings. The
    regime for tenancies created from 1 March 2029 ((ac)) is not modelled. -/
def ssaThreeYearResetAllowed (createdMar2026ToFeb2029 : Bool) (restrictedMonths : Nat)
    (allSettingsCompliant : Bool) : Bool :=
  createdMar2026ToFeb2029 && decide (36 ≤ restrictedMonths) && allSettingsCompliant

theorem ssa_three_year_cliff :
    ssaThreeYearResetAllowed true 35 true = false ∧ ssaThreeYearResetAllowed true 36 true = true := by
  decide

/-- How the most recent previous tenancy ended, for s. 19(5)(a)(iii) and (iv). -/
inductive PrevTenancyEnd
  /-- landlord notice citing Table paragraph 1, 1A or 2, or for a non-Part 4 tenancy a
      s. 62(1)(da)(i), (ii) or (iii) reason -/
  | landlordFaultOrSuitability
  | byTenant
  /-- any other ending, including a no-fault landlord ground -/
  | otherEnding
  | noPreviousTenancy
  deriving DecidableEq, Repr

/-- Whether a Table ground, cited by the landlord, is a s. 19(5)(a)(iii)(I) ground. This is a
    fact about the ground only: a no-fault ground does not qualify, but the vacancy route,
    the works route or a later reset may still apply. -/
def groundQualifiesUnder5aIII (g : TerminationGround) : Bool :=
  match g with
  | .breachOfObligations | .rentArrears | .noLongerSuitable => true
  | _ => false

/-- The previous-ending classification of a landlord termination on a Table ground. -/
def prevEndOfGround (g : TerminationGround) : PrevTenancyEnd :=
  if groundQualifiesUnder5aIII g then .landlordFaultOrSuitability else .otherEnding

theorem no_fault_ground_not_a_5a_iii_ground (g : TerminationGround)
    (h : isNoFaultGround g = true) : groundQualifiesUnder5aIII g = false := by
  cases g <;> simp_all [isNoFaultGround, groundQualifiesUnder5aIII]

theorem fault_ground_qualifies_under_5a_iii :
    groundQualifiesUnder5aIII .breachOfObligations = true ∧
    groundQualifiesUnder5aIII .rentArrears = true ∧
    groundQualifiesUnder5aIII .noLongerSuitable = true := by
  decide

/-- Facts for the first setting under a new tenancy (s. 19(5)(a)). -/
structure FirstSettingFacts where
  createdOnOrAfter1Mar2026 : Bool
  /-- in, or itself, a protected or proposed protected structure -/
  protectedStructure : Bool
  isStudentAccommodation : Bool
  /-- whole months immediately before creation during which no tenancy subsisted (occupancy
      by anyone else is irrelevant: the test is the absence of a tenancy) -/
  monthsWithoutTenancy : Nat
  prevEnd : PrevTenancyEnd
  /-- the most recent previous tenancy fell within the 2 years before creation -/
  prevWithinTwoYears : Bool
  deriving Repr

/-- s. 19(5)(a)(i) and (ii): the vacancy route, 12 months for a protected structure, 24 months
    otherwise. Open to student accommodation. -/
def vacancyRoute (f : FirstSettingFacts) : Bool :=
  if f.protectedStructure then decide (12 ≤ f.monthsWithoutTenancy)
  else decide (24 ≤ f.monthsWithoutTenancy)

/-- s. 19(5)(a)(iii): landlord ended the most recent previous tenancy within 2 years on a fault
    or suitability ground. Not for student accommodation. -/
def priorFaultRoute (f : FirstSettingFacts) : Bool :=
  !f.isStudentAccommodation && f.prevWithinTwoYears &&
    (f.prevEnd == .landlordFaultOrSuitability)

/-- s. 19(5)(a)(iv): the most recent previous tenancy was ended by the tenant. No express time
    limit. Not for student accommodation. -/
def tenantExitRoute (f : FirstSettingFacts) : Bool :=
  !f.isStudentAccommodation && (f.prevEnd == .byTenant)

/-- s. 19(5)(a): the first rent under a tenancy created on or after 1 March 2026 is outside the
    cap on any of the three routes. The s. 19(5B) notice is a separate duty. -/
def marketResetAtNewTenancy (f : FirstSettingFacts) : Bool :=
  f.createdOnOrAfter1Mar2026 && (vacancyRoute f || priorFaultRoute f || tenantExitRoute f)

/-- A base case: ordinary dwelling, new tenancy from March 2026, let continuously, previous
    tenancy ended on some other ground within 2 years. -/
def baseFirst : FirstSettingFacts :=
  { createdOnOrAfter1Mar2026 := true, protectedStructure := false, isStudentAccommodation := false,
    monthsWithoutTenancy := 0, prevEnd := .otherEnding, prevWithinTwoYears := true }

theorem market_reset_vacancy_rules :
    marketResetAtNewTenancy { baseFirst with monthsWithoutTenancy := 24 } = true ∧
    marketResetAtNewTenancy { baseFirst with monthsWithoutTenancy := 23 } = false ∧
    marketResetAtNewTenancy { baseFirst with protectedStructure := true, monthsWithoutTenancy := 12 } = true ∧
    marketResetAtNewTenancy { baseFirst with protectedStructure := true, monthsWithoutTenancy := 11 } = false ∧
    marketResetAtNewTenancy
      { baseFirst with createdOnOrAfter1Mar2026 := false, monthsWithoutTenancy := 48 } = false ∧
    marketResetAtNewTenancy { baseFirst with prevEnd := .byTenant } = true := by
  decide

/-- Student accommodation cannot use the prior-fault or tenant-exit routes, but can still use
    the vacancy route. -/
theorem ssa_excluded_from_prior_exit_routes :
    marketResetAtNewTenancy { baseFirst with isStudentAccommodation := true, prevEnd := .byTenant } = false ∧
    marketResetAtNewTenancy
      { baseFirst with isStudentAccommodation := true, prevEnd := .landlordFaultOrSuitability } = false ∧
    marketResetAtNewTenancy
      { baseFirst with isStudentAccommodation := true, monthsWithoutTenancy := 24 } = true := by
  decide

/-- The tenant-exit route has no express time limit, while the prior-fault route needs the
    previous tenancy within 2 years. -/
theorem tenant_exit_no_two_year_limit :
    marketResetAtNewTenancy { baseFirst with prevEnd := .byTenant, prevWithinTwoYears := false } = true ∧
    marketResetAtNewTenancy
      { baseFirst with prevEnd := .landlordFaultOrSuitability, prevWithinTwoYears := false } = false := by
  decide

/-- A no-fault ground does not by itself open a s. 19(5)(a) route, but the vacancy route still
    can: after a paragraph 3 sale termination and 24 months with no tenancy, the reset is open. -/
theorem no_fault_ending_then_vacancy :
    marketResetAtNewTenancy { baseFirst with prevEnd := prevEndOfGround .sale } = false ∧
    marketResetAtNewTenancy
      { baseFirst with prevEnd := prevEndOfGround .sale, monthsWithoutTenancy := 24 } = true := by
  decide

/-- s. 19(5)(b) with (5A): the works route. `substantialChange5A` is a prequalified input (one of
    the (5A)(a) works, not solely for s. 12(1)(b) compliance); the rent set immediately after
    the change would exceed the market rent when the rent was last set. -/
def worksResetAllowed (substantialChange5A : Bool) (marketAfterChange marketWhenLastSet : Nat) : Bool :=
  substantialChange5A && decide (marketWhenLastSet < marketAfterChange)

theorem works_reset_needs_higher_market :
    worksResetAllowed true 210000 200000 = true ∧ worksResetAllowed true 200000 200000 = false ∧
    worksResetAllowed false 250000 200000 = false := by
  decide

/-- s. 19(5B): relying on a s. 19(5) route also needs the prescribed notice, with supporting
    information, served on the RTB and the tenant within one month of the setting. -/
def relianceOnS19_5Compliant (routeApplies noticeServedWithinOneMonth : Bool) : Bool :=
  routeApplies && noticeServedWithinOneMonth

theorem s19_5_reliance_needs_notice :
    relianceOnS19_5Compliant true false = false ∧ relianceOnS19_5Compliant true true = true := by
  decide

end IeLaw.Statutes.Housing.RentCap2026
