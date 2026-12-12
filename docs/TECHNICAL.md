# Technical Architecture & Verified Baseline

This document collects the technical details, full proof inventory, pipeline stages, and data-separation rules behind `lean-irish-law`. For the plain-English overview, see [`README.md`](../README.md).

> **Proven-vs-Extracted Boundary:** Lean's kernel proves mathematical properties over our hand-written statutory models and verifies internal consistency of extracted 3-state tables built deterministically from official HTML, XML, JSON, and PDF texts. Parsing happens in Python outside the Lean kernel. Under **Interpretation Act 2005 ss. 26(2)(f) & 27**, flagged citations to repealed sections are **data-verified candidates**, not adjudicated legal defects.

---

## Verified Baseline

Baseline verified by `./bin/dev` and CI (`.github/workflows/verify.yml`: `104` Lake build jobs, standard Lean axioms `propext`, `Classical.choice`, and `Quot.sound` only, `0` custom axioms, `0 sorryAx`). All corpus and candidate counts match [`results/summary.json`](../results/summary.json).

| Metric | Verified Count |
|---|---:|
| **Hand-written core Lean 4 theorems** (Constitution, Tax, OWTA, RTA, Kernel) | **82** |
| **Total declarations audited by CI axiom+definition gate** (`IeLaw.*` modules) | **2,372** theorems (`831` public, `819` private, `722` compiler-aux) + **3,975** definitions |
| ***Bunreacht na hÉireann* coverage** (`Registry.lean`; `52/52` Python °-clause parity stat) | **24** articles with Lean rules (from a single clause up) / **52** bilingual articles indexed |
| **Consolidated LRC Revised Acts ingested** (1924–2025, 20 shards) | **587** (`528` with non-empty reference proofs; **35,809** body sections: `32,728` in force, `2,843` repealed, `238` uncommenced) |
| **Valid non-overlapping two-endpoint refs verified in Lean 4** | **28,863** (`26,457` Revised Acts + `2,245` Cross-Act + `161` Bill PDFs; `3,357` enacted XML refs in `6` Acts checked separately) |
| **Flagged both-endpoint live → repealed candidates** | **419** (`343` intra-Act + `76` cross-Act) |
| **Flagged candidates in `results/faults.csv`** | **480** (`419` repealed-reference candidates + `61` LRC wording candidates: `8` clean prose, `53` LRC amendment splices) |
| **2026 Bill snapshot linted** (2026-12-11 snapshot: first 25 current Bills; 10 PDFs) | **22** in-corpus targets verified `.inForce` (`15` amendment directives, `7` plain citations; `0` repealed, `0` uncommenced; `7` out-of-corpus disclosed) |

---

## 8-Stage Pipeline (`bin/dev`)

`./bin/dev` reproduces the full corpus, proofs, axiom gate, and exported outputs from official sources (`data/` is gitignored):

| Stage | Scripts / Commands | Purpose |
|---:|---|---|
| **1/8** | `tools/fetch_constitution.py`, `tools/fetch_acts.py`, `tools/fetch_revised.py`, `tools/fetch_bills.py` | Fetch official Irish legislative texts from `irishstatutebook.ie`, `revisedacts.lawreform.ie`, and `api.oireachtas.ie`. |
| **2/8** | `tools/audit_bilingual.py`, `tools/lint_bill.py`, `tools/lint_bill_pdf.py`, `tools/lint_bill_amendments.py` | Verify verbatim EN/GA constitutional excerpts and °-clause parity; lint 2026 Bill metadata, PDFs, and amendment directives. |
| **3/8** | `tools/gen_lean.py` | Generate `IeLaw/Constitution/Corpus.lean` and the 6 enacted XML Act modules under `IeLaw/Acts/`. |
| **4/8** | `tools/gen_revised_corpus.py` | Generate 20 parallel Lean 4 shards (`IeLaw/RevisedCorpus/Shard00.lean`–`Shard19.lean`) covering all 587 ingested LRC Revised Acts. |
| **5/8** | `tools/scan_cross_act.py` | Build the whole-of-Ireland cross-Act citation graph in `IeLaw/CrossAct/Graph.lean`. |
| **6/8** | `tools/scan_logic.py` | Scan all 587 consolidated Revised Acts for live → repealed references, LRC wording slips, and separated exclusions. |
| **7/8** | `lake build` | Compile and kernel-check all Lean 4 modules (`IeLaw.*`). |
| **8/8** | `lake env lean --run tools/ci_check_all_axioms.lean`, `tools/audit.py` | Run the module-indexed axiom+definition gate and export `results/summary.json`, CSVs, and `results/index.html`. |

