# Status

## Done

- Branch `complete` merges the six "complete the lot" branches into `deslop`. Every one of the 52 Articles now has a Lean model: 31 exact rules, 16 with court-decided tests as inputs and 5 declaratory.
- New statute and tax modules cover 2026 income tax by status, reduced USC, Class S PRSI, take-home pay, Local Property Tax, minimum notice, redundancy, minimum wage, family leave, unfair dismissal, public holidays and the 48-hour week, the 2026 rent cap, rent reviews, deposits, termination grounds and tenant notice, court limits, limitation periods, counting days and election quotas.
- `lake build` runs 164 jobs. The axiom gate checks 3,712 theorems and 5,704 definitions with no custom axioms and no `sorryAx`. `tools/audit.py` now runs the gate and writes its counts, the Article tiers and the module list to `results/summary.json`.
- The report keeps one plain column. The 52-article grid is now a coverage list by area that says what is not covered. "Other findings" has five lines with proof links. The page has about 310 visible words outside the explorer, the code and the footer, counting the quoted Article 12.4.1° text. The design detector and axe report 0 issues, and nothing overflows from 320 to 1440 px in either theme.
- README, docs/FACTS.md (new sections 11 to 16), docs/TECHNICAL.md, FAQ and LAUNCH carry the new counts. The social card says all 52 Articles and 3,712 theorems.

## Next

- Read the separate fact-check of the new figures (`COMPLETE-FACTCHECK.md` in the overnight folder) and fix anything it finds.
- Review `complete` and merge it into `main`.
- To publish, make `SeanC818/lean-irish-law` public, set GitHub Pages to deploy from GitHub Actions, then run the Pages workflow.
- The film in `results/media/demo.mp4` still shows the earlier coverage. Re-render it if it should mention all 52 Articles.

## How to run

```bash
./bin/dev
```

To rebuild only the report, with `data/` and the Lean build already in place:

```bash
uv run --python 3.12 python tools/audit_bilingual.py
uv run --python 3.12 python tools/audit.py
```

Running `tools/audit.py` rewrites the CSVs in `results/` with CRLF line endings and no content change. Revert them with `git checkout results/*.csv`. It also runs the axiom gate, which takes about 40 seconds.

## Decisions

- `tools/report.html` is the page template and `tools/audit.py` fills it in. Edit those files, not `results/index.html`.
- The hero code comes from the Lean source by declaration name, so it stays correct when line numbers change.
- The page counts flagged rows as leads to check, never as errors. Section 61 or 6I is a possible typo.
- Every figure on the page is quoted from a Lean theorem. The computed ones, such as €150.47 and the 61 cliffs, are evaluated by `tools/audit.py` from the same definitions the theorems use, so a change in the Lean model changes the page.
- Where an Article or section turns on a judgment, the model takes it as an input instead of inventing a bright line.
- The page has one accent colour, Newsreader for headings and quoted law, DM Sans for the rest, and monospace only for code.
