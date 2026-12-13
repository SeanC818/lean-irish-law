/-!
# IeLaw.Statutes.Housing.TerminationGrounds

Security of tenure and the grounds on which a landlord may terminate a Part 4 tenancy,
under the **Residential Tenancies Act 2004 (No. 27 of 2004)** as revised (LRC Revised Act,
up to date as of 13 October 2026; section pages at
`https://revisedacts.lawreform.ie/eli/2004/act/27/section/<n>/revised/en/html`):

- **s. 28(1), (3), (4)** (substituted 11 June 2022 by the Residential Tenancies (Amendment)
  Act 2021 (39/2021), s. 5): after 6 months of continuous occupation, if no notice of
  termination was served before that period expired (a withdrawn notice counts as none), the
  tenancy continues for a period of unlimited duration. Before 11 June 2022 Part 4 tenancies
  ran in 4-year cycles (48 months).
- **s. 34(a)** (subject to ss. 35A and 35B): a Part 4 tenancy may be terminated by the
  landlord only on one or more of the grounds in the Table to s. 34, with the required notice
  (s. 66) and the required statements or statutory declarations (s. 35).
- **s. 35B** (inserted 1 March 2026 by the Residential Tenancies (Miscellaneous Provisions)
  Act 2026 (3/2026), s. 14, S.I. No. 67 of 2026): for a "relevant Part 4 tenancy" (commencing on
  or after 1 March 2026), a company or a landlord under more than 3 tenancies may not use
  Table paragraphs 3, 4, 5 or 6 (s. 35B(2)); a smaller landlord may not use paragraphs 3, 5 or 6
  during a tenancy of minimum duration (a continuous 6-year period, s. 35B(1)), except a sale
  shown to the RTB to be needed for a principal private residence, a debt or Revenue payment of
  at least 15 per cent of the expected consideration due within 9 months, or insolvency with
  undue hardship (s. 35B(4)); paragraphs 3, 5 and 6 are available at the end of a 6-year tenancy
  of minimum duration where the notice is served before expiry and expires on or after it
  (s. 35B(5)). Table paragraph 4 additionally requires a non-company landlord under not more
  than 3 tenancies.
- RTB plain-language confirmation: `https://rtb.ie/renting/rental-law-changes-from-1-march-2/`
  and `https://rtb.ie/renting/how-a-landlord-can-end-a-tenancy-from-1-march-2026/`.

Judgment-based conditions (undue hardship, substantial refurbishment, suitability of the
dwelling) are modelled as boolean predicates, never as invented bright lines.
-/

namespace IeLaw.Statutes.Housing.TerminationGrounds

/-- The Table to s. 34 of the Residential Tenancies Act 2004: the only grounds on which a
    landlord may terminate a Part 4 tenancy (s. 34(a)). Paragraphs 1 and 1A are tenant-fault
    grounds (1A is failure to pay rent where the s. 67(3) warning condition is satisfied);
    paragraph 2 is that the dwelling is no longer suitable to the household; paragraphs 3 to 6
    are the landlord's own-intention ("no fault") grounds. -/
inductive TerminationGround
  | breachOfObligations       -- Table paragraph 1
  | rentArrears               -- Table paragraph 1A
  | noLongerSuitable          -- Table paragraph 2
  | sale                      -- Table paragraph 3 (intended sale within 9 months)
  | ownOrFamilyOccupation     -- Table paragraph 4
  | substantialRefurbishment  -- Table paragraph 5
  | changeOfUse               -- Table paragraph 6
  deriving DecidableEq, Repr

/-- The "no fault" grounds: Table paragraphs 3, 4, 5 and 6, which do not depend on any fault
    or need of the tenant. These are the grounds restricted for larger landlords by s. 35B(2)
    and excluded from the market-rent reset by s. 19(5)(a)(iii). -/
def isNoFaultGround (g : TerminationGround) : Bool :=
  match g with
  | .sale | .ownOrFamilyOccupation | .substantialRefurbishment | .changeOfUse => true
  | _ => false

/-- Whether a landlord may terminate on ground `g`, combining s. 34 with s. 35B:
    - a tenancy created before 1 March 2026 (`relevantPart4 = false`): every s. 34 Table ground
      is available regardless of the landlord's size;
    - a relevant Part 4 tenancy (created on or after 1 March 2026): a company or a landlord
      under more than 3 tenancies may use only paragraphs 1, 1A and 2 (s. 35B(2)); a smaller
      landlord may also use paragraph 4 at any time, and paragraphs 3, 5 and 6 only at or after
      the end of a 6-year tenancy of minimum duration, with paragraph 3 available during the
      tenancy of minimum duration only where the s. 35B(4) hardship is shown to the RTB.
    `duringTMD` means the termination date falls before the end of the current 6-year tenancy
    of minimum duration. -/
def groundAllowed (g : TerminationGround) (isCompany : Bool) (tenancyCount : Nat)
    (relevantPart4 : Bool) (duringTMD : Bool) (saleHardshipShown : Bool) : Bool :=
  if relevantPart4 then
    if isCompany || decide (3 < tenancyCount) then
      match g with
      | .breachOfObligations | .rentArrears | .noLongerSuitable => true
      | _ => false
    else
      match g with
      | .breachOfObligations | .rentArrears | .noLongerSuitable | .ownOrFamilyOccupation => true
      | .sale => if duringTMD then saleHardshipShown else true
      | .substantialRefurbishment | .changeOfUse => !duringTMD
  else
    true

