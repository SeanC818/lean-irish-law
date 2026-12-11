#!/usr/bin/env python3
"""Scan ALL consolidated LRC Revised Acts (587 Acts, 35,000+ sections) for:
1. Reference candidates: live in-force sections citing REPEALED or MISSING sections
   (strictly separating transitional saving clauses into `data/transitional_savings.json`)
2. Numbering anomalies: duplicate section/rule designations in live consolidated Acts
3. Logic patterns: self-negating applicability, circular self-reference, reversed bounds
4. Wording anomalies in LRC consolidated text: repeated consecutive words
   (distinguishing clean prose slips from LRC `]` amendment-splice artifacts)
5. Historical pre-euro punt (£) text (exported separately to `data/unconverted_punt.json`;
   legally converted by EMU Act 1998 & Fines Act 2010, so NOT counted as legal defects).
"""

from __future__ import annotations

import json
import re
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
REVISED_DIR = ROOT / "data" / "revised"
OUT_PATH = ROOT / "data" / "logic_findings.json"
OUT_SAVINGS = ROOT / "data" / "transitional_savings.json"
OUT_PUNT = ROOT / "data" / "unconverted_punt.json"

REPEATED_WORD_RE = re.compile(
    r"\b(the|of|to|in|or|and|shall|be|a|an|any|for|by|with|under|this)\s+\1\b",
    re.IGNORECASE,
)

SELF_NEG_SUB_RE = re.compile(
    r"(?:to\s+whom|to\s+which|where)\s+subsection\s+\((\d+[A-Za-z]?)\)\s+(?:of\s+this\s+section\s+)?does\s+not\s+apply",
    re.IGNORECASE,
)

SELF_SUBJ_SUB_RE = re.compile(
    r"\bsubject\s+to\s+subsection\s+\((\d+[A-Za-z]?)\)(?!\s*\([a-z]+\))",
    re.IGNORECASE,
)

REVERSED_BOUND_RE = re.compile(
    r"\bnot\s+less\s+than\s+(\d+)\s+(days?|months?|years?|weeks?|hours?)\s+(?:and|nor)\s+not\s+(?:more|greater)\s+than\s+(\d+)\s+\2\b",
    re.IGNORECASE,
)

PUNT_RE = re.compile(r"£\s*\d[\d,]*(?:\.\d+)?")
IRISH_PROPER_AN_RE = re.compile(r"\ban\s+An\s+[A-ZÁÉÍÓÚ]")

# Explicit transitional / saving / historical reference wording (excluded from dangling-ref count)
SAVING_REPEAL_RE = re.compile(
    r"\b(?:"
    r"notwithstanding\s+(?:the\s+)?repeal|"
    r"despite\s+(?:the\s+)?repeal|"
    r"prior\s+to\s+(?:its|the|such)\s+repeal|"
    r"before\s+(?:its|the|such)\s+repeal|"
    r"immediately\s+before\s+(?:the|that)\s+(?:commencement|repeal|dissolution|transfer|establishment|passing|operative)|"
    r"in\s+force\s+(?:immediately\s+)?before\s+(?:the|that)|"
    r"continue(?:s|d)?\s+to\s+(?:have\s+effect|apply|be\s+in\s+force)|"
    r"shall\s+continue\s+(?:in\s+force|to\s+apply|to\s+have\s+effect)|"
    r"has\s+not\s+yet\s+been\s+(?:determined|decided|completed|finalised)|"
    r"repealed\s+by\s+(?:this\s+Act|section)|"
    r"former\s+section|"
    r"as\s+it\s+stood\s+before|"
    r"transitional\s+provisions?|"
    r"saving\s+for"
    r")\b",
    re.IGNORECASE,
)


def sec_anchor_url(url: str, sec_num: str, in_schedule: bool = False) -> str:
    if in_schedule:
        return url
    if "revisedacts.lawreform.ie" in url and "#" not in url:
        return f"{url}#SEC{sec_num}"
    return url


