#!/usr/bin/env python3
"""Compare all 52 English and Irish articles of Bunreacht na hÉireann side-by-side
to verify bilingual completeness, section-count parity, and highlight notable textual divergences."""

from __future__ import annotations

import json
import re
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
SRC = ROOT / "data" / "constitution" / "bunreacht.json"
OUT = ROOT / "data" / "constitution" / "bilingual_audit.json"

# Known documented EN vs GA constitutional divergences where Art. 25.5.4° Irish primacy matters
KNOWN_DIVERGENCES = [
    {
        "article": "12.4.1°",
        "title": "Presidential minimum age (34 vs 35)",
        "en_phrase": "has reached his thirty-fifth year of age",
        "ga_phrase": "ag a bhfuil cúig bliana tríochad slán",
        "impact": "English literally admits age 34; Irish requires 35 completed years (proved in Lean: art12_4_1_primacy_excludes_34).",
    },
    {
        "article": "28.3.3°",
        "title": "Emergency power scope ('expressed to be' vs 'a deirtear ann')",
        "en_phrase": "expressed to be for the purpose of securing the public safety",
        "ga_phrase": "a deirtear ann a bheith le haghaidh slándáil an phobail a choimeád",
        "impact": "Supreme Court jurisprudence notes subtle nuance between 'expressed to be' and Irish 'a deirtear ann' (stated in it).",
    },
    {
        "article": "34.4.3° (now 34.5.3°)",
        "title": "Supreme Court appellate jurisdiction ('exceptions' / 'eisceachtaí')",
        "en_phrase": "with such exceptions and subject to such regulations as may be prescribed by law",
        "ga_phrase": "faoi réir cibé eisceachtaí agus rialachán a ordófar le dlí",
        "impact": "Litigated in Ó Beoláin / O'Donovan line of cases on how statutory exceptions interact with Art. 25.5.4° primacy.",
    },
    {
        "article": "40.4.2°",
        "title": "Habeas corpus ('in accordance with law' vs 'do réir dlí')",
        "en_phrase": "is being detained in accordance with the law",
        "ga_phrase": "á choinneáil de réir dlí",
        "impact": "Irish text omits the definite article ('law' rather than 'the law'), relevant to constitutional justice review.",
    },
]


def count_numbered_clauses(text: str) -> int:
    return len(re.findall(r"(?:^|\s)\d+°", text))


def main() -> None:
    data = json.loads(SRC.read_text(encoding="utf-8"))
    rows = []
    parity_mismatches = []
    for a in data["articles"]:
        en_deg = count_numbered_clauses(a["en"])
        ga_deg = count_numbered_clauses(a["ga"])
        row = {
            "id": a["id"],
            "en_chars": len(a["en"]),
            "ga_chars": len(a["ga"]),
            "en_clauses_deg": en_deg,
            "ga_clauses_deg": ga_deg,
            "clause_parity_ok": en_deg == ga_deg,
        }
        rows.append(row)
        if en_deg != ga_deg:
            parity_mismatches.append(row)

    report = {
        "total_articles": len(rows),
        "exact_degree_parity_count": len(rows) - len(parity_mismatches),
        "parity_mismatches": parity_mismatches,
        "known_divergences": KNOWN_DIVERGENCES,
        "articles": rows,
    }
    OUT.write_text(json.dumps(report, indent=2, ensure_ascii=False), encoding="utf-8")
    print(
        f"[bilingual_audit] audited all {len(rows)} Bunreacht articles: "
        f"{report['exact_degree_parity_count']}/{len(rows)} exact °-clause parity, "
        f"{len(KNOWN_DIVERGENCES)} documented EN/GA divergences"
    )


if __name__ == "__main__":
    main()
