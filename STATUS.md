# Project Status — lean-irish-law

## What's done
- Hardened, deduplicated, zero-slop 8-stage `./bin/dev` pipeline verified (`Build completed successfully (104 jobs)`) and pushed to `SeanC818/lean-irish-law`:
  - **2,604 total `IeLaw.*` theorems audited** by `tools/ci_check_all_axioms.lean` (`0` custom axioms, `0 sorryAx`), including **1,873** public theorems and **83** core legal/soundness theorems; wired directly into GitHub Actions CI (`.github/workflows/verify.yml`).
  - **All 52 / 52 Articles of *Bunreacht na hÉireann*** verified (`52/52` EN/GA °-clause parity) with full Art. 20–27 legislative state machine (including `bothHousesPassAgreed`, complete Art. 27 petition/referendum/dissolution exits, Art. 24 temporal soundness, and end-to-end reachability witnesses from `.inDail`), 1937/1939/1941/2001 historical timeline proofs, and accurate 2013 Seanad Abolition counterfactual (`⅔` Dáil judicial removal gate).
  - **2026 Irish PAYE + USC + PRSI Proofs (`IeLaw/Tax/IncomeTax2026.lean`)**: Exact DSP worked-example match (`€377/wk @ 4.35% = €8.57` with half-up rounding & €352.01 base), universal cent-by-cent USC dead-zone proof (`€13,000.01–€13,081.43`, first recovery `€13,081.44`), €352/wk PRSI Class A cliff (−€3.30/wk), and global PAYE monotonicity.
  - **Everyday Irish Statutes (`IeLaw/Statutes/WorkingTime1997.lean`, `IeLaw/Statutes/TenancyNotice.lean`)**: Proved the OWTA 1997 s. 19 1,365-hour annual-leave cliff (+1 min → +50h 48m paid leave), 35h rest rule, 62-day cap on 13h shifts, s. 12(4) break exclusion, and RTA 2004 s. 66 Tables 1 & 2 monotonicity, strict asymmetry, and 8-year doubling.
  - **Live 2026 Bill → Consolidated Revised Act Amendment Linter (`IeLaw/Bills/AmendmentLint.lean`)**: Resolves explicit Act citations and `"Principal Act"` / `"Act of YYYY"` aliases across 10 live 2026 Bill PDFs, proving all 20 targeted sections exist and are `inForce` across the 587 consolidated Revised Acts.
  - **All 587 Consolidated LRC Revised Acts (1924–2025, 20 Lean shards)**: Deduplicated 1:1 (`25,737` unique valid refs, `410` unique witnessed live→repealed via `CompactAct.refTargetsRepealed`, `539` unique absent candidates via `CompactAct.refAbsent`), plus **2,381** valid and **119** live→repealed cross-Act edges (`IeLaw/CrossAct/Graph.lean`).
  - **Anti-Slop Hygiene & Interactive Demo**: Removed `"an An Post"` false positive, added `#SEC...` direct primary-source anchor links, tagged transitional `"notwithstanding the repeal"` savings, documented Proven-vs-Extracted and Interpretation Act 2005 ss. 26–27 caveats, and added a 4th interactive widget (OWTA 1997 leave cliff) to `results/index.html`.

## What's next
- Ready to flip `SeanC818/lean-irish-law` public & enable GitHub Pages (`Settings → Pages → Source: GitHub Actions`) whenever you want to publish the live demo.

## How to run
```bash
./bin/dev
```
