#!/usr/bin/env python3
"""Scan ALL consolidated LRC Revised Acts (587 Acts, 35,000+ sections) for:
1. Reference faults: live in-force sections citing REPEALED or MISSING sections (with repealing Act!)
2. Numbering faults: duplicate section designations in live consolidated Acts
3. Logic faults: self-negating applicability, circular self-reference ("subject to subsection (X)"
   inside subsection (X)), and reversed numeric bounds ("not less than A ... not more than B" with A > B)
4. Wording faults: repeated consecutive words ("the the", "of of", "in in", "to to", "shall shall")
5. Outdated faults: pre-euro Irish punts (£) still unamended in live consolidated law.
"""

from __future__ import annotations

import json
import re
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
REVISED_DIR = ROOT / "data" / "revised"
OUT_PATH = ROOT / "data" / "logic_findings.json"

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
SAVING_REPEAL_RE = re.compile(
    r"\b(?:notwithstanding\s+the\s+repeal|prior\s+to\s+(?:its|the)\s+repeal|before\s+(?:its|the)\s+repeal|repealed\s+by)\b",
    re.IGNORECASE,
)


def sec_anchor_url(url: str, sec_num: str) -> str:
    if "revisedacts.lawreform.ie" in url and "#" not in url:
        return f"{url}#SEC{sec_num}"
    return url


def scan_revised_acts() -> list[dict]:
    index_path = REVISED_DIR / "index.json"
    if not index_path.exists():
        return []
    index = json.loads(index_path.read_text(encoding="utf-8"))
    findings: list[dict] = []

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
            sec_id = prov.lstrip("s.").strip()
            findings.append(
                {
                    "corpus": slug,
                    "title": title,
                    "url": sec_anchor_url(url, sec_id),
                    "provision": prov,
                    "family": "numbering",
                    "kind": nf["kind"],
                    "certainty": "mechanical",
                    "detail": nf["detail"],
                    "quote": "",
                }
            )

        seen_rep_pairs: set[tuple[str, str]] = set()
        seen_miss_pairs: set[tuple[str, str]] = set()

        for s in act["sections"]:
            if s["status"] != "inForce":
                continue
            sec_num = s["number"]
            sec_url = sec_anchor_url(url, sec_num)
            text = s.get("text", "")

            # 1. Live references to REPEALED or MISSING sections (deduplicated per (src, tgt) to match Lean!)
            for r in s["refs"]:
                tgt = r["target_section"]
                if tgt in status_map and status_map[tgt] == "repealed":
                    if (sec_num, tgt) in seen_rep_pairs:
                        continue
                    seen_rep_pairs.add((sec_num, tgt))
                    note = repeal_notes.get(tgt, "")
                    extra = f" ({note})" if note else ""
                    is_saving = bool(SAVING_REPEAL_RE.search(r["quote"]))
                    prefix = "[Transitional saving] " if is_saving else ""
                    findings.append(
                        {
                            "corpus": slug,
                            "title": title,
                            "url": sec_url,
                            "provision": f"s.{sec_num}",
                            "family": "reference",
                            "kind": "cites_repealed_section",
                            "certainty": "proved",
                            "detail": f"{prefix}In-force s.{sec_num} cites repealed s.{tgt}{extra}.",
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
                            "certainty": "proved",
                            "detail": f"In-force s.{sec_num} cites s.{tgt}, which does not exist in consolidated {title}.",
                            "quote": r["quote"],
                        }
                    )

            # 2. Split into subsections to detect self-negating or self-subject circularity
            # Skip consequential amending sections that quote another Act
            is_amending = bool(
                re.match(r"^(?:Amendment|Amendments|Insertion|Substitution|Repeal|Revocation)\s+of\b", s.get("title", ""), re.I)
                or re.search(r"\b(?:Act\s+(?:of\s+)?\d{4}|Principal\s+Act)\s+is\s+(?:hereby\s+)?amended\b", text[:450], re.I)
            )
            sub_splits = [] if is_amending else list(re.finditer(r"(?:^|\s)\((\d+[A-Za-z]?)\)\s+", text))
            for idx, sm in enumerate(sub_splits):
                sub_id = sm.group(1)
                start = sm.start()
                end = sub_splits[idx + 1].start() if idx + 1 < len(sub_splits) else len(text)
                sub_text = text[start:end]
                # Skip quoted amendment strings inside a subsection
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

            # 4. Repeated consecutive words (excluding valid Irish proper nouns like "an An Post")
            for wm in REPEATED_WORD_RE.finditer(text):
                ctx_ahead = text[wm.start() : min(len(text), wm.end() + 25)]
                if IRISH_PROPER_AN_RE.match(ctx_ahead):
                    continue
                q = text[max(0, wm.start() - 35) : min(len(text), wm.end() + 45)].strip()
                findings.append(
                    {
                        "corpus": slug,
                        "title": title,
                        "url": sec_url,
                        "provision": f"s.{sec_num}",
                        "family": "wording",
                        "kind": "repeated_word",
                        "certainty": "mechanical",
                        "detail": f"Repeated consecutive word '{wm.group(0)}' in in-force s.{sec_num}.",
                        "quote": q,
                    }
                )

            # 5. Outdated pre-euro currency (£) still in live consolidated text
            pm = PUNT_RE.search(text)
            if pm:
                q = text[max(0, pm.start() - 35) : min(len(text), pm.end() + 45)].strip()
                findings.append(
                    {
                        "corpus": slug,
                        "title": title,
                        "url": sec_url,
                        "provision": f"s.{sec_num}",
                        "family": "outdated",
                        "kind": "pre_euro_currency_punt",
                        "certainty": "mechanical",
                        "detail": f"Pre-euro punt figure ({pm.group(0)}) remains unamended in live consolidated text.",
                        "quote": q,
                    }
                )

    return findings


def main() -> None:
    findings = scan_revised_acts()
    OUT_PATH.write_text(json.dumps(findings, indent=2, ensure_ascii=False), encoding="utf-8")

    by_kind: dict[str, int] = {}
    for f in findings:
        by_kind[f["kind"]] = by_kind.get(f["kind"], 0) + 1

    print(f"[scan_logic] scanned all consolidated Revised Acts -> {len(findings):,} findings:")
    for k, v in sorted(by_kind.items(), key=lambda kv: -kv[1]):
        print(f"  - {k}: {v:,}")


if __name__ == "__main__":
    main()
