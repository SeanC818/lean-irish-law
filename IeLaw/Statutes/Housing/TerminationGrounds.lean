/-!
# IeLaw.Statutes.Housing.TerminationGrounds

Security of tenure and the grounds on which a landlord may terminate a Part 4 tenancy,
under the **Residential Tenancies Act 2004 (No. 27 of 2004)** as revised (LRC Revised Act,
consolidation updated to 25 September 2026 and stated up to date as of 7 December 2026;
section pages at `https://revisedacts.lawreform.ie/eli/2004/act/27/section/<n>/revised/en/html`):

- **s. 28(1), (3), (4)** (substituted 11 June 2022 by the Residential Tenancies (Amendment)
  Act 2021 (39/2021), s. 5): after 6 months of continuous occupation, if no notice of
  termination giving the required period was served before that period expired (a withdrawn
  notice counts as none), the tenancy continues for a period of unlimited duration.
- **Older fixed-cycle tenancies.** Before 11 June 2022 a Part 4 tenancy ran for a fixed cycle
  (s. 28(2) as then in force). The cycle was 4 years for tenancies created on or before
  24 December 2016 and 6 years for tenancies created after that date (Planning and Development
  (Housing) and Residential Tenancies Act 2016 (17/2016), s. 37(1) and (3):
  `https://www.irishstatutebook.ie/eli/2016/act/17/section/37/enacted/en/html`). The 2021 Act
  (s. 5(2)) keeps that regime for tenancies created before 11 June 2022, except where the
  landlord opts in to unlimited duration by notice (s. 5(3)), and on the expiry of such a
  cycle on or after 11 June 2022 without a valid prior notice of termination a new tenancy of
  unlimited duration is created (s. 5(4))
  (`https://www.irishstatutebook.ie/eli/2021/act/39/section/5/enacted/en/html`). While a
  cycle survives, the landlord may end it at the end of the cycle without a Table ground by a
  notice giving the required period whose period expires on or after the end of the cycle
  (s. 34(b) as enacted, `https://www.irishstatutebook.ie/eli/2004/act/27/section/34/enacted/en/html`,
  saved by 2021 s. 5(2); RTB:
  `https://rtb.ie/renting/rights-responsibilities/tenants-rights-to-stay-in-a-rented-property/`).
- **s. 34(a)** (subject to ss. 35A and 35B): a Part 4 tenancy may be terminated by the
  landlord on one or more of the grounds in the Table to s. 34, with the required notice
  (s. 66) and the required statements or statutory declarations (s. 35). Paragraph 5
  (refurbishment) also needs a certificate of a registered construction professional that the
  works pose a risk to health or safety for a period of not less than 3 weeks (s. 34(a)(iii)).
- **s. 35B** (inserted 1 March 2026 by the Residential Tenancies (Miscellaneous Provisions)
  Act 2026 (3/2026), s. 14, S.I. No. 67 of 2026). A "relevant Part 4 tenancy" is a s. 29(a)
  tenancy commencing on or after 1 March 2026. A "tenancy of minimum duration" is a continuous
  6-year period from commencement or from each sixth anniversary of it.
  - s. 35B(2): a company or a landlord under more than 3 tenancies of dwellings may not use
    Table paragraphs 3, 4, 5 or 6.
  - s. 35B(3): any other landlord may not use paragraph 3, 5 or 6, subject to (4) and (5).
  - s. 35B(4): the sale bar is lifted where the landlord shows the RTB one of (a) the sale
    proceeds are needed for a principal private residence for the landlord or spouse or civil
    partner, (b) they are needed to pay a debt or Revenue payment of at least 15 per cent of
    the expected consideration, legally due within 9 months after the termination date, or
    (c) the landlord or spouse or civil partner is in personal insolvency, bankruptcy or a
    composition with creditors, **and in every case** that applying the bar would cause undue
    financial or other hardship (the hardship words sit at subsection level in the enacted
    text: `https://www.irishstatutebook.ie/eli/2026/act/3/section/14/enacted/en/html`).
  - s. 35B(5): paragraphs 3, 5 and 6 are available where a notice giving the required period is
    served before the expiry of a tenancy of minimum duration and its period expires on or
    after that expiry. Service date and expiry date are separate tests.
- **s. 35(4)**: "member of the landlord's family" in paragraph 4 is the long list in (a)
  (spouse, civil partner, child, stepchild, foster child, grandchild, parent, grandparent,
  step parent, parent-in-law, brother, sister, nephew, niece, adopted person), narrowed by (b)
  where the notice concerns a relevant Part 4 tenancy and the termination date falls before
  the expiry of a tenancy of minimum duration: grandchildren, grandparents, siblings, nephews
  and nieces then drop out.
