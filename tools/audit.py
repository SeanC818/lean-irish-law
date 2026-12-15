#!/usr/bin/env python3
"""Audit Lean axioms on all core + generated summary theorems and export honest,
non-overlapping results/ artifacts:
- results/faults.csv (flagged dangling repealed-ref candidates + LRC consolidated-text anomalies)
- results/transitional_savings.csv (explicit transitional saving clauses)
- results/resolved_by_reenactment.csv (LRC Editorial Notes resolving re-enactments via s. 26(2)(f))
- results/uncommenced_references.csv (live sections citing uncommenced provisions)
- results/missing_section_candidates.csv (unresolved missing-section candidates)
- results/unconverted_punt_text.csv (pre-euro £ amounts, converted in law by the EMU Act 1998 or the Fines Act 2010)
- results/summary.json
- results/index.html
"""

from __future__ import annotations

import base64
import csv
import html
import json
import os
import re
import subprocess
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
DATA_DIR = ROOT / "data"
RESULTS_DIR = ROOT / "results"

ALLOWED_AXIOMS = {"propext", "Classical.choice", "Quot.sound"}

# Strictly HAND-WRITTEN theorems (zero generated corpus/bill/graph theorems!)
HANDWRITTEN_CORE_THEOREMS: list[tuple[str, str, str]] = [
    ("IeLaw.ActDoc.refValidWitnessed_sound", "Section checks", "A cross-reference passes only if both sections are in force and any named subsection exists in the section cited."),
    ("IeLaw.CompactAct.refValid_sound", "Section checks", "For Revised Acts, the check requires both the section making the cross-reference and the section it cites to be in force."),
    ("IeLaw.CompactAct.refTargetsRepealed_sound", "Section checks", "A repeal candidate needs a section in force that cites a repealed section, with no matching section in force."),
    ("IeLaw.Tax.IncomeTax2026.usc_13000_cliff_edge", "Universal Social Charge, 2026", "At €13,001 a year, this employee takes home €12,921.16. That is €78.84 less than at €13,000."),
    ("IeLaw.Tax.IncomeTax2026.usc_dead_zone_every_cent_1300001_to_1308143", "Universal Social Charge, 2026", "Every annual salary from €13,000.01 to €13,081.43 leaves the employee with less than €13,000."),
    ("IeLaw.Tax.IncomeTax2026.usc_first_recovery_cent_is_1308144", "Universal Social Charge, 2026", "Take‑home pay first returns to €13,000 at €13,081.44 when the model rounds each band down to the cent. Rounding to the nearest cent gives €13,081.45."),
    ("IeLaw.Tax.IncomeTax2026.prsi_352_cliff_edge_oct2026", "Class A PRSI, October 2026", "At 4.35%, a rise from €352 to €352.01 a week leaves the employee €3.30 worse off after PRSI."),
    ("IeLaw.Tax.IncomeTax2026.prsi_dept_worked_example_377", "Class A PRSI, October 2026", "An employee on €377 a week pays €8.57 in PRSI at 4.35% after the credit."),
    ("IeLaw.Tax.IncomeTax2026.prsi_352_cliff_edge_jan2026", "Class A PRSI, January to September 2026", "At 4.20%, a rise from €352 to €352.01 a week leaves the employee €2.77 worse off after PRSI."),
    ("IeLaw.Tax.IncomeTax2026.prsi_credit_first_exhausted_at_42398", "Class A PRSI", "The weekly credit starts at €12. With half cents rounded up, it falls to one cent at €423.97 and disappears at €423.98."),
    ("IeLaw.Tax.IncomeTax2026.paye_net_is_globally_monotonic", "Income tax, 2026", "For a single PAYE employee, a pay rise never reduces income after income tax alone."),
    ("IeLaw.Tax.TakeHome2026.raise_lowers_iff_mem_cliffList", "Take-home pay, 2026", "Paid weekly with PRSI at 4.2% for 39 weeks and 4.35% for 13, a €1 raise lowers a single employee's take-home pay after income tax, USC and PRSI at exactly 61 whole-euro incomes from €0 to €100,000."),
    ("IeLaw.Tax.TakeHome2026.worst_raise_loss", "Take-home pay, 2026", "The worst of those raises is €18,304 to €18,305, where PRSI starts. It costs €150.47."),
    ("IeLaw.Tax.TakeHome2026.takeHome_monotone_above_22100", "Take-home pay, 2026", "From €22,100 up, at any income, a €1 raise never lowers take-home pay."),
    ("IeLaw.Tax.TakeHome2026.reduced_usc_60000_take_home_cliff", "Reduced USC, 2026", "For an employee aged 16 to 64 with a full medical card, a raise from €60,000 to €60,001 cuts take-home pay by €312.43. It recovers at €60,594."),
    ("IeLaw.Tax.USCReduced2026.usc_60000_cliff", "Reduced USC, 2026", "At €60,001 the reduced rates stop and USC rises by €313.03, cutting income after USC by €312.03."),
    ("IeLaw.Tax.PRSIClassS2026.classS_full_year_cliff_and_recovery", "Class S PRSI, 2026", "A self-employed person who meets the age and pension conditions and goes from €4,999 to €5,000 pays the €650 minimum and keeps €4,350, a loss of €649."),
    ("IeLaw.Tax.IncomeTaxStatus2026.one_income_penalty_at_88000", "Income tax, 2026", "A married couple on €88,000 pays €9,600 of income tax as two equal earners and €18,600 on one income."),
    ("IeLaw.Tax.LPT2026.largest_jump", "Local Property Tax, 2026", "The largest one-euro jump in the basic charge is €263, from a valuation of €1,365,000 to €1,365,001."),
    ("IeLaw.Statutes.Employment.RedundancyPayments.cliff_at_104_vs_marginal_week_at_cap", "Redundancy Payments Acts", "At the €600 weekly cap, 103 weeks of service give €0 and 104 fully reckonable weeks give €3,000. Week 105 adds €23.07."),
    ("IeLaw.Statutes.Employment.RedundancyPayments.capped_lump_sum_examples", "Redundancy Payments Acts", "At €600 a week or more, 2, 5 and 10 fully reckonable years give €3,000, €6,600 and €12,600."),
    ("IeLaw.Statutes.Employment.MinimumNotice1973.employer_notice_strictly_exceeds_employee_from_2_years", "Minimum Notice Act 1973", "From two years of service, an employer must give more notice than an employee."),
    ("IeLaw.Statutes.Employment.NationalMinimumWage2000.min_wage_2026_published_table_exact", "Minimum wage, 2026", "The hourly rates are €9.91 at 16 and 17, €11.32 at 18, €12.74 at 19 and €14.15 from 20."),
    ("IeLaw.Statutes.Employment.UnfairDismissals1977.service_cliff_at_first_anniversary_ordinary_dismissal", "Unfair Dismissals Act 1977", "For an ordinary dismissal, service must reach the first anniversary. The day before is not enough."),
    ("IeLaw.Statutes.Employment.UnfairDismissals1977.protected_disclosure_cap_is_260_weeks_and_2_5x_standard", "Unfair Dismissals Act 1977, s.7(1A)", "Dismissal for a protected disclosure caps compensation at 260 weeks' pay, 2.5 times the usual 104 weeks."),
    ("IeLaw.Statutes.Employment.FamilyLeave.combined_single_child_statutory_leave", "Family leave", "For one child, a birth mother can take up to 77 weeks of statutory leave and the other parent up to 37."),
    ("IeLaw.Statutes.Employment.WorkingTimeHolidaysAndWeeklyLimit.s21_part_time_cliff_at_40_hours", "Public holidays, OWTA 1997 s.21", "A part-time employee with 39 hours in the previous five weeks gets no public holiday benefit. At 40 hours they do."),
    ("IeLaw.Statutes.Housing.RentCap2026.example_two_percent_binds_when_cpi_high", "Rent cap, RTA 2004 s.19", "With inflation at 3%, a €2,000 rent can rise to €2,040 after a year and not one cent more."),
    ("IeLaw.Statutes.Housing.RentCap2026.six_year_reset_cliff", "Rent cap, RTA 2004 s.19(5)(aa)", "For a tenancy from 1 March 2026, the market-rent reset needs 72 months. 71 is not enough."),
    ("IeLaw.Statutes.Housing.DepositCap.deposit_cap_boundary", "Deposits, RTA 2004 s.19B", "A deposit of one month's rent is allowed. One cent more is not."),
    ("IeLaw.Statutes.Housing.TerminationGrounds.large_landlord_no_fault_banned", "Termination, RTA 2004 s.35B", "On a tenancy from 1 March 2026, a landlord with four or more tenancies cannot end it on a no-fault ground."),
    ("IeLaw.Statutes.CourtsJurisdiction.different_routes_between_circuit_limits", "Courts and Civil Law Act 2013", "Above €60,000 and up to €75,000, a personal injury claim goes to the High Court and other claims go to the Circuit Court."),
    ("IeLaw.Statutes.Limitations.barred_between_six_and_twelve_years", "Statute of Limitations 1957", "From six to under twelve years, contract, tort and personal injury claims are out of time, while deed and land claims are not."),
    ("IeLaw.Constitution.Nation.pooled_majority_cannot_cure_tie", "Article 3.1", "Unity needs a majority in each jurisdiction. A large majority in one cannot make up for a tie in the other."),
    ("IeLaw.Constitution.PresidentPowers.refusal_iff", "Article 13.2.2°", "The President can refuse a dissolution only when a Taoiseach who has lost majority support in the Dáil asks for one."),
    ("IeLaw.Constitution.Officers.art31_3_eighth_appointee_unlawful", "Article 31.3", "The President cannot appoint an eighth member to the Council of State at the same time."),
    ("IeLaw.Constitution.Courts.art39_no_citizenship_element", "Article 39", "Treason has no citizenship test. Changing citizenship never changes whether conduct is treason."),
    ("IeLaw.Constitution.LocalGovernment.art28A_3_almost_six_years", "Article 28A.3", "The deadline is the end of the fifth year after the last local election, so elections can be almost six years apart."),
    ("IeLaw.Constitution.Rights.art41_3_2_no_constitutional_separation_period", "Article 41.3.2°", "The Constitution sets no minimum time living apart before a divorce. Any period comes from ordinary law."),
    ("IeLaw.Statutes.WorkingTime1997.s19_no_cliff_for_steady_part_timer", "Working time, section 19", "For a normal week of 26 hours and 15 minutes, annual leave stays at 105 hours as total hours reach 1,365."),
    ("IeLaw.Statutes.WorkingTime1997.s19_method_b_beats_c_for_9_months", "Working time, section 19(1)(b)", "For a 40-hour week and nine months of at least 117 hours each, leave rises from 120 to 160 hours at 1,365 hours."),
    ("IeLaw.Statutes.WorkingTime1997.s19_cliff_when_at_most_8_qualifying_months", "Working time, section 19", "For a 40-hour week and eight qualifying months in the same job, the last minute up to 1,365 hours adds 50 hours and 49 minutes of leave."),
    ("IeLaw.Statutes.WorkingTime1997.s19_changed_employment_still_allows_method_b", "Working time, section 19(1)(b)", "Even after a change of employment, 12 qualifying months give someone on a 40-hour week 160 hours of leave."),
    ("IeLaw.Statutes.WorkingTime1997.s19_never_exceeds_four_working_weeks", "Working time, section 19", "The highest of the three results cannot exceed four of the employee’s normal working weeks."),
    ("IeLaw.Statutes.WorkingTime1997.s11_daily_rest_caps_work_at_13h", "Working time, section 11", "Allowing 11 consecutive hours of rest leaves at most 13 hours in a day, before breaks."),
    ("IeLaw.Statutes.WorkingTime1997.s13_weekly_rest_plus_daily_rest_is_35h", "Working time, sections 11 and 13", "Taking 11 hours of daily rest immediately before 24 hours of weekly rest gives at least 35 hours off in a row."),
    ("IeLaw.Statutes.WorkingTime1997.s15_max_13h_days_connected_to_within48hAvg", "Working time, section 15(1)(a)", "Under the 48-hour weekly average, 120 or 121 days allow at most 63 days of 13 hours each. For 122 or 123 days the limit is 64."),
    ("IeLaw.Statutes.WorkingTime1997.s12_end_of_day_break_does_not_count", "Working time, section 12(4)", "A 30-minute break at the end of a 400-minute shift fails the break requirement."),
    ("IeLaw.Statutes.TenancyNotice.landlord_notice_strictly_exceeds_tenant", "Tenancies, section 66", "Under the standard rules, landlords must give more notice than tenants. These examples exclude default, the student exception in section 66(2B) and sections 67 to 69."),
    ("IeLaw.Statutes.TenancyNotice.landlord_notice_monotone", "Tenancies, section 66, table 1", "A longer tenancy never shortens the landlord’s standard notice period. It ranges from 90 to 224 days."),
    ("IeLaw.Statutes.TenancyNotice.tenant_notice_monotone", "Tenancies, section 66, table 2", "A longer tenancy never shortens the tenant’s standard notice period. It ranges from 28 to 112 days."),
    ("IeLaw.Statutes.TenancyNotice.at_8_years_landlord_notice_is_double_tenant", "Tenancies, section 66", "After eight years the standard notice is 224 days for a landlord and 112 days for a tenant."),
    ("IeLaw.Constitution.Registry.registry_matches_ingested_corpus_ids", "Constitutional index", "All 52 article numbers appear in the same order as in the source text."),
    ("IeLaw.Constitution.Registry.registry_all_articles_formalized", "Constitutional index", "Every one of the 52 Articles, 1 to 50 with 28A and 42A, has a Lean model. None is indexed only."),
    ("IeLaw.Constitution.Amendments.historical_progression_1937_to_current", "Constitutional amendments", "The historical examples trace changes made by the Second, Third, Nineteenth, Twenty-first and Thirty-third Amendments."),
    ("IeLaw.Constitution.Amendments.seanad_abolition_impact_diff", "Seanad referendum, 2013", "Under the rejected proposal to abolish the Seanad, removing a judge would have required a two-thirds Dáil majority."),
    ("IeLaw.Constitution.art12_4_1_texts_diverge_at_34", "Article 12.4.1°", "At 34, a person has entered their 35th year. One reading of the English text accepts this. The Irish text requires 35 completed years."),
    ("IeLaw.Constitution.art12_4_1_primacy_excludes_34", "Article 25.5.4°", "Where the texts conflict, the Irish text prevails. A 34-year-old falls short of the presidential age requirement."),
    ("IeLaw.Constitution.president_two_term_cap", "Article 12.3.2°", "A person who has served two terms as President cannot serve a third."),
    ("IeLaw.Constitution.sole_candidate_no_ballot", "Article 12.4.5°", "If only one candidate receives a valid nomination for President, there is no ballot."),
    ("IeLaw.Constitution.simple_majority_cannot_impeach_president", "Article 12.10", "A simple majority in either House falls short of the two-thirds vote needed at each stage of impeachment."),
    ("IeLaw.Constitution.four_judges_cannot_establish_incapacity", "Article 12.3.1°", "At least five Supreme Court judges must sit to determine whether the President is permanently unable to act."),
    ("IeLaw.Constitution.prstv_unique_quota_winner", "Article 12.2.3°", "At most one presidential candidate can reach the quota in a count."),
    ("IeLaw.Constitution.casting_vote_decides_tie", "Article 15.11", "If a vote in either House is tied, the chair has the casting vote."),
    ("IeLaw.Constitution.dail_34_174_seats_valid_for_census_2022", "Article 16.2.2°", "The 174 seats of the 34th Dáil meet the population rule using the 2022 census."),
    ("IeLaw.Constitution.dail_171_seats_unconstitutional_for_census_2022", "Article 16.2.2°", "For a population of 5,149,139, a Dáil of 171 seats would leave more than 30,000 people per TD."),
    ("IeLaw.Constitution.census_2022_dail_size_bounds", "Article 16.2.2°", "Using the 2022 census, the population rule allows between 172 and 257 Dáil seats inclusive."),
    ("IeLaw.Constitution.total_seats_at_least_three_per_constituency", "Article 16.2.6°", "Each constituency returns at least three TDs, so the Dáil needs at least three seats per constituency."),
    ("IeLaw.Constitution.dail_reconstitution_bound", "Articles 16.3 and 16.4", "The new Dáil must meet within 60 days of the dissolution of the previous Dáil."),
    ("IeLaw.Constitution.seanad_constitutional_total_is_60", "Article 18.1", "The Seanad’s 60 seats comprise 11 nominees, six university seats and 43 panel seats."),
    ("IeLaw.Constitution.amendment_tie_fails", "Article 47.1", "A tied vote defeats a proposed constitutional amendment."),
    ("IeLaw.Constitution.ordinary_tie_approves", "Article 47.2.2°", "A tie counts as approval of an ordinary Bill in a referendum under Article 27."),
    ("IeLaw.Constitution.low_turnout_cannot_veto", "Article 47.2.1°", "If fewer than one third of registered voters turn out, the vote cannot block an ordinary Bill."),
    ("IeLaw.Constitution.majority_no_can_still_approve_ordinary_bill", "Article 47.2", "Even a No majority cannot block an ordinary Bill if fewer than one third of registered voters vote No."),
    ("IeLaw.Constitution.moneyBill_cannot_be_referred_art26", "Article 26", "The President cannot refer a certified Money Bill to the Supreme Court under Article 26."),
    ("IeLaw.Constitution.no_fourth_escape_hatch_from_art26", "Article 26", "The exclusions cover Money Bills, Bills to amend the Constitution and urgent Bills under Article 24."),
    ("IeLaw.Constitution.art26_blocks_signing_while_pending", "Article 26.1.3°", "The President cannot sign a Bill while the Supreme Court considers a referral."),
    ("IeLaw.Constitution.art26_repugnant_never_enacted", "Article 26.3.1°", "If the Supreme Court finds a provision unconstitutional on referral, the President cannot sign that Bill."),
    ("IeLaw.Constitution.art26_upheld_confers_permanent_art34_3_3_immunity", "Article 34.3.3°", "If the Supreme Court upholds the Bill on referral and it becomes law, courts cannot later question its constitutional validity."),
    ("IeLaw.Constitution.enacted_amendment_not_questionable_by_courts", "Riordan and Finn", "The model rules out a challenge to the substance of a constitutional amendment once validly enacted."),
    ("IeLaw.Constitution.ordinary_signing_window_5_to_7", "Article 25.2.1°", "The usual signing period runs from the fifth to the seventh day. The Seanad can agree to earlier signature."),
    ("IeLaw.Constitution.art24_cannot_expire_before_90", "Article 24.3°", "The 90-day limit on an urgent Act cannot make it expire earlier than day 90."),
    ("IeLaw.Constitution.art24_cannot_extend_from_day_90", "Article 24.3°", "An extension of an urgent Act must come before day 90."),
    ("IeLaw.Constitution.art24_extension_cannot_predate_enactment", "Article 24.3°", "An extension cannot predate the signature that made the Bill law."),
    ("IeLaw.Constitution.art27_vetoed_is_terminal", "Articles 27 and 47.2", "In the model, a Bill rejected in an ordinary referendum cannot proceed to enactment."),
    ("IeLaw.Constitution.reachable_ordinary_bill_enacted", "Articles 20 and 25", "An example follows a Bill from introduction in the Dáil to signature by the President."),
    ("IeLaw.Constitution.reachable_urgent_art24_extended", "Articles 24 and 25.3", "An urgent Bill can be signed on the day it reaches the President and the Act can later be extended."),
    ("IeLaw.Constitution.reachable_art26_upheld_and_immune", "Articles 26 and 34.3.3°", "One example follows a Bill through Supreme Court approval and enactment, showing why a later constitutional challenge is barred."),
    ("IeLaw.Constitution.reachable_art27_vetoed_by_referendum", "Articles 23, 27 and 47.2", "A Bill deemed to have passed both Houses can still face a petition and rejection by referendum."),
    ("IeLaw.Constitution.reachable_amendment_bill_enacted", "Articles 46.5 and 47.1", "One example follows an amendment through passage by the Oireachtas, a Yes majority and presidential signature."),
    ("IeLaw.Constitution.amendment_requires_dail_and_majority", "Articles 46 and 47", "A Bill to amend the Constitution must start in the Dáil and win a majority of votes cast in a referendum."),
    ("IeLaw.Constitution.art14_commission_survives_single_vacancy", "Article 14.3°", "Two members of the Presidential Commission can act when the third is absent."),
    ("IeLaw.Constitution.art45_never_cognisable", "Article 45", "The courts cannot enforce the directive principles of social policy in Article 45."),
    ("IeLaw.Constitution.moneyBill_certificate_may_diverge_from_substance", "Article 22.2.1°", "The model distinguishes the certificate that a Bill is a Money Bill from what the Bill contains."),
    ("IeLaw.Constitution.art26_27_timeline_collision_exists", "Articles 26 and 27", "The Court’s 60-day window can outlast the 11 days in Article 27.6. Article 27.4.2° pauses the separate ten-day decision period."),
    ("IeLaw.Constitution.resolutions_alone_without_conflict_cannot_activate_shield", "Article 28.3.3°", "Without a current or previous war, rebellion or armed conflict, resolutions of both Houses alone cannot trigger the emergency provision."),
    ("IeLaw.Constitution.non_participant_emergency_requires_both_houses", "Article 28.3.3°", "For a conflict in which Ireland takes no part, the model checks for an armed conflict, resolutions of both Houses and a stated public safety purpose."),
    ("IeLaw.Constitution.death_penalty_ban_survives_emergency_current", "Articles 15.5.2° and 28.3.3°", "Since the 2001 amendment, emergency powers cannot override the ban on the death penalty."),
    ("IeLaw.Constitution.death_penalty_not_carved_out_in_1937", "Constitution of 1937", "The original emergency provision lacked the later exception protecting the ban on the death penalty."),
    ("IeLaw.Constitution.retroactive_offence_ban_does_not_survive_emergency", "Articles 15.5.1° and 28.3.3°", "The model shows how the emergency provision can shield a law that makes past conduct an offence."),
    ("IeLaw.Constitution.second_amendment_changed_art34_3_3_immunity", "Second Amendment, 1941", "The amendment changed the limits on challenging laws after Supreme Court review."),
    ("IeLaw.Constitution.valid_cabinet_has_at_least_five_tds", "Articles 28.1 and 28.7", "At least five members of the Government must be TDs."),
    ("IeLaw.Constitution.executive_continuity_safety", "Article 28.11", "The model always has a government in office, including during a change of government."),
    ("IeLaw.Constitution.caretaker_unbounded_non_liveness", "Articles 28.10 and 28.11", "These rules alone set no deadline for a caretaker government to give way to a new Taoiseach."),
    ("IeLaw.Constitution.treaty_not_domestic_law_without_oireachtas", "Article 29.6", "Ratifying a treaty alone does not make it part of Irish law. The Oireachtas decides whether it becomes part of domestic law."),
    ("IeLaw.Constitution.eu_necessitated_measure_survives_domestic_review", "Article 29.4.6°", "The model protects measures required by EU membership from a challenge under the Irish Constitution."),
    ("IeLaw.Constitution.lower_courts_disabled_from_validity_review", "Article 34.3.2°", "Neither the District Court nor the Circuit Court can decide whether a law is constitutional."),
    ("IeLaw.Constitution.single_house_cannot_remove_judge", "Article 35.4", "Removing a judge requires stated misbehaviour or incapacity and resolutions of both Houses."),
    ("IeLaw.Constitution.rights_catalogue_is_open", "Article 40.3.1°", "The model allows for personal rights beyond those expressly listed in the Constitution."),
    ("IeLaw.Constitution.inconsistent_pre1937_law_does_not_continue", "Article 50.1", "An earlier law continues in force only to the extent that it is consistent with the Constitution."),
]

