# lean-irish-law

End-to-end formal verification and structural linting of **Irish law** in **Lean 4**, built directly from official Irish State open-data sources:

- **Bunreacht na hÉireann (Constitution of Ireland)** — bilingual English & Irish (`irishstatutebook.ie/eli/cons/`)
- **Acts of the Oireachtas** — structured XML (`irishstatutebook.ie/eli/{year}/act/{n}/enacted/en/xml`)
- **Live Oireachtas Bills** — REST API (`api.oireachtas.ie/v1/legislation`)

> **Disclaimer:** This is a research and software-engineering formalization, **not legal advice** and **not an official government or judicial determination**. Every theorem proves a property of the formal model as parsed from official text, relative to explicitly named interpretive parameters.

---

## Architecture

1. **Lean 4 Kernel (`IeLaw/Kernel.lean`)**: Core types for `Provision`, `CrossRef`, `Norm`, `Fault` (5 families: `reference`, `numbering`, `wording`, `logic`, `outdated`), and 3 certainty tiers (`proved`, `mechanical`, `reading`). Zero custom `axiom` declarations anywhere.
2. **Deep Constitutional Model (`IeLaw/Constitution/`)**:
   - `Corpus.lean` — generated verbatim bilingual (EN + GA) articles with SHA-256 source hashes.
   - `Bilingual.lean` — Article 25.5.4° Irish-text primacy + explicit `DivergenceObligation` records (including Article 12.4.1°'s *"thirty-fifth year"* vs. 35 completed years).
   - `Referendum.lean` — machine-checked Article 47.1 vs. 47.2 threshold asymmetry (proving low-turnout immunity to veto).
   - `Legislation.lean` — executable & relational state machine for Articles 20–27, 34.3.3°, and 46–47 (Money Bill bypass, 5–7 day signing window, Art. 26 referral + permanent Art. 34.3.3° court disability, Art. 24 90-day sunset, Art. 27 petition, and Art. 14 Presidential Commission failover).
   - `Theorems.lean` — zero-axiom constitutional theorems verified by Lean's kernel.
3. **Statute & Cross-Reference Prover (`IeLaw/Acts/` + `tools/`)**:
   - Parses official eISB XML into Lean `Structure` values, section/subsection indices, and `CrossRef` checks.
   - Lean's kernel checks every valid internal reference (`proved`) and isolates dangling/broken references and numbering anomalies (`Fault`).
4. **Audit & Demo (`tools/audit.py` → `results/`)**:
   - Verifies `#print axioms` on every theorem (only Lean's 3 standard axioms allowed).
   - Exports `results/faults.csv`, `results/summary.json`, and an interactive `results/index.html`.

---

## How to run

Prerequisites: [Lean 4 via `elan`](https://elan.lean-lang.org/) and Python 3.11+. No `.env` variables or API keys are required for the core fetch, build, and proof pipeline.

```bash
./bin/dev
```

This single script runs the full pipeline end-to-end:
1. Fetches and caches official bilingual *Bunreacht na hÉireann* and starter eISB Acts XML under `data/` (polite rate limit, cached locally).
2. Generates Lean modules (`IeLaw/Constitution/Corpus.lean` and `IeLaw/Acts/*.lean`).
3. Compiles and verifies all proofs with `lake build`.
4. Runs the axiom & fault audit (`tools/audit.py`) and writes `results/faults.csv`, `results/summary.json`, and `results/index.html`.

---

## Data Attribution

Official legislative text is sourced directly from the **electronic Irish Statute Book** (`irishstatutebook.ie`) and the **Houses of the Oireachtas Open Data API** (`api.oireachtas.ie`) under the Oireachtas (Open Data) PSI Licence.
