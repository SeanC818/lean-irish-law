import IeLaw.Constitution.Legislation

/-!
# IeLaw.Constitution.Emergency

Versioned formalization of:
- **Article 28.3.3°** (Time of war / armed rebellion emergency shield)
- **Article 15.5.1°** (Retroactive criminal offences — NOT carved out of Art. 28.3.3°)
- **Article 15.5.2°** (Death penalty prohibition — carved out by the 21st Amendment, 2001)
- **Versioned Article 34.3.3°** (2nd Amendment, 1941 — counterexample in 1937 text vs. immunity after 1941)
-/

namespace IeLaw.Constitution

inductive ConstVersion where
  | v1937       -- Original enacted Constitution (29 Dec 1937)
  | v1941_2nd   -- After 2nd Amendment (30 May 1941): Art. 34.3.3° Art. 26 immunity strengthened
  | v2001_21st  -- After 21st Amendment (27 Mar 2002): Art. 15.5.2° death penalty ban carved out of 28.3.3°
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
  dailEmergencyResolution    : Bool -- Art. 28.3.3° resolution for non-participant armed conflict
  seanadEmergencyResolution  : Bool -- Both Houses required
  deriving DecidableEq, Repr

/-- Whether the constitutional Art. 28.3.3° emergency shield is currently active. -/
def EmergencyState.shieldActive (e : EmergencyState) : Bool :=
  e.stateIsParticipantInWar ||
  e.armedRebellion ||
  (e.dailEmergencyResolution && e.seanadEmergencyResolution)

/-- Whether a constitutional challenge ground remains available against a law enacted
    for securing public safety and preservation of the State during an active Art. 28.3.3°
    emergency, parameterized by Constitutional version. -/
def groundSurvivesEmergency (v : ConstVersion) (e : EmergencyState) (g : ChallengeGround) : Bool :=
  if !e.shieldActive then
    true
  else
    match v, g with
    | .v2001_21st, .art15_5_2_deathPenalty => true
    | .vCurrent,   .art15_5_2_deathPenalty => true
    | _,           _                       => false

/-- Non-participant armed conflict cannot activate the emergency shield with Dáil resolution alone;
    both Houses must pass resolutions (Art. 28.3.3°). -/
theorem non_participant_emergency_requires_both_houses (e : EmergencyState)
    (hNoDirect : e.stateIsParticipantInWar = false)
    (hNoReb : e.armedRebellion = false)
    (hActive : e.shieldActive = true) :
    e.dailEmergencyResolution = true ∧ e.seanadEmergencyResolution = true := by
  unfold EmergencyState.shieldActive at hActive
  rw [hNoDirect, hNoReb] at hActive
  simp only [Bool.false_or, Bool.and_eq_true] at hActive
  exact hActive

/-- Post-21st Amendment (2001/current): the death penalty ban (Art. 15.5.2°) ALWAYS survives
    even when the Art. 28.3.3° emergency shield is active. -/
theorem death_penalty_ban_survives_emergency_current (e : EmergencyState) :
    groundSurvivesEmergency .vCurrent e .art15_5_2_deathPenalty = true := by
  unfold groundSurvivesEmergency
  cases e.shieldActive <;> rfl

/-- Version counterexample (1937): prior to the 21st Amendment, an active Art. 28.3.3°
    emergency shielded laws even against death-penalty grounds. -/
theorem death_penalty_not_carved_out_in_1937 :
    ∃ e : EmergencyState, e.shieldActive = true ∧
      groundSurvivesEmergency .v1937 e .art15_5_2_deathPenalty = false := by
  refine ⟨⟨.v1937, false, false, true, true⟩, ?_, ?_⟩ <;> decide

/-- Sharp constitutional consequence: even in the current Constitution, Article 15.5.1°
    (prohibition on retroactive criminal offences) does NOT survive an active Art. 28.3.3°
    emergency shield — only Article 15.5.2° is carved out. -/
theorem retroactive_offence_ban_does_not_survive_emergency (e : EmergencyState)
    (hActive : e.shieldActive = true) :
    groundSurvivesEmergency .vCurrent e .art15_5_1_retroactiveOffence = false := by
  unfold groundSurvivesEmergency
  rw [hActive]
  rfl

/-- Versioned Article 34.3.3° rule: in 1937, Art. 34.3.3° did not yet include the Second
    Amendment's explicit extension to "any provision" referred under Art. 26 (inserted in 1941). -/
def art34_3_3_provisionImmunityApplies (v : ConstVersion) (upheldProvisionRef : Bool) : Bool :=
  match v with
  | .v1937 => false
  | _      => upheldProvisionRef

/-- Counterexample showing the Second Amendment (1941) changed constitutional immunity semantics. -/
theorem second_amendment_changed_art34_3_3_immunity :
    art34_3_3_provisionImmunityApplies .v1937 true = false ∧
    art34_3_3_provisionImmunityApplies .v1941_2nd true = true := by
  decide

end IeLaw.Constitution
