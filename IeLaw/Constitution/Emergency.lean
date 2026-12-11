import IeLaw.Constitution.Legislation

/-!
# IeLaw.Constitution.Emergency

Versioned formalization of:
- **Article 28.3.3°** (Time of war / armed rebellion emergency shield, including the **1939 First
  Amendment** insertion of the non-participant armed-conflict two-House resolution route and the
  **1941 Second Amendment** post-termination continuation rule until both Houses resolve the
  emergency has ceased — strictly gated on a prior qualifying war, rebellion, or armed conflict).
- **Article 15.5.1°** (Retroactive criminal offences — NOT carved out of Art. 28.3.3°).
- **Article 15.5.2°** (Death penalty prohibition — carved out by the **21st Amendment, 2001**).
- **Versioned Article 34.3.3°** (2nd Amendment, 1941 — inserted the Art. 26 jurisdictional bar).
-/

namespace IeLaw.Constitution

inductive ConstVersion where
  | v1937       -- Original enacted Constitution (29 Dec 1937)
  | v1939_1st   -- After 1st Amendment (2 Sep 1939): added non-participant armed conflict route
  | v1941_2nd   -- After 2nd Amendment (30 May 1941): Art. 34.3.3° bar & post-hostilities continuation
  | v2001_21st  -- After 21st Amendment (27 Mar 2002): Art. 15.5.2° death penalty ban carved out
  | vCurrent    -- Current consolidated text (through 38th Amendment)
  deriving DecidableEq, Repr

inductive ChallengeGround where
  | art15_5_1_retroactiveOffence
  | art15_5_2_deathPenalty
  | art40_personalRights
  | otherArticle (n : Nat)
  deriving DecidableEq, Repr

structure EmergencyState where
  version                    : ConstVersion
  stateIsParticipantInWar    : Bool
  armedRebellion             : Bool
  actualArmedConflictAbroad  : Bool -- Non-participant armed conflict (1st Amendment 1939)
  dailEmergencyResolution    : Bool
  seanadEmergencyResolution  : Bool
  hadPriorQualifyingConflict : Bool := false -- Prior war, rebellion, or two-House armed conflict
  housesResolvedCeased       : Bool := false -- 2nd Amendment (1941): both Houses resolved emergency ceased
  expressedForPublicSafety   : Bool := true  -- Art. 28.3.3°: law must be expressed to be for public safety
  deriving DecidableEq, Repr

/-- Whether the constitutional Art. 28.3.3° emergency shield is active for a given version.
    - 1937: only active direct war participation or armed rebellion.
    - 1939 (1st Amendment): adds active non-participant armed conflict + both Houses' resolutions.
    - Post-1941 (2nd Amendment): adds post-termination continuation strictly when a *prior*
      qualifying war, armed rebellion, or resolved non-participant conflict occurred and both
      Houses have not yet resolved that the emergency has ceased. -/
def EmergencyState.shieldActive (e : EmergencyState) : Bool :=
  let directNow := e.stateIsParticipantInWar || e.armedRebellion
  let nonPartNow := e.actualArmedConflictAbroad && e.dailEmergencyResolution && e.seanadEmergencyResolution
  let post1941Continuation := e.hadPriorQualifyingConflict && !e.housesResolvedCeased
  e.expressedForPublicSafety &&
  (match e.version with
   | .v1937      => directNow
   | .v1939_1st  => directNow || nonPartNow
   | _           => directNow || nonPartNow || post1941Continuation)

/-- Whether a constitutional challenge ground remains available against a law during an
    `EmergencyState` (uses `e.version` directly so version and state can never disagree). -/
def groundSurvivesEmergency (e : EmergencyState) (g : ChallengeGround) : Bool :=
  if !e.shieldActive then
    true
  else
    match e.version, g with
    | .v2001_21st, .art15_5_2_deathPenalty => true
    | .vCurrent,   .art15_5_2_deathPenalty => true
    | _,           _                       => false

