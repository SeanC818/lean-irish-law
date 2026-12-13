# FACTS: canonical fact sheet for public claims

Fact-check of every public-facing claim in `results/index.html` and `README.md` on branch `fact-check`
(base `7a14217`). Each entry gives safe public wording, the number, the proving Lean theorem
(file:line), the primary source checked against, a confidence grade, and caveats.

Confidence: **High** = re-derived by hand and cross-checked against an official source in this
pass. **Medium** = internally consistent and sourced, but not independently re-computed here
(e.g. CI-gate counts, corpus totals).

Files cited (absolute paths):
- [results/index.html](/Users/seancarr/.t3/worktrees/lean-irish-law/fact-check-6c18e735416c209b/results/index.html)
- [README.md](/Users/seancarr/.t3/worktrees/lean-irish-law/fact-check-6c18e735416c209b/README.md)
- [results/summary.json](/Users/seancarr/.t3/worktrees/lean-irish-law/fact-check-6c18e735416c209b/results/summary.json)
- [results/faults.csv](/Users/seancarr/.t3/worktrees/lean-irish-law/fact-check-6c18e735416c209b/results/faults.csv)
- [IeLaw/Tax/IncomeTax2026.lean](/Users/seancarr/.t3/worktrees/lean-irish-law/fact-check-6c18e735416c209b/IeLaw/Tax/IncomeTax2026.lean)
- [IeLaw/Statutes/WorkingTime1997.lean](/Users/seancarr/.t3/worktrees/lean-irish-law/fact-check-6c18e735416c209b/IeLaw/Statutes/WorkingTime1997.lean)
- [IeLaw/Statutes/TenancyNotice.lean](/Users/seancarr/.t3/worktrees/lean-irish-law/fact-check-6c18e735416c209b/IeLaw/Statutes/TenancyNotice.lean)
- [IeLaw/Constitution/Bilingual.lean](/Users/seancarr/.t3/worktrees/lean-irish-law/fact-check-6c18e735416c209b/IeLaw/Constitution/Bilingual.lean)
- [IeLaw/Constitution/Referendum.lean](/Users/seancarr/.t3/worktrees/lean-irish-law/fact-check-6c18e735416c209b/IeLaw/Constitution/Referendum.lean)
- [IeLaw/Constitution/Registry.lean](/Users/seancarr/.t3/worktrees/lean-irish-law/fact-check-6c18e735416c209b/IeLaw/Constitution/Registry.lean)
- [IeLaw/Kernel.lean](/Users/seancarr/.t3/worktrees/lean-irish-law/fact-check-6c18e735416c209b/IeLaw/Kernel.lean)
- [IeLaw/CrossAct/Graph.lean](/Users/seancarr/.t3/worktrees/lean-irish-law/fact-check-6c18e735416c209b/IeLaw/CrossAct/Graph.lean)

---

## 1. USC 2026: bands, exemption, cliff-edge

| Claim | Safe public wording | Number | Source (Lean + primary) | Confidence | Caveat |
|---|---|---|---|---|---|
| USC 2026 standard bands | "In 2026 USC (standard rates) is 0.5% on the first €12,012, 2% up to €28,700, 3% up to €70,044, and 8% above €70,044." | 0.5 / 2 / 3 / 8%; €12,012 / €28,700 / €70,044 | `uscAnnualCents`, IncomeTax2026.lean:41–51; revenue.ie USC rates 2026 (0.5% first €12,012, 2% to €28,700, 3% to €70,044, 8% above) | High | Standard rates only in this module. The reduced rates for medical card holders and people aged 70 or over are now in `IeLaw/Tax/USCReduced2026.lean` (§11). |
| €13,000 exemption, whole-income rule | "If 2026 income is €13,000 or less, no USC is payable; above €13,000, USC is charged on the whole income (TCA 1997 s.531AM(2))." | €13,000 | `uscAnnualCents` (≤ €13,000 → 0), IncomeTax2026.lean:41–44; revenue.ie "exemption limit for 2026 is €13,000" and "over this limit you pay USC on all of your income" (citizensinformation.ie); Revenue TDM Part 18D-00-01 cites [S531AM(2) TCA 1997] for the €13,000 threshold | High | "Chargeable income"/exemptions for specific payments (e.g. some social welfare payments) are outside the model. |
| €1 cliff | "A €1 rise from €13,000 to €13,001 a year costs €79.84 of USC and leaves net pay €78.84 lower (€12,921.16)." | €79.84; €12,921.16; −€78.84 | `usc_13000_cliff_edge`, IncomeTax2026.lean:88–92 | High | Model: single PAYE employee, PAYE = 0 here (20% of €13,001 = €2,600.20 < €4,000 credits), PRSI = 0 (weekly ≈ €250 ≤ €352), each USC band floored to whole cents. Re-derived by hand: 6,006 + 1,978 = 7,984 cents USC; 1,300,100 − 7,984 = 1,292,116 cents. |
| Dead zone | "Every cent of gross pay from €13,000.01 to €13,081.43 leaves net pay below €13,000; take-home first returns to €13,000 at €13,081.44 (model, bands floored to cents; €13,081.45 with half-up rounding)." | €13,000.01–€13,081.43; breakeven €13,081.44 / €13,081.45 | `usc_dead_zone_every_cent_1300001_to_1308143` (IncomeTax2026.lean:98–111), `usc_first_recovery_cent_is_1308144` (:113–116) | High | Both roundings are disclosed on the site's Proofs panel. Keep both. Revenue practice is per-band rounding to the cent; the site presents the floor model as primary. |

## 2. PRSI Class A 2026: rate, €352 threshold, €12 credit taper