- RTB plain-language guide: `https://rtb.ie/renting/rental-law-changes-from-1-march-2/`.

**Scope.** `groundAllowed` is a partial filter on grounds. It does not check notice validity
(form, period, statements, declarations, the paragraph 5 certificate), the s. 35A bulk sale
restriction (10 or more tenancies in a development within a relevant six-month period), or
whether a ground's facts are true. Judgment-based conditions (undue hardship, whether the
dwelling is no longer suitable, whether works are substantial) are boolean inputs or ground
labels, never invented bright lines.
-/

namespace IeLaw.Statutes.Housing.TerminationGrounds

/-- The Table to s. 34 of the Residential Tenancies Act 2004. Paragraphs 1 and 1A are
    tenant-fault grounds (1A is failure to pay rent where the s. 67(3) warning condition is
    satisfied); paragraph 2 is that the dwelling is no longer suitable to the household;
    paragraphs 3 to 6 are the landlord's own-intention ("no fault") grounds. The constructors
    are labels: the facts each ground needs are not modelled here. -/
inductive TerminationGround
  | breachOfObligations       -- Table paragraph 1
  | rentArrears               -- Table paragraph 1A
  | noLongerSuitable          -- Table paragraph 2
  | sale                      -- Table paragraph 3 (intended sale within 9 months)
  | ownOrFamilyOccupation     -- Table paragraph 4
  | substantialRefurbishment  -- Table paragraph 5
  | changeOfUse               -- Table paragraph 6
  deriving DecidableEq, Repr

/-- The "no fault" grounds: Table paragraphs 3, 4, 5 and 6. These are the grounds restricted
    for larger landlords by s. 35B(2) and which do not by themselves open the market-rent route
    in s. 19(5)(a)(iii). -/
def isNoFaultGround (g : TerminationGround) : Bool :=
  match g with
  | .sale | .ownOrFamilyOccupation | .substantialRefurbishment | .changeOfUse => true
  | _ => false

/-! ## Tenancy of minimum duration: service and expiry tested separately -/

/-- The end of the tenancy of minimum duration current at service, in whole months since
    commencement of the relevant Part 4 tenancy: the first multiple of 72 strictly after
    `servedMonth` (s. 35B(1)). Inputs are full calendar months elapsed since commencement, so
    "72 months elapsed" is exactly the sixth anniversary. -/
def tmdExpiryAfter (servedMonth : Nat) : Nat :=
  72 * (servedMonth / 72 + 1)

/-- s. 35B(5): the end-of-period route. The notice must be served before the expiry of a
    tenancy of minimum duration AND its period must expire on or after that expiry. -/
def endOfTMDRoute (servedMonth expiryMonth : Nat) : Bool :=
  decide (tmdExpiryAfter servedMonth ≤ expiryMonth)

/-- Service before the anniversary and expiry on or after it are separate tests: served at
    month 71 and expiring at 72 qualifies; expiring at 71 does not; served on the sixth
    anniversary (month 72) the next expiry is month 144, so a notice expiring at 80 does not. -/
theorem tmd_service_and_expiry_separate :
    endOfTMDRoute 71 72 = true ∧ endOfTMDRoute 60 71 = false ∧
    endOfTMDRoute 72 80 = false ∧ endOfTMDRoute 140 144 = true := by
  decide

/-! ## Inputs for a landlord's notice -/

/-- s. 35B(4)(a) to (c): the circumstances in which the sale bar may be lifted. -/
inductive SaleNeed
  | principalPrivateResidence
  /-- `amount` and `expectedConsideration` in cent; `dueWithin9Months` means legally due
      within 9 months after the termination date in the notice. -/
  | debtOrRevenue (amount expectedConsideration : Nat) (dueWithin9Months : Bool)
  | insolvency
  | noNeed
  deriving DecidableEq, Repr

/-- Whether one of the s. 35B(4)(a) to (c) circumstances holds. For (b) the debt must be at
    least 15 per cent of the expected consideration: `100 * amount >= 15 * consideration`. -/
def saleNeedShown : SaleNeed → Bool
  | .principalPrivateResidence => true
  | .debtOrRevenue amount consideration due => due && decide (15 * consideration ≤ 100 * amount)
  | .insolvency => true
  | .noNeed => false

