import IeLaw.Statutes.TenancyNotice

/-!
# IeLaw.Statutes.Housing.TenantTermination

Termination of a tenancy by the **tenant**, under **s. 66 of the Residential Tenancies Act 2004
(No. 27 of 2004)** as revised (LRC Revised Act, consolidation updated to 25 September 2026 and stated up to date as of
7 December 2026:
`https://revisedacts.lawreform.ie/eli/2004/act/27/section/66/revised/en/html`;
RTB: `https://rtb.ie/renting/ending-a-tenancy/how-a-tenant-can-end-a-tenancy/`).

- **s. 5**: a "tenancy" includes both a periodic tenancy and a tenancy for a fixed term.
- **s. 66(2)(b), Table 2**: the tenant's notice period depends only on the duration of the
  tenancy (modelled in `IeLaw.Statutes.TenancyNotice.tenantNotice`): under 6 months 28 days,
  6 months to under 1 year 35 days, 1 to under 2 years 42 days, 2 to under 4 years 56 days,
  4 to under 8 years 84 days, 8 years or more 112 days. The same Table applies whether the
  tenancy is periodic or fixed-term; the term type does not change the notice period. The
  Table length does not by itself permit a tenant to leave a fixed term early.
- **s. 66(2B), (2C)**: for student-specific accommodation (s. 3(1A)) the landlord's notice is at
  least 28 days and the tenant's is 28 days or such longer period as the tenant chooses.
- Fixed term vs periodic, the distinction that Table 2 does not capture: a tenant who ends a
  fixed-term tenancy early may have to pay rent for the time left on the lease (RTB, "How a
  tenant can end a tenancy"). The liability is conditional: it is excused where an exception
  applies (a break clause, mutual agreement,
  unremedied landlord breach with 28 days' notice, imminent danger to life or fabric with
  7 days' notice, or refusal of consent to assign or sublet). In a periodic tenancy the
  tenant's liability ends when the notice expires. The model gives the rent for the unexpired
  term as an upper bound on exposure; it does not model mitigation or a court's assessment.
  The 14 days to remedy a breach is RTB guidance, not a statutory figure.
-/

namespace IeLaw.Statutes.Housing.TenantTermination

open IeLaw.Statutes.TenancyNotice

/-- s. 5: a tenancy is either a periodic tenancy or a tenancy for a fixed term; the fixed-term
    case carries the months remaining on the term. -/
inductive TenancyKind
  | periodic
  | fixedTerm (remainingMonths : Nat)
  deriving DecidableEq, Repr

/-- s. 66(2)(b): the tenant's notice period keys off the duration of the tenancy only, so it is
    the same for a fixed-term and a periodic tenancy (Table 2, as in TenancyNotice.lean). -/
def tenantNoticeFor (_k : TenancyKind) (durationMonths : Nat) : Nat :=
  tenantNotice durationMonths

/-- The notice period does not depend on the kind of tenancy. -/
theorem notice_same_for_fixed_and_periodic (duration remaining : Nat) :
    tenantNoticeFor (TenancyKind.fixedTerm remaining) duration =
      tenantNoticeFor TenancyKind.periodic duration := by
  rfl

/-- The real fixed-term vs periodic distinction: a tenant who ends a fixed term early without
    an excuse (`excused = false`, see `earlyExitExcused`) may be liable for up to the rent of
    the unexpired term (RTB guidance). This is an upper bound on exposure, not an assessed
    amount. Excused exits and periodic tenancies carry none once the notice expires. -/
def residualLiability (k : TenancyKind) (monthlyRent : Nat) (excused : Bool) : Nat :=
  match k with
  | TenancyKind.fixedTerm remaining => if excused then 0 else remaining * monthlyRent
  | TenancyKind.periodic => 0

/-- Same notice period (56 days at 30 months' duration, Table 2: 2 to under 4 years),
    different exposure: 6 months left on a fixed term at EUR 1,500 per month is up to 9,000
    euro of residual rent unless excused; a periodic tenancy has none. -/
theorem fixed_vs_periodic_same_notice_different_liability :
    tenantNoticeFor (TenancyKind.fixedTerm 6) 30 = 56 ∧
    tenantNoticeFor TenancyKind.periodic 30 = 56 ∧
    residualLiability (TenancyKind.fixedTerm 6) 1500 false = 9000 ∧
    residualLiability (TenancyKind.fixedTerm 6) 1500 true = 0 ∧
    residualLiability TenancyKind.periodic 1500 false = 0 := by
  decide

/-- s. 66(2C): in student-specific accommodation the tenant's notice is 28 days (or longer at
    the tenant's choice), i.e. a flat 28-day minimum regardless of duration. -/
def tenantNoticeSSA (_durationMonths : Nat) : Nat := 28

/-- s. 66(2B): the landlord's notice in student-specific accommodation is at least 28 days. -/
def landlordNoticeSSAmin : Nat := 28

/-- The SSA tenant notice never exceeds the Table 2 notice: it equals the under-6-months
    minimum of 28 days and is below the longer Table 2 periods. -/
theorem ssa_tenant_notice_le_table (m : Nat) :
    tenantNoticeSSA m ≤ tenantNotice m := by
  unfold tenantNoticeSSA tenantNotice monthsPerYear
  (try split) <;> (try split) <;> (try split) <;> (try split) <;> (try split) <;> omega

/-- The SSA discount is biggest at 8 years and beyond: Table 2 says 112 days, SSA says 28. -/
theorem ssa_discount_cliff_at_8_years :
    tenantNoticeSSA 96 = 28 ∧ tenantNotice 96 = 112 ∧ tenantNoticeSSA 96 < tenantNotice 96 := by
  decide

/-- Tenant notice where the landlord is in unremedied breach of their obligations: 28 days
    (s. 68), after giving the landlord a reasonable time to remedy (RTB guidance suggests
    usually 14 days; that figure is not in the statute and is not modelled). -/
def tenantNoticeLandlordBreach : Nat := 28

/-- Tenant notice where the landlord's behaviour poses imminent danger of death or serious
    injury, or to the fabric of the dwelling: 7 days (s. 68; RTB guidance). -/
def tenantNoticeSeriousRisk : Nat := 7

/-- The shorter cause-based tenant notices never exceed the Table 2 minimum. -/
theorem short_notices_never_exceed_table (m : Nat) :
    tenantNoticeSeriousRisk ≤ tenantNotice m ∧ tenantNoticeLandlordBreach ≤ tenantNotice m := by
  unfold tenantNoticeSeriousRisk tenantNoticeLandlordBreach tenantNotice monthsPerYear
  refine ⟨?_, ?_⟩
  · (try split) <;> (try split) <;> (try split) <;> (try split) <;> (try split) <;> omega
  · (try split) <;> (try split) <;> (try split) <;> (try split) <;> (try split) <;> omega

/-- Exceptions that let a tenant end a fixed-term tenancy early without penalty (RTB): a break
    clause in the lease, mutual agreement, unremedied landlord breach, imminent danger to
    life or fabric, or refusal of consent to assign or sublet. -/
def earlyExitExcused (breakClause landlordAgrees landlordBreach seriousRisk subletRefused : Bool) : Bool :=
  breakClause || landlordAgrees || landlordBreach || seriousRisk || subletRefused

theorem early_exit_excused_rules :
    earlyExitExcused true false false false false = true ∧
    earlyExitExcused false true false false false = true ∧
    earlyExitExcused false false false false true = true ∧
    earlyExitExcused false false false false false = false := by
  decide

end IeLaw.Statutes.Housing.TenantTermination
