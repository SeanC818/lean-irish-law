import IeLaw.Constitution.Emergency
import IeLaw.Constitution.Oireachtas
import IeLaw.Constitution.CourtsAndEU

/-!
# IeLaw.Constitution.Amendments

Historical Constitutional Timeline (1937–2026) and **"What-If" Amendment Impact Simulator**.
Models concrete historical snapshots and the rejected **2013 Seanad Abolition (32nd Amendment) Bill**,
proving in Lean 4 exactly which constitutional guarantees hold, flip, or break under each amendment.
-/

namespace IeLaw.Constitution.Amendments

structure ConstitutionalConfig where
  label                         : String
  year                          : Nat
  hasSeanad                     : Bool
  art34_3_3_provisionImmunity   : Bool -- Strengthened by 2nd Amendment (1941)
  hasEUMembershipShield         : Bool -- 3rd Amendment (1972) -> Art. 29.4.6°
  goodFridayTerritorialConsent  : Bool -- 19th Amendment (1998, commenced 2 Dec 1999)
  deathPenaltyCarvedOut         : Bool -- 21st Amendment (2001) -> Art. 15.5.2°
  hasCourtOfAppeal              : Bool -- 33rd Amendment (2013) -> Art. 34.2
  deriving DecidableEq, Repr

def cfg1937 : ConstitutionalConfig :=
  ⟨"1937 Enacted Bunreacht", 1937, true, false, false, false, false, false⟩

def cfg1941 : ConstitutionalConfig :=
  { cfg1937 with label := "Post-2nd Amendment (1941)", year := 1941, art34_3_3_provisionImmunity := true }

def cfg1972 : ConstitutionalConfig :=
  { cfg1941 with label := "Post-3rd Amendment / EEC (1972)", year := 1972, hasEUMembershipShield := true }

def cfg1999 : ConstitutionalConfig :=
  { cfg1972 with label := "Post-19th Amendment / GFA (1999)", year := 1999, goodFridayTerritorialConsent := true }

def cfg2002 : ConstitutionalConfig :=
  { cfg1999 with label := "Post-21st Amendment / Death Penalty Ban (2002)", year := 2002, deathPenaltyCarvedOut := true }

def cfgCurrent : ConstitutionalConfig :=
  { cfg2002 with label := "Current Consolidated Bunreacht (Post-38th)", year := 2019, hasCourtOfAppeal := true }

/-- Hypothetical patch: what if the rejected 2013 32nd Amendment (Seanad Abolition) had passed? -/
def cfgWhatIfSeanadAbolished : ConstitutionalConfig :=
  { cfgCurrent with label := "What-If: 2013 Seanad Abolition (Rejected)", hasSeanad := false }

/-- Derived constitutional properties under a given `ConstitutionalConfig`. -/
def hasBicameralEmergencyLock (c : ConstitutionalConfig) : Bool := c.hasSeanad
def hasBicameralJudicialRemoval (c : ConstitutionalConfig) : Bool := c.hasSeanad
def hasArt27PetitionMechanism (c : ConstitutionalConfig) : Bool := c.hasSeanad
def oireachtasChambers (c : ConstitutionalConfig) : Nat := if c.hasSeanad then 2 else 1

/-- Historical Amendment Impact Theorem 1:
    In 1937, neither EU shield nor death-penalty emergency carve-out nor Court of Appeal existed;
    all three exist in `cfgCurrent`. -/
theorem historical_progression_1937_to_current :
    cfg1937.hasEUMembershipShield = false ∧
    cfg1937.deathPenaltyCarvedOut = false ∧
    cfg1937.hasCourtOfAppeal = false ∧
    cfgCurrent.hasEUMembershipShield = true ∧
    cfgCurrent.deathPenaltyCarvedOut = true ∧
    cfgCurrent.hasCourtOfAppeal = true := by
  decide

/-- What-If Amendment Impact Theorem 2 (2013 Seanad Abolition):
    Proves that applying the rejected 2013 Seanad Abolition patch simultaneously breaks
    FOUR structural safeguards that hold in `cfgCurrent`:
    1. Bicameral lock on Art. 28.3.3° emergency declarations,
    2. Bicameral lock on Art. 35.4 judicial removal,
    3. Art. 27 joint petition to refer a Bill to the people,
    4. Two-chamber structure of the Oireachtas. -/
theorem seanad_abolition_impact_diff :
    (hasBicameralEmergencyLock cfgCurrent = true ∧ hasBicameralEmergencyLock cfgWhatIfSeanadAbolished = false) ∧
    (hasBicameralJudicialRemoval cfgCurrent = true ∧ hasBicameralJudicialRemoval cfgWhatIfSeanadAbolished = false) ∧
    (hasArt27PetitionMechanism cfgCurrent = true ∧ hasArt27PetitionMechanism cfgWhatIfSeanadAbolished = false) ∧
    (oireachtasChambers cfgCurrent = 2 ∧ oireachtasChambers cfgWhatIfSeanadAbolished = 1) := by
  decide

end IeLaw.Constitution.Amendments
