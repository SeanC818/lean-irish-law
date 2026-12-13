# Technical reference

This reference lists the counts, the pipeline stages, the theorems by module and the excluded records behind `lean-irish-law`. [`README.md`](../README.md) has the plain-English overview.

Lean's kernel proves properties of the hand-written models. It also checks that the status tables, which Python builds from the official HTML, XML, JSON and PDF texts, agree with each other. The parsing runs in Python, outside the kernel. Under Interpretation Act 2005 ss. 26(2)(f) and 27, a flagged citation of a repealed section is a candidate found in the data, not a legal defect that anyone has ruled on.

## Counts

`./bin/dev` and CI (`.github/workflows/verify.yml`) produce these counts. CI runs `164` Lake build jobs and allows only the standard Lean axioms `propext`, `Classical.choice` and `Quot.sound`, with `0` custom axioms and `0` uses of `sorryAx`. The corpus and candidate counts match [`results/summary.json`](../results/summary.json).

| Metric | Count |
|---|---:|
| Theorems listed in the report's Proofs panel | 110 |
| Declarations in `IeLaw.*` checked by the CI axiom and definition gate | 3,712 theorems (`1,134` public, `853` private, `1,725` compiler auxiliary) and 5,704 definitions |
| Bunreacht na hÉireann coverage (`Registry.lean`) | All 52 Articles have a Lean model: `31` exact rules, `16` with court-decided tests as inputs, `5` declaratory. All 52 are indexed in both languages, and the numbered-clause counts match in `52/52`. |
| Hand-written statute and tax modules | 23: `6` tax, `6` employment, `5` housing, `6` other statutes (listed in `summary.json` under `statute_modules`) |
| LRC Revised Acts (1924 to 2025, 20 shards) | 587. `528` have non-empty reference proofs. 35,809 body sections: `32,728` in force, `2,843` repealed, `238` uncommenced. |
| Cross-references checked at both ends in Lean 4, without overlap | 28,863: `26,457` within Revised Acts, `2,245` between Acts and `161` in Bill PDFs. `3,357` references in `6` enacted XML Acts are checked separately. |
| Citations from a section in force to a repealed section | 419: `343` within an Act and `76` between Acts |
| Rows in `results/faults.csv` | 480: the `419` citations above and `61` possible LRC wording slips (`8` in plain text, `53` at amendment splices) |
| 2026 Bills (snapshot of 2026-12-11, first 25 current Bills, 10 PDFs) | 22 references to sections in the collection, all `.inForce`: `15` amendment directives and `7` plain citations. `0` repealed, `0` uncommenced. `7` references point outside the collection and are listed separately. |

## Pipeline (`bin/dev`)

`./bin/dev` rebuilds the corpus, the proofs, the axiom gate and the outputs from the official sources. Git ignores `data/`.

| Stage | Scripts or commands | What it does |
|---:|---|---|
| 1/8 | `tools/fetch_constitution.py`, `tools/fetch_acts.py`, `tools/fetch_revised.py`, `tools/fetch_bills.py` | Fetches the texts from `irishstatutebook.ie`, `revisedacts.lawreform.ie` and `api.oireachtas.ie`. |
| 2/8 | `tools/audit_bilingual.py`, `tools/lint_bill.py`, `tools/lint_bill_pdf.py`, `tools/lint_bill_amendments.py` | Checks the English and Irish constitutional excerpts word for word and compares their numbered clauses. Checks 2026 Bill metadata, PDFs and amendment directives. |
| 3/8 | `tools/gen_lean.py` | Writes `IeLaw/Constitution/Corpus.lean` and the 6 enacted XML Act modules in `IeLaw/Acts/`. |
| 4/8 | `tools/gen_revised_corpus.py` | Writes 20 Lean 4 shards (`IeLaw/RevisedCorpus/Shard00.lean` to `Shard19.lean`) for the 587 Revised Acts. |
| 5/8 | `tools/scan_cross_act.py` | Writes the graph of citations between Acts to `IeLaw/CrossAct/Graph.lean`. |
| 6/8 | `tools/scan_logic.py` | Scans the 587 Revised Acts for citations from sections in force to repealed sections, for LRC wording slips and for excluded records. |
| 7/8 | `lake build` | Compiles and kernel-checks every module in `IeLaw.*`. |
| 8/8 | `lake env lean --run tools/ci_check_all_axioms.lean`, `tools/audit.py` | Runs the axiom and definition gate, then writes `results/summary.json`, the CSVs and `results/index.html`. |