/-- s. 35B(2): on a tenancy created on or after 1 March 2026, a company landlord cannot use
    any no-fault ground. -/
theorem company_landlord_no_fault_banned (g : TerminationGround) (h : isNoFaultGround g = true) :
    groundAllowed g true 1 true true false = false := by
  cases g
  · simp [isNoFaultGround] at h
  · simp [isNoFaultGround] at h
  · simp [isNoFaultGround] at h
  · decide
  · decide
  · decide
  · decide

/-- s. 35B(2): on a tenancy created on or after 1 March 2026, a landlord under more than 3
    tenancies cannot use any no-fault ground, while a landlord under exactly 3 may still use
    paragraph 4 (own or family occupation). -/
theorem large_landlord_no_fault_banned (g : TerminationGround) (h : isNoFaultGround g = true) :
    groundAllowed g false 4 true true false = false := by
  cases g
  · simp [isNoFaultGround] at h
  · simp [isNoFaultGround] at h
  · simp [isNoFaultGround] at h
  · decide
  · decide
  · decide
  · decide

theorem small_landlord_occupation_allowed :
    groundAllowed .ownOrFamilyOccupation false 3 true true false = true := by
  decide

/-- s. 35B(3) and (4): during a tenancy of minimum duration a smaller landlord may not
    terminate to sell unless the hardship conditions of s. 35B(4) are shown to the RTB, and may
    not terminate to refurbish or change use at all; all three grounds open at the end of the
    6-year tenancy of minimum duration (s. 35B(5)). -/
theorem sale_refurb_changeuse_tmd_rules :
    groundAllowed .sale false 3 true true false = false ∧
    groundAllowed .sale false 3 true true true = true ∧
    groundAllowed .substantialRefurbishment false 3 true true false = false ∧
    groundAllowed .changeOfUse false 3 true true false = false ∧
    groundAllowed .sale false 3 true false false = true ∧
    groundAllowed .substantialRefurbishment false 3 true false false = true ∧
    groundAllowed .changeOfUse false 3 true false false = true := by
  decide

/-- For tenancies created before 1 March 2026, s. 34 alone governs: every Table ground is
    available and the landlord's size makes no difference. -/
theorem pre_2026_all_table_grounds_allowed (g : TerminationGround) :
    groundAllowed g false 10 false true false = true := by
  cases g <;> decide

/-- Tenant-fault and suitability grounds (paragraphs 1, 1A, 2) are available to every landlord
    at every stage, including companies and landlords of more than 3 tenancies (s. 35B(2)
    restricts only paragraphs 3 to 6). -/
theorem fault_grounds_allowed_for_all_landlords :
    groundAllowed .breachOfObligations true 100 true true false = true ∧
    groundAllowed .rentArrears true 100 true true false = true ∧
    groundAllowed .noLongerSuitable false 0 true true false = true := by
  decide

/-- s. 28(1), (3), (4): a tenancy becomes a Part 4 tenancy once the tenant has been in
    continuous occupation for 6 months and no notice of termination was served before that
    period expired; a notice that was served and then withdrawn counts as no notice. -/
def becomesPart4 (occupiedMonths : Nat) (noticeServedBefore6Months noticeWithdrawn : Bool) : Bool :=
  if 6 ≤ occupiedMonths then !(noticeServedBefore6Months && !noticeWithdrawn) else false

/-- The 6-month cliff: at 5 months there is no Part 4 protection; at exactly 6 months there is. -/
theorem part4_cliff :
    becomesPart4 5 false false = false ∧ becomesPart4 6 false false = true := by
  decide

/-- s. 28(4): a withdrawn notice is treated as if none had been served. -/
theorem part4_withdrawn_notice :
    becomesPart4 6 true true = true ∧ becomesPart4 6 true false = false := by
  decide

/-- Duration of a Part 4 tenancy, modelled as `Option Nat` where `none` is unlimited: before
    11 June 2022 Part 4 tenancies ran in 4-year cycles (s. 28(2) as then in force); since
    11 June 2022 s. 28(1) (as substituted by the Residential Tenancies (Amendment) Act 2021
    (39/2021), s. 5(1)(a)) continues the tenancy for a period of unlimited duration. -/
def pre2022Part4DurationMonths : Option Nat := some 48
def part4DurationMonthsSince11June2022 : Option Nat := none

theorem part4_unlimited_duration_since_2022 :
    part4DurationMonthsSince11June2022 = none ∧ pre2022Part4DurationMonths = some 48 := by
  decide

/-- Termination of a Part 4 tenancy is lawful only through `groundAllowed`, i.e. only on an
    s. 34 Table ground as restricted by s. 35B. -/
def part4TerminationOk (g : TerminationGround) (isCompany : Bool) (tenancyCount : Nat)
    (relevantPart4 : Bool) (duringTMD : Bool) (saleHardshipShown : Bool) : Prop :=
  groundAllowed g isCompany tenancyCount relevantPart4 duringTMD saleHardshipShown = true

/-- The enumeration is exhaustive: every ground the type admits is one of the seven Table
    paragraphs, so there is no eighth ground. -/
theorem table_has_seven_grounds (g : TerminationGround) :
    g = .breachOfObligations ∨ g = .rentArrears ∨ g = .noLongerSuitable ∨ g = .sale ∨
    g = .ownOrFamilyOccupation ∨ g = .substantialRefurbishment ∨ g = .changeOfUse := by
  cases g <;> simp

end IeLaw.Statutes.Housing.TerminationGrounds
