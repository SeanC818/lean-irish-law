import IeLaw.Constitution.Emergency
import IeLaw.Constitution.Oireachtas
import IeLaw.Constitution.CourtsAndEU

/-!
# IeLaw.Constitution.Amendments

Historical Constitutional Timeline (1937–2026) and **"What-If" Amendment Impact Simulator**.
Models concrete historical snapshots and the rejected **2013 32nd Amendment (Abolition of Seanad
Éireann) Bill** — including the Bill's proposed ⅔ Dáil supermajority for judicial removal
alongside the deletion of Article 27 petitions and bicameral review.
-/

namespace IeLaw.Constitution.Amendments

inductive RemovalGate where
  | bicameralSimpleMajorities   -- Current Art. 35.4: resolutions of both Dáil and Seanad
  | dailTwoThirdsSupermajority  -- 2013 32nd Amendment Bill replacement safeguard
  deriving DecidableEq, Repr

structure ConstitutionalConfig where
  label                         : String
  year                          : Nat
  hasSeanad                     : Bool
  art34_3_3_bar                 : Bool -- Inserted by 2nd Amendment (1941)
  hasEUMembershipShield         : Bool -- 3rd Amendment (1972) -> Art. 29.4.6°
  goodFridayTerritorialConsent  : Bool -- 19th Amendment (1998, commenced 2 Dec 1999)
  deathPenaltyCarvedOut         : Bool -- 21st Amendment (2001) -> Art. 15.5.2°
  hasCourtOfAppeal              : Bool -- 33rd Amendment (2013) -> Art. 34.2
  judicialRemovalGate           : RemovalGate := .bicameralSimpleMajorities
  deriving DecidableEq, Repr

def cfg1937 : ConstitutionalConfig :=
  ⟨"1937 Enacted Bunreacht", 1937, true, false, false, false, false, false, .bicameralSimpleMajorities⟩

def cfg1941 : ConstitutionalConfig :=
  { cfg1937 with label := "Post-2nd Amendment (1941)", year := 1941, art34_3_3_bar := true }

def cfg1972 : ConstitutionalConfig :=
  { cfg1941 with label := "Post-3rd Amendment / EEC (1972)", year := 1972, hasEUMembershipShield := true }

def cfg1999 : ConstitutionalConfig :=
  { cfg1972 with label := "Post-19th Amendment / GFA (1999)", year := 1999, goodFridayTerritorialConsent := true }

def cfg2002 : ConstitutionalConfig :=
  { cfg1999 with label := "Post-21st Amendment / Death Penalty Ban (2002)", year := 2002, deathPenaltyCarvedOut := true }

def cfg2013 : ConstitutionalConfig :=
  { cfg2002 with label := "Post-33rd Amendment / Court of Appeal (2013)", year := 2013, hasCourtOfAppeal := true }

def cfgCurrent : ConstitutionalConfig :=
  { cfg2013 with label := "Current Consolidated Bunreacht (Post-38th)", year := 2019 }

/-- Accurate patch for the rejected 2013 32nd Amendment (Abolition of Seanad Éireann) Bill:
    deletes Seanad & Art. 27 petition, and substitutes a ⅔ Dáil supermajority for Art. 35.4. -/
def cfgWhatIfSeanadAbolished : ConstitutionalConfig :=
  { cfgCurrent with
    label := "What-If: 2013 Seanad Abolition (Rejected 32nd Amendment Bill)",
    hasSeanad := false,
    judicialRemovalGate := .dailTwoThirdsSupermajority }

def hasBicameralEmergencyLock (c : ConstitutionalConfig) : Bool := c.hasSeanad
def hasArt27PetitionMechanism (c : ConstitutionalConfig) : Bool := c.hasSeanad
def oireachtasChambers (c : ConstitutionalConfig) : Nat := if c.hasSeanad then 2 else 1

theorem historical_progression_1937_to_current :
    cfg1937.art34_3_3_bar = false ∧
    cfg1937.hasEUMembershipShield = false ∧
    cfg1937.deathPenaltyCarvedOut = false ∧
    cfg1937.hasCourtOfAppeal = false ∧
    cfgCurrent.art34_3_3_bar = true ∧
    cfgCurrent.hasEUMembershipShield = true ∧
    cfgCurrent.deathPenaltyCarvedOut = true ∧
    cfgCurrent.hasCourtOfAppeal = true := by
  decide

/-- Accurate What-If Amendment Impact Theorem (2013 32nd Amendment Bill):
    Proves that abolishing the Seanad removes the bicameral emergency lock, deletes Art. 27
    petitions, reduces the Oireachtas to 1 chamber, and replaces bicameral judicial removal
    with a ⅔ Dáil supermajority. -/
theorem seanad_abolition_impact_diff :
    (hasBicameralEmergencyLock cfgCurrent = true ∧ hasBicameralEmergencyLock cfgWhatIfSeanadAbolished = false) ∧
    (hasArt27PetitionMechanism cfgCurrent = true ∧ hasArt27PetitionMechanism cfgWhatIfSeanadAbolished = false) ∧
    (oireachtasChambers cfgCurrent = 2 ∧ oireachtasChambers cfgWhatIfSeanadAbolished = 1) ∧
    (cfgCurrent.judicialRemovalGate = .bicameralSimpleMajorities ∧
     cfgWhatIfSeanadAbolished.judicialRemovalGate = .dailTwoThirdsSupermajority) := by
  decide

end IeLaw.Constitution.Amendments
