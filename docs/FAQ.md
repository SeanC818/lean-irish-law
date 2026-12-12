# FAQ — public questions

Short answers safe to reuse on the site, in a video, or in a launch kit.

**Does this mean Irish law has bugs?**
No. The 419 flagged cross-references are *candidates*, not confirmed errors. Many references to
repealed sections still work because of savings rules and the Interpretation Act 2005 (ss.26–27),
which the project excludes or lists separately. Each candidate needs a lawyer to review it
individually.

**Is this official?**
No. Irish law in Lean is an independent research project. It is not a government website and is not
affiliated with the Government of Ireland, the Oireachtas or the Law Reform Commission. The underlying
statute texts come from official sources (irishstatutebook.ie, revisedacts.lawreform.ie), but this
site and its findings are not official.

**Can I rely on this for legal advice?**
No. Nothing here is legal advice. The Lean proofs check arithmetic and logic about our models of the
law; parsing the legal text happens outside Lean's trusted kernel, and Lean cannot certify that a
model matches the statute or how a court would interpret it. For anything that matters, talk to a
solicitor or the relevant public body (Revenue, the DSP, the RTB).

**What is Lean?**
Lean is a proof assistant — software that verifies mathematical proofs step by step. This project
writes Irish legal rules as precise definitions and theorems, and Lean's kernel re-checks every proof.
The project uses no custom axioms and no `sorry` placeholders; a CI script verifies that on every
build.

**How can I check a finding myself?**
Every claim links to the exact Lean theorem (file and line) on GitHub, and every figure comes from
`results/summary.json` or the CSVs in `results/`, which you can download from the Evidence section.
The statutory text behind each finding is one click away at revisedacts.lawreform.ie or
irishstatutebook.ie. You can also clone the repo and run `./bin/dev` to reproduce everything from the
official sources.

**Why does earning €1 more mean taking home less?**
Above €13,000 a year, USC (2026 standard rates) is charged on the *whole* income, not just the excess
(TCA 1997 s.531AM(2)). So €13,001 pays €79.84 of USC — €78.84 more than the €1 raise. Lean proves this
holds for every cent from €13,000.01 to €13,081.43; net pay first catches back up at €13,081.44.

**What is the €352 PRSI cliff?**
Employee PRSI (Class A) is zero up to €352.00 a week. From 1 October 2026 the rate above that is 4.35%
on all reckonable earnings, before a weekly credit of up to €12. So €352.01 a week triggers €3.31 of
PRSI after the credit — a €3.30 weekly loss — matching the Department of Social Protection's own
published example (€377 a week → €8.57).

**Is a 34-year-old really barred from being President?**
On the standard reading, yes. The English text of Article 12.4.1° ("has reached his thirty-fifth
year") can be read as admitting someone aged 34, but the Irish text requires 35 *completed* years
("cúig bliana tríochad slán"), and Article 25.5.4° says the Irish text prevails in a conflict. The
project proves both readings differ at 34 and that the Irish reading excludes 34.

**What is the "section 61 or 6I" finding?**
Consumer Credit Act 1995 s.8J(2) attaches a report to "the report presented to the Minister under
section 61 of the Central Bank Act 1942". Section 61 was "Copyright in coins", repealed in 1951 — an
odd thing to attach an annual report to. Section 6I, the Central Bank's annual-report provision
(repealed in 2010), looks like the intended reference. Both are repealed, so we present this only as a
possible typo for reviewers, not a confirmed error.

**Are the 2026 tax and PRSI figures correct?**
They match the official 2026 parameters: USC bands 0.5%/2%/3%/8% up to €12,012 / €28,700 / €70,044
with a €13,000 exemption (revenue.ie); PAYE 20% to €44,000 then 40% with €2,000 + €2,000 credits
(revenue.ie); PRSI 4.35% from 1 October 2026 above €352 a week with the €12 tapered credit
(gov.ie / DSP). All euro amounts in the model are exact integer cents, and the Department's €377
worked example (€8.57) is reproduced exactly.

**How many laws did you check, and what did you find?**
587 Law Reform Commission Revised Acts (35,809 sections) with every cross-reference checked against
section status; 28,863 verified references; 480 flagged candidate rows (419 references to repealed
sections + 61 possible repeated-word slips in LRC text), each needing individual review. 24 of the 52
constitutional articles have rules in Lean; the rest are indexed. A snapshot of 25 current 2026 Bills was
also linted, with 22 in-scope targets all found in force.

**Who made this, and where does the data come from?**
An independent open-source project (github.com/SeanC818/lean-irish-law). Legislative text is taken from
the official open-data sources — the eISB (irishstatutebook.ie), the Law Reform Commission's Revised
Acts (revisedacts.lawreform.ie) and the Oireachtas API (api.oireachtas.ie) — under the Oireachtas
Open Data PSI licence and CC BY 4.0.