/-- s. 35B(4): the sale exception needs a listed circumstance AND undue hardship, on every
    route. `undueHardship` is the RTB's judgment, supplied as an input. -/
def saleExceptionShown (need : SaleNeed) (undueHardship : Bool) : Bool :=
  saleNeedShown need && undueHardship

/-- No route lifts the sale bar without undue hardship. -/
theorem sale_exception_needs_hardship (need : SaleNeed) :
    saleExceptionShown need false = false := by
  simp [saleExceptionShown]

/-- The 15 per cent debt threshold: 14.99% of a EUR 300,000 consideration is not enough,
    15% is; the debt must also fall due within 9 months after the termination date. -/
theorem debt_route_fifteen_percent_cliff :
    saleNeedShown (.debtOrRevenue 4499999 30000000 true) = false ∧
    saleNeedShown (.debtOrRevenue 4500000 30000000 true) = true ∧
    saleNeedShown (.debtOrRevenue 4500000 30000000 false) = false := by
  decide

/-- The intended occupant under Table paragraph 4. -/
inductive Occupant
  | landlord
  | spouseOrCivilPartner | child | stepchild | fosterChild | adoptedChild
  | parent | stepParent | parentInLaw
  | grandchild | grandparent | sibling | nephewOrNiece
  | other
  deriving DecidableEq, Repr

/-- s. 35(4): who may be the intended occupant. `narrowed` is true where the notice concerns a
    relevant Part 4 tenancy and the termination date falls before the expiry of a tenancy of
    minimum duration (s. 35(4)(b)); grandchildren, grandparents, siblings, nephews and nieces
    then drop out. -/
def occupantEligible (narrowed : Bool) : Occupant → Bool
  | .landlord | .spouseOrCivilPartner | .child | .stepchild | .fosterChild | .adoptedChild
  | .parent | .stepParent | .parentInLaw => true
  | .grandchild | .grandparent | .sibling | .nephewOrNiece => !narrowed
  | .other => false

/-- The facts about a landlord's notice that this filter uses. Months are full calendar months
    elapsed since commencement of the tenancy. -/
structure NoticeFacts where
  isCompany : Bool
  /-- tenancies of dwellings under the landlord on the date of service -/
  tenancyCount : Nat
  /-- a s. 29(a) tenancy commencing on or after 1 March 2026 (s. 35B(1)) -/
  relevantPart4 : Bool
  servedMonth : Nat
  expiryMonth : Nat
  saleNeed : SaleNeed
  undueHardship : Bool
  occupant : Occupant
  deriving Repr

/-- s. 35B(2): a company, or a landlord under more than 3 tenancies of dwellings. -/
def isLargeLandlord (f : NoticeFacts) : Bool :=
  f.isCompany || decide (3 < f.tenancyCount)

/-- A partial filter on grounds, combining s. 34, s. 35(4) and s. 35B. True means the ground is
    not barred by those provisions for these facts. It does not check notice validity,
    s. 35A, or the truth of the ground. -/
def groundAllowed (g : TerminationGround) (f : NoticeFacts) : Bool :=
  let endRoute := endOfTMDRoute f.servedMonth f.expiryMonth
  match g with
  | .breachOfObligations | .rentArrears | .noLongerSuitable => true
  | .ownOrFamilyOccupation =>
      if f.relevantPart4 then
        !isLargeLandlord f && occupantEligible (!endRoute) f.occupant
      else occupantEligible false f.occupant
  | .sale =>
      if f.relevantPart4 then
        !isLargeLandlord f && (endRoute || saleExceptionShown f.saleNeed f.undueHardship)
      else true
  | .substantialRefurbishment | .changeOfUse =>
      if f.relevantPart4 then !isLargeLandlord f && endRoute else true

/-- s. 35B(2): on a relevant Part 4 tenancy a company landlord cannot use any no-fault ground,
    whatever the timing, hardship or occupant. -/
theorem company_landlord_no_fault_banned (g : TerminationGround) (f : NoticeFacts)
    (h : isNoFaultGround g = true) (hr : f.relevantPart4 = true) (hc : f.isCompany = true) :
    groundAllowed g f = false := by
  cases g <;> simp_all [isNoFaultGround, groundAllowed, isLargeLandlord]

/-- s. 35B(2): on a relevant Part 4 tenancy a landlord under more than 3 tenancies of dwellings
    cannot use any no-fault ground. -/
