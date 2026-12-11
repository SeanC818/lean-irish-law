#!/usr/bin/env python3
"""Audit Lean axioms (zero custom axioms gate) and export results CSV/JSON/HTML."""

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
    ("IeLaw.Constitution.art12_4_1_texts_diverge_at_34", "Art. 12.4.1°", "English 'reached his thirty-fifth year' admits age 34 while Irish excludes 34."),
    ("IeLaw.Constitution.art12_4_1_primacy_excludes_34", "Art. 25.5.4°", "Under Irish-text primacy, a 34-year-old is ineligible for President."),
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
        raise RuntimeError(f"Missing axiom check output for: {missing}")

    print(f"[audit] verified #print axioms on {len(all_thms)} theorems (0 custom axioms, 0 sorry)")
    return axiom_map


def export_results(
    axiom_map: dict[str, list[str]],
    acts_summary: list[dict],
    revised_summary: list[dict],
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
            "provision": "Arts. 26.2.1° & 27.6°",
            "family": "logic",
            "kind": "procedural_deadline_tension",
            "certainty": "proved",
            "detail": "Art. 26 allows 60 days for Supreme Court clearance while Art. 27.6 specifies an 11-day signing deadline from deemed passage after a rejected petition.",
            "quote": "not later than sixty days after the date of such reference vs. within eleven days",
        },
    ]
    faults.extend(logic_findings)

    # Sort so wording/outdated/logic/missing show first alongside repealed refs
    priority = {"logic": 0, "wording": 1, "outdated": 2, "numbering": 3, "reference": 4}
    faults.sort(key=lambda r: (priority.get(r["family"], 9), 0 if r["kind"] == "cites_missing_section" else 1, r["title"]))

    csv_path = RESULTS_DIR / "faults.csv"
    fieldnames = ["corpus", "title", "provision", "family", "kind", "certainty", "detail", "quote"]
    with csv_path.open("w", newline="", encoding="utf-8") as f:
        writer = csv.DictWriter(f, fieldnames=fieldnames)
        writer.writeheader()
        writer.writerows(faults)

    by_family: dict[str, int] = {}
    for f in faults:
        by_family[f["family"]] = by_family.get(f["family"], 0) + 1

    summary = {
        "theorems_verified_zero_custom_axioms": len(axiom_map),
        "constitution_articles_bilingual": cons_data["article_count"],
        "enacted_acts_checked": len(acts_summary),
        "enacted_sections_checked": sum(a["sections"] for a in acts_summary),
        "enacted_valid_refs_proved": sum(a["valid_refs"] for a in acts_summary),
        "revised_acts_checked": len(revised_summary),
        "revised_sections_checked": sum(a["sections"] for a in revised_summary),
        "revised_repealed_sections": sum(a["repealed_sections"] for a in revised_summary),
        "revised_valid_refs_proved": sum(a["valid_refs"] for a in revised_summary),
        "revised_broken_refs_proved": sum(a["broken_refs"] for a in revised_summary),
        "live_bills_procedure_linted": bills_summary["total_bills_linted"],
        "live_bill_pdfs_linted": len(pdf_bills_summary),
        "live_bill_pdf_refs_proved": sum(b["valid_ref_count"] for b in pdf_bills_summary),
        "total_findings": len(faults),
        "findings_by_family": by_family,
    }
    (RESULTS_DIR / "summary.json").write_text(json.dumps(summary, indent=2), encoding="utf-8")

    thm_rows = "\n".join(
        f"<tr><td><code>{html.escape(name.split('.')[-1])}</code></td><td>{html.escape(ref)}</td>"
        f"<td>{html.escape(desc)}</td><td><span class='badge'>0 custom axioms</span></td></tr>"
        for name, ref, desc in CORE_THEOREMS
    )

    rev_rows = "\n".join(
        f"<tr><td><a href='{html.escape(a['url'])}' target='_blank'>{html.escape(a['title'])}</a></td>"
        f"<td>{a['sections']:,}</td><td>{a['repealed_sections']}</td>"
        f"<td><strong>{a['valid_refs']:,}</strong> proved</td>"
        f"<td><span class='badge {'warn' if a['broken_refs'] else ''}'>{a['broken_refs']} proved</span></td></tr>"
        for a in revised_summary
    )

    act_rows = "\n".join(
        f"<tr><td><a href='{html.escape(a['url'])}' target='_blank'>{html.escape(a['title'])}</a></td>"
        f"<td>{a['sections']:,}</td><td><span class='badge'>{'1..N proved' if a['sequential'] else 'checked'}</span></td>"
        f"<td><strong>{a['valid_refs']:,}</strong> proved</td><td>{len(a['flagged_refs'])}</td></tr>"
        for a in acts_summary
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

    fault_rows = "\n".join(
        f"<tr data-family='{html.escape(r['family'])}'><td>{html.escape(r['title'])}</td>"
        f"<td><code>{html.escape(r['provision'])}</code></td>"
        f"<td><code>{html.escape(r['family'])}</code></td>"
        f"<td><span class='badge {'warn' if r['certainty'] != 'proved' else ''}'>{html.escape(r['certainty'])}</span></td>"
        f"<td>{html.escape(r['detail'])}<br><small style='color:#475569'>{html.escape(r['quote'])}</small></td></tr>"
        for r in faults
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
  <title>lean-irish-law — Formal Verification Dashboard</title>
  <style>
    body {{ font-family: system-ui, -apple-system, sans-serif; max-width: 1160px; margin: 2rem auto; padding: 0 1.25rem; line-height: 1.5; color: #111; background: #fcfcfd; }}
    h1 {{ margin-bottom: 0.25rem; }}
    .sub {{ color: #555; margin-top: 0; }}
    .grid {{ display: grid; grid-template-columns: repeat(auto-fit, minmax(175px, 1fr)); gap: 0.85rem; margin: 1.5rem 0; }}
    .card {{ border: 1px solid #e2e8f0; border-radius: 10px; padding: 1rem; background: #fff; box-shadow: 0 1px 2px rgba(0,0,0,0.03); }}
    .num {{ font-size: 1.8rem; font-weight: 700; color: #0f5132; }}
    .lbl {{ font-size: 0.84rem; color: #475569; }}
    .tabs {{ display: flex; gap: 0.5rem; margin: 1.5rem 0 1rem; flex-wrap: wrap; }}
    .tab {{ padding: 0.5rem 0.95rem; border: 1px solid #cbd5e1; border-radius: 8px; background: #fff; cursor: pointer; font-weight: 600; font-size: 0.88rem; }}
    .tab.active {{ background: #0f5132; color: #fff; border-color: #0f5132; }}
    .panel {{ display: none; }}
    .panel.active {{ display: block; }}
    table {{ width: 100%; border-collapse: collapse; margin-top: 0.75rem; font-size: 0.88rem; background: #fff; }}
    th, td {{ border: 1px solid #e2e8f0; padding: 0.5rem 0.65rem; text-align: left; vertical-align: top; }}
    th {{ background: #f8fafc; }}
    .badge {{ display: inline-block; padding: 0.15rem 0.5rem; border-radius: 999px; background: #d1e7dd; color: #0f5132; font-size: 0.76rem; font-weight: 600; white-space: nowrap; }}
    .badge.warn {{ background: #fef3c7; color: #92400e; }}
    .note {{ background: #fffbeb; border-left: 4px solid #f59e0b; padding: 0.75rem 1rem; margin: 1rem 0; font-size: 0.88rem; }}
    code {{ background: #f1f5f9; padding: 0.1rem 0.3rem; border-radius: 4px; font-size: 0.84em; }}
    .filter-bar {{ display: flex; gap: 0.5rem; align-items: center; margin-bottom: 0.5rem; }}
    select {{ padding: 0.35rem 0.6rem; border-radius: 6px; border: 1px solid #cbd5e1; }}
  </style>
</head>
<body>
  <h1>lean-irish-law</h1>
  <p class="sub">End-to-end Lean 4 formal verification of Bunreacht na hÉireann, consolidated LRC Revised Acts, eISB Acts, and live 2026 Oireachtas Bills.</p>
  <div class="note">
    <strong>Disclaimer:</strong> Research and software-engineering formalization built directly from official Irish State open data
    (<code>irishstatutebook.ie</code>, <code>revisedacts.lawreform.ie</code>, and <code>api.oireachtas.ie</code>). Not legal advice or judicial authority.
  </div>
  <div class="grid">
    <div class="card"><div class="num">{summary['theorems_verified_zero_custom_axioms']}</div><div class="lbl">Zero-Axiom Lean Theorems</div></div>
    <div class="card"><div class="num">{summary['constitution_articles_bilingual']}</div><div class="lbl">Bilingual Bunreacht Articles</div></div>
    <div class="card"><div class="num">{summary['revised_sections_checked']:,}</div><div class="lbl">Consolidated Revised Sections</div></div>
    <div class="card"><div class="num">{total_refs_proved:,}</div><div class="lbl">Total Valid Cross-Refs Proved</div></div>
    <div class="card"><div class="num">{summary['revised_broken_refs_proved']}</div><div class="lbl">Proved Broken/Repealed Refs</div></div>
    <div class="card"><div class="num">{summary['live_bills_procedure_linted']}</div><div class="lbl">Live 2026 Bills Linted</div></div>
  </div>

  <div class="tabs">
    <button class="tab active" onclick="showTab('findings', this)">Real Law Findings ({len(faults)})</button>
    <button class="tab" onclick="showTab('revised', this)">Consolidated Revised Acts ({len(revised_summary)})</button>
    <button class="tab" onclick="showTab('constitution', this)">Constitution Proofs ({len(CORE_THEOREMS)})</button>
    <button class="tab" onclick="showTab('bills', this)">Live 2026 Bill Linter ({len(pdf_bills_summary)} PDFs / {summary['live_bills_procedure_linted']} Bills)</button>
    <button class="tab" onclick="showTab('acts', this)">Enacted eISB Acts ({len(acts_summary)})</button>
  </div>

  <div id="findings" class="panel active">
    <div class="filter-bar">
      <label for="fam">Filter family:</label>
      <select id="fam" onchange="filterFindings(this.value)">
        <option value="all">All ({len(faults)})</option>
        <option value="wording">wording ({by_family.get('wording', 0)})</option>
        <option value="outdated">outdated ({by_family.get('outdated', 0)})</option>
        <option value="logic">logic ({by_family.get('logic', 0)})</option>
        <option value="reference">reference ({by_family.get('reference', 0)})</option>
      </select>
    </div>
    <table id="findings-table">
      <thead><tr><th>Law</th><th>Provision</th><th>Family</th><th>Basis</th><th>Detail &amp; Excerpt</th></tr></thead>
      <tbody>{fault_rows}</tbody>
    </table>
  </div>

  <div id="revised" class="panel">
    <table>
      <thead><tr><th>Consolidated LRC Revised Act</th><th>Total Sections</th><th>Repealed</th><th>Valid Live Refs</th><th>Broken/Repealed Refs</th></tr></thead>
      <tbody>{rev_rows}</tbody>
    </table>
  </div>

  <div id="constitution" class="panel">
    <table>
      <thead><tr><th>Lean Theorem</th><th>Provision</th><th>Verified Property</th><th>Axioms</th></tr></thead>
      <tbody>{thm_rows}</tbody>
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

  <div id="acts" class="panel">
    <table>
      <thead><tr><th>Enacted Act (eISB XML)</th><th>Sections</th><th>Numbering</th><th>Internal Cross-Refs</th><th>Flagged</th></tr></thead>
      <tbody>{act_rows}</tbody>
    </table>
  </div>

  <script>
    function showTab(id, btn) {{
      document.querySelectorAll('.panel').forEach(p => p.classList.remove('active'));
      document.querySelectorAll('.tab').forEach(t => t.classList.remove('active'));
      document.getElementById(id).classList.add('active');
      btn.classList.add('active');
    }}
    function filterFindings(fam) {{
      document.querySelectorAll('#findings-table tbody tr').forEach(tr => {{
        tr.style.display = (fam === 'all' || tr.dataset.family === fam) ? '' : 'none';
      }});
    }}
  </script>
</body>
</html>
"""
    (RESULTS_DIR / "index.html").write_text(html_doc, encoding="utf-8")
    print(f"[audit] wrote results/faults.csv ({len(faults)} rows), results/summary.json, results/index.html")


def main() -> None:
    acts_summary = json.loads((DATA_DIR / "generated_summary.json").read_text(encoding="utf-8"))
    revised_summary = json.loads((DATA_DIR / "revised_summary.json").read_text(encoding="utf-8"))
    bills_summary = json.loads((DATA_DIR / "bills" / "lint_summary.json").read_text(encoding="utf-8"))
    pdf_bills_summary = json.loads((DATA_DIR / "bills" / "pdf_lint_summary.json").read_text(encoding="utf-8"))
    pdf_bill_thms = json.loads((DATA_DIR / "bills" / "pdf_lint_theorems.json").read_text(encoding="utf-8"))
    logic_findings = json.loads((DATA_DIR / "logic_findings.json").read_text(encoding="utf-8"))

    extra = list(pdf_bill_thms)
    if bills_summary["failing_origination"] == 0:
        extra.append("IeLaw.Bills.LiveLint.all_live_bills_pass_origination")
    else:
        extra.append("IeLaw.Bills.LiveLint.live_bills_passing_origination_count")

    for a in acts_summary:
        m = a["module"]
        if a["sequential"]:
            extra.append(f"{m}.sequential_section_numbers")
        extra.extend([f"{m}.valid_refs_checked", f"{m}.flagged_refs_all_fail"])

    for r in revised_summary:
        m = r["module"]
        extra.extend([f"{m}.valid_refs_checked", f"{m}.broken_refs_proved"])

    axiom_map = check_axioms(extra)
    export_results(axiom_map, acts_summary, revised_summary, bills_summary, pdf_bills_summary, logic_findings)


if __name__ == "__main__":
    main()
