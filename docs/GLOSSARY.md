# GLOSSARY — plain-English terms used on the site

One or two sentences each. Wording here is safe to reuse in the video and launch kit.

- **Lean** — A proof assistant: a computer program that checks mathematical proofs step by step. Lean 4 is the version this project uses; its "kernel" is the small trusted core that re-checks every proof and accepts nothing on trust.
- **Theorem** — A statement that Lean has proved from definitions and previously proved results. Example: "every cent from €13,000.01 to €13,081.43 leaves net pay below €13,000" is a theorem here, proved for all amounts at once, not just tested on examples.
- **Axiom** — A statement assumed without proof. Lean itself has three standard axioms (logic and choice principles); this project adds zero custom axioms and zero `sorry` placeholders, which a CI script checks on every build.
- **Formalisation** — Translating a legal rule into precise definitions and theorems that a proof assistant can check. The Lean model is a formalisation of the statute, not the statute itself.
- **Proof / proving** — The kernel-verified derivation of a theorem. "Lean checks proofs about our models" means the arithmetic and logic are machine-checked; it does not certify that the model matches the law.
- **Revised Act** — An unofficial but authoritative consolidation of an Act as amended, published by the Law Reform Commission (revisedacts.lawreform.ie). It shows each section's current status: in force, repealed, or not yet commenced.
- **Repealed** — A provision that has been abolished by a later law and no longer has force — unless a saving rule says otherwise. Repeal does not erase history: references, rights and proceedings can survive (see transitional saving).
- **Uncommenced** — Enacted but not yet in force, because a commencement order or date has not arrived (or has not arrived yet). A reference to an uncommenced section is not an error.
- **Cross-reference** — A mention in one section of another section ("under section 61 of the Central Bank Act 1942"). The project checks both ends of every cross-reference.
- **Candidate (flagged)** — A cross-reference from a section still in force to a section marked repealed, with no in-force replacement of the same number. A candidate is a lead to review individually, not a confirmed error.
- **Transitional saving** — A rule (often in the repealing Act, or Interpretation Act 2005 s.27) that keeps rights, liabilities or proceedings alive after repeal. The project lists 49 such records separately instead of flagging them.
- **Interpretation Act 2005 ss.26–27** — The general rules for repeals: s.26(2)(f) lets references to a repealed provision be read as references to its re-enactment; s.27 protects rights and pending proceedings from being affected by repeal.
- **USC** — Universal Social Charge, a tax on gross income above a threshold (€13,000 in 2026), charged at banded rates (0.5% to 8%) on the whole income once the threshold is passed.
- **PRSI** — Pay Related Social Insurance: the weekly social insurance contribution on reckonable earnings. Class A is the standard class for employees. From 1 October 2026 the Class A employee rate is 4.35% on earnings above €352 a week, before a tapered weekly credit of up to €12.
- **Class A PRSI** — The PRSI class for most employees (industrial, commercial, service, and many public servants) under a contract of service.
- **PRSI credit** — A weekly credit (up to €12 at €352.01) that reduces PRSI; it tapers away by one-sixth of each euro of weekly earnings above €352.01, reaching zero around €423.98 a week.
- **Art. 25.5.4°** — The constitutional rule that where the enrolled Irish and English texts of a law conflict, the Irish text ("the national language") prevails. It is the standard basis for reading Bunreacht na hÉireann.
- **Art. 12.4.1°** — The presidential eligibility clause. Its Irish text requires "cúig bliana tríochad slán" (35 completed years); the English text ("has reached his thirty-fifth year") can be read as admitting a 34-year-old. Under Art. 25.5.4° the Irish text prevails: 35 is required.
- **Art. 27 / Art. 47** — Art. 27 lets a joint petition (majority of the Seanad, at least one-third of the Dáil) send an ordinary Bill to a referendum; Art. 47.2 says such a Bill is blocked only if a majority vote No AND the No votes reach one-third of the registered voters. Art. 47.1 sets the simpler majority-of-votes-cast rule for constitutional amendments.
- **The ° symbol** — In "Art. 12.4.1°" it marks a numbered paragraph (clause) within an article, as in the Constitution's own numbering.
- **eISB / ELI** — The electronic Irish Statute Book (irishstatutebook.ie) and its European Legislation Identifier (ELI) links, e.g. `/eli/1997/act/20/revised/en/html`, which pin each Act and section to an official URL.
- **LRC editorial note (E-note)** — A note in a Revised Act explaining that a repealed section was re-enacted elsewhere; the project excludes 7 such resolved cases from the candidate list.
- **OWTA 1997 s.19** — The Organisation of Working Time Act 1997 annual-leave rule: four working weeks if you work at least 1,365 hours in the leave year, or one-third of a working week per month with at least 117 hours, or 8% of hours worked — whichever gives the most, capped at four weeks.
- **RTA 2004 s.66** — The Residential Tenancies Act 2004 notice-period tables for ending a tenancy (90–224 days for landlords, 28–112 days for tenants, depending on duration).
