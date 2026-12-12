# Contributing to `lean-irish-law`

You do not need to write Lean to help. You can check a candidate against the official text or report a false positive.

This is an independent open-source research project. It is not a government website. It is not affiliated with the Government of Ireland, the Oireachtas or the Law Reform Commission, and it does not give legal advice.

## Add a statute module in Lean

Hand-written models live in `IeLaw/Statutes/`. Tax rules live in `IeLaw/Tax/` and constitutional rules in `IeLaw/Constitution/`. Use [`IeLaw/Statutes/TenancyNotice.lean`](IeLaw/Statutes/TenancyNotice.lean) and [`IeLaw/Statutes/WorkingTime1997.lean`](IeLaw/Statutes/WorkingTime1997.lean) as examples.

1. For a large module, open a [new statute issue](.github/ISSUE_TEMPLATE/new-statute.yml) first to agree the scope.
2. Start the file with a `/-! ... -/` module docstring that cites:
   - the short title, Act number and year, for example *Residential Tenancies Act 2004 (No. 27 of 2004)*
   - the sections you model and their official ELI URL on `irishstatutebook.ie` or `revisedacts.lawreform.ie`
   - the "updated to" date of the Revised Act or of the statutory figures
   - every exception, subsection or statutory instrument you leave out
3. Add `IeLaw/Statutes/<ShortName>.lean` inside `namespace IeLaw.Statutes.<ShortName>`.
   - Store money, time and counts as whole numbers: `Nat` or `Int` cents, minutes, days or months. Do not use floating point.
   - Prove worked examples and boundary cases with `by decide`. Prove general properties, such as caps, monotonicity and cliff edges, with `omega`, `simp` or structural tactics.
4. Import the module in [`IeLaw/Statutes.lean`](IeLaw/Statutes.lean). [`IeLaw.lean`](IeLaw.lean) imports that file.
5. Run the CI checks locally:

   ```bash
   lake build
   lake env lean --run tools/ci_check_all_axioms.lean
   ```

   The build must pass with no custom axioms and no `sorry`. Do not use `native_decide`. It adds the `Lean.ofReduceBool` axiom, and the axiom gate rejects it.

## Report a false positive in `results/faults.csv`

Every row in [`results/faults.csv`](results/faults.csv) is a candidate to check, not a confirmed error. Python parses the HTML, XML and PDF texts outside Lean's kernel, so a row can be wrong when:

- the parser did not recognise a transitional saving or an LRC editorial note
- Interpretation Act 2005 s.26(2)(f) reads the reference onto a re-enacted provision
- a regex misread a section header, a repeal banner or an amendment splice
- the Law Reform Commission published a newer revision after the last `./bin/dev` run

To report one:

1. Open a [false positive issue](.github/ISSUE_TEMPLATE/false-positive.yml).
2. Paste the row from `results/faults.csv`, including `corpus`, `title`, `provision`, `family`, `kind` and `quote`.
3. Link the official section on `revisedacts.lawreform.ie` or `irishstatutebook.ie`. Say why the reference still has effect or was misparsed, and cite the saving provision, editorial note or re-enacting section.
4. To fix the parser as well, start with these files:
   - [`tools/law_patterns.py`](tools/law_patterns.py) holds the shared citation and repeal-note patterns.
   - [`tools/fetch_revised.py`](tools/fetch_revised.py) extracts sections and sets each status to `inForce`, `repealed` or `uncommenced`.
   - [`tools/scan_logic.py`](tools/scan_logic.py) scans references and repeated words within an Act.
   - [`tools/scan_cross_act.py`](tools/scan_cross_act.py) builds the graph of citations between Acts.

## Check a finding against the official text

Before you cite a row or a theorem in public, or while you review an issue, check it against the official legislation.

1. Open the section at the ELI URL in the `url` column. The format is `https://revisedacts.lawreform.ie/eli/<year>/act/<num>/revised/en/html#SEC<N>`.
2. Check the citing section:
   - The quoted phrase appears word for word in the Revised Act.
   - The citing section is in force, not repealed, wholly substituted or uncommenced.
   - The quote is operative text, not an amendment footnote (`F-note`), an editorial note (`E-note`) or a repeals schedule.
3. Check the cited section:
   - Open it on `revisedacts.lawreform.ie`, or read the enacted text and the Legislation Directory at `irishstatutebook.ie/eli/<year>/act/<num>/enacted/en/html`.
   - Confirm whether it was repealed, deleted or never commenced. Note the repealing Act and the commencement order.
   - Look for an LRC editorial note that reads references to the old section as references to a new one.
   - Check whether Interpretation Act 2005 s.26(2)(f), s.27 or a transitional saving in the repealing Act keeps the reference in effect. Section 26(2)(f) reads a reference onto the re-enacted provision. Section 27 preserves accrued rights, liabilities and pending proceedings.
4. Check the hand-written models against official guidance:
   - For tax and PRSI, compare rates, bands, credits and worked examples with `revenue.ie` (TCA 1997, Finance Act 2025) and the Department of Social Protection's SW14 guide on `gov.ie` (SWCA 2005 s.13).
   - For leave and tenancy, compare with the Revised Acts for OWTA 1997 s.19 and RTA 2004 s.66.
   - For the Constitution, compare both the English and the Irish text at `irishstatutebook.ie/eli/cons/`.

## Code style

### Lean (`IeLaw/`)

- Use the toolchain in [`lean-toolchain`](lean-toolchain), `leanprover/lean4:v4.36.0`.
- Indent with 2 spaces. Give each module a short `/-! ... -/` header and each public definition or theorem a `/-- ... -/` docstring.
- Name definitions in `camelCase` (`landlordNotice`), theorems in `snake_case` (`usc_13000_cliff_edge`) and types and namespaces in `PascalCase`.
- Do not add an `axiom`, a `sorry` or `native_decide`. Every module in `IeLaw/` must pass `lake build` and `lake env lean --run tools/ci_check_all_axioms.lean`.

### Python (`tools/`)

- [`uv`](https://docs.astral.sh/uv/) manages Python 3.12 or later. Keep dependencies in [`pyproject.toml`](pyproject.toml) few.
- Generate Lean files and CSVs in a stable order and format, so a rerun produces no diff.
- Do not commit the downloaded texts in `data/`. Git ignores that folder.

### Public wording

- Take every public count from [`results/summary.json`](results/summary.json) or the CSVs in `results/`.
- Call each row in `results/faults.csv` a candidate or a lead to check, never an error. Call Consumer Credit Act 1995 s.8J ("section 61" or "6I") a possible typo.
- Do not use the Irish harp, the State crest, `gov.ie` branding or anything that suggests an official source.