Shared regex and citation-parsing helpers live in [`tools/law_patterns.py`](../tools/law_patterns.py).

---

## Module & Proof Inventory

### 1. Core Kernel ([`IeLaw/Kernel.lean`](../IeLaw/Kernel.lean))
- Defines the 3-state section status (`inForce`, `repealed`, `uncommenced`) and `CompactAct` soundness theorems:
  - `CompactAct.refValid_sound` — both source and target sections exist and are `.inForce`.
  - `CompactAct.refTargetsRepealed_sound` — source is `.inForce`, target is `.repealed`, and no `.inForce` section with the same number exists in that Act.

### 2. 2026 Irish Income Tax, USC & PRSI ([`IeLaw/Tax/IncomeTax2026.lean`](../IeLaw/Tax/IncomeTax2026.lean))
Exact integer-cent formalisation of 2026 Revenue.ie / TCA 1997 / Finance Act 2025 / Dept. of Social Protection rules for a single PAYE employee (standard USC rates: `0.5%` to `€12,012`, `2%` to `€28,700`, `3%` to `€70,044`, `8%` above; PAYE: `20%` to `€44,000`, `40%` above, with `€2,000 + €2,000` credits; reduced medical-card / over-70 USC rates and employer PRSI are outside this model):
- `usc_13000_cliff_edge`: Proves `€13,000.00` yields `€13,000.00` net while `€13,001.00` yields `€12,921.16` net (`€79.84` USC; `−€78.84` net change).
- `usc_dead_zone_every_cent_1300001_to_1308143` & `usc_first_recovery_cent_is_1308144`: Universally proves that **every cent** from `€13,000.01` to `€13,081.43` yields strictly less net annual pay than `€13,000.00`; model breakeven is `€13,081.44` under per-band floor truncation (exact/half-up breakeven `€13,081.45`).
- `prsi_dept_worked_example_377`: Reproduces the Department of Social Protection's 2026 worked example (`€377.00/wk` at `4.35%` → `€16.40` gross PRSI minus `€7.83` credit = `€8.57` net PRSI).
- `prsi_352_cliff_edge_oct2026` & `prsi_352_cliff_edge_jan2026`: Proves the `€352.00` → `€352.01` weekly cliff on reckonable earnings (`−€3.30/wk` or `−€171.60` over 52 weeks at the Oct 2026 `4.35%` rate; `−€2.77/wk` at the Jan–Sep 2026 `4.20%` rate).
- `prsi_credit_first_exhausted_at_42398`: Proves the tapered `€12` weekly PRSI credit (`1/6` taper above `€352.01`, half-up cent rounding) is `€0.01` at `€423.97/wk` and first hits `€0.00` at `€423.98/wk`.
- `paye_net_is_globally_monotonic`: Proves PAYE income tax alone has zero cliff-edges for all `g₁ ≤ g₂`.

### 3. Everyday Irish Employment & Housing Statutes
- **Organisation of Working Time Act 1997 ([`IeLaw/Statutes/WorkingTime1997.lean`](../IeLaw/Statutes/WorkingTime1997.lean)):**
  - Complete 3-limb s. 19(1)(a)–(c) annual leave plus the greatest-entitlement proviso and four-week cap (`s19_never_exceeds_four_working_weeks`).
  - `s19_no_cliff_for_steady_part_timer`: Steady 52-week part-timers (`26¼h/wk`) have **zero cliff** at 1,365h (`105h` at both 1,364h and 1,365h) for any month count.
  - `s19_method_b_beats_c_for_9_months`: With 9 qualifying months (`≥117h` each), method `(b)` grants `120h`, narrowing the 1,365h jump for a 40h/wk worker to `+40h` (`120h → 160h`).
  - `s19_cliff_when_at_most_8_qualifying_months`: For a 40h/wk part-year employee with `≤8` qualifying months and no change of employment, the last minute up to 1,365h adds `+50h 49m` (`109h 11m → 160h`). *(Certified sick-leave accrual under s. 19(1A) is noted separately, not modelled.)*
  - `s19_changed_employment_still_allows_method_b`: Changing jobs blocks method `(a)` while preserving method `(b)`.
  - Connected to `within48hAvg` (ss. 11, 12, 13, 15(1)(a)): proves max 780-minute non-rest days in s. 15(1)(a)'s 4 calendar months is **63** (120–121d) or **64** (122–123d).
