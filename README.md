# lean-irish-law

End-to-end formal verification and structural linting of **Irish law** in **Lean 4**, built directly from official Irish State open-data sources:

- **Bunreacht na hÉireann (Constitution of Ireland)** — 24 articles with active executable/parameterized Lean rules & theorems; all 52 bilingual articles indexed with verbatim excerpts and full-text SHA-256 digests (`irishstatutebook.ie/eli/cons/`)
- **All 587 Consolidated LRC Revised Acts (1924–2025)** — 35,809 body sections with 3-state status (`inForce`, `repealed`, `uncommenced`) and LRC Editorial Note (E-note) extraction (`revisedacts.lawreform.ie`)
- **Whole-of-Ireland Cross-Act Citation Graph** — 2,245 valid cross-Act citations + 76 non-saving live → repealed candidates across all 587 consolidated Acts
- **2026 Irish Income Tax, USC & PRSI (Class A)** — exact integer-cent formalization of live Revenue.ie / TCA 1997 / Finance Act 2025 / Dept. of Social Protection rules
- **Everyday Irish Employment & Housing Statutes** — *Organisation of Working Time Act 1997* (complete 3-limb s. 19(1)(a)–(c) annual leave + ss. 11, 12, 13, 15(1)(a)) & *Residential Tenancies Act 2004* (s. 66 Tables 1 & 2)
- **Enacted Acts of the Oireachtas & 2026 Bill Snapshot** — ELI XML (`irishstatutebook.ie`) + Oireachtas REST API & initiated Bill PDFs (`api.oireachtas.ie`, 2026-12-11 snapshot of first 25 current Bills / 10 PDFs)

> **Methodology, Proven-vs-Extracted Boundary & Disclaimer:** Research and software-engineering formalization — **not legal advice** and **not an official government or judicial determination**. Every theorem and definition across all compiled `IeLaw.*` modules passes a module-indexed Lean 4 axiom gate (`tools/ci_check_all_axioms.lean`: **2,372** theorems [`831` public, `819` private, `722` compiler-aux] + **3,975** definitions audited; `0` custom axioms, `0 sorryAx`; standard Lean axioms `propext`, `Classical.choice`, `Quot.sound` only). Lean's kernel proves mathematical properties over our hand-written statutory models and verifies internal consistency of extracted 3-state tables built deterministically from official HTML/XML/PDF texts (`data/` is gitignored; `./bin/dev` reproduces everything from official sources). Under **Interpretation Act 2005 ss. 26(2)(f) & 27**, flagged citations to repealed sections are **data-verified candidates**, not adjudicated legal defects. Explicit transitional savings (`results/transitional_savings.csv`), LRC Editorial Notes resolving re-enactments (`results/resolved_by_reenactment.csv`), references to uncommenced provisions (`results/uncommenced_references.csv`), unresolved missing-section candidates (`results/missing_section_candidates.csv`), and historical pre-euro `£` text legally converted by EMU Act 1998 / Fines Act 2010 (`results/unconverted_punt_text.csv`) are all kept separate from `results/faults.csv`.

---

## Verified Baseline (`./bin/dev` — 104 Lake jobs, standard axioms only, 0 `sorry`)

| Metric | Verified Count |
|---|---:|
| **Hand-written core Lean 4 theorems** (Constitution, Tax, OWTA, RTA, Kernel) | **82** |
| **Total declarations audited by CI axiom+definition gate** (`IeLaw.*` modules) | **2,372** theorems (`831` public, `819` private, `722` compiler-aux) + **3,975** defs |
| ***Bunreacht na hÉireann* coverage** (`Registry.lean`; `52/52` Python °-clause parity stat) | **24** formalized in Lean / **52** bilingual articles indexed |
| **Consolidated LRC Revised Acts ingested** (1924–2025, 20 shards) | **587** (`528` w/ non-empty ref proofs; `35,809` body sections: `2,843` repealed, `238` uncommenced) |
| **Valid non-overlapping two-endpoint refs verified in Lean 4** | **28,863** (`26,457` Revised + `2,245` Cross-Act + `161` Bill PDFs; `3,357` enacted XML refs separate) |
| **Flagged both-endpoint live → repealed candidates** (excl. `49` savings, `7` LRC E-notes, `25` uncommenced) | **419** (`343` intra-Act + `76` cross-Act) |
| **Flagged candidates in `results/faults.csv`** (excl. `363` missing & `297` historical `£`) | **480** (`419` repealed candidates + `61` LRC text anomalies [`8` clean prose, `53` LRC splices]) |
| **2026 Bill snapshot linted** (first 25 current Bills; 10 PDFs) | **22** in-corpus targets verified `.inForce` (`15` amendments, `7` citations; `7` out-of-corpus disclosed) |

