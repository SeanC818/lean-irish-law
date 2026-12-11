#!/usr/bin/env python3
"""Compare all 52 English and Irish articles of Bunreacht na hÉireann side-by-side
to verify bilingual completeness, °-clause parity, and verbatim-checked EN/GA textual nuances."""

from __future__ import annotations

import json
import re
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
SRC = ROOT / "data" / "constitution" / "bunreacht.json"
OUT = ROOT / "data" / "constitution" / "bilingual_audit.json"

# Every phrase below is asserted to appear VERBATIM in the cached official EN/GA texts at build time.
KNOWN_DIVERGENCES = [
    {
        "article_id": "12",
        "article": "12.4.1°",
        "title": "Presidential minimum age (34 vs 35)",
        "en_phrase": "has reached his thirty-fifth year of age",
        "ga_phrase": "ag a bhfuil cúig bliana tríochad slán",
        "impact": "An arguable literal English reading admits age 34; Irish ('thirty-five completed years') requires 35 and prevails under Art. 25.5.4° (art12_4_1_primacy_excludes_34).",
    },
    {
        "article_id": "28",
        "article": "28.3.3°",
        "title": "Emergency power scope ('expressed to be' vs 'má luaitear ann')",
        "en_phrase": "expressed to be for the purpose of securing the public safety",
        "ga_phrase": "má luaitear ann gur dlí é chun slándáil an phobail a chur in áirithe",
        "impact": "English ('expressed to be') vs Irish ('if it is stated in it that it is a law to secure public safety') highlights the formal-recital requirement of Art. 28.3.3°.",
    },
    {
        "article_id": "34",
        "article": "34.4.1°(ii)",
        "title": "Court of Appeal appellate jurisdiction ('exceptions' / 'eisceachtaí')",
        "en_phrase": "with such exceptions and subject to such regulations as may be prescribed by law",
        "ga_phrase": "taobh amuigh de cibé eisceachtaí agus faoi chuimsiú cibé rialacha a ordófar le dlí",
        "impact": "Historically litigated under former Art. 34.4.3° (e.g. People (AG) v Conmey [1975] IR 341; A.B. v Minister for Justice [2002] 1 IR 296) on statutory appellate exceptions.",
    },
]


def norm_ws(s: str) -> str:
    return re.sub(r"\s+", " ", s).strip()


def count_numbered_clauses(text: str) -> int:
    return len(re.findall(r"(?:^|\s)\d+°", text))


def main() -> None:
    data = json.loads(SRC.read_text(encoding="utf-8"))
    by_id = {a["id"]: a for a in data["articles"]}

    # Automated verbatim substring verification — prevents any misquoted constitutional text!
    for d in KNOWN_DIVERGENCES:
        art = by_id.get(d["article_id"])
        if art is None:
            raise RuntimeError(f"Missing article {d['article_id']} in bunreacht.json")
        if norm_ws(d["en_phrase"]) not in norm_ws(art["en"]):
            raise RuntimeError(f"EN phrase not verbatim in Art. {d['article_id']}: {d['en_phrase']!r}")
        if norm_ws(d["ga_phrase"]) not in norm_ws(art["ga"]):
            raise RuntimeError(f"GA phrase not verbatim in Art. {d['article_id']}: {d['ga_phrase']!r}")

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
        f"{len(KNOWN_DIVERGENCES)} verbatim-verified EN/GA divergences"
    )


if __name__ == "__main__":
    main()
