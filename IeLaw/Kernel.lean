/-!
# IeLaw.Kernel

Core Lean 4 types for formalizing and structurally verifying Irish legislation.
Zero custom axioms; all structural checks are computable and decidable so Lean's
kernel can verify them directly during `lake build`.
-/

namespace IeLaw

inductive Lang where
  | ga -- Irish (first official language, Art. 8 & Art. 25.5.4° primacy)
  | en -- English (second official language)
  deriving DecidableEq, Repr

inductive Certainty where
  | proved     -- Verified directly by Lean 4's kernel
  | mechanical -- Deterministic structural check on official source
  | reading    -- Multi-pass semantic reading (never marked proved)
  deriving DecidableEq, Repr

inductive FaultFamily where
  | reference  -- Broken, repealed, uncommenced, or wrong-target cross-reference
  | numbering  -- Duplicate or skipped section/subsection designation
  | wording    -- Typographical, missing-word, or figure mismatch slip
  | logic      -- Circular applicability, contradiction, or unreachable branch
  | outdated   -- Expired deadline or repealed/renamed body worded as live
  deriving DecidableEq, Repr

inductive ProvisionStatus where
  | inForce
  | repealed
  | uncommenced
  deriving DecidableEq, Repr

inductive NormKind where
  | duty
  | prohibition
  | permission
  | power
  | right
  | immunity
  | disability
  | definition
  | exemption
  | penalty
  deriving DecidableEq, Repr

structure Section where
  number      : String
  title       : String
  subsections : List String
  status      : ProvisionStatus := .inForce
  sha256      : String
  deriving DecidableEq, Repr

structure CrossRef where
  sourceSection    : String
  targetSection    : String
  targetSubsection : String := ""
  quote            : String
  deriving DecidableEq, Repr

structure Fault where
  actSlug   : String
  family    : FaultFamily
  kind      : String
  certainty : Certainty
  provision : String
  detail    : String
  deriving DecidableEq, Repr

structure ActDoc where
  slug     : String
  title    : String
  year     : Nat
  number   : Nat
  enacted  : String
  url      : String
  sha256   : String
  sections : List Section
  refs     : List CrossRef
  deriving Repr

/-- Find a section by designation inside an Act. -/
def ActDoc.findSection (doc : ActDoc) (num : String) : Option Section :=
  doc.sections.find? (fun s => s.number == num)

/-- Check whether an internal cross-reference resolves to an in-force section
    (and, if a subsection is specified and subsection metadata was parsed, that it exists). -/
def ActDoc.refValid (doc : ActDoc) (r : CrossRef) : Bool :=
  match doc.findSection r.targetSection with
  | none => false
  | some sec =>
    if sec.status != .inForce then
      false
    else if r.targetSubsection == "" then
      true
    else if sec.subsections.isEmpty then
      -- Some older eISB sections lack explicit subsection markup; check section existence only
      true
    else
      sec.subsections.contains r.targetSubsection

/-- Check whether a list of internal cross-references all resolve cleanly. -/
def ActDoc.allRefsValid (doc : ActDoc) (rs : List CrossRef) : Bool :=
  rs.all doc.refValid

/-- Check whether every section number in an Act is unique. -/
def ActDoc.hasUniqueSectionNumbers (doc : ActDoc) : Bool :=
  let nums := doc.sections.map (·.number)
  nums.eraseDups.length == nums.length

/-- Extract all failing internal cross-references as kernel-checkable faults. -/
def ActDoc.failingRefs (doc : ActDoc) : List CrossRef :=
  doc.refs.filter (fun r => !doc.refValid r)

/-- Partition an Act's internal cross-references into (valid, failing). -/
def ActDoc.validRefs (doc : ActDoc) : List CrossRef :=
  doc.refs.filter doc.refValid

/-- Kernel theorem helper: every reference in `validRefs` is valid. -/
theorem ActDoc.validRefs_all_valid (doc : ActDoc) :
    doc.allRefsValid doc.validRefs = true := by
  unfold ActDoc.allRefsValid ActDoc.validRefs
  induction doc.refs with
  | nil => rfl
  | cons r rs ih =>
    simp only [List.filter_cons]
    cases h : doc.refValid r
    · exact ih
    · simp [h, ih]

end IeLaw