### Highlights
- **2026 Irish Tax & PRSI Policy Thresholds ([IncomeTax2026.lean](IeLaw/Tax/IncomeTax2026.lean)):**
  - `usc_dead_zone_every_cent_1300001_to_1308143` & `usc_first_recovery_cent_is_1308144`: Universally proves that under Ireland's deliberate €13,000 USC exemption threshold (standard rates; medical-card / over-70 reduced rates outside this fragment), **every cent** from €13,000.01 to €13,081.43 yields strictly less net annual pay than €13,000.00 (−€78.84 at €13,001; model breakeven €13,081.44 under per-band floor truncation; exact/half-up breakeven €13,081.45).
  - `prsi_dept_worked_example_377`, `prsi_352_cliff_edge_oct2026`, & `prsi_credit_first_exhausted_at_42398`: Matches the Department of Social Protection's exact worked example (€377/wk @ 4.35% = €8.57 PRSI), proves the €352.00 → €352.01 weekly cliff (−€3.30/wk at Oct 2026 4.35% rate; −€2.77/wk at Jan–Sep 2026 4.20% rate), and proves the tapered €12 PRSI credit first hits €0.00 at **€423.98/wk** (€0.01 at €423.97/wk under half-up cent rounding).
  - `paye_net_is_globally_monotonic`: Proves PAYE income tax alone has zero cliff-edges for all `g₁ ≤ g₂`.
- **Everyday Irish Employment & Housing Law ([WorkingTime1997.lean](IeLaw/Statutes/WorkingTime1997.lean), [TenancyNotice.lean](IeLaw/Statutes/TenancyNotice.lean)):**
  - **Complete 3-limb OWTA 1997 s. 19(1)(a)–(c) + greatest-entitlement proviso:** Proves steady 52-week part-timers (~26.25h/wk) have **zero cliff** at 1,365h for any month count (`s19_no_cliff_for_steady_part_timer`); with 9 qualifying months (≥ 117h), method `(b)` grants 120h and narrows the 1,365h jump to 40h (`s19_method_b_beats_c_for_9_months`); the +50h 49m jump occurs specifically for a 40h/wk part-year employee with ≤ 8 qualifying months and no change of employment (`s19_cliff_when_at_most_8_qualifying_months`, noting s. 19(1A) certified sick-leave separately); and changing jobs blocks `(a)` while preserving `(b)` (`s19_changed_employment_still_allows_method_b`). Connected directly to `within48hAvg`, proves max 780-min non-rest days in s. 15(1)(a)'s 4 calendar months is **63** (120–121d) or **64** (122–123d).
  - **RTA 2004 s. 66 (standard Tables 1 & 2, non-default notice; excluding s. 66(2B)–(2C) student-specific accommodation 28-day rule, s. 66(3)/s. 69, and ss. 67/68 default notices):** Proves totality, monotonicity, strict `tenantNotice m < landlordNotice m` across all durations, and exact 2× doubling (224 vs. 112 days) at 8+ years.
