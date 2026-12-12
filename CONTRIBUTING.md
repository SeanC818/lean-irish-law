# Contributing to `lean-irish-law`

Thank you for helping improve open-source formalisations and structural checks of Irish law. Contributions are welcome from Lean developers, legal researchers, solicitors, barristers, students, and curious readers — you do not need to write Lean code to verify a candidate or report a false positive.

> **Reminder:** This is an independent open-source research project. It is not a government website, is not affiliated with the Government of Ireland, the Oireachtas, or the Law Reform Commission, and does not provide legal advice.

---

## 1. How to add a statute module in Lean

Hand-written statutory models live under `IeLaw/Statutes/` (or `IeLaw/Tax/` and `IeLaw/Constitution/` for tax and constitutional rules). Follow [`IeLaw/Statutes/TenancyNotice.lean`](IeLaw/Statutes/TenancyNotice.lean) and [`IeLaw/Statutes/WorkingTime1997.lean`](IeLaw/Statutes/WorkingTime1997.lean) as templates.

### Step-by-step

1. **Propose the statute (optional for small PRs):** Open a [New Statute issue](.github/ISSUE_TEMPLATE/new-statute.yml) so we avoid duplicate work and agree on scope.
2. **Pin the primary source:** Start your file with a `/-! ... -/` module docstring citing:
   - the full short title, Act number, and year (e.g., *Residential Tenancies Act 2004 (No. 27 of 2004)*),
   - the exact sections modelled and the official ELI URL (`irishstatutebook.ie` or `revisedacts.lawreform.ie`),
   - the "updated to" date of the Revised Act or statutory parameters, and
   - **explicit scope exclusions** (every statutory exception, sub-section, or secondary S.I. not modelled).
3. **Create the module:** Add `IeLaw/Statutes/<ShortName>.lean` inside `namespace IeLaw.Statutes.<ShortName>`.
   - Represent currency, time, and counts with exact integer units (`Nat` or `Int` cents, minutes, days, whole months) — never floating-point arithmetic.
   - Include both **concrete worked-example / boundary theorems** (discharged with `by decide`) and **universal structural theorems** (totality, monotonicity, caps, cliff-edge characterisations, discharged with `omega` / `simp` / structural tactics).
4. **Register the module:** Import your module in [`IeLaw/Statutes.lean`](IeLaw/Statutes.lean) (which is imported by [`IeLaw.lean`](IeLaw.lean)).
5. **Verify locally with the full CI gate:**
   ```bash
   lake build
   lake env lean --run tools/ci_check_all_axioms.lean
   ```
   Your PR must compile cleanly with **zero custom axioms** and **zero `sorry`**. Do **not** use `native_decide` — it introduces `Lean.ofReduceBool`, which the CI axiom gate rejects.

---

## 2. How to report a false positive in `results/faults.csv`

Every row in [`results/faults.csv`](results/faults.csv) is a **candidate** (a lead to check), never a confirmed legal error. Because HTML/XML/PDF parsing happens in Python outside Lean's kernel, false positives can occur when:
- a transitional saving clause or LRC Editorial Note was phrased in a way the parser did not recognise,
- **Interpretation Act 2005 s.26(2)(f)** substitutes a re-enacted provision for the repealed target,
- a section header, repeal banner, or amendment splice was misclassified by regex, or
- the Law Reform Commission has published a newer revision since the last `./bin/dev` run.

### How to report it

1. Open a [False Positive issue](.github/ISSUE_TEMPLATE/false-positive.yml).
2. Paste the exact row from `results/faults.csv` (`corpus`, `title`, `provision`, `family`, `kind`, and `quote`).
3. Include the official `revisedacts.lawreform.ie` or `irishstatutebook.ie` link and explain why the reference is legally effective or misparsed (e.g., citing the saving provision, E-note, or re-enacting section).
4. If you also want to submit a parser fix in a PR, check:
   - [`tools/law_patterns.py`](tools/law_patterns.py) — shared citation and repeal-note regexes,
   - [`tools/fetch_revised.py`](tools/fetch_revised.py) — section extraction and 3-state status (`inForce` / `repealed` / `uncommenced`),
   - [`tools/scan_logic.py`](tools/scan_logic.py) — intra-Act reference and wording-slip scanner,
   - [`tools/scan_cross_act.py`](tools/scan_cross_act.py) — cross-Act citation graph scanner.