| Claim | Safe public wording | Number | Source (Lean + primary) | Confidence | Caveat |
|---|---|---|---|---|---|
| Rate from Oct 2026 | "From 1 October 2026 the Class A employee PRSI rate is 4.35% (4.20% from 1 January to 30 September 2026)." | 4.35% (435 bps); 4.20% (420 bps) Jan–Sep | `prsiWeeklyCents`, IncomeTax2026.lean:63–69; citizensinformation.ie "From 1 October 2026, if you earn over €352 per week, you pay 4.35% PRSI"; DSP PRSI rates | High | Employer PRSI rates are separate and not modelled. |
| €352 threshold | "Weekly reckonable earnings up to €352.00 attract no employee PRSI; above €352.00 the rate applies to all reckonable earnings before credits (Social Welfare Consolidation Act 2005, s.13)." | €352.00 | `prsiWeeklyCents` (≤ 35,200 cents → 0), IncomeTax2026.lean:63–69; gov.ie DSP "once weekly earnings exceed €352"; LRC revised SWCA 2005 s.13 | High | "Reckonable earnings" (not gross pay in all cases), the site's "all pay before credits" is a simplification of "all reckonable earnings". |
| One-cent cliff | "Going from €352.00 to €352.01 a week at the October 2026 rate triggers €3.31 PRSI after the €12 credit, so take-home pay falls by €3.30 a week (€171.60 over 52 weeks). At the Jan–Sep 4.20% rate the loss is €2.77 a week." | €3.31 PRSI; −€3.30/wk; −€171.60/52wk; −€2.77 at 4.20% | `prsi_352_cliff_edge_oct2026` (:121–125), `prsi_352_cliff_edge_jan2026` (:130–135); DSP: "From 1 October 2026, a person earning €352.01 pays €15.31 PRSI (4.35%). After the €12 credit is deducted they will pay PRSI of €3.31." | High | Re-derived: 35,201 × 435 / 10,000 = 1,531.24 → 1,531 cents gross; credit = 1,200 − round(0/6) = €12.00; net 331 cents. Site table arithmetic (€348.70/wk, €18,132.40/52wk, €18,304.00 at €352) all re-computed and correct. |
| €12 credit taper | "The weekly PRSI credit starts at €12.00 at €352.01 and is reduced by one-sixth of weekly earnings above €352.01; it is €0.01 at €423.97 and first €0.00 at €423.98." | €12.00; 1/6 taper; €423.97 → €0.01; €423.98 → €0.00 | `prsiCreditWeeklyCents` (:53–60), `prsi_credit_first_exhausted_at_42398` (:139–144); DSP SW14 guide (Jan 2026): "At gross weekly earnings of €352.01 the maximum PRSI Credit of €12…"; LRC revised SWCA 2005 s.13 ("difference between the reckonable earnings … and €352.01") | High | Credit formula matches the Department's own worked example; rounding half-up to the cent as in the DSP guide. |
| DSP €377 worked example | "At €377.00 a week and 4.35%, gross PRSI rounds to €16.40, the credit is €7.83, and net PRSI is €8.57, matching the Department of Social Protection's published 2026 example." | €16.40; €7.83; €8.57 | `prsi_dept_worked_example_377` (:81–84) | High | Re-derived: round(37,700×435/10,000) = 1,640; credit = 1,200 − round(2,499/6) = 783; 1,640 − 783 = 857. |
| PAYE monotonicity | "For a single PAYE employee, income tax (PAYE) alone never makes a pay rise reduce take-home pay." | None | `paye_net_is_globally_monotonic` (:147–152) | High | 2026 PAYE: 20% to €44,000, 40% above; credits €2,000 personal + €2,000 employee (revenue.ie 2026 example: band €44,000, credits €2,000 + €2,000). |

## 3. OWTA 1997 s.19: annual leave

Statutory text (eISB / LRC revised OWTA 1997 s.19(1)): (a) 4 working weeks if the employee works at
least 1,365 hours in the leave year (unless they change employment); (b) one-third of a working week
for each month with at least 117 hours, capped at 4 working weeks; (c) 8% of hours worked, capped
at 4 working weeks; the employee gets the greatest of the applicable methods.

| Claim | Safe public wording | Number | Source (Lean + primary) | Confidence | Caveat |
|---|---|---|---|---|---|
| 1,365-hour cliff, 40h/wk part-year worker | "A 40-hour-week employee with nine qualifying months (≥117 hours each) gets 120 hours of leave at 1,364 hours and 160 hours at 1,365, a 40-hour jump." | 120 h → 160 h; +40 h | `s19_method_b_beats_c_for_9_months`, WorkingTime1997.lean:140–144; s.19(1)(a)–(c) text (eISB/LRC) | High | Site caption "nine months of at least 117 hours" matches the theorem. |
| Narrower cliff condition | "With at most 8 qualifying months and no change of employment, the last minute up to 1,365 hours adds 50 hours 49 minutes of leave (109 h 11 m → 160 h)." | +3,049 min = 50 h 49 m | `s19_cliff_when_at_most_8_qualifying_months` (:150–155) | High | s.19(1A) certified sick-leave accrual is noted separately in the module, not modelled. |
| Steady part-timer has no cliff | "A steady 26¼-hour-week employee (26 h 15 m) gets 105 hours of leave both at 1,364 and at 1,365 hours." | 105 h = 105 h | `s19_no_cliff_for_steady_part_timer` (:121–137) | High | 4 × 26.25 h = 105 h; 8% method caps at 4 working weeks. |
| Change of employment | "Changing jobs blocks method (a) but a 40-hour-week employee with 12 qualifying months still gets 160 hours under method (b)." | 160 h | `s19_changed_employment_still_allows_method_b` (:159–162) | High | None |
| Four-week cap | "Leave under s.19(1)(a)–(c) never exceeds four working weeks." | ≤ 4 weeks | `s19_never_exceeds_four_working_weeks` (:108–117) | High | None |