GENERATED_SUMMARY_THEOREMS: list[str] = [
    "IeLaw.CrossAct.Graph.edgeValidInForce_sound",
    "IeLaw.CrossAct.Graph.edgeTargetsRepealed_sound",
    "IeLaw.CrossAct.Graph.all_valid_cross_act_edges_proved",
    "IeLaw.CrossAct.Graph.all_repealed_cross_act_edges_proved",
    "IeLaw.Bills.AmendmentLint.targetInForce_sound",
    "IeLaw.Bills.AmendmentLint.all_bill_amendment_targets_in_force_proved",
    "IeLaw.Constitution.Corpus.article_count_exact",
    "IeLaw.Constitution.Corpus.all_articles_have_both_languages",
    "IeLaw.Bills.LiveLint.live_bill_count",
]


def sec_anchor_url(url: str, sec_num: str) -> str:
    if "revisedacts.lawreform.ie" in url and "#" not in url:
        return f"{url}#SEC{sec_num}"
    return url


def run_lean(source: str) -> str:
    env = os.environ.copy()
    env["PATH"] = f"{Path.home() / '.elan' / 'bin'}:{env.get('PATH', '')}"

    proc = subprocess.run(
        ["lake", "env", "lean", "--stdin"],
        input=source,
        text=True,
        capture_output=True,
        cwd=ROOT,
        env=env,
        check=True,
    )
    return proc.stdout


