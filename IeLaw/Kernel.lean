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
  sourceIdx        : Option Nat := none -- O(1) source index witness into `ActDoc.sectionChunks`
  targetSection    : String
  targetSubsection : String := ""
  targetIdx        : Option Nat := none -- O(1) target index witness into `ActDoc.sectionChunks`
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
  slug          : String
  title         : String
  year          : Nat
  number        : Nat
  enacted       : String
  url           : String
  sha256        : String
  chunkSize     : Nat := 180
  sectionChunks : Array (Array Section)
  refs          : List CrossRef
  deriving Repr

/-- Two-level chunked lookup with ZERO array concatenation in kernel reduction. -/
def ActDoc.getSection (doc : ActDoc) (i : Nat) : Option Section :=
  match doc.sectionChunks[i / doc.chunkSize]? with
  | none => none
  | some chunk => chunk[i % doc.chunkSize]?

/-- Total number of sections stored across all chunks of `doc`. -/
def ActDoc.totalSections (doc : ActDoc) : Nat :=
  doc.sectionChunks.foldl (fun acc c => acc + c.size) 0

/-- Check a single section against a CrossRef's target designation & subsection.
    When `r.targetSubsection ≠ ""`, the section MUST explicitly contain that subsection
    (never silently accepts nonexistent subsections when `sec.subsections` is empty). -/
def Section.matchesRef (sec : Section) (r : CrossRef) : Bool :=
  sec.number == r.targetSection &&
  sec.status == .inForce &&
  (r.targetSubsection == "" || sec.subsections.contains r.targetSubsection)

/-- O(1) kernel check using explicit source & target index witnesses into `doc.sectionChunks`,
    proving BOTH that the citing source section exists in-force AND that the target resolves in-force. -/
def ActDoc.refValidWitnessed (doc : ActDoc) (r : CrossRef) : Bool :=
  match r.sourceIdx, r.targetIdx with
  | some si, some ti =>
    match doc.getSection si, doc.getSection ti with
    | some srcSec, some tgtSec =>
      srcSec.number == r.sourceSection && srcSec.status == .inForce && tgtSec.matchesRef r
    | _, _ => false
  | _, _ => false

/-- Exhaustive scan fallback for proving a reference does NOT exist anywhere in `doc.sectionChunks`. -/
def ActDoc.refExistsAnywhere (doc : ActDoc) (r : CrossRef) : Bool :=
  doc.sectionChunks.toList.any (fun chunk => chunk.toList.any (fun sec => sec.matchesRef r))

/-- Every witnessed reference in `rs` resolves in O(1) to an in-force section. -/
def ActDoc.allWitnessedRefsValid (doc : ActDoc) (rs : List CrossRef) : Bool :=
  rs.all doc.refValidWitnessed

/-- Composition helper for chunked cross-reference proofs on large Acts (1,000+ sections). -/
theorem ActDoc.allWitnessedRefsValid_append (doc : ActDoc) (a b : List CrossRef)
    (ha : doc.allWitnessedRefsValid a = true)
    (hb : doc.allWitnessedRefsValid b = true) :
    doc.allWitnessedRefsValid (a ++ b) = true := by
  unfold ActDoc.allWitnessedRefsValid at *
  simp [List.all_append, ha, hb]

/-- Helper for chunked sequential numbering proofs (`start+1 .. start+n`). -/
def ActDoc.hasSequentialSlice (doc : ActDoc) (start len : Nat) : Bool :=
  let rec go (offset : Nat) (fuel : Nat) : Bool :=
    match fuel with
    | 0 => true
    | fuel' + 1 =>
      let idx := start + offset
      match doc.getSection idx with
      | none => false
      | some sec => (sec.number == toString (idx + 1)) && go (offset + 1) fuel'
  go 0 len

/-- Soundness theorem: if `refValidWitnessed` returns `true`, then BOTH an in-force source
    section AND a matching in-force target section genuinely exist in `doc`. -/
theorem ActDoc.refValidWitnessed_sound (doc : ActDoc) (r : CrossRef)
    (h : doc.refValidWitnessed r = true) :
    ∃ (si ti : Nat) (srcSec tgtSec : Section),
      doc.getSection si = some srcSec ∧ srcSec.number = r.sourceSection ∧ srcSec.status = .inForce ∧
      doc.getSection ti = some tgtSec ∧ tgtSec.matchesRef r = true := by
  unfold ActDoc.refValidWitnessed at h
  cases hSIdx : r.sourceIdx with
  | none => simp [hSIdx] at h
  | some si =>
    cases hTIdx : r.targetIdx with
    | none => simp [hSIdx, hTIdx] at h
    | some ti =>
      simp only [hSIdx, hTIdx] at h
      cases hSGet : doc.getSection si with
      | none => simp [hSGet] at h
      | some srcSec =>
        cases hTGet : doc.getSection ti with
        | none => simp [hSGet, hTGet] at h
        | some tgtSec =>
          simp only [hSGet, hTGet, Bool.and_eq_true, beq_iff_eq] at h
          exact ⟨si, ti, srcSec, tgtSec, hSGet, h.1.1, h.1.2, hTGet, h.2⟩

/-!
## Compact Full-Corpus Kernel (`CompactAct`)

Ultra-compact 3-valued (`inForce` / `repealed` / `uncommenced`) representation designed to
verify all 587 consolidated LRC Revised Acts directly inside Lean 4's kernel in parallel
shards with standard axioms only.
-/

structure CompactSec where
  num    : String
  status : ProvisionStatus
  deriving DecidableEq, Repr

