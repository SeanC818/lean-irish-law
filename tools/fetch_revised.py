#!/usr/bin/env python3
"""Fetch official Law Reform Commission Revised Acts HTML from revisedacts.lawreform.ie,
detect repealed/deleted sections + annotations, and extract live internal cross-references."""

from __future__ import annotations

import hashlib
import json
import re
import time
import urllib.request
from html import unescape
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
DATA_DIR = ROOT / "data" / "revised"
USER_AGENT = "lean-irish-law/0.1 (research; https://github.com/SeanC818/lean-irish-law)"

REVISED_ACTS: list[tuple[int, int, str, str]] = [
    (1997, 20, "organisation_of_working_time_1997_rev", "Organisation of Working Time Act 1997 (Revised)"),
    (2000, 30, "planning_and_development_2000_rev", "Planning and Development Act 2000 (Revised)"),
    (2004, 27, "residential_tenancies_2004_rev", "Residential Tenancies Act 2004 (Revised)"),
    (2014, 38, "companies_2014_rev", "Companies Act 2014 (Revised)"),
    (2018, 7, "data_protection_2018_rev", "Data Protection Act 2018 (Revised)"),
    (2022, 37, "consumer_rights_2022_rev", "Consumer Rights Act 2022 (Revised)"),
]

AMENDING_SECTION_TITLE_RE = re.compile(
    r"^(?:F\d+\s*\[\s*)?(?:Amendment|Amendments|Insertion|Substitution|Repeal|Repeals|Revocation|Consequential\s+amendment)\s+of\b",
    re.IGNORECASE,
)

SEC_REF_RE = re.compile(
    r"\bsection\s+(\d+[A-Z]{0,3})(?:\s*\((\d+[A-Za-z]?)\))?(?:\s*\([a-z0-9]+\))*",
    re.IGNORECASE,
)

EXTERNAL_AFTER_RE = re.compile(
    r"^\s*(?:,\s*(?:\([a-z0-9]+\)|(?:section\s+)?\d+[A-Z]{0,3}(?:\s*\([^)]+\))*)\s*)*"
    r"(?:(?:and|or)\s+(?:\([a-z0-9]+\)|(?:section\s+)?\d+[A-Z]{0,3}(?:\s*\([^)]+\))*)\s*)?"
    r"(?:\(inserted\s+by\b|\)\s+Regulations\b|(?:of|into|in)\s+(?:the\b|that\b|an?\b|any\b|each\b|[A-Z]))",
    re.IGNORECASE,
)

EXTERNAL_BEFORE_RE = re.compile(
    r"(?:Act\s+\d{4}\s*\($|Act,?\s*\d{4}\s+is\s+amended|Principal\s+Act\s+is\s+amended|"
    r"Regulations\s+\d{4}|of\s+the\s+Act\s+of\s+\d{4}\s+is\s+amended|"
    r"\bthat\s+$|\bin\s+this\s+$|\bpursuant\s+to\s+$)",
    re.IGNORECASE,
)


def fetch_cached(url: str, dest: Path, force: bool = False) -> bytes:
    dest.parent.mkdir(parents=True, exist_ok=True)
    if dest.exists() and not force:
        return dest.read_bytes()
    req = urllib.request.Request(url, headers={"User-Agent": USER_AGENT})
    with urllib.request.urlopen(req, timeout=60) as resp:
        raw = resp.read()
    dest.write_bytes(raw)
    time.sleep(0.8)
    return raw


def strip_tags(fragment: str) -> str:
    txt = re.sub(r"<[^>]+>", " ", fragment)
    txt = unescape(txt)
    return re.sub(r"\s+", " ", txt).strip()


def strip_annotations_markers(text: str) -> str:
    # Remove inline LRC footnote markers like "F126 [" or "]" while preserving text
    text = re.sub(r"\b[FICE]\d+\s*\[", " ", text)
    text = re.sub(r"\s+", " ", text).strip()
    return text


