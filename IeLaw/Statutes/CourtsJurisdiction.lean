import IeLaw.Constitution.CourtsAndEU
import IeLaw.Constitution.Courts

/-!
# Monetary jurisdiction in ordinary civil claims

This model selects the lowest court within whose ordinary monetary limit a claim
falls. It assumes the claim is of a kind the lower courts may hear and leaves
territorial rules, consent, remittal, and transfer to the applicable provisions.
The High Court retains full original jurisdiction under Article 34.3.1°.
https://www.irishstatutebook.ie/eli/cons/en/html
https://courts.ie/organisation-information/what-happens-in-the-high-court
-/

namespace IeLaw.Statutes.CourtsJurisdiction

inductive CivilClaimKind where
  | otherCivil
  | personalInjury
  deriving DecidableEq, Repr

inductive CivilCourt where
  | district
  | circuit
  | high
  deriving DecidableEq, Repr

/-- The ordinary District Court ceiling is €15,000 for both kinds of claim.
    Courts and Civil Law (Miscellaneous Provisions) Act 2013, ss. 15 and 17(a).
    https://www.irishstatutebook.ie/eli/2013/act/32/section/15/enacted/en/html
    https://www.irishstatutebook.ie/eli/2013/act/32/section/17/enacted/en/html -/
def districtLimitCents : Nat := 15_000 * 100

/-- The ordinary Circuit Court ceiling is €60,000 for personal injuries and
    €75,000 for other ordinary civil claims under the model.
    Courts and Civil Law (Miscellaneous Provisions) Act 2013, ss. 14 and 17(b)(iv).
    https://www.irishstatutebook.ie/eli/2013/act/32/section/14/enacted/en/html
    https://www.irishstatutebook.ie/eli/2013/act/32/section/17/enacted/en/html -/
def circuitLimitCents : CivilClaimKind → Nat
  | .otherCivil => 75_000 * 100
  | .personalInjury => 60_000 * 100

/-- Select the lowest court whose ordinary monetary limit covers the claim.
    Amounts are in euro cents, so the first cent above a ceiling routes higher. -/
def selectCourt (kind : CivilClaimKind) (amountCents : Nat) : CivilCourt :=
  if amountCents ≤ districtLimitCents then .district
  else if amountCents ≤ circuitLimitCents kind then .circuit
  else .high

/-- The disjoint monetary bands for selecting a court of first instance. -/
def InFirstInstanceBand (kind : CivilClaimKind) (amountCents : Nat) : CivilCourt → Prop
  | .district => amountCents ≤ districtLimitCents
  | .circuit => districtLimitCents < amountCents ∧ amountCents ≤ circuitLimitCents kind
  | .high => circuitLimitCents kind < amountCents

/-- The Circuit Court's ceiling is above the District Court's for either kind. -/
theorem district_limit_lt_circuit_limit (kind : CivilClaimKind) :
    districtLimitCents < circuitLimitCents kind := by
  cases kind <;> decide

/-- The selector returns a court exactly when the amount lies in its band. -/
theorem select_court_iff_in_first_instance_band (kind : CivilClaimKind) (amountCents : Nat)
    (court : CivilCourt) :
    selectCourt kind amountCents = court ↔ InFirstInstanceBand kind amountCents court := by
  have hLimits := district_limit_lt_circuit_limit kind
  cases court <;> unfold selectCourt InFirstInstanceBand <;> split
  all_goals try split
  all_goals simp_all <;> omega

/-- Each amount lies in exactly one first-instance selection band. -/
theorem unique_first_instance_selection (kind : CivilClaimKind) (amountCents : Nat) :
    ∃ court, InFirstInstanceBand kind amountCents court ∧
      ∀ other, InFirstInstanceBand kind amountCents other → other = court := by
  refine ⟨selectCourt kind amountCents, ?_, ?_⟩
  · exact (select_court_iff_in_first_instance_band kind amountCents _).mp rfl
  · intro other h
    exact ((select_court_iff_in_first_instance_band kind amountCents other).mpr h).symm

/-- From one cent above the personal injuries ceiling through the ordinary civil
    ceiling, personal injury claims route to the High Court and other claims route
    to the Circuit Court. -/
theorem different_routes_between_circuit_limits (amountCents : Nat)
    (hInjury : circuitLimitCents .personalInjury < amountCents)
    (hOther : amountCents ≤ circuitLimitCents .otherCivil) :
    selectCourt .personalInjury amountCents = .high ∧
    selectCourt .otherCivil amountCents = .circuit := by
  constructor
  · exact (select_court_iff_in_first_instance_band _ _ _).mpr hInjury
  · exact (select_court_iff_in_first_instance_band _ _ _).mpr
      ⟨Nat.lt_trans (district_limit_lt_circuit_limit .personalInjury) hInjury, hOther⟩

/-- Map statutory civil court selection to the constitutional court hierarchy
    in `IeLaw.Constitution.IrishCourt`. -/
def CivilCourt.toIrishCourt : CivilCourt → IeLaw.Constitution.IrishCourt
  | .district => .districtCourt
  | .circuit  => .circuitCourt
  | .high     => .highCourt

/-- Link to Article 34.3.2° (`IeLaw.Constitution.mayDecideConstitutionalValidity`):
    any ordinary civil claim within the Circuit Court ceiling is routed to a lower
    court that cannot decide the constitutional validity of a law, while claims
    above the ceiling route to the High Court, which can. -/
theorem statutory_court_constitutional_validity_boundary
    (kind : CivilClaimKind) (amountCents : Nat) :
    IeLaw.Constitution.mayDecideConstitutionalValidity
      (selectCourt kind amountCents).toIrishCourt =
      decide (circuitLimitCents kind < amountCents) := by
  have hLimits := district_limit_lt_circuit_limit kind
  unfold selectCourt
  split
  · have hLe : ¬ circuitLimitCents kind < amountCents := by omega
    simp [CivilCourt.toIrishCourt, IeLaw.Constitution.mayDecideConstitutionalValidity, hLe]
  · split
    · have hLe : ¬ circuitLimitCents kind < amountCents := by omega
      simp [CivilCourt.toIrishCourt, IeLaw.Constitution.mayDecideConstitutionalValidity, hLe]
    · have hGt : circuitLimitCents kind < amountCents := by omega
      simp [CivilCourt.toIrishCourt, IeLaw.Constitution.mayDecideConstitutionalValidity, hGt]

/-- Link to Article 36.iii (`IeLaw.Constitution.Courts.art36Matters`):
    the distribution of jurisdiction between courts is one of the matters Article 36
    commits to regulation by law. -/
theorem jurisdiction_distribution_regulated_under_art36 :
    IeLaw.Constitution.Courts.CourtMatter.distributionOfJurisdiction ∈
      IeLaw.Constitution.Courts.art36Matters := by
  decide

end IeLaw.Statutes.CourtsJurisdiction
