# lean-irish-law

End-to-end formal verification and structural linting of **Irish law** in **Lean 4**, built directly from official Irish State open-data sources:

- **Bunreacht na hÉireann (Constitution of Ireland)** — all 52 bilingual English & Irish articles (`irishstatutebook.ie/eli/cons/`)
- **All 587 Consolidated LRC Revised Acts (1924–2025)** — 35,962 sections with repealed-section annotations (`revisedacts.lawreform.ie`)
- **Whole-of-Ireland Cross-Act Citation Graph** — 2,500 cross-Act references across all 587 consolidated Acts
- **2026 Irish Income Tax, USC & PRSI (Class A)** — exact integer-cent formalization of live Revenue.ie / TCA 1997 / Finance Act 2025 rules
- **Enacted Acts of the Oireachtas & Live 2026 Bills** — ELI XML (`irishstatutebook.ie`) + REST API & initiated Bill PDFs (`api.oireachtas.ie`)

> **Methodology & Disclaimer:** This is a research and software-engineering formalization — **not legal advice** and **not an official government or judicial determination**. Every theorem passes Lean 4's `#print axioms` audit (`0` custom axioms, `0 sorry`). High-confidence verified faults (`results/faults.csv`) are kept strictly separate from unresolved missing-section parser candidates (`results/missing_section_candidates.csv`).

---

## Verified Baseline (`./bin/dev` — 96 Lake jobs, 0 custom axioms)

| Metric | Verified Count |
|---|---:|
| **Zero-axiom Lean 4 theorems** (`#print axioms` audited, `0 sorry`) | **1,265** |
| ***Bunreacht na hÉireann* articles covered** (EN + GA, `52/52` °-clause parity) | **52 / 52** |
| **Consolidated LRC Revised Acts verified in Lean 4** (1924–2025, 20 shards) | **587** |
| **Consolidated Revised Act sections verified** (`3,084` repealed) | **35,962** |
| **Total cross-references checked inside Lean 4's kernel** | **46,609** |
| **Kernel-proved live → repealed cross-references** (`552` intra-Act + `119` cross-Act) | **671** |
| **Verified findings exported** (`results/faults.csv`) | **1,150** |
| **Live 2026 Oireachtas Bills linted** (`25` procedure + `10` Bill PDFs, `231` refs proved) | **25** |

### Highlights
- **2026 Irish Tax Cliff-Edges Proved in Lean 4 ([IncomeTax2026.lean](IeLaw/Tax/IncomeTax2026.lean)):**
  - `usc_13000_cliff_edge`: Crossing the €13,000 USC exemption (€13,000 → €13,001, a **€1 raise**) drops net take-home pay from **€13,000.00** to **€12,921.16** (**−€78.84 loss**; `usc_dead_zone_persists_at_13081` proves an **€81 dead zone**).
  - `prsi_352_cliff_edge_oct2026`: At the Oct 2026 4.35% PRSI Class A rate, a **1-cent weekly raise** (€352.00 → €352.01) triggers €3.31/wk PRSI after the unindexed €12 credit (**−€3.30/week = −€171.60/year**).
  - `paye_net_is_globally_monotonic`: Proves PAYE income tax alone has zero cliff-edges for all `g₁ ≤ g₂`.
- **Whole-of-Ireland Cross-Act Citation Graph ([Graph.lean](IeLaw/CrossAct/Graph.lean)):**
  - Proves **2,381** valid cross-Act citations and **119** live sections citing **repealed** sections in *another* Act (e.g., *Central Bank Act 1942* s.33AN citing repealed s.20 of *Investment Funds, Companies and Miscellaneous Provisions Act 2005*; *Industrial Relations Act 1946* s.33A/42A/48A citing repealed s.11 & s.16 of *National Minimum Wage Act 2000*).
- **Complete *Bunreacht na hÉireann* Suite (`52/52` articles + "What-If" Amendment Impact):**
  - 62 core zero-axiom theorems across [Bilingual.lean](IeLaw/Constitution/Bilingual.lean), [Presidency.lean](IeLaw/Constitution/Presidency.lean), [Oireachtas.lean](IeLaw/Constitution/Oireachtas.lean), [Legislation.lean](IeLaw/Constitution/Legislation.lean), [Emergency.lean](IeLaw/Constitution/Emergency.lean), [Government.lean](IeLaw/Constitution/Government.lean), [CourtsAndEU.lean](IeLaw/Constitution/CourtsAndEU.lean), [Amendments.lean](IeLaw/Constitution/Amendments.lean), [Referendum.lean](IeLaw/Constitution/Referendum.lean), [Theorems.lean](IeLaw/Constitution/Theorems.lean), and [Registry.lean](IeLaw/Constitution/Registry.lean).
  - Includes Art. 12.4.1° English/Irish age-35 divergence, Census 2022 Dáil bounds `[172, 257]`, PR-STV Droop quota uniqueness, Art. 47.1 vs. 47.2 referendum asymmetry, Art. 26 → Art. 34.3.3° immunity (+ 1937 vs. 1941 counterexample), Art. 28.3.3° emergency shield + Art. 15.5.2° death-penalty carve-out (+ 1937 vs. 2001 counterexample), Art. 26/27 deadline collision, and the rejected **2013 Seanad Abolition** impact diff.
- **Full Consolidated Statute Book (587 Revised Acts, `IeLaw/RevisedCorpus/Shard00..19.lean`):**
  - **552** intra-Act live → repealed references, **70** repeated-word drafting typos in live statutes (e.g. *Central Bank Act 1942* s.5A `"the the Competition and Consumer Protection Commission"` ×8; *Companies Act 2014* s.782 `"the The Authority shall ] shall notify"` and s.823 `"the the Registrar"`), and **404** unamended pre-euro Irish punt (`£`) amounts.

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

GitHub Actions CI (`.github/workflows/verify.yml`) runs `lake build` and `#print axioms` on every push and pull request.

---

## Data Attribution

Official legislative text is sourced directly from:
- **electronic Irish Statute Book** (`irishstatutebook.ie`) — Oireachtas (Open Data) PSI Licence
- **Houses of the Oireachtas Open Data API** (`api.oireachtas.ie`) — Oireachtas (Open Data) PSI Licence
- **Law Reform Commission Revised Acts** (`revisedacts.lawreform.ie`) — Oireachtas (Open Data) PSI Licence & CC BY 4.0