## 4. RTA 2004 s.66: notice periods (standard Tables 1 & 2)

| Claim | Safe public wording | Number | Source (Lean + primary) | Confidence | Caveat |
|---|---|---|---|---|---|
| Landlord Table 1 | "Landlord notice: 90 days (<6 months), 152 (6–12 months), 180 (1–7 years), 196 (7–8 years), 224 (8+ years)." | 90/152/180/196/224 | `landlordNotice` + `landlord_notice_total`, TenancyNotice.lean:17–22, 50–57; eISB RTA 2004 as enacted, s.66 Table 1; RTB notice-period summaries | High | Non-default notices only. |
| Tenant Table 2 | "Tenant notice: 28 days (<6 months), 35 (6–12 months), 42 (1–2 years), 56 (2–4 years), 84 (4–8 years), 112 (8+ years)." | 28/35/42/56/84/112 | `tenantNotice` + `tenant_notice_total`, TenancyNotice.lean:24–29, 59–66; eISB RTA 2004 s.66 Table 2 | High | None |
| Landlord always more; 8-year doubling | "For every duration in the standard tables the landlord must give strictly more notice than the tenant, and at 8+ years the landlord period (224 days) is exactly double the tenant's (112 days)." | 224 = 2 × 112 | `landlord_notice_strictly_exceeds_tenant` (:81–87), `at_8_years_landlord_notice_is_double_tenant` (:93–95) | High | Excludes s.66(2B)–(2C) student accommodation (28 days both sides), s.66(3)/s.69 shorter agreed periods, and ss.67/68 breach/default notices, the site says this explicitly. ✓ |

## 5. Constitution: Art. 12.4.1° / 25.5.4°, Arts. 27 and 47

| Claim | Safe public wording | Number | Source (Lean + primary) | Confidence | Caveat |
|---|---|---|---|---|---|
| Presidential age divergence | "The English text of Art. 12.4.1° ('has reached his thirty-fifth year of age') admits a 34-year-old on a literal reading; the Irish text ('cúig bliana tríochad slán') requires 35 completed years. Under Art. 25.5.4° the Irish text prevails, so 34 is not enough." | 35 completed years; 34 excluded | `eligiblePresidentGa` (Bilingual.lean:58–59), `art12_4_1_texts_diverge_at_34` (:73–75), `art12_4_1_primacy_excludes_34` (:81–83); eISB `eli/cons` EN/GA Art. 12.4.1°; theconstitution.ie Art. 25: "In case of conflict between the texts of a law enrolled under this section in both the official languages, the text in the national language shall prevail." | High | The site's hero Irish quote is word-for-word the official enrolled text except capitalisation: official GA has lowercase "uachtaráin" ("…is intofa chun oifig an uachtaráin é."), the site shows "Uachtaráin". Cosmetic only. The EN quote is verbatim. |
| Art. 47.1 amendment | "A constitutional amendment passes a referendum only if a majority of votes cast are in favour; a tie fails." | majority of votes cast | `amendmentApproved`, `amendment_tie_fails` (Referendum.lean:23, 42–44); Constitution Art. 47.1 | High | None |
| Art. 47.2 / Art. 27 ordinary Bill | "An ordinary Bill referred under Art. 27 (petition of a majority of the Seanad and at least one-third of the Dáil) is vetoed only if a majority of votes cast are against AND the No votes are at least one-third of the registered voters ('not less than thirty-three and one-third per cent. of the voters on the register'); otherwise it is deemed approved. A tie approves." | 1/3 of register | `ordinaryBillVetoed`/`ordinaryBillApproved` (:31–39), `majority_no_can_still_approve_ordinary_bill` (:61–64), `same_tally_rejects_amendment` (:66–68), `ordinary_tie_approves` (:47–49), `low_turnout_cannot_veto` (:53–57); theconstitution.ie arts. 27, 47 | High | None |
| Site's referendum example | "With 3,000,000 registered, 900,000 No and 100,000 Yes: the amendment is rejected (Art. 47.1) and the ordinary Bill is approved. No is 30% of the register, 100,000 short of one third (Arts. 27, 47.2)." | 30%; 100,000 short of 1/3 = 1,000,000 | same theorems as above (the model uses exactly ⟨100,000, 900,000, 3,000,000⟩) | High | Hypothetical, and labelled as such on the site. ✓ Arithmetic re-checked: 3 × 900,000 = 2,700,000 < 3,000,000. |
| Coverage | "All 52 Articles have a Lean model: 31 as exact rules, 16 with court-decided tests as inputs, 5 declaratory." | 52 / 52 (31 + 16 + 5) | `registry_all_articles_formalized` (Registry.lean:129), `registry_formalized_article_count` (:109), `registry_matches_ingested_corpus_ids` (:96); summary.json `constitution_articles_by_tier` | Medium | Updated on the `complete` branch. A declaratory Article (1, 4, 5, 7, 45) has a typed record of its text and a structural theorem, not an executable rule. Say "a Lean model", not "fully formalised". |

## 6. CCA 1995 s.8J: "section 61 vs 6I"