[`tools/law_patterns.py`](../tools/law_patterns.py) holds the shared citation patterns.

## Modules and theorems

### Kernel ([`IeLaw/Kernel.lean`](../IeLaw/Kernel.lean))

Defines the three section statuses (`inForce`, `repealed`, `uncommenced`) and the `CompactAct` soundness theorems.

- `CompactAct.refValid_sound`: the citing section and the cited section both exist and are `.inForce`.
- `CompactAct.refTargetsRepealed_sound`: the citing section is `.inForce`, the cited section is `.repealed`, and no `.inForce` section in that Act has the same number.

### 2026 tax ([`IeLaw/Tax/`](../IeLaw/Tax/))

#### Income tax, USC and Class A PRSI ([`IncomeTax2026.lean`](../IeLaw/Tax/IncomeTax2026.lean))

Models 2026 rules from revenue.ie, TCA 1997, Finance Act 2025 and the Department of Social Protection for a single PAYE employee, in whole cents. Standard USC rates are `0.5%` to `€12,012`, `2%` to `€28,700`, `3%` to `€70,044` and `8%` above. PAYE is `20%` to `€44,000` and `40%` above, with credits of `€2,000 + €2,000`. This module uses the standard USC rates. `USCReduced2026.lean` adds the reduced rates. Employer PRSI is not modelled.

- `usc_13000_cliff_edge`: `€13,000.00` gives `€13,000.00` net and `€13,001.00` gives `€12,921.16` net, with `€79.84` of USC and a net change of `−€78.84`.
- `usc_dead_zone_every_cent_1300001_to_1308143` and `usc_first_recovery_cent_is_1308144`: every cent from `€13,000.01` to `€13,081.43` gives less net annual pay than `€13,000.00`. Net pay first reaches `€13,000.00` at `€13,081.44` when each band rounds down. With exact or half-up rounding it is `€13,081.45`.
- `prsi_dept_worked_example_377`: reproduces the Department of Social Protection's 2026 example. At `€377.00` a week and `4.35%`, gross PRSI is `€16.40`, the credit is `€7.83` and net PRSI is `€8.57`.
- `prsi_352_cliff_edge_oct2026` and `prsi_352_cliff_edge_jan2026`: going from `€352.00` to `€352.01` a week costs `−€3.30` a week, or `−€171.60` over 52 weeks, at the October 2026 rate of `4.35%`. At the January to September 2026 rate of `4.20%` it costs `−€2.77` a week.
- `prsi_credit_first_exhausted_at_42398`: the `€12` weekly credit falls by `1/6` above `€352.01`, with half cents rounded up. It is `€0.01` at `€423.97` a week and first reaches `€0.00` at `€423.98`.
- `paye_net_is_globally_monotonic`: income tax alone has no cliff edge. Net pay never falls when `g₁ ≤ g₂`.

#### Take-home pay ([`TakeHome2026.lean`](../IeLaw/Tax/TakeHome2026.lean))

Income tax, USC and Class A PRSI together for a single PAYE employee paid 52 equal weekly amounts, with PRSI at `4.2%` for 39 weeks and `4.35%` for 13.

