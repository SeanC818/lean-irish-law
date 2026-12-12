# Launch Kit (Drafts — Do Not Auto-Post)

> **Status:** Draft copy for the repository owner to review, edit, and publish manually later. Nothing here has been posted or sent.
>
> **Verification rules followed throughout:** Every number matches [`results/summary.json`](../results/summary.json); all 419/480 rows are described as *candidates* / *leads to check* (never confirmed errors); *Consumer Credit Act 1995* s.8J ("section 61" vs "6I") is framed as a *possible typo*; and all drafts carry clear non-affiliation and non-legal-advice boundaries.

---

## 1. Plain-English Announcement (2 Paragraphs)

I have been working on an independent open-source project called **`lean-irish-law`** — Irish law as open-source code. It translates parts of Irish legislation into [Lean 4](https://lean-lang.org/), a mathematical proof assistant, and checks them mechanically against official open-data texts from the electronic Irish Statute Book, the Houses of the Oireachtas API, and the Law Reform Commission's Revised Acts. So far, the repository includes 82 hand-written core proofs covering 24 of the 52 articles of *Bunreacht na hÉireann* (from a single clause up, with all 52 bilingual articles indexed), 2026 standard-rate USC and Class A PRSI cliff-edges, Organisation of Working Time Act 1997 annual leave, and Residential Tenancies Act 2004 notice tables — all audited by a CI axiom gate with zero custom axioms and zero `sorry` placeholders.

Alongside those hand-written models, the pipeline ingests 587 Law Reform Commission Revised Acts (35,809 body sections: 32,728 in force, 2,843 repealed, 238 uncommenced) and checks every cross-reference against section status, verifying 28,863 two-endpoint references across Revised Acts, cross-Act citations, and a snapshot of 2026 Bills. It flags 419 cross-references from live sections to repealed sections (343 within the same Act and 76 across Acts) plus 61 possible repeated-word slips in consolidated text — 480 candidates in total, each a lead for human review rather than a confirmed error, because Interpretation Act 2005 ss. 26–27 and transitional savings often keep such references legally effective. This is an independent research project, not a government website, not affiliated with the Government of Ireland, the Oireachtas, or the Law Reform Commission, and not legal advice; the full code, proofs, and CSVs are open source under the MIT Licence so anyone can inspect, challenge, or reproduce every figure.

---

## 2. Show HN

**Title:**
`Show HN: Lean-Irish-Law – Irish law as open-source code in Lean 4`

**Text:**
I built an independent open-source project that models parts of Irish legislation in Lean 4 and runs structural checks across 587 consolidated Law Reform Commission Revised Acts (35,809 body sections).

A few concrete things Lean proves over the statutory models (zero custom axioms, zero `sorry`, checked by a CI axiom gate):

- **2026 USC cliff-edge (TCA 1997 s.531AM(2), standard rates):** Crossing €13,000 to €13,001 gross triggers €79.84 of USC and drops net pay to €12,921.16 (−€78.84). Lean proves every cent from €13,000.01 to €13,081.43 leaves take-home below €13,000, with break-even at €13,081.44 (floor model; €13,081.45 half-up). Reduced rates for medical-card holders and over-70s are outside this model.
- **2026 Class A PRSI cliff-edge (SWCA 2005 s.13):** Above €352.00/week, employee PRSI applies to all reckonable earnings before credits. At the Oct 2026 4.35% rate, €352.00 → €352.01 costs €3.30/week (€171.60 over 52 weeks). The model reproduces the Department of Social Protection's €377/week example (€8.57) and proves the tapered €12 credit first hits €0.00 at €423.98/week.
- **Annual leave (OWTA 1997 s.19):** At 1,365 hours, a 40h/week part-year employee with 9 qualifying months (≥117h each) jumps from 120h to 160h of leave; a steady 26¼h/week worker sees no change (105h either way).
- **Constitution (Art. 12.4.1° & Art. 25.5.4°):** The Irish text ("cúig bliana tríochad slán", 35 completed years) prevails over the English ("has reached his thirty-fifth year"), so a 34-year-old is excluded. 24 of 52 articles have rules in Lean; all 52 bilingual articles are indexed.
- **Cross-reference graph across 587 ingested Revised Acts:** 28,863 verified references and 480 flagged candidates in `results/faults.csv` (419 live → repealed reference candidates — 343 intra-Act, 76 cross-Act — plus 61 possible repeated-word slips). One interesting lead: Consumer Credit Act 1995 s.8J(2) cites "section 61" of the Central Bank Act 1942 ("Copyright in coins", repealed 1951), possibly intending section 6I (annual reports, repealed 2010).

Important caveats: the Lean model is not the statute, HTML/XML/PDF parsing happens in Python outside the Lean kernel, and the 480 rows are candidates to check rather than confirmed errors (Interpretation Act 2005 ss. 26–27 and transitional savings can preserve legal effect; 49 savings, 7 LRC editorial-note re-enactments, and 25 uncommenced references are separated out). Independent project — not affiliated with the Government of Ireland, the Oireachtas, or the Law Reform Commission, and not legal advice.

Repo: https://github.com/SeanC818/lean-irish-law (`./bin/dev` reproduces everything from official open data; `lake build && lake env lean --run tools/ci_check_all_axioms.lean` re-checks all proofs). Feedback, false-positive reports, and PRs very welcome.

---

## 3. Five-Post Social Thread

**Post 1/5 — Hook**
I translated parts of Irish law into Lean 4, a mathematical proof assistant, and checked cross-references across 587 consolidated Acts (35,809 sections) and 24 constitutional articles.

Irish law as open-source code — independent project, not a government site, MIT-licensed. 🧵

**Post 2/5 — Tax & PRSI cliffs proved cent-by-cent**
2026 pay cliffs proved in Lean (standard rates):
• USC: €13,000 → €13,001 cuts net pay to €12,921.16 (−€78.84); break-even €13,081.44.
• Class A PRSI (Oct 2026, 4.35%): €352.00 → €352.01/wk costs €3.30/wk (€171.60/yr) on reckonable earnings. DSP €377 example: €8.57.

**Post 3/5 — Work, housing & the Constitution**
Also formalised in Lean:
• OWTA 1997 s.19: a 40h/wk part-year worker jumps from 120h to 160h leave at 1,365h; a steady 26¼h/wk worker sees no change.
• Bunreacht Art. 12.4.1°: Irish text ("cúig bliana tríochad slán", 35 completed years) prevails over English under Art. 25.5.4°.

**Post 4/5 — The cross-reference audit & a curious lead**
Across 587 Revised Acts (28,863 verified refs), 419 live sections cite repealed ones (343 same-Act, 76 cross-Act) + 61 wording slips = 480 candidates.

One lead: Consumer Credit Act 1995 s.8J cites Central Bank Act 1942 s.61 (coins, repealed 1951) — possibly a typo for s.6I.

**Post 5/5 — Caveats & open source**
Caveats: a Lean model ≠ the statute, parsing runs outside the kernel, and all 480 rows are candidates to check, not confirmed errors — Interpretation Act 2005 ss.26–27 often preserves effect.

Not official. Not legal advice. Code & CSVs: github.com/SeanC818/lean-irish-law

---

## 4. Journalist Pitch (~150 Words)

**Subject:** Story pitch: Irish law checked as open-source code — 2026 pay cliffs, constitutional rules, and 480 statutory leads

Hi [Name],

I have built an independent open-source project, `lean-irish-law`, that models parts of Irish legislation in the Lean 4 proof assistant and cross-checks 587 consolidated Law Reform Commission Revised Acts (35,809 sections) from official public data.

A few concrete findings with everyday relevance: under 2026 standard USC rules, a €1 pay rise from €13,000 to €13,001 cuts net take-home pay by €78.84 (break-even is €13,081.44); under October 2026 Class A PRSI, earning €352.01 instead of €352.00 a week costs €3.30 a week (€171.60 over 52 weeks). Across the statute book, the tool flags 419 live sections citing repealed sections — leads to review, not confirmed errors — including Consumer Credit Act 1995 s.8J citing Central Bank Act 1942 "section 61" (coins, repealed 1951), possibly a typo for "6I".

Everything is reproducible and non-official; happy to share the interactive report, CSVs, or walk through the caveats.

Best,
[Owner Name]

---

## 5. Respectful Note to the Law Reform Commission (1 Paragraph)

**Subject:** Independent open-source cross-reference check of Revised Acts — possible leads for review (incl. Consumer Credit Act 1995 s.8J)

Dear Revised Acts Team,

First, thank you for publishing the consolidated Revised Acts in open, machine-readable form on `revisedacts.lawreform.ie` — it is an extraordinary public resource. As part of an independent, non-official open-source research project (`lean-irish-law`, MIT-licensed), we parsed 587 Revised Acts (35,809 body sections) to check cross-references against section status and generated a public list of 419 live-to-repealed reference candidates (343 intra-Act and 76 cross-Act) plus 61 possible repeated-word slips (480 candidates in total, kept separate from 49 transitional savings, 7 LRC Editorial Note resolutions, and 25 references to uncommenced sections). We are very mindful that many references to repealed provisions remain legally effective through Interpretation Act 2005 ss. 26–27 and transitional savings, and that automated HTML parsing can produce false positives, so we frame every item strictly as a lead to check rather than a confirmed error; one particularly interesting cross-Act candidate is *Consumer Credit Act 1995* s.8J(2), which cites "section 61" of the *Central Bank Act 1942* ("Copyright in coins", repealed in 1951) and may possibly have intended "section 6I" (the Bank's annual report, repealed in 2010). If any of these CSV leads or our methodology would be useful to your editorial team — or if you spot false positives we should exclude — we would be delighted to share the dataset or incorporate your feedback.
