#!/usr/bin/env python3
"""Scan ALL consolidated LRC Revised Acts (587 Acts, body sections) for:
1. Reference candidates: live in-force sections citing REPEALED sections
   (separating transitional savings, LRC E-note re-enactment resolutions, uncommenced targets,
    and missing-section candidates into dedicated outputs)
2. Numbering anomalies: duplicate body section designations
3. Logic patterns: self-negating applicability, circular self-reference, reversed bounds
4. Wording anomalies in LRC consolidated text: repeated consecutive words
   (using preserved `⟦`/`]` markers to separate LRC amendment-splice artifacts from clean prose,
    excluding valid English "an An <ProperNoun>" and "engaged in in", deduplicated per section+word)
5. Historical pre-euro punt (£) text (exported separately — legally converted by EMU Act 1998 / Fines Act 2010).
"""

from __future__ import annotations

import json
import re
from pathlib import Path

from law_patterns import AMENDING_OR_REPEAL_TITLE_RE, OPERATIVE_REPEAL_OR_AMEND_RE, SAVING_REPEAL_RE

ROOT = Path(__file__).resolve().parent.parent
REVISED_DIR = ROOT / "data" / "revised"
OUT_PATH = ROOT / "data" / "logic_findings.json"
OUT_SAVINGS = ROOT / "data" / "transitional_savings.json"
OUT_REENACT = ROOT / "data" / "resolved_by_reenactment.json"
OUT_UNCOMM = ROOT / "data" / "uncommenced_targets.json"
OUT_PUNT = ROOT / "data" / "unconverted_punt.json"

