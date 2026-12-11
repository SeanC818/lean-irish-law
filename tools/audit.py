#!/usr/bin/env python3
"""Audit Lean axioms (zero custom axioms gate across ALL 1,200+ theorems)
and export results/faults.csv, results/summary.json, and interactive results/index.html."""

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
    ("IeLaw.CompactAct.refValid_sound", "Kernel", "CompactAct O(1) witness soundness across all 587 consolidated Revised Acts."),
    ("IeLaw.Constitution.Registry.registry_matches_official_corpus_100_percent", "Arts. 1–50", "100% clause accounting: all 52 current Bunreacht articles match official eISB text."),
    ("IeLaw.Constitution.art12_4_1_texts_diverge_at_34", "Art. 12.4.1°", "English 'reached his thirty-fifth year' admits age 34 while Irish excludes 34."),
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
    ("IeLaw.Constitution.ordinary_signing_window_5_to_7", "Art. 25.2.1°", "Ordinary Bills without earlier Seanad consent must be signed on days 5–7."),
    ("IeLaw.Constitution.art24_cannot_expire_before_90", "Art. 24.3°", "An urgent Art. 24 Act cannot expire before day 90."),
    ("IeLaw.Constitution.amendment_requires_dail_and_majority", "Arts. 46–47", "Constitutional Amendment enactment requires Dáil initiation and majority Yes."),
    ("IeLaw.Constitution.art14_commission_survives_single_vacancy", "Art. 14.3°", "Presidential Commission can act even if any single member is absent."),
    ("IeLaw.Constitution.art45_never_cognisable", "Art. 45", "Directive Principles of Social Policy are never cognisable by any court."),
    ("IeLaw.Constitution.moneyBill_certificate_may_diverge_from_substance", "Art. 22.2.1°", "Money Bill certification is formally separated from substantive content."),
    ("IeLaw.Constitution.art26_27_timeline_collision_exists", "Arts. 26 & 27", "Exhibits lawful Art. 26 60-day clearance colliding with Art. 27.6's 11-day deadline."),
    ("IeLaw.Constitution.non_participant_emergency_requires_both_houses", "Art. 28.3.3°", "Non-participant war emergency requires resolutions of BOTH Dáil and Seanad."),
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

    print(f"[audit] verified #print axioms on {len(all_thms):,} theorems (0 custom axioms, 0 sorry)")
    return axiom_map


