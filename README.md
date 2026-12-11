# lean-irish-law

End-to-end formal verification and structural linting of **Irish law** in **Lean 4**, built directly from official Irish State open-data sources:

- **Bunreacht na hÉireann (Constitution of Ireland)** — bilingual English & Irish (`irishstatutebook.ie/eli/cons/`)
- **Consolidated LRC Revised Acts** — live amended texts with repealed-section annotations (`revisedacts.lawreform.ie`)
- **Enacted Acts of the Oireachtas** — official ELI XML (`irishstatutebook.ie/eli/{year}/act/{n}/enacted/en/xml`)
- **Live Oireachtas Bills** — official REST API & initiated Bill PDFs (`api.oireachtas.ie/v1/legislation`)

> **Disclaimer:** This is a research and software-engineering formalization, **not legal advice** and **not an official government or judicial determination**. Every theorem proves a property of the formal model as parsed from official text, relative to explicitly named interpretive parameters.

---

## Verified Baseline (`./bin/dev` — ~19s cold build)

- **66 zero-axiom Lean 4 theorems** verified via `#print axioms` (`0` custom axioms, `0 sorry`)
- **52 bilingual *Bunreacht na hÉireann* articles** + deep constitutional proofs (Arts. 12.4.1° bilingual divergence, 14.3° Commission failover, 15.5.1°/15.5.2° + 28.3.3° emergency shield & 1937 vs. 2001 counterexample, 20–27 Life of a Bill & Art. 26/27 deadline collision, 28.1/28.7 Cabinet min-5-TDs & 28.10–28.11 caretaker continuity safety / non-liveness, 34.3.3° permanent Art. 26 immunity & 1937 vs. 1941 counterexample, 45 non-justiciability, 46–47 referendum asymmetry)
- **3,133 consolidated sections** across 6 LRC Revised Acts (`Organisation of Working Time Act 1997`, `Planning and Development Act 2000`, `Residential Tenancies Act 2004`, `Companies Act 2014`, `Data Protection Act 2018`, `Consumer Rights Act 2022`) — **5,980 live cross-references proved valid** and **158 live-to-repealed/missing cross-references proved broken** by Lean's kernel
- **2,376 enacted sections** across 6 eISB XML Acts — **4,289 cross-references proved valid** and sequential `1..N` numbering proved
- **25 live 2026 Oireachtas Bills** linted against Arts. 21.1.1° & 46.2° origination rules + **5 initiated 2026 Bill PDFs** (**228 pre-enactment cross-references proved in Lean 4**, including the 144-page *National Cyber Security Bill 2026*)
- **168 findings** exported to `results/faults.csv`, `results/summary.json`, and `results/index.html` (including real repeated-word typos and unamended pre-euro IR£ punt figures in live consolidated Irish statutes)

---

## How to run

Prerequisites: [Lean 4 via `elan`](https://elan.lean-lang.org/) and `uv` (Python 3.12+). No `.env` variables or API keys are required.

```bash
./bin/dev
```

This single script runs the full 6-stage pipeline end-to-end:
1. Fetches and caches official bilingual *Bunreacht na hÉireann*, eISB Acts XML, LRC Revised Acts HTML, and live Oireachtas Bills under `data/`.
2. Runs the live Oireachtas Bill procedure & PDF cross-reference linters (`tools/lint_bill.py`, `tools/lint_bill_pdf.py`).
3. Generates Lean 4 modules (`IeLaw/Constitution/Corpus.lean`, `IeLaw/Acts/*.lean`, `IeLaw/Revised/*.lean`).
4. Scans consolidated Revised Acts for reference, circularity/logic, wording, and outdated-law faults (`tools/scan_logic.py`).
5. Compiles and verifies all 54 targets with `lake build`.
6. Runs the `#print axioms` audit gate (`tools/audit.py`) and exports `results/faults.csv`, `results/summary.json`, and `results/index.html`.

---

## Data Attribution

Official legislative text is sourced directly from:
- **electronic Irish Statute Book** (`irishstatutebook.ie`) — Oireachtas (Open Data) PSI Licence
- **Houses of the Oireachtas Open Data API** (`api.oireachtas.ie`) — Oireachtas (Open Data) PSI Licence
- **Law Reform Commission Revised Acts** (`revisedacts.lawreform.ie`) — Oireachtas (Open Data) PSI Licence & CC BY 4.0
