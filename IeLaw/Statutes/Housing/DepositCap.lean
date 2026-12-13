/-!
# IeLaw.Statutes.Housing.DepositCap

Limits on payments to secure a tenancy under **s. 19B of the Residential Tenancies Act 2004
(No. 27 of 2004)**, inserted 9 July 2021 by the **Residential Tenancies (No. 2) Act 2021
(No. 17 of 2021), s. 7** (commenced on enactment), and amended in part on 19 July 2024 by the
Residential Tenancies (Amendment) Act 2024 (22/2024), s. 2, S.I. No. 358 of 2024 (LRC Revised
Act, consolidation updated to 25 September 2026 and stated up to date as of 7 December 2026:
`https://revisedacts.lawreform.ie/eli/2004/act/27/section/19B/revised/en/html`;
eISB enacted text of the 2021 Act: `https://www.irishstatutebook.ie/eli/2021/act/17/enacted/en/print.html`;
2024 Act s. 2: `https://www.irishstatutebook.ie/eli/2024/act/22/section/2/enacted/en/html`;
RTB guidance on deposits: `https://rtb.ie/renting/`).

- **s. 19B(1)**: payment shall not be sought, and a person shall not be required, for the purpose
  of securing a tenancy, to make any payment other than (a) an advance payment of rent no greater
  than one month's rent, and (b) a deposit no greater than one month's rent.
- **s. 19B(2)**: the tenancy agreement may not provide for advance rent during the tenancy
  exceeding one month's rent.
- **s. 19B(3)**: a tenant of student-specific accommodation (s. 3(1A)) may, if he or she so
  wishes and with the landlord's agreement, pay more than one month's rent in advance. Both the
  tenant's choice and the landlord's agreement are needed; it is never a duty.
- **s. 19B(3A)** (inserted by the 2024 Act): the excess advance is further limited to tenants
  liable to pay both tuition fees and rent to a single relevant provider. Under 2024 Act
  s. 2(2) this applies only to a tenancy created after the commencement date (19 July 2024) or
  a dwelling held out as available after that date; earlier tenancies keep the s. 19B(3) test
  alone.
- **s. 19B(4)**: the section does not stop a landlord requiring payment of outstanding legal
  obligations. The model covers ordinary securing payments only and has no test for other fees
  or such obligations.
- **s. 19B(5)**: the section applies to a tenancy created not earlier than one month after the
  passing of the 2021 Act, i.e. tenancies created on or after 9 August 2021.

Note: the commissioning brief attributed these caps to the "Residential Tenancies
(Amendment) Act 2021"; the enacted text and the LRC annotations attribute s. 19B to the
Residential Tenancies (No. 2) Act 2021 (17/2021), s. 7. This module follows the statute book.

Amounts are modelled as `Nat` euro cent.
-/

namespace IeLaw.Statutes.Housing.DepositCap

/-- s. 19B(1)(b): a deposit may be no greater than one month's rent. -/
@[reducible]
def depositOk (deposit monthRent : Nat) : Prop :=
  deposit ≤ monthRent

/-- s. 19B(1)(a) and (2): advance rent, whether at securing or during the tenancy, may not exceed
    one month's rent. -/
@[reducible]
def advanceOk (advance monthRent : Nat) : Prop :=
  advance ≤ monthRent

/-- s. 19B(1): the only payments that may be required to secure a tenancy. -/
@[reducible]
def securingPaymentsOk (deposit advance monthRent : Nat) : Prop :=
  depositOk deposit monthRent ∧ advanceOk advance monthRent

/-- Because each of deposit and advance rent is capped at one month's rent, the total that may
    be required up front is at most two months' rent. -/
theorem upfront_total_at_most_two_months (deposit advance monthRent : Nat)
    (h : securingPaymentsOk deposit advance monthRent) :
    deposit + advance ≤ 2 * monthRent := by
  unfold securingPaymentsOk depositOk advanceOk at h
  omega

/-- The deposit cap is a hard boundary: exactly one month's rent is allowed, one cent more is
    not (s. 19B(1)(b)). -/
theorem deposit_cap_boundary :
    depositOk 100000 100000 ∧ ¬ depositOk 100001 100000 := by
  decide

theorem advance_cap_boundary :
    advanceOk 100000 100000 ∧ ¬ advanceOk 100001 100000 := by
  decide

/-- s. 19B(3) and (3A): when an advance above one month is allowed. The tenant must be in
    student-specific accommodation, choose to pay it, and have the landlord's agreement. Under
    the 2024 regime (`post2024Regime`: tenancy created, or dwelling held out, after 19 July
    2024) the tenant must also be liable to pay tuition fees and rent to a single relevant
    provider. -/
def ssaExcessAdvanceAllowed (isSSA tenantChooses landlordAgrees post2024Regime
    singleRelevantProvider : Bool) : Bool :=
  isSSA && tenantChooses && landlordAgrees && (!post2024Regime || singleRelevantProvider)

/-- Advance rent is allowed if it is within one month, OR the s. 19B(3) exception applies. -/
@[reducible]
def advanceAllowed (advance monthRent : Nat)
    (isSSA tenantChooses landlordAgrees post2024Regime singleRelevantProvider : Bool) : Prop :=
  advanceOk advance monthRent ∨
    ssaExcessAdvanceAllowed isSSA tenantChooses landlordAgrees post2024Regime
      singleRelevantProvider = true

/-- The SSA exception really lifts the cap: three months' rent in advance is allowed in SSA
    where the tenant chooses it, the landlord agrees and (post-2024) a single provider bills
    both, though it exceeds the ordinary cap. -/
theorem ssa_exception_lifts_advance_cap :
    advanceAllowed 300000 100000 true true true true true ∧ ¬ advanceOk 300000 100000 := by
  decide

/-- The excess advance needs both the tenant's choice and the landlord's agreement: being SSA
    with a single provider is not enough. -/
theorem excess_advance_needs_consent :
    ¬ advanceAllowed 300000 100000 true false true true true ∧
    ¬ advanceAllowed 300000 100000 true true false true true := by
  decide

/-- The single-provider test binds only under the 2024 regime: a 2022 SSA tenancy with consent
    and separate providers may still take the excess advance; a 2025 one may not. -/
theorem single_provider_only_under_2024_regime :
    advanceAllowed 300000 100000 true true true false false ∧
    ¬ advanceAllowed 300000 100000 true true true true false := by
  decide

/-- Outside SSA the cap always binds: `advanceAllowed` then reduces to the one-month cap. -/
theorem non_ssa_advance_cap_binds (advance monthRent : Nat)
    (chooses agrees post2024 single : Bool)
    (h : advanceAllowed advance monthRent false chooses agrees post2024 single) :
    advanceOk advance monthRent := by
  unfold advanceAllowed at h
  cases h with
  | inl h => exact h
  | inr h => simp [ssaExcessAdvanceAllowed] at h

/-- s. 19B(5): the caps apply only to tenancies created on or after 9 August 2021 (one month
    after the passing of the Residential Tenancies (No. 2) Act 2021 on 9 July 2021). -/
@[reducible]
def s19BApplies (tenancyCreatedOnOrAfter9Aug2021 : Bool) : Prop :=
  tenancyCreatedOnOrAfter9Aug2021 = true

theorem s19b_applicability_gate :
    s19BApplies true ∧ ¬ s19BApplies false := by
  decide

end IeLaw.Statutes.Housing.DepositCap
