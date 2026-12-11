# lean-irish-law

End-to-end formal verification and structural linting of **Irish law** in **Lean 4**, built directly from official Irish State open-data sources:

- **Bunreacht na hÉireann (Constitution of Ireland)** — all 52 bilingual English & Irish articles (`irishstatutebook.ie/eli/cons/`)
- **All 587 Consolidated LRC Revised Acts (1924–2025)** — 35,962 sections with repealed-section annotations (`revisedacts.lawreform.ie`)
- **Whole-of-Ireland Cross-Act Citation Graph** — 2,491 non-saving cross-Act edges across all 587 consolidated Acts
- **2026 Irish Income Tax, USC & PRSI (Class A)** — exact integer-cent formalization of live Revenue.ie / TCA 1997 / Finance Act 2025 / Dept. of Social Protection rules
- **Everyday Irish Employment & Housing Statutes** — *Organisation of Working Time Act 1997* (ss. 11, 12, 13, 15, 19) & *Residential Tenancies Act 2004* (s. 66 non-default notice tables)
- **Enacted Acts of the Oireachtas & Live 2026 Bills** — ELI XML (`irishstatutebook.ie`), REST API & initiated Bill PDFs (`api.oireachtas.ie`), including live 2026 Bill → consolidated Revised Act section verification

> **Methodology, Proven-vs-Extracted Boundary & Disclaimer:** This is a research and software-engineering formalization — **not legal advice** and **not an official government or judicial determination**. Every theorem under `IeLaw.*` and `_private.IeLaw.*` passes a full-environment Lean 4 metaprogram audit (`tools/ci_check_all_axioms.lean`: **939** non-vacuous public + **826** private + **623** compiler-aux = **2,388** declarations audited, `0` custom axioms, `0 sorryAx`; standard Lean axioms `propext`, `Classical.choice`, `Quot.sound` only). Lean's kernel proves mathematical properties over our hand-written statutory models and proves both-endpoint graph consistency (source `inForce = true` and target `inForce = true/false`) over deterministically extracted official HTML/XML/PDF texts (with SHA-256 provenance). Under **Interpretation Act 2005 ss. 26(2)(f) & 27**, flagged citations to repealed sections are **data-verified candidates**, not adjudicated legal defects — some may remain legally operative via statutory re-enactment substitution. Explicit transitional savings (`results/transitional_savings.csv`), unresolved missing-section candidates (`results/missing_section_candidates.csv`), and historical pre-euro `£` text legally converted by the EMU Act 1998 / Fines Act 2010 (`results/unconverted_punt_text.csv`) are all excluded from `results/faults.csv`.

---

## Verified Baseline (`./bin/dev` — 104 Lake jobs, standard axioms only, 0 `sorry`)