- `raise_lowers_iff_mem_cliffList` and `cliff_count`: from `€0` to `€100,000`, a `€1` raise lowers take-home pay at exactly `61` whole-euro incomes.
- `worst_raise_loss`: the worst is `€18,304` to `€18,305`, where PRSI starts, at `−€150.47`.
- `cliff_sizes`: `€78.84` at `€13,000`, `€150.47` at `€18,304`, and `6`, `13` or `26` cents at the other 59, all inside the PRSI credit taper from `€18,714` to `€21,834`.
- `takeHome_monotone_below_18304` and `takeHome_monotone_above_22100`: no other cliffs, at any income. The band from `€18,300` to `€22,099` is checked income by income in the kernel (`taper_checked`).
- `reduced_usc_60000_take_home_cliff`: on the reduced USC rates, `€60,000` to `€60,001` costs `€312.43`, and take-home pay recovers at `€60,594`.

#### Other 2026 tax modules

- [`USCReduced2026.lean`](../IeLaw/Tax/USCReduced2026.lean): reduced USC for people aged 70 or over or with a full medical card, up to `€60,000`. `usc_60000_cliff` (`+€313.03` USC, `−€312.03` after USC), `usc_60000_dead_zone` (to `€60,322.67`), `reduced_net_monotone_between_edges`.
- [`PRSIClassS2026.lean`](../IeLaw/Tax/PRSIClassS2026.lean): self-employed PRSI with the `€5,000` threshold and `€650` minimum. `classS_5000_cliff_euro` (`−€649`), `classS_dead_zone` (to `€5,649.98`), `classS_net_monotone_above_threshold`.
- [`IncomeTaxStatus2026.lean`](../IeLaw/Tax/IncomeTaxStatus2026.lean): single, single parent, married one-income and two-income couples, and the home carer credit. `one_income_penalty_at_88000` (`€9,000`), `singleChildCarer_saving_above_48000` (`€2,700`), net income monotone for every status.
- [`LPT2026.lean`](../IeLaw/Tax/LPT2026.lean): Local Property Tax bands for 2026 to 2030, valued on 1 November 2025. `lpt_monotone`, `largest_jump` (`€263` at `€1,365,000`), `adjusted_monotone` for local factors from `−15%` to `+25%`.

### Working time and tenancy

[`IeLaw/Statutes/WorkingTime1997.lean`](../IeLaw/Statutes/WorkingTime1997.lean) models the Organisation of Working Time Act 1997.

- It models all three methods in s. 19(1)(a) to (c), the rule that the greatest entitlement applies, and the four-week cap (`s19_never_exceeds_four_working_weeks`).
- `s19_no_cliff_for_steady_part_timer`: a part-timer on a steady `26¼` hours a week for 52 weeks gets `105h` at both 1,364h and 1,365h, for any number of qualifying months.
- `s19_method_b_beats_c_for_9_months`: with 9 qualifying months of at least `117h`, method `(b)` gives `120h`. For a 40-hour week the jump at 1,365h is then `+40h`, from `120h` to `160h`.
- `s19_cliff_when_at_most_8_qualifying_months`: for a part-year employee on a 40-hour week with `≤8` qualifying months and no change of job, the last minute up to 1,365h adds `+50h 49m`, from `109h 11m` to `160h`. Leave accrued during certified sick leave under s. 19(1A) is noted but not modelled.
- `s19_changed_employment_still_allows_method_b`: a change of job rules out method `(a)` but keeps method `(b)`.
- `within48hAvg` connects ss. 11, 12, 13 and 15(1)(a). Within the 4 calendar months of s. 15(1)(a), the most 780-minute days is 63 for 120 to 121 days and 64 for 122 to 123 days.

[`IeLaw/Statutes/TenancyNotice.lean`](../IeLaw/Statutes/TenancyNotice.lean) models the Residential Tenancies Act 2004.

- It covers the standard s. 66 Tables 1 and 2. It leaves out the 28-day rule for student accommodation in s. 66(2B) to (2C), agreed shorter periods under s. 66(3) and s. 69, and default notices under ss. 67 and 68.
- It proves that both tables cover every duration (`landlord_notice_total`, `tenant_notice_total`), that notice never shortens as a tenancy lengthens (`landlord_notice_monotone`, `tenant_notice_monotone`), that the landlord's notice is always longer (`landlord_notice_strictly_exceeds_tenant`), and that it is exactly double at 8 years or more (`at_8_years_landlord_notice_is_double_tenant`, `224 = 2 × 112` days).