| Claim | Safe public wording | Number | Source (Lean + primary) | Confidence | Caveat |
|---|---|---|---|---|---|
| What s.8J(2) says | "CCA 1995 s.8J(2) requires the Bank's moneylending report to be included in, or attached to, 'the report presented to the Minister under section 61 of the Central Bank Act 1942'." | s.8J(2) → CBA 1942 s.61 | faults.csv row (act_1995_24_rev, s.8J → CENTRAL BANK ACT 1942 s.61); LRC revised CCA 1995 #SEC8J: "(2) The Bank shall include the report in, or attach the report to, the report presented to the Minister under section 61 of the Central Bank Act 1942."; cross-Act edge in Graph.lean `repealedEdges_0` | High | The citation "section 61" is verbatim in the Revised Act. ✓ |
| s.61 is repealed, about coins | "Central Bank Act 1942 s.61 ('Copyright in coins', Part VIII ss.58–61) was repealed on 1.05.1951 by the Coinage Act 1950 (32/1950)." | repealed 1.05.1951 | LRC revised CBA 1942 #SEC61: "Part VIII (ss. 58-61) repealed (1.05.1951) by Coinage Act 1950 (32/1950), s. 4 and sch. 1"; faults.csv detail | High | None |
| s.6I is repealed, about reports | "s.6I of the Central Bank Act 1942 (the Bank's annual report to the Minister, laid before each House of the Oireachtas) was repealed on 1.10.2010 by the Central Bank Reform Act 2010 (23/2010), s.14(3) and sch.1 part 2 item 3." | repealed 1.10.2010 | LRC revised CBA 1942 #SEC6I: "Repealed (1.10.2010) by Central Bank Reform Act 2010 (23/2010), s. 14(3) and sch. 1, part 2, item 3, S.I. No. 469 of 2010"; Central Bank Reform Act 2010 s.14(3) (Minister lays report before each House) | High | So yes, both s.61 and s.6I are repealed. |
| "Possible typo" framing | "s.8J(2) may have meant s.6I (the reports provision) rather than s.61 (coins), present as a possible typo, never as a confirmed error." | None | site Evidence panel wording ("possibly intending 6I (reports, repealed 2010)") | Medium | The "intended 6I" hypothesis is plausible (a report being attached to a report) but not provable from the text alone. The site's hedged wording is correct and should be kept. Even though both sections are repealed, Interpretation Act 2005 ss.26–27 can preserve effect, the site's "candidates need review" line covers this. |

## 7. The 419 / 480 counts: definitions

| Claim | Safe public wording | Number | Source | Confidence | Caveat |
|---|---|---|---|---|---|
| 419 repealed-reference candidates | "419 cross-references from sections still in force to repealed sections: 343 within the same Act + 76 across Acts. Each needs individual review; none is a confirmed error." | 419 = 343 + 76 | summary.json `flagged_two_endpoint_repealed_candidates`; Kernel.lean `CompactAct.refTargetsRepealed_sound` (:273–291: source .inForce, target .repealed, no in-force section of the same number in that Act); Graph.lean `all_repealed_cross_act_edges_proved` (:274, `repealedEdges_0.all edgeTargetsRepealed`); faults.csv row count re-counted: 76 + 343 | High | "Candidate" definition includes the "no matching in-force section" condition, the site's method panel states this. ✓ |
| 480 total flagged rows | "results/faults.csv holds 480 rows: the 419 repealed-reference candidates plus 61 possible repeated-word anomalies in LRC text (53 at amendment splices, 8 in clean prose)." | 480 = 419 + 61 (53 + 8) | summary.json `flagged_candidates_total`, `flagged_by_family`, `flagged_by_kind`; faults.csv re-counted: 480 data rows, families cross-act 76 / reference 343 / wording 61, kinds 53 splice + 8 clean | High | None |
| Exclusions kept separate | "Kept out of faults.csv and listed separately: 49 transitional savings (34 same-Act, 15 cross-Act), 7 LRC editorial-note re-enactments (3 + 4), 25 references to not-yet-commenced sections (24 + 1), 363 unverified missing-section candidates, 297 historical £ amounts (converted by EMU Act 1998 / Fines Act 2010)." | 49 / 7 / 25 / 363 / 297 | results/transitional_savings.csv, resolved_by_reenactment.csv, uncommenced_references.csv, missing_section_candidates.csv, unconverted_punt_text.csv (row counts re-counted: 49/7/25/363/297); summary.json | High | Site line "Between Acts only · 15 savings, 4 replacements, 1 reference to a section yet to start" matches the cross-act splits (15/4/1). ✓ |
| Legal hooks for exclusions | "Interpretation Act 2005 s.26(2)(f) (references to a repealed enactment read as references to its re-enactment) and s.27 (repeal does not affect accrued rights, liabilities or pending proceedings)." | ss.26(2)(f), 27 | eISB Interpretation Act 2005 s.26 ("(f) a reference in any other enactment to the former enactment shall, with respect to a subsequent time…") and s.27 ("(c) affect any right, privilege, obligation or liability acquired, accrued or incurred…") | High | None |

## 8. Corpus and coverage counts

