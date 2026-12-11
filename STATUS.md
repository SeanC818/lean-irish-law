# Project Status — lean-irish-law

## What's done
- Initialized dedicated git repo at `/Users/seancarr/projects/lean-irish-law` (`main` branch).
- Installed Lean 4 `v4.36.0` via `elan` (`lean-toolchain` pinned).
- Built and verified the full end-to-end `./bin/dev` pipeline (`Build completed successfully (26 jobs)`):
  - **Bilingual *Bunreacht na hÉireann***: 52 EN + 52 GA articles fetched directly from `irishstatutebook.ie/eli/cons/`.
  - **Constitutional proofs**: 19 zero-axiom Lean 4 theorems covering Arts. 12.4.1° (Irish-vs-English age-35 divergence), 14.3° (Presidential Commission quorum), 20–27 (Life of a Bill), 34.3.3° (permanent Art. 26 immunity), 45 (non-justiciability), and 46–47 (referendum asymmetry).
  - **Starter eISB Acts XML**: Organisation of Working Time Act 1997 (41 sections), Residential Tenancies Act 2004 (202 sections), and Data Protection Act 2018 (232 sections) — **475 sections**, **800 proved-valid internal cross-references**, and **38 kernel-flagged reference candidates**.
  - **Live Oireachtas Bills**: Connected `api.oireachtas.ie/v1/legislation` (286 active Bills).
  - **Audit gate**: Verified `#print axioms` on all **28 theorems (0 custom axioms, 0 `sorry`)** and exported `results/faults.csv`, `results/summary.json`, and `results/index.html`.

## What's next
- Expand Act corpus across more eISB / LRC Revised Acts.
- Add 2-pass LLM logic-fault scanner (`reading` tier) for circular applicability and contradictory rules.
- Build live Oireachtas Bill linter mode against full Act index.

## How to run
```bash
./bin/dev
```

## Key decisions
- **100% direct official sources**: Fetch directly from `irishstatutebook.ie` and `api.oireachtas.ie` (no third-party data dependencies).
- **Zero custom axioms**: All judicial/factual determinations are explicit Lean parameters; CI enforces `#print axioms` only uses `propext`, `Classical.choice`, `Quot.sound`.
- **Mathlib-free core**: Keeps `lake build` fast (seconds on a laptop).
- **Three certainty tiers**: `proved` (Lean kernel), `mechanical` (structural/numbering check), `reading` (multi-pass semantic check, never labelled proved).