### Employment ([`IeLaw/Statutes/Employment/`](../IeLaw/Statutes/Employment/))

- [`RedundancyPayments.lean`](../IeLaw/Statutes/Employment/RedundancyPayments.lean): `€0` below 104 weeks, `€3,000` at 104 weeks and the `€600` cap (`cliff_at_104_vs_marginal_week_at_cap`), and the official examples (`official_worked_examples`).
- [`MinimumNotice1973.lean`](../IeLaw/Statutes/Employment/MinimumNotice1973.lean): the s. 4 table from 1 to 8 weeks, and employer notice longer than employee notice from 2 years (`employer_notice_strictly_exceeds_employee_from_2_years`).
- [`NationalMinimumWage2000.lean`](../IeLaw/Statutes/Employment/NationalMinimumWage2000.lean): 2026 rates of `€9.91`, `€11.32`, `€12.74` and `€14.15` (`min_wage_2026_published_table_exact`).
- [`FamilyLeave.lean`](../IeLaw/Statutes/Employment/FamilyLeave.lean): maternity, paternity, parent's and parental leave, up to `77` and `37` weeks for one child (`combined_single_child_statutory_leave`).
- [`UnfairDismissals1977.lean`](../IeLaw/Statutes/Employment/UnfairDismissals1977.lean): the 52-week service rule, the grounds that waive it, and the `104`, `4` and `260` week compensation caps.
- [`WorkingTimeHolidaysAndWeeklyLimit.lean`](../IeLaw/Statutes/Employment/WorkingTimeHolidaysAndWeeklyLimit.lean): the 10 public holidays, St Brigid's Day, the 40-hour part-time rule and the s. 15 reference periods.

### Housing ([`IeLaw/Statutes/Housing/`](../IeLaw/Statutes/Housing/))

- [`RentCap2026.lean`](../IeLaw/Statutes/Housing/RentCap2026.lean): the lower of 2% a year and inflation under s. 19, the new-build exemption and the six-year reset for tenancies from 1 March 2026.
- [`RentReviewFrequency.lean`](../IeLaw/Statutes/Housing/RentReviewFrequency.lean): the 12-month review gap in s. 20 and the 24-month transitional gap.
- [`DepositCap.lean`](../IeLaw/Statutes/Housing/DepositCap.lean): one month's deposit and one month's advance rent under s. 19B.
- [`TerminationGrounds.lean`](../IeLaw/Statutes/Housing/TerminationGrounds.lean): the s. 34 grounds, Part 4 at 6 months, and the s. 35B limits on no-fault grounds from 1 March 2026.
- [`TenantTermination.lean`](../IeLaw/Statutes/Housing/TenantTermination.lean): tenant notice for fixed-term and periodic tenancies, and the 28-day rule for student accommodation.

### Courts, time limits and elections

- [`CourtsJurisdiction.lean`](../IeLaw/Statutes/CourtsJurisdiction.lean): District Court to `€15,000`, Circuit Court to `€60,000` for personal injury and `€75,000` otherwise.
- [`Limitations.lean`](../IeLaw/Statutes/Limitations.lean): 2, 6, 12 and 30 year limitation periods and the date of knowledge for personal injury.
- [`Interpretation.lean`](../IeLaw/Statutes/Interpretation.lean): counting days under the Interpretation Act 2005 s. 18(h), office closures, and the age of majority.
- [`Elections.lean`](../IeLaw/Statutes/Elections.lean): voting age and the Droop quota under the Electoral Act 1992 s. 120.

### Bunreacht na hÉireann (`IeLaw/Constitution/`)

