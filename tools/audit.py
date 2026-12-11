#!/usr/bin/env python3
"""Audit Lean axioms on all core + generated summary theorems and export honest,
non-overlapping results/ artifacts:
- results/faults.csv (flagged dangling repealed-ref candidates + LRC consolidated-text anomalies)
- results/transitional_savings.csv (explicit transitional saving clauses)
- results/resolved_by_reenactment.csv (LRC Editorial Notes resolving re-enactments via s. 26(2)(f))
- results/uncommenced_references.csv (live sections citing uncommenced provisions)
- results/missing_section_candidates.csv (unresolved missing-section candidates)
- results/unconverted_punt_text.csv (historical £ text — legally converted by EMU Act 1998 / Fines Act 2010)
- results/summary.json
- results/index.html
"""

from __future__ import annotations

import csv
import html
import json
import os
import subprocess
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
DATA_DIR = ROOT / "data"
RESULTS_DIR = ROOT / "results"

ALLOWED_AXIOMS = {"propext", "Classical.choice", "Quot.sound"}

# Strictly HAND-WRITTEN theorems (zero generated corpus/bill/graph theorems!)
HANDWRITTEN_CORE_THEOREMS: list[tuple[str, str, str]] = [
    ("IeLaw.ActDoc.refValidWitnessed_sound", "Kernel", "ActDoc soundness: proves BOTH source and target sections exist in-force with explicit subsection check."),
    ("IeLaw.CompactAct.refValid_sound", "Kernel", "CompactAct soundness: proves BOTH source and target sections exist with status = .inForce."),
    ("IeLaw.CompactAct.refTargetsRepealed_sound", "Kernel", "CompactAct soundness: proves source = .inForce and target = .repealed (distinct from .uncommenced) with no in-force counterpart."),
    ("IeLaw.Tax.IncomeTax2026.usc_13000_cliff_edge", "TCA 1997 / FA 2025", "2026 USC threshold: +€1 raise (€13,000 → €13,001) cuts net take-home pay by €78.84 (deliberate exemption design)."),
    ("IeLaw.Tax.IncomeTax2026.usc_dead_zone_every_cent_1300001_to_1308143", "TCA 1997 / FA 2025", "Universal proof: EVERY cent from €13,000.01 to €13,081.43 yields strictly less net pay than €13,000.00."),
    ("IeLaw.Tax.IncomeTax2026.usc_first_recovery_cent_is_1308144", "TCA 1997 / FA 2025", "Exact model recovery cent under per-band floor truncation: €13,081.44 (exact/half-up breakeven: €13,081.45)."),
    ("IeLaw.Tax.IncomeTax2026.prsi_352_cliff_edge_oct2026", "PRSI Class A (Oct 2026)", "At Oct 2026 4.35% rate, +€0.01/wk (€352.00 → €352.01) cuts weekly net pay by €3.30/wk (annualized run-rate −€171.60/yr)."),
    ("IeLaw.Tax.IncomeTax2026.prsi_dept_worked_example_377", "PRSI Class A (DSP)", "Exact match to Dept. of Social Protection worked example: €377/wk @ 4.35% yields €8.57 PRSI."),
    ("IeLaw.Tax.IncomeTax2026.prsi_352_cliff_edge_jan2026", "PRSI Class A (Jan 2026)", "At Jan–Sep 2026 4.20% rate, +€0.01/wk (€352.00 → €352.01) cuts weekly net pay by €2.77/wk."),
    ("IeLaw.Tax.IncomeTax2026.prsi_credit_first_exhausted_at_42398", "PRSI Class A", "Under half-up cent rounding, €12 PRSI credit is €0.01 at €423.97/wk and first reaches €0.00 at €423.98/wk."),
    ("IeLaw.Tax.IncomeTax2026.paye_net_is_globally_monotonic", "PAYE 2026", "PAYE income tax alone is globally monotonic (zero cliff-edges for all incomes)."),
    ("IeLaw.Statutes.WorkingTime1997.s19_no_cliff_for_steady_part_timer", "OWTA 1997 s.19", "Steady 52-week part-timer (~26.25h/wk) has ZERO cliff at 1,365h for any qualifying month count."),
    ("IeLaw.Statutes.WorkingTime1997.s19_method_b_beats_c_for_9_months", "OWTA 1997 s.19(1)(b)", "With 9 qualifying months (≥ 117h), method (b) grants 120h (beating 8% = 109h 11m), reducing the 1,365h jump to 40h."),
    ("IeLaw.Statutes.WorkingTime1997.s19_cliff_when_at_most_8_qualifying_months", "OWTA 1997 s.19", "Exact narrow condition for +50h 49m jump: 40h/wk part-year worker, no change of employment, ≤ 8 qualifying months."),
    ("IeLaw.Statutes.WorkingTime1997.s19_changed_employment_still_allows_method_b", "OWTA 1997 s.19(1)(b)", "Changing employment blocks method (a), but 12 qualifying months still grants 4 full weeks (160h) via method (b)."),
    ("IeLaw.Statutes.WorkingTime1997.s19_never_exceeds_four_working_weeks", "OWTA 1997 s.19", "Three-limb statutory annual leave under s.19(1)(a)–(c) never exceeds 4 of the employee's working weeks."),
    ("IeLaw.Statutes.WorkingTime1997.s11_daily_rest_caps_work_at_13h", "OWTA 1997 s.11", "11h daily rest caps the 24h non-rest window at 13h (780 min, before unpaid s.12 breaks)."),
    ("IeLaw.Statutes.WorkingTime1997.s13_weekly_rest_plus_daily_rest_is_35h", "OWTA 1997 ss.11,13", "Combined weekly + daily consecutive rest entitlement is 35 hours (2,100 minutes)."),
    ("IeLaw.Statutes.WorkingTime1997.s15_max_13h_days_connected_to_within48hAvg", "OWTA 1997 s.15(1)(a)", "Connected to within48hAvg: max 780-min days in 4 calendar months is 63 (120–121d) or 64 (122–123d)."),
    ("IeLaw.Statutes.WorkingTime1997.s12_end_of_day_break_does_not_count", "OWTA 1997 s.12(4)", "Mandatory statutory rest breaks can never be satisfied at the end of the working day."),
    ("IeLaw.Statutes.TenancyNotice.landlord_notice_strictly_exceeds_tenant", "RTA 2004 s.66 T1/T2", "For standard s.66 Tables 1 & 2 (non-default; excl. s.66(2B) student accommodation & ss.67–69), tenant notice < landlord notice."),
    ("IeLaw.Statutes.TenancyNotice.landlord_notice_monotone", "RTA 2004 s.66 T1", "Landlord non-default termination notice (90–224 days) is globally monotone in tenancy duration."),
    ("IeLaw.Statutes.TenancyNotice.tenant_notice_monotone", "RTA 2004 s.66 T2", "Tenant non-default termination notice (28–112 days) is globally monotone in tenancy duration."),
    ("IeLaw.Statutes.TenancyNotice.at_8_years_landlord_notice_is_double_tenant", "RTA 2004 s.66", "At 8+ years' duration, landlord notice (224d) is exactly double tenant notice (112d)."),
    ("IeLaw.Constitution.Registry.registry_matches_ingested_corpus_ids", "Arts. 1–50", "Registry's 52 article IDs match the ingested Corpus.articles IDs in exact order."),
    ("IeLaw.Constitution.Registry.registry_formalized_article_count", "Arts. 1–50", "Honest ledger count: 24 of 52 articles have active Lean rules/predicates (28 indexed as excerpts/hashes only)."),
    ("IeLaw.Constitution.Amendments.historical_progression_1937_to_current", "1937–2026", "Historical constitutional timeline flips across 2nd, 3rd, 19th, 21st, and 33rd (2013) Amendments."),
    ("IeLaw.Constitution.Amendments.seanad_abolition_impact_diff", "What-If 2013", "Rejected 2013 Seanad Abolition patch removes bicameral checks and shifts judicial removal to ⅔ Dáil."),
    ("IeLaw.Constitution.art12_4_1_texts_diverge_at_34", "Art. 12.4.1°", "Arguable literal English reading ('reached his thirty-fifth year') admits 34; Irish requires 35 completed years."),
    ("IeLaw.Constitution.art12_4_1_primacy_excludes_34", "Art. 25.5.4°", "Under Irish-text primacy, a 34-year-old is ineligible for President."),
    ("IeLaw.Constitution.president_two_term_cap", "Art. 12.3.2°", "No person who has served two presidential terms is eligible for a third."),
    ("IeLaw.Constitution.sole_candidate_no_ballot", "Art. 12.4.5°", "A sole validly nominated presidential candidate is elected without ballot."),
    ("IeLaw.Constitution.simple_majority_cannot_impeach_president", "Art. 12.10", "Neither simple majorities nor an empty 0-member House can impeach the President (⅔ required)."),
    ("IeLaw.Constitution.four_judges_cannot_establish_incapacity", "Art. 12.3.1°", "Permanent presidential incapacity requires a Supreme Court bench of ≥ 5 judges."),
    ("IeLaw.Constitution.prstv_unique_quota_winner", "Art. 12.2.3°", "PR-STV Droop quota uniqueness: at most one presidential candidate reaches quota."),
    ("IeLaw.Constitution.casting_vote_decides_tie", "Art. 15.11", "Chairperson's casting vote decides tied votes in either House of the Oireachtas."),
    ("IeLaw.Constitution.dail_34_174_seats_valid_for_census_2022", "Art. 16.2.2°", "34th Dáil's 174 seats satisfies the 1-per-20k..30k ratio for Census 2022."),
    ("IeLaw.Constitution.dail_171_seats_unconstitutional_for_census_2022", "Art. 16.2.2°", "171 Dáil seats would be unconstitutional for Ireland's 5,149,139 population."),
    ("IeLaw.Constitution.census_2022_dail_size_bounds", "Art. 16.2.2°", "For Census 2022 population, every valid Dáil size lies strictly in [172, 257]."),
    ("IeLaw.Constitution.total_seats_at_least_three_per_constituency", "Art. 16.2.6°", "Total Dáil seats is always at least 3× the number of constituencies."),
    ("IeLaw.Constitution.dail_reconstitution_bound", "Arts. 16.3–4", "Dissolution to new Dáil assembly is bounded above by 60 days."),
    ("IeLaw.Constitution.seanad_constitutional_total_is_60", "Art. 18.1", "Seanad Éireann consists of exactly 60 members (11 nominated + 6 univ + 43 panel)."),
    ("IeLaw.Constitution.amendment_tie_fails", "Art. 47.1", "A tied referendum rejects a Constitutional Amendment proposal."),
    ("IeLaw.Constitution.ordinary_tie_approves", "Art. 47.2.2°", "A tied referendum approves an ordinary Bill referred under Art. 27."),
    ("IeLaw.Constitution.low_turnout_cannot_veto", "Art. 47.2.1°", "If total turnout < 33⅓% of register, an ordinary Bill cannot be vetoed."),
    ("IeLaw.Constitution.majority_no_can_still_approve_ordinary_bill", "Art. 47.2", "A majority No vote still legally approves an ordinary Bill if No < ⅓ register."),
    ("IeLaw.Constitution.moneyBill_cannot_be_referred_art26", "Art. 26", "Certified Money Bills can never be referred to the Supreme Court under Art. 26."),
    ("IeLaw.Constitution.no_fourth_escape_hatch_from_art26", "Art. 26", "Every Bill excluded from Art. 26 is strictly Money, Amendment, or Art. 24 Urgent."),
    ("IeLaw.Constitution.art26_blocks_signing_while_pending", "Art. 26.1.3°", "President cannot sign a Bill while an Art. 26 reference is pending."),
    ("IeLaw.Constitution.art26_repugnant_never_enacted", "Art. 26.3.1°", "A Bill pronounced repugnant on an Art. 26 reference can never be enacted."),
    ("IeLaw.Constitution.art26_upheld_confers_permanent_art34_3_3_immunity", "Art. 34.3.3°", "An Art. 26-upheld Act is permanently immune from court validity challenge."),
    ("IeLaw.Constitution.enacted_amendment_not_questionable_by_courts", "Riordan / Finn", "A validly enacted Constitutional Amendment cannot be invalidated on substantive constitutional grounds."),
    ("IeLaw.Constitution.ordinary_signing_window_5_to_7", "Art. 25.2.1°", "Ordinary Bills without earlier Seanad consent must be signed on days 5–7."),
    ("IeLaw.Constitution.art24_cannot_expire_before_90", "Art. 24.3°", "An urgent Art. 24 Act cannot expire before day 90."),
    ("IeLaw.Constitution.art24_cannot_extend_from_day_90", "Art. 24.3°", "An urgent Art. 24 Act cannot be extended on or after day 90."),
    ("IeLaw.Constitution.art24_extension_cannot_predate_enactment", "Art. 24.3°", "An urgent Art. 24 extension cannot be dated earlier than the Bill's signing day."),
    ("IeLaw.Constitution.art27_vetoed_is_terminal", "Arts. 27 & 47.2°", "Once vetoed by referendum under Art. 27/47.2°, a Bill can never be enacted."),
    ("IeLaw.Constitution.reachable_ordinary_bill_enacted", "Arts. 20 & 25", "Reachability witness: ordinary Bill from Dáil introduction to enactment."),
    ("IeLaw.Constitution.reachable_urgent_art24_extended", "Arts. 24 & 25.3°", "Reachability witness: Art. 24 urgent Bill signed same-day (Art. 25.3°) and extended."),
    ("IeLaw.Constitution.reachable_art26_upheld_and_immune", "Arts. 26 & 34.3.3°", "End-to-end witness: ordinary Bill cleared by Supreme Court → permanent Art. 34.3.3° immunity."),
    ("IeLaw.Constitution.reachable_art27_vetoed_by_referendum", "Arts. 23, 27, 47.2°", "End-to-end witness: Art. 23 deemed passage → Art. 27 petition (60-seat Seanad) → Art. 47.2° veto."),
    ("IeLaw.Constitution.reachable_amendment_bill_enacted", "Arts. 46.5° & 47.1°", "End-to-end witness: Amendment Bill passed → Referendum → Presidential signature (Art. 46.5° order)."),
    ("IeLaw.Constitution.amendment_requires_dail_and_majority", "Arts. 46–47", "Constitutional Amendment referendum step requires Dáil initiation and majority Yes."),
    ("IeLaw.Constitution.art14_commission_survives_single_vacancy", "Art. 14.3°", "Presidential Commission can act even if any single member is absent."),
    ("IeLaw.Constitution.art45_never_cognisable", "Art. 45", "Directive Principles of Social Policy are never cognisable by any court."),
    ("IeLaw.Constitution.moneyBill_certificate_may_diverge_from_substance", "Art. 22.2.1°", "Money Bill certification is formally separated from substantive content."),
    ("IeLaw.Constitution.art26_27_timeline_collision_exists", "Arts. 26 & 27", "Arithmetic note: Art. 26's 60-day window exceeds Art. 27.6°'s 11-day limit (Art. 27.4.2° tolls the 10-day decision)."),
    ("IeLaw.Constitution.resolutions_alone_without_conflict_cannot_activate_shield", "Art. 28.3.3°", "Two-House resolutions alone with no active or prior war/rebellion/armed conflict cannot activate the emergency shield."),
    ("IeLaw.Constitution.non_participant_emergency_requires_both_houses", "Art. 28.3.3°", "Non-participant war emergency requires public-safety recital, actual conflict, AND BOTH Houses' resolutions."),
    ("IeLaw.Constitution.death_penalty_ban_survives_emergency_current", "Arts. 15.5.2° & 28.3.3°", "Post-2001 death-penalty ban survives even an active Art. 28.3.3° emergency."),
    ("IeLaw.Constitution.death_penalty_not_carved_out_in_1937", "1937 Version", "Counterexample: before the 21st Amendment, death penalty lacked the carve-out."),
    ("IeLaw.Constitution.retroactive_offence_ban_does_not_survive_emergency", "Arts. 15.5.1° & 28.3.3°", "Prohibition on retroactive offences does NOT survive an Art. 28.3.3° emergency."),
    ("IeLaw.Constitution.second_amendment_changed_art34_3_3_immunity", "1937 vs 1941", "Version counterexample: 2nd Amendment (1941) altered Art. 34.3.3° immunity."),
    ("IeLaw.Constitution.valid_cabinet_has_at_least_five_tds", "Arts. 28.1 & 28.7", "Every valid Irish Cabinet must include at least 5 Dáil members (TDs)."),
    ("IeLaw.Constitution.executive_continuity_safety", "Art. 28.11", "Structural invariant: GovernmentState always designates an active executive."),
    ("IeLaw.Constitution.caretaker_unbounded_non_liveness", "Art. 28.10–11", "Non-liveness: lawful caretaker traces can continue indefinitely without a new Taoiseach."),
    ("IeLaw.Constitution.treaty_not_domestic_law_without_oireachtas", "Art. 29.6", "Dualism: treaty ratification never makes domestic law without Oireachtas enactment."),
    ("IeLaw.Constitution.eu_necessitated_measure_survives_domestic_review", "Art. 29.4.6°", "Measures necessitated by EU membership survive domestic constitutional challenge."),
    ("IeLaw.Constitution.lower_courts_disabled_from_validity_review", "Art. 34.3.2°", "District and Circuit Courts are disabled from deciding constitutional validity."),
    ("IeLaw.Constitution.single_house_cannot_remove_judge", "Art. 35.4", "Judicial removal requires stated misbehaviour/incapacity AND resolutions of BOTH Houses."),
    ("IeLaw.Constitution.rights_catalogue_is_open", "Art. 40.3.1°", "Open-world schema: unenumerated personal rights catalogue can always be extended."),
    ("IeLaw.Constitution.inconsistent_pre1937_law_does_not_continue", "Art. 50.1", "Pre-1937 laws inconsistent with the Constitution do not continue in force."),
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


def check_axioms(extra_theorems: list[str]) -> dict[str, list[str]]:
    all_thms = [t[0] for t in HANDWRITTEN_CORE_THEOREMS] + GENERATED_SUMMARY_THEOREMS + extra_theorems
    snippet_lines = ["import IeLaw"] + [f"#print axioms {t}" for t in all_thms]
    env = os.environ.copy()
    env["PATH"] = f"{Path.home() / '.elan' / 'bin'}:{env.get('PATH', '')}"

    proc = subprocess.run(
        ["lake", "env", "lean", "--stdin"],
        input="\n".join(snippet_lines),
        text=True,
        capture_output=True,
        cwd=ROOT,
        env=env,
        check=True,
    )

    axiom_map: dict[str, list[str]] = {}
    for line in proc.stdout.splitlines():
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

    summary = {
        "handwritten_core_theorems": len(HANDWRITTEN_CORE_THEOREMS),
        "summary_theorems_checked_by_audit": len(axiom_map),
        "constitution_articles_indexed": cons_data["article_count"],
        "constitution_articles_formalized_in_lean": 24,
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
    }
    (RESULTS_DIR / "summary.json").write_text(json.dumps(summary, indent=2), encoding="utf-8")

    thm_rows = "\n".join(
        f"<tr><td><code>{html.escape(name.split('.')[-1])}</code></td><td>{html.escape(ref)}</td>"
        f"<td>{html.escape(desc)}</td><td><span class='pill ok'>standard axioms</span></td></tr>"
        for name, ref, desc in HANDWRITTEN_CORE_THEOREMS
    )

    cross_rows = "\n".join(
        f"<tr><td><a href='{html.escape(sec_anchor_url(e['src_url'], e['src_section']))}' target='_blank'>{html.escape(e['src_title'])}</a> <code>s.{html.escape(e['src_section'])}</code></td>"
        f"<td><a href='{html.escape(sec_anchor_url(e['tgt_url'], e['tgt_section']))}' target='_blank'>{html.escape(e['tgt_title'])}</a> <code>s.{html.escape(e['tgt_section'])}</code></td>"
        f"<td><span class='pill ok'>graph verified</span></td>"
        f"<td>{html.escape(e.get('repeal_note') or 'Repealed in consolidated target Act')}<br><small class='muted'>{html.escape(e['quote'])}</small></td></tr>"
        for e in cross_act.get("repealed_findings", [])
    )

    amend_rows = "\n".join(
        f"<tr><td><a href='{html.escape(r['bill_url'])}' target='_blank'><code>{html.escape(r['bill_id'])}</code></a> {html.escape(r['bill_title'][:42])}</td>"
        f"<td><a href='{html.escape(sec_anchor_url(r['target_act_url'], r['target_section']))}' target='_blank'>{html.escape(r['target_act_title'])}</a> <code>s.{html.escape(r['target_section'])}</code></td>"
        f"<td><span class='pill ok'>{'amendment' if r['is_amendment_directive'] else 'citation'} · inForce</span></td>"
        f"<td><small class='muted'>{html.escape(r['quote'])}</small></td></tr>"
        for r in amendment_lint.get("valid_details", [])
    )

    rev_sorted = sorted(revised_corpus, key=lambda a: (-a["repealed_refs"], -a["sections"]))
    rev_rows = "\n".join(
        f"<tr><td><a href='{html.escape(a['url'])}' target='_blank'>{html.escape(a['title'])}</a> <small class='muted'>({a['year']}/{a['number']})</small></td>"
        f"<td>{a['sections']:,}</td><td>{a['repealed_sections']} <small class='muted'>({a.get('uncommenced_sections', 0)} uncomm.)</small></td>"
        f"<td><strong>{a['valid_refs']:,}</strong></td>"
        f"<td><span class='pill {'warn' if a['repealed_refs'] else 'ok'}'>{a['repealed_refs']} flagged</span></td></tr>"
        for a in rev_sorted[:200]
    )

    pdf_bill_rows = "\n".join(
        f"<tr><td><a href='{html.escape(b['url'])}' target='_blank'><code>{html.escape(b['bill_id'])}</code></a></td>"
        f"<td>{html.escape(b['title'])}</td><td>{b['pages']} pp</td><td>{b['section_count']}</td>"
        f"<td><strong>{b['valid_ref_count']}</strong> unique</td>"
        f"<td><span class='pill {'warn' if b['broken_ref_count'] else 'ok'}'>{b['broken_ref_count']}</span></td></tr>"
        for b in pdf_bills_summary
    )

    bill_rows = "\n".join(
        f"<tr><td><code>{html.escape(b['bill_no'])}/{html.escape(b['bill_year'])}</code></td>"
        f"<td>{html.escape(b['title'])}</td><td>{html.escape(b['origin_house'])}</td>"
        f"<td><code>{html.escape(b['kind'])}</code></td>"
        f"<td>{'Eligible' if b['art26_eligible'] else 'Excluded'}</td>"
        f"<td><span class='pill ok'>{'PASS' if b['origin_rule_ok'] else 'FLAG'}</span></td></tr>"
        for b in bills_summary["bills"]
    )

    fault_rows = "\n".join(
        f"<tr data-family='{html.escape(r['family'])}'>"
        f"<td><a href='{html.escape(r.get('url', '#'))}' target='_blank'>{html.escape(r['title'])}</a></td>"
        f"<td><code>{html.escape(r['provision'])}</code></td>"
        f"<td><code>{html.escape(r['family'])}</code></td>"
        f"<td><span class='pill {'ok' if r['certainty'] == 'graph_verified' else 'warn'}'>{html.escape(r['certainty'].replace('_', ' '))}</span></td>"
        f"<td>{html.escape(r['detail'])}<br><small class='muted'>{html.escape(r['quote'])}</small></td></tr>"
        for r in verified_findings
    )

    bilingual_rows = "\n".join(
        f"<tr><td><code>Art. {html.escape(d['article'])}</code></td><td><strong>{html.escape(d['title'])}</strong></td>"
        f"<td><small>EN: “{html.escape(d['en_phrase'])}”<br>GA: “{html.escape(d['ga_phrase'])}”</small></td>"
        f"<td>{html.escape(d['impact'])}</td></tr>"
        for d in bilingual_audit["known_divergences"]
    )

    html_doc = f"""<!doctype html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>lean-irish-law — Irish Law Verified in Lean 4</title>
  <style>
    :root {{ --ink: #111827; --muted: #52525b; --bg: #fafaf9; --card: #ffffff; --border: #e4e4e7; --accent: #14532d; --accent-bg: #dcfce7; --warn: #9a3412; --warn-bg: #ffedd5; }}
    * {{ box-sizing: border-box; }}
    body {{ font-family: ui-sans-serif, -apple-system, BlinkMacSystemFont, "Segoe UI", sans-serif; max-width: 1120px; margin: 0 auto; padding: 2.5rem 1.25rem 4rem; line-height: 1.55; color: var(--ink); background: var(--bg); }}
    h1 {{ font-family: Georgia, "Times New Roman", serif; font-size: 2.25rem; font-weight: 700; margin: 0 0 0.4rem; letter-spacing: -0.02em; }}
    h2 {{ font-family: Georgia, "Times New Roman", serif; font-size: 1.35rem; margin: 2.25rem 0 0.75rem; border-bottom: 1px solid var(--border); padding-bottom: 0.35rem; }}
    h3 {{ font-size: 1rem; margin: 0 0 0.4rem; }}
    .lead {{ font-size: 1.05rem; color: var(--muted); max-width: 78ch; margin: 0 0 1.25rem; }}
    a {{ color: var(--accent); text-decoration: none; }}
    a:hover {{ text-decoration: underline; }}
    .disclaimer {{ border: 1px solid var(--border); border-left: 3px solid var(--accent); background: var(--card); padding: 0.75rem 1rem; font-size: 0.86rem; color: var(--muted); border-radius: 6px; margin-bottom: 1.5rem; }}
    .stats {{ display: grid; grid-template-columns: repeat(auto-fit, minmax(160px, 1fr)); gap: 0.75rem; margin-bottom: 2rem; }}
    .stat {{ background: var(--card); border: 1px solid var(--border); border-radius: 8px; padding: 0.9rem 1rem; }}
    .stat .n {{ font-size: 1.7rem; font-weight: 800; color: var(--accent); letter-spacing: -0.03em; font-variant-numeric: tabular-nums; }}
    .stat .k {{ font-size: 0.79rem; color: var(--muted); margin-top: 0.15rem; }}
    .widgets {{ display: grid; grid-template-columns: repeat(auto-fit, minmax(320px, 1fr)); gap: 1rem; margin: 1rem 0 2rem; }}
    .widget {{ background: var(--card); border: 1px solid var(--border); border-radius: 10px; padding: 1.15rem 1.2rem; }}
    .widget .tag {{ font-size: 0.74rem; text-transform: uppercase; letter-spacing: 0.06em; color: var(--muted); font-weight: 700; margin-bottom: 0.3rem; }}
    .widget p {{ font-size: 0.88rem; color: var(--muted); margin: 0.3rem 0 0.75rem; }}
    .ctrl {{ display: flex; gap: 0.5rem; align-items: center; flex-wrap: wrap; margin: 0.5rem 0; font-size: 0.86rem; }}
    .toggle-btn {{ padding: 0.35rem 0.75rem; border: 1px solid var(--border); background: #f4f4f5; border-radius: 6px; cursor: pointer; font-weight: 600; font-size: 0.82rem; }}
    .toggle-btn.active {{ background: var(--accent); color: #fff; border-color: var(--accent); }}
    .out {{ margin-top: 0.65rem; padding: 0.65rem 0.8rem; background: #f8fafc; border: 1px solid var(--border); border-radius: 6px; font-size: 0.85rem; font-variant-numeric: tabular-nums; }}
    .out.bad {{ background: #fff7ed; border-color: #fdba74; color: #7c2d12; }}
    .out.good {{ background: #f0fdf4; border-color: #86efac; color: #14532d; }}
    .tabs {{ display: flex; gap: 0.45rem; flex-wrap: wrap; margin: 1.5rem 0 0.75rem; }}
    .tab {{ padding: 0.5rem 0.9rem; border: 1px solid var(--border); border-radius: 7px; background: var(--card); cursor: pointer; font-weight: 600; font-size: 0.86rem; }}
    .tab.active {{ background: var(--ink); color: #fff; border-color: var(--ink); }}
    .panel {{ display: none; }}
    .panel.active {{ display: block; }}
    table {{ width: 100%; border-collapse: collapse; font-size: 0.85rem; background: var(--card); border: 1px solid var(--border); margin-top: 0.65rem; }}
    th, td {{ border-bottom: 1px solid var(--border); padding: 0.52rem 0.65rem; text-align: left; vertical-align: top; }}
    th {{ background: #f4f4f5; font-weight: 600; font-size: 0.8rem; text-transform: uppercase; letter-spacing: 0.03em; color: #3f3f46; }}
    .pill {{ display: inline-block; padding: 0.12rem 0.48rem; border-radius: 999px; font-size: 0.73rem; font-weight: 700; white-space: nowrap; }}
    .pill.ok {{ background: var(--accent-bg); color: var(--accent); }}
    .pill.warn {{ background: var(--warn-bg); color: var(--warn); }}
    .muted {{ color: var(--muted); }}
    code {{ background: #f4f4f5; padding: 0.1rem 0.3rem; border-radius: 4px; font-size: 0.83em; }}
    input[type="range"] {{ width: 100%; accent-color: var(--accent); }}
    input[type="search"], select {{ padding: 0.4rem 0.65rem; border: 1px solid var(--border); border-radius: 6px; font-size: 0.86rem; background: var(--card); }}
  </style>
</head>
<body>
  <h1>Irish Law in Lean 4</h1>
  <p class="lead">
    Machine-checked formalization of <strong>Bunreacht na hÉireann</strong> (24 articles with active Lean rules/predicates; 52 indexed in bilingual excerpts),
    <strong>2026 Irish Income Tax / USC / PRSI</strong>, <strong>OWTA 1997 (3-limb s. 19) &amp; RTA 2004 s. 66</strong>,
    and extracted-table graph consistency over all <strong>{summary['revised_acts_ingested']} consolidated LRC Revised Acts</strong> ({summary['revised_body_sections_verified']:,} body sections)
    plus a snapshot of <strong>2026 Oireachtas Bills</strong> — using Lean's standard axioms only.
  </p>
  <div class="disclaimer">
    <strong>Methodology, Proven-vs-Extracted Boundary &amp; Legal Caveat:</strong> Research and software-engineering formalization — not legal advice.
    Every theorem and definition across all compiled <code>IeLaw.*</code> modules passes a module-indexed Lean 4 axiom gate (<code>tools/ci_check_all_axioms.lean</code>: 0 custom axioms, 0 <code>sorryAx</code>; standard axioms <code>propext</code>, <code>Classical.choice</code>, <code>Quot.sound</code> only).
    <strong>What Lean checks vs. extracts:</strong> Lean's kernel proves mathematical properties over our hand-written statutory models and verifies internal consistency of extracted 3-state (<code>inForce</code> / <code>repealed</code> / <code>uncommenced</code>) tables built deterministically from official HTML/XML/PDF texts.
    <strong>Exclusions kept separate from <code>faults.csv</code>:</strong>
    {summary['transitional_savings_excluded']} explicit transitional savings (<code>transitional_savings.csv</code>),
    {summary['resolved_by_lrc_enote_excluded']} LRC Editorial Notes resolving re-enactments via Interpretation Act 2005 s. 26(2)(f) (<code>resolved_by_reenactment.csv</code>),
    {summary['uncommenced_target_refs_excluded']} references to uncommenced sections (<code>uncommenced_references.csv</code>),
    {summary['unverified_missing_candidates_separate']} missing-section candidates (<code>missing_section_candidates.csv</code>), and
    {summary['historical_punt_text_separate']} historical pre-euro £ text rows legally converted by EMU Act 1998 / Fines Act 2010 (<code>unconverted_punt_text.csv</code>).
  </div>

  <div class="stats">
    <div class="stat"><div class="n">{summary['handwritten_core_theorems']}</div><div class="k">Hand-Written Core Theorems</div></div>
    <div class="stat"><div class="n">{summary['valid_two_endpoint_refs_non_overlapping']:,}</div><div class="k">Valid Refs (Both Endpoints)</div></div>
    <div class="stat"><div class="n">{summary['revised_acts_with_ref_theorems']} / {summary['revised_acts_ingested']}</div><div class="k">Revised Acts w/ Ref Proofs</div></div>
    <div class="stat"><div class="n">{summary['flagged_two_endpoint_repealed_candidates']:,}</div><div class="k">Flagged Repealed Candidates</div></div>
    <div class="stat"><div class="n">{summary['revised_uncommenced_sections']}</div><div class="k">Uncommenced Sections Tracked</div></div>
    <div class="stat"><div class="n">{summary['live_bill_in_corpus_targets_target_only']}</div><div class="k">2026 Bill In-Corpus Targets</div></div>
  </div>

  <h2>Interactive Policy &amp; Constitutional Explorers (Client-Side JS Mirrors of Lean Formulas)</h2>
  <div class="widgets">
    <div class="widget">
      <div class="tag">Bunreacht · Art. 12.4.1° &amp; Art. 25.5.4°</div>
      <h3>Bilingual Presidential Age Reading</h3>
      <p>An arguable literal English reading (<em>"reached his thirty-fifth year"</em>) admits age 34, while Irish (<em>"cúig bliana tríochad slán"</em>) requires 35 completed years and prevails.</p>
      <div class="ctrl">
        <span>Age:</span>
        <button class="toggle-btn active" id="age34" onclick="setAge(34)">34</button>
        <button class="toggle-btn" id="age35" onclick="setAge(35)">35</button>
        <span style="margin-left:0.5rem;">Text:</span>
        <button class="toggle-btn" id="langEn" onclick="setLang('en')">Literal EN</button>
        <button class="toggle-btn active" id="langGa" onclick="setLang('ga')">Irish (Prevails)</button>
      </div>
      <div id="ageOut" class="out bad"></div>
    </div>

    <div class="widget">
      <div class="tag">TCA 1997 · 2026 USC Exemption Threshold (Policy Design)</div>
      <h3>€13,000.01 → €13,081.43 USC Dead Zone</h3>
      <p>Deliberate statutory exemption threshold: every cent from €13,000.01 to €13,081.43 yields strictly less net pay than €13,000.00 (<code>usc_dead_zone_every_cent_1300001_to_1308143</code>).</p>
      <div class="ctrl">
        <label for="grossSlider">Annual Gross: <strong id="grossVal">€13,001</strong></label>
        <input id="grossSlider" type="range" min="12950" max="13120" value="13001" oninput="updateTax()">
      </div>
      <div id="taxOut" class="out bad"></div>
    </div>

    <div class="widget">
      <div class="tag">Bunreacht · Art. 47.1 vs Art. 47.2</div>
      <h3>Majority "No" Can Still Approve a Bill</h3>
      <p>An ordinary Art. 27 referendum only vetoes a Bill if <code>No &gt; Yes</code> <strong>and</strong> <code>No ≥ ⅓ register</code> (<code>low_turnout_cannot_veto</code>).</p>
      <div class="ctrl">
        <label>No votes (of 3M register, 100k Yes): <strong id="noVal">900,000</strong></label>
        <input id="noSlider" type="range" min="200000" max="1200000" step="25000" value="900000" oninput="updateRef()">
      </div>
      <div id="refOut" class="out bad"></div>
    </div>

    <div class="widget">
      <div class="tag">OWTA 1997 s.19(1)(a)–(c) · Complete 3-Limb Leave Formula</div>
      <h3>How Method (b) Qualifying Months Change the 1,365h Jump</h3>
      <p>Steady 26.25h/wk part-timers have <strong>zero cliff</strong>; for 40h/wk part-year workers, method (b) (⅓ wk × months ≥ 117h) narrows the jump at 9–11 months.</p>
      <div class="ctrl">
        <span>Week:</span>
        <button class="toggle-btn active" id="wk40" onclick="setWk(40)">40h (part-year)</button>
        <button class="toggle-btn" id="wk26" onclick="setWk(26.25)">26.25h (steady)</button>
      </div>
      <div class="ctrl">
        <label for="hrsSlider">Annual hours: <strong id="hrsVal">1,364h</strong></label>
        <input id="hrsSlider" type="range" min="1300" max="1420" value="1364" oninput="updateWork()">
      </div>
      <div class="ctrl">
        <label for="moSlider">Qualifying months (≥117h): <strong id="moVal">9</strong></label>
        <input id="moSlider" type="range" min="0" max="12" value="9" oninput="updateWork()">
      </div>
      <div id="workOut" class="out good"></div>
    </div>
  </div>

  <div class="tabs">
    <button class="tab active" onclick="showTab('faults', this)">Flagged Candidates ({summary['flagged_candidates_total']:,})</button>
    <button class="tab" onclick="showTab('crossact', this)">Cross-Act Candidates ({summary['cross_act_flagged_repealed_edges_both_endpoints']})</button>
    <button class="tab" onclick="showTab('constitution', this)">Hand-Written Theorems ({len(HANDWRITTEN_CORE_THEOREMS)})</button>
    <button class="tab" onclick="showTab('bilingual', this)">Bilingual Audit (3 Verbatim)</button>
    <button class="tab" onclick="showTab('revised', this)">Revised Acts (Top 200 of {summary['revised_acts_ingested']})</button>
    <button class="tab" onclick="showTab('bills', this)">2026 Bill Snapshot ({len(pdf_bills_summary)} PDFs)</button>
  </div>

  <div id="faults" class="panel active">
    <div class="ctrl">
      <label for="fam">Category:</label>
      <select id="fam" onchange="filterFaults()">
        <option value="all">All flagged ({summary['flagged_candidates_total']:,})</option>
        <option value="cross-act">cross-act repealed ({by_family.get('cross-act', 0)})</option>
        <option value="reference">intra-act repealed ({by_family.get('reference', 0)})</option>
        <option value="wording">LRC consolidated text anomalies ({by_family.get('wording', 0)})</option>
      </select>
      <input id="q" type="search" placeholder="Search Act, section, or quote..." oninput="filterFaults()" style="min-width:260px;">
      <small class="muted" id="visibleCount">Showing all {summary['flagged_candidates_total']:,} rows (exact match with <code>results/faults.csv</code>).</small>
    </div>
    <table id="faults-table">
      <thead><tr><th>Law</th><th>Provision</th><th>Category</th><th>Basis</th><th>Detail &amp; Excerpt</th></tr></thead>
      <tbody>{fault_rows}</tbody>
    </table>
  </div>

  <div id="crossact" class="panel">
    <p class="muted">Verified in <code>IeLaw.CrossAct.Graph</code> (both source <code>.inForce</code> and target status checked in Lean): <strong>{summary['cross_act_valid_edges_both_endpoints']:,}</strong> valid cross-Act citations and <strong>{summary['cross_act_flagged_repealed_edges_both_endpoints']}</strong> non-saving live sections citing a repealed section in another Act ({cross_act.get('saving_cross_act_edges', 0)} transitional savings, {cross_act.get('reenactment_resolved_cross_act_edges', 0)} LRC-resolved re-enactments, and {cross_act.get('uncommenced_cross_act_edges', 0)} uncommenced targets excluded).</p>
    <table>
      <thead><tr><th>Citing Live Section</th><th>Repealed Target Section</th><th>Basis</th><th>Repealing Act &amp; Quote</th></tr></thead>
      <tbody>{cross_rows}</tbody>
    </table>
  </div>

  <div id="constitution" class="panel">
    <table>
      <thead><tr><th>Hand-Written Lean Theorem</th><th>Provision</th><th>Verified Property</th><th>Axioms</th></tr></thead>
      <tbody>{thm_rows}</tbody>
    </table>
  </div>

  <div id="bilingual" class="panel">
    <p class="muted">Python audit over cached <code>bunreacht.json</code>: all <strong>{bilingual_audit['total_articles']}</strong> Bunreacht articles ingested in English and Irish; <strong>{bilingual_audit['exact_degree_parity_count']}/{bilingual_audit['total_articles']}</strong> match °-clause count parity. Every English and Irish phrase below is asserted verbatim against the official cached text.</p>
    <table>
      <thead><tr><th>Article</th><th>Divergence</th><th>Verbatim English vs Irish Text</th><th>Constitutional Impact</th></tr></thead>
      <tbody>{bilingual_rows}</tbody>
    </table>
  </div>

  <div id="revised" class="panel">
    <p class="muted">Showing top 200 of {summary['revised_acts_ingested']} consolidated Revised Acts ({summary['revised_acts_with_ref_theorems']} have non-empty reference theorems in <code>IeLaw/RevisedCorpus/Shard00..19.lean</code>).</p>
    <table>
      <thead><tr><th>Consolidated LRC Revised Act</th><th>Body Sections</th><th>Repealed (Uncomm.)</th><th>Unique Valid Refs</th><th>Flagged Repealed</th></tr></thead>
      <tbody>{rev_rows}</tbody>
    </table>
  </div>

  <div id="bills" class="panel">
    <h3>2026 Bill Snapshot → Consolidated Revised Act Target Check (<code>IeLaw/Bills/AmendmentLint.lean</code>, target-side check)</h3>
    <p class="muted">Across 10 cached 2026 Bill PDFs: <strong>{amendment_lint['valid_targets']}</strong> in-corpus targets verified <code>.inForce</code> ({amendment_lint['valid_amendment_directives']} amendment directives + {amendment_lint['valid_plain_citations']} citations, <strong>{amendment_lint['repealed_targets']}</strong> repealed, <strong>{amendment_lint.get('uncommenced_targets', 0)}</strong> uncommenced). An additional <strong>{amendment_lint['out_of_corpus_targets']}</strong> references point to Acts outside the 587 LRC Revised Acts.</p>
    <table>
      <thead><tr><th>2026 Bill</th><th>Consolidated Target Act &amp; Section</th><th>Kind &amp; Status</th><th>Bill Excerpt</th></tr></thead>
      <tbody>{amend_rows}</tbody>
    </table>
    <h3>2026 Bill PDF Internal Cross-Reference Proofs (<code>IeLaw/Bills/PdfLint.lean</code>, both endpoints)</h3>
    <table>
      <thead><tr><th>Bill</th><th>Title</th><th>Pages</th><th>Sections</th><th>Unique Valid Refs</th><th>Broken Refs</th></tr></thead>
      <tbody>{pdf_bill_rows}</tbody>
    </table>
    <h3>2026 Oireachtas Constitutional Origination Check (first 25 current Bills; title-keyword heuristic for Money Bills)</h3>
    <table>
      <thead><tr><th>Bill</th><th>Short Title</th><th>Origin House</th><th>Heuristic Class</th><th>Art. 26</th><th>Origination</th></tr></thead>
      <tbody>{bill_rows}</tbody>
    </table>
  </div>

  <script>
    let curAge = 34, curLang = 'ga', curWk = 40;
    function setAge(a) {{
      curAge = a;
      document.getElementById('age34').classList.toggle('active', a === 34);
      document.getElementById('age35').classList.toggle('active', a === 35);
      renderAge();
    }}
    function setLang(l) {{
      curLang = l;
      document.getElementById('langEn').classList.toggle('active', l === 'en');
      document.getElementById('langGa').classList.toggle('active', l === 'ga');
      renderAge();
    }}
    function renderAge() {{
      const el = document.getElementById('ageOut');
      const eligible = curLang === 'en' ? (curAge >= 34) : (curAge >= 35);
      el.className = 'out ' + (curAge === 34 && curLang === 'en' ? 'bad' : 'good');
      el.innerHTML = curAge === 34 && curLang === 'en'
        ? '<strong>Eligible under literal English reading</strong> — overridden by Irish text under Art. 25.5.4° (<code>art12_4_1_texts_diverge_at_34</code>).'
        : (eligible ? '<strong>Eligible (age ≥ 35)</strong> — both readings agree.' : '<strong>Ineligible (age 34)</strong> — Irish text prevails under Art. 25.5.4° (<code>art12_4_1_primacy_excludes_34</code>).');
    }}
    function updateTax() {{
      const g = Number(document.getElementById('grossSlider').value);
      document.getElementById('grossVal').textContent = '€' + g.toLocaleString();
      const gCents = g * 100;
      const usc = gCents <= 1300000 ? 0 : Math.floor(Math.min(gCents, 1201200) * 5 / 1000) + Math.floor(Math.max(0, gCents - 1201200) * 20 / 1000);
      const net = (gCents - usc) / 100;
      const diff = net - 13000;
      const el = document.getElementById('taxOut');
      el.className = 'out ' + (g > 13000 && net < 13000 ? 'bad' : 'good');
      el.innerHTML = `USC: <strong>€${{(usc/100).toFixed(2)}}</strong> · Net Take-Home: <strong>€${{net.toFixed(2)}}</strong>` +
        (g > 13000 && net < 13000 ? ` <br><strong>DEAD ZONE:</strong> €${{Math.abs(diff).toFixed(2)}} less than earning €13,000.` : '');
    }}
    function updateRef() {{
      const no = Number(document.getElementById('noSlider').value);
      const yes = 100000, reg = 3000000;
      document.getElementById('noVal').textContent = no.toLocaleString();
      const vetoed = (no > yes) && (3 * no >= reg);
      const el = document.getElementById('refOut');
      el.className = 'out ' + (!vetoed ? 'bad' : 'good');
      el.innerHTML = `Vote: <strong>${{(no/(no+yes)*100).toFixed(1)}}% No</strong> (${{(no/reg*100).toFixed(1)}}% of register). ` +
        `Art. 47.1 Amendment: <strong>REJECTED</strong> · Art. 47.2 Ordinary Bill: <strong>${{vetoed ? 'VETOED' : 'LEGALLY APPROVED'}}</strong>`;
    }}
    function setWk(w) {{
      curWk = w;
      document.getElementById('wk40').classList.toggle('active', w === 40);
      document.getElementById('wk26').classList.toggle('active', w !== 40);
      updateWork();
    }}
    function updateWork() {{
      const h = Number(document.getElementById('hrsSlider').value);
      const m = Number(document.getElementById('moSlider').value);
      document.getElementById('hrsVal').textContent = h.toLocaleString() + 'h';
      document.getElementById('moVal').textContent = String(m);
      const wkMin = Math.round(curWk * 60);
      const fourWeeksMin = 4 * wkMin;
      const methodA = h >= 1365 ? fourWeeksMin : 0;
      const methodB = Math.min(Math.floor((m * wkMin) / 3), fourWeeksMin);
      const methodC = Math.min(Math.floor((h * 60 * 8) / 100), fourWeeksMin);
      const leaveMins = Math.max(methodA, methodB, methodC);
      const winning = leaveMins === methodA && methodA > 0 ? 'method (a) 4 weeks' : (leaveMins === methodB && methodB >= methodC ? `method (b) ${{m}}×⅓ wk` : 'method (c) 8%');
      const jumpMin = fourWeeksMin - Math.max(methodB, methodC);
      const lh = Math.floor(leaveMins / 60), lm = leaveMins % 60;
      const el = document.getElementById('workOut');
      el.className = 'out ' + (h < 1365 && jumpMin > 0 ? 'bad' : 'good');
      el.innerHTML = `Leave: <strong>${{lh}}h ${{String(lm).padStart(2,'0')}}m</strong> via <em>${{winning}}</em> (4 wks = ${{Math.floor(fourWeeksMin/60)}}h). ` +
        (h < 1365 && jumpMin > 0
          ? `<strong>JUMP AT 1,365h:</strong> +${{Math.floor(jumpMin/60)}}h ${{jumpMin%60}}m`
          : 'No cliff: already at 4 working weeks.');
    }}
    function showTab(id, btn) {{
      document.querySelectorAll('.panel').forEach(p => p.classList.remove('active'));
      document.querySelectorAll('.tab').forEach(t => t.classList.remove('active'));
      document.getElementById(id).classList.add('active');
      btn.classList.add('active');
    }}
    function filterFaults() {{
      const fam = document.getElementById('fam').value;
      const q = document.getElementById('q').value.toLowerCase();
      let shown = 0;
      document.querySelectorAll('#faults-table tbody tr').forEach(tr => {{
        const famOk = (fam === 'all' || tr.dataset.family === fam);
        const textOk = (!q || tr.innerText.toLowerCase().includes(q));
        const vis = famOk && textOk;
        tr.style.display = vis ? '' : 'none';
        if (vis) shown++;
      }});
      document.getElementById('visibleCount').textContent = `Showing ${{shown.toLocaleString()}} matching rows.`;
    }}
    renderAge(); updateTax(); updateRef(); updateWork();
  </script>
</body>
</html>
"""
    (RESULTS_DIR / "index.html").write_text(html_doc, encoding="utf-8")
    print(
        f"[audit] wrote faults.csv ({len(verified_findings):,}), transitional_savings.csv ({len(all_savings)}), "
        f"resolved_by_reenactment.csv ({len(all_reenact)}), uncommenced_references.csv ({len(all_uncomm)}), "
        f"missing_section_candidates.csv ({len(candidates)}), unconverted_punt_text.csv ({len(unconverted_punt)}), summary.json, index.html"
    )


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
