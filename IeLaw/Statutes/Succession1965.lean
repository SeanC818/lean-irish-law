import IeLaw.Constitution.Rights

/-!
# IeLaw.Statutes.Succession1965

Intestacy distribution (Part VI) and surviving spouse or civil partner legal right share and
election (Part IX) under the Succession Act 1965 (No. 27 of 1965), as amended by the Civil
Partnership and Certain Rights and Obligations of Cohabitants Act 2010 and the Children and
Family Relationships Act 2015.

Primary source (checked 13 December 2026):
- Law Reform Commission Revised Acts, Succession Act 1965:
  https://revisedacts.lawreform.ie/eli/1965/act/27/revised/en/html
- Irish Statute Book, Succession Act 1965 (as enacted):
  https://www.irishstatutebook.ie/eli/1965/act/27/enacted/en/html

## Scope and modelling notes
- Shares of the net distributable estate (after funeral, testamentary and administration
  expenses, debts and liabilities) are represented in exact sixths (`0` to `6`), since every
  statutory fraction in ss. 67, 67A, 68, 69, 70, 73, 111 and 111A is in `{0, 1/3, 1/2, 2/3, 1}`.
- Part VI intestacy (ss. 67, 67A, 67B, 68, 69, 70, 73):
  - Surviving spouse or civil partner and no issue: whole estate (6/6) to spouse/civil partner.
  - Surviving spouse or civil partner and issue: 2/3 (4/6) to spouse/civil partner, 1/3 (2/6)
    to issue (distributed per s. 67B). Note: under s. 67A(3), a child may apply to court for
    provision where there is a surviving civil partner if the court considers it unjust not to
    make an order; that judicial discretion is outside the fixed statutory share calculation.
  - No spouse/civil partner, surviving issue: whole estate to issue (s. 67B).
  - No spouse/civil partner or issue, surviving parent(s): whole estate to parents in equal
    shares, or all to the sole surviving parent (s. 68).
  - None of the above, surviving siblings or children of predeceased siblings: whole estate
    to them per s. 69.
  - None of the above, surviving next-of-kin: whole estate equally among nearest next-of-kin
    ascertained under ss. 70 and 71.
  - No next-of-kin: the State takes as ultimate intestate successor (s. 73).
- Part IX legal right share (ss. 111 and 111A):
  - Testator leaves spouse or civil partner and no children: legal right to 1/2 (3/6) of estate.
  - Testator leaves spouse or civil partner and children: legal right to 1/3 (2/6) of estate.
  - Unworthiness to succeed (s. 120), renunciation (s. 113) and s. 117 child applications are
    outside the model.
- Election (s. 115):
  - Where a testator dies wholly testate leaving a devise or bequest to a spouse or civil
    partner, the survivor may elect to take either the gift under the will or the legal right
    share. In default of election, the survivor takes under the will and forfeits the legal
    right share (s. 115(1)(b)).
  - Time limit (s. 115(4)): the right of election is not exercisable after the expiration of
    6 months from receipt of written notification from the personal representatives, or 1 year
    (12 months) from the first taking out of representation, whichever is the later.
-/

namespace IeLaw.Statutes.Succession1965

open IeLaw.Constitution.Rights

/-! ### Part VI: Intestacy shares -/

/-- Whether the deceased left a surviving spouse or registered civil partner. -/
inductive PartnerStatus where
  | none
  | spouse
  | civilPartner
  deriving DecidableEq, Repr

/-- Surviving relatives relevant to the Part VI intestacy waterfall (ss. 67 to 73). -/
structure IntestacyProfile where
  partner : PartnerStatus
  hasIssue : Bool
  survivingParents : Nat
  hasSiblingsOrChildrenOfSiblings : Bool
  hasNextOfKin : Bool
  deriving DecidableEq, Repr

/-- Statutory recipient classes in Part VI. -/
inductive IntestacyRecipient where
  | partner
  | issue
  | parents
  | siblingsAndIssue
  | nextOfKin
  | stateUltimate
  deriving DecidableEq, Repr

/-- Share of the net intestate estate in exact sixths (0 to 6) for each recipient class. -/
def intestacyShareSixths (p : IntestacyProfile) (r : IntestacyRecipient) : Nat :=
  match p.partner with
  | .spouse | .civilPartner =>
    if p.hasIssue then
      match r with
      | .partner => 4
      | .issue => 2
      | _ => 0
    else
      match r with
      | .partner => 6
      | _ => 0
  | .none =>
    if p.hasIssue then
      match r with
      | .issue => 6
      | _ => 0
    else if 0 < p.survivingParents then
      match r with
      | .parents => 6
      | _ => 0
    else if p.hasSiblingsOrChildrenOfSiblings then
      match r with
      | .siblingsAndIssue => 6
      | _ => 0
    else if p.hasNextOfKin then
      match r with
      | .nextOfKin => 6
      | _ => 0
    else
      match r with
      | .stateUltimate => 6
      | _ => 0