The modules are [`Bilingual.lean`](../IeLaw/Constitution/Bilingual.lean), [`Corpus.lean`](../IeLaw/Constitution/Corpus.lean), [`Presidency.lean`](../IeLaw/Constitution/Presidency.lean), [`Oireachtas.lean`](../IeLaw/Constitution/Oireachtas.lean), [`Legislation.lean`](../IeLaw/Constitution/Legislation.lean), [`Emergency.lean`](../IeLaw/Constitution/Emergency.lean), [`Government.lean`](../IeLaw/Constitution/Government.lean), [`CourtsAndEU.lean`](../IeLaw/Constitution/CourtsAndEU.lean), [`Amendments.lean`](../IeLaw/Constitution/Amendments.lean), [`Referendum.lean`](../IeLaw/Constitution/Referendum.lean), [`Theorems.lean`](../IeLaw/Constitution/Theorems.lean), [`Registry.lean`](../IeLaw/Constitution/Registry.lean), and from the `complete` branch [`Nation.lean`](../IeLaw/Constitution/Nation.lean), [`State.lean`](../IeLaw/Constitution/State.lean), [`Finance.lean`](../IeLaw/Constitution/Finance.lean), [`Seanad.lean`](../IeLaw/Constitution/Seanad.lean), [`PresidentPowers.lean`](../IeLaw/Constitution/PresidentPowers.lean), [`LocalGovernment.lean`](../IeLaw/Constitution/LocalGovernment.lean), [`Officers.lean`](../IeLaw/Constitution/Officers.lean), [`Courts.lean`](../IeLaw/Constitution/Courts.lean), [`Rights.lean`](../IeLaw/Constitution/Rights.lean) and [`Transitory.lean`](../IeLaw/Constitution/Transitory.lean).

- All 52 Articles have a Lean model (`registry_all_articles_formalized`). `31` are exact rules. `16` take a court-decided test, such as proportionality or the common good, as an input. `5` (Articles 1, 4, 5, 7 and 45) are declaratory: a typed record of the text and a structural theorem.
- All 52 articles are indexed in both languages, with word-for-word excerpts and SHA-256 digests of the full text from `irishstatutebook.ie/eli/cons/`. The Article 50 excerpt ends where the article ends: `583` characters in English and `558` in Irish.
- Theorems include:
  - Irish-text priority under Art. 12.4.1° and Art. 25.5.4° (`art12_4_1_texts_diverge_at_34`, `art12_4_1_primacy_excludes_34`).
  - The referendum rules of Art. 47.1, Art. 47.2 and Art. 27. A tie defeats an amendment. An ordinary Bill is blocked only by a No majority that is also at least 1/3 of registered voters.
  - The Art. 46.5° order of passage, referendum and signature.
  - Under *Riordan* and *Finn*, courts cannot review the substance of an amendment once it is enacted.
  - Same-day signing under Art. 25.3° for Art. 24 Bills, and the fixed 60-seat Seanad in Art. 27 petitions.
  - Impeachment under Art. 12.10 and the grounds for removing a judge under Art. 35.4°.
  - Since 1941, the Art. 28.3.3° emergency provision needs a current or past conflict before it can continue (`resolutions_alone_without_conflict_cannot_activate_shield`).
  - The 2013 Court of Appeal amendment, the Census 2022 bounds on Dáil seats `[172, 257]` and the uniqueness of the PR-STV Droop quota winner.
  - Article 3 needs a majority in each jurisdiction (`pooled_majority_cannot_cure_tie`). The President can refuse a dissolution only when a Taoiseach has lost majority support (`refusal_iff`). Treason has no citizenship test (`art39_no_citizenship_element`). The Constitution sets no minimum separation period for divorce (`art41_3_2_no_constitutional_separation_period`).

### Revised Acts and citations between Acts