def check_axioms(extra_theorems: list[str]) -> dict[str, list[str]]:
    all_thms = [t[0] for t in HANDWRITTEN_CORE_THEOREMS] + GENERATED_SUMMARY_THEOREMS + extra_theorems
    snippet_lines = ["import IeLaw"] + [f"#print axioms {t}" for t in all_thms]
    output = run_lean("\n".join(snippet_lines))
    axiom_map: dict[str, list[str]] = {}
    for line in output.splitlines():
        line = line.strip()
        if "does not depend on any axioms" in line:
            name = line.split("'")[1]
            axiom_map[name] = []
        elif "depends on axioms:" in line:
            name = line.split("'")[1]
            inside = line.split("[", 1)[1].rsplit("]", 1)[0]
            axs = [a.strip() for a in inside.split(",") if a.strip()]
            axiom_map[name] = axs
            bad = [a for a in axs if a not in ALLOWED_AXIOMS]
            if bad:
                raise RuntimeError(f"Disallowed axioms in {name}: {bad}")

    missing = [t for t in all_thms if t not in axiom_map]
    if missing:
        raise RuntimeError(f"Missing axiom check output for {len(missing)} theorems, e.g.: {missing[:5]}")

    print(
        f"[audit] verified #print axioms on {len(all_thms):,} theorems "
        f"({len(HANDWRITTEN_CORE_THEOREMS)} hand-written core + {len(all_thms) - len(HANDWRITTEN_CORE_THEOREMS)} generated; standard axioms only, 0 sorry)"
    )
    return axiom_map