structure CompactRef where
  src    : String
  srcIdx : Nat
  tgt    : String
  tgtIdx : Option Nat
  deriving DecidableEq, Repr

structure CompactAct where
  slug          : String
  year          : Nat
  number        : Nat
  chunkSize     : Nat := 180
  sectionChunks : Array (Array CompactSec)
  deriving Repr

def CompactAct.getSec (a : CompactAct) (i : Nat) : Option CompactSec :=
  match a.sectionChunks[i / a.chunkSize]? with
  | none => none
  | some c => c[i % a.chunkSize]?

/-- Proves inside Lean's kernel that BOTH the citing source section AND the target section
    exist with `status = .inForce` in the extracted Revised Act table. -/
def CompactAct.refValid (a : CompactAct) (r : CompactRef) : Bool :=
  match a.getSec r.srcIdx, r.tgtIdx with
  | some s, some ti =>
    match a.getSec ti with
    | none => false
    | some t => s.num == r.src && s.status == .inForce && t.num == r.tgt && t.status == .inForce
  | _, _ => false

def CompactAct.allRefsValid (a : CompactAct) (rs : List CompactRef) : Bool :=
  rs.all a.refValid

theorem CompactAct.allRefsValid_append (a : CompactAct) (xs ys : List CompactRef)
    (hx : a.allRefsValid xs = true) (hy : a.allRefsValid ys = true) :
    a.allRefsValid (xs ++ ys) = true := by
  unfold CompactAct.allRefsValid at *
  simp [List.all_append, hx, hy]

def CompactAct.hasInForceSec (a : CompactAct) (num : String) : Bool :=
  a.sectionChunks.toList.any (fun c => c.toList.any (fun s => s.num == num && s.status == .inForce))

def CompactAct.refMissingOrRepealed (a : CompactAct) (r : CompactRef) : Bool :=
  !(a.hasInForceSec r.tgt)

/-- Kernel predicate proving that the citing source section has `status = .inForce` AND the
    target section exists with `status = .repealed` (strictly distinct from `.uncommenced`)
    and has no `.inForce` counterpart. -/
def CompactAct.refTargetsRepealed (a : CompactAct) (r : CompactRef) : Bool :=
  match a.getSec r.srcIdx, r.tgtIdx with
  | some s, some ti =>
    match a.getSec ti with
    | none => false
    | some t =>
      s.num == r.src && s.status == .inForce &&
      t.num == r.tgt && t.status == .repealed &&
      !(a.hasInForceSec r.tgt)
  | _, _ => false

/-- Kernel predicate proving that the citing source section has `status = .inForce` AND the
    target section number does not appear anywhere in the Act. -/
def CompactAct.refAbsent (a : CompactAct) (r : CompactRef) : Bool :=
  match a.getSec r.srcIdx with
  | none => false
  | some s =>
    s.num == r.src && s.status == .inForce &&
    !(a.sectionChunks.toList.any (fun c => c.toList.any (fun sec => sec.num == r.tgt)))

/-- Soundness theorem for `CompactAct`: every witnessed valid reference links
    an `.inForce` source section to an `.inForce` target section. -/
theorem CompactAct.refValid_sound (a : CompactAct) (r : CompactRef)
    (h : a.refValid r = true) :
    ∃ (srcSec : CompactSec) (ti : Nat) (tgtSec : CompactSec),
      a.getSec r.srcIdx = some srcSec ∧ srcSec.num = r.src ∧ srcSec.status = .inForce ∧
      a.getSec ti = some tgtSec ∧ tgtSec.num = r.tgt ∧ tgtSec.status = .inForce := by
  unfold CompactAct.refValid at h
  cases hs : a.getSec r.srcIdx with
  | none => simp [hs] at h
  | some srcSec =>
    cases hIdx : r.tgtIdx with
    | none => simp [hs, hIdx] at h
    | some ti =>
      simp only [hs, hIdx] at h
      cases ht : a.getSec ti with
      | none => simp [ht] at h
      | some tgtSec =>
        simp only [ht, Bool.and_eq_true, beq_iff_eq] at h
        exact ⟨srcSec, ti, tgtSec, rfl, h.1.1.1, h.1.1.2, ht, h.1.2, h.2⟩

/-- Soundness theorem for `CompactAct.refTargetsRepealed`: every witnessed repealed reference
    links an `.inForce` source section to a `.repealed` target section with no `.inForce` counterpart. -/
theorem CompactAct.refTargetsRepealed_sound (a : CompactAct) (r : CompactRef)
    (h : a.refTargetsRepealed r = true) :
    ∃ (srcSec : CompactSec) (ti : Nat) (tgtSec : CompactSec),
      a.getSec r.srcIdx = some srcSec ∧ srcSec.num = r.src ∧ srcSec.status = .inForce ∧
      a.getSec ti = some tgtSec ∧ tgtSec.num = r.tgt ∧ tgtSec.status = .repealed ∧
      a.hasInForceSec r.tgt = false := by
  unfold CompactAct.refTargetsRepealed at h
  cases hs : a.getSec r.srcIdx with
  | none => simp [hs] at h
  | some srcSec =>
    cases hIdx : r.tgtIdx with
    | none => simp [hs, hIdx] at h
    | some ti =>
      simp only [hs, hIdx] at h
      cases ht : a.getSec ti with
      | none => simp [ht] at h
      | some tgtSec =>
        simp only [ht, Bool.and_eq_true, Bool.not_eq_true', beq_iff_eq] at h
        exact ⟨srcSec, ti, tgtSec, rfl, h.1.1.1.1, h.1.1.1.2, ht, h.1.1.2, h.1.2, h.2⟩

end IeLaw
