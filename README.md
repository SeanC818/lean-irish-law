# lean-irish-law

**Irish law as open-source code.**

![Irish law as open-source code — 587 Acts, 35,809 sections, 24 constitutional articles checked in Lean](docs/img/social-card.png)

> **Independent project. Not a government website.** Not affiliated with the Government of Ireland, the Oireachtas, or the Law Reform Commission, and **not legal advice**.

## What is this?

`lean-irish-law` translates parts of Irish legislation — constitutional rules, 2026 tax and PRSI thresholds, employment and tenancy statutes, and cross-references across hundreds of consolidated Acts — into executable [Lean 4](https://lean-lang.org/) models that a machine proof-checker verifies. It fetches official texts from the electronic Irish Statute Book, the Houses of the Oireachtas API, and the Law Reform Commission's Revised Acts, then checks cross-references against each section's live status (`inForce`, `repealed`, or `uncommenced`). Every number below comes directly from [`results/summary.json`](results/summary.json) and the CSV files in [`results/`](results/), with zero custom axioms and zero `sorry` placeholders.

## Headline findings

| Area | Finding | Source |
|---|---|---|
| **2026 USC cliff-edge** | Under standard 2026 USC rates (TCA 1997 s.531AM(2)), a €1 raise from €13,000 to €13,001 triggers €79.84 of USC and drops net pay to **€12,921.16 (−€78.84)**. Every cent up to €13,081.43 leaves take-home below €13,000; break-even is **€13,081.44** (per-band floor; €13,081.45 half-up). *(Medical-card and over-70 reduced rates are outside this model.)* | [`IncomeTax2026.lean`](IeLaw/Tax/IncomeTax2026.lean) |
| **2026 PRSI Class A cliff-edge** | Above €352.00/week, employee Class A PRSI applies to all reckonable earnings before credits (SWCA 2005 s.13). At the Oct 2026 4.35% rate, €352.00 → €352.01 costs **€3.30/week** (€171.60 over 52 weeks); the model also reproduces the Dept. of Social Protection's €377/week example (**€8.57**) and proves the tapered €12 credit hits €0.00 at **€423.98/week**. | [`IncomeTax2026.lean`](IeLaw/Tax/IncomeTax2026.lean) |
| **Annual leave (OWTA 1997 s.19)** | At 1,365 hours, a 40h/week part-year worker with 9 qualifying months (≥117h each) jumps from **120h to 160h** of leave (+40h; up to +50h 49m with ≤8 qualifying months). A steady 26¼h/week worker gets **105h** at both 1,364h and 1,365h (no cliff). | [`WorkingTime1997.lean`](IeLaw/Statutes/WorkingTime1997.lean) |
| **Tenancy notice (RTA 2004 s.66)** | Across the standard non-default Tables 1 & 2, landlord notice (90–224 days) is strictly longer than tenant notice (28–112 days) at every duration, and exactly double at 8+ years (**224 vs 112 days**). *(Excludes student-specific accommodation s.66(2B)–(2C), agreed shorter periods, and breach notices.)* | [`TenancyNotice.lean`](IeLaw/Statutes/TenancyNotice.lean) |
| ***Bunreacht na hÉireann* Art. 12.4.1°** | The Irish text (*"cúig bliana tríochad slán"*, 35 completed years) prevails over the English text (*"has reached his thirty-fifth year"*) under Art. 25.5.4°, so a 34-year-old is not eligible for President. **24 of 52** articles have rules in Lean (from a single clause up); all 52 bilingual articles are indexed. | [`Bilingual.lean`](IeLaw/Constitution/Bilingual.lean), [`Registry.lean`](IeLaw/Constitution/Registry.lean) |
| **Possible typo: CCA 1995 s.8J(2)** | *Consumer Credit Act 1995* s.8J(2) cites **"section 61"** of the *Central Bank Act 1942* ("Copyright in coins", repealed 1951). It may have been meant to cite **section 6I** (the Bank's annual report, repealed 2010) — flagged as a **possible typo** for human review. | [`Graph.lean`](IeLaw/CrossAct/Graph.lean), [`faults.csv`](results/faults.csv) |
| **Repealed-reference & wording candidates** | Across **587** ingested LRC Revised Acts (**35,809** body sections; **28,863** verified two-endpoint cross-references), **419** live sections cite repealed sections (**343** within the same Act + **76** across Acts). With **61** possible repeated-word slips (53 at LRC amendment splices, 8 in clean prose), that is **480 candidates** — leads to check, never confirmed errors. | [`summary.json`](results/summary.json), [`faults.csv`](results/faults.csv) |
| **2026 Bill snapshot** | First 25 current Bills (10 initiated PDFs, 2026-12-11 snapshot): **22** in-corpus targets verified in force (15 amendment directives + 7 plain citations; 0 repealed, 0 uncommenced; 7 out-of-corpus targets disclosed separately). | [`AmendmentLint.lean`](IeLaw/Bills/AmendmentLint.lean) |

For the full metrics table, module-by-module theorem catalog, and separated exclusion counts, see [`docs/TECHNICAL.md`](docs/TECHNICAL.md).

## Quickstart

**Prerequisites:** [Lean 4 via `elan`](https://elan.lean-lang.org/) (the toolchain is pinned in [`lean-toolchain`](lean-toolchain)) and [`uv`](https://docs.astral.sh/uv/) (Python 3.12+). No `.env` file or API keys are needed.

### Run the full pipeline from scratch

Fetches official texts, generates the Lean corpus shards, compiles all proofs, runs the axiom gate, and exports `results/`:

```bash
./bin/dev
```

### Verify the committed Lean proofs and axiom gate

Matches [`.github/workflows/verify.yml`](.github/workflows/verify.yml) without re-fetching legislation:

```bash
lake build
lake env lean --run tools/ci_check_all_axioms.lean
```

### Refresh the interactive report from cached data

If `data/` is already populated and the Lean build is up to date, regenerate the bilingual audit and `results/index.html` in this order:

```bash
uv run --python 3.12 python tools/audit_bilingual.py
uv run --python 3.12 python tools/audit.py
```

## How it works

```mermaid
flowchart LR
    A["Official Law Text<br/>eISB · LRC Revised Acts · Oireachtas API"] --> B["Python Parsers<br/>tools/fetch_*.py &amp; scan_*.py"]
    B --> C["Generated Lean 4<br/>IeLaw/RevisedCorpus · Graph · Bills"]
    C --> D["Lean Compiler<br/>lake build"]
    D --> E["Axiom &amp; Sorry Gate<br/>tools/ci_check_all_axioms.lean"]
    E --> F["Outputs &amp; Report<br/>results/summary.json · faults.csv · index.html"]
```

1. **Fetch & parse (Python):** Scripts in `tools/` download official HTML, XML, JSON, and PDF texts into `data/` (gitignored), classify each Revised Act body section as `inForce`, `repealed`, or `uncommenced`, and extract cross-references and LRC Editorial Notes.
2. **Formalise & generate (Lean 4):** Hand-written modules model the Constitution, 2026 Income Tax/USC/PRSI, OWTA 1997, and RTA 2004; generators emit 20 parallel Revised Act shards, the Cross-Act citation graph, and 2026 Bill checks.
3. **Compile & gate:** `lake build` checks every proof inside Lean's kernel, and `tools/ci_check_all_axioms.lean` verifies that every theorem and definition in `IeLaw.*` uses only Lean's three standard axioms (`propext`, `Classical.choice`, `Quot.sound`) with zero custom axioms and zero `sorry`.
4. **Export:** `tools/audit.py` writes [`results/summary.json`](results/summary.json), [`results/faults.csv`](results/faults.csv), five separated exclusion CSVs, and the standalone report `results/index.html`.

## Repository layout

```text
lean-irish-law/
├── bin/
│   └── dev                        # End-to-end 8-stage fetch, build, gate & export script
├── IeLaw/
│   ├── Kernel.lean                # Core 3-state section & reference verification definitions
│   ├── Constitution/              # 24 formalised articles, 52 indexed bilingual texts & proofs
│   ├── Tax/IncomeTax2026.lean     # 2026 PAYE, USC & Class A PRSI exact-cent models
│   ├── Statutes/                  # OWTA 1997 s.19 annual leave & RTA 2004 s.66 notice tables
│   ├── Acts/                      # Enacted XML Act verification modules (6 Acts)
│   ├── RevisedCorpus/             # 20 generated Lean shards covering 587 LRC Revised Acts
│   ├── CrossAct/Graph.lean        # Whole-of-Ireland cross-Act citation graph
│   ├── Bills/                     # 2026 Oireachtas Bill procedure, PDF & amendment linting
│   └── Sim.lean                   # Executable evaluator used by the report generator
├── tools/                         # Fetchers, parsers, Lean generators, CI axiom gate & report builder
├── results/                       # summary.json, faults.csv, separated exclusion CSVs & index.html
├── docs/                          # TECHNICAL.md, launch kit drafts & social-card assets
├── .github/                       # CI verification, Pages deployment & issue templates
├── IeLaw.lean                     # Root Lean library entrypoint
├── lakefile.toml / lean-toolchain # Lake package config & pinned Lean 4 version
└── pyproject.toml / uv.lock       # Python dependencies managed by uv
```

*(Downloaded source texts live in `data/`, which is gitignored and recreated by `./bin/dev`.)*

## Limits and caveats

- **The Lean model is not the statute.** Lean proves mathematical properties of our formalisation and verifies consistency of the extracted tables. It cannot certify that a model captures every statutory exception or how an Irish court would interpret a provision.
- **Parsing happens outside the Lean kernel.** Extracting sections, repeal markers, and cross-references from HTML, XML, and PDF texts is done in Python before Lean checks the resulting tables.
- **Candidates are leads to check, not confirmed errors.** Under **Interpretation Act 2005 ss. 26(2)(f) and 27** and transitional savings provisions, a reference to a repealed section can still have full legal effect (for example, by reading onto a re-enacted provision or preserving accrued rights). Every row in [`results/faults.csv`](results/faults.csv) requires human legal review.
- **Exclusions are separated, not hidden.** Explicit transitional savings (`49`), LRC editorial-note re-enactments (`7`), references to uncommenced sections (`25`), unresolved missing-section candidates (`363`), and historical pre-euro `£` amounts (`297`, legally converted by EMU Act 1998 / Fines Act 2010) are kept out of `results/faults.csv` in their own CSVs under `results/`.

See [`docs/TECHNICAL.md`](docs/TECHNICAL.md) for the complete methodology, axiom-gate counts, and exact theorem inventory.

## Contributing

Contributions are welcome — from adding a new statute module in Lean to verifying or disputing a candidate in `results/faults.csv`.

- Read [`CONTRIBUTING.md`](CONTRIBUTING.md) for step-by-step instructions and code style.
- Found a false positive in `results/faults.csv`? Open a [False Positive report](.github/ISSUE_TEMPLATE/false-positive.yml).
- Want to formalise an Irish statute or constitutional article? Open a [New Statute proposal](.github/ISSUE_TEMPLATE/new-statute.yml).

## Licence & data attribution

- **Code & Lean formalisations:** [MIT License](LICENSE).
- **Official legislative texts** fetched by this project come directly from:
  - **electronic Irish Statute Book** (`irishstatutebook.ie`) — Oireachtas (Open Data) PSI Licence
  - **Houses of the Oireachtas Open Data API** (`api.oireachtas.ie`) — Oireachtas (Open Data) PSI Licence
  - **Law Reform Commission Revised Acts** (`revisedacts.lawreform.ie`) — Oireachtas (Open Data) PSI Licence & CC BY 4.0

## Disclaimer

`lean-irish-law` is an independent open-source research and software-engineering project. It is **not a government website**, is **not affiliated with the Government of Ireland, the Oireachtas, or the Law Reform Commission**, and does **not provide legal advice**. Always consult the official statute texts and a qualified solicitor or the relevant public body (Revenue, the Department of Social Protection, or the Residential Tenancies Board) for anything that matters.