def is_external_citation(full_text: str, start: int, end: int) -> bool:
    before = full_text[max(0, start - 95) : start]
    after = full_text[end : min(len(full_text), end + 130)]
    matched = full_text[start:end]
    if re.search(r"\bin\s+this\s+$", before, re.IGNORECASE):
        return True
    if re.search(r"\bthat\s+$", before, re.IGNORECASE):
        return True
    if EXTERNAL_AFTER_RE.match(after):
        return True
    if EXTERNAL_BEFORE_RE.search(before):
        return True
    if re.match(r"^\s*\)\s*(?:\([^)]+\)\s*)?Regulations\b", after, re.IGNORECASE):
        return True
    if re.match(r"^\s*,?\s*(?:\([a-z0-9]+\)\s*,?\s*)?by\s+(?:the\s+)?(?:insertion|deletion|substitution|repeal)\b", after, re.IGNORECASE):
        return True
    if re.match(r"^section\s+(?:19|20)\d{2}$", matched, re.IGNORECASE) and re.match(r"^\s+[A-Z]", after):
        return True
    return False


def parse_revised_html(raw: bytes, year: int, number: int, slug: str, title: str, url: str) -> dict:
    html_text = raw.decode("utf-8", errors="replace")

    # Capture updated-to date if present in header
    upd_m = re.search(r"Updated\s+to\s+([0-9]{1,2}\s+[A-Za-z]+\s+\d{4})", html_text)
    updated_to = upd_m.group(1) if upd_m else ""

    sec_matches = list(
        re.finditer(
            r'<section[^>]*class="sect"[^>]*data-number="([^"]+)"[^>]*>(.*?)</section>',
            html_text,
            re.S,
        )
    )

    sections: list[dict] = []
    seen_numbers: dict[str, int] = {}
    numbering_faults: list[dict] = []
    repealed_count = 0

    for m in sec_matches:
        sec_num = m.group(1).strip().rstrip(".")
        inner = m.group(2)

        # Separate annotations block from operative statutory text
        ann_m = re.search(r'<div[^>]*class="[^"]*annotations[^"]*"[^>]*>(.*)$', inner, re.S | re.I)
        if not ann_m:
            ann_m = re.search(r"<p[^>]*>\s*Annotations\s*</p>(.*)$", inner, re.S | re.I)
        if ann_m:
            body_html = inner[: ann_m.start()]
            ann_text = strip_tags(ann_m.group(1))
        else:
            body_html = inner
            ann_text = ""

        title_m = re.search(r'<div[^>]*class="title"[^>]*>(.*?)</div>', body_html, re.S)
        sec_title = strip_annotations_markers(strip_tags(title_m.group(1))) if title_m else ""
        # Remove title + number divs from body for clean operative text
        op_html = re.sub(r'<div[^>]*class="(?:title|number)"[^>]*>.*?</div>', " ", body_html, flags=re.S)
        op_text_raw = strip_tags(op_html)
        # Also remove any trailing "Annotations ..." if not wrapped in a div
        if "Annotations" in op_text_raw:
            parts = op_text_raw.split("Annotations", 1)
            op_text_raw = parts[0].strip()
            if not ann_text:
                ann_text = parts[1].strip()

        # Strip section number prefix e.g. "40. —"
        op_without_num = re.sub(rf"^{re.escape(sec_num)}\.?\s*[—–-]?\s*", "", op_text_raw).strip()
        # Detect whole-section repeal / deletion: body is only LRC ellipsis placeholders like "F184 [ … ]"
        cleaned_check = re.sub(r"\b[FICE]\d+\b", "", op_without_num)
        cleaned_check = re.sub(r"[\[\]\(\)\s…\.\d—–-]", "", cleaned_check)
        is_repealed = (len(cleaned_check) == 0 and ("…" in op_without_num or "..." in op_without_num))
        if is_repealed:
            repealed_count += 1

        status = "repealed" if is_repealed else "inForce"
        op_clean = strip_annotations_markers(op_text_raw)

        # Extract repeal/deletion citation from annotation if repealed
        repeal_note = ""
        if is_repealed and ann_text:
            rm = re.search(r"((?:Repealed|Deleted)\s+\([^)]+\)\s+by\s+[^.;]{10,160})", ann_text, re.I)
            if rm:
                repeal_note = rm.group(1).strip()

        # Extract subsection numbers from operative text
        subsecs: list[str] = []
        for pm in re.finditer(r"<p[^>]*>(.*?)</p>", op_html, re.S):
            pt = strip_annotations_markers(strip_tags(pm.group(1)))
            ms = re.match(r"^(?:\d+[A-Za-z]*\.?\s*[—–-]?\s*)?\((\d+[A-Za-z]?)\)", pt)
            if ms and ms.group(1) not in subsecs:
                subsecs.append(ms.group(1))

        # Only extract internal refs from IN-FORCE non-amending sections
        is_amending = bool(AMENDING_SECTION_TITLE_RE.match(sec_title)) or bool(
            re.search(r"\bAct\s+(?:of\s+)?\d{4}\s+is\s+amended\b", op_clean[:300], re.IGNORECASE)
        )
        refs: list[dict] = []
        if not is_repealed and not is_amending:
            for rm in SEC_REF_RE.finditer(op_clean):
                if is_external_citation(op_clean, rm.start(), rm.end()):
                    continue
                tgt_sec = rm.group(1)
                tgt_sub = rm.group(2) or ""
                s_idx = max(0, rm.start() - 35)
                e_idx = min(len(op_clean), rm.end() + 45)
                refs.append(
                    {
                        "target_section": tgt_sec,
                        "target_subsection": tgt_sub,
                        "quote": op_clean[s_idx:e_idx].strip(),
                    }
                )

        seen_numbers[sec_num] = seen_numbers.get(sec_num, 0) + 1
        if seen_numbers[sec_num] > 1:
            numbering_faults.append(
                {
                    "family": "numbering",
                    "kind": "duplicate_section_number",
                    "basis": "mechanical",
                    "provision": f"s.{sec_num}",
                    "detail": f"Section {sec_num} appears {seen_numbers[sec_num]} times in {title}",
                }
            )

        sections.append(
            {
                "number": sec_num,
                "title": sec_title[:120],
                "status": status,
                "repeal_note": repeal_note,
                "subsections": subsecs,
                "refs": refs,
                "text": op_clean,
                "sha256": hashlib.sha256(op_clean.encode("utf-8")).hexdigest()[:16],
            }
        )

    return {
        "slug": slug,
        "year": year,
        "number": number,
        "title": title,
        "updated_to": updated_to,
        "url": url,
        "sha256": hashlib.sha256(raw).hexdigest(),
        "section_count": len(sections),
        "repealed_count": repealed_count,
        "ref_count": sum(len(s["refs"]) for s in sections),
        "sections": sections,
        "numbering_faults": numbering_faults,
    }


