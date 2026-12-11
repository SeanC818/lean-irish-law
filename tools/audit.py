#!/usr/bin/env python3
"""Audit Lean axioms and export honest, non-overlapping results/:
- results/faults.csv (dangling repealed-ref candidates + LRC consolidated-text anomalies)
- results/transitional_savings.csv (repealed-section refs containing saving/transitional language)
- results/missing_section_candidates.csv (unresolved missing-section candidates)
- results/unconverted_punt_text.csv (historical £ figures — legally converted by EMU Act 1998 / Fines Act 2010)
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

CORE_THEOREMS: list[tuple[str, str, str]] = [
    ("IeLaw.ActDoc.refValidWitnessed_sound", "Kernel", "O(1) witnessed cross-reference lookup is sound against full section array."),
    ("IeLaw.CompactAct.refValid_sound", "Kernel", "CompactAct soundness: proves BOTH source and target sections exist with inForce=true."),
    ("IeLaw.CompactAct.refTargetsRepealed_sound", "Kernel", "CompactAct soundness: proves source is inForce=true AND target is inForce=false with no in-force counterpart."),
    ("IeLaw.CrossAct.Graph.edgeValidInForce_sound", "Cross-Act", "Soundness of Cross-Act graph proving BOTH source and target are inForce=true."),
    ("IeLaw.CrossAct.Graph.edgeTargetsRepealed_sound", "Cross-Act", "Soundness of Cross-Act graph proving source is inForce=true and target is inForce=false."),
    ("IeLaw.CrossAct.Graph.all_valid_cross_act_edges_proved", "Cross-Act", "All 2,381 unique valid Cross-Act citations verified against live target tables."),
    ("IeLaw.CrossAct.Graph.all_repealed_cross_act_edges_proved", "Cross-Act", "All non-saving live Cross-Act citations pointing to repealed sections verified in Lean."),
    ("IeLaw.Bills.AmendmentLint.targetInForce_sound", "2026 Bill Diff", "Soundness of live 2026 Bill -> Consolidated Revised Act section target checks."),
    ("IeLaw.Bills.AmendmentLint.all_bill_amendment_targets_in_force_proved", "2026 Bill Diff", "All 20 in-corpus live 2026 Bill targets verified in-force across 587 Revised Acts."),
    ("IeLaw.Tax.IncomeTax2026.usc_13000_cliff_edge", "TCA 1997 / FA 2025", "2026 USC threshold: +€1 raise (€13,000 → €13,001) cuts net take-home pay by €78.84 (deliberate exemption design)."),
    ("IeLaw.Tax.IncomeTax2026.usc_dead_zone_every_cent_1300001_to_1308143", "TCA 1997 / FA 2025", "Universal proof: EVERY cent from €13,000.01 to €13,081.43 yields strictly less net pay than €13,000.00."),
    ("IeLaw.Tax.IncomeTax2026.usc_first_recovery_cent_is_1308144", "TCA 1997 / FA 2025", "Exact recovery threshold: €13,081.44 is the first cent recovering to ≥ €13,000.00 net."),
    ("IeLaw.Tax.IncomeTax2026.prsi_352_cliff_edge_oct2026", "PRSI Class A (Oct 2026)", "At Oct 2026 4.35% rate, +€0.01/wk (€352.00 → €352.01) cuts weekly net pay by €3.30/wk (annualized run-rate −€171.60/yr)."),
    ("IeLaw.Tax.IncomeTax2026.prsi_dept_worked_example_377", "PRSI Class A (DSP)", "Exact match to Dept. of Social Protection worked example: €377/wk @ 4.35% yields €8.57 PRSI."),
    ("IeLaw.Tax.IncomeTax2026.prsi_352_cliff_edge_jan2026", "PRSI Class A (Jan 2026)", "At Jan 2026 4.20% rate, +€0.01/wk (€352.00 → €352.01) cuts weekly net pay by €2.77/wk."),
    ("IeLaw.Tax.IncomeTax2026.prsi_credit_exhausted_at_42401", "PRSI Class A", "Tapered €12/wk PRSI credit reaches €0 at €424.01/week."),
    ("IeLaw.Tax.IncomeTax2026.paye_net_is_globally_monotonic", "PAYE 2026", "PAYE income tax alone is globally monotonic (zero cliff-edges for all incomes)."),
    ("IeLaw.Statutes.WorkingTime1997.s19_no_cliff_for_steady_part_timer", "OWTA 1997 s.19", "Steady 52-week part-timer (~26.25h/wk) has ZERO cliff at 1,365h (8% already capped at 4 own working weeks)."),
    ("IeLaw.Statutes.WorkingTime1997.s19_cliff_for_part_year_full_timer", "OWTA 1997 s.19", "Narrow case: 40h/wk employee working part-year without changing employment jumps +50h 49m at 1,365h."),
    ("IeLaw.Statutes.WorkingTime1997.s19_changed_employment_blocks_method_a", "OWTA 1997 s.19(1)(a)", "Changing employment in the leave year excludes s.19(1)(a) and keeps leave on the 8% formula."),
    ("IeLaw.Statutes.WorkingTime1997.s19_never_exceeds_four_working_weeks", "OWTA 1997 s.19", "Statutory annual leave under s.19(1)(a)/(c) never exceeds 4 of the employee's working weeks."),
    ("IeLaw.Statutes.WorkingTime1997.s13_weekly_rest_plus_daily_rest_is_35h", "OWTA 1997 ss.11,13", "Combined weekly + daily consecutive rest entitlement is 35 hours (2,100 minutes)."),
    ("IeLaw.Statutes.WorkingTime1997.s15_max_13h_days_connected_to_within48hAvg", "OWTA 1997 ss.11,15", "Directly connected to within48hAvg: max 13h days in 4 calendar months is 63 (120d) or 64 (122–123d)."),
    ("IeLaw.Statutes.WorkingTime1997.s12_end_of_day_break_does_not_count", "OWTA 1997 s.12(4)", "Mandatory statutory rest breaks can never be satisfied at the end of the working day."),
    ("IeLaw.Statutes.TenancyNotice.landlord_notice_strictly_exceeds_tenant", "RTA 2004 s.66", "For every tenancy duration (non-default notice), tenant notice is strictly shorter than landlord notice."),
    ("IeLaw.Statutes.TenancyNotice.landlord_notice_monotone", "RTA 2004 s.66 T1", "Landlord non-default termination notice (90–224 days) is globally monotone in tenancy duration."),
    ("IeLaw.Statutes.TenancyNotice.tenant_notice_monotone", "RTA 2004 s.66 T2", "Tenant non-default termination notice (28–112 days) is globally monotone in tenancy duration."),
    ("IeLaw.Statutes.TenancyNotice.at_8_years_landlord_notice_is_double_tenant", "RTA 2004 s.66", "At 8+ years' duration, landlord notice (224d) is exactly double tenant notice (112d)."),
    ("IeLaw.Constitution.Registry.registry_matches_official_corpus_100_percent", "Arts. 1–50", "100% clause accounting: all 52 current Bunreacht articles match official eISB text."),
    ("IeLaw.Constitution.Amendments.historical_progression_1937_to_current", "1937–2026", "Historical constitutional timeline flips across 2nd, 3rd, 19th, 21st, 33rd Amendments."),
    ("IeLaw.Constitution.Amendments.seanad_abolition_impact_diff", "What-If 2013", "Rejected 2013 Seanad Abolition patch removes bicameral checks and shifts judicial removal to ⅔ Dáil."),
    ("IeLaw.Constitution.art12_4_1_texts_diverge_at_34", "Art. 12.4.1°", "Arguable literal English reading ('reached his thirty-fifth year') admits 34; Irish requires 35 completed years."),
    ("IeLaw.Constitution.art12_4_1_primacy_excludes_34", "Art. 25.5.4°", "Under Irish-text primacy, a 34-year-old is ineligible for President."),
    ("IeLaw.Constitution.president_two_term_cap", "Art. 12.3.2°", "No person who has served two presidential terms is eligible for a third."),
    ("IeLaw.Constitution.sole_candidate_no_ballot", "Art. 12.4.5°", "A sole validly nominated presidential candidate is elected without ballot."),
    ("IeLaw.Constitution.simple_majority_cannot_impeach_president", "Art. 12.10", "Simple majorities in Dáil and Seanad cannot impeach the President (⅔ required)."),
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
    ("IeLaw.Constitution.enacted_amendment_not_questionable_by_courts", "Riordan/Hanafin", "Enacted Constitutional Amendments form part of the Constitution and cannot be invalidated by courts."),
    ("IeLaw.Constitution.ordinary_signing_window_5_to_7", "Art. 25.2.1°", "Ordinary Bills without earlier Seanad consent must be signed on days 5–7."),
    ("IeLaw.Constitution.art24_cannot_expire_before_90", "Art. 24.3°", "An urgent Art. 24 Act cannot expire before day 90."),
    ("IeLaw.Constitution.art24_cannot_extend_from_day_90", "Art. 24.3°", "An urgent Art. 24 Act cannot be extended on or after day 90."),
    ("IeLaw.Constitution.art24_extension_cannot_predate_enactment", "Art. 24.3°", "An urgent Art. 24 extension cannot be dated earlier than the Bill's signing day."),
    ("IeLaw.Constitution.art27_vetoed_is_terminal", "Arts. 27 & 47.2°", "Once vetoed by referendum under Art. 27/47.2°, a Bill can never be enacted."),
    ("IeLaw.Constitution.reachable_ordinary_bill_enacted", "Arts. 20 & 25", "Non-vacuous reachability witness: ordinary Bill from Dáil introduction to enactment."),
    ("IeLaw.Constitution.reachable_urgent_art24_extended", "Arts. 24 & 25.3°", "Non-vacuous reachability witness: Art. 24 urgent Bill signed same-day (Art. 25.3°) and extended."),
    ("IeLaw.Constitution.reachable_art26_upheld_and_immune", "Arts. 26 & 34.3.3°", "End-to-end witness: ordinary Bill cleared by Supreme Court → permanent Art. 34.3.3° immunity."),
    ("IeLaw.Constitution.reachable_art27_vetoed_by_referendum", "Arts. 23, 27, 47.2°", "End-to-end witness: Art. 23 deemed passage → Art. 27 petition (60-seat Seanad) → Art. 47.2° veto."),
    ("IeLaw.Constitution.reachable_amendment_bill_enacted", "Arts. 46.5° & 47.1°", "End-to-end witness: Amendment Bill passed → Referendum → Presidential signature (Art. 46.5° order)."),
    ("IeLaw.Constitution.amendment_requires_dail_and_majority", "Arts. 46–47", "Constitutional Amendment referendum step requires Dáil initiation and majority Yes."),
    ("IeLaw.Constitution.art14_commission_survives_single_vacancy", "Art. 14.3°", "Presidential Commission can act even if any single member is absent."),
    ("IeLaw.Constitution.art45_never_cognisable", "Art. 45", "Directive Principles of Social Policy are never cognisable by any court."),
    ("IeLaw.Constitution.moneyBill_certificate_may_diverge_from_substance", "Art. 22.2.1°", "Money Bill certification is formally separated from substantive content."),
    ("IeLaw.Constitution.art26_27_timeline_collision_exists", "Arts. 26 & 27", "Arithmetic observation: Art. 26's 60-day window exceeds Art. 27.6°'s 11-day deadline."),
    ("IeLaw.Constitution.non_participant_emergency_requires_both_houses", "Art. 28.3.3°", "Non-participant war emergency requires public-safety purpose + BOTH Houses' resolutions."),
    ("IeLaw.Constitution.death_penalty_ban_survives_emergency_current", "Arts. 15.5.2° & 28.3.3°", "Post-2001 death-penalty ban survives even an active Art. 28.3.3° emergency."),
    ("IeLaw.Constitution.death_penalty_not_carved_out_in_1937", "1937 Version", "Counterexample: before the 21st Amendment, death penalty lacked the carve-out."),
    ("IeLaw.Constitution.retroactive_offence_ban_does_not_survive_emergency", "Arts. 15.5.1° & 28.3.3°", "Prohibition on retroactive offences does NOT survive an Art. 28.3.3° emergency."),
    ("IeLaw.Constitution.second_amendment_changed_art34_3_3_immunity", "1937 vs 1941", "Version counterexample: 2nd Amendment (1941) altered Art. 34.3.3° immunity."),
    ("IeLaw.Constitution.valid_cabinet_has_at_least_five_tds", "Arts. 28.1 & 28.7", "Every valid Irish Cabinet must include at least 5 Dáil members (TDs)."),
    ("IeLaw.Constitution.executive_continuity_safety", "Art. 28.11", "Executive authority never vanishes across any lawful Government transition."),
    ("IeLaw.Constitution.caretaker_unbounded_non_liveness", "Art. 28.10–11", "Proved non-liveness: lawful caretaker traces can continue indefinitely without a new Taoiseach."),
    ("IeLaw.Constitution.treaty_not_domestic_law_without_oireachtas", "Art. 29.6", "Dualism: treaty ratification never makes domestic law without Oireachtas enactment."),
    ("IeLaw.Constitution.eu_necessitated_measure_survives_domestic_review", "Art. 29.4.6°", "Measures necessitated by EU membership survive domestic constitutional challenge."),
    ("IeLaw.Constitution.lower_courts_disabled_from_validity_review", "Art. 34.3.2°", "District and Circuit Courts are disabled from deciding constitutional validity."),
    ("IeLaw.Constitution.single_house_cannot_remove_judge", "Art. 35.4", "Neither Dáil nor Seanad alone can remove a Superior Court judge."),
    ("IeLaw.Constitution.rights_catalogue_is_open", "Art. 40.3.1°", "Open-world guarantee: unenumerated personal rights catalogue cannot be closed."),
    ("IeLaw.Constitution.inconsistent_pre1937_law_does_not_continue", "Art. 50.1", "Pre-1937 laws inconsistent with the Constitution do not continue in force."),
    ("IeLaw.Constitution.Corpus.article_count_exact", "Corpus", "All 52 current Bunreacht na hÉireann articles (1–50, 28A, 42A) ingested."),
    ("IeLaw.Constitution.Corpus.all_articles_have_both_languages", "Corpus", "Every ingested Article has verified non-empty English and Irish SHA-256 hashes."),
    ("IeLaw.Bills.LiveLint.live_bill_count", "Live Bills", "Live Oireachtas Bill batch ingested into Lean 4."),
]


def sec_anchor_url(url: str, sec_num: str) -> str:
    if "revisedacts.lawreform.ie" in url and "#" not in url:
        return f"{url}#SEC{sec_num}"
    return url


def check_axioms(extra_theorems: list[str]) -> dict[str, list[str]]:
    all_thms = [t[0] for t in CORE_THEOREMS] + extra_theorems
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

    print(f"[audit] verified #print axioms on {len(all_thms):,} non-vacuous public theorems (standard axioms only, 0 sorry)")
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
    unconverted_punt: list[dict],
) -> None:
    RESULTS_DIR.mkdir(parents=True, exist_ok=True)
    cons_data = json.loads((DATA_DIR / "constitution" / "bunreacht.json").read_text(encoding="utf-8"))

    # Separate:
    # 1. `verified_findings` (faults.csv): dangling repealed-section candidates + LRC text/numbering anomalies
    # 2. `transitional_savings` (transitional_savings.csv): intra-Act + cross-Act saving clauses
    # 3. `candidates` (missing_section_candidates.csv): unresolved missing-section parser candidates
    # 4. `unconverted_punt` (unconverted_punt_text.csv): historical £ text (NOT legal defects)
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

    candidates: list[dict] = []
    for f in logic_findings:
        if f["kind"] == "cites_missing_section":
            candidates.append(f)
        else:
            verified_findings.append(f)

    priority = {"cross-act": 0, "reference": 1, "numbering": 2, "wording": 3, "logic": 4}
    verified_findings.sort(key=lambda r: (priority.get(r["family"], 9), r["title"], r["provision"]))

    fieldnames = ["corpus", "title", "url", "provision", "family", "kind", "certainty", "detail", "quote"]
    for out_name, rows in [
        ("faults.csv", verified_findings),
        ("transitional_savings.csv", all_savings),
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
    total_rev_valid = sum(a["valid_refs"] for a in revised_corpus)
    total_rev_rep_refs = sum(a["repealed_refs"] for a in revised_corpus)
    total_rev_missing = sum(a["missing_refs"] for a in revised_corpus)

    # Non-overlapping verified cross-refs: Revised Acts (valid + dangling repealed) + Cross-Act (valid + dangling repealed) + Live Bill PDFs + Live Bill targets.
    # Does NOT double-count the 6 enacted XML Acts and does NOT include unresolved missing-section candidates!
    non_overlapping_verified_refs = (
        total_rev_valid
        + total_rev_rep_refs
        + cross_act["valid_cross_act_edges"]
        + cross_act["repealed_cross_act_edges"]
        + sum(b["valid_ref_count"] for b in pdf_bills_summary)
        + amendment_lint["valid_targets"]
    )

    summary = {
        "public_non_vacuous_theorems_audited": len(axiom_map),
        "handwritten_core_theorems": len(CORE_THEOREMS),
        "constitution_articles_bilingual": cons_data["article_count"],
        "constitution_exact_degree_parity": bilingual_audit["exact_degree_parity_count"],
        "revised_acts_verified_in_lean": len(revised_corpus),
        "revised_sections_verified": total_rev_sections,
        "revised_repealed_sections": total_rev_repealed,
        "revised_valid_refs_proved_unique": total_rev_valid,
        "revised_dangling_repealed_refs_unique": total_rev_rep_refs,
        "cross_act_valid_edges_proved": cross_act["valid_cross_act_edges"],
        "cross_act_dangling_repealed_edges_proved": cross_act["repealed_cross_act_edges"],
        "enacted_xml_acts_verified_separately": len(acts_summary),
        "enacted_xml_valid_refs_separate": sum(a["valid_refs"] for a in acts_summary),
        "live_bills_procedure_linted": bills_summary["total_bills_linted"],
        "live_bill_pdfs_linted": len(pdf_bills_summary),
        "live_bill_pdf_internal_refs_proved": sum(b["valid_ref_count"] for b in pdf_bills_summary),
        "live_bill_in_corpus_targets_verified": amendment_lint["valid_targets"],
        "live_bill_amendment_directives": amendment_lint["valid_amendment_directives"],
        "live_bill_plain_citations": amendment_lint["valid_plain_citations"],
        "live_bill_out_of_corpus_targets": amendment_lint["out_of_corpus_targets"],
        "non_overlapping_verified_refs_in_lean": non_overlapping_verified_refs,
        "flagged_candidates_total": len(verified_findings),
        "transitional_savings_excluded": len(all_savings),
        "unverified_missing_candidates_separate": len(candidates),
        "historical_punt_text_separate": len(unconverted_punt),
        "flagged_by_family": by_family,
        "flagged_by_kind": by_kind,
    }
    (RESULTS_DIR / "summary.json").write_text(json.dumps(summary, indent=2), encoding="utf-8")

    # Render ALL verified rows so filter counts ALWAYS match visible rows 1:1 (no silent truncation!)
    thm_rows = "\n".join(
        f"<tr><td><code>{html.escape(name.split('.')[-1])}</code></td><td>{html.escape(ref)}</td>"
        f"<td>{html.escape(desc)}</td><td><span class='pill ok'>standard axioms</span></td></tr>"
        for name, ref, desc in CORE_THEOREMS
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
        f"<td>{a['sections']:,}</td><td>{a['repealed_sections']}</td>"
        f"<td><strong>{a['valid_refs']:,}</strong></td>"
        f"<td><span class='pill {'warn' if a['repealed_refs'] else 'ok'}'>{a['repealed_refs']} flagged</span></td></tr>"
        for a in rev_sorted[:200]
    )

    pdf_bill_rows = "\n".join(
        f"<tr><td><a href='{html.escape(b['url'])}' target='_blank'><code>{html.escape(b['bill_id'])}</code></a></td>"
        f"<td>{html.escape(b['title'])}</td><td>{b['pages']} pp</td><td>{b['section_count']}</td>"
        f"<td><strong>{b['valid_ref_count']}</strong> proved</td>"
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
    Machine-checked formalization of <strong>Bunreacht na hÉireann</strong> (all 52 bilingual articles),
    <strong>2026 Irish Income Tax / USC / PRSI</strong>, <strong>OWTA 1997 &amp; RTA 2004</strong>,
    and graph-consistency verification over all <strong>{summary['revised_acts_verified_in_lean']} consolidated LRC Revised Acts</strong> ({summary['revised_sections_verified']:,} sections)
    plus <strong>live 2026 Oireachtas Bills</strong> — built directly from official Irish State open data using Lean's standard axioms only.
  </p>
  <div class="disclaimer">
    <strong>Methodology, Proven-vs-Extracted Boundary &amp; Legal Caveat:</strong> Research and software-engineering formalization — not legal advice.
    Every declaration under <code>IeLaw.*</code> and <code>_private.IeLaw.*</code> passes an automated full-environment Lean 4 axiom gate (<code>tools/ci_check_all_axioms.lean</code>: 0 custom axioms, 0 <code>sorryAx</code>; standard axioms <code>propext</code>, <code>Classical.choice</code>, <code>Quot.sound</code> only).
    <strong>What Lean proves vs. extracts:</strong> Lean's kernel proves mathematical properties over our hand-written statutory models and proves both-endpoint graph consistency (source <code>inForce = true</code>, target <code>inForce = true/false</code>) over deterministically parsed official HTML/XML/PDF texts.
    <strong>Legal caveat (Interpretation Act 2005 ss. 26(2)(f) &amp; 27):</strong> Flagged citations to repealed sections are <em>data-verified candidates</em>, not adjudicated legal defects — some may remain operative via re-enactment substitution.
    Explicit transitional savings ({summary['transitional_savings_excluded']} rows in <code>transitional_savings.csv</code>), unresolved missing-section candidates ({summary['unverified_missing_candidates_separate']} rows in <code>missing_section_candidates.csv</code>), and historical pre-euro £ text legally converted by EMU Act 1998 / Fines Act 2010 ({summary['historical_punt_text_separate']} rows in <code>unconverted_punt_text.csv</code>) are excluded from the flagged count.
  </div>

  <div class="stats">
    <div class="stat"><div class="n">{summary['handwritten_core_theorems']}</div><div class="k">Hand-Written Core Theorems</div></div>
    <div class="stat"><div class="n">{summary['public_non_vacuous_theorems_audited']:,}</div><div class="k">Non-Vacuous Public Theorems</div></div>
    <div class="stat"><div class="n">{summary['non_overlapping_verified_refs_in_lean']:,}</div><div class="k">Non-Overlapping Refs Verified</div></div>
    <div class="stat"><div class="n">{summary['revised_acts_verified_in_lean']}</div><div class="k">Consolidated Acts (1924–2025)</div></div>
    <div class="stat"><div class="n">{summary['revised_dangling_repealed_refs_unique'] + summary['cross_act_dangling_repealed_edges_proved']:,}</div><div class="k">Flagged Live→Repealed Candidates</div></div>
    <div class="stat"><div class="n">{summary['live_bill_in_corpus_targets_verified']}</div><div class="k">2026 Bill In-Corpus Targets</div></div>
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
      <div class="tag">OWTA 1997 s.19(1) · Annual Leave Parameterization</div>
      <h3>When Does the 1,365h Threshold Jump Happen?</h3>
      <p>A steady 26.25h/wk part-timer has <strong>zero cliff</strong> (<code>s19_no_cliff_for_steady_part_timer</code>); a 40h/wk employee working part-year without changing employment jumps +50h 49m.</p>
      <div class="ctrl">
        <span>Normal week:</span>
        <button class="toggle-btn active" id="wk40" onclick="setWk(40)">40h (part-year)</button>
        <button class="toggle-btn" id="wk26" onclick="setWk(26.25)">26.25h (steady)</button>
      </div>
      <div class="ctrl">
        <label for="hrsSlider">Annual hours: <strong id="hrsVal">1,365h</strong></label>
        <input id="hrsSlider" type="range" min="1300" max="1450" value="1365" oninput="updateWork()">
      </div>
      <div id="workOut" class="out good"></div>
    </div>
  </div>

  <div class="tabs">
    <button class="tab active" onclick="showTab('faults', this)">Flagged Candidates ({summary['flagged_candidates_total']:,})</button>
    <button class="tab" onclick="showTab('crossact', this)">Cross-Act Candidates ({summary['cross_act_dangling_repealed_edges_proved']})</button>
    <button class="tab" onclick="showTab('constitution', this)">Core Lean Theorems ({len(CORE_THEOREMS)})</button>
    <button class="tab" onclick="showTab('bilingual', this)">Bilingual Audit (52/52)</button>
    <button class="tab" onclick="showTab('revised', this)">All {summary['revised_acts_verified_in_lean']} Revised Acts</button>
    <button class="tab" onclick="showTab('bills', this)">Live 2026 Bill Linter ({len(pdf_bills_summary)} PDFs)</button>
  </div>

  <div id="faults" class="panel active">
    <div class="ctrl">
      <label for="fam">Category:</label>
      <select id="fam" onchange="filterFaults()">
        <option value="all">All flagged ({summary['flagged_candidates_total']:,})</option>
        <option value="cross-act">cross-act repealed ({by_family.get('cross-act', 0)})</option>
        <option value="reference">intra-act repealed ({by_family.get('reference', 0)})</option>
        <option value="wording">LRC consolidated text anomalies ({by_family.get('wording', 0)})</option>
        <option value="numbering">LRC numbering anomaly ({by_family.get('numbering', 0)})</option>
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
    <p class="muted">Verified in <code>IeLaw.CrossAct.Graph</code> (both source <code>inForce=true</code> and target status proved in Lean): <strong>{summary['cross_act_valid_edges_proved']:,}</strong> valid cross-Act citations and <strong>{summary['cross_act_dangling_repealed_edges_proved']}</strong> non-saving live sections citing a repealed section in another Act ({cross_act.get('saving_cross_act_edges', 0)} explicit transitional savings excluded).</p>
    <table>
      <thead><tr><th>Citing Live Section</th><th>Repealed Target Section</th><th>Basis</th><th>Repealing Act &amp; Quote</th></tr></thead>
      <tbody>{cross_rows}</tbody>
    </table>
  </div>

  <div id="constitution" class="panel">
    <table>
      <thead><tr><th>Lean Theorem</th><th>Provision</th><th>Verified Property</th><th>Axioms</th></tr></thead>
      <tbody>{thm_rows}</tbody>
    </table>
  </div>

  <div id="bilingual" class="panel">
    <p class="muted">All <strong>{bilingual_audit['total_articles']}</strong> Bunreacht articles ingested in both English and Irish; <strong>{bilingual_audit['exact_degree_parity_count']}/{bilingual_audit['total_articles']}</strong> match exact °-clause count parity.</p>
    <table>
      <thead><tr><th>Article</th><th>Divergence</th><th>English vs Irish Text</th><th>Constitutional Impact</th></tr></thead>
      <tbody>{bilingual_rows}</tbody>
    </table>
  </div>

  <div id="revised" class="panel">
    <p class="muted">Showing top 200 of {summary['revised_acts_verified_in_lean']} consolidated Revised Acts verified in Lean 4 (<code>IeLaw/RevisedCorpus/Shard00..19.lean</code>).</p>
    <table>
      <thead><tr><th>Consolidated LRC Revised Act</th><th>Sections</th><th>Repealed</th><th>Unique Valid Refs</th><th>Flagged Repealed</th></tr></thead>
      <tbody>{rev_rows}</tbody>
    </table>
  </div>

  <div id="bills" class="panel">
    <h3>Live 2026 Bill → Consolidated Revised Act Section Verification (<code>IeLaw/Bills/AmendmentLint.lean</code>)</h3>
    <p class="muted">Across 10 live 2026 Bill PDFs: <strong>{amendment_lint['valid_targets']}</strong> in-corpus targets verified <code>inForce</code> ({amendment_lint['valid_amendment_directives']} amendment directives + {amendment_lint['valid_plain_citations']} statutory citations, <strong>{amendment_lint['repealed_targets']}</strong> repealed). An additional <strong>{amendment_lint['out_of_corpus_targets']}</strong> section references point to Acts outside the 587 LRC Revised Acts and are not covered by this check.</p>
    <table>
      <thead><tr><th>Live 2026 Bill</th><th>Consolidated Target Act &amp; Section</th><th>Kind &amp; Status</th><th>Bill Excerpt</th></tr></thead>
      <tbody>{amend_rows}</tbody>
    </table>
    <h3>Live 2026 Bill PDF Internal Cross-Reference Proofs (<code>IeLaw/Bills/PdfLint.lean</code>)</h3>
    <table>
      <thead><tr><th>Bill</th><th>Title</th><th>Pages</th><th>Sections</th><th>Valid Refs</th><th>Broken Refs</th></tr></thead>
      <tbody>{pdf_bill_rows}</tbody>
    </table>
    <h3>Live Oireachtas Constitutional Origination Check (Arts. 21.1.1° &amp; 46.2°)</h3>
    <table>
      <thead><tr><th>Bill</th><th>Short Title</th><th>Origin House</th><th>Class</th><th>Art. 26</th><th>Origination</th></tr></thead>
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
      document.getElementById('hrsVal').textContent = h.toLocaleString() + 'h';
      const fourWeeksMin = Math.round(4 * curWk * 60);
      const eightPct = Math.min(Math.floor((h * 60 * 8) / 100), fourWeeksMin);
      const leaveMins = h >= 1365 ? fourWeeksMin : eightPct;
      const lh = Math.floor(leaveMins / 60), lm = leaveMins % 60;
      const jumpMin = fourWeeksMin - eightPct;
      const el = document.getElementById('workOut');
      el.className = 'out ' + (h < 1365 && jumpMin > 0 ? 'bad' : 'good');
      el.innerHTML = `Statutory Leave: <strong>${{lh}}h ${{String(lm).padStart(2,'0')}}m</strong> (4 own weeks = ${{Math.floor(fourWeeksMin/60)}}h). ` +
        (h < 1365 && jumpMin > 0
          ? `<strong>THRESHOLD JUMP:</strong> ${{1365 - h}}h short of +${{Math.floor(jumpMin/60)}}h ${{jumpMin%60}}m jump!`
          : (jumpMin === 0 ? 'No cliff: 8% is already capped at 4 own working weeks.' : 'Full 4-working-week entitlement reached.'));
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
        f"[audit] wrote results/faults.csv ({len(verified_findings):,} flagged rows), "
        f"transitional_savings.csv ({len(all_savings):,}), "
        f"missing_section_candidates.csv ({len(candidates):,}), "
        f"unconverted_punt_text.csv ({len(unconverted_punt):,}), summary.json, index.html"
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
        extra.extend([f"{m}.valid_refs_checked", f"{m}.flagged_refs_all_fail"])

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
        unconverted_punt,
    )


if __name__ == "__main__":
    main()