/-- Total intestacy shares across all six statutory recipient classes. -/
def totalIntestacySharesSixths (p : IntestacyProfile) : Nat :=
  intestacyShareSixths p .partner +
  intestacyShareSixths p .issue +
  intestacyShareSixths p .parents +
  intestacyShareSixths p .siblingsAndIssue +
  intestacyShareSixths p .nextOfKin +
  intestacyShareSixths p .stateUltimate

/-- Conservation of the intestate estate: for every family configuration, the Part VI waterfall
    allocates exactly 6/6 (100%) of the net estate. -/
theorem intestacy_shares_sum_to_whole (p : IntestacyProfile) :
    totalIntestacySharesSixths p = 6 := by
  unfold totalIntestacySharesSixths intestacyShareSixths
  cases p with
  | mk partner hasIssue parents sibs nok =>
    cases partner <;> cases hasIssue <;> cases sibs <;> cases nok <;>
      by_cases hp : 0 < parents <;> simp [hp]

/-- Sections 67 and 67A give identical fixed statutory intestacy fractions to a surviving spouse
    and a surviving civil partner (subject to s. 67A(3) judicial discretion for children). -/
theorem intestacy_spouse_civil_partner_equal (p : IntestacyProfile) (r : IntestacyRecipient) :
    intestacyShareSixths { p with partner := .spouse } r =
      intestacyShareSixths { p with partner := .civilPartner } r := by
  unfold intestacyShareSixths
  rfl

/-- Section 68: parents take nothing on intestacy if a spouse, civil partner or issue survives. -/
theorem parents_excluded_if_partner_or_issue (p : IntestacyProfile)
    (h : p.partner ≠ .none ∨ p.hasIssue = true) :
    intestacyShareSixths p .parents = 0 := by
  unfold intestacyShareSixths
  cases p with
  | mk partner hasIssue parents sibs nok =>
    cases partner <;> cases hasIssue <;> simp at h ⊢

/-! ### Part IX: Legal right share (ss. 111, 111A) and election (s. 115) -/

/-- Legal right share of a surviving spouse (s. 111) or civil partner (s. 111A) in exact sixths:
    3/6 (one-half) if no children, 2/6 (one-third) if children, 0 if no partner. -/
def legalRightShareSixths (partner : PartnerStatus) (hasChildren : Bool) : Nat :=
  match partner with
  | .none => 0
  | .spouse | .civilPartner => if hasChildren then 2 else 3

/-- Under ss. 67/67A and ss. 111/111A, whenever `hasChildren = hasIssue`, a surviving spouse or
    civil partner's intestacy share is exactly double their testate legal right share
    (1 vs 1/2 without children; 2/3 vs 1/3 with children). -/
theorem intestacy_double_legal_right (p : IntestacyProfile) (hasChildren : Bool)
    (hMatch : p.hasIssue = hasChildren) :
    intestacyShareSixths p .partner = 2 * legalRightShareSixths p.partner hasChildren := by
  unfold intestacyShareSixths legalRightShareSixths
  cases p with
  | mk partner hasIssue parents sibs nok =>
    cases partner <;> cases hasIssue <;> cases hasChildren <;> simp at hMatch ⊢

/-- The remaining fraction (in sixths) of the net estate freely bequeathable by the testator
    after satisfying any legal right share under s. 111 or s. 111A. -/
def freelyBequeathableSixths (partner : PartnerStatus) (hasChildren : Bool) : Nat :=
  6 - legalRightShareSixths partner hasChildren

/-- Even at the maximum legal right share (1/2 where there are no children), the testator retains
    the right to bequeath at least half (3/6) of the net estate. -/
theorem legal_right_leaves_at_least_half_free (partner : PartnerStatus) (hasChildren : Bool) :
    3 ≤ freelyBequeathableSixths partner hasChildren := by
  unfold freelyBequeathableSixths legalRightShareSixths
  cases partner <;> cases hasChildren <;> decide

/-- Election choice under s. 115(1) where a wholly testate will leaves a gift to the survivor. -/
inductive ElectionChoice where
  | takeWill
  | takeLegalRight
  | noElection
  deriving DecidableEq, Repr