def main() -> None:
    index: list[dict] = []
    for year, number, slug, title in REVISED_ACTS:
        url = f"https://revisedacts.lawreform.ie/eli/{year}/act/{number}/revised/en/html"
        html_path = DATA_DIR / f"{slug}.html"
        raw = fetch_cached(url, html_path)
        parsed = parse_revised_html(raw, year, number, slug, title, url)
        # Save lean-ready metadata JSON (and keep full text in a separate file for logic scanning)
        full_json = DATA_DIR / f"{slug}_full.json"
        full_json.write_text(json.dumps(parsed, indent=2, ensure_ascii=False), encoding="utf-8")

        # Count live refs pointing to repealed vs missing sections
        status_map = {s["number"]: s["status"] for s in parsed["sections"]}
        repeal_notes = {s["number"]: s["repeal_note"] for s in parsed["sections"]}
        ref_to_repealed = []
        ref_to_missing = []
        for s in parsed["sections"]:
            for r in s["refs"]:
                tgt = r["target_section"]
                if tgt not in status_map:
                    ref_to_missing.append((s["number"], tgt, r["quote"]))
                elif status_map[tgt] == "repealed":
                    ref_to_repealed.append((s["number"], tgt, repeal_notes.get(tgt, ""), r["quote"]))

        print(
            f"[revised:{slug}] {parsed['section_count']} sections "
            f"({parsed['repealed_count']} repealed), {parsed['ref_count']} live internal refs -> "
            f"{len(ref_to_repealed)} citing REPEALED sections, {len(ref_to_missing)} citing MISSING sections"
        )
        index.append(
            {
                "slug": slug,
                "year": year,
                "number": number,
                "title": title,
                "updated_to": parsed["updated_to"],
                "url": url,
                "section_count": parsed["section_count"],
                "repealed_count": parsed["repealed_count"],
                "ref_count": parsed["ref_count"],
                "refs_to_repealed": len(ref_to_repealed),
                "refs_to_missing": len(ref_to_missing),
                "json": str(full_json.relative_to(ROOT)),
            }
        )
    (DATA_DIR / "index.json").write_text(json.dumps(index, indent=2), encoding="utf-8")


if __name__ == "__main__":
    main()
