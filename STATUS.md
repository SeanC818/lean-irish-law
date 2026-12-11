# Project Status — lean-irish-law

## What's done
- Complete, anti-slop audited 8-stage `./bin/dev` pipeline verified (`Build completed successfully (96 jobs)`) and pushed to `SeanC818/lean-irish-law`:
  - **1,265 zero-axiom Lean 4 theorems** audited via `#print axioms` (`0` custom axioms, `0 sorry`).
  - **All 52 / 52 Articles of *Bunreacht na hÉireann*** accounted for by Lean's kernel (`52/52` exact EN/GA °-clause parity), plus historical 1937–2026 & rejected 2013 Seanad Abolition "What-If" impact proofs (`IeLaw/Constitution/Amendments.lean`).
  - **2026 Irish PAYE + USC + PRSI Cliff-Edge Proofs (`IeLaw/Tax/IncomeTax2026.lean`)**: Exact integer-cent proofs of the €13,000 USC cliff (−€78.84 from +€1 raise, €81 dead zone), €352/wk PRSI Class A cliff (−€3.30/wk at Oct 2026 4.35% rate), and global monotonicity of PAYE alone.
  - **Whole-of-Ireland Cross-Act Citation Graph (`IeLaw/CrossAct/Graph.lean`)**: 2,381 valid cross-Act citations + 119 live → repealed cross-Act bugs proved in Lean 4.
  - **All 587 Consolidated LRC Revised Acts (1924–2025, 20 Lean shards)**: 35,962 sections (`3,084` repealed), 38,360 live valid cross-references proved, 552 intra-Act live → repealed references proved.
  - **6 Enacted eISB Acts + 25 Live 2026 Oireachtas Bills + 10 Initiated Bill PDFs**: 4,289 enacted refs + 231 live Bill PDF refs proved pre-enactment.
  - **Anti-Slop Data Hygiene**: Fixed LRC HTML `id="SEC..."` and leading-number parsing (eliminating 30/31 false-positive duplicate-section artifacts), and separated `1,150` high-confidence verified faults (`results/faults.csv`) from `677` unresolved missing-section candidates (`results/missing_section_candidates.csv`).
  - **Editorial Interactive Demo & Workflows**: `results/index.html` with live Age 34/35 EN/GA toggle, 2026 Tax Cliff-Edge slider, Art. 47 Referendum low-turnout simulator, searchable fault explorer, plus `.github/workflows/verify.yml` (CI) and `.github/workflows/pages.yml` (GitHub Pages).

## What's next
- Ready to flip `SeanC818/lean-irish-law` public & enable GitHub Pages (`Settings → Pages → Source: GitHub Actions`) whenever you want to publish the live demo.

## How to run
```bash
./bin/dev
```