| Claim | Safe public wording | Number | Source | Confidence | Caveat |
|---|---|---|---|---|---|
| Revised Acts corpus | "587 LRC Revised Acts ingested (1924–2025); 528 have non-empty reference proofs; 35,809 body sections: 32,728 in force, 2,843 repealed, 238 uncommenced." | 587 / 528 / 35,809 / 32,728 / 2,843 / 238 | summary.json; site chart (32,728 = 35,809 − 2,843 − 238 ✓) | Medium-High | Counts are computed from the project's ingestion of revisedacts.lawreform.ie (data/ is gitignored). LRC publicly says "over 500 Revised Acts"; the exact 587 is the project's count at snapshot time. Internally consistent everywhere (site, README, summary.json). |
| Valid references | "26,457 valid within-Act references + 2,245 valid cross-Act citations + 161 within 2026 Bill PDFs = 28,863 verified two-endpoint references; a further 3,357 references in 6 enacted XML Acts checked separately." | 26,457 / 2,245 / 161 / 28,863 / 3,357 / 6 | summary.json; README table; Kernel.lean `CompactAct.refValid_sound` (:252–269); Graph.lean `all_valid_cross_act_edges_proved` (:270) | Medium-High | 26,457 + 2,245 + 161 = 28,863 ✓. |
| Ranking chart | "Most cited-to-repealed by Act: Planning and Development Act 2000 (88), International Protection Act 2015 (23), Fisheries (Consolidation) Act 1959 (12), Fisheries Act 1980 (12), Housing Act 1966 (10), Road Traffic Act 1961 (10), then 8/8/8 (Civil Registration 2004, Health 2004, Railway Safety 2005) and 6/6/6/6 (CCA 1995, Housing 1988, Public Health (Tobacco) 2002, SWCA 2005)." | as listed | faults.csv per-Act recount reproduces the chart exactly | High | The chart counts all 419 by citing Act; the "Revised Acts" evidence table's "Candidates" column counts intra-Act only (e.g. Fisheries (Consolidation) 1959 shows 11 there, 12 in the chart). Both are labelled "candidates", see §9. |
| Proofs panel | "The site's Proofs panel lists 110 of the theorems the kernel checks." | 110 | summary.json `handwritten_core_theorems` | High | A selection, not a count of all hand-written theorems. |
| CI axiom gate | "3,712 theorems (1,134 public, 853 private, 1,725 compiler auxiliary) and 5,704 definitions audited; 0 custom axioms, 0 sorryAx; only propext, Classical.choice, Quot.sound." | 3,712 / 5,704 / 0 | summary.json `axiom_gate`, written by `tools/audit.py` from the output of tools/ci_check_all_axioms.lean | High | Re-run on the `complete` branch on 2026-12-13. 1,134 + 853 + 1,725 = 3,712. |
| 2026 Bills snapshot | "Snapshot of 2026-12-11: first 25 current Bills, 10 PDFs linted; 22 in-corpus targets verified in force (15 amendment directives + 7 plain citations); 7 out-of-corpus targets disclosed; 0 repealed, 0 uncommenced." | 25 / 10 / 22 (15+7) / 7 | summary.json; IeLaw/Bills/AmendmentLint.lean; site Bills panel ("Bill types are estimates from titles, without Money Bill certificates") | Medium-High | Snapshot date and "estimates" caveat are disclosed on the site. ✓ |

## 9. Claims to avoid or soften (corrections for index.html / README)

Nothing found that is flatly wrong. The following are wording/hedging improvements, in priority
order:

1. **Superseded: reduced USC rates are now modelled (§11).** Original note follows.
   **USC card: name the reduced-rates exclusion on the site, not only in the README.**
   Current site text: "Above €13,000, USC applies to all earnings under section 531AM(2)…" and the
   method panel lists "Single employee, even pay, each band rounded down to cents". Add "standard
   USC rates (medical-card / over-70 reduced rates not modelled)". Corrected wording:
   "Above €13,000 a year, standard-rate USC applies to all earnings (TCA 1997 s.531AM(2)); reduced
   rates for medical-card holders and over-70s are outside this model."
2. **Hero Irish quote: capitalisation nit.** Official enrolled GA text of Art. 12.4.1° ends
   "…is intofa chun oifig an uachtaráin é." (lowercase "uachtaráin"); the site shows "Uachtaráin".
   Word order is otherwise verbatim. If the quote is ever described as "verbatim", fix the
   capitalisation.
3. **Two "candidates" displays use different cuts.** The coverage bar chart counts all 419
   candidates by citing Act (Fisheries (Consolidation) Act 1959 = 12), while the "Revised Acts"
   evidence table counts intra-Act references only (same Act = 11). Add one clarifying line, e.g.
   "The chart counts all 419 candidates by citing Act; the per-Act table counts within-Act
   references only."
4. **Keep "candidate", never "error".** The 419/480 rows must stay "candidates/leads to check"
   (Interpretation Act 2005 ss.26(2)(f), 27 can preserve effect of references to repealed sections;
   savings, editorial notes and uncommenced targets are already excluded). The site does this
   correctly, do not tighten the wording in the video/launch kit.
5. **CCA 1995 s.8J: keep "possibly intending 6I" hedged.** Both s.61 (coins, repealed 1.05.1951)
   and s.6I (annual reports, repealed 1.10.2010) are repealed; the typo hypothesis is plausible,
   not proven. Current site wording is right.
6. **PRSI card: prefer "reckonable earnings" over "all pay".** "Above €352, the 4.35% Class A rate
   applies to all pay before credits" → "…applies to all reckonable earnings before credits"
   (SWCA 2005 s.13; gov.ie says "all reckonable earnings … once weekly earnings exceed €352").
7. **Superseded: all 52 Articles now have a Lean model (§5).** Original note follows.
   **"24 of 52 articles" is safe but say what "rules" means.** The 24 include declaratory rules
   (Art. 45); the site's "Coverage may be as little as one clause" already covers this. Optional:
   "articles with Lean rules (from a single clause up)".
8. **README CI counts (2,372 theorems, 0 sorryAx) are CI-gate claims.** Keep the phrase "audited by
   CI axiom gate". They were not re-run in this fact-check.
9. **Do not say "587 Revised Acts" is the LRC's own count**. LRC says "over 500"; 587 is this
   project's ingestion count from revisedacts.lawreform.ie. Current wording ("587 Consolidated
   LRC Revised Acts … ingested") is fine.
10. **Honesty lines that must stay:** "Independent project. Not a government website." (notice
    bar), footer "not affiliated with the Government of Ireland, the Oireachtas or the Law Reform
    Commission … not legal advice", and the method limits ("Lean checks proofs about our models
    and data… parsing happens outside the kernel… candidates need review"). All present and
    correct in index.html; replicate them verbatim in the video and launch kit.

## 10. What was verified how (method of this fact-check)

- Read index.html (all sections incl. evidence panels), README.md, summary.json, faults.csv and the
  other four CSVs; re-counted every CSV row count and every per-family/per-kind split. All match
  summary.json.
