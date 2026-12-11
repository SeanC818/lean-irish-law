# Project Status — lean-irish-law

## What's done
- Initialized dedicated git repo at `/Users/seancarr/projects/lean-irish-law` (`main` branch, pushed to private `SeanC818/lean-irish-law`).
- Installed Lean 4 `v4.36.0` via `elan` (`lean-toolchain` pinned).
- Built and verified the full end-to-end `./bin/dev` pipeline (`Build completed successfully (38 jobs)` in ~23s cold):
  - **Bilingual *Bunreacht na hÉireann***: 52 EN + 52 GA articles fetched directly from `irishstatutebook.ie/eli/cons/`.
  - **Deep Constitutional Proofs (`IeLaw/Constitution/`)**: 30 zero-axiom theorems covering:
    - Art. 12.4.1° + Art. 25.5.4° Irish-vs-English age-35 divergence
    - Art. 14.3° Presidential Commission quorum
    - Arts. 20–27 Life of a Bill + Art. 26/27 60-day vs. 11-day timeline collision
    - Arts. 28.1 & 28.7 Cabinet composition (`≥ 5` TDs proved) + Arts. 28.10–28.11 caretaker continuity safety & proved non-liveness
    - Art. 28.3.3° Emergency Shield + Art. 15.5.2° death-penalty carve-out (current vs. 1937 counterexample) + Art. 15.5.1° non-survival
    - Art. 34.3.3° permanent Art. 26 immunity (post-1941 vs. 1937 counterexample)
    - Art. 45 non-justiciability quarantine & Arts. 46–47 referendum asymmetry
  - **Two-level chunked Lean 4 Kernel (`IeLaw/Kernel.lean`)**: O(1)-witnessed cross-reference verification (`refValidWitnessed_sound`) scaling cleanly to 1,448-section Acts with zero array-copy blowup.
  - **6 Flagship eISB Acts Verified (2,376 sections, 4,289 kernel-proved valid internal cross-references)**:
    - *Organisation of Working Time Act 1997* (41 sections, 62 refs)
    - *Planning and Development Act 2000* (277 sections, 465 refs)
    - *Residential Tenancies Act 2004* (202 sections, 274 refs)
    - *Companies Act 2014* (1,448 sections, 3,025 refs)
    - *Data Protection Act 2018* (232 sections, 229 refs)
    - *Consumer Rights Act 2022* (176 sections, 234 refs)
  - **Live Oireachtas Bill Linter (`IeLaw/Bills/LiveLint.lean`)**: Lints 25 live Bills from `api.oireachtas.ie` in Lean 4 against Arts. 21.1.1° & 46.2° origination rules and Art. 26 eligibility.
  - **Audit gate & interactive demo**: Verified `#print axioms` on all **49 theorems (0 custom axioms, 0 `sorry`)** and exported `results/faults.csv`, `results/summary.json`, and tabbed `results/index.html`.

## What's next
- **Scale to Law Reform Commission Revised Acts** (`revisedacts.lawreform.ie`) — where decades of amendments actually introduce real broken/repealed cross-references and duplicate/skipped numbers (e.g., Residential Tenancies Act 2004 Revised, Planning Act Revised).
- **Add live Bill PDF section/cross-reference linting** (download initiated Bill PDFs from `api.oireachtas.ie` and check internal cross-refs before enactment).
- **Add 2-pass LLM semantic/logic fault scanner (`reading` tier)** for circular applicability (`P ↔ ¬P`), contradictions, and figure mismatches across Revised Acts.

## How to run
```bash
./bin/dev
```

## Key decisions
- **100% direct official sources**: Fetch directly from `irishstatutebook.ie` and `api.oireachtas.ie` (no third-party data dependencies).
- **Zero custom axioms**: All judicial/factual determinations are explicit Lean parameters; CI enforces `#print axioms` only uses `propext`, `Classical.choice`, `Quot.sound`.
- **Mathlib-free core**: Keeps `lake build` fast (seconds on a laptop).
- **Three certainty tiers**: `proved` (Lean kernel), `mechanical` (structural/numbering check), `reading` (multi-pass semantic check, never labelled proved).
