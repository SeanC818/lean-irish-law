import IeLaw.Constitution.Legislation

/-!
# IeLaw.Constitution.Emergency

Versioned formalization of:
- **Article 28.3.3°** (Time of war / armed rebellion emergency shield, including the **1939 First
  Amendment** insertion of the non-participant armed-conflict two-House resolution route and the
  **1941 Second Amendment** continuation rule until both Houses resolve the emergency has ceased).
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
  actualArmedConflictAbroad  : Bool -- Required predicate for non-participant route (1st Amendment 1939)
  dailEmergencyResolution    : Bool
  seanadEmergencyResolution  : Bool
  housesResolvedCeased       : Bool := false -- 2nd Amendment (1941) post-hostilities continuation rule
  expressedForPublicSafety   : Bool := true  -- Art. 28.3.3°: law must be expressed to be for public safety
  deriving DecidableEq, Repr

/-- Whether the constitutional Art. 28.3.3° emergency shield is active for a given version.
    - In 1937: only direct war participation or armed rebellion qualified.
    - Post-1939 (1st Amendment): added non-participant armed conflict + both Houses' resolutions.
    - Post-1941 (2nd Amendment): emergency continues after hostilities until both Houses resolve it has ceased. -/
def EmergencyState.shieldActive (e : EmergencyState) : Bool :=
  e.expressedForPublicSafety &&
  (e.stateIsParticipantInWar ||
   e.armedRebellion ||
   (match e.version with
    | .v1937 => false
    | .v1939_1st => e.actualArmedConflictAbroad && e.dailEmergencyResolution && e.seanadEmergencyResolution
    | _ => (e.actualArmedConflictAbroad || !e.housesResolvedCeased) &&
           e.dailEmergencyResolution && e.seanadEmergencyResolution))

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

/-- Non-participant armed conflict cannot activate the emergency shield without resolutions of
    BOTH Houses (Art. 28.3.3° post-1939). -/
theorem non_participant_emergency_requires_both_houses (e : EmergencyState)
    (hPost : e.version = .vCurrent)
    (hNoDirect : e.stateIsParticipantInWar = false)
    (hNoReb : e.armedRebellion = false)
    (hActive : e.shieldActive = true) :
    e.expressedForPublicSafety = true ∧
    e.dailEmergencyResolution = true ∧
    e.seanadEmergencyResolution = true := by
  unfold EmergencyState.shieldActive at hActive
  rw [hNoDirect, hNoReb, hPost] at hActive
  simp only [Bool.false_or, Bool.and_eq_true] at hActive
  exact ⟨hActive.1, hActive.2.1.2, hActive.2.2⟩

/-- Post-21st Amendment (2001/current): the death penalty ban (Art. 15.5.2°) ALWAYS survives
    even when the Art. 28.3.3° emergency shield is active. -/
theorem death_penalty_ban_survives_emergency_current (e : EmergencyState)
    (hVer : e.version = .vCurrent) :
    groundSurvivesEmergency e .art15_5_2_deathPenalty = true := by
  unfold groundSurvivesEmergency
  rw [hVer]
  cases e.shieldActive <;> rfl

/-- Historically accurate 1937 version counterexample (using direct war participation, since
    the non-participant route did not exist until the 1939 First Amendment): prior to the
    21st Amendment, an active Art. 28.3.3° emergency shielded laws even against death-penalty grounds. -/
theorem death_penalty_not_carved_out_in_1937 :
    ∃ e : EmergencyState, e.version = .v1937 ∧ e.shieldActive = true ∧
      groundSurvivesEmergency e .art15_5_2_deathPenalty = false := by
  refine ⟨⟨.v1937, true, false, false, false, false, false, true⟩, rfl, ?_, ?_⟩ <;> decide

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
