# Project Status — lean-irish-law

## What's done
- Publication-grade, anti-slop audited 8-stage `./bin/dev` pipeline verified (`Build completed successfully (104 jobs)`) and pushed to `SeanC818/lean-irish-law`:
  - **Full-Environment Axiom Gate (`tools/ci_check_all_axioms.lean`)**: Audits all **2,388** theorems under `IeLaw.*` and `_private.IeLaw.*` (**939** non-vacuous public, **826** private, **623** compiler-aux; **87** hand-written core theorems) — `0` custom axioms, `0 sorryAx` (standard Lean axioms only). Wired into `.github/workflows/verify.yml`.
  - **Both-Endpoint Kernel Verification (`IeLaw/Kernel.lean`, `IeLaw/RevisedCorpus/*`, `IeLaw/CrossAct/Graph.lean`)**: Lean proves BOTH `src.inForce = true` and `tgt.inForce = true/false` across **28,115** non-overlapping cross-references (zero double-counting with the 6 enacted XML Acts; zero empty-list vacuous theorems).
  - **Parser & Anti-Slop Hardening (`tools/fetch_revised.py`, `tools/scan_logic.py`, `tools/scan_cross_act.py`, `tools/lint_bill_amendments.py`)**:
    - Fixed spaced-parenthesis & parenthetical external-Act leaks (`section 18( a ) of the Interpretation Act 2005`, `of the Principal Act`, `of the Act of YYYY`).
    - Excluded **38** explicit transitional saving clauses (`results/transitional_savings.csv`) and **301** historical pre-euro `£` figures legally converted by EMU Act 1998 / Fines Act 2010 (`results/unconverted_punt_text.csv`) from `results/faults.csv`.
    - Split **68** LRC consolidated-text repeated-word anomalies into **43** clean prose vs. **25** LRC `]` splice artifacts, and labelled `results/faults.csv` honestly (`graph_verified` candidates under Interpretation Act 2005 ss. 26–27).
    - Split live 2026 Bill targets into **14** amendment directives + **6** statutory citations (`20` in-corpus) and disclosed **9** out-of-corpus targets transparently.
  - **Legal Fidelity Upgrades (`IeLaw/Statutes/WorkingTime1997.lean`, `IeLaw/Constitution/{Legislation,Theorems,Emergency,Amendments}.lean`)**:
    - Parameterized OWTA 1997 s. 19 by employee's own `workingWeekMin` & `changedEmployment` (proving zero cliff for steady part-timers and the narrow +50h 49m jump for part-year 40h/wk employees), and connected s. 15 13h-day limits directly to `within48hAvg` over real 120–123 day 4-month spans.
    - Fixed Art. 46.5° ordering (passage → Referendum → signature), *Riordan*/*Hanafin* non-justiciability of enacted amendments, fixed 60-seat Seanad in Art. 27 petitions, unified `EmergencyState.version` + 1941 continuation fields, and confirmed Art. 25.3° same-day signing verbatim against official *Bunreacht* text.
  - **Demo UX Fix (`results/index.html`)**: Renders all **515** flagged rows with exact 1:1 filter counts (fixing the earlier `[:450]` truncation that hid intra-Act rows), explicitly notes JS formula mirrors and `standard axioms`, and adds a normal-week toggle to the OWTA 1997 widget.

## What's next
- Decide on GitHub Pages (`.github/workflows/pages.yml`): either switch to manual `workflow_dispatch` while private, or enable GitHub Pages / flip repo public to publish `https://seanc818.github.io/lean-irish-law/`.

## How to run
```bash
./bin/dev
```
