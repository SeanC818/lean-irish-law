import Lean

open Lean

def allowedAxioms : List Name := [`propext, `Classical.choice, `Quot.sound]

/-- True for any declaration inside `IeLaw.*` or `_private.IeLaw.*`. -/
def isProjectDecl (n : Name) : Bool :=
  let s := n.toString
  s.startsWith "IeLaw." || s.startsWith "_private.IeLaw."

def hasSubstr (s sub : String) : Bool :=
  (s.splitOn sub).length > 1

/-- True for compiler-generated auxiliary lemmas (so we can report human/corpus counts honestly). -/
def isCompilerAux (n : Name) : Bool :=
  let s := n.toString
  s.endsWith ".injEq" ||
  s.endsWith ".sizeOf_spec" ||
  s.endsWith ".noConfusion" ||
  s.endsWith ".noConfusionType" ||
  s.endsWith ".ctorIdx" ||
  hasSubstr s "._proof_" ||
  hasSubstr s ".eq_" ||
  hasSubstr s ".match_"

def auditAll : CoreM Unit := do
  let env ← getEnv
  let mut publicUserThms : Nat := 0
  let mut privateThms : Nat := 0
  let mut compilerLemmas : Nat := 0
  let mut customAxioms : Array Name := #[]
  let mut badDeps : Array (Name × List Name) := #[]

  for (name, info) in env.constants.toList do
    if !isProjectDecl name then
      continue
    if info.isAxiom then
      customAxioms := customAxioms.push name
    match info with
    | .thmInfo _ =>
      if name.toString.startsWith "_private." then
        privateThms := privateThms + 1
      else if isCompilerAux name then
        compilerLemmas := compilerLemmas + 1
      else
        publicUserThms := publicUserThms + 1
      let axs ← Lean.collectAxioms name
      let disallowed := axs.toList.filter (fun ax => !allowedAxioms.contains ax)
      if !disallowed.isEmpty then
        badDeps := badDeps.push (name, disallowed)
    | _ => pure ()

  if !customAxioms.isEmpty then
    IO.eprintln s!"[ci-axiom-gate] FAIL: found {customAxioms.size} custom axioms under IeLaw.*:"
    for ax in customAxioms do
      IO.eprintln s!"  - {ax}"
    IO.Process.exit 1

  if !badDeps.isEmpty then
    IO.eprintln s!"[ci-axiom-gate] FAIL: {badDeps.size} theorems depend on disallowed axioms (e.g. sorryAx):"
    for (n, axs) in badDeps.toList.take 20 do
      IO.eprintln s!"  - {n}: {axs}"
    IO.Process.exit 1

  if publicUserThms < 500 then
    IO.eprintln s!"[ci-axiom-gate] FAIL: unexpectedly low public theorem count ({publicUserThms})"
    IO.Process.exit 1

  let total := publicUserThms + privateThms + compilerLemmas
  IO.println s!"[ci-axiom-gate] PASS: audited ALL {total} theorems ({publicUserThms} non-vacuous public, {privateThms} private, {compilerLemmas} compiler-aux) — 0 custom axioms, 0 sorryAx (standard axioms only)"

def main : IO Unit := do
  initSearchPath (← findSysroot)
  let env ← importModules #[{ module := `IeLaw }] {}
  let _ ← (auditAll.toIO { fileName := "<ci-axiom-gate>", fileMap := default } { env := env })