# Matches repeated word across optional LRC splice markers (`⟦` or `]`)
REPEATED_WORD_MARKED_RE = re.compile(
    r"\b(the|of|to|in|or|and|shall|be|a|an|any|for|by|with|under|this)"
    r"(\s+(?:[⟦\]]\s+)*)\1\b",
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
ENGAGED_IN_IN_RE = re.compile(r"\bengaged\s+in\s+in\s+", re.IGNORECASE)


def sec_anchor_url(url: str, sec_num: str) -> str:
    if "revisedacts.lawreform.ie" in url and "#" not in url:
        return f"{url}#SEC{sec_num}"
    return url


def scan_revised_acts() -> tuple[list[dict], list[dict], list[dict], list[dict], list[dict]]:
    index_path = REVISED_DIR / "index.json"
    if not index_path.exists():
        return [], [], [], [], []
    index = json.loads(index_path.read_text(encoding="utf-8"))
    findings: list[dict] = []
    savings: list[dict] = []
    reenactments: list[dict] = []
    uncommenced_refs: list[dict] = []
    punt_rows: list[dict] = []

    for entry in index:
        act = json.loads((ROOT / entry["json"]).read_text(encoding="utf-8"))
        title = act["title"]
        slug = act["slug"]
        url = act["url"]

        status_map: dict[str, str] = {}
        repeal_notes: dict[str, str] = {}
        reenact_notes: dict[str, str] = {}
        for s in act["sections"]:
            num = s["number"]
            if num not in status_map or s["status"] == "inForce":
                status_map[num] = s["status"]
            if s.get("repeal_note"):
                repeal_notes[num] = s["repeal_note"]
            if s.get("reenactment_note"):
                reenact_notes[num] = s["reenactment_note"]

        for nf in act.get("numbering_faults", []):
            prov = nf["provision"]
            sec_id = prov.removeprefix("s.").strip()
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
        seen_sav_pairs: set[tuple[str, str]] = set()
        seen_reenact_pairs: set[tuple[str, str]] = set()
        seen_uncomm_pairs: set[tuple[str, str]] = set()
        seen_miss_pairs: set[tuple[str, str]] = set()
        seen_word_keys: set[tuple[str, str]] = set()

        for s in act["sections"]:
            if s["status"] != "inForce":
                continue
            sec_num = s["number"]
            sec_url = sec_anchor_url(url, sec_num)
            text = s.get("text", "")
            text_marked = s.get("text_marked", text)
            is_amending = bool(
                s.get("is_amending", False)
                or AMENDING_OR_REPEAL_TITLE_RE.match(s.get("title", ""))
                or re.search(r"\b(?:Act\s+(?:of\s+)?\d{4}|Principal\s+Act)\s+is\s+(?:hereby\s+)?amended\b", text[:450], re.I)
            )

            # 1. Live references to REPEALED / UNCOMMENCED / MISSING sections
            for r in s["refs"]:
                tgt = r["target_section"]
                ctx = r.get("context", r["quote"])
                if OPERATIVE_REPEAL_OR_AMEND_RE.search(r["quote"]):
                    continue
                st = status_map.get(tgt)
                if st == "repealed":
                    note = repeal_notes.get(tgt, "")
                    extra = f" ({note})" if note else ""
                    if tgt in reenact_notes:
                        if (sec_num, tgt) not in seen_reenact_pairs:
                            seen_reenact_pairs.add((sec_num, tgt))
                            reenactments.append(
                                {
                                    "corpus": slug,
                                    "title": title,
                                    "url": sec_url,
                                    "provision": f"s.{sec_num}",
                                    "family": "reference",
                                    "kind": "resolved_by_lrc_enote",
                                    "certainty": "lrc_editorial_note",
                                    "detail": f"s.{sec_num} cites repealed s.{tgt}; LRC E-note resolves: {reenact_notes[tgt]}",
                                    "quote": r["quote"],
                                }
                            )
                    elif SAVING_REPEAL_RE.search(ctx):
                        if (sec_num, tgt) not in seen_sav_pairs:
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
                        if (sec_num, tgt) not in seen_rep_pairs and (sec_num, tgt) not in seen_sav_pairs:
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
                elif st == "uncommenced":
                    if (sec_num, tgt) not in seen_uncomm_pairs:
                        seen_uncomm_pairs.add((sec_num, tgt))
                        uncommenced_refs.append(
                            {
                                "corpus": slug,
                                "title": title,
                                "url": sec_url,
                                "provision": f"s.{sec_num}",
                                "family": "reference",
                                "kind": "cites_uncommenced_section",
                                "certainty": "graph_verified",
                                "detail": f"In-force s.{sec_num} cites uncommenced s.{tgt} (not yet commenced as of LRC revision).",
                                "quote": r["quote"],
                            }
                        )
                elif st is None:
                    if (sec_num, tgt) not in seen_miss_pairs:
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

            # 2. Subsection self-negation / circularity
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

            # 4. Repeated consecutive words on `text_marked` (accents BOTH opening `⟦` and closing `]` LRC splices!)
            for wm in REPEATED_WORD_MARKED_RE.finditer(text_marked):
                word = wm.group(1)
                between = wm.group(2)
                ctx_ahead = text_marked[wm.start() : min(len(text_marked), wm.end() + 25)]
                ctx_around = text_marked[max(0, wm.start() - 18) : min(len(text_marked), wm.end() + 18)]
                if IRISH_PROPER_AN_RE.match(ctx_ahead) or ENGAGED_IN_IN_RE.search(ctx_around):
                    continue
                if (sec_num, word.lower()) in seen_word_keys:
                    continue
                seen_word_keys.add((sec_num, word.lower()))
                is_splice = ("⟦" in between) or ("]" in between)
                q = text_marked[max(0, wm.start() - 35) : min(len(text_marked), wm.end() + 45)].strip()
                q_display = q.replace("⟦", "[")
                findings.append(
                    {
                        "corpus": slug,
                        "title": title,
                        "url": sec_url,
                        "provision": f"s.{sec_num}",
                        "family": "wording",
                        "kind": "lrc_splice_repeated_word" if is_splice else "lrc_text_repeated_word",
                        "certainty": "mechanical",
                        "detail": (
                            f"LRC amendment-splice repetition '{word} [{word}' in consolidated s.{sec_num}."
                            if is_splice
                            else f"Clean-prose repeated word '{word} {word}' in consolidated s.{sec_num}."
                        ),
                        "quote": q_display,
                    }
                )

            # 5. Historical pre-euro punt (£) text — exported SEPARATELY (NOT a legal defect)
            if not is_amending:
                pm = PUNT_RE.search(text)
                if pm:
                    q = text[max(0, pm.start() - 45) : min(len(text), pm.end() + 55)].strip()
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

    return findings, savings, reenactments, uncommenced_refs, punt_rows


def main() -> None:
    findings, savings, reenactments, uncommenced_refs, punt_rows = scan_revised_acts()
    OUT_PATH.write_text(json.dumps(findings, indent=2, ensure_ascii=False), encoding="utf-8")
    OUT_SAVINGS.write_text(json.dumps(savings, indent=2, ensure_ascii=False), encoding="utf-8")
    OUT_REENACT.write_text(json.dumps(reenactments, indent=2, ensure_ascii=False), encoding="utf-8")
    OUT_UNCOMM.write_text(json.dumps(uncommenced_refs, indent=2, ensure_ascii=False), encoding="utf-8")
    OUT_PUNT.write_text(json.dumps(punt_rows, indent=2, ensure_ascii=False), encoding="utf-8")

    by_kind: dict[str, int] = {}
    for f in findings:
        by_kind[f["kind"]] = by_kind.get(f["kind"], 0) + 1

    print(
        f"[scan_logic] scanned all 587 Revised Acts -> {len(findings):,} findings "
        f"(+{len(savings)} savings, +{len(reenactments)} LRC-resolved re-enactments, "
        f"+{len(uncommenced_refs)} uncommenced refs, +{len(punt_rows)} historical £ separated):"
    )
    for k, v in sorted(by_kind.items(), key=lambda kv: -kv[1]):
        print(f"  - {k}: {v:,}")


if __name__ == "__main__":
    main()
