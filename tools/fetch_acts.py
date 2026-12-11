#!/usr/bin/env python3
"""Fetch official Irish Acts XML from irishstatutebook.ie (ELI) and parse structure + cross-refs."""

from __future__ import annotations

import hashlib
import json
import re
import time
import urllib.request
import xml.etree.ElementTree as ET
from pathlib import Path

from law_patterns import AMENDING_OR_REPEAL_TITLE_RE, HISTORY_PRECEDING_RE

ROOT = Path(__file__).resolve().parent.parent
DATA_DIR = ROOT / "data" / "acts"
USER_AGENT = "lean-irish-law/0.1 (research; https://github.com/SeanC818/lean-irish-law)"

# Six major Acts of the Oireachtas (expandable by adding (year, number, slug))
STARTER_ACTS: list[tuple[int, int, str]] = [
    (1997, 20, "organisation_of_working_time_1997"),
    (2000, 30, "planning_and_development_2000"),
    (2004, 27, "residential_tenancies_2004"),
    (2014, 38, "companies_2014"),
    (2018, 7, "data_protection_2018"),
    (2022, 37, "consumer_rights_2022"),
]


def fetch_cached(url: str, dest: Path, force: bool = False) -> bytes:
    dest.parent.mkdir(parents=True, exist_ok=True)
    if dest.exists() and not force:
        return dest.read_bytes()
    req = urllib.request.Request(url, headers={"User-Agent": USER_AGENT})
    with urllib.request.urlopen(req, timeout=45) as resp:
        raw = resp.read()
    dest.write_bytes(raw)
    time.sleep(0.6)
    return raw


def clean_xml_bytes(raw: bytes) -> str:
    text = raw.decode("utf-8", errors="replace")
    text = re.sub(r"<!DOCTYPE[^>]*>", "", text)
    entities = {
        "&nbsp;": " ",
        "&mdash;": "—",
        "&ndash;": "–",
        "&lsquo;": "‘",
        "&rsquo;": "’",
        "&ldquo;": "“",
        "&rdquo;": "”",
        "&sect;": "§",
        "&deg;": "°",
        "&euro;": "€",
        "&pound;": "£",
        "&copy;": "©",
        "&eacute;": "é",
        "&aacute;": "á",
        "&iacute;": "í",
        "&oacute;": "ó",
        "&uacute;": "ú",
        "&Eacute;": "É",
        "&Aacute;": "Á",
        "&Iacute;": "Í",
        "&Oacute;": "Ó",
        "&Uacute;": "Ú",
    }
    for ent, rep in entities.items():
        text = text.replace(ent, rep)
    return text


def elem_text(el: ET.Element) -> str:
    raw = "".join(el.itertext())
    return re.sub(r"\s+", " ", raw).strip()


# Match section citations: e.g. "section 17", "section 17(2)", "section 33AK(5)(b)"
SEC_REF_RE = re.compile(
    r"\bsection\s+(\d+[A-Z]{0,3})(?:\s*\(\s*(\d+[A-Za-z]?)\s*\))?(?:\s*\(\s*[a-z0-9]+\s*\))*",
    re.IGNORECASE,
)

# Trailing context proving a citation refers to ANOTHER Act / Regulation (case-sensitive uppercase!)
EXTERNAL_AFTER_RE = re.compile(
    r"^\s*(?:[\]\)]\s*)?"
    r"(?:,\s*(?:\(\s*[a-z0-9]+\s*\)|(?:section\s+)?\d+[A-Z]{0,3}(?:\s*\([^)]+\))*)\s*)*"
    r"(?:(?:and|or)\s+(?:\(\s*[a-z0-9]+\s*\)|(?:section\s+)?\d+[A-Z]{0,3}(?:\s*\([^)]+\))*)\s*)?"
    r"(?:\(inserted\s+by\b|\)\s+Regulations\b|"
    r"(?:of|into|in)\s+(?:the\s+(?:Act\b|Principal\b|(?-i:[A-Z]))|that\s+(?:Act\b|section\b|(?-i:[A-Z]))|(?:an?|any|each)\s+(?:Act\b|(?-i:[A-Z]))|(?-i:[A-Z])))",
    re.IGNORECASE,
)

# Leading context proving a citation is inside an external Act/SI name or amending phrase
EXTERNAL_BEFORE_RE = re.compile(
    r"(?:Act\s+\d{4}\s*\($|Act,?\s*\d{4}\s+is\s+amended|Principal\s+Act\s+is\s+amended|"
    r"Regulations\s+\d{4}|of\s+the\s+Act\s+of\s+\d{4}\s+is\s+amended|"
    r"substituted\s+for\s+$|the\s+said\s+$|"
    r"\bthat\s+$|\bin\s+this\s+$)",
    re.IGNORECASE,
)


def is_external_citation(full_text: str, start: int, end: int) -> bool:
    before = full_text[max(0, start - 90) : start]
    after = full_text[end : min(len(full_text), end + 150)]
    matched = full_text[start:end]
    # Keep internal "section N of this Act" / "in this Act"!
    if re.match(r"^\s*(?:of|in)\s+this\s+Act\b", after, re.IGNORECASE):
        return False
    if re.search(r"\bin\s+this\s+$", before, re.IGNORECASE):
        return True
    if re.search(r"\bthat\s+$", before, re.IGNORECASE):
        return True
    if HISTORY_PRECEDING_RE.search(before):
        return True
    if EXTERNAL_AFTER_RE.match(after):
        return True
    if EXTERNAL_BEFORE_RE.search(before):
        return True
    if re.match(r"^\s*\)\s*(?:\([^)]+\)\s*)?Regulations\b", after, re.IGNORECASE):
        return True
    if re.match(r"^\s*,?\s*(?:\(\s*[a-z0-9]+\s*\)\s*,?\s*)?by\s+(?:the\s+)?(?:insertion|deletion|substitution|repeal)\b", after, re.IGNORECASE):
        return True
    if re.match(r"^section\s+(?:19|20)\d{2}$", matched, re.IGNORECASE) and re.match(r"^\s+[A-Z]", after):
        return True
    # Also catch enumerated list citations followed by "of the 1988 Act" / "of the Act of YYYY" within the same sentence
    sent_tail = after.split(".", 1)[0]
    if re.search(r"\bof\s+the\s+(?:\d{4}\s+Act|Act\s+of\s+\d{4}|Principal\s+Act)\b", sent_tail, re.IGNORECASE):
        if not re.search(r"\bof\s+this\s+Act\b", sent_tail, re.IGNORECASE):
            return True
    return False


