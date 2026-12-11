import Lean

open Lean

def allowedAxioms : List Name := [`propext, `Classical.choice, `Quot.sound]

def auditAll : CoreM Unit := do
  let env ← getEnv
  let mut thmCount : Nat := 0
  let mut customAxioms : Array Name := #[]
  let mut badDeps : Array (Name × List Name) := #[]

  for (name, info) in env.constants.toList do
    if name.getRoot != `IeLaw then
      continue
    if info.isAxiom then
      customAxioms := customAxioms.push name
    match info with
    | .thmInfo _ =>
      thmCount := thmCount + 1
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

  if thmCount == 0 then
    IO.eprintln "[ci-axiom-gate] FAIL: audited 0 theorems under IeLaw.*"
    IO.Process.exit 1

  IO.println s!"[ci-axiom-gate] PASS: audited ALL {thmCount} theorems under IeLaw.* (0 custom axioms, 0 sorryAx)"

def main : IO Unit := do
  initSearchPath (← findSysroot)
  let env ← importModules #[{ module := `IeLaw }] {}
  let _ ← (auditAll.toIO { fileName := "<ci-axiom-gate>", fileMap := default } { env := env })