| Metric | Verified Count |
|---|---:|
| **Hand-written core Lean 4 theorems** (Constitution, Tax, OWTA, RTA, Kernel) | **87** |
| **Non-vacuous public theorems audited** (`#print axioms`, zero empty-list fillers) | **826** (`939` incl. helpers; `2,388` total incl. private & compiler-aux) |
| ***Bunreacht na hÉireann* articles covered** (EN + GA, `52/52` °-clause parity) | **52 / 52** |
| **Consolidated LRC Revised Acts verified in Lean 4** (1924–2025, 20 shards) | **587** (`35,962` sections; `3,084` repealed) |
| **Non-overlapping cross-references verified in Lean 4** (both endpoints proved) | **28,115** *(6 enacted XML Acts' `4,289` refs tracked separately)* |
| **Graph-verified live → repealed candidates** (`336` intra-Act + `110` cross-Act; `38` transitional savings excluded) | **446** |
| **Flagged candidates exported** (`results/faults.csv`; `396` missing & `301` historical `£` separate) | **515** |
| **Live 2026 Oireachtas Bills linted** (`25` procedure + `10` PDFs + `20` in-corpus targets [`14` amendments, `6` citations]; `9` out-of-corpus targets disclosed) | **25** |

### Highlights
- **2026 Irish Tax & PRSI Policy Thresholds ([IncomeTax2026.lean](IeLaw/Tax/IncomeTax2026.lean)):**
  - `usc_dead_zone_every_cent_1300001_to_1308143` & `usc_first_recovery_cent_is_1308144`: Universally proves that under Ireland's deliberate €13,000 USC exemption threshold (standard rates; medical-card / over-70 reduced rates outside this fragment), **every cent** from €13,000.01 to €13,081.43 yields strictly less net annual pay than €13,000.00 (−€78.84 at €13,001; first recovery at €13,081.44).
  - `prsi_dept_worked_example_377` & `prsi_352_cliff_edge_oct2026`: Matches the Department of Social Protection's exact worked example (€377/wk @ 4.35% = €8.57 PRSI using half-up rounding and €352.01 credit base), and proves a **1-cent weekly raise** (€352.00 → €352.01) cuts weekly net pay by **−€3.30/week** (a −€171.60/year 52-week run-rate at the Oct 2026 4.35% rate; Jan–Sep 2026 uses 4.20%, −€2.77/wk).
  - `paye_net_is_globally_monotonic`: Proves PAYE income tax alone has zero cliff-edges for all `g₁ ≤ g₂`.
- **Everyday Irish Employment & Housing Law ([WorkingTime1997.lean](IeLaw/Statutes/WorkingTime1997.lean), [TenancyNotice.lean](IeLaw/Statutes/TenancyNotice.lean)):**
  - **OWTA 1997 s. 19(1) parameterized by employee's own working week & change-of-employment:** Proves that a steady 52-week part-timer (~26.25h/wk) has **zero cliff** at 1,365h (`s19_no_cliff_for_steady_part_timer`), whereas a **40h/week employee working part of the leave year without changing employment** jumps **+50h 49m** at 1,365h (`s19_cliff_for_part_year_full_timer`, noting s. 19(1A) certified sick-leave accrual separately), and changing employment excludes s. 19(1)(a) (`s19_changed_employment_blocks_method_a`). Connected directly to `within48hAvg`, proves max 13h days in a 4-calendar-month reference period is **63** (120 days) or **64** (122–123 days).
  - **RTA 2004 s. 66 (non-default notice tables; ss. 67/68 breach/default notices excluded):** Proves Tables 1 & 2 totality, monotonicity, strict `tenantNotice m < landlordNotice m` across all durations, and exact 2× doubling (224 vs. 112 days) at 8+ years.
- **Live 2026 Bill → Consolidated Revised Act Section Linter ([AmendmentLint.lean](IeLaw/Bills/AmendmentLint.lean)):**
  - Parses explicit Act citations and `"Principal Act"` / `"Act of YYYY"` aliases across 10 live 2026 Oireachtas Bill PDFs (`api.oireachtas.ie`), proving in Lean 4 that all **20** in-corpus targets (**14** amendment directives + **6** statutory citations) exist and are `inForce` across the 587 consolidated Revised Acts (`0` repealed; **9** additional references target Acts outside the 587 LRC Revised Acts and are disclosed separately).
- **Whole-of-Ireland Cross-Act Citation Graph ([Graph.lean](IeLaw/CrossAct/Graph.lean)):**
  - Proves on **both endpoints** (`src.inForce = true` and `tgt.inForce = true/false`) **2,381** valid cross-Act citations and **110** non-saving live sections citing **repealed** sections in *another* Act (e.g., *Consumer Credit Act 1995* s. 8J citing repealed *Central Bank Act 1942* s. 61 *"Copyright in coins"* instead of `6I`; *Central Bank Act 1942* s. 33AN citing repealed s. 20 of *Investment Funds, Companies and Miscellaneous Provisions Act 2006*; *Industrial Relations Act 1946* ss. 33A/42A/48A citing repealed ss. 11 & 16 of *National Minimum Wage Act 2000*).
- **Complete *Bunreacht na hÉireann* Suite (`52/52` articles + Reachability + Counterfactuals):**
  - Covers [Bilingual.lean](IeLaw/Constitution/Bilingual.lean), [Presidency.lean](IeLaw/Constitution/Presidency.lean), [Oireachtas.lean](IeLaw/Constitution/Oireachtas.lean), [Legislation.lean](IeLaw/Constitution/Legislation.lean), [Emergency.lean](IeLaw/Constitution/Emergency.lean), [Government.lean](IeLaw/Constitution/Government.lean), [CourtsAndEU.lean](IeLaw/Constitution/CourtsAndEU.lean), [Amendments.lean](IeLaw/Constitution/Amendments.lean), [Referendum.lean](IeLaw/Constitution/Referendum.lean), [Theorems.lean](IeLaw/Constitution/Theorems.lean), and [Registry.lean](IeLaw/Constitution/Registry.lean).
  - Includes faithful Art. 46.5° ordering (passage → Referendum → Presidential signature), *Riordan*/*Hanafin* non-justiciability of enacted constitutional amendments, Art. 25.3° same-day signing for Art. 24 Bills, fixed 60-seat Seanad threshold in Art. 27 petitions, end-to-end reachability witnesses from `.inDail`, 1937/1939/1941/2001 emergency & Art. 34.3.3° version counterexamples, Census 2022 Dáil bounds `[172, 257]`, and PR-STV Droop quota uniqueness.
- **Full Consolidated Statute Book (587 Revised Acts, `IeLaw/RevisedCorpus/Shard00..19.lean`):**
  - Proves both-endpoint validity for **25,037** unique intra-Act refs, **336** unique non-saving live → repealed candidates (`CompactAct.refTargetsRepealed`), and **396** unique absent candidates (`CompactAct.refAbsent`), emitting only non-vacuous theorems.
  - Also detects **68** LRC consolidated-text repeated-word anomalies (**43** clean prose + **25** adjacent to LRC `]` amendment-splice markers) and **1** LRC Schedule numbering anomaly (*European Parliament Elections Act 1997* Schedule 2 Rule `13` between Rules `112` and `114`).

---

## How to run

Prerequisites: [Lean 4 via `elan`](https://elan.lean-lang.org/) and `uv` (Python 3.12+). No `.env` variables or API keys are required.

```bash
./bin/dev
```

This runs the complete 8-stage pipeline end-to-end and outputs:
- Interactive demo dashboard: `results/index.html` (client-side JS explorers mirroring the Lean formulas; all 515 flagged rows searchable with exact 1:1 filter counts)
- Flagged candidates: `results/faults.csv` & `results/summary.json`
- Separated exclusions: `results/transitional_savings.csv`, `results/missing_section_candidates.csv`, and `results/unconverted_punt_text.csv`

GitHub Actions CI (`.github/workflows/verify.yml`) runs `lake build` followed by `lake env lean --run tools/ci_check_all_axioms.lean` to audit every single `IeLaw.*` and `_private.IeLaw.*` theorem on every push and pull request.

---

## Data Attribution

Official legislative text is sourced directly from:
- **electronic Irish Statute Book** (`irishstatutebook.ie`) — Oireachtas (Open Data) PSI Licence
- **Houses of the Oireachtas Open Data API** (`api.oireachtas.ie`) — Oireachtas (Open Data) PSI Licence
- **Law Reform Commission Revised Acts** (`revisedacts.lawreform.ie`) — Oireachtas (Open Data) PSI Licence & CC BY 4.0
