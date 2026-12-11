# Project Status — lean-irish-law

## What's done
- Full end-to-end `./bin/dev` pipeline verified (`Build completed successfully (90 jobs)` in ~64s cold) and pushed to `SeanC818/lean-irish-law`:
  - **1,253 zero-axiom Lean 4 theorems** verified via `#print axioms` (`0` custom axioms, `0 sorry`).
  - **All 52 / 52 Articles of *Bunreacht na hÉireann*** accounted for by Lean's kernel (`IeLaw.Constitution.Registry.registry_matches_official_corpus_100_percent`), bilingual EN + GA with SHA-256 hashes, across 10 constitutional modules (`Bilingual`, `Corpus`, `Presidency`, `Oireachtas`, `Legislation`, `Emergency`, `Government`, `CourtsAndEU`, `Referendum`, `Theorems`, `Registry`).
  - **All 587 Consolidated LRC Revised Acts (1924–2025)** compiled and verified directly in Lean 4 across 20 parallel shards (`IeLaw/RevisedCorpus/Shard00..19.lean`) using O(1)-witnessed `CompactAct`:
    - **35,693 sections** (`3,052` repealed)
    - **38,096 live valid cross-references proved**
    - **1,330 broken/repealed cross-references proved** (`547` live → repealed + `783` live → missing)
  - **6 Enacted eISB XML Acts (`IeLaw/Acts/`)**: 2,376 sections, 4,289 cross-references proved, sequential `1..N` numbering proved.
  - **Live 2026 Oireachtas Bill Linter (`IeLaw/Bills/LiveLint.lean` & `PdfLint.lean`)**: 25 live Bills checked for Arts. 21.1.1° & 46.2° Dáil origination + 10 live 2026 Bill PDFs parsed with `pypdf` (`231` pre-enactment cross-references proved).
  - **Full-Corpus Fault Export & Showcase Dashboard (`results/index.html`, `results/faults.csv`, `results/summary.json`)**: 1,830 verified findings (`547` live→repealed refs, `783` missing refs, `399` pre-euro IR£ punts, `68` repeated-word typos, `31` duplicate section numbers, plus proved Constitution findings), searchable and filterable by family.
  - **GitHub Actions CI**: Added `.github/workflows/verify.yml` to run `lake build` and verify zero custom axioms on every push/PR.

## What's next
- Optional: enable GitHub Pages on `results/` (or flip repo public) when ready to publish the live demo.
- Optional: add a 2-pass LLM semantic reader (`reading` tier) for subtle non-syntactic contradictions across the 587 Revised Acts.
- Optional: add historical 1937–2019 Constitutional Amendment DAG replay from official Amendment Acts.

## How to run
```bash
./bin/dev
```

## Key decisions
- **100% direct official sources**: Pulls strictly from `irishstatutebook.ie`, `revisedacts.lawreform.ie`, and `api.oireachtas.ie`.
- **Zero custom axioms**: Every theorem audited by `#print axioms` (only `propext`, `Classical.choice`, `Quot.sound` allowed).
- **20-shard `CompactAct` architecture**: Verifies all 587 consolidated Revised Acts (35,693 sections) in ~64s on Apple Silicon with zero Mathlib overhead.
- **Three honesty tiers**: `proved` (Lean kernel), `mechanical` (deterministic check), `reading` (multi-pass semantic check).
