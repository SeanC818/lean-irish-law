# Launch drafts

These are drafts for the repository owner to edit and post by hand. Nothing here has been posted or sent.

Every number matches [`results/summary.json`](../results/summary.json). The 419 and 480 rows are always candidates or leads to check, never confirmed errors. Consumer Credit Act 1995 s.8J ("section 61" or "6I") is always a possible typo. Every draft says the project is not affiliated with the State and is not legal advice.

## Announcement

I have been building `lean-irish-law`, an independent open-source project that writes parts of Irish law as code. It models legislation in [Lean 4](https://lean-lang.org/), a proof assistant, and checks it against the official open texts from the electronic Irish Statute Book, the Houses of the Oireachtas API and the Law Reform Commission's Revised Acts. The repository has 82 hand-written proofs. They cover 24 of the 52 articles of Bunreacht na hÉireann, with all 52 indexed in both languages, plus the 2026 standard-rate USC and Class A PRSI cliff edges, annual leave under the Organisation of Working Time Act 1997 and the notice tables in the Residential Tenancies Act 2004. A CI gate confirms there are no custom axioms and no `sorry` placeholders.

The pipeline also reads 587 Revised Acts. They hold 35,809 body sections: 32,728 in force, 2,843 repealed and 238 uncommenced. It checks every cross-reference against section status, and 28,863 references check out at both ends across the Revised Acts, citations between Acts and a snapshot of 2026 Bills. Sections in force cite a repealed section 419 times, 343 within the same Act and 76 across Acts. With 61 possible repeated-word slips, that makes 480 candidates. Each is a lead for a person to review, not a confirmed error, because Interpretation Act 2005 ss. 26 and 27 and transitional savings often keep such references in effect. This is an independent research project. It is not a government website, it is not affiliated with the Government of Ireland, the Oireachtas or the Law Reform Commission, and it is not legal advice. The code, proofs and CSVs are open source under the MIT Licence, so anyone can check, dispute or reproduce every figure.

## Show HN

**Title:**
`Show HN: lean-irish-law, Irish law as open-source code in Lean 4`

**Text:**
I built an independent open-source project that models parts of Irish law in Lean 4 and checks the cross-references in 587 Law Reform Commission Revised Acts (35,809 body sections).

Some things Lean proves about the models, with no custom axioms and no `sorry`, checked by a CI gate:

- USC, 2026 standard rates (TCA 1997 s.531AM(2)). Going from €13,000 to €13,001 gross brings €79.84 of USC and cuts net pay to €12,921.16, a loss of €78.84. Every cent from €13,000.01 to €13,081.43 takes home less than €13,000. Break-even is €13,081.44 when each band rounds down, or €13,081.45 with half-up rounding. The model leaves out the reduced rates for medical card holders and people over 70.
- Class A PRSI, 2026 (SWCA 2005 s.13). Above €352.00 a week, employee PRSI applies to all reckonable earnings before credits. At the October 2026 rate of 4.35%, going from €352.00 to €352.01 costs €3.30 a week, or €171.60 over 52 weeks. The model reproduces the Department of Social Protection's €377 a week example (€8.57) and proves the tapered €12 credit first reaches €0.00 at €423.98 a week.
- Annual leave (OWTA 1997 s.19). A part-year employee on a 40-hour week with 9 qualifying months of at least 117 hours gets 120 hours of leave at 1,364 hours and 160 at 1,365. A worker on a steady 26¼-hour week gets 105 hours either way.
- The Constitution (Art. 12.4.1° and Art. 25.5.4°). The Irish text ("cúig bliana tríochad slán", 35 completed years) prevails over the English ("has reached his thirty-fifth year"), so a 34-year-old cannot run for President. 24 of 52 articles have rules in Lean, and all 52 are indexed in both languages.
- Cross-references in 587 Revised Acts. 28,863 references check out, and `results/faults.csv` has 480 candidates: 419 citations of repealed sections (343 within an Act, 76 across Acts) and 61 possible repeated-word slips. One lead is Consumer Credit Act 1995 s.8J(2), which cites "section 61" of the Central Bank Act 1942 ("Copyright in coins", repealed 1951). It may have meant section 6I (annual reports, repealed 2010).

Caveats. The Lean model is not the statute. Python parses the HTML, XML and PDF outside the Lean kernel. The 480 rows are candidates to check, not confirmed errors, because Interpretation Act 2005 ss. 26 and 27 and transitional savings can keep a reference in effect. The 49 savings, 7 re-enactments in LRC editorial notes and 25 references to uncommenced sections are listed separately. This is an independent project, not affiliated with the Government of Ireland, the Oireachtas or the Law Reform Commission, and not legal advice.

Repo: https://github.com/SeanC818/lean-irish-law. `./bin/dev` rebuilds everything from official open data, and `lake build && lake env lean --run tools/ci_check_all_axioms.lean` checks the proofs again. I would like feedback, false positive reports and pull requests.

## Social thread (5 posts)

**1/5**
I wrote parts of Irish law in Lean 4, a proof assistant, and checked the cross-references in 587 consolidated Acts (35,809 sections) and 24 articles of the Constitution.

It is an independent project under the MIT licence, not a government site.

**2/5**
Two 2026 pay cliffs, proved in Lean at standard rates:
- USC. Going from €13,000 to €13,001 cuts net pay to €12,921.16, a loss of €78.84. Break-even is €13,081.44.
- Class A PRSI at the October 2026 rate of 4.35%. Going from €352.00 to €352.01 a week costs €3.30 a week (€171.60 a year) on reckonable earnings. The Department of Social Protection's €377 example comes out at €8.57.

**3/5**
Also in Lean:
- OWTA 1997 s.19. A part-year worker on a 40-hour week goes from 120 to 160 hours of leave at 1,365 hours. A worker on a steady 26¼-hour week sees no change.
- Article 12.4.1°. The Irish text ("cúig bliana tríochad slán", 35 completed years) prevails over the English under Art. 25.5.4°.

**4/5**
In 587 Revised Acts, 28,863 references check out. Sections in force cite repealed sections 419 times (343 within an Act, 76 across Acts). Add 61 wording slips and there are 480 candidates.

One lead: Consumer Credit Act 1995 s.8J cites Central Bank Act 1942 s.61, on coins, repealed in 1951. It may be a typo for s.6I.

**5/5**
Caveats. A Lean model is not the statute, the parsing runs outside the kernel, and all 480 rows are candidates to check, not confirmed errors. Interpretation Act 2005 ss.26 and 27 often keep a reference in effect.

Not official. Not legal advice. Code and CSVs: github.com/SeanC818/lean-irish-law

## Pitch to a journalist (about 150 words)

**Subject:** Irish law checked as open-source code: 2026 pay cliffs, the Constitution and 480 leads in the statute book

Hi [Name],

I have built `lean-irish-law`, an independent open-source project. It models parts of Irish law in the Lean 4 proof assistant and checks 587 Law Reform Commission Revised Acts (35,809 sections) from official public data.

Two findings affect pay. Under 2026 standard USC rules, a €1 rise from €13,000 to €13,001 cuts take-home pay by €78.84, and break-even is €13,081.44. Under October 2026 Class A PRSI, earning €352.01 instead of €352.00 a week costs €3.30 a week, or €171.60 over 52 weeks. Across the statute book, sections in force cite repealed sections 419 times. These are leads to review, not confirmed errors. One is Consumer Credit Act 1995 s.8J, which cites Central Bank Act 1942 "section 61" (coins, repealed 1951) and may be a typo for "6I".

Anyone can reproduce the results, and none of it is official. I can share the report and the CSVs, or walk you through the caveats.

Best,
[Owner Name]

## Note to the Law Reform Commission

**Subject:** An independent check of cross-references in the Revised Acts, with leads for review including Consumer Credit Act 1995 s.8J

Dear Revised Acts team,

Thank you for publishing the Revised Acts in open, machine-readable form on `revisedacts.lawreform.ie`. Our independent, non-official research project (`lean-irish-law`, MIT licence) parsed 587 Revised Acts (35,809 body sections) and checked each cross-reference against the status of the section it cites. The public list has 419 references from sections in force to repealed sections (343 within an Act and 76 across Acts) and 61 possible repeated-word slips, 480 candidates in all. We list 49 transitional savings, 7 resolutions in LRC editorial notes and 25 references to uncommenced sections separately. Many references to repealed provisions still have effect through Interpretation Act 2005 ss. 26 and 27 and transitional savings, and automated parsing of HTML produces false positives. So we call every item a lead to check, not a confirmed error. One cross-Act candidate is Consumer Credit Act 1995 s.8J(2). It cites "section 61" of the Central Bank Act 1942 ("Copyright in coins", repealed in 1951) and may have meant "section 6I" (the Bank's annual report, repealed in 2010). If the list or our method would help your editorial team, or if you spot false positives we should exclude, we would be glad to share the data or take your feedback.
