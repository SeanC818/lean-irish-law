# Project Status — lean-irish-law

## What's done
- Full end-to-end `./bin/dev` pipeline verified (`Build completed successfully (54 jobs)` in ~19s cold) and pushed to `SeanC818/lean-irish-law`:
  - **66 zero-axiom Lean 4 theorems** verified via `#print axioms` (`0` custom axioms, `0 sorry`).
  - **Bilingual *Bunreacht na hÉireann***: 52 EN + 52 GA articles + 30 deep constitutional & kernel theorems (`Bilingual`, `Referendum`, `Legislation`, `Emergency`, `Government`, `Theorems`).
  - **6 Consolidated LRC Revised Acts (`IeLaw/Revised/`)**: 3,133 sections (222 repealed), **5,980 live cross-refs proved valid**, and **158 live-to-repealed/missing cross-refs proved broken** by Lean's kernel.
  - **6 Enacted eISB Acts (`IeLaw/Acts/`)**: 2,376 sections (including all 1,448 sections of *Companies Act 2014*), **4,289 cross-refs proved valid**, sequential `1..N` numbering proved.
  - **Live 2026 Oireachtas Bill Linter (`IeLaw/Bills/LiveLint.lean` & `PdfLint.lean`)**: 25 live Bills checked for Arts. 21.1.1° & 46.2° Dáil origination + 5 live 2026 Bill PDFs parsed with `pypdf` (**228 pre-enactment cross-refs proved in Lean 4**).
  - **Real Irish Law Fault Scanner (`tools/scan_logic.py`)**: 168 verified findings exported to `results/faults.csv`, `results/summary.json`, and interactive 5-tab `results/index.html` (152 live-to-repealed refs with repealing Act citations, 6 missing-section refs, 4 real repeated-word typos like `"the the Registrar"`, 4 unamended pre-euro IR£ punt amounts, plus 2 proved Constitution findings).

## What's next
- Scale `tools/fetch_revised.py` from 6 flagship Revised Acts to all ~600 LRC Revised Acts.
- Add optional batch 2-pass LLM semantic reader (`reading` tier) for subtle logical contradictions and circular definitions.
- Add GitHub Actions CI running `./bin/dev` on every push and publishing `results/index.html` to GitHub Pages.

## How to run
```bash
./bin/dev
```

## Key decisions
- **100% direct official sources**: Pulls strictly from `irishstatutebook.ie`, `revisedacts.lawreform.ie`, and `api.oireachtas.ie`.
- **Zero custom axioms**: Every theorem audited by `#print axioms` (only `propext`, `Classical.choice`, `Quot.sound` allowed).
- **Two-level chunked Lean 4 kernel**: O(1)-witnessed `ActDoc.getSection` scales cleanly to 1,878-section consolidated Acts in ~19s without Mathlib.
- **Three honesty tiers**: `proved` (Lean kernel), `mechanical` (deterministic check), `reading` (multi-pass semantic check).