/-- Section 115(4) time limit check, measured in whole months from the first taking out of
    representation (grant of probate or letters of administration).
    If personal representatives have not yet given written notice (`none`), the 6-month post-notice
    period has not expired, so the right of election remains open.
    If written notice was received at month `m` from grant (`some m`), the deadline is
    `max 12 (m + 6)` months from the grant. -/
def s115ElectionTimely (monthsFromGrant : Nat) (noticeReceivedMonth : Option Nat) : Bool :=
  match noticeReceivedMonth with
  | none => true
  | some m => decide (monthsFromGrant ≤ max 12 (m + 6))

/-- Euro-cent value of the legal right share for a net estate of `netEstateCents` (integer floor). -/
def legalRightValueCents (partner : PartnerStatus) (hasChildren : Bool)
    (netEstateCents : Nat) : Nat :=
  (netEstateCents * legalRightShareSixths partner hasChildren) / 6

/-- Value taken by the surviving spouse or civil partner under s. 115(1) given their election
    and whether it was exercised within the s. 115(4) time limit.
    In default of election (or if out of time), the survivor takes under the will and forfeits
    the legal right share. -/
def s115EffectiveBenefitCents (partner : PartnerStatus) (hasChildren : Bool)
    (netEstateCents willGiftCents : Nat)
    (choice : ElectionChoice) (monthsFromGrant : Nat) (noticeReceivedMonth : Option Nat) : Nat :=
  match choice with
  | .takeLegalRight =>
    if s115ElectionTimely monthsFromGrant noticeReceivedMonth then
      legalRightValueCents partner hasChildren netEstateCents
    else
      willGiftCents
  | .takeWill | .noElection => willGiftCents

/-- Section 115(1)(b): in default of election, the survivor takes only the gift under the will,
    even if it is smaller than their legal right share. -/
theorem s115_default_takes_will_only (partner : PartnerStatus) (hasChildren : Bool)
    (netEstateCents willGiftCents monthsFromGrant : Nat) (notice : Option Nat) :
    s115EffectiveBenefitCents partner hasChildren netEstateCents willGiftCents
      .noElection monthsFromGrant notice = willGiftCents := rfl

/-- Section 115(4): even if personal representatives serve written notice immediately on the day
    of the grant (month 0), the survivor still has the full 12 months (1 year) from the grant
    to elect. -/
theorem s115_immediate_notice_keeps_one_year_window (monthsFromGrant : Nat)
    (h : monthsFromGrant ≤ 12) :
    s115ElectionTimely monthsFromGrant (some 0) = true := by
  unfold s115ElectionTimely
  simp [Nat.max_eq_left, h]

/-- Section 115(4): if personal representatives delay written notice until month 9 after the
    grant, the election window extends to month 15 (6 months after notice), past the 1-year mark. -/
theorem s115_late_notice_extends_past_one_year :
    s115ElectionTimely 15 (some 9) = true ∧ s115ElectionTimely 16 (some 9) = false := by
  decide

/-- Worked example: €600,000 net estate, surviving spouse and children, will leaves €50,000 to
    spouse. Timely election under s. 115 yields €200,000 (1/3); default or late election yields
    only €50,000. -/
theorem s115_worked_example_600k :
    s115EffectiveBenefitCents .spouse true 60_000_000 5_000_000 .takeLegalRight 10 (some 2) =
      20_000_000 ∧
    s115EffectiveBenefitCents .spouse true 60_000_000 5_000_000 .noElection 10 (some 2) =
      5_000_000 ∧
    s115EffectiveBenefitCents .spouse true 60_000_000 5_000_000 .takeLegalRight 13 (some 2) =
      5_000_000 := by
  decide

/-! ### Constitutional link (Article 43: Private Property) -/

/-- Article 43: because the legal right share never exceeds one-half of the net estate
    (`legal_right_leaves_at_least_half_free`), Part IX of the Succession Act 1965 delimits
    testamentary freedom without abolishing private ownership or the general right to bequeath
    and inherit. Under Art. 43.2.2°, its constitutional validity reduces to whether that
    delimitation reconciles with the exigencies of the common good. -/
theorem succession_act_art43_delimitation (reconcilesWithCommonGood : Prop) :
    art43Valid {
      abolishesPrivateOwnership := false
      abolishesGeneralRightToTransferBequeathInherit := false
      delimitsExercise := true
      reconcilesWithCommonGood := reconcilesWithCommonGood
    } ↔ reconcilesWithCommonGood :=
  art43_delimitation_valid_iff_common_good reconcilesWithCommonGood

end IeLaw.Statutes.Succession1965
