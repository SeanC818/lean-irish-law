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

ROOT = Path(__file__).resolve().parent.parent
DATA_DIR = ROOT / "data" / "acts"
USER_AGENT = "lean-irish-law/0.1 (research; https://github.com/SeanC818/lean-irish-law)"

# Starter high-impact Acts of the Oireachtas (expandable by adding (year, number, slug))
STARTER_ACTS: list[tuple[int, int, str]] = [
    (1997, 20, "organisation_of_working_time_1997"),
    (2004, 27, "residential_tenancies_2004"),
    (2018, 7, "data_protection_2018"),
]


def fetch_cached(url: str, dest: Path, force: bool = False) -> bytes:
    dest.parent.mkdir(parents=True, exist_ok=True)
    if dest.exists() and not force:
        return dest.read_bytes()
    req = urllib.request.Request(url, headers={"User-Agent": USER_AGENT})
    with urllib.request.urlopen(req, timeout=30) as resp:
        raw = resp.read()
    dest.write_bytes(raw)
    time.sleep(0.6)
    return raw


def clean_xml_bytes(raw: bytes) -> str:
    text = raw.decode("utf-8", errors="replace")
    # Strip external DTD reference so stdlib ElementTree parses offline safely
    text = re.sub(r"<!DOCTYPE[^>]*>", "", text)
    # Replace common named HTML entities that occasionally appear in older eISB XML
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


# Match internal section citations in Irish statutory prose:
# e.g. "section 17", "section 17(2)", "section 17A", "sections 14 and 15"
# Avoid external references like "section 5 of the Act of 1990" or "section 5 of that Act".
INTERNAL_SEC_RE = re.compile(
    r"\bsection\s+(\d+[A-Za-z]?)(?:\((\d+[A-Za-z]?)\))?(?!\s+of\s+(?:the|that|an|any|a)\b)",
    re.IGNORECASE,
)


def parse_act_xml(raw: bytes, year: int, number: int, slug: str, url: str) -> dict:
    cleaned = clean_xml_bytes(raw)
    root = ET.fromstring(cleaned)

    title = elem_text(root.find(".//metadata/title")) if root.find(".//metadata/title") is not None else slug
    enacted = elem_text(root.find(".//metadata/dateofenactment")) if root.find(".//metadata/dateofenactment") is not None else ""

    sections: list[dict] = []
    seen_numbers: dict[str, int] = {}
    numbering_faults: list[dict] = []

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
        # Older eISB XML puts subsections in <p> tags like "1.(1) ..." or "(2) ..."
        for p in sec.findall("./p"):
            pt = elem_text(p)
            m_sub = re.match(r"^(?:\d+[A-Za-z]?\.\s*—\s*|\d+[A-Za-z]?\.\s*)?\((\d+[A-Za-z]?)\)", pt)
            if m_sub:
                s_txt = m_sub.group(1)
                if s_txt not in subsecs:
                    subsecs.append(s_txt)

        full_text = elem_text(sec)
        refs: list[dict] = []
        for m in INTERNAL_SEC_RE.finditer(full_text):
            target_sec = m.group(1)
            target_sub = m.group(2) or ""
            # Capture short surrounding quote
            s_idx = max(0, m.start() - 30)
            e_idx = min(len(full_text), m.end() + 40)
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

    # Check skipped purely-numeric section designations in order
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
            f"{parsed['section_count']} sections, {parsed['ref_count']} internal refs, "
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
                "json": str(json_path.relative_to(ROOT)),
            }
        )
    (DATA_DIR / "index.json").write_text(json.dumps(index, indent=2), encoding="utf-8")


if __name__ == "__main__":
    main()
