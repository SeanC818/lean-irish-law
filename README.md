# lean-irish-law

End-to-end formal verification and structural linting of **Irish law** in **Lean 4**, built directly from official Irish State open-data sources:

- **Bunreacht na hÉireann (Constitution of Ireland)** — all 52 bilingual English & Irish articles (`irishstatutebook.ie/eli/cons/`)
- **All 587 Consolidated LRC Revised Acts (1924–2025)** — 35,962 sections with repealed-section annotations (`revisedacts.lawreform.ie`)
- **Whole-of-Ireland Cross-Act Citation Graph** — 2,500 cross-Act references across all 587 consolidated Acts
- **2026 Irish Income Tax, USC & PRSI (Class A)** — exact integer-cent formalization of live Revenue.ie / TCA 1997 / Finance Act 2025 / Dept. of Social Protection rules
- **Everyday Irish Employment & Housing Statutes** — *Organisation of Working Time Act 1997* (ss. 11, 12, 13, 15, 19) & *Residential Tenancies Act 2004* (s. 66 notice tables)
- **Enacted Acts of the Oireachtas & Live 2026 Bills** — ELI XML (`irishstatutebook.ie`), REST API & initiated Bill PDFs (`api.oireachtas.ie`), including live 2026 Bill → consolidated Revised Act section-level amendment verification

> **Methodology, Proven-vs-Extracted Boundary & Disclaimer:** This is a research and software-engineering formalization — **not legal advice** and **not an official government or judicial determination**. Every theorem under `IeLaw.*` passes a full-environment Lean 4 metaprogram audit (`tools/ci_check_all_axioms.lean`: **2,604** declarations audited, `0` custom axioms, `0 sorryAx`). Lean's kernel proves structural and statutory properties over deterministically extracted official HTML/XML/PDF texts (with SHA-256 provenance). Under **Interpretation Act 2005 ss. 26(2)(f) & 27**, some live references to repealed provisions may remain legally operative via statutory saving or re-enactment substitution; explicit transitional savings are tagged, and verified findings (`results/faults.csv`, deduplicated 1:1 with Lean) are kept strictly separate from unresolved missing-section candidates (`results/missing_section_candidates.csv`).

---

## Verified Baseline (`./bin/dev` — 104 Lake jobs, 0 custom axioms, 0 `sorry`)

| Metric | Verified Count |
|---|---:|
| **Total `IeLaw.*` theorems audited** (`tools/ci_check_all_axioms.lean`, `0 sorryAx`) | **2,604** (`1,873` public) |
| ***Bunreacht na hÉireann* articles covered** (EN + GA, `52/52` °-clause parity) | **52 / 52** |
| **Consolidated LRC Revised Acts verified in Lean 4** (1924–2025, 20 shards) | **587** |
| **Consolidated Revised Act sections verified** (`3,084` repealed) | **35,962** |
| **Unique cross-references proved inside Lean 4's kernel** (deduplicated 1:1) | **33,726** |
| **Kernel-proved unique live → repealed bugs** (`410` intra-Act + `119` cross-Act) | **529** |
| **Verified findings exported** (`results/faults.csv`; `539` missing candidates separate) | **1,007** |
| **Live 2026 Oireachtas Bills linted** (`25` procedure + `10` PDFs + `20` Revised-Act targets) | **25** |

### Highlights
- **2026 Irish Tax & PRSI Proofs ([IncomeTax2026.lean](IeLaw/Tax/IncomeTax2026.lean)):**
  - `usc_dead_zone_every_cent_1300001_to_1308143` & `usc_first_recovery_cent_is_1308144`: Universally proves that **every cent** from €13,000.01 to €13,081.43 yields strictly less net annual pay than €13,000.00 (−€78.84 at €13,001; first recovery at €13,081.44).
  - `prsi_dept_worked_example_377` & `prsi_352_cliff_edge_oct2026`: Matches the Department of Social Protection's exact worked example (€377/wk @ 4.35% = €8.57 PRSI using half-up rounding and €352.01 credit base), and proves a **1-cent weekly raise** (€352.00 → €352.01) cuts weekly net pay by **−€3.30/week (−€171.60/year)**.
  - `paye_net_is_globally_monotonic`: Proves PAYE income tax alone has zero cliff-edges for all `g₁ ≤ g₂`.
- **Everyday Irish Employment & Housing Law ([WorkingTime1997.lean](IeLaw/Statutes/WorkingTime1997.lean), [TenancyNotice.lean](IeLaw/Statutes/TenancyNotice.lean)):**
  - `s19_1365h_cliff`: Proves that under *Organisation of Working Time Act 1997* s. 19(1), working **+1 minute** (1,364h 59m → 1,365h) increases statutory paid annual leave by **+50 hours 48 minutes** (from 109h 11m at 8% to 160h 00m for 4 workweeks). Also proves the 35-hour weekly+daily rest rule, the 62-day cap on 13-hour shifts in a 4-month reference period, and s. 12(4) end-of-day break exclusion.
  - `landlord_notice_strictly_exceeds_tenant` & `at_8_years_landlord_notice_is_double_tenant`: Formalizes *Residential Tenancies Act 2004* s. 66 Tables 1 & 2, proving totality, monotonicity, strict `tenantNotice m < landlordNotice m` across all durations, and exact 2× doubling (224 vs. 112 days) at 8+ years.