def export_results(
    axiom_map: dict[str, list[str]],
    acts_summary: list[dict],
    revised_corpus: list[dict],
    bills_summary: dict,
    pdf_bills_summary: list[dict],
    logic_findings: list[dict],
) -> None:
    RESULTS_DIR.mkdir(parents=True, exist_ok=True)
    cons_data = json.loads((DATA_DIR / "constitution" / "bunreacht.json").read_text(encoding="utf-8"))

    faults: list[dict] = [
        {
            "corpus": "bunreacht",
            "title": "Bunreacht na hÉireann",
            "url": "https://www.irishstatutebook.ie/eli/cons/en/html",
            "provision": "Art. 12.4.1°",
            "family": "wording",
            "kind": "bilingual_text_divergence",
            "certainty": "proved",
            "detail": "English 'reached his thirty-fifth year' admits age 34; Irish 'cúig bliana tríochad slán' requires 35 completed years (Irish prevails under Art. 25.5.4°).",
            "quote": "has reached his thirty-fifth year of age / ag a bhfuil cúig bliana tríochad slán",
        },
        {
            "corpus": "bunreacht",
            "title": "Bunreacht na hÉireann",
            "url": "https://www.irishstatutebook.ie/eli/cons/en/html",
            "provision": "Arts. 26.2.1° & 27.6°",
            "family": "logic",
            "kind": "procedural_deadline_tension",
            "certainty": "proved",
            "detail": "Art. 26 allows 60 days for Supreme Court clearance while Art. 27.6 specifies an 11-day signing deadline from deemed passage after a rejected petition.",
            "quote": "not later than sixty days after the date of such reference vs. within eleven days",
        },
    ]
    faults.extend(logic_findings)

    priority = {"logic": 0, "wording": 1, "numbering": 2, "outdated": 3, "reference": 4}
    faults.sort(
        key=lambda r: (
            priority.get(r["family"], 9),
            0 if r["kind"] == "cites_repealed_section" else 1,
            r["title"],
        )
    )

    csv_path = RESULTS_DIR / "faults.csv"
    fieldnames = ["corpus", "title", "url", "provision", "family", "kind", "certainty", "detail", "quote"]
    with csv_path.open("w", newline="", encoding="utf-8") as f:
        writer = csv.DictWriter(f, fieldnames=fieldnames)
        writer.writeheader()
        writer.writerows(faults)

    by_family: dict[str, int] = {}
    by_kind: dict[str, int] = {}
    for f in faults:
        by_family[f["family"]] = by_family.get(f["family"], 0) + 1
        by_kind[f["kind"]] = by_kind.get(f["kind"], 0) + 1

    total_rev_sections = sum(a["sections"] for a in revised_corpus)
    total_rev_repealed = sum(a["repealed_sections"] for a in revised_corpus)
    total_rev_valid = sum(a["valid_refs"] for a in revised_corpus)
    total_rev_broken = sum(a["broken_refs"] for a in revised_corpus)
    total_rev_rep_refs = sum(a["repealed_refs"] for a in revised_corpus)

    summary = {
        "theorems_verified_zero_custom_axioms": len(axiom_map),
        "constitution_articles_bilingual": cons_data["article_count"],
        "constitution_core_theorems": len(CORE_THEOREMS),
        "revised_acts_verified_in_lean": len(revised_corpus),
        "revised_sections_verified": total_rev_sections,
        "revised_repealed_sections": total_rev_repealed,
        "revised_valid_refs_proved": total_rev_valid,
        "revised_broken_refs_proved": total_rev_broken,
        "revised_live_to_repealed_refs_proved": total_rev_rep_refs,
        "enacted_acts_verified": len(acts_summary),
        "enacted_sections_verified": sum(a["sections"] for a in acts_summary),
        "enacted_valid_refs_proved": sum(a["valid_refs"] for a in acts_summary),
        "live_bills_procedure_linted": bills_summary["total_bills_linted"],
        "live_bill_pdfs_linted": len(pdf_bills_summary),
        "live_bill_pdf_refs_proved": sum(b["valid_ref_count"] for b in pdf_bills_summary),
        "total_findings": len(faults),
        "findings_by_family": by_family,
        "findings_by_kind": by_kind,
    }
    (RESULTS_DIR / "summary.json").write_text(json.dumps(summary, indent=2), encoding="utf-8")

    # Build featured highlight cards (verified real Irish law bugs)
    featured_cards = [
        (
            "Constitution · Art. 12.4.1°",
            "Bilingual Age Conflict (34 vs 35)",
            "English 'reached his thirty-fifth year' literally admits age 34; Irish 'cúig bliana tríochad slán' requires 35 completed years. Lean proves Art. 25.5.4° Irish primacy resolves eligibility to ≥ 35.",
            "proved",
            "https://www.irishstatutebook.ie/eli/cons/en/html",
        ),
        (
            "Central Bank Act 1942 · s.5A",
            "Botched Rename Patch: 'the the' × 8",
            "An amending substitution inserted 'the the Competition and Consumer Protection Commission' eight times inside in-force s.5A (plus 'on the the person' in s.33AQ).",
            "mechanical",
            "https://revisedacts.lawreform.ie/eli/1942/act/22/revised/en/html",
        ),
        (
            "Organisation of Working Time Act 1997 · s.34",
            "Live Section Cites Repealed s.8 & Pre-Euro £1,500",
            "In-force s.34 still references offences under s.8 (repealed 1.10.2015 by the Workplace Relations Act 2015) and carries an unamended fine in Irish punts (£1,500).",
            "proved",
            "https://revisedacts.lawreform.ie/eli/1997/act/20/revised/en/html",
        ),
        (
            "Companies Act 2014 · s.782 & s.823",
            "Live Drafting Typos in Ireland's Largest Act",
            "In-force s.782 reads '(a) the The Authority shall ] shall notify' and s.823 reads 'ensure that the the Registrar and the Authority are notified'.",
            "mechanical",
            "https://revisedacts.lawreform.ie/eli/2014/act/38/revised/en/html",
        ),
        (
            "Planning & Development Act 2000 · 139 Refs",
            "139 Live Sections Still Cite Repealed Sections",
            "Lean 4 proves 139 live cross-references in consolidated s.2+ still point to sections repealed by the Planning and Development Act 2024 & Maritime Area Planning Act 2021.",
            "proved",
            "https://revisedacts.lawreform.ie/eli/2000/act/30/revised/en/html",
        ),
        (
            "Constitution · Arts. 26 & 27",
            "Proved 60-Day vs 11-Day Deadline Collision",
            "Lean exhibits a lawful Art. 26 Supreme Court clearance day (up to 60 days) colliding with Art. 27.6's 11-day signing deadline from deemed passage.",
            "proved",
            "https://www.irishstatutebook.ie/eli/cons/en/html",
        ),
    ]
    featured_html = "\n".join(
        f"<div class='fcard'><div class='fmeta'><span>{html.escape(tag)}</span>"
        f"<span class='badge {'warn' if basis != 'proved' else ''}'>{html.escape(basis)}</span></div>"
        f"<h3><a href='{html.escape(u)}' target='_blank'>{html.escape(title)}</a></h3>"
        f"<p>{html.escape(desc)}</p></div>"
        for tag, title, desc, basis, u in featured_cards
    )

    thm_rows = "\n".join(
        f"<tr><td><code>{html.escape(name.split('.')[-1])}</code></td><td>{html.escape(ref)}</td>"
        f"<td>{html.escape(desc)}</td><td><span class='badge'>0 custom axioms</span></td></tr>"
        for name, ref, desc in CORE_THEOREMS
    )

    # Top 150 Revised Acts by section count/broken refs (full 587 in summary.json & Lean)
    rev_sorted = sorted(revised_corpus, key=lambda a: (-a["repealed_refs"], -a["sections"]))
    rev_rows = "\n".join(
        f"<tr><td><a href='{html.escape(a['url'])}' target='_blank'>{html.escape(a['title'])}</a> "
        f"<small>({a['year']}/{a['number']})</small></td>"
        f"<td>{a['sections']:,}</td><td>{a['repealed_sections']}</td>"
        f"<td><strong>{a['valid_refs']:,}</strong> proved</td>"
        f"<td><span class='badge {'warn' if a['repealed_refs'] else ''}'>{a['repealed_refs']} repealed</span></td>"
        f"<td>{a['missing_refs']}</td></tr>"
        for a in rev_sorted[:200]
    )

    pdf_bill_rows = "\n".join(
        f"<tr><td><a href='{html.escape(b['url'])}' target='_blank'><code>{html.escape(b['bill_id'])}</code></a></td>"
        f"<td>{html.escape(b['title'])}</td><td>{b['pages']} pp</td><td>{b['section_count']}</td>"
        f"<td><strong>{b['valid_ref_count']}</strong> proved</td>"
        f"<td><span class='badge {'warn' if b['broken_ref_count'] else ''}'>{b['broken_ref_count']}</span></td></tr>"
        for b in pdf_bills_summary
    )

    bill_rows = "\n".join(
        f"<tr><td><code>{html.escape(b['bill_no'])}/{html.escape(b['bill_year'])}</code></td>"
        f"<td>{html.escape(b['title'])}</td><td>{html.escape(b['origin_house'])}</td>"
        f"<td><code>{html.escape(b['kind'])}</code></td>"
        f"<td>{'Eligible' if b['art26_eligible'] else 'Excluded'}</td>"
        f"<td><span class='badge'>{'PASS' if b['origin_rule_ok'] else 'FLAG'}</span></td></tr>"
        for b in bills_summary["bills"]
    )

    # Show up to 500 top findings in HTML (all rows live in results/faults.csv)
    fault_rows = "\n".join(
        f"<tr data-family='{html.escape(r['family'])}' data-kind='{html.escape(r['kind'])}'>"
        f"<td><a href='{html.escape(r.get('url', '#'))}' target='_blank'>{html.escape(r['title'])}</a></td>"
        f"<td><code>{html.escape(r['provision'])}</code></td>"
        f"<td><code>{html.escape(r['family'])}</code></td>"
        f"<td><span class='badge {'warn' if r['certainty'] != 'proved' else ''}'>{html.escape(r['certainty'])}</span></td>"
        f"<td>{html.escape(r['detail'])}<br><small style='color:#475569'>{html.escape(r['quote'])}</small></td></tr>"
        for r in faults[:500]
    )

    total_refs_proved = (
        summary["enacted_valid_refs_proved"]
        + summary["revised_valid_refs_proved"]
        + summary["live_bill_pdf_refs_proved"]
    )

    html_doc = f"""<!doctype html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <title>lean-irish-law — Formal Verification of Irish Law in Lean 4</title>
  <style>
    body {{ font-family: system-ui, -apple-system, sans-serif; max-width: 1200px; margin: 2rem auto; padding: 0 1.25rem; line-height: 1.5; color: #0f172a; background: #f8fafc; }}
    h1 {{ margin-bottom: 0.25rem; font-size: 2rem; }}
    .sub {{ color: #475569; margin-top: 0; font-size: 1.02rem; }}
    a {{ color: #0f5132; text-decoration: none; }}
    a:hover {{ text-decoration: underline; }}
    .grid {{ display: grid; grid-template-columns: repeat(auto-fit, minmax(175px, 1fr)); gap: 0.85rem; margin: 1.5rem 0; }}
    .card {{ border: 1px solid #e2e8f0; border-radius: 12px; padding: 1rem; background: #fff; box-shadow: 0 1px 3px rgba(0,0,0,0.04); }}
    .num {{ font-size: 1.85rem; font-weight: 800; color: #0f5132; letter-spacing: -0.02em; }}
    .lbl {{ font-size: 0.82rem; color: #475569; margin-top: 0.2rem; }}
    .fgrid {{ display: grid; grid-template-columns: repeat(auto-fit, minmax(320px, 1fr)); gap: 0.95rem; margin: 1.25rem 0 1.75rem; }}
    .fcard {{ border: 1px solid #cbd5e1; border-radius: 12px; padding: 1rem 1.1rem; background: #fff; }}
    .fcard h3 {{ margin: 0.4rem 0 0.35rem; font-size: 1rem; }}
    .fcard p {{ margin: 0; font-size: 0.88rem; color: #334155; }}
    .fmeta {{ display: flex; justify-content: space-between; align-items: center; font-size: 0.78rem; color: #64748b; font-weight: 600; }}
    .tabs {{ display: flex; gap: 0.5rem; margin: 1.5rem 0 1rem; flex-wrap: wrap; }}
    .tab {{ padding: 0.55rem 1rem; border: 1px solid #cbd5e1; border-radius: 8px; background: #fff; cursor: pointer; font-weight: 600; font-size: 0.88rem; }}
    .tab.active {{ background: #0f5132; color: #fff; border-color: #0f5132; }}
    .panel {{ display: none; }}
    .panel.active {{ display: block; }}
    table {{ width: 100%; border-collapse: collapse; margin-top: 0.75rem; font-size: 0.87rem; background: #fff; border-radius: 8px; overflow: hidden; }}
    th, td {{ border: 1px solid #e2e8f0; padding: 0.52rem 0.65rem; text-align: left; vertical-align: top; }}
    th {{ background: #f1f5f9; font-weight: 600; }}
    .badge {{ display: inline-block; padding: 0.15rem 0.5rem; border-radius: 999px; background: #d1e7dd; color: #0f5132; font-size: 0.75rem; font-weight: 700; white-space: nowrap; }}
    .badge.warn {{ background: #fef3c7; color: #92400e; }}
    .note {{ background: #fffbeb; border-left: 4px solid #f59e0b; padding: 0.75rem 1rem; margin: 1rem 0; font-size: 0.88rem; border-radius: 0 8px 8px 0; }}
    code {{ background: #f1f5f9; padding: 0.1rem 0.3rem; border-radius: 4px; font-size: 0.84em; }}
    .filter-bar {{ display: flex; gap: 0.65rem; align-items: center; margin-bottom: 0.6rem; flex-wrap: wrap; }}
    select, input[type="search"] {{ padding: 0.4rem 0.65rem; border-radius: 6px; border: 1px solid #cbd5e1; font-size: 0.88rem; }}
  </style>
</head>
<body>
  <h1>lean-irish-law</h1>
  <p class="sub">Formal verification of <strong>Bunreacht na hÉireann</strong>, all <strong>{summary['revised_acts_verified_in_lean']} consolidated LRC Revised Acts of Ireland</strong>, and <strong>live 2026 Oireachtas Bills</strong> in Lean 4.</p>
  <div class="note">
    <strong>Disclaimer:</strong> Research and engineering formalization built directly from official Irish State open data
    (<code>irishstatutebook.ie</code>, <code>revisedacts.lawreform.ie</code>, <code>api.oireachtas.ie</code>). Not legal advice or judicial authority.
  </div>

  <div class="grid">
    <div class="card"><div class="num">{summary['theorems_verified_zero_custom_axioms']:,}</div><div class="lbl">Zero-Axiom Lean Theorems</div></div>
    <div class="card"><div class="num">{summary['constitution_articles_bilingual']}/52</div><div class="lbl">Bunreacht Articles Covered</div></div>
    <div class="card"><div class="num">{summary['revised_acts_verified_in_lean']}</div><div class="lbl">Consolidated Acts Verified</div></div>
    <div class="card"><div class="num">{summary['revised_sections_verified']:,}</div><div class="lbl">Consolidated Sections</div></div>
    <div class="card"><div class="num">{total_refs_proved:,}</div><div class="lbl">Valid Cross-Refs Proved</div></div>
    <div class="card"><div class="num">{summary['revised_live_to_repealed_refs_proved']:,}</div><div class="lbl">Proved Live→Repealed Refs</div></div>
  </div>

  <h2>Featured Verified Findings</h2>
  <div class="fgrid">{featured_html}</div>

  <div class="tabs">
    <button class="tab active" onclick="showTab('findings', this)">All Findings ({len(faults):,})</button>
    <button class="tab" onclick="showTab('constitution', this)">Constitution Proofs ({len(CORE_THEOREMS)})</button>
    <button class="tab" onclick="showTab('revised', this)">All {summary['revised_acts_verified_in_lean']} Revised Acts</button>
    <button class="tab" onclick="showTab('bills', this)">Live 2026 Bill Linter ({len(pdf_bills_summary)} PDFs / {summary['live_bills_procedure_linted']} Bills)</button>
  </div>

  <div id="findings" class="panel active">
    <div class="filter-bar">
      <label for="fam">Family:</label>
      <select id="fam" onchange="filterFindings()">
        <option value="all">All ({len(faults):,})</option>
        <option value="wording">wording ({by_family.get('wording', 0):,})</option>
        <option value="outdated">outdated ({by_family.get('outdated', 0):,})</option>
        <option value="logic">logic ({by_family.get('logic', 0):,})</option>
        <option value="numbering">numbering ({by_family.get('numbering', 0):,})</option>
        <option value="reference">reference ({by_family.get('reference', 0):,})</option>
      </select>
      <input id="q" type="search" placeholder="Search Act, section, or quote..." oninput="filterFindings()" style="min-width:260px;">
      <small style="color:#64748b;">Showing top 500 in browser; all {len(faults):,} rows in <code>results/faults.csv</code>.</small>
    </div>
    <table id="findings-table">
      <thead><tr><th>Law</th><th>Provision</th><th>Family</th><th>Basis</th><th>Detail &amp; Excerpt</th></tr></thead>
      <tbody>{fault_rows}</tbody>
    </table>
  </div>

  <div id="constitution" class="panel">
    <table>
      <thead><tr><th>Lean Theorem</th><th>Provision</th><th>Verified Property</th><th>Axioms</th></tr></thead>
      <tbody>{thm_rows}</tbody>
    </table>
  </div>

  <div id="revised" class="panel">
    <p><small>Showing top 200 of {summary['revised_acts_verified_in_lean']} Revised Acts verified in Lean 4 (sorted by live→repealed refs, then section count). Full dataset in <code>results/summary.json</code> and <code>IeLaw/RevisedCorpus/Shard00..19.lean</code>.</small></p>
    <table>
      <thead><tr><th>Consolidated LRC Revised Act</th><th>Sections</th><th>Repealed</th><th>Valid Live Refs</th><th>Live→Repealed</th><th>Missing</th></tr></thead>
      <tbody>{rev_rows}</tbody>
    </table>
  </div>

  <div id="bills" class="panel">
    <h3>Live 2026 Bill PDF Cross-Reference Proofs (Pre-Enactment)</h3>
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
    function showTab(id, btn) {{
      document.querySelectorAll('.panel').forEach(p => p.classList.remove('active'));
      document.querySelectorAll('.tab').forEach(t => t.classList.remove('active'));
      document.getElementById(id).classList.add('active');
      btn.classList.add('active');
    }}
    function filterFindings() {{
      const fam = document.getElementById('fam').value;
      const q = document.getElementById('q').value.toLowerCase();
      document.querySelectorAll('#findings-table tbody tr').forEach(tr => {{
        const famOk = (fam === 'all' || tr.dataset.family === fam);
        const textOk = (!q || tr.innerText.toLowerCase().includes(q));
        tr.style.display = (famOk && textOk) ? '' : 'none';
      }});
    }}
  </script>
</body>
</html>
"""
    (RESULTS_DIR / "index.html").write_text(html_doc, encoding="utf-8")
    print(f"[audit] wrote results/faults.csv ({len(faults):,} rows), results/summary.json, results/index.html")


def main() -> None:
    acts_summary = json.loads((DATA_DIR / "generated_summary.json").read_text(encoding="utf-8"))
    revised_corpus = json.loads((DATA_DIR / "revised_corpus_summary.json").read_text(encoding="utf-8"))
    revised_thms = json.loads((DATA_DIR / "revised_corpus_theorems.json").read_text(encoding="utf-8"))
    bills_summary = json.loads((DATA_DIR / "bills" / "lint_summary.json").read_text(encoding="utf-8"))
    pdf_bills_summary = json.loads((DATA_DIR / "bills" / "pdf_lint_summary.json").read_text(encoding="utf-8"))
    pdf_bill_thms = json.loads((DATA_DIR / "bills" / "pdf_lint_theorems.json").read_text(encoding="utf-8"))
    logic_findings = json.loads((DATA_DIR / "logic_findings.json").read_text(encoding="utf-8"))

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
    export_results(axiom_map, acts_summary, revised_corpus, bills_summary, pdf_bills_summary, logic_findings)


if __name__ == "__main__":
    main()
