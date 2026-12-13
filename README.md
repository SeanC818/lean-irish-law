# lean-irish-law

Irish law as open-source code.

![Irish law as open-source code: 587 Acts, 35,809 sections and all 52 constitutional articles in Lean](docs/img/social-card.png)

Independent project. Not a government website. It is not affiliated with the Government of Ireland, the Oireachtas or the Law Reform Commission, and it is not legal advice.

## What it does

`lean-irish-law` writes parts of Irish law as [Lean 4](https://lean-lang.org/) models, and the Lean kernel checks every proof about them. The models cover all 52 Articles of the Constitution, 2026 income tax, USC, PRSI and Local Property Tax, the main employment and housing Acts, court limits and limitation periods, and the cross-references in the Law Reform Commission's Revised Acts. They do not cover EU law, case law or most other Acts.

Python scripts fetch the official texts from the electronic Irish Statute Book, the Houses of the Oireachtas API and the Revised Acts. Each Revised Act section gets one status: `inForce`, `repealed` or `uncommenced`. Lean then checks every cross-reference against those statuses.

Every number in this README comes from a Lean theorem, [`results/summary.json`](results/summary.json) or the CSV files in [`results/`](results/). The proofs use no custom axioms and no `sorry`.

## Findings

| Area | Finding | Source |
|---|---|---|
| USC, 2026 | Under standard 2026 USC rates (TCA 1997 s.531AM(2)), a €1 rise from €13,000 to €13,001 brings €79.84 of USC and cuts net pay to €12,921.16, a loss of €78.84. Every salary up to €13,081.43 takes home less than €13,000. Take-home pay gets back to €13,000 at €13,081.44 when each band rounds down to the cent, or €13,081.45 when it rounds half up. | [`IncomeTax2026.lean`](IeLaw/Tax/IncomeTax2026.lean) |
| Take-home pay, 2026 | Counting income tax, USC and Class A PRSI, a €1 raise lowers a single employee's take-home pay at exactly 61 whole-euro incomes from €0 to €100,000, and at none above €22,100. The worst is €18,304 to €18,305, where PRSI starts and take-home pay falls €150.47. | [`TakeHome2026.lean`](IeLaw/Tax/TakeHome2026.lean) |
| Reduced USC, 2026 | For someone aged 70 or over or with a full medical card, a raise from €60,000 to €60,001 costs €312.43 of take-home pay. USC rises €313.03 because the reduced rates stop at €60,000. | [`TakeHome2026.lean`](IeLaw/Tax/TakeHome2026.lean), [`USCReduced2026.lean`](IeLaw/Tax/USCReduced2026.lean) |
| PRSI Class S, 2026 | A self-employed person going from €4,999 to €5,000 pays the €650 minimum and keeps €649 less. Every income up to €5,649.98 keeps less than €4,999.99. | [`PRSIClassS2026.lean`](IeLaw/Tax/PRSIClassS2026.lean) |
| Redundancy | Statutory redundancy is €0 at 103 weeks of service and €3,000 at 104 weeks for anyone on €600 a week or more. Week 105 adds €23.07. | [`RedundancyPayments.lean`](IeLaw/Statutes/Employment/RedundancyPayments.lean) |
| PRSI Class A, 2026 | Above €352.00 a week, employee Class A PRSI applies to all reckonable earnings before credits (SWCA 2005 s.13). At the October 2026 rate of 4.35%, going from €352.00 to €352.01 costs €3.30 a week, or €171.60 over 52 weeks. The model reproduces the Department of Social Protection's €377 a week example of €8.57. It also proves that the tapered €12 credit reaches €0.00 at €423.98 a week. | [`IncomeTax2026.lean`](IeLaw/Tax/IncomeTax2026.lean) |
| Annual leave, OWTA 1997 s.19 | A part-year worker on a 40-hour week with 9 qualifying months of at least 117 hours each gets 120 hours of leave at 1,364 hours worked and 160 hours at 1,365. With 8 or fewer qualifying months the jump can reach 50 hours 49 minutes. A worker on a steady 26¼-hour week gets 105 hours at both 1,364 and 1,365 hours. | [`WorkingTime1997.lean`](IeLaw/Statutes/WorkingTime1997.lean) |
| Tenancy notice, RTA 2004 s.66 | In the standard Tables 1 and 2, a landlord's notice (90 to 224 days) is longer than a tenant's (28 to 112 days) at every tenancy length. At 8 years or more it is exactly double, 224 days against 112. The model leaves out student accommodation under s.66(2B) to (2C), agreed shorter periods and breach notices. | [`TenancyNotice.lean`](IeLaw/Statutes/TenancyNotice.lean) |
| Bunreacht na hÉireann, Art. 12.4.1° | The Irish text, "cúig bliana tríochad slán" (35 completed years), prevails over the English text, "has reached his thirty-fifth year", under Art. 25.5.4°. A 34-year-old therefore cannot run for President. All 52 Articles have a Lean model: 31 as exact rules, 16 with court-decided tests as inputs and 5 declaratory. | [`Bilingual.lean`](IeLaw/Constitution/Bilingual.lean), [`Registry.lean`](IeLaw/Constitution/Registry.lean) |
| Bunreacht na hÉireann, Art. 3.1 | A united Ireland needs a majority in each jurisdiction. A combined majority cannot make up for a tie in either. | [`Nation.lean`](IeLaw/Constitution/Nation.lean) |
| Possible typo, CCA 1995 s.8J(2) | Consumer Credit Act 1995 s.8J(2) cites "section 61" of the Central Bank Act 1942, which covered copyright in coins and was repealed in 1951. It may have meant section 6I, the Bank's annual report, repealed in 2010. This is a possible typo for a person to review. | [`Graph.lean`](IeLaw/CrossAct/Graph.lean), [`faults.csv`](results/faults.csv) |
| Candidates for review | The 587 Revised Acts hold 35,809 body sections and 28,863 cross-references that check out at both ends. Sections in force cite a repealed section 419 times: 343 within the same Act and 76 across Acts. Add 61 possible repeated-word slips (53 at LRC amendment splices and 8 elsewhere) and there are 480 candidates. They are leads to check, not confirmed errors. | [`summary.json`](results/summary.json), [`faults.csv`](results/faults.csv) |
| 2026 Bills | Of the first 25 current Bills (10 initiated PDFs, snapshot of 2026-12-11), 22 references point at sections that are in force: 15 amendment directives and 7 plain citations. None point at repealed or uncommenced sections. 7 references point outside the collection and are listed separately. | [`AmendmentLint.lean`](IeLaw/Bills/AmendmentLint.lean) |

[`docs/TECHNICAL.md`](docs/TECHNICAL.md) has the full metrics, the theorems by module and the excluded records.

## Run it

You need [Lean 4 through `elan`](https://elan.lean-lang.org/) and [`uv`](https://docs.astral.sh/uv/) with Python 3.12 or later. [`lean-toolchain`](lean-toolchain) pins the Lean version. You do not need a `.env` file or API keys.

To fetch the texts, build every proof and regenerate `results/`, run:

```bash
./bin/dev
```

To check the committed proofs without fetching anything, run the same steps as [`.github/workflows/verify.yml`](.github/workflows/verify.yml):

```bash
lake build
lake env lean --run tools/ci_check_all_axioms.lean
```

If `data/` already holds the fetched texts and the Lean build is current, regenerate the report in this order:

```bash
uv run --python 3.12 python tools/audit_bilingual.py
uv run --python 3.12 python tools/audit.py
```

## How it works

```mermaid
flowchart LR
    A["Official law text<br/>eISB · LRC Revised Acts · Oireachtas API"] --> B["Python parsers<br/>tools/fetch_*.py, scan_*.py"]
    B --> C["Generated Lean 4<br/>IeLaw/RevisedCorpus · Graph · Bills"]
    C --> D["lake build"]
    D --> E["Axiom and sorry gate<br/>tools/ci_check_all_axioms.lean"]
    E --> F["results/summary.json · faults.csv · index.html"]
```

1. The scripts in `tools/` download official HTML, XML, JSON and PDF texts into `data/`, which git ignores. They mark each Revised Act body section as `inForce`, `repealed` or `uncommenced`, and they extract cross-references and LRC editorial notes.
2. Hand-written modules model the Constitution, 2026 tax, employment and housing law, court limits and limitation periods. Generators write 20 Revised Act shards, the cross-Act citation graph and the 2026 Bill checks.
3. `lake build` checks every proof in Lean's kernel. `tools/ci_check_all_axioms.lean` then confirms that everything in `IeLaw.*` uses only Lean's three standard axioms (`propext`, `Classical.choice` and `Quot.sound`) and no `sorry`.
4. `tools/audit.py` writes [`results/summary.json`](results/summary.json), [`results/faults.csv`](results/faults.csv), five CSVs of excluded records and the report, `results/index.html`.

## Repository layout

```text
lean-irish-law/
├── bin/dev                        # Fetch, build, check and export in 8 stages
├── IeLaw/
│   ├── Kernel.lean                # Section statuses and reference checks
│   ├── Constitution/              # All 52 Articles, indexed in both languages
│   ├── Tax/                       # 2026 income tax, USC, PRSI, take-home pay, LPT
│   ├── Statutes/                  # Courts, limitation periods, elections, leave, notice
│   │   ├── Employment/            # Notice, redundancy, minimum wage, family leave, dismissal
│   │   └── Housing/               # Rent cap, reviews, deposits, termination
│   ├── Acts/                      # 6 enacted Acts checked from XML
│   ├── RevisedCorpus/             # 20 generated shards for 587 Revised Acts
│   ├── CrossAct/Graph.lean        # Citations between Acts
│   ├── Bills/                     # 2026 Bill checks
│   └── Sim.lean                   # Evaluator the report generator calls
├── tools/                         # Fetchers, parsers, generators, axiom gate, report builder
├── results/                       # summary.json, faults.csv, excluded-record CSVs, index.html
├── docs/                          # TECHNICAL.md, FAQ, glossary, fact sheet, launch drafts
├── .github/                       # CI, Pages deployment, issue templates
├── IeLaw.lean                     # Root Lean module
├── lakefile.toml, lean-toolchain  # Lake config and pinned Lean version
└── pyproject.toml, uv.lock        # Python dependencies
```

`./bin/dev` recreates `data/`, which holds the downloaded texts.

## Limits

- The project covers Irish domestic law only. It has no EU law and no case law beyond what a statute writes down, and most Acts have no model beyond the reference check.
- The Lean model is not the statute. Lean proves properties of the model and checks that the extracted tables agree. It cannot show that a model includes every exception in the statute, or how an Irish court would read a provision. Where a rule turns on a judgment, such as proportionality or the common good, the model takes the answer as an input.
- Python parses the legal text outside the Lean kernel. It extracts sections, repeal markers and cross-references from HTML, XML and PDF before Lean checks the tables.
- Under Interpretation Act 2005 ss. 26(2)(f) and 27, and under transitional savings, a reference to a repealed section can keep full legal effect. It may read onto a re-enacted provision or preserve accrued rights. Every row in [`results/faults.csv`](results/faults.csv) needs review by a lawyer.
- Excluded records sit in their own CSVs under `results/`, not in `results/faults.csv`. They are 49 explicit transitional savings, 7 re-enactments in LRC editorial notes, 25 references to uncommenced sections, 363 unresolved missing-section candidates and 297 pre-euro `£` amounts. The EMU Act 1998 and the Fines Act 2010 converted those amounts.

[`docs/TECHNICAL.md`](docs/TECHNICAL.md) has the full method, the axiom-gate counts and the list of theorems.

## Contributing

You can add a statute module in Lean, or check or dispute a candidate in `results/faults.csv`.

- [`CONTRIBUTING.md`](CONTRIBUTING.md) has the steps and the code style.
- To report a false positive in `results/faults.csv`, open a [false positive report](.github/ISSUE_TEMPLATE/false-positive.yml).
- To propose an Irish statute or constitutional article to model, open a [new statute proposal](.github/ISSUE_TEMPLATE/new-statute.yml).

## Licence and data

- The code and Lean models use the [MIT License](LICENSE).
- The legislative texts come from these sources:
  - electronic Irish Statute Book (`irishstatutebook.ie`), Oireachtas (Open Data) PSI Licence
  - Houses of the Oireachtas Open Data API (`api.oireachtas.ie`), Oireachtas (Open Data) PSI Licence
  - Law Reform Commission Revised Acts (`revisedacts.lawreform.ie`), Oireachtas (Open Data) PSI Licence and CC BY 4.0

## Disclaimer

`lean-irish-law` is an independent open-source research project. It is not a government website. It is not affiliated with the Government of Ireland, the Oireachtas or the Law Reform Commission, and it does not give legal advice. For anything that matters, read the official statute text and ask a solicitor or the public body concerned, such as Revenue, the Department of Social Protection or the Residential Tenancies Board.