- Read IncomeTax2026.lean, WorkingTime1997.lean, TenancyNotice.lean, Bilingual.lean, Referendum.lean,
  Registry.lean, Corpus.lean, Kernel.lean, CrossAct/Graph.lean (theorem level) end to end; checked
  every GitHub line-link in index.html against the actual line numbers (all correct).
- Re-derived all published arithmetic by hand: USC €79.84 / net €12,921.16 / −€78.84 / breakeven
  €13,081.44 (floor) and €13,081.45 (half-up); PRSI €15.31 gross → €3.31 net → −€3.30/wk,
  −€171.60/52wk; €377 → €16.40 − €7.83 = €8.57; credit €0.01 at €423.97, €0.00 at €423.98; PRSI table
  52-week figures (€18,304.00 / €18,132.40 / €19,158.36); OWTA 105/120/160 h and +50 h 49 m;
  referendum 900,000 = 30% of 3,000,000, 100,000 short of 1/3. All correct.
- Cross-checked primary sources online (no data/ cache in this worktree because it is gitignored):
  revenue.ie (USC 2026 rates, €13,000 exemption, PAYE band €44,000, credits €2,000+€2,000, TDM citing
  S531AM(2)); citizensinformation.ie and gov.ie/DSP (PRSI 4.35% from 1 Oct 2026, €352 threshold,
  €12 credit / one-sixth taper over €352.01, SW14 worked example); eISB + LRC revised acts
  (OWTA 1997 s.19 verbatim incl. 1,365 h / 117 h / 8%; RTA 2004 s.66 tables; CCA 1995 s.8J(2)
  "section 61" verbatim; CBA 1942 s.61 "Copyright in coins" repealed 1.05.1951 by Coinage Act 1950;
  s.6I annual report repealed 1.10.2010 by Central Bank Reform Act 2010; SWCA 2005 s.13 €352.01 taper;
  Interpretation Act 2005 ss.26(2)(f), 27); eISB Constitution + theconstitution.ie (Art. 12.4.1° EN/GA
  verbatim; Art. 25.5.4° "the text in the national language shall prevail"; Art. 27.1 petition; Art.
  47.2.1° "not less than thirty-three and one-third per cent. of the voters on the register").
- Not re-run here: `lake build` / the axiom gate (CI-only), the full 8-stage `./bin/dev` pipeline,
  and the Oireachtas API snapshot contents.

---

# Added on the `complete` branch (2026-12-13)

The sections below cover the modules merged from the six "complete the lot" branches. Each figure is quoted from the named theorem, and each source is the one cited in that module's docstring. Every theorem passed `lake build` and the axiom gate on 2026-12-13. A separate fact-check of these figures against the primary sources is in progress, so confidence is **Medium** until it reports.

## 11. Take-home pay, reduced USC, Class S PRSI and income tax status, 2026

| Claim | Safe public wording | Lean theorem | Primary source (from the docstring) |
|---|---|---|---|
| 61 cliffs | "From €0 to €100,000, a €1 raise lowers a single PAYE employee's take-home pay after income tax, USC and Class A PRSI at exactly 61 whole-euro incomes." | `raise_lowers_iff_mem_cliffList`, `cliff_count` (Tax/TakeHome2026.lean:212) | revenue.ie USC standard rates; revenue.ie PRSI guide; gov.ie PRSI Class A rates |
| Worst cliff | "The worst is €18,304 to €18,305, where weekly pay passes €352 and PRSI starts. It costs €150.47." | `worst_raise_loss` (TakeHome2026.lean:237) | as above |
| No cliffs above €22,100 | "From €22,100 up, at any income, a €1 raise never lowers take-home pay." | `takeHome_monotone_above_22100` (:160) | as above |
| Sizes | "€78.84 at €13,000, €150.47 at €18,304, then 6, 13 or 26 cents at the other 59, all between €18,714 and €21,834." | `cliff_sizes` (:264) | as above |
| Reduced USC, take-home | "For someone aged 70 or over or with a full medical card, a raise from €60,000 to €60,001 cuts take-home pay by €312.43. It does not get back to the €60,000 level until €60,594." | `reduced_usc_60000_take_home_cliff` (:280) | revenue.ie USC reduced rates |
| Reduced USC, USC alone | "At €60,001 USC rises by €313.03, so income after USC falls by €312.03. Income after USC stays below the €60,000 level up to €60,322.67." | `usc_60000_cliff` (Tax/USCReduced2026.lean:66), `usc_60000_dead_zone` (:79), `usc_60000_recovery` (:95) | revenue.ie USC reduced rates and exempt income |
| Class S PRSI | "A self-employed person going from €4,999 to €5,000 pays the €650 minimum and keeps €4,350, a loss of €649. Every income from €5,000 to €5,649.98 keeps less than €4,999.99." | `classS_5000_cliff_euro` (Tax/PRSIClassS2026.lean:51), `classS_dead_zone` (:58), `classS_recovery` (:68) | revenue.ie "Do you need to pay PRSI?" (4.2% to 30 September 2026, 4.35% from 1 October) |
| Class S minimum | "The €650 minimum is the whole charge up to €15,476.20 at 4.2% and €14,942.53 at 4.35%." | `classS_minimum_binds_until` (:79) | as above |
| One-income couple | "A married couple on €88,000 pays €9,600 of income tax as two €44,000 earners and €18,600 on one income, €9,000 more." | `one_income_penalty_at_88000` (Tax/IncomeTaxStatus2026.lean:232) | revenue.ie tax relief charts, employee and earned income credits |
| Single Person Child Carer Credit | "Above €48,000 the credit is worth exactly €2,700 a year to a PAYE employee." | `singleChildCarer_saving_above_48000` (:251) | revenue.ie Single Person Child Carer Credit |
| Local Property Tax | "Band 1 (up to €240,000) is €95. The largest one-euro jump in the basic charge is €263, at €1,365,000 to €1,365,001." | `band_edges`, `largest_jump` (Tax/LPT2026.lean:123) | revenue.ie LPT valuation bands and rates |