- **Live 2026 Bill → Consolidated Revised Act Amendment Linter ([AmendmentLint.lean](IeLaw/Bills/AmendmentLint.lean)):**
  - Parses explicit Act citations and `"Principal Act"` / `"Act of YYYY"` aliases from live 2026 Oireachtas Bill PDFs (`api.oireachtas.ie`) and proves in Lean 4's kernel that all **20** targeted sections across our 587 consolidated Revised Acts currently exist and are `inForce` (`0` targeting repealed sections).
- **Whole-of-Ireland Cross-Act Citation Graph ([Graph.lean](IeLaw/CrossAct/Graph.lean)):**
  - Proves **2,381** valid cross-Act citations and **119** live sections citing **repealed** sections in *another* Act (e.g., *Central Bank Act 1942* s. 33AN citing repealed s. 20 of *Investment Funds, Companies and Miscellaneous Provisions Act 2005*; *Industrial Relations Act 1946* ss. 33A/42A/48A citing repealed ss. 11 & 16 of *National Minimum Wage Act 2000*).
- **Complete *Bunreacht na hÉireann* Suite (`52/52` articles + Reachability + Counterfactuals):**
  - 83 core zero-axiom theorems across [Bilingual.lean](IeLaw/Constitution/Bilingual.lean), [Presidency.lean](IeLaw/Constitution/Presidency.lean), [Oireachtas.lean](IeLaw/Constitution/Oireachtas.lean), [Legislation.lean](IeLaw/Constitution/Legislation.lean), [Emergency.lean](IeLaw/Constitution/Emergency.lean), [Government.lean](IeLaw/Constitution/Government.lean), [CourtsAndEU.lean](IeLaw/Constitution/CourtsAndEU.lean), [Amendments.lean](IeLaw/Constitution/Amendments.lean), [Referendum.lean](IeLaw/Constitution/Referendum.lean), [Theorems.lean](IeLaw/Constitution/Theorems.lean), and [Registry.lean](IeLaw/Constitution/Registry.lean).
  - Includes non-vacuous end-to-end reachability witnesses from `.inDail` for every lawful Bill route (ordinary, Money Bill, urgent Art. 24 + extension, Art. 26 clearance → permanent Art. 34.3.3° immunity, Art. 27 → Art. 47.2° referendum veto, and Art. 46–47 amendment), 1937/1939/1941/2001/2013 historical timeline proofs, Art. 12.4.1° English/Irish age-35 divergence, Census 2022 Dáil bounds `[172, 257]`, and PR-STV Droop quota uniqueness.
- **Full Consolidated Statute Book (587 Revised Acts, `IeLaw/RevisedCorpus/Shard00..19.lean`):**
  - Separately proves `valid_refs_proved` (**25,737** unique valid refs), `repealed_refs_proved` (**410** unique live → repealed refs via witnessed `CompactAct.refTargetsRepealed`), and `absent_refs_proved` (**539** unique missing-section candidates).
  - Also detects **68** verified repeated-word drafting typos in live statutes (e.g. *Companies Act 2014* s. 782 `"the The Authority shall ] shall notify"`; *Central Bank Act 1942* s. 5A `"the the Competition and Consumer Protection Commission"` ×8), **1** genuine LRC section numbering typo (*European Parliament Elections Act 1997* sequence `112 → 13 → 114`), and **404** unamended pre-euro Irish punt (`£`) figures.

---

## How to run

Prerequisites: [Lean 4 via `elan`](https://elan.lean-lang.org/) and `uv` (Python 3.12+). No `.env` variables or API keys are required.

```bash
./bin/dev
```

This runs the complete 8-stage pipeline end-to-end and outputs:
- Interactive demo dashboard: `results/index.html` (auto-deployable via `.github/workflows/pages.yml`)
- Verified findings: `results/faults.csv` & `results/summary.json`
- Unverified missing-section candidates (kept strictly separate): `results/missing_section_candidates.csv`

GitHub Actions CI (`.github/workflows/verify.yml`) runs `lake build` followed by `lake env lean --run tools/ci_check_all_axioms.lean` to audit every single theorem under `IeLaw.*` on every push and pull request.

---

## Data Attribution

Official legislative text is sourced directly from:
- **electronic Irish Statute Book** (`irishstatutebook.ie`) — Oireachtas (Open Data) PSI Licence
- **Houses of the Oireachtas Open Data API** (`api.oireachtas.ie`) — Oireachtas (Open Data) PSI Licence
- **Law Reform Commission Revised Acts** (`revisedacts.lawreform.ie`) — Oireachtas (Open Data) PSI Licence & CC BY 4.0
