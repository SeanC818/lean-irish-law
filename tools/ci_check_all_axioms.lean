import Lean

open Lean

def allowedAxioms : List Name := [`propext, `Classical.choice, `Quot.sound]

def hasSubstr (s sub : String) : Bool :=
  (s.splitOn sub).length > 1

/-- True iff declaration `n` belongs to a compiled module under the `IeLaw` root
    (module-index based, so declarations outside `namespace IeLaw` cannot evade the gate). -/
def isProjectModuleDecl (env : Environment) (n : Name) : Bool :=
  match env.getModuleIdxFor? n with
  | none => false
  | some idx =>
    match env.header.moduleNames[idx.toNat]? with
    | none => false
    | some modName => modName == `IeLaw || modName.getRoot == `IeLaw

/-- True for Lean compiler-generated auxiliary lemmas (still audited for axioms, just counted separately). -/
def isCompilerAux (n : Name) : Bool :=
  let s := n.toString
  s.endsWith ".inj" ||
  s.endsWith ".injEq" ||
  s.endsWith ".sizeOf_spec" ||
  s.endsWith ".noConfusion" ||
  s.endsWith ".noConfusionType" ||
  s.endsWith ".ctorIdx" ||
  s.endsWith ".ofNat_ctorIdx" ||
  s.endsWith ".brecOn" ||
  hasSubstr s "._proof_" ||
  hasSubstr s "._simp_" ||
  hasSubstr s ".match_" ||
  hasSubstr s ".eq_def" ||
  hasSubstr s ".eq_1" ||
  hasSubstr s ".eq_2" ||
  hasSubstr s ".eq_3" ||
  hasSubstr s ".eq_4"

def auditAll : CoreM Unit := do
  let env ← getEnv
  let mut publicThms : Nat := 0
  let mut privateThms : Nat := 0
  let mut compilerLemmas : Nat := 0
  let mut defCount : Nat := 0
  let mut customAxioms : Array Name := #[]
  let mut badDeps : Array (Name × List Name) := #[]

  for (name, info) in env.constants.toList do
    if !isProjectModuleDecl env name then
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
        publicThms := publicThms + 1
      let axs ← Lean.collectAxioms name
      let disallowed := axs.toList.filter (fun ax => !allowedAxioms.contains ax)
      if !disallowed.isEmpty then
        badDeps := badDeps.push (name, disallowed)
    | .defnInfo _ =>
      defCount := defCount + 1
      let axs ← Lean.collectAxioms name
      let disallowed := axs.toList.filter (fun ax => !allowedAxioms.contains ax)
      if !disallowed.isEmpty then
        badDeps := badDeps.push (name, disallowed)
    | _ => pure ()

  if !customAxioms.isEmpty then
    IO.eprintln s!"[ci-axiom-gate] FAIL: found {customAxioms.size} custom axioms in IeLaw modules:"
    for ax in customAxioms do
      IO.eprintln s!"  - {ax}"
    IO.Process.exit 1

  if !badDeps.isEmpty then
    IO.eprintln s!"[ci-axiom-gate] FAIL: {badDeps.size} declarations depend on disallowed axioms (e.g. sorryAx / ofReduceBool):"
    for (n, axs) in badDeps.toList.take 20 do
      IO.eprintln s!"  - {n}: {axs}"
    IO.Process.exit 1

  if publicThms < 500 then
    IO.eprintln s!"[ci-axiom-gate] FAIL: unexpectedly low public theorem count ({publicThms})"
    IO.Process.exit 1

  let totalThms := publicThms + privateThms + compilerLemmas
  IO.println s!"[ci-axiom-gate] PASS: audited ALL {totalThms} theorems ({publicThms} public, {privateThms} private, {compilerLemmas} compiler-aux) + {defCount} definitions across IeLaw modules — 0 custom axioms, 0 sorryAx (standard axioms only)"

def main : IO Unit := do
  initSearchPath (← findSysroot)
  let env ← importModules #[{ module := `IeLaw }] {}
  let _ ← (auditAll.toIO { fileName := "<ci-axiom-gate>", fileMap := default } { env := env })