Caveats: take-home pay assumes 52 equal weekly payments, PRSI at 4.2% for 39 weeks and 4.35% for 13, one employment and no other credits. The 61 cliffs are whole-euro incomes only.

## 12. Employment

| Claim | Safe public wording | Lean theorem | Primary source (from the docstring) |
|---|---|---|---|
| Redundancy cliff | "Statutory redundancy is €0 at 103 weeks of service. At 104 weeks and €600 a week or more it is €3,000, and week 105 adds €23.07." | `cliff_at_104_vs_marginal_week_at_cap` (Statutes/Employment/RedundancyPayments.lean:144) | Redundancy Payments Act 1967 and 1979 (LRC revised), S.I. No. 695 of 2004 |
| Redundancy examples | "At €600 a week or more, 2, 5 and 10 years give €3,000, €6,600 and €12,600." | `official_worked_examples` (:153) | as above, and the Citizens Information examples |
| Minimum notice | "An employer must give 1 week from 13 weeks of service, 2 weeks from 2 years, 4 from 5, 6 from 10 and 8 from 15. From 2 years the employer's notice is longer than the employee's 1 week." | `employer_notice_table_exact` (Statutes/Employment/MinimumNotice1973.lean:65), `employer_notice_strictly_exceeds_employee_from_2_years` (:116) | Minimum Notice and Terms of Employment Act 1973 ss. 4 and 6 (LRC revised) |
| Minimum wage 2026 | "€9.91 an hour at 16 and 17, €11.32 at 18, €12.74 at 19 and €14.15 from 20." | `min_wage_2026_published_table_exact` (Statutes/Employment/NationalMinimumWage2000.lean:140) | S.I. No. 472 of 2025; National Minimum Wage Act 2000 (LRC revised) |
| Minimum wage and redundancy cap | "An adult on the 2026 minimum wage stays under the €600 redundancy cap at 42 hours (€594.30) and passes it at 43." | `adult_min_wage_2026_43h_breaches_redundancy_cap` (:213) | as above, and S.I. No. 695 of 2004 |
| Family leave | "For one child and with a year's service, a birth mother can take up to 77 weeks of statutory leave and the other parent up to 37." | `combined_single_child_statutory_leave` (Statutes/Employment/FamilyLeave.lean:299) | Maternity Protection Act 1994, Parental Leave Act 1998, Paternity Leave and Benefit Act 2016, Parent's Leave and Benefit Act 2019 (LRC revised), S.I. No. 300 of 2024 |
| Parental leave age | "Parental leave ends at age 12, or 16 for a child with a disability or long-term illness." | `parental_leave_age_cutoff_cliffs` (:210) | Parental Leave Act 1998 s. 6(2) |
| Unfair dismissal service | "For an ordinary dismissal, 51 weeks of service is not enough to claim and 52 weeks is." | `service_cliff_at_52_weeks_ordinary_dismissal` (Statutes/Employment/UnfairDismissals1977.lean:191) | Unfair Dismissals Act 1977 (LRC revised) |
| Protected disclosures | "Compensation for dismissal over a protected disclosure is capped at 260 weeks' pay, 2.5 times the usual 104 weeks." | `protected_disclosure_cap_is_260_weeks_and_2_5x_standard` (:279) | Unfair Dismissals Act 1977 s. 7(1A) |
| Public holidays | "There are 10 public holidays. A part-time employee needs 40 hours in the previous five weeks to qualify." | `public_holiday_count_is_10` (Statutes/Employment/WorkingTimeHolidaysAndWeeklyLimit.lean:164), `s21_part_time_cliff_at_40_hours` (:210) | OWTA 1997 s. 21 and Second Schedule (LRC revised), S.I. No. 50 of 2022 |
| 48-hour average | "Four 60-hour weeks can still meet the 48-hour average over a 4-month reference period when followed by thirteen 40-hour weeks." | `s15_averaging_permits_60h_peak_weeks` (:258) | OWTA 1997 s. 15 |

## 13. Housing

| Claim | Safe public wording | Lean theorem | Primary source (from the docstring) |
|---|---|---|---|
| Rent cap, lower of 2% and inflation | "With inflation at 1.5%, a €2,000 rent can rise to €2,030 after a year. With inflation at 3%, the 2% limb binds at €2,040." | `example_cpi_binds_when_below_two_percent` (Statutes/Housing/RentCap2026.lean:113), `example_two_percent_binds_when_cpi_high` (:120) | RTA 2004 s. 19 (LRC revised); rtb.ie rent rules |
| New builds | "A new build (commencement notice on or after 10 June 2025) can follow inflation alone, so €2,000 to €2,060 at 3%." | `new_build_allows_cpi_only_increase` (:127) | RTA 2004 s. 19(4)(aa) |
| Six-year reset | "For a tenancy from 1 March 2026, the market-rent reset needs 72 months of compliant capped rent. 71 is not enough." | `six_year_reset_cliff` (:141) | RTA 2004 s. 19(5)(aa); rtb.ie changes from 1 March 2026 |
| Review frequency | "Rent can be reviewed at 12 months since the last setting, not at 11." | `review_cliff` (Statutes/Housing/RentReviewFrequency.lean:66) | RTA 2004 s. 20 (LRC revised) |
| Deposit | "A deposit of one month's rent is allowed. One cent more is not." | `deposit_cap_boundary` (Statutes/Housing/DepositCap.lean:59) | RTA 2004 s. 19B (LRC revised) |
| No-fault grounds | "On a tenancy from 1 March 2026, a landlord with four or more tenancies, or a company, cannot end it on a no-fault ground." | `large_landlord_no_fault_banned` (Statutes/Housing/TerminationGrounds.lean:101), `company_landlord_no_fault_banned` | RTA 2004 ss. 34 and 35B; rtb.ie |
| Part 4 | "A tenancy gets Part 4 protection at 6 months, not 5." | `part4_cliff` (:152) | RTA 2004 s. 28 |
| Student accommodation | "At 8 years, Table 2 gives a tenant 112 days' notice. In student-specific accommodation it is 28." | `ssa_discount_cliff_at_8_years` (Statutes/Housing/TenantTermination.lean:81) | RTA 2004 s. 66(2C) |