def parse_act_xml(raw: bytes, year: int, number: int, slug: str, url: str) -> dict:
    cleaned = clean_xml_bytes(raw)
    root = ET.fromstring(cleaned)

    title = elem_text(root.find(".//metadata/title")) if root.find(".//metadata/title") is not None else slug
    enacted = elem_text(root.find(".//metadata/dateofenactment")) if root.find(".//metadata/dateofenactment") is not None else ""

    sections: list[dict] = []
    seen_numbers: dict[str, int] = {}
    numbering_faults: list[dict] = []
    external_ref_count = 0

    body = root.find("body")
    search_root = body if body is not None else root

    for sec in search_root.findall(".//sect"):
        num_el = sec.find("number")
        sec_num = elem_text(num_el).rstrip(".") if num_el is not None else ""
        if not sec_num:
            continue
        sec_title_el = sec.find("title")
        sec_title = elem_text(sec_title_el) if sec_title_el is not None else ""

        subsecs: list[str] = []
        for sub in sec.findall(".//subsect"):
            sn = sub.find("number")
            if sn is not None:
                s_txt = elem_text(sn).strip("() .")
                if s_txt and s_txt not in subsecs:
                    subsecs.append(s_txt)
        for p in sec.findall("./p"):
            pt = elem_text(p)
            m_sub = re.match(r"^(?:\d+[A-Za-z]?\.\s*—\s*|\d+[A-Za-z]?\.\s*)?\((\d+[A-Za-z]?)\)", pt)
            if m_sub:
                s_txt = m_sub.group(1)
                if s_txt not in subsecs:
                    subsecs.append(s_txt)

        full_text = elem_text(sec)
        is_amending_section = bool(AMENDING_OR_REPEAL_TITLE_RE.match(sec_title)) or bool(
            re.search(r"\bAct\s+(?:of\s+)?\d{4}\s+is\s+amended\b", full_text[:300], re.IGNORECASE)
        )

        refs: list[dict] = []
        if not is_amending_section:
            for m in SEC_REF_RE.finditer(full_text):
                if is_external_citation(full_text, m.start(), m.end()):
                    external_ref_count += 1
                    continue
                target_sec = m.group(1)
                target_sub = m.group(2) or ""
                s_idx = max(0, m.start() - 35)
                e_idx = min(len(full_text), m.end() + 45)
                quote = full_text[s_idx:e_idx].strip()
                refs.append(
                    {
                        "target_section": target_sec,
                        "target_subsection": target_sub,
                        "quote": quote,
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
                "title": sec_title,
                "subsections": subsecs,
                "refs": refs,
                "sha256": hashlib.sha256(full_text.encode("utf-8")).hexdigest()[:16],
            }
        )

    numeric_secs = [int(s["number"]) for s in sections if s["number"].isdigit()]
    for prev, curr in zip(numeric_secs, numeric_secs[1:]):
        if curr > prev + 1:
            numbering_faults.append(
                {
                    "family": "numbering",
                    "kind": "skipped_section_number",
                    "basis": "mechanical",
                    "provision": f"s.{prev}..s.{curr}",
                    "detail": f"Skipped section number(s) between s.{prev} and s.{curr}",
                }
            )

    return {
        "slug": slug,
        "year": year,
        "number": number,
        "title": title,
        "enacted": enacted,
        "url": url,
        "sha256": hashlib.sha256(raw).hexdigest(),
        "section_count": len(sections),
        "ref_count": sum(len(s["refs"]) for s in sections),
        "external_ref_count": external_ref_count,
        "sections": sections,
        "numbering_faults": numbering_faults,
    }


def main() -> None:
    index: list[dict] = []
    for year, number, slug in STARTER_ACTS:
        url = f"https://www.irishstatutebook.ie/eli/{year}/act/{number}/enacted/en/xml"
        xml_path = DATA_DIR / f"{slug}.xml"
        raw = fetch_cached(url, xml_path)
        parsed = parse_act_xml(raw, year, number, slug, url)
        json_path = DATA_DIR / f"{slug}.json"
        json_path.write_text(json.dumps(parsed, indent=2, ensure_ascii=False), encoding="utf-8")
        print(
            f"[act:{slug}] {parsed['title']} -> "
            f"{parsed['section_count']} sections, {parsed['ref_count']} internal refs "
            f"({parsed['external_ref_count']} external skipped), "
            f"{len(parsed['numbering_faults'])} numbering notes"
        )
        index.append(
            {
                "slug": slug,
                "year": year,
                "number": number,
                "title": parsed["title"],
                "section_count": parsed["section_count"],
                "ref_count": parsed["ref_count"],
                "external_ref_count": parsed["external_ref_count"],
                "json": str(json_path.relative_to(ROOT)),
            }
        )
    (DATA_DIR / "index.json").write_text(json.dumps(index, indent=2), encoding="utf-8")


if __name__ == "__main__":
    main()