def act_title(title: str) -> str:
    """Format the all-capitals titles supplied with the Revised Acts."""
    minor = {"a", "an", "and", "at", "by", "for", "from", "in", "into", "of", "on", "or", "the", "to", "with"}
    acronyms = {"COVID", "DNA", "EU", "EEA", "EC", "VAT", "PRSI", "USC", "UK", "UN", "ICT", "HSE", "EEC", "IMF"}

    def word(match: re.Match) -> str:
        value = match[0]
        if value == "EIRGRID":
            return "EirGrid"
        if value in acronyms or re.fullmatch(r"M{0,3}(?:CM|CD|D?C{0,3})(?:XC|XL|L?X{0,3})(?:IX|IV|V?I{0,3})", value):
            return value
        if match.start() and value.lower() in minor:
            return value.lower()
        return value.capitalize()

    return re.sub(r"[^\W\d_]+(?:[’'][^\W\d_]+)*", word, title)


def provision_label(provision: str) -> str:
    source, arrow, target = provision.partition(" → ")
    if not arrow:
        return source
    title, _, number = target.rpartition(" s.")
    return f"{source} → {act_title(title)} s.{number}"


def format_extract(text: str) -> str:
    """The scanners return fixed character windows, often starting or ending mid-word."""
    text = " ".join(text.split())
    if not text:
        return ""
    # When a window cuts into prose, omit its uncertain outer tokens. Preserve
    # numbered starts and terminal punctuation, including closed quotations.
    if text[0].islower() and not text.startswith(("section ", "sections ", "subsection ")):
        text = text.partition(" ")[2] or text
    text = re.sub(r'^(?:\d{1,3}\)?[,;]?|[”"])\s+', '', text)
    if not re.search(r'[.!?][”’"\]]*$', text):
        if text[-1].isalnum() and not re.search(r"\b(?:19|20)\d{2}$", text):
            text = text.rpartition(" ")[0] or text
        text = re.sub(r"\s+\(in this section called[^)]*$", "", text)
        text = text.rstrip(" ,;:([“—…") + "…"
    text = re.sub(r"\s+([,.;:!?%)\]])", r"\1", text)
    text = re.sub(r"([(\[])\s+", r"\1", text)
    text = re.sub(r"\)\s+\(", ")(", text)
    text = re.sub(r"\s+([”’])", r"\1", text)
    return "…" + text.lstrip(" ,;:)…]")


def bill_status(repealed: int, uncommenced: int) -> str:
    if not repealed and not uncommenced:
        return "None repealed or awaiting commencement"
    return f"{repealed:,} repealed and {uncommenced:,} awaiting commencement"


def worked_examples() -> dict:
    """Evaluate the same definitions used in the proofs, without changing any Lean files."""
    output = run_lean("""
import Lean.Data.Json
import IeLaw
open IeLaw.Tax.IncomeTax2026 IeLaw.Statutes.WorkingTime1997 IeLaw.Constitution.Registry IeLaw.Constitution
open IeLaw.Tax.TakeHome2026 IeLaw.Tax.PRSIClassS2026 IeLaw.Statutes.Employment.RedundancyPayments
#eval IO.println (Lean.Json.mkObj [
  ("articles", Lean.toJson (entries.filter (fun e => e.tier != .tierD_indexedOnly) |>.map (·.articleId))),
  ("tiers", Lean.toJson ([FormalTier.tierA_exact, .tierB_parameterized, .tierC_declaratory, .tierD_indexedOnly].map
    (fun t => (entries.filter (·.tier == t)).length))),
  ("take_home", Lean.toJson [cliffList.length, raiseLoss 18_304, raiseLoss 13_000,
    takeHomeReducedUscCents 6_000_000 - takeHomeReducedUscCents 6_000_100]),
  ("class_s", let p : Contributor := ⟨40, 1986, false⟩
    Lean.toJson [499_900 - classS2026Cents p 499_900, 500_000 - classS2026Cents p 500_000]),
  ("redundancy", Lean.toJson [statutoryLumpSumCents 103 60_000, statutoryLumpSumCents 104 60_000]),
  ("referendum", let vote : ReferendumTally := ⟨100000, 900000, 3000000⟩
    Lean.Json.mkObj [
      ("yes", Lean.toJson vote.inFavour), ("no", Lean.toJson vote.against),
      ("registered", Lean.toJson vote.register),
      ("ordinary_bill_approved", Lean.toJson (decide (ordinaryBillApproved vote))),
      ("amendment_approved", Lean.toJson (decide (amendmentApproved vote)))]),
  ("usc", Lean.toJson ([1300000, 1300100, 1308144].map (fun n => [n, uscAnnualCents n, netAnnualCents n]))),
  ("prsi", Lean.toJson ([35200, 35201, 37700].map (fun n =>
    let charge := prsiWeeklyCents n 435
    [n, charge, n - charge, 52 * (n - charge)]))),
  ("leave", Lean.toJson ([2400, 1575].map (fun w =>
    [1364, 1365].map (fun hours => s19LeaveMin w (hours * 60) 9 false))))
]).compress
""")
    return json.loads(output)