## 14. Courts, time limits and elections

| Claim | Safe public wording | Lean theorem | Primary source (from the docstring) |
|---|---|---|---|
| Court limits | "The District Court hears claims up to €15,000. The Circuit Court hears personal injury claims up to €60,000 and other claims up to €75,000." | `district_limit_lt_circuit_limit` (Statutes/CourtsJurisdiction.lean:54), `different_routes_between_circuit_limits` (:79) | Courts and Civil Law (Miscellaneous Provisions) Act 2013 ss. 14, 15 and 17 |
| Limitation periods | "Contract and tort claims have 6 years, personal injury 2, deeds and private land 12, State land 30." | `barred_between_six_and_twelve_years` (Statutes/Limitations.lean:73) | Statute of Limitations 1957 ss. 11 and 13; Statute of Limitations (Amendment) Act 1991 ss. 2 and 3; Civil Liability and Courts Act 2004 s. 7 |
| Later knowledge | "For personal injury the period runs from the later of accrual and the date of knowledge." | `personal_injury_later_knowledge_boundary` (:90) | 1991 Act s. 2 |
| Droop quota | "The quota is valid votes divided by seats plus one, rounded down, plus one. At most as many candidates as seats can reach it." | `droop_quota_le_iff` (Statutes/Elections.lean:43), `at_most_seats_reach_quota` | Electoral Act 1992 s. 120(1) |
| Voting age | "The minimum voting age is 18." | `voting_age_without_candidate_age` (:31) | Electoral Act 1992 s. 8; Electoral Reform Act 2022 s. 84 |
| Age of majority | "Full age is 18, or earlier marriage." | `majority_below_eighteen_iff_married` (Statutes/Interpretation.lean:67) | Age of Majority Act 1985 ss. 2 and 4 |

## 15. Constitution, Articles added on this branch

All from the official texts at irishstatutebook.ie/eli/cons/en/html and /ga/html.

| Claim | Safe public wording | Lean theorem |
|---|---|---|
| Article 3 consent | "Unity needs a majority in each jurisdiction. A combined majority cannot make up for a tie in either." | `unity_requires_both`, `pooled_majority_cannot_cure_tie` (Constitution/Nation.lean:79, :87) |
| Article 9.2 | "The citizenship bar applies only when all four conditions hold. One qualifying parent, or provision by law, removes it." | `citizenship_bar_iff` (Nation.lean:153), `qualifying_parent_lifts_bar`, `statutory_exception_lifts_bar` |
| Article 13.2 | "The President can refuse a dissolution only when a Taoiseach who has lost majority support asks for one, and is never forced to refuse." | `refusal_iff` (Constitution/PresidentPowers.lean:150), `retained_support_requires_dissolution` (:177), `refusal_is_optional` |
| Article 13.6 | "The power to commute or remit a sentence can be given to others by law. The power to pardon cannot." | `pardon_excluded_from_shared_powers` (:202) |
| Article 28A.3 | "Local elections can be almost six years apart, because the deadline is the end of the fifth year after the last one." | `art28A_3_almost_six_years` (Constitution/LocalGovernment.lean:57) |
| Articles 30 and 31 | "The Attorney General cannot be in the Government but always sits on the Council of State. The President cannot have an eighth appointee at once." | `art30_4_ag_in_council_not_government` (Constitution/Officers.lean:186), `art31_3_eighth_appointee_unlawful` (:166) |
| Article 38.5 | "A non-minor offence with no special court or military tribunal is tried by jury." | `art38_5_non_minor_ordinary_offence_requires_jury` (Constitution/Courts.lean:197) |
| Article 39 | "Treason has no citizenship test." | `art39_no_citizenship_element` (Courts.lean:264) |
| Article 41.3.2° | "The Constitution sets no minimum period of living apart before divorce. Any period comes from law." | `art41_3_2_no_constitutional_separation_period` (Constitution/Rights.lean:78) |
| Articles 43 and 44 | "No law can abolish private property, and no measure can endow a religion." | `art43_abolition_never_saved` (Rights.lean:244), `art44_2_2_endowment_never_saved` (:278) |
| Article 17.2 | "Full compliance with Article 11 cannot replace the Government's message for an appropriation." | `appropriation_terms_cannot_replace_message` (Constitution/Finance.lean:117) |
| Article 19 | "A law under Article 19 can replace all five seats of a minimum panel, while the Seanad keeps 60 seats." | `replacement_can_exhaust_minimum_panel` (Constitution/Seanad.lean:77) |
| Articles 48 and 50 | "A consistent pre-1937 law continues, but the Saorstát Constitution does not, even on the same facts." | `art48_overrides_art50_continuance` (Constitution/Transitory.lean:56) |

Caveats: where an Article turns on a judgment ("proportionate", "public order", "common good"), the model takes it as an input and proves what follows. These models do not predict how a court would decide.

## 16. What is still not covered

EU law, case law beyond what a statute codifies, and most Acts outside the areas above. Social welfare payments, VAT, capital gains tax, criminal law and planning law are not modelled, apart from the reference checks on all 587 Revised Acts.
