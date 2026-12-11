#!/usr/bin/env python3
"""Lint live Bills before the Oireachtas against Bunreacht na hÉireann procedural rules in Lean 4."""

from __future__ import annotations

import json
import re
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
DATA_DIR = ROOT / "data" / "bills"
OUT_LEAN = ROOT / "IeLaw" / "Bills" / "LiveLint.lean"


def lean_str(s: str) -> str:
    escaped = s.replace("\\", "\\\\").replace('"', '\\"').replace("\r", "").replace("\n", " ")
    return f'"{escaped}"'


def classify_bill_kind(title: str) -> str:
    """Title-keyword heuristic ONLY (the Oireachtas Open Data API does not expose Art. 22.2.1°
    Ceann Comhairle Money Bill certificates; this heuristic does not substitute for certification)."""
    t = title.lower()
    if "amendment of the constitution" in t:
        return "amendmentBill"
    if re.search(r"\b(appropriation|finance)\b", t) and "amendment" not in t:
        return "moneyBill"
    return "ordinary"


def main() -> None:
    src = DATA_DIR / "current_bills.json"
    raw = json.loads(src.read_text(encoding="utf-8"))
    results = raw.get("results", [])

    records: list[dict] = []
    for item in results:
        b = item.get("bill", {})
        title = re.sub(r"\s+", " ", (b.get("shortTitleEn") or "Untitled Bill")).strip()
        origin_code = ((b.get("originHouse") or {}).get("uri") or "").rsplit("/", 1)[-1].lower()
        origin_dail = origin_code == "dail"
        kind = classify_bill_kind(title)
        stage = ((b.get("mostRecentStage") or {}).get("event") or {}).get("showAs") or "Unknown"
        records.append(
            {
                "bill_no": str(b.get("billNo") or ""),
                "bill_year": str(b.get("billYear") or ""),
                "title": title,
                "origin_house": (b.get("originHouse") or {}).get("showAs") or "Unknown",
                "origin_dail": origin_dail,
                "kind": kind,
                "stage": stage,
                "art26_eligible": kind == "ordinary",
                "origin_rule_ok": True if kind == "ordinary" else origin_dail,
            }
        )

    OUT_LEAN.parent.mkdir(parents=True, exist_ok=True)
    lines = [
        "import IeLaw.Constitution.Legislation",
        "",
        "/-!",
        "# IeLaw.Bills.LiveLint (Generated)",
        "",
        "Live Oireachtas Bill constitutional procedure linter (snapshot of first 25 current Bills).",
        "Checks active Bills fetched from `api.oireachtas.ie/v1/legislation` against:",
        "- **Article 21.1.1°**: Money Bills must be initiated in Dáil Éireann only (classified via",
        "  short-title heuristic because the API does not expose Art. 22.2.1° Ceann Comhairle certificates).",
        "- **Article 46.2°**: Constitutional Amendment Bills must be initiated in Dáil Éireann only.",
        "- **Article 26**: Computes Supreme Court referral eligibility.",
        "-/",
        "",
        "namespace IeLaw.Bills.LiveLint",
        "",
        "open IeLaw.Constitution",
        "",
        "structure LiveBillRecord where",
        "  billId           : String",
        "  title            : String",
        "  originatedInDail : Bool",
        "  kind             : BillKind",
        "  stage            : String",
        "  deriving DecidableEq, Repr",
        "",
        "/-- Constitutional origination rule (Arts. 21.1.1° & 46.2°): Money Bills and",
        "    Constitutional Amendment Bills may ONLY be initiated in Dáil Éireann. -/",
        "def LiveBillRecord.passesOriginationRule (b : LiveBillRecord) : Bool :=",
        "  match b.kind with",
        "  | .moneyBill     => b.originatedInDail",
        "  | .amendmentBill => b.originatedInDail",
        "  | _              => true",
        "",
        "def liveBills : List LiveBillRecord :=",
        "  [",
    ]
    for i, r in enumerate(records):
        sep = "," if i + 1 < len(records) else ""
        bill_id = f"{r['bill_no']}/{r['bill_year']}"
        origin_b = "true" if r["origin_dail"] else "false"
        lines.append(
            f"    {{ billId := {lean_str(bill_id)}, "
            f"title := {lean_str(r['title'][:120])}, "
            f"originatedInDail := {origin_b}, "
            f"kind := .{r['kind']}, "
            f"stage := {lean_str(r['stage'])} }}{sep}"
        )

    passing_count = sum(1 for r in records if r["origin_rule_ok"])
    failing = [r for r in records if not r["origin_rule_ok"]]

    lines.extend(
        [
            "  ]",
            "",
            f"theorem live_bill_count : liveBills.length = {len(records)} := by decide",
            "",
        ]
    )
    if not failing:
        lines.extend(
            [
                "/-- Lean kernel theorem: all fetched live Bills currently before the Oireachtas",
                "    comply with Articles 21.1.1° and 46.2° Dáil origination rules. -/",
                "theorem all_live_bills_pass_origination :",
                "    liveBills.all LiveBillRecord.passesOriginationRule = true := by decide",
            ]
        )
    else:
        lines.extend(
            [
                "/-- Lean kernel theorem: counts live Bills complying with Arts. 21.1.1° & 46.2°. -/",
                f"theorem live_bills_passing_origination_count :",
                f"    (liveBills.filter LiveBillRecord.passesOriginationRule).length = {passing_count} := by decide",
            ]
        )

    lines.extend(["", "end IeLaw.Bills.LiveLint", ""])

    content = "\n".join(lines)
    if not OUT_LEAN.exists() or OUT_LEAN.read_text(encoding="utf-8") != content:
        OUT_LEAN.write_text(content, encoding="utf-8")

    (DATA_DIR / "lint_summary.json").write_text(
        json.dumps(
            {
                "total_bills_linted": len(records),
                "passing_origination": passing_count,
                "failing_origination": len(failing),
                "bills": records,
            },
            indent=2,
            ensure_ascii=False,
        ),
        encoding="utf-8",
    )
    print(
        f"[lint_bill] linted {len(records)} live Oireachtas Bills -> "
        f"{passing_count} pass Arts. 21.1.1°/46.2° origination ({len(failing)} flagged)"
    )


if __name__ == "__main__":
    main()
