# Project Status — lean-irish-law

## What's done
- `deslop`: rebuilt the report as one plain typographic column with six sections: the hero (Article 12.4.1° beside its Lean source), the USC table with a one-line PRSI follow-up, a list of other findings, the article coverage grid, the evidence explorer and "Run it yourself". Removed the illustrations, the book mockup, the card grids, the colour bands, the film section, "Why law as code?" and the method wall. Limits now sit in one collapsed list of five bullets. The page has 249 visible words outside the explorer, code and footer (850+ before). Detector 0, axe 0, no overflow from 320 to 1440 px.
- Integrated on `overnight-final`: site-a (chosen design) plus the video, launch-kit and fact-check branches. Applied the FACTS.md corrections to the site copy (lowercase "uachtaráin"; the USC, PRSI and per-Act table wording were already in place), linked the FAQ, glossary and fact sheet, and set the social card as og:image. Checked at 390 and 1440 px in light and dark mode.
- Design A on `site-a` opens with the bilingual presidential age rule, then explains Lean through payslips, worked examples and coverage charts. The offline report embeds the fonts and illustrations. Each evidence tab has search, with category filters for candidates and Bills. The summary adds the article IDs and the worked examples. All previous summary fields and CSV records are unchanged.
- Checked all six tabs, filters, pagination, keyboard controls and both themes in Chromium at 320, 390, 768, 1024 and 1440 px. The web film and poster from the video branch are in `results/media/`. The player shows native controls after playback starts and stays hidden if the video is absent.
- Added a muted, captioned launch film in `video/` (Remotion 4.0.546): an 86-second 1920×1080 cut and a 42-second 1080×1920 cut. Figures come from `results/summary.json` and the Lean registry through `video/scripts/sync-data.mjs`. The web copy is `results/media/demo.mp4` (11.9 MB) with poster `results/media/demo-poster.jpg`. See `video/README.md` to preview or render.
- Halved the report copy, paired the Irish and English texts of Article 12.4.1° and moved the method, assumptions and exclusions into “How this works”. All table bodies and link destinations are preserved.
- Replaced the sliders and pay chart with five worked examples. The report generator now evaluates pay, leave and article coverage directly in Lean. The charts use the constitutional registry, the section counts and the candidate CSV. The hero pairs Article 12.4.1° with its Irish age rule and links to the repository.
- Applied the design review to the report template and generator. The 419 references count citations, including repeated targets. The 61 wording candidates bring the total to 480. Verified the six evidence tabs at 12 widths from 320 to 1,440 pixels in both themes.
- Rewrote and redesigned the independent report in `results/index.html`. The report now leads with the USC example and includes mobile tables, keyboard navigation, light and dark themes and a separate explanation of the proof limits. Edit `tools/report.html` for the page, `tools/audit.py` for table copy and `tools/audit_bilingual.py` for the bilingual notes. With cached data and an existing Lean build, run the two Python scripts in the order `audit_bilingual.py`, then `audit.py` to refresh it.
- Full 5-provider adversarial council audit completed and every valid finding fixed, rebuilt (`Build completed successfully (104 jobs)`), audited, and pushed to `SeanC818/lean-irish-law`:
  - **Module-Indexed Full Axiom + Definition Gate (`tools/ci_check_all_axioms.lean`)**: Audits **2,372** theorems (`831` public, `819` private, `722` compiler-aux) + **3,975** definitions across all compiled `IeLaw.*` modules — `0` custom axioms, `0 sorryAx` (standard Lean axioms only). Zero empty-list filler theorems anywhere in the repo.
  - **Honest Counts & Non-Overlapping Provenance**: **82** strictly hand-written core theorems; **28,863** valid non-overlapping two-endpoint refs (`26,457` Revised Acts after recovering ~1,420 `"of this Act"` citations + `2,245` Cross-Act + `161` deduplicated Bill PDFs; `3,357` enacted XML refs and `22` target-side Bill targets reported separately).
  - **3-State Status, E-Notes & Parser Hygiene (`tools/law_patterns.py`, `fetch_revised.py`, `scan_logic.py`, `scan_cross_act.py`, `fetch_constitution.py`, `audit_bilingual.py`)**:
    - Tracks `inForce`, `repealed`, and `uncommenced` (`238` uncommenced body sections, `25` live→uncommenced refs separated out).
    - Excludes Schedule rules from body sections (eliminating the fabricated EPEA 1997 Rule 13 anomaly), excludes `"Repeals"` sections and amendment-history parentheticals from cross-Act faults, preserves opening `F..[` markers (`8` clean prose vs `53` LRC splices), and extracts LRC Editorial Notes (`7` re-enactment resolutions).
    - Cleanly bounds Article 50 (`583` chars EN / `558` chars GA) and asserts all 3 EN/GA bilingual audit phrases verbatim against `bunreacht.json`.
  - **Statutory & Constitutional Fidelity**:
    - Complete 3-limb OWTA 1997 s. 19(1)(a)–(c) + `max` proviso (`WorkingTime1997.lean`), real 120–123d spans (`s. 15(1)(a)`), RTA s. 66(2B) caveat (`TenancyNotice.lean`), exact PRSI credit exhaustion at `€423.98` (`IncomeTax2026.lean`).
    - Prior-conflict-gated post-1941 Art. 28.3.3° emergency continuation (`Emergency.lean`), bounded Art. 12.10 impeachment (`Presidency.lean`), Art. 35.4° grounds (`CourtsAndEU.lean`), enacted-only *Riordan*/*Finn* amendment immunity (`Legislation.lean`, `Theorems.lean`), 2013 Court of Appeal snapshot (`Amendments.lean`), and honest 24-formalized / 52-indexed coverage ledger (`Registry.lean`).
  - **CI & Pages**: `.github/workflows/pages.yml` now requires `verify` (`lake build` + axiom gate) and uses manual `workflow_dispatch` while private so pushes stop turning red.

## What's next
- Design A is ready for comparison. Regenerate with `python3 tools/audit.py` after updating media or copy if cached data and the Lean build are available.
- Ready to flip `SeanC818/lean-irish-law` public & enable GitHub Pages (`Settings → Pages → Source: GitHub Actions`, then trigger `Deploy Interactive Report to GitHub Pages`) whenever you want to publish.

## How to run
```bash
./bin/dev
```