def example_content(data: dict, articles: list[dict]) -> dict[str, str]:
    def money(cents):
        return f"€{cents // 100:,}.{cents % 100:02d}"

    usc, prsi, leave = data["usc"], data["prsi"], data["leave"]
    vote = data["referendum"]
    if vote["amendment_approved"] or not vote["ordinary_bill_approved"]:
        raise ValueError("Referendum outcome no longer matches the worked example")
    values = {
        "vote_share": f'{100 * vote["no"] // (vote["yes"] + vote["no"])}%',
        "usc_rows": "".join(
            f'<tr{" class=\"cliff\"" if i == 1 else ""}><th scope="row">{money(gross)}</th>'
            f'<td>{money(charge)}</td><td>{money(net)}</td></tr>'
            for i, (gross, charge, net) in enumerate(usc)
        ),
        "usc_loss": money(usc[0][2] - usc[1][2]),
        "break_even": money(usc[2][0]),
        "prsi_before": money(prsi[0][0]),
        "prsi_after": money(prsi[1][0]),
        "weekly_loss": money(prsi[0][2] - prsi[1][2]),
        "leave_before": str(leave[0][0] // 60),
        "leave_after": str(leave[0][1] // 60),
        "cliff_count": str(data["take_home"][0]),
        "prsi_cliff_loss": money(data["take_home"][1]),
        "reduced_usc_loss": money(data["take_home"][3]),
        "class_s_loss": money(data["class_s"][0] - data["class_s"][1]).removesuffix(".00"),
        "redundancy_jump": money(data["redundancy"][1] - data["redundancy"][0]).removesuffix(".00"),
    }
    if data["take_home"][2] != usc[0][2] - usc[1][2]:
        raise ValueError("The take-home model and the USC table disagree at €13,000")
    age = next(a for a in articles if a["id"] == "12")
    for lang in ("ga", "en"):
        clause = re.search(r"4 1° (.*?) 2°", " ".join(age[lang].split()))
        if not clause:
            raise ValueError(f"Missing Article 12.4.1° in {lang}")
        phrase = "cúig bliana tríochad slán" if lang == "ga" else "reached his thirty-fifth year"
        before, match, after = clause[1].partition(phrase)
        if not match:
            raise ValueError(f"Missing age phrase in {lang}")
        if lang == "ga":
            # The enrolled Irish text has lowercase "uachtaráin" (docs/FACTS.md §5).
            after = after.replace("Uachtaráin", "uachtaráin")
        values[f"age_{lang}_text"] = f"{html.escape(before)}<mark>{match}</mark>{html.escape(after)}"

    # Find declarations by name so links and the hero excerpt follow line changes.
    declarations = {
        "age_ga": ("Constitution/Bilingual", "eligiblePresidentGa", "completedYears ≥ 35"),
        "age_en": ("Constitution/Bilingual", "eligiblePresidentEnLiteral", "completedYears ≥ 34"),
        "age_proof": ("Constitution/Bilingual", "art12_4_1_primacy_excludes_34", None),
        "vote_proof": ("Constitution/Referendum", "majority_no_can_still_approve_ordinary_bill", None),
        "months_proof": ("Statutes/WorkingTime1997", "s19_method_b_beats_c_for_9_months", None),
        "usc_proof": ("Tax/IncomeTax2026", "usc_13000_cliff_edge", None),
        "take_home_proof": ("Tax/TakeHome2026", "worst_raise_loss", None),
        "reduced_usc_proof": ("Tax/TakeHome2026", "reduced_usc_60000_take_home_cliff", None),
        "class_s_proof": ("Tax/PRSIClassS2026", "classS_full_year_cliff_and_recovery", None),
        "redundancy_proof": ("Statutes/Employment/RedundancyPayments", "cliff_at_104_vs_marginal_week_at_cap", None),
        "unity_proof": ("Constitution/Nation", "pooled_majority_cannot_cure_tie", None),
    }
    for key, (module, name, highlight) in declarations.items():
        path = f"IeLaw/{module}.lean"
        lines = (ROOT / path).read_text(encoding="utf-8").splitlines()
        first = next(i for i, line in enumerate(lines) if re.match(rf"^(?:def|theorem) {name}\b", line))
        end = lines.index("", first)
        values[f"{key}_url"] = f"https://github.com/SeanC818/lean-irish-law/blob/main/{path}#L{first + 1}-L{end}"
        if module == "Constitution/Bilingual":
            code = "".join(f'<span class="line">{html.escape(line)}</span>' for line in lines[first:end])
            if highlight:
                code = code.replace(html.escape(highlight), f"<mark>{html.escape(highlight)}</mark>", 1)
            values[f"{key}_code"] = code
    return values


def coverage_content(summary: dict, articles: list[dict], formalised: list[str], tiers: list[int]) -> dict[str, str]:
    ids = [a["id"] for a in articles]
    if len(ids) != summary["constitution_articles_indexed"] or [a for a in ids if a in formalised] != formalised:
        raise ValueError("Lean registry and extracted Constitution disagree")
    exact, parameterised, declaratory, indexed_only = tiers
    if indexed_only or len(formalised) != len(ids):
        raise ValueError("The coverage copy says every Article has a Lean model")
    return {"tier_exact": str(exact), "tier_parameterised": str(parameterised), "tier_declaratory": str(declaratory)}


# Parts of Bunreacht na hÉireann, by their headings, and the Acts in this repo that implement an Article.
CONSTITUTION_PARTS = [
    ("The Nation", ["1", "2", "3"]),
    ("The State", ["4", "5", "6", "7", "8", "9", "10", "11"]),
    ("The President", ["12", "13", "14"]),
    ("The Oireachtas", [str(n) for n in range(15, 28)]),
    ("The Government", ["28"]),
    ("Local Government", ["28a"]),
    ("International Relations", ["29"]),
    ("Officers of State", ["30", "31", "32", "33"]),
    ("The Courts", ["34", "35", "36", "37", "38", "39"]),
    ("Fundamental Rights", ["40", "41", "42", "42a", "43", "44"]),
    ("Social Policy", ["45"]),
    ("Amendment and Referendum", ["46", "47"]),
    ("Repeal and Continuance", ["48", "49", "50"]),
]
IMPLEMENTING_ACTS = {
    "9": [("Irish Nationality and Citizenship Act 1956", "Statutes/Constitutional/Citizenship1956")],
    "12": [("Presidential Elections Act 1993", "Statutes/Constitutional/PresidentialElections1993")],
    "16": [("Electoral Act 1992", "Statutes/Elections")],
    "27": [("Referendum Act 1994", "Statutes/Constitutional/Referendum1994")],
    "34": [("Courts Acts: jurisdiction limits", "Statutes/CourtsJurisdiction")],
    "36": [("Courts Acts: jurisdiction limits", "Statutes/CourtsJurisdiction")],
    "40": [("Bail Act 1997", "Statutes/Rights/Bail1997")],
    "41": [("Family Law (Divorce) Act 1996", "Statutes/Rights/Divorce1996")],
    "42a": [("Child Care Act 1991", "Statutes/Rights/ChildCare1991")],
    "46": [("Referendum Act 1994", "Statutes/Constitutional/Referendum1994")],
    "47": [("Referendum Act 1994", "Statutes/Constitutional/Referendum1994")],
}


def constitution_map() -> str:
    """Every Article from the Lean registry, grouped by Part, as JSON for the page."""
    registry = (ROOT / "IeLaw" / "Constitution" / "Registry.lean").read_text(encoding="utf-8")
    rows = re.findall(r'⟨"(\w+)",\s*"((?:[^"\\]|\\.)*)",\s*\.tier(\w)_\w+,\s*"(\w+)"⟩', registry)
    entries = {aid: {"title": title, "tier": tier, "module": f"Constitution/{module}"} for aid, title, tier, module in rows}
    listed = [aid for _, ids in CONSTITUTION_PARTS for aid in ids]
    if sorted(listed) != sorted(entries) or len(listed) != 52:
        raise ValueError("CONSTITUTION_PARTS and the Lean registry disagree")
    for aid, acts in IMPLEMENTING_ACTS.items():
        for _, module in acts:
            source = (ROOT / "IeLaw" / f"{module}.lean").read_text(encoding="utf-8")
            if "import IeLaw.Constitution." not in source:
                raise ValueError(f"{module} is listed as implementing Article {aid} but imports no Constitution module")
    parts = [{"name": name, "articles": [{"id": aid.upper(), **entries[aid], "acts": [
        {"name": act, "module": module} for act, module in IMPLEMENTING_ACTS.get(aid, [])]} for aid in ids]}
        for name, ids in CONSTITUTION_PARTS]
    return json.dumps(parts, ensure_ascii=False).replace("</", "<\\/")


def axiom_gate() -> dict[str, int]:
    """Run the CI gate over every IeLaw declaration and keep its counts."""
    env = os.environ.copy()
    env["PATH"] = f"{Path.home() / '.elan' / 'bin'}:{env.get('PATH', '')}"
    out = subprocess.run(["lake", "env", "lean", "--run", "tools/ci_check_all_axioms.lean"],
                         text=True, capture_output=True, cwd=ROOT, env=env, check=True).stdout
    match = re.search(r"audited ALL (\d+) theorems \((\d+) public, (\d+) private, (\d+) compiler-aux\) \+ (\d+) definitions", out)
    if not match or "PASS" not in out:
        raise RuntimeError("Axiom gate did not pass:\n" + out[-2000:])
    total, public, private, aux, definitions = map(int, match.groups())
    return {"theorems": total, "public_theorems": public, "private_theorems": private,
            "compiler_aux_theorems": aux, "definitions": definitions}


def statute_modules() -> dict[str, list[str]]:
    """Hand-written statute and tax modules, grouped by folder."""
    groups: dict[str, list[str]] = {}
    for path in sorted((ROOT / "IeLaw").glob("Tax/*.lean")) + sorted((ROOT / "IeLaw").glob("Statutes/**/*.lean")):
        rel = path.relative_to(ROOT / "IeLaw").with_suffix("")
        area = rel.parts[1] if rel.parts[0] == "Statutes" and len(rel.parts) > 2 else rel.parts[0]
        groups.setdefault(area, []).append("IeLaw." + ".".join(rel.parts))
    return groups


def export_results(
    axiom_map: dict[str, list[str]],
    acts_summary: list[dict],
    revised_corpus: list[dict],
    cross_act: dict,
    bilingual_audit: dict,
    bills_summary: dict,
    pdf_bills_summary: list[dict],
    amendment_lint: dict,
    logic_findings: list[dict],
    transitional_savings: list[dict],
    reenactments: list[dict],
    uncommenced_refs: list[dict],
    unconverted_punt: list[dict],
) -> None:
    RESULTS_DIR.mkdir(parents=True, exist_ok=True)
    cons_data = json.loads((DATA_DIR / "constitution" / "bunreacht.json").read_text(encoding="utf-8"))

    verified_findings: list[dict] = []
    for e in cross_act.get("repealed_findings", []):
        rn = e.get("repeal_note", "")
        extra = f" ({rn})" if rn else ""
        verified_findings.append(
            {
                "corpus": e["src_slug"],
                "title": e["src_title"],
                "url": sec_anchor_url(e["src_url"], e["src_section"]),
                "provision": f"s.{e['src_section']} → {e['tgt_title']} s.{e['tgt_section']}",
                "family": "cross-act",
                "kind": "cross_act_cites_repealed",
                "certainty": "graph_verified",
                "detail": f"In-force {e['src_title']} s.{e['src_section']} cites repealed {e['tgt_title']} s.{e['tgt_section']}{extra}.",
                "quote": e["quote"],
            }
        )

    all_savings: list[dict] = list(transitional_savings)
    for e in cross_act.get("saving_findings", []):
        rn = e.get("repeal_note", "")
        extra = f" ({rn})" if rn else ""
        all_savings.append(
            {
                "corpus": e["src_slug"],
                "title": e["src_title"],
                "url": sec_anchor_url(e["src_url"], e["src_section"]),
                "provision": f"s.{e['src_section']} → {e['tgt_title']} s.{e['tgt_section']}",
                "family": "cross-act",
                "kind": "cross_act_transitional_saving",
                "certainty": "graph_verified",
                "detail": f"Transitional saving in {e['src_title']} s.{e['src_section']} referencing repealed {e['tgt_title']} s.{e['tgt_section']}{extra}.",
                "quote": e["quote"],
            }
        )

    all_reenact: list[dict] = list(reenactments)
    for e in cross_act.get("reenactment_findings", []):
        all_reenact.append(
            {
                "corpus": e["src_slug"],
                "title": e["src_title"],
                "url": sec_anchor_url(e["src_url"], e["src_section"]),
                "provision": f"s.{e['src_section']} → {e['tgt_title']} s.{e['tgt_section']}",
                "family": "cross-act",
                "kind": "cross_act_resolved_by_lrc_enote",
                "certainty": "lrc_editorial_note",
                "detail": f"LRC E-note resolves {e['src_title']} s.{e['src_section']} → {e['tgt_title']} s.{e['tgt_section']}: {e.get('reenactment_note', '')}",
                "quote": e["quote"],
            }
        )

    all_uncomm: list[dict] = list(uncommenced_refs)
    for e in cross_act.get("uncommenced_findings", []):
        all_uncomm.append(
            {
                "corpus": e["src_slug"],
                "title": e["src_title"],
                "url": sec_anchor_url(e["src_url"], e["src_section"]),
                "provision": f"s.{e['src_section']} → {e['tgt_title']} s.{e['tgt_section']}",
                "family": "cross-act",
                "kind": "cross_act_cites_uncommenced",
                "certainty": "graph_verified",
                "detail": f"In-force {e['src_title']} s.{e['src_section']} cites uncommenced {e['tgt_title']} s.{e['tgt_section']}.",
                "quote": e["quote"],
            }
        )

    candidates: list[dict] = []
    for f in logic_findings:
        if f["kind"] == "cites_missing_section":
            candidates.append(f)
        else:
            verified_findings.append(f)
    for e in cross_act.get("missing_findings", []):
        candidates.append(
            {
                "corpus": e["src_slug"],
                "title": e["src_title"],
                "url": sec_anchor_url(e["src_url"], e["src_section"]),
                "provision": f"s.{e['src_section']} → {e['tgt_title']} s.{e['tgt_section']}",
                "family": "cross-act",
                "kind": "cross_act_cites_missing",
                "certainty": "candidate",
                "detail": f"In-force {e['src_title']} s.{e['src_section']} cites {e['tgt_title']} s.{e['tgt_section']}, not found in parsed target body sections.",
                "quote": e["quote"],
            }
        )

    priority = {"cross-act": 0, "reference": 1, "numbering": 2, "wording": 3, "logic": 4}
    verified_findings.sort(key=lambda r: (priority.get(r["family"], 9), r["title"], r["provision"]))

    fieldnames = ["corpus", "title", "url", "provision", "family", "kind", "certainty", "detail", "quote"]
    for out_name, rows in [
        ("faults.csv", verified_findings),
        ("transitional_savings.csv", all_savings),
        ("resolved_by_reenactment.csv", all_reenact),
        ("uncommenced_references.csv", all_uncomm),
        ("missing_section_candidates.csv", candidates),
        ("unconverted_punt_text.csv", unconverted_punt),
    ]:
        with (RESULTS_DIR / out_name).open("w", newline="", encoding="utf-8") as f:
            w = csv.DictWriter(f, fieldnames=fieldnames)
            w.writeheader()
            w.writerows(rows)

    by_family: dict[str, int] = {}
    by_kind: dict[str, int] = {}
    for f in verified_findings:
        by_family[f["family"]] = by_family.get(f["family"], 0) + 1
        by_kind[f["kind"]] = by_kind.get(f["kind"], 0) + 1

    total_rev_sections = sum(a["sections"] for a in revised_corpus)
    total_rev_repealed = sum(a["repealed_sections"] for a in revised_corpus)
    total_rev_uncomm = sum(a.get("uncommenced_sections", 0) for a in revised_corpus)
    total_rev_valid = sum(a["valid_refs"] for a in revised_corpus)
    total_rev_rep_refs = sum(a["repealed_refs"] for a in revised_corpus)
    acts_with_ref_thms = sum(1 for a in revised_corpus if a.get("has_ref_theorem"))

    # Separate VALID two-endpoint graph checks from FLAGGED repealed candidates and target-only checks!
    valid_two_endpoint_refs = (
        total_rev_valid
        + cross_act["valid_cross_act_edges"]
        + sum(b["valid_ref_count"] for b in pdf_bills_summary)
    )
    flagged_two_endpoint_repealed = total_rev_rep_refs + cross_act["repealed_cross_act_edges"]

    examples = worked_examples()
    summary = {
        "handwritten_core_theorems": len(HANDWRITTEN_CORE_THEOREMS),
        "summary_theorems_checked_by_audit": len(axiom_map),
        "constitution_articles_indexed": cons_data["article_count"],
        "constitution_articles_formalized_in_lean": len(examples["articles"]),
        "constitution_articles_by_tier": dict(zip(("exact", "parameterised", "declaratory", "indexed_only"), examples["tiers"])),
        "statute_modules": statute_modules(),
        "axiom_gate": axiom_gate(),
        "constitution_degree_parity_python_stat": bilingual_audit["exact_degree_parity_count"],
        "revised_acts_ingested": len(revised_corpus),
        "revised_acts_with_ref_theorems": acts_with_ref_thms,
        "revised_body_sections_verified": total_rev_sections,
        "revised_repealed_sections": total_rev_repealed,
        "revised_uncommenced_sections": total_rev_uncomm,
        "revised_valid_refs_both_endpoints": total_rev_valid,
        "revised_flagged_repealed_refs_both_endpoints": total_rev_rep_refs,
        "cross_act_valid_edges_both_endpoints": cross_act["valid_cross_act_edges"],
        "cross_act_flagged_repealed_edges_both_endpoints": cross_act["repealed_cross_act_edges"],
        "enacted_xml_acts_verified_separately": len(acts_summary),
        "enacted_xml_valid_refs_both_endpoints_separate": sum(a["valid_refs"] for a in acts_summary),
        "live_bills_procedure_linted_snapshot": bills_summary["total_bills_linted"],
        "live_bill_pdfs_linted": len(pdf_bills_summary),
        "live_bill_pdf_unique_internal_refs_both_endpoints": sum(b["valid_ref_count"] for b in pdf_bills_summary),
        "live_bill_in_corpus_targets_target_only": amendment_lint["valid_targets"],
        "live_bill_amendment_directives": amendment_lint["valid_amendment_directives"],
        "live_bill_plain_citations": amendment_lint["valid_plain_citations"],
        "live_bill_out_of_corpus_targets": amendment_lint["out_of_corpus_targets"],
        "valid_two_endpoint_refs_non_overlapping": valid_two_endpoint_refs,
        "flagged_two_endpoint_repealed_candidates": flagged_two_endpoint_repealed,
        "flagged_candidates_total": len(verified_findings),
        "transitional_savings_excluded": len(all_savings),
        "resolved_by_lrc_enote_excluded": len(all_reenact),
        "uncommenced_target_refs_excluded": len(all_uncomm),
        "unverified_missing_candidates_separate": len(candidates),
        "historical_punt_text_separate": len(unconverted_punt),
        "flagged_by_family": by_family,
        "flagged_by_kind": by_kind,
        "articles_with_rules": examples["articles"],
        "bilingual_examples": len(bilingual_audit["known_divergences"]),
        "cross_savings": cross_act["saving_cross_act_edges"],
        "cross_replacements": cross_act["reenactment_resolved_cross_act_edges"],
        "cross_uncommenced": cross_act["uncommenced_cross_act_edges"],
        "worked_examples": {
            "referendum": examples["referendum"],
            "annual_usc": [
                {"gross_cents": gross, "usc_cents": charge, "net_cents": net}
                for gross, charge, net in examples["usc"]
            ],
            "weekly_prsi_october_2026": [
                {"gross_cents": gross, "prsi_cents": charge, "net_cents": net, "net_52_weeks_cents": annual}
                for gross, charge, net, annual in examples["prsi"]
            ],
            "annual_leave_nine_qualifying_months": [
                {"week_minutes": week, "hours_at_1364": before // 60, "hours_at_1365": after // 60}
                for week, (before, after) in zip((2400, 1575), examples["leave"], strict=True)
            ],
        },
    }
    (RESULTS_DIR / "summary.json").write_text(json.dumps(summary, indent=2), encoding="utf-8")

    # Keep the exported CSV records intact. Only the report uses reader-facing labels.
    def table(headers, rows, *, table_id="", families=None):
        heading = "".join(f'<th scope="col">{html.escape(label)}</th>' for label in headers)
        body = []
        for i, row in enumerate(rows):
            attrs = f' data-family="{html.escape(families[i])}"' if families else ""
            cells = "".join(
                f'<td data-label="{html.escape(label)}"><div>{value}</div></td>'
                for label, value in zip(headers, row, strict=True)
            )
            body.append(f"<tr{attrs}>{cells}</tr>")
        identifier = f' id="{table_id}" tabindex="-1"' if table_id else ""
        return f'<table{identifier}><thead><tr>{heading}</tr></thead><tbody>' + "\n".join(body) + "</tbody></table>"

    def link(url, label):
        return f'<a href="{html.escape(url)}">{html.escape(label)}</a>'

    def section(url, title, number):
        return link(sec_anchor_url(url, number), f"{act_title(title)}, section {number}")

    def excerpt(text):
        return f'<span class="excerpt">{html.escape(format_extract(text))}</span>'

    def repeal_note(text):
        # The source supplies fragments, often cut off at "s." or "S.I.".
        return html.escape(re.sub(r"(?:, s| \(S)$", "…", text)) if text else "Marked as repealed"

    def detail(row):
        # Display the extracted note separately from the description of the check.
        text = row["detail"]
        if row["family"] == "wording":
            where = "where an amendment joins the text" if row["kind"] == "lrc_splice_repeated_word" else "in the text"
            words = re.search(r"'([^']+)'", text)
            if words:
                return f"“{html.escape(words[1])}” may repeat a word {where}."
        match = re.search(r" cites repealed .*?s\.([A-Za-z0-9]+)(?: \((.*)\))?\.$", text)
        if match:
            note = repeal_note(match[2])
            if row["family"] == "cross-act":
                return note
            return f"Cites repealed section {match[1]}." + (" " + note if match[2] else "")
        return html.escape(text)

    categories = {"cross-act": "Another Act", "reference": "Same Act", "wording": "Repeated word",
                  "numbering": "Numbering", "logic": "Logic"}
    bill_types = {"ordinary": "Ordinary", "moneyBill": "Money Bill", "amendmentBill": "Constitutional amendment"}
    rev_sorted = sorted(revised_corpus, key=lambda a: (-a["repealed_refs"], -a["sections"]))[:200]
    tables = {
        "faults_table": table(
            ["Act", "Section", "Category", "Finding and extract"],
            [(link(r["url"], act_title(r["title"])), html.escape(provision_label(r["provision"])),
              categories[r["family"]] + (" <small>Text search</small>" if r["certainty"] != "graph_verified" else ""),
              detail(r) + excerpt(r["quote"])) for r in verified_findings],
            table_id="faults-table", families=[r["family"] for r in verified_findings],
        ),
        "cross_table": table(
            ["Section in force", "Repealed section", "Repeal note and extract"],
            [(section(e["src_url"], e["src_title"], e["src_section"]),
              section(e["tgt_url"], e["tgt_title"], e["tgt_section"]),
              repeal_note(e.get("repeal_note")) + excerpt(e["quote"])) for e in cross_act["repealed_findings"]],
        ),
        "proof_table": table(
            ["Rule", "What the model shows", "Proof"],
            [(html.escape(ref), html.escape(desc),
              f'<details><summary>Lean name</summary><code>{html.escape(name)}</code></details>') for name, ref, desc in HANDWRITTEN_CORE_THEOREMS],
        ),
        "languages_table": table(
            ["Article", "Subject", "English and Irish texts", "What to look for"],
            [(html.escape(d["article"]), html.escape(d["title"]),
              f'“{html.escape(d["en_phrase"])}”<br><span lang="ga">“{html.escape(d["ga_phrase"])}”</span>',
              ("Texts agree. " if d["article_id"] in {"28", "34"} else "")
              + html.escape(d["impact"])) for d in bilingual_audit["known_divergences"]],
        ),
        "acts_table": table(
            ["Revised Act", "Sections", "Repealed", "Yet to start", "Both in force", "Candidates"],
            [(link(a["url"], act_title(a["title"])) + f' <small>No. {a["number"]} of {a["year"]}</small>',
              f'{a["sections"]:,}', a["repealed_sections"], a.get("uncommenced_sections", 0),
              f'{a["valid_refs"]:,}', a["repealed_refs"]) for a in rev_sorted],
        ),
        "amendments_table": table(
            ["Bill", "Section in force", "Use in Bill", "Extract"],
            [(link(r["bill_url"], r["bill_id"] + " " + r["bill_title"]),
              section(r["target_act_url"], r["target_act_title"], r["target_section"]),
              "Proposed amendment" if r["is_amendment_directive"] else "Citation",
              html.escape(format_extract(r["quote"]))) for r in amendment_lint["valid_details"]],
        ),
        "pdf_table": table(
            ["Bill", "Title", "Pages", "Sections", "Matched", "Unmatched"],
            [(link(b["url"], b["bill_id"]), html.escape(b["title"]), b["pages"], b["section_count"],
              b["valid_ref_count"], b["broken_ref_count"]) for b in pdf_bills_summary],
        ),
        "bills_table": table(
            ["Bill", "Title", "Introduced in", "Likely type", "Article 26 referral", "Correct House?"],
            [(html.escape(f'{b["bill_no"]}/{b["bill_year"]}'), html.escape(b["title"]), html.escape(b["origin_house"]),
              bill_types[b["kind"]], "Possible" if b["art26_eligible"] else "Excluded",
              "Yes" if b["origin_rule_ok"] else "Check") for b in bills_summary["bills"]],
        ),
    }
    counts = {**summary, **{k: by_family.get(k, 0) for k in categories}, **by_kind, "acts_shown": len(rev_sorted)}
    for kind in ("lrc_text_repeated_word", "lrc_splice_repeated_word"):
        counts.setdefault(kind, 0)
    values = {**tables, **{k: f"{v:,}" for k, v in counts.items() if isinstance(v, int)}}
    values["bill_status"] = bill_status(amendment_lint["repealed_targets"], amendment_lint["uncommenced_targets"])
    values.update(example_content(examples, cons_data["articles"]))
    values.update(coverage_content(summary, cons_data["articles"], examples["articles"], examples["tiers"]))
    values.update({f"gate_{k}": f"{v:,}" for k, v in summary["axiom_gate"].items()})
    values["constitution_json"] = constitution_map()
    # Keep the report portable. The OFL notices travel with the embedded Latin subsets.
    fonts = Path(__file__).with_name("fonts")
    for key, name in (("display", "newsreader-latin-wght-normal"), ("sans", "dm-sans-latin-wght-normal")):
        values[f"font_{key}"] = base64.b64encode((fonts / f"{name}.woff2").read_bytes()).decode("ascii")
    values["font_licences"] = "\n".join(p.read_text(encoding="utf-8") for p in sorted(fonts.glob("*-OFL.txt")))
    # Cache the filled-in values so tools/render_report.py can redraw the page without rerunning Lean.
    (DATA_DIR / "report_values.json").write_text(json.dumps(values), encoding="utf-8")
    render_report(values)
    print(
        f"[audit] wrote faults.csv ({len(verified_findings):,}), transitional_savings.csv ({len(all_savings)}), "
        f"resolved_by_reenactment.csv ({len(all_reenact)}), uncommenced_references.csv ({len(all_uncomm)}), "
        f"missing_section_candidates.csv ({len(candidates)}), unconverted_punt_text.csv ({len(unconverted_punt)}), summary.json, index.html"
    )


def render_report(values: dict[str, str]) -> None:
    template = Path(__file__).with_name("report.html").read_text(encoding="utf-8")
    html_doc = re.sub(r"{{([\w-]+)}}", lambda match: values[match[1]], template)
    (RESULTS_DIR / "index.html").write_text(html_doc, encoding="utf-8")


def main() -> None:
    acts_summary = json.loads((DATA_DIR / "generated_summary.json").read_text(encoding="utf-8"))
    revised_corpus = json.loads((DATA_DIR / "revised_corpus_summary.json").read_text(encoding="utf-8"))
    revised_thms = json.loads((DATA_DIR / "revised_corpus_theorems.json").read_text(encoding="utf-8"))
    cross_act = json.loads((DATA_DIR / "cross_act_summary.json").read_text(encoding="utf-8"))
    bilingual_audit = json.loads((DATA_DIR / "constitution" / "bilingual_audit.json").read_text(encoding="utf-8"))
    bills_summary = json.loads((DATA_DIR / "bills" / "lint_summary.json").read_text(encoding="utf-8"))
    pdf_bills_summary = json.loads((DATA_DIR / "bills" / "pdf_lint_summary.json").read_text(encoding="utf-8"))
    pdf_bill_thms = json.loads((DATA_DIR / "bills" / "pdf_lint_theorems.json").read_text(encoding="utf-8"))
    amendment_lint = json.loads((DATA_DIR / "bills" / "amendment_lint_summary.json").read_text(encoding="utf-8"))
    logic_findings = json.loads((DATA_DIR / "logic_findings.json").read_text(encoding="utf-8"))
    transitional_savings = json.loads((DATA_DIR / "transitional_savings.json").read_text(encoding="utf-8"))
    reenactments = json.loads((DATA_DIR / "resolved_by_reenactment.json").read_text(encoding="utf-8"))
    uncommenced_refs = json.loads((DATA_DIR / "uncommenced_targets.json").read_text(encoding="utf-8"))
    unconverted_punt = json.loads((DATA_DIR / "unconverted_punt.json").read_text(encoding="utf-8"))

    extra = list(pdf_bill_thms) + list(revised_thms)
    if bills_summary["failing_origination"] == 0:
        extra.append("IeLaw.Bills.LiveLint.all_live_bills_pass_origination")
    else:
        extra.append("IeLaw.Bills.LiveLint.live_bills_passing_origination_count")

    for a in acts_summary:
        m = a["module"]
        if a["sequential"]:
            extra.append(f"{m}.sequential_section_numbers")
        if a.get("has_valid_thm"):
            extra.append(f"{m}.valid_refs_checked")
        if a.get("has_flagged_thm"):
            extra.append(f"{m}.flagged_refs_all_fail")

    axiom_map = check_axioms(extra)
    export_results(
        axiom_map,
        acts_summary,
        revised_corpus,
        cross_act,
        bilingual_audit,
        bills_summary,
        pdf_bills_summary,
        amendment_lint,
        logic_findings,
        transitional_savings,
        reenactments,
        uncommenced_refs,
        unconverted_punt,
    )


if __name__ == "__main__":
    main()