theorem large_landlord_no_fault_banned (g : TerminationGround) (f : NoticeFacts)
    (h : isNoFaultGround g = true) (hr : f.relevantPart4 = true) (hn : 3 < f.tenancyCount) :
    groundAllowed g f = false := by
  have hl : isLargeLandlord f = true := by simp [isLargeLandlord, hn]
  cases g <;> simp_all [isNoFaultGround, groundAllowed]

/-- An example notice: small individual landlord, relevant Part 4 tenancy, served in month 24,
    expiring in month 30 (mid-cycle), no sale need, no hardship, landlord's own occupation. -/
def smallMidCycle : NoticeFacts :=
  { isCompany := false, tenancyCount := 3, relevantPart4 := true, servedMonth := 24,
    expiryMonth := 30, saleNeed := .noNeed, undueHardship := false, occupant := .landlord }

/-- A landlord under exactly 3 tenancies may use paragraph 4 mid-cycle for their own
    occupation, but not for a sibling; the sibling becomes eligible once the notice expires
    on or after the end of the tenancy of minimum duration (s. 35(4)(a) and (b)). -/
theorem family_occupation_narrowed_mid_cycle :
    groundAllowed .ownOrFamilyOccupation smallMidCycle = true ∧
    groundAllowed .ownOrFamilyOccupation { smallMidCycle with occupant := .sibling } = false ∧
    groundAllowed .ownOrFamilyOccupation
      { smallMidCycle with occupant := .sibling, servedMonth := 70, expiryMonth := 72 } = true := by
  decide

/-- s. 35B(3) to (5): mid-cycle a smaller landlord may sell only with a s. 35B(4) circumstance
    AND undue hardship, and may not refurbish or change use at all; with a notice served before
    and expiring on or after the end of the tenancy of minimum duration all three are open. -/
theorem sale_refurb_changeuse_tmd_rules :
    groundAllowed .sale smallMidCycle = false ∧
    groundAllowed .sale { smallMidCycle with saleNeed := .principalPrivateResidence } = false ∧
    groundAllowed .sale
      { smallMidCycle with saleNeed := .principalPrivateResidence, undueHardship := true } = true ∧
    groundAllowed .substantialRefurbishment smallMidCycle = false ∧
    groundAllowed .changeOfUse smallMidCycle = false ∧
    groundAllowed .sale { smallMidCycle with servedMonth := 70, expiryMonth := 73 } = true ∧
    groundAllowed .substantialRefurbishment
      { smallMidCycle with servedMonth := 70, expiryMonth := 73 } = true ∧
    groundAllowed .changeOfUse { smallMidCycle with servedMonth := 70, expiryMonth := 73 } = true := by
  decide

/-- For tenancies that are not relevant Part 4 tenancies, s. 35B does not apply: every Table
    ground passes this filter whatever the landlord's size or timing, provided the paragraph 4
    occupant is within the s. 35(4)(a) list. -/
theorem pre_2026_all_table_grounds_allowed (g : TerminationGround) (f : NoticeFacts)
    (hr : f.relevantPart4 = false) (ho : occupantEligible false f.occupant = true) :
    groundAllowed g f = true := by
  cases g <;> simp_all [groundAllowed]

/-- Tenant-fault and suitability grounds (paragraphs 1, 1A, 2) pass the filter for every
    landlord and every timing: s. 35B restricts only paragraphs 3 to 6. -/
theorem fault_grounds_allowed_for_all_landlords (f : NoticeFacts) :
    groundAllowed .breachOfObligations f = true ∧
    groundAllowed .rentArrears f = true ∧
    groundAllowed .noLongerSuitable f = true := by
  simp [groundAllowed]

/-! ## Paragraph 5 certificate -/

/-- s. 34(a)(iii): a paragraph 5 notice needs a registered construction professional's
    certificate that the works pose a health or safety risk to occupants for a stated period
    of not less than 3 weeks (21 days). -/
def refurbishmentCertificateOk (riskCertified : Bool) (statedRiskDays : Nat) : Bool :=
  riskCertified && decide (21 ≤ statedRiskDays)

theorem refurbishment_certificate_three_weeks :
    refurbishmentCertificateOk true 20 = false ∧ refurbishmentCertificateOk true 21 = true ∧
    refurbishmentCertificateOk false 60 = false := by
  decide

/-! ## Becoming a Part 4 tenancy, and its duration -/

/-- s. 28(1), (3), (4): a tenancy becomes a Part 4 tenancy once the tenant has been in
    continuous occupation for 6 months and no notice of termination (giving the required
    period) was served before that period expired; a notice that was served and then withdrawn
    counts as no notice. The caller supplies a covered tenancy and the notice's validity. -/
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

