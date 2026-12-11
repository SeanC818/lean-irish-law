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

CORE_THEOREMS = [
    "IeLaw.Constitution.art12_4_1_texts_diverge_at_34",
    "IeLaw.Constitution.art12_4_1_primacy_excludes_34",
    "IeLaw.Constitution.amendment_tie_fails",
    "IeLaw.Constitution.ordinary_tie_approves",
    "IeLaw.Constitution.low_turnout_cannot_veto",
    "IeLaw.Constitution.majority_no_can_still_approve_ordinary_bill",
    "IeLaw.Constitution.moneyBill_cannot_be_referred_art26",
    "IeLaw.Constitution.no_fourth_escape_hatch_from_art26",
    "IeLaw.Constitution.art26_blocks_signing_while_pending",
    "IeLaw.Constitution.art26_repugnant_never_enacted",
    "IeLaw.Constitution.art26_upheld_confers_permanent_art34_3_3_immunity",
    "IeLaw.Constitution.ordinary_signing_window_5_to_7",
    "IeLaw.Constitution.art24_cannot_expire_before_90",
    "IeLaw.Constitution.amendment_requires_dail_and_majority",
    "IeLaw.Constitution.art14_commission_survives_single_vacancy",
    "IeLaw.Constitution.art45_never_cognisable",
    "IeLaw.Constitution.moneyBill_certificate_may_diverge_from_substance",
    "IeLaw.Constitution.Corpus.article_count_exact",
    "IeLaw.Constitution.Corpus.all_articles_have_both_languages",
]


def check_axioms(extra_theorems: list[str]) -> dict[str, list[str]]:
    all_thms = CORE_THEOREMS + extra_theorems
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


