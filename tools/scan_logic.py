#!/usr/bin/env python3
"""Scan consolidated LRC Revised Acts for structural, logic, wording, and outdated-law faults:
1. Reference faults: live in-force sections citing REPEALED or MISSING sections (with repealing Act!)
2. Logic faults: self-negating / circular applicability ("to whom this section/subsection does not apply"
   or subsection (N) explicitly made "subject to subsection (N)")
3. Wording faults: repeated consecutive words ("the the", "of of", "shall shall", etc.)
4. Outdated faults: pre-euro Irish punts (£) still written as live monetary amounts in consolidated law.
"""

from __future__ import annotations

import json
import re
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
REVISED_DIR = ROOT / "data" / "revised"
OUT_PATH = ROOT / "data" / "logic_findings.json"

# Repeated consecutive drafting words (classic typo slip)
REPEATED_WORD_RE = re.compile(
    r"\b(the|of|to|in|or|and|shall|be|a|an|any|for|by|with|under|that|this)\s+\1\b",
    re.IGNORECASE,
)

# Self-negating applicability pattern (like 20 C.F.R. § 416.1015(d))
SELF_NEG_SUB_RE = re.compile(
    r"(?:to\s+whom|to\s+which|where)\s+subsection\s+\((\d+[A-Za-z]?)\)\s+(?:of\s+this\s+section\s+)?does\s+not\s+apply",
    re.IGNORECASE,
)
SELF_SUBJ_SUB_RE = re.compile(
    r"\bsubject\s+to\s+subsection\s+\((\d+[A-Za-z]?)\)",
    re.IGNORECASE,
)

# Pre-euro pound amounts (£500, £1,000, etc.) still in live consolidated text
PUNT_RE = re.compile(r"£\s*\d[\d,]*(?:\.\d+)?")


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

        status_map = {s["number"]: s["status"] for s in act["sections"]}
        repeal_notes = {s["number"]: s.get("repeal_note", "") for s in act["sections"]}

        for s in act["sections"]:
            if s["status"] != "inForce":
                continue
            sec_num = s["number"]
            text = s.get("text", "")

            # 1. Live references to REPEALED or MISSING sections
            for r in s["refs"]:
                tgt = r["target_section"]
                if tgt in status_map and status_map[tgt] == "repealed":
                    note = repeal_notes.get(tgt, "")
                    extra = f" ({note})" if note else ""
                    findings.append(
                        {
                            "corpus": slug,
                            "title": title,
                            "provision": f"s.{sec_num}",
                            "family": "reference",
                            "kind": "cites_repealed_section",
                            "certainty": "proved",
                            "detail": f"In-force s.{sec_num} cites repealed s.{tgt}{extra}.",
                            "quote": r["quote"],
                        }
                    )
                elif tgt not in status_map:
                    findings.append(
                        {
                            "corpus": slug,
                            "title": title,
                            "provision": f"s.{sec_num}",
                            "family": "reference",
                            "kind": "cites_missing_section",
                            "certainty": "proved",
                            "detail": f"In-force s.{sec_num} cites s.{tgt}, which does not exist in consolidated {title}.",
                            "quote": r["quote"],
                        }
                    )

            # 2. Split into subsections to detect self-negating or self-subject circularity
            sub_splits = list(re.finditer(r"(?:^|\s)\((\d+[A-Za-z]?)\)\s+", text))
            for idx, sm in enumerate(sub_splits):
                sub_id = sm.group(1)
                start = sm.start()
                end = sub_splits[idx + 1].start() if idx + 1 < len(sub_splits) else len(text)
                sub_text = text[start:end]

                for nm in SELF_NEG_SUB_RE.finditer(sub_text):
                    if nm.group(1) == sub_id:
                        q = sub_text[max(0, nm.start() - 30) : min(len(sub_text), nm.end() + 50)].strip()
                        findings.append(
                            {
                                "corpus": slug,
                                "title": title,
                                "provision": f"s.{sec_num}({sub_id})",
                                "family": "logic",
                                "kind": "self_negating_applicability",
                                "certainty": "reading",
                                "detail": f"Subsection ({sub_id}) states it applies where subsection ({sub_id}) does not apply.",
                                "quote": q,
                            }
                        )

                for jm in SELF_SUBJ_SUB_RE.finditer(sub_text):
                    if jm.group(1) == sub_id:
                        q = sub_text[max(0, jm.start() - 25) : min(len(sub_text), jm.end() + 55)].strip()
                        findings.append(
                            {
                                "corpus": slug,
                                "title": title,
                                "provision": f"s.{sec_num}({sub_id})",
                                "family": "logic",
                                "kind": "circular_self_reference",
                                "certainty": "reading",
                                "detail": f"Subsection ({sub_id}) makes itself 'subject to subsection ({sub_id})'.",
                                "quote": q,
                            }
                        )

            # 3. Repeated consecutive words (mechanical wording slip)
            for wm in REPEATED_WORD_RE.finditer(text):
                # Ignore "that that" which is occasionally grammatical in legal prose
                if wm.group(1).lower() == "that":
                    continue
                q = text[max(0, wm.start() - 35) : min(len(text), wm.end() + 45)].strip()
                findings.append(
                    {
                        "corpus": slug,
                        "title": title,
                        "provision": f"s.{sec_num}",
                        "family": "wording",
                        "kind": "repeated_word",
                        "certainty": "mechanical",
                        "detail": f"Repeated consecutive word '{wm.group(0)}' in in-force s.{sec_num}.",
                        "quote": q,
                    }
                )

            # 4. Outdated pre-euro currency (£) still in live consolidated text
            pm = PUNT_RE.search(text)
            if pm:
                q = text[max(0, pm.start() - 35) : min(len(text), pm.end() + 45)].strip()
                findings.append(
                    {
                        "corpus": slug,
                        "title": title,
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

    by_family: dict[str, int] = {}
    by_kind: dict[str, int] = {}
    for f in findings:
        by_family[f["family"]] = by_family.get(f["family"], 0) + 1
        by_kind[f["kind"]] = by_kind.get(f["kind"], 0) + 1

    print(f"[scan_logic] found {len(findings)} findings across consolidated Revised Acts:")
    for k, v in sorted(by_kind.items(), key=lambda kv: -kv[1]):
        print(f"  - {k}: {v}")


if __name__ == "__main__":
    main()