/-- Length in months of the fixed cycle of a Part 4 or further Part 4 tenancy, `none` meaning
    unlimited. `createdDate` is the creation date of that (further) Part 4 tenancy encoded as
    `yyyymmdd`; for valid dates numeric order is calendar order.
    - landlord opted in to unlimited duration by notice (2021 Act s. 5(3)): unlimited;
    - created on or after 11 June 2022 (s. 28(1) as substituted): unlimited;
    - created after 24 December 2016 (2016 Act s. 37(3)): 6 years, 72 months;
    - created on or before 24 December 2016: 4 years, 48 months.
    Reaching the end of a surviving cycle on or after 11 June 2022 without a valid notice
    creates a new tenancy of unlimited duration (2021 Act s. 5(4)). -/
def cycleMonths (createdDate : Nat) (optedInToUnlimited : Bool) : Option Nat :=
  if optedInToUnlimited then none
  else if 20220611 ≤ createdDate then none
  else if 20161224 < createdDate then some 72
  else some 48

/-- Unlimited duration from 11 June 2022, and the two older cohorts. -/
theorem part4_unlimited_duration_since_2022 :
    cycleMonths 20220611 false = none ∧ cycleMonths 20220610 false = some 72 ∧
    cycleMonths 20161224 false = some 48 ∧ cycleMonths 20200101 true = none := by
  decide

/-- The 24 December 2016 cliff: a tenancy created that day has a 4-year cycle, one created the
    next day a 6-year cycle. -/
theorem six_year_cohort_cliff :
    cycleMonths 20161224 false = some 48 ∧ cycleMonths 20161225 false = some 72 := by
  decide

/-- End of a surviving fixed cycle (s. 34(b) as enacted, saved by 2021 Act s. 5(2); 2021 Act
    s. 5(4)): the landlord may end the tenancy without a Table ground by a notice giving the
    required period, served before the cycle expires, whose period expires on or after the end
    of the cycle. Months are full months since the start of the current (further) Part 4
    tenancy. An unlimited tenancy has no such route. -/
def endOfCycleTerminationOk (cycle : Option Nat) (servedMonth expiryMonth : Nat)
    (requiredPeriodGiven : Bool) : Bool :=
  match cycle with
  | none => false
  | some n => requiredPeriodGiven && decide (servedMonth < n) && decide (n ≤ expiryMonth)

/-- A 2019 tenancy (6-year cycle) can be ended at month 72 without a Table ground on a notice
    served at month 66; a 2023 tenancy (unlimited) cannot be ended that way at all. -/
theorem end_of_cycle_route :
    endOfCycleTerminationOk (cycleMonths 20190301 false) 66 72 true = true ∧
    endOfCycleTerminationOk (cycleMonths 20190301 false) 66 71 true = false ∧
    endOfCycleTerminationOk (cycleMonths 20230301 false) 66 72 true = false := by
  decide

/-- The landlord routes this module models for a Part 4 tenancy: a Table ground (s. 34(a), as
    restricted by ss. 35 and 35B) or the end-of-cycle notice for a surviving fixed cycle.
    Other routes in the Act (for example termination during the first 6 months, or by the
    tenant) are outside this type. -/
inductive LandlordRoute
  | tableGround (g : TerminationGround)
  | endOfCycle
  deriving DecidableEq, Repr

/-- The filter for a landlord route, given the notice facts and, for the end-of-cycle route,
    the cycle (from `cycleMonths`) with months counted from the cycle start. Partial: notice
    validity and s. 35A are not checked. -/
def routeAllowed (r : LandlordRoute) (f : NoticeFacts) (cycle : Option Nat)
    (requiredPeriodGiven : Bool) : Bool :=
  match r with
  | .tableGround g => groundAllowed g f
  | .endOfCycle => endOfCycleTerminationOk cycle f.servedMonth f.expiryMonth requiredPeriodGiven

/-- The Table enumeration is exhaustive: every ground the type admits is one of the seven Table
    paragraphs. This is a fact about the Table only; a surviving fixed-cycle tenancy also has
    the end-of-cycle route (`LandlordRoute.endOfCycle`). -/
theorem table_has_seven_grounds (g : TerminationGround) :
    g = .breachOfObligations ∨ g = .rentArrears ∨ g = .noLongerSuitable ∨ g = .sale ∨
    g = .ownOrFamilyOccupation ∨ g = .substantialRefurbishment ∨ g = .changeOfUse := by
  cases g <;> simp

end IeLaw.Statutes.Housing.TerminationGrounds