/-- Two-House resolutions alone, with NO active or prior war/rebellion/armed conflict,
    can NEVER activate the Article 28.3.3° emergency shield. -/
theorem resolutions_alone_without_conflict_cannot_activate_shield :
    EmergencyState.shieldActive ⟨.vCurrent, false, false, false, true, true, false, false, true⟩ = false := by
  decide

/-- Non-participant armed conflict (without direct war, rebellion, or prior-conflict continuation)
    cannot activate the emergency shield without public-safety recital, actual conflict, AND
    resolutions of BOTH Houses. -/
theorem non_participant_emergency_requires_both_houses (e : EmergencyState)
    (hPost : e.version = .vCurrent)
    (hNoDirect : e.stateIsParticipantInWar = false)
    (hNoReb : e.armedRebellion = false)
    (hNoPrior : e.hadPriorQualifyingConflict = false)
    (hActive : e.shieldActive = true) :
    e.expressedForPublicSafety = true ∧
    e.actualArmedConflictAbroad = true ∧
    e.dailEmergencyResolution = true ∧
    e.seanadEmergencyResolution = true := by
  unfold EmergencyState.shieldActive at hActive
  rw [hNoDirect, hNoReb, hNoPrior, hPost] at hActive
  simp only [Bool.false_or, Bool.or_false, Bool.false_and, Bool.and_eq_true] at hActive
  exact ⟨hActive.1, hActive.2.1.1, hActive.2.1.2, hActive.2.2⟩

/-- Post-21st Amendment (2001/current): the death penalty ban (Art. 15.5.2°) ALWAYS survives
    even when the Art. 28.3.3° emergency shield is active. -/
theorem death_penalty_ban_survives_emergency_current (e : EmergencyState)
    (hVer : e.version = .vCurrent) :
    groundSurvivesEmergency e .art15_5_2_deathPenalty = true := by
  unfold groundSurvivesEmergency
  rw [hVer]
  cases e.shieldActive <;> rfl

/-- Historically accurate 1937 version counterexample (using direct war participation, since
    the non-participant route did not exist until the 1939 First Amendment). -/
theorem death_penalty_not_carved_out_in_1937 :
    ∃ e : EmergencyState, e.version = .v1937 ∧ e.shieldActive = true ∧
      groundSurvivesEmergency e .art15_5_2_deathPenalty = false := by
  refine ⟨⟨.v1937, true, false, false, false, false, false, false, true⟩, rfl, ?_, ?_⟩ <;> decide

/-- Sharp constitutional consequence: even in the current Constitution, Article 15.5.1°
    (prohibition on retroactive criminal offences) does NOT survive an active Art. 28.3.3°
    emergency shield against constitutional invalidation of qualifying laws. -/
theorem retroactive_offence_ban_does_not_survive_emergency (e : EmergencyState)
    (hVer : e.version = .vCurrent)
    (hActive : e.shieldActive = true) :
    groundSurvivesEmergency e .art15_5_1_retroactiveOffence = false := by
  unfold groundSurvivesEmergency
  rw [hActive, hVer]
  rfl

/-- Versioned Article 34.3.3° rule: the Second Amendment (1941) inserted the jurisdictional bar
    protecting Art. 26-upheld laws and provisions from subsequent constitutional validity challenge. -/
def art34_3_3_provisionImmunityApplies (v : ConstVersion) (upheldProvisionRef : Bool) : Bool :=
  match v with
  | .v1937 | .v1939_1st => false
  | _                   => upheldProvisionRef

/-- Counterexample showing the Second Amendment (1941) inserted the Art. 34.3.3° bar. -/
theorem second_amendment_changed_art34_3_3_immunity :
    art34_3_3_provisionImmunityApplies .v1937 true = false ∧
    art34_3_3_provisionImmunityApplies .v1941_2nd true = true := by
  decide

end IeLaw.Constitution