def scan_revised_acts() -> tuple[list[dict], list[dict], list[dict]]:
    index_path = REVISED_DIR / "index.json"
    if not index_path.exists():
        return [], [], []
    index = json.loads(index_path.read_text(encoding="utf-8"))
    findings: list[dict] = []
    savings: list[dict] = []
    punt_rows: list[dict] = []

    for entry in index:
        act = json.loads((ROOT / entry["json"]).read_text(encoding="utf-8"))
        title = act["title"]
        slug = act["slug"]
        url = act["url"]

        status_map: dict[str, str] = {}
        repeal_notes: dict[str, str] = {}
        for s in act["sections"]:
            num = s["number"]
            if num not in status_map or s["status"] == "inForce":
                status_map[num] = s["status"]
            if s.get("repeal_note"):
                repeal_notes[num] = s["repeal_note"]

        for nf in act.get("numbering_faults", []):
            prov = nf["provision"]
            in_sched = bool(nf.get("in_schedule", False))
            sec_id = prov.lstrip("s.").strip()
            findings.append(
                {
                    "corpus": slug,
                    "title": title,
                    "url": sec_anchor_url(url, sec_id, in_schedule=in_sched),
                    "provision": prov,
                    "family": "numbering",
                    "kind": nf["kind"],
                    "certainty": "mechanical",
                    "detail": nf["detail"],
                    "quote": "",
                }
            )

        seen_rep_pairs: set[tuple[str, str]] = set()
        seen_sav_pairs: set[tuple[str, str]] = set()
        seen_miss_pairs: set[tuple[str, str]] = set()

        for s in act["sections"]:
            if s["status"] != "inForce":
                continue
            sec_num = s["number"]
            sec_url = sec_anchor_url(url, sec_num)
            text = s.get("text", "")
            is_amending = bool(
                s.get("is_amending", False)
                or re.match(r"^(?:Amendment|Amendments|Insertion|Substitution|Repeal|Revocation)\s+of\b", s.get("title", ""), re.I)
                or re.search(r"\b(?:Act\s+(?:of\s+)?\d{4}|Principal\s+Act)\s+is\s+(?:hereby\s+)?amended\b", text[:450], re.I)
            )

            # 1. Live references to REPEALED or MISSING sections (deduplicated per (src, tgt))
            for r in s["refs"]:
                tgt = r["target_section"]
                ctx = r.get("context", r["quote"])
                if tgt in status_map and status_map[tgt] == "repealed":
                    note = repeal_notes.get(tgt, "")
                    extra = f" ({note})" if note else ""
                    if SAVING_REPEAL_RE.search(ctx):
                        if (sec_num, tgt) in seen_sav_pairs:
                            continue
                        seen_sav_pairs.add((sec_num, tgt))
                        savings.append(
                            {
                                "corpus": slug,
                                "title": title,
                                "url": sec_url,
                                "provision": f"s.{sec_num}",
                                "family": "reference",
                                "kind": "transitional_saving_to_repealed",
                                "certainty": "graph_verified",
                                "detail": f"Transitional saving in s.{sec_num} referencing repealed s.{tgt}{extra}.",
                                "quote": r["quote"],
                            }
                        )
                    else:
                        if (sec_num, tgt) in seen_rep_pairs:
                            continue
                        seen_rep_pairs.add((sec_num, tgt))
                        findings.append(
                            {
                                "corpus": slug,
                                "title": title,
                                "url": sec_url,
                                "provision": f"s.{sec_num}",
                                "family": "reference",
                                "kind": "cites_repealed_section",
                                "certainty": "graph_verified",
                                "detail": f"In-force s.{sec_num} cites repealed s.{tgt}{extra}.",
                                "quote": r["quote"],
                            }
                        )
                elif tgt not in status_map:
                    if (sec_num, tgt) in seen_miss_pairs:
                        continue
                    seen_miss_pairs.add((sec_num, tgt))
                    findings.append(
                        {
                            "corpus": slug,
                            "title": title,
                            "url": sec_url,
                            "provision": f"s.{sec_num}",
                            "family": "reference",
                            "kind": "cites_missing_section",
                            "certainty": "candidate",
                            "detail": f"In-force s.{sec_num} cites s.{tgt}, which does not exist in parsed {title}.",
                            "quote": r["quote"],
                        }
                    )

            # 2. Split into subsections to detect self-negating or self-subject circularity
            sub_splits = [] if is_amending else list(re.finditer(r"(?:^|\s)\((\d+[A-Za-z]?)\)\s+", text))
            for idx, sm in enumerate(sub_splits):
                sub_id = sm.group(1)
                start = sm.start()
                end = sub_splits[idx + 1].start() if idx + 1 < len(sub_splits) else len(text)
                sub_text = text[start:end]
                sub_unquoted = re.sub(r"“[^”]{15,}”", " ", sub_text)

                for nm in SELF_NEG_SUB_RE.finditer(sub_unquoted):
                    if nm.group(1) == sub_id:
                        q = sub_unquoted[max(0, nm.start() - 30) : min(len(sub_unquoted), nm.end() + 50)].strip()
                        findings.append(
                            {
                                "corpus": slug,
                                "title": title,
                                "url": sec_url,
                                "provision": f"s.{sec_num}({sub_id})",
                                "family": "logic",
                                "kind": "self_negating_applicability",
                                "certainty": "reading",
                                "detail": f"Subsection ({sub_id}) states it applies where subsection ({sub_id}) does not apply.",
                                "quote": q,
                            }
                        )

                for jm in SELF_SUBJ_SUB_RE.finditer(sub_unquoted):
                    if jm.group(1) == sub_id:
                        q = sub_unquoted[max(0, jm.start() - 25) : min(len(sub_unquoted), jm.end() + 55)].strip()
                        findings.append(
                            {
                                "corpus": slug,
                                "title": title,
                                "url": sec_url,
                                "provision": f"s.{sec_num}({sub_id})",
                                "family": "logic",
                                "kind": "circular_self_reference",
                                "certainty": "reading",
                                "detail": f"Subsection ({sub_id}) makes itself 'subject to subsection ({sub_id})'.",
                                "quote": q,
                            }
                        )

            # 3. Reversed numeric bounds
            for bm in REVERSED_BOUND_RE.finditer(text):
                lo, unit, hi = int(bm.group(1)), bm.group(2), int(bm.group(3))
                if lo > hi:
                    q = text[max(0, bm.start() - 30) : min(len(text), bm.end() + 45)].strip()
                    findings.append(
                        {
                            "corpus": slug,
                            "title": title,
                            "url": sec_url,
                            "provision": f"s.{sec_num}",
                            "family": "logic",
                            "kind": "reversed_numeric_range",
                            "certainty": "mechanical",
                            "detail": f"Impossible bound: 'not less than {lo} {unit} and not more than {hi} {unit}'.",
                            "quote": q,
                        }
                    )

            # 4. Repeated consecutive words in LRC consolidated text
            # Exclude valid Irish proper nouns ("an An Post") AND exclude LRC `]` amendment-splice artifacts
            for wm in REPEATED_WORD_RE.finditer(text):
                ctx_ahead = text[wm.start() : min(len(text), wm.end() + 25)]
                if IRISH_PROPER_AN_RE.match(ctx_ahead):
                    continue
                q = text[max(0, wm.start() - 35) : min(len(text), wm.end() + 45)].strip()
                near_splice = "]" in text[max(0, wm.start() - 25) : min(len(text), wm.end() + 25)]
                findings.append(
                    {
                        "corpus": slug,
                        "title": title,
                        "url": sec_url,
                        "provision": f"s.{sec_num}",
                        "family": "wording",
                        "kind": "lrc_splice_repeated_word" if near_splice else "lrc_text_repeated_word",
                        "certainty": "mechanical",
                        "detail": (
                            f"Repeated word '{wm.group(0)}' adjacent to LRC ']' amendment splice in consolidated s.{sec_num}."
                            if near_splice
                            else f"Repeated word '{wm.group(0)}' in LRC consolidated prose of s.{sec_num}."
                        ),
                        "quote": q,
                    }
                )

            # 5. Historical pre-euro punt (£) text — exported SEPARATELY (NOT a legal defect under EMU Act 1998 / Fines Act 2010)
            if not is_amending:
                pm = PUNT_RE.search(text)
                if pm:
                    q = text[max(0, pm.start() - 45) : min(len(text), pm.end() + 55)].strip()
                    # Skip quotes that already convert/mention euro or are substitution text
                    if "€" not in q and not re.search(r"\b(?:substitut|euro|fines\s+act)\b", q, re.I):
                        punt_rows.append(
                            {
                                "corpus": slug,
                                "title": title,
                                "url": sec_url,
                                "provision": f"s.{sec_num}",
                                "family": "historical_currency",
                                "kind": "unconverted_punt_text",
                                "certainty": "informational",
                                "detail": f"Historical punt figure ({pm.group(0)}) in text (legally converted by EMU Act 1998 / Fines Act 2010 — not a legal defect).",
                                "quote": q,
                            }
                        )

    return findings, savings, punt_rows


def main() -> None:
    findings, savings, punt_rows = scan_revised_acts()
    OUT_PATH.write_text(json.dumps(findings, indent=2, ensure_ascii=False), encoding="utf-8")
    OUT_SAVINGS.write_text(json.dumps(savings, indent=2, ensure_ascii=False), encoding="utf-8")
    OUT_PUNT.write_text(json.dumps(punt_rows, indent=2, ensure_ascii=False), encoding="utf-8")

    by_kind: dict[str, int] = {}
    for f in findings:
        by_kind[f["kind"]] = by_kind.get(f["kind"], 0) + 1

    print(
        f"[scan_logic] scanned all consolidated Revised Acts -> {len(findings):,} findings "
        f"(+{len(savings):,} transitional savings separated, +{len(punt_rows):,} historical £ rows separated):"
    )
    for k, v in sorted(by_kind.items(), key=lambda kv: -kv[1]):
        print(f"  - {k}: {v:,}")


if __name__ == "__main__":
    main()