- **2026 Bill Snapshot → Consolidated Revised Act Target Check ([AmendmentLint.lean](IeLaw/Bills/AmendmentLint.lean)):**
  - Parses operative body text (skipping Tables of Contents) of 10 cached 2026 Oireachtas Bill PDFs (`api.oireachtas.ie`), resolving explicit Act citations, `"Principal Act"` / `"Act of YYYY"` aliases, and inverted `"Act of YYYY is amended in section X"` syntax. Verifies target-side `.inForce` status for **22** in-corpus targets (**15** amendment directives + **7** citations; `0` repealed, `0` uncommenced; **7** out-of-corpus targets disclosed separately).
- **Whole-of-Ireland Cross-Act Citation Graph ([Graph.lean](IeLaw/CrossAct/Graph.lean)):**
  - Verifies **2,245** valid cross-Act citations and **76** non-saving live sections citing **repealed** sections in *another* Act (e.g., *Consumer Credit Act 1995* s. 8J citing repealed *Central Bank Act 1942* s. 61 *"Copyright in coins"*, repealed 1951; *Central Bank Act 1942* s. 33AN citing repealed s. 20 of *Investment Funds, Companies and Miscellaneous Provisions Act 2006*).
- ***Bunreacht na hÉireann* Suite (`24` formalized articles / `52` indexed + Counterfactuals):**
  - Covers [Bilingual.lean](IeLaw/Constitution/Bilingual.lean), [Presidency.lean](IeLaw/Constitution/Presidency.lean), [Oireachtas.lean](IeLaw/Constitution/Oireachtas.lean), [Legislation.lean](IeLaw/Constitution/Legislation.lean), [Emergency.lean](IeLaw/Constitution/Emergency.lean), [Government.lean](IeLaw/Constitution/Government.lean), [CourtsAndEU.lean](IeLaw/Constitution/CourtsAndEU.lean), [Amendments.lean](IeLaw/Constitution/Amendments.lean), [Referendum.lean](IeLaw/Constitution/Referendum.lean), [Theorems.lean](IeLaw/Constitution/Theorems.lean), and [Registry.lean](IeLaw/Constitution/Registry.lean).
  - Includes Art. 46.5° ordering (passage → Referendum → signature), *Riordan*/*Finn* substantive non-justiciability of enacted amendments, Art. 25.3° same-day signing for Art. 24 Bills, fixed 60-seat Seanad in Art. 27 petitions, bounded Art. 12.10 impeachment, Art. 35.4° grounds, prior-conflict-gated post-1941 Art. 28.3.3° continuation (`resolutions_alone_without_conflict_cannot_activate_shield`), Census 2022 Dáil bounds `[172, 257]`, and PR-STV Droop quota uniqueness.

---

## How to run

Prerequisites: [Lean 4 via `elan`](https://elan.lean-lang.org/) and `uv` (Python 3.12+). No `.env` variables or API keys are required.

```bash
./bin/dev
```

This runs the complete 8-stage pipeline end-to-end and outputs:
- Interactive dashboard: `results/index.html` (client-side JS mirrors of the Lean formulas; all 480 flagged rows searchable with exact 1:1 filter counts)
- Flagged candidates: `results/faults.csv` & `results/summary.json`
- Separated exclusions: `results/transitional_savings.csv`, `results/resolved_by_reenactment.csv`, `results/uncommenced_references.csv`, `results/missing_section_candidates.csv`, and `results/unconverted_punt_text.csv`

GitHub Actions CI (`.github/workflows/verify.yml`) runs `lake build` followed by `lake env lean --run tools/ci_check_all_axioms.lean` on every push and pull request; `.github/workflows/pages.yml` deploys `results/` on manual dispatch only after passing verification.

---

## Data Attribution

Official legislative text is sourced directly from:
- **electronic Irish Statute Book** (`irishstatutebook.ie`) — Oireachtas (Open Data) PSI Licence
- **Houses of the Oireachtas Open Data API** (`api.oireachtas.ie`) — Oireachtas (Open Data) PSI Licence
- **Law Reform Commission Revised Acts** (`revisedacts.lawreform.ie`) — Oireachtas (Open Data) PSI Licence & CC BY 4.0