def export_results(axiom_map: dict[str, list[str]], acts_summary: list[dict]) -> None:
    RESULTS_DIR.mkdir(parents=True, exist_ok=True)
    cons_data = json.loads((DATA_DIR / "constitution" / "bunreacht.json").read_text(encoding="utf-8"))

    faults: list[dict] = []
    # Add bilingual divergence finding for Art. 12.4.1°
    faults.append(
        {
            "corpus": "bunreacht",
            "title": "Bunreacht na hÉireann",
            "provision": "Art. 12.4.1°",
            "family": "wording",
            "kind": "bilingual_text_divergence",
            "certainty": "proved",
            "detail": "English 'reached his thirty-fifth year' admits age 34; Irish 'cúig bliana tríochad slán' requires 35 completed years (Irish prevails under Art. 25.5.4°).",
            "quote": "has reached his thirty-fifth year of age / ag a bhfuil cúig bliana tríochad slán",
        }
    )

    for act in acts_summary:
        for nf in act["numbering_faults"]:
            faults.append(
                {
                    "corpus": act["slug"],
                    "title": act["title"],
                    "provision": nf["provision"],
                    "family": nf["family"],
                    "kind": nf["kind"],
                    "certainty": nf["basis"],
                    "detail": nf["detail"],
                    "quote": "",
                }
            )
        for fr in act["flagged_refs"]:
            target = f"s.{fr['target_section']}" + (f"({fr['target_subsection']})" if fr["target_subsection"] else "")
            faults.append(
                {
                    "corpus": act["slug"],
                    "title": act["title"],
                    "provision": f"s.{fr['source_section']}",
                    "family": "reference",
                    "kind": "unresolved_internal_reference_candidate",
                    "certainty": "proved",
                    "detail": f"Internal citation to {target} did not resolve against parsed enacted section/subsection index.",
                    "quote": fr["quote"],
                }
            )

    # Write CSV
    csv_path = RESULTS_DIR / "faults.csv"
    fieldnames = ["corpus", "title", "provision", "family", "kind", "certainty", "detail", "quote"]
    with csv_path.open("w", newline="", encoding="utf-8") as f:
        writer = csv.DictWriter(f, fieldnames=fieldnames)
        writer.writeheader()
        writer.writerows(faults)

    summary = {
        "constitution_articles_bilingual": cons_data["article_count"],
        "acts_checked": len(acts_summary),
        "sections_checked": sum(a["sections"] for a in acts_summary),
        "valid_internal_refs_proved": sum(a["valid_refs"] for a in acts_summary),
        "flagged_findings_total": len(faults),
        "theorems_verified_zero_custom_axioms": len(axiom_map),
        "acts": [
            {
                "slug": a["slug"],
                "title": a["title"],
                "sections": a["sections"],
                "valid_refs": a["valid_refs"],
                "flagged_refs": len(a["flagged_refs"]),
            }
            for a in acts_summary
        ],
    }
    (RESULTS_DIR / "summary.json").write_text(json.dumps(summary, indent=2), encoding="utf-8")

    # Simple static HTML demo report
    rows_html = "\n".join(
        f"<tr><td>{html.escape(r['title'])}</td><td><code>{html.escape(r['provision'])}</code></td>"
        f"<td>{html.escape(r['family'])}</td><td><span class='badge'>{html.escape(r['certainty'])}</span></td>"
        f"<td>{html.escape(r['detail'])}<br><small>{html.escape(r['quote'])}</small></td></tr>"
        for r in faults[:100]
    )
    html_doc = f"""<!doctype html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <title>lean-irish-law — Verification Report</title>
  <style>
    body {{ font-family: system-ui, -apple-system, sans-serif; max-width: 1000px; margin: 2rem auto; padding: 0 1rem; line-height: 1.5; color: #111; }}
    .grid {{ display: grid; grid-template-columns: repeat(auto-fit, minmax(180px, 1fr)); gap: 1rem; margin: 1.5rem 0; }}
    .card {{ border: 1px solid #ddd; border-radius: 10px; padding: 1rem; background: #fafafa; }}
    .num {{ font-size: 1.8rem; font-weight: 700; color: #0f5132; }}
    table {{ width: 100%; border-collapse: collapse; margin-top: 1rem; font-size: 0.92rem; }}
    th, td {{ border: 1px solid #e5e5e5; padding: 0.55rem; text-align: left; vertical-align: top; }}
    th {{ background: #f4f4f4; }}
    .badge {{ display: inline-block; padding: 0.15rem 0.45rem; border-radius: 999px; background: #d1e7dd; color: #0f5132; font-size: 0.8rem; font-weight: 600; }}
    .note {{ background: #fff8e1; border-left: 4px solid #f59e0b; padding: 0.75rem 1rem; margin: 1rem 0; }}
  </style>
</head>
<body>
  <h1>lean-irish-law — Lean 4 Verification Report</h1>
  <div class="note">
    <strong>Disclaimer:</strong> Research and engineering formalization of official Irish legislative texts
    from <code>irishstatutebook.ie</code> and <code>api.oireachtas.ie</code>. Not legal advice.
  </div>
  <div class="grid">
    <div class="card"><div class="num">{summary['constitution_articles_bilingual']}</div><div>Bilingual Bunreacht Articles</div></div>
    <div class="card"><div class="num">{summary['theorems_verified_zero_custom_axioms']}</div><div>Zero-Axiom Lean Theorems</div></div>
    <div class="card"><div class="num">{summary['sections_checked']}</div><div>eISB Act Sections Parsed</div></div>
    <div class="card"><div class="num">{summary['valid_internal_refs_proved']}</div><div>Proved Valid Cross-Refs</div></div>
    <div class="card"><div class="num">{summary['flagged_findings_total']}</div><div>Flagged Findings</div></div>
  </div>
  <h2>Flagged Findings (first 100)</h2>
  <table>
    <thead><tr><th>Law</th><th>Provision</th><th>Family</th><th>Basis</th><th>Detail &amp; Excerpt</th></tr></thead>
    <tbody>{rows_html}</tbody>
  </table>
</body>
</html>
"""
    (RESULTS_DIR / "index.html").write_text(html_doc, encoding="utf-8")
    print(f"[audit] wrote results/faults.csv ({len(faults)} rows), results/summary.json, results/index.html")


def main() -> None:
    acts_summary = json.loads((DATA_DIR / "generated_summary.json").read_text(encoding="utf-8"))
    extra = []
    for a in acts_summary:
        m = a["module"]
        extra.extend(
            [
                f"{m}.unique_section_numbers",
                f"{m}.valid_refs_checked",
                f"{m}.flagged_refs_all_fail",
            ]
        )
    axiom_map = check_axioms(extra)
    export_results(axiom_map, acts_summary)


if __name__ == "__main__":
    main()
