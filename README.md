# lean-irish-law

End-to-end formal verification and structural linting of **Irish law** in **Lean 4**, built directly from official Irish State open-data sources:

- **Bunreacht na hÉireann (Constitution of Ireland)** — all 52 bilingual English & Irish articles (`irishstatutebook.ie/eli/cons/`)
- **All 587 Consolidated LRC Revised Acts (1924–2025)** — 35,693 sections with repealed-section annotations (`revisedacts.lawreform.ie`)
- **Enacted Acts of the Oireachtas** — official ELI XML (`irishstatutebook.ie/eli/{year}/act/{n}/enacted/en/xml`)
- **Live 2026 Oireachtas Bills** — official REST API & initiated Bill PDFs (`api.oireachtas.ie/v1/legislation`)

> **Disclaimer:** This is a research and software-engineering formalization, **not legal advice** and **not an official government or judicial determination**. Every theorem proves a property of the formal model as parsed from official text, relative to explicitly named interpretive parameters.

---

## Verified Baseline (`./bin/dev` — ~64s full cold build, 90 Lake jobs)

| Metric | Verified Count |
|---|---:|
| **Zero-axiom Lean 4 theorems** (`#print axioms` audited, `0 sorry`) | **1,253** |
| **Bunreacht na hÉireann articles covered** (bilingual EN + GA, kernel-matched) | **52 / 52** |
| **Consolidated LRC Revised Acts verified in Lean 4** (1924–2025, 20 shards) | **587** |
| **Consolidated Revised Act sections verified** (`3,052` marked repealed) | **35,693** |
| **Total cross-references checked inside Lean 4's kernel** | **43,946** |
| **Kernel-proved live → repealed cross-references** (with repealing Act) | **547** |
| **Live 2026 Oireachtas Bills linted** (`25` procedure + `10` Bill PDFs, `231` refs proved) | **25** |
| **Total findings exported** (`results/faults.csv` & `results/index.html`) | **1,830** |

### Highlights
- **Constitution (*Bunreacht na hÉireann*):** 50 core zero-axiom theorems across [Bilingual.lean](IeLaw/Constitution/Bilingual.lean), [Presidency.lean](IeLaw/Constitution/Presidency.lean), [Oireachtas.lean](IeLaw/Constitution/Oireachtas.lean), [Legislation.lean](IeLaw/Constitution/Legislation.lean), [Emergency.lean](IeLaw/Constitution/Emergency.lean), [Government.lean](IeLaw/Constitution/Government.lean), [CourtsAndEU.lean](IeLaw/Constitution/CourtsAndEU.lean), [Referendum.lean](IeLaw/Constitution/Referendum.lean), [Theorems.lean](IeLaw/Constitution/Theorems.lean), and [Registry.lean](IeLaw/Constitution/Registry.lean) (100% 52/52 article accounting).
  - Proves Art. 12.4.1° English vs. Irish age-35 divergence resolved by Art. 25.5.4° Irish primacy.
  - Proves Census 2022 Dáil seat bounds (`[172, 257]`) under Art. 16.2.2°, PR-STV Droop quota uniqueness (Art. 12.2.3°), Art. 47.1 vs. 47.2 referendum asymmetry, Art. 26 → Art. 34.3.3° permanent immunity (+ 1937 vs. 1941 counterexample), Art. 28.3.3° emergency shield + Art. 15.5.2° death-penalty carve-out (+ 1937 vs. 2001 counterexample), Art. 26/27 60-day vs. 11-day deadline collision, Cabinet ≥ 5 TDs + caretaker continuity safety & unbounded non-liveness, treaty dualism (Art. 29.6), and Art. 45 non-justiciability.
- **Full Consolidated Statute Book (587 Revised Acts):** Verified across 20 parallel Lean 4 shards (`IeLaw/RevisedCorpus/Shard00..19.lean`) using a two-level chunked O(1)-witnessed `CompactAct` kernel (`CompactAct.refValid_sound`), uncovering:
  - **547** kernel-proved live sections still citing repealed sections (e.g., *Organisation of Working Time Act 1997* s.34 citing s.8 repealed in 2015; *Planning and Development Act 2000* with 139 live-to-repealed refs; *International Protection Act 2015* with 45).
  - **68** repeated-word drafting typos in live consolidated statutes (e.g., *Central Bank Act 1942* s.5A `"the the Competition and Consumer Protection Commission"` ×8; *Companies Act 2014* s.782 `"the The Authority shall ] shall notify"` and s.823 `"the the Registrar"`; *Data Protection Act 2018* s.14 `"to to the Commissioner"`).
  - **399** unamended pre-euro Irish punt (`£`) monetary amounts still in live consolidated text.
- **Pre-Enactment Oireachtas Bill Linter:** Checks 25 live 2026 Bills against Arts. 21.1.1° & 46.2° Dáil origination rules and parses 10 initiated 2026 Bill PDFs (including the 144-page *National Cyber Security Bill 2026*) into Lean 4 before the Dáil votes.

---

## How to run

Prerequisites: [Lean 4 via `elan`](https://elan.lean-lang.org/) and `uv` (Python 3.12+). No `.env` variables or API keys are required.

```bash
./bin/dev
```

This single script runs the full 7-stage pipeline end-to-end:
1. Fetches and caches official bilingual *Bunreacht na hÉireann*, eISB Acts XML, all 587 LRC Revised Acts HTML, and live 2026 Oireachtas Bills under `data/`.
2. Runs the live Oireachtas Bill procedure & PDF cross-reference linters (`tools/lint_bill.py`, `tools/lint_bill_pdf.py`).
3. Generates Lean 4 Constitution corpus & enacted Act modules (`tools/gen_lean.py`).
4. Generates 20 parallel Lean 4 shards covering all 587 LRC Revised Acts (`tools/gen_revised_corpus.py`).
5. Scans all 587 consolidated Revised Acts for reference, numbering, logic, wording, and outdated-law faults (`tools/scan_logic.py`).
6. Compiles and verifies all 90 targets with `lake build`.
7. Runs the `#print axioms` audit gate across all 1,253 theorems (`tools/audit.py`) and exports `results/faults.csv`, `results/summary.json`, and the searchable dashboard `results/index.html`.

GitHub Actions CI (`.github/workflows/verify.yml`) runs `lake build` and `#print axioms` automatically on every push and pull request.

---

## Data Attribution

Official legislative text is sourced directly from:
- **electronic Irish Statute Book** (`irishstatutebook.ie`) — Oireachtas (Open Data) PSI Licence
- **Houses of the Oireachtas Open Data API** (`api.oireachtas.ie`) — Oireachtas (Open Data) PSI Licence
- **Law Reform Commission Revised Acts** (`revisedacts.lawreform.ie`) — Oireachtas (Open Data) PSI Licence & CC BY 4.0
