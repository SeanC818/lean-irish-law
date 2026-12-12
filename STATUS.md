# Status

## Done

- On `deslop`, the report in `results/index.html` is one plain column with six sections:
  1. Article 12.4.1° in Irish and English, on the same rows as the Lean declarations they become.
  2. The USC table, with one line on PRSI.
  3. A list of other findings.
  4. The grid of articles with rules in Lean.
  5. The evidence explorer.
  6. The commands to run it.
- The page has 247 visible words outside the explorer, the code, the footer and the article grid. The design detector and axe both report 0 issues, and nothing overflows from 320 to 1440 px in either theme.
- On narrow screens each candidate is two lines and the extract is hidden. That brings the 390 px page from 5,895 px to about 4,800 px tall.
- README, CONTRIBUTING, docs/TECHNICAL.md, FAQ, GLOSSARY and LAUNCH are rewritten in plain sentences. docs/FACTS.md only lost its long dashes. A script compared every number in each doc before and after, and none was added or changed.
- `overnight-final` merged site-a with the video, launch-kit and fact-check branches. The film is in `results/media/demo.mp4`, and its Remotion source is in `video/`.
- An earlier audit of the Lean code checks 2,372 theorems and 3,975 definitions in `IeLaw.*`. It found no custom axioms and no `sorryAx`. `lake build` runs 104 jobs.

## Next

- Review `deslop` and merge it into `main`.
- To publish, make `SeanC818/lean-irish-law` public, set GitHub Pages to deploy from GitHub Actions, then run the Pages workflow.
- The film now uses the site's look: the same off-white page, Newsreader and DM Sans, one green accent, and the hero's pale-green marks tying law text to Lean code. Each scene has one sentence plus its numbers or code. The film drops the PRSI 4.35% rate note, the €377 worked example and the Interpretation Act sections 26 and 27 caveat; the site's limits list still covers the last. The vertical cut renders to `video/out/demo-vertical.mp4`, which is not committed.

## How to run

```bash
./bin/dev
```

To rebuild only the report, with `data/` and the Lean build already in place:

```bash
uv run --python 3.12 python tools/audit_bilingual.py
uv run --python 3.12 python tools/audit.py
```

Running `tools/audit.py` rewrites the CSVs in `results/` with CRLF line endings and no content change. Revert them with `git checkout results/*.csv`.

## Decisions

- `tools/report.html` is the page template and `tools/audit.py` fills it in. Edit those files, not `results/index.html`.
- The hero code comes from the Lean source by declaration name, so it stays correct when line numbers change.
- The page counts flagged rows as leads to check, never as errors. Section 61 or 6I is a possible typo.
- The page has one accent colour, Newsreader for headings and quoted law, DM Sans for the rest, and monospace only for code.
