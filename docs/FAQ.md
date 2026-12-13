# FAQ

Short answers you can reuse on the site, in the film or in launch posts.

## Does this mean Irish law has bugs?

No. The 419 flagged cross-references are candidates, not confirmed errors. Many references to repealed sections still work because of savings rules and the Interpretation Act 2005 (ss.26 and 27). The project leaves those out or lists them separately. A lawyer needs to review each candidate.

## Is this official?

No. Irish law in Lean is an independent research project. It is not a government website and is not affiliated with the Government of Ireland, the Oireachtas or the Law Reform Commission. The statute texts come from official sources (irishstatutebook.ie and revisedacts.lawreform.ie), but this site and its findings are not official.

## Can I rely on this for legal advice?

No. Nothing here is legal advice. The Lean proofs check the arithmetic and logic of our models of the law. Python parses the legal text outside Lean's trusted kernel. Lean cannot show that a model matches the statute, or how a court would read it. For anything that matters, ask a solicitor or the public body concerned, such as Revenue, the Department of Social Protection or the Residential Tenancies Board.

## What is Lean?

Lean is a proof assistant, a program that checks mathematical proofs step by step. This project writes Irish legal rules as definitions and theorems, and Lean's kernel checks every proof. The project uses no custom axioms and no `sorry` placeholders, and a CI script confirms that on every build.

## How can I check a finding myself?

Each claim links to its Lean theorem, by file and line, on GitHub. Each figure comes from `results/summary.json` or the CSVs in `results/`, and the site's footer links to those files. The statute behind each finding is on revisedacts.lawreform.ie or irishstatutebook.ie. To reproduce everything from the official sources, clone the repository and run `./bin/dev`.

## Why does earning €1 more mean taking home less?

Above €13,000 a year, USC at the 2026 standard rates applies to the whole income, not only the part above €13,000 (TCA 1997 s.531AM(2)). A salary of €13,001 pays €79.84 of USC, which is €78.84 more than the €1 rise. Lean proves this for every cent from €13,000.01 to €13,081.43. Net pay first catches up at €13,081.44.

## What is the €352 PRSI cliff?

Employee Class A PRSI is zero up to €352.00 a week. From 1 October 2026, pay above that is charged 4.35% on all reckonable earnings, before a weekly credit of up to €12. At €352.01 a week the employee pays €3.31 of PRSI after the credit, so they take home €3.30 less than at €352.00. The model also matches the Department of Social Protection's published example of €8.57 at €377 a week.

## Is a 34-year-old really barred from being President?

On the standard reading, yes. The English text of Article 12.4.1° ("has reached his thirty-fifth year") can be read to include someone aged 34. The Irish text requires 35 completed years ("cúig bliana tríochad slán"). Article 25.5.4° says the Irish text prevails when the two conflict. The project proves that the readings differ at 34 and that the Irish reading excludes 34.

## What is the "section 61 or 6I" finding?

Consumer Credit Act 1995 s.8J(2) refers to "the report presented to the Minister under section 61 of the Central Bank Act 1942". Section 61 was "Copyright in coins" and was repealed in 1951, which makes it an odd home for an annual report. Section 6I, the Central Bank's annual report provision, was repealed in 2010 and looks like the intended reference. Both sections are repealed, so the project calls this a possible typo for reviewers, not a confirmed error.

## Are the 2026 tax and PRSI figures correct?

They match the official 2026 figures:

- USC bands of 0.5%, 2%, 3% and 8%, with band limits of €12,012, €28,700 and €70,044, and a €13,000 exemption (revenue.ie).
- PAYE at 20% up to €44,000 and 40% above, with credits of €2,000 and €2,000 (revenue.ie).
- PRSI at 4.35% from 1 October 2026 above €352 a week, with the tapered €12 credit (gov.ie, Department of Social Protection).

The model stores every euro amount as whole cents, and it reproduces the Department's €377 worked example of €8.57 exactly.

## How much law did you check, and what did you find?

The project checks every cross-reference in 587 Law Reform Commission Revised Acts (35,809 sections) against section status. 28,863 references check out at both ends. 480 rows are flagged as candidates: 419 references to repealed sections and 61 possible repeated-word slips in the LRC text. Each needs review. All 52 Articles of the Constitution have a Lean model, and the 2026 tax, employment and housing rules have their own modules. A snapshot of 25 current 2026 Bills was also checked, and all 22 references to sections in the collection point at sections in force.

## Who made this, and where does the data come from?

It is an independent open-source project at github.com/SeanC818/lean-irish-law. The legislative text comes from official open data: the eISB (irishstatutebook.ie), the Law Reform Commission's Revised Acts (revisedacts.lawreform.ie) and the Oireachtas API (api.oireachtas.ie). Those sources use the Oireachtas Open Data PSI licence and CC BY 4.0.
