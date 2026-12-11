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
  targetIdx        : Option Nat := none -- O(1) index witness into `ActDoc.sections`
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

/-- Check a single section against a CrossRef's target designation & subsection. -/
def Section.matchesRef (sec : Section) (r : CrossRef) : Bool :=
  sec.number == r.targetSection &&
  sec.status == .inForce &&
  (r.targetSubsection == "" || sec.subsections.isEmpty || sec.subsections.contains r.targetSubsection)

/-- O(1) kernel check using an explicit index witness `r.targetIdx` into `doc.sectionChunks`.
    Scales to 1,400+ section Acts like the Companies Act 2014 with zero array copying and zero custom axioms. -/
def ActDoc.refValidWitnessed (doc : ActDoc) (r : CrossRef) : Bool :=
  match r.targetIdx with
  | none => false
  | some i =>
    match doc.getSection i with
    | none => false
    | some sec => sec.matchesRef r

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

/-- Soundness theorem: if `refValidWitnessed` returns `true`, then an in-force matching
    section genuinely exists in `doc` via `getSection`. -/
theorem ActDoc.refValidWitnessed_sound (doc : ActDoc) (r : CrossRef)
    (h : doc.refValidWitnessed r = true) :
    ∃ (i : Nat) (sec : Section), doc.getSection i = some sec ∧ sec.matchesRef r = true := by
  unfold ActDoc.refValidWitnessed at h
  cases hIdx : r.targetIdx with
  | none => simp [hIdx] at h
  | some i =>
    simp only [hIdx] at h
    cases hGet : doc.getSection i with
    | none => simp [hGet] at h
    | some sec =>
      simp only [hGet] at h
      exact ⟨i, sec, hGet, h⟩

end IeLaw