- 587 LRC Revised Acts (`IeLaw/RevisedCorpus/Shard00.lean` to `Shard19.lean`) contain `35,809` body sections: `32,728` in force, `2,843` repealed and `238` uncommenced. Schedules are not body sections. The shards check `26,457` references within Acts and flag `343` citations from sections in force to repealed sections, after savings are removed.
- [`IeLaw/CrossAct/Graph.lean`](../IeLaw/CrossAct/Graph.lean) checks `2,245` citations between Acts (`all_valid_cross_act_edges_proved`) and flags `76` citations from sections in force to repealed sections, after savings are removed (`all_repealed_cross_act_edges_proved`). It skips "Repeals" sections and amendment-history notes in brackets. One flagged citation is Consumer Credit Act 1995 s. 8J(2), which cites Central Bank Act 1942 s. 61 ("Copyright in coins", repealed 1.05.1951). It may have meant s. 6I (annual reports, repealed 1.10.2010).
- `IeLaw/Acts/` checks `6` enacted XML Acts (`Companies2014`, `ConsumerRights2022`, `DataProtection2018`, `OrganisationOfWorkingTime1997`, `PlanningAndDevelopment2000`, `ResidentialTenancies2004`) and `3,357` internal references, separately from the Revised Acts.

### 2026 Bills ([`IeLaw/Bills/`](../IeLaw/Bills/))

- The snapshot from `api.oireachtas.ie` is dated `2026-12-11`. `LiveLint.lean` checks the procedure of the first `25` current Bills. `PdfLint.lean` checks `161` distinct internal references in `10` initiated Bill PDFs. `AmendmentLint.lean` checks the amendment directives. It skips tables of contents and resolves "Principal Act" and "Act of YYYY" to the Act meant.
- `22` references point at sections in the collection, and all are `.inForce`: `15` amendment directives and `7` plain citations. `0` are repealed and `0` uncommenced. `7` references point outside the collection and are listed separately. Bill types are estimated from titles, without Money Bill certificates.

## Axiom and definition gate (`tools/ci_check_all_axioms.lean`)

The gate reads the compiled Lean environment by module (`modName == IeLaw || modName.getRoot == IeLaw`), so a declaration outside `namespace IeLaw` is still checked. It fails when:

- an `IeLaw` module declares a custom axiom
- a theorem or definition depends on an axiom other than `propext`, `Classical.choice` and `Quot.sound`, such as `sorryAx` or `Lean.ofReduceBool`
- the public theorem count falls below `500`, which catches an empty build

## Output files (`results/`)

`results/faults.csv` holds only the candidates. Records that still have legal effect, or are historical text, go to their own CSVs.

| File | Rows | Contents |
|---|---:|---|
| [`results/faults.csv`](../results/faults.csv) | 480 | `343` citations within an Act and `76` between Acts from sections in force to repealed sections, and `61` possible LRC repeated words (`53` at amendment splices, `8` in plain text) |
| [`results/transitional_savings.csv`](../results/transitional_savings.csv) | 49 | Citations covered by an express transitional saving (`34` within an Act, `15` between Acts) |
| [`results/resolved_by_reenactment.csv`](../results/resolved_by_reenactment.csv) | 7 | Repealed sections that an LRC editorial note links to a re-enactment (`3` within an Act, `4` between Acts) |
| [`results/uncommenced_references.csv`](../results/uncommenced_references.csv) | 25 | Sections in force that cite uncommenced sections (`24` within an Act, `1` between Acts) |
| [`results/missing_section_candidates.csv`](../results/missing_section_candidates.csv) | 363 | Citations of sections the parser could not find, kept apart until the parser or source is checked |
| [`results/unconverted_punt_text.csv`](../results/unconverted_punt_text.csv) | 297 | Pre-euro `£` amounts, converted in law by the EMU Act 1998 or the Fines Act 2010 |
| [`results/summary.json`](../results/summary.json) | | The counts behind the README, the report and the launch material |
| `results/index.html` | | The report, generated from `tools/report.html` by `tools/audit.py` |

## CI and deployment

- [`.github/workflows/verify.yml`](../.github/workflows/verify.yml) runs `lake build` and `lake env lean --run tools/ci_check_all_axioms.lean` on pushes to `main` and on pull requests.
- [`.github/workflows/pages.yml`](../.github/workflows/pages.yml) deploys `results/` to GitHub Pages when run by hand (`workflow_dispatch`). It runs `lake build` and the axiom gate first.
