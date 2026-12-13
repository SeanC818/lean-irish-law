/-!
# IeLaw.Statutes.Housing.DepositCap

Limits on payments to secure a tenancy under **s. 19B of the Residential Tenancies Act 2004
(No. 27 of 2004)**, inserted 9 July 2021 by the **Residential Tenancies (No. 2) Act 2021
(No. 17 of 2021), s. 7** (commenced on enactment), and substituted 19 July 2024 by the
Residential Tenancies (Amendment) Act 2024 (22/2024), s. 2 (LRC Revised Act up to date as of
13 October 2026:
`https://revisedacts.lawreform.ie/eli/2004/act/27/section/19B/revised/en/html`;
eISB enacted text of the 2021 Act: `https://www.irishstatutebook.ie/eli/2021/act/17/enacted/en/print.html`;
RTB guidance on deposits: `https://rtb.ie/renting/`).

- **s. 19B(1)**: payment shall not be sought, and a person shall not be required, for the purpose
  of securing a tenancy, to make any payment other than (a) an advance payment of rent no greater
  than one month's rent, and (b) a deposit no greater than one month's rent.
- **s. 19B(2)**: the tenancy agreement may not provide for advance rent during the tenancy
  exceeding one month's rent.
- **s. 19B(3), (3A)**: a tenant of student-specific accommodation (s. 3(1A)) may, with the
  landlord's agreement, pay more than one month's rent in advance where rent and tuition fees are
  payable to a single relevant provider. The cap is lifted for that case; it is not a duty.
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

/-- s. 19B(3) and (3A): the advance-rent cap is lifted only for student-specific accommodation
    where rent and tuition fees go to a single relevant provider, and only with the landlord's
    agreement. Modelled as: advance rent is allowed if it is within one month, OR the SSA
    exception applies. -/
@[reducible]
def advanceAllowed (advance monthRent : Nat) (isSSA singleRelevantProvider : Bool) : Prop :=
  advanceOk advance monthRent ∨ (isSSA = true ∧ singleRelevantProvider = true)

/-- The SSA exception really lifts the cap: three months' rent in advance is allowed in SSA
    with a single provider, though it exceeds the ordinary cap. -/
theorem ssa_exception_lifts_advance_cap :
    advanceAllowed 300000 100000 true true ∧ ¬ advanceOk 300000 100000 := by
  decide

/-- Outside SSA (or without a single relevant provider) the cap always binds:
    `advanceAllowed` then reduces to the one-month cap. -/
theorem non_ssa_advance_cap_binds (advance monthRent : Nat)
    (h : advanceAllowed advance monthRent false false) :
    advanceOk advance monthRent := by
  unfold advanceAllowed at h
  cases h with
  | inl h => exact h
  | inr h => exact absurd h.1 (by decide)

/-- s. 19B(5): the caps apply only to tenancies created on or after 9 August 2021 (one month
    after the passing of the Residential Tenancies (No. 2) Act 2021 on 9 July 2021). -/
@[reducible]
def s19BApplies (tenancyCreatedOnOrAfter9Aug2021 : Bool) : Prop :=
  tenancyCreatedOnOrAfter9Aug2021 = true

theorem s19b_applicability_gate :
    s19BApplies true ∧ ¬ s19BApplies false := by
  decide

end IeLaw.Statutes.Housing.DepositCap