- **Residential Tenancies Act 2004 ([`IeLaw/Statutes/TenancyNotice.lean`](../IeLaw/Statutes/TenancyNotice.lean)):**
  - Standard non-default s. 66 Tables 1 & 2 (excluding s. 66(2B)–(2C) student-specific accommodation 28-day rule, s. 66(3)/s. 69 agreed shorter periods, and ss. 67/68 default notices).
  - Proves totality (`landlord_notice_total`, `tenant_notice_total`), monotonicity (`landlord_notice_monotone`, `tenant_notice_monotone`), strict dominance (`landlord_notice_strictly_exceeds_tenant`), and exact `2×` doubling at 8+ years (`at_8_years_landlord_notice_is_double_tenant`: `224 = 2 × 112` days).

### 4. *Bunreacht na hÉireann* Suite (`IeLaw/Constitution/`)
Covers [`Bilingual.lean`](../IeLaw/Constitution/Bilingual.lean), [`Corpus.lean`](../IeLaw/Constitution/Corpus.lean), [`Presidency.lean`](../IeLaw/Constitution/Presidency.lean), [`Oireachtas.lean`](../IeLaw/Constitution/Oireachtas.lean), [`Legislation.lean`](../IeLaw/Constitution/Legislation.lean), [`Emergency.lean`](../IeLaw/Constitution/Emergency.lean), [`Government.lean`](../IeLaw/Constitution/Government.lean), [`CourtsAndEU.lean`](../IeLaw/Constitution/CourtsAndEU.lean), [`Amendments.lean`](../IeLaw/Constitution/Amendments.lean), [`Referendum.lean`](../IeLaw/Constitution/Referendum.lean), [`Theorems.lean`](../IeLaw/Constitution/Theorems.lean), and [`Registry.lean`](../IeLaw/Constitution/Registry.lean):
- **24 of 52** articles have rules in Lean (articles 8, 12, 14, 15, 16, 18, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 32, 34, 35, 40, 45, 46, 47, 50; coverage ranges from declaratory single-clause rules to multi-theorem models); all 52 bilingual articles are indexed with verbatim excerpts and full-text SHA-256 digests (`irishstatutebook.ie/eli/cons/`), with Article 50 cleanly bounded (`583` chars EN / `558` chars GA).
- Highlights: Art. 12.4.1° / Art. 25.5.4° Irish-text primacy (`art12_4_1_texts_diverge_at_34`, `art12_4_1_primacy_excludes_34`), Art. 47.1 vs Art. 47.2 / Art. 27 referendum rules (amendment tie fails; ordinary Bill veto requires majority No *and* No ≥ 1/3 of registered voters), Art. 46.5° ordering (passage → referendum → signature), enacted-only *Riordan*/*Finn* substantive non-justiciability, Art. 25.3° same-day signing for Art. 24 Bills, fixed 60-seat Seanad in Art. 27 petitions, bounded Art. 12.10 impeachment, Art. 35.4° judicial removal grounds, prior-conflict-gated post-1941 Art. 28.3.3° emergency continuation (`resolutions_alone_without_conflict_cannot_activate_shield`), 2013 Court of Appeal amendment snapshot, Census 2022 Dáil seat bounds `[172, 257]`, and PR-STV Droop quota uniqueness.

### 5. Whole-of-Ireland Revised Acts & Cross-Act Graph
- **587 LRC Revised Acts** (`IeLaw/RevisedCorpus/Shard00.lean`–`Shard19.lean`): `35,809` body sections (`32,728` in force, `2,843` repealed, `238` uncommenced; Schedule rules excluded from body sections). Verifies `26,457` valid intra-Act references and flags `343` non-saving live → repealed candidates.
- **Cross-Act Citation Graph ([`IeLaw/CrossAct/Graph.lean`](../IeLaw/CrossAct/Graph.lean)):** Verifies `2,245` valid cross-Act citations (`all_valid_cross_act_edges_proved`) and flags `76` non-saving live → repealed candidates (`all_repealed_cross_act_edges_proved`), excluding `"Repeals"` sections and amendment-history parentheticals. Notable lead: *Consumer Credit Act 1995* s. 8J(2) citing repealed *Central Bank Act 1942* s. 61 ("Copyright in coins", repealed 1.05.1951), possibly intending s. 6I (annual reports, repealed 1.10.2010).
- **Enacted XML Acts (`IeLaw/Acts/`):** `6` Acts (`Companies2014`, `ConsumerRights2022`, `DataProtection2018`, `OrganisationOfWorkingTime1997`, `PlanningAndDevelopment2000`, `ResidentialTenancies2004`) with `3,357` valid internal XML references checked separately.

### 6. 2026 Bill Snapshot ([`IeLaw/Bills/`](../IeLaw/Bills/))
- Snapshot of `2026-12-11` from `api.oireachtas.ie`: first `25` current Bills linted for procedure (`LiveLint.lean`), `10` initiated Bill PDFs linted for internal references (`161` deduplicated internal refs in `PdfLint.lean`) and operative amendment directives (`AmendmentLint.lean`, skipping Tables of Contents and resolving `"Principal Act"` / `"Act of YYYY"` aliases).
- Target-side verification: `22` in-corpus targets verified `.inForce` (`15` amendment directives + `7` plain citations; `0` repealed, `0` uncommenced; `7` out-of-corpus targets disclosed separately). Bill types are estimated from titles without Money Bill certificates.

---

## Axiom & Definition Gate (`tools/ci_check_all_axioms.lean`)

The CI gate inspects the compiled Lean environment by module index (`modName == IeLaw || modName.getRoot == IeLaw`) so declarations outside `namespace IeLaw` cannot evade checking:
- Fails if **any** custom axiom is declared in an `IeLaw` module.
- Fails if **any** theorem or definition transitively depends on any axiom outside `[propext, Classical.choice, Quot.sound]` (catching `sorryAx`, `Lean.ofReduceBool`, etc.).
- Fails if the public theorem count drops below `500` (guarding against empty-build regressions).

---

## Exported Datasets & Separated Exclusions (`results/`)

To avoid inflating `results/faults.csv` with legally effective or historical text, exclusions are written to separate CSVs:

| File | Rows | Contents |
|---|---:|---|
| [`results/faults.csv`](../results/faults.csv) | **480** | `343` intra-Act live → repealed candidates + `76` cross-Act live → repealed candidates + `61` LRC repeated-word candidates (`53` amendment splices, `8` clean prose). |
| [`results/transitional_savings.csv`](../results/transitional_savings.csv) | **49** | Citations covered by explicit transitional savings (`34` same-Act, `15` cross-Act). |
| [`results/resolved_by_reenactment.csv`](../results/resolved_by_reenactment.csv) | **7** | Repealed targets resolved to re-enactments via LRC Editorial Notes (`3` same-Act, `4` cross-Act). |
| [`results/uncommenced_references.csv`](../results/uncommenced_references.csv) | **25** | Live sections citing not-yet-commenced sections (`24` same-Act, `1` cross-Act). |
| [`results/missing_section_candidates.csv`](../results/missing_section_candidates.csv) | **363** | Unresolved missing-section candidates kept separate pending parser/source verification. |
| [`results/unconverted_punt_text.csv`](../results/unconverted_punt_text.csv) | **297** | Historical pre-euro `£` amounts legally converted under the EMU Act 1998 / Fines Act 2010. |
| [`results/summary.json`](../results/summary.json) | — | Canonical machine-readable counts backing the README, report, and launch materials. |
| `results/index.html` | — | Standalone interactive report generated from `tools/report.html` by `tools/audit.py`. |

---

## CI & Deployment

- **Verification ([`.github/workflows/verify.yml`](../.github/workflows/verify.yml)):** Runs `lake build` and `lake env lean --run tools/ci_check_all_axioms.lean` on pushes to `main` and pull requests.
- **GitHub Pages ([`.github/workflows/pages.yml`](../.github/workflows/pages.yml)):** Manual `workflow_dispatch` deployment of `results/`, gated behind `lake build` and the full axiom gate.