---

## 3. How to verify a finding against official Irish sources

Before citing any row from `results/faults.csv` or any theorem in public — or when reviewing an issue — check it directly against the official legislation:

1. **Open the source section:** Follow the ELI URL in the `url` column of `results/faults.csv` (format: `https://revisedacts.lawreform.ie/eli/<year>/act/<num>/revised/en/html#SEC<N>`).
2. **Confirm the citing section's text and status:**
   - Verify the quoted phrase appears verbatim in the Revised Act.
   - Check that the citing section itself is in force (not repealed, substituted in full, or marked uncommenced).
   - Check whether the quote is inside an amendment-history footnote (`F-note`), an Editorial Note (`E-note`), or a `"Repeals"` schedule rather than operative statutory text.
3. **Check the cited target section:**
   - Navigate to the target section on `revisedacts.lawreform.ie` (or check the enacted text and Legislation Directory on `irishstatutebook.ie/eli/<year>/act/<num>/enacted/en/html`).
   - Confirm whether the target was repealed, deleted, or never commenced, and note the repealing Act and commencement S.I.
   - Look for **LRC Editorial Notes (`E-notes`)** explaining that references to the old section are construed as references to a replacement provision.
   - Check whether **Interpretation Act 2005 s.26(2)(f)** (references to a repealed enactment read onto its re-enactment) or **s.27** (accrued rights, liabilities, or pending proceedings), or an express transitional saving in the repealing Act, keeps the reference operative.
4. **Verify hand-written models against official guidance:**
   - **Tax & PRSI:** Cross-check rates, bands, credits, and worked examples against `revenue.ie` (TCA 1997 / Finance Act 2025) and `gov.ie` (Department of Social Protection SW14 guide / SWCA 2005 s.13).
   - **Employment & Housing:** Cross-check against the LRC Revised Acts for OWTA 1997 s.19 and RTA 2004 s.66.
   - **Constitution:** Cross-check both English and Irish texts verbatim at `irishstatutebook.ie/eli/cons/`.

---

## 4. Code style and editorial rules

### Lean 4 (`IeLaw/`)
- **Toolchain:** Match [`lean-toolchain`](lean-toolchain) (`leanprover/lean4:v4.36.0`).
- **Formatting:** 2-space indentation; concise `/-! ... -/` module header and `/-- ... -/` docstrings on public definitions and theorems.
- **Naming:** `camelCase` for definitions (`landlordNotice`, `netAnnualCents`), `snake_case` for theorems (`usc_13000_cliff_edge`, `s19_no_cliff_for_steady_part_timer`), `PascalCase` for types and namespaces.
- **Soundness:** Zero custom `axiom`, zero `sorry`, zero `native_decide`. Every module under `IeLaw/` must pass `lake build` and `lake env lean --run tools/ci_check_all_axioms.lean`.

### Python (`tools/`)
- Managed with [`uv`](https://docs.astral.sh/uv/) (Python 3.12+, minimal dependencies in [`pyproject.toml`](pyproject.toml)).
- Keep generated Lean files and CSV outputs **deterministic** (stable sort order, reproducible formatting) so diffs stay minimal.
- Never commit downloaded legislative texts under `data/` (gitignored).

### Documentation and public wording
- **Exact numbers only:** Every public count must come from [`results/summary.json`](results/summary.json) or the CSVs in `results/`.
- **Keep "candidate", never "error":** Always describe flagged rows in `results/faults.csv` as *candidates* or *leads to check*, and frame *Consumer Credit Act 1995* s.8J ("section 61" vs "6I") as a *possible typo*.
- **No State branding:** Never include the Irish harp, State crest, `gov.ie` branding, or anything implying official status.
