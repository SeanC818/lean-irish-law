#!/usr/bin/env python3
"""Discover, fetch, cache, and parse ALL consolidated Law Reform Commission Revised Acts
from revisedacts.lawreform.ie (1924–present)."""

from __future__ import annotations

import concurrent.futures
import hashlib
import json
import re
import time
import urllib.request
from html import unescape
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
DATA_DIR = ROOT / "data" / "revised"
HTML_DIR = DATA_DIR / "html"
JSON_DIR = DATA_DIR / "parsed"
USER_AGENT = "lean-irish-law/0.1 (research; https://github.com/SeanC818/lean-irish-law)"
ALPHA_URL = "https://revisedacts.lawreform.ie/revacts/alpha"

AMENDING_SECTION_TITLE_RE = re.compile(
    r"^(?:F\d+\s*\[\s*)?(?:Amendment|Amendments|Insertion|Substitution|Repeal|Repeals|Revocation|Consequential\s+amendment)\s+of\b",
    re.IGNORECASE,
)

SEC_REF_RE = re.compile(
    r"\bsection\s+(\d+[A-Z]{0,3})(?:\s*\(\s*(\d+[A-Za-z]?)\s*\))?(?:\s*\(\s*[a-z0-9]+\s*\))*",
    re.IGNORECASE,
)

EXTERNAL_AFTER_RE = re.compile(
    r"^\s*(?:\]\s*)?"
    r"(?:,\s*(?:as\s+the\s+case\s+may\s+be\s*,?\s*)?)?"
    r"(?:\(\s*(?:inserted|amended|substituted|repealed|as\s+amended|as\s+substituted|as\s+inserted)[^)]*\)\s*)*"
    r"(?:(?:,|and|or)\s+(?:under\s+)?(?:subsection\s+\([^)]+\)\s+of\s+)?(?:section\s+)?(?:\(\s*[a-z0-9]+\s*\)|\d+[A-Z]{0,3}(?:\s*\(\s*[a-z0-9]+\s*\))*)\s*)*"
    r"(?:,\s*as\s+the\s+case\s+may\s+be\s*,?\s*)?"
    r"(?:\(\s*(?:inserted|amended|substituted|repealed|as\s+amended)[^)]*\)\s*)*"
    r"(?:\)\s*Regulations\b|(?:of|into|in)\s+(?:the\b|that\b|an?\b|any\b|each\b|[A-Z]))",
    re.IGNORECASE,
)

EXTERNAL_BEFORE_RE = re.compile(
    r"(?:Act\s+\d{4}\s*\($|Act,?\s*\d{4}\s+is\s+amended|Principal\s+Act\s+is\s+amended|"
    r"Regulations\s+\d{4}|of\s+the\s+Act\s+of\s+\d{4}\s+is\s+amended|"
    r"substituted\s+for\s+$|the\s+said\s+$|"
    r"\bthat\s+$|\bin\s+this\s+$|\bpursuant\s+to\s+$)",
    re.IGNORECASE,
)


def fetch_bytes(url: str, dest: Path, delay: float = 0.25) -> bytes:
    dest.parent.mkdir(parents=True, exist_ok=True)
    if dest.exists() and dest.stat().st_size > 200:
        return dest.read_bytes()
    req = urllib.request.Request(url, headers={"User-Agent": USER_AGENT})
    with urllib.request.urlopen(req, timeout=45) as resp:
        raw = resp.read()
    dest.write_bytes(raw)
    if delay > 0:
        time.sleep(delay)
    return raw


def strip_tags(fragment: str) -> str:
    txt = re.sub(r"<[^>]+>", " ", fragment)
    txt = unescape(txt)
    return re.sub(r"\s+", " ", txt).strip()


def strip_annotations_markers(text: str) -> str:
    text = re.sub(r"\b[FICE]\d+\s*\[", " ", text)
    return re.sub(r"\s+", " ", text).strip()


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
    if re.match(
        r"^\s*,?\s*(?:\([a-z0-9]+\)\s*,?\s*)?by\s+(?:the\s+)?(?:insertion|deletion|substitution|repeal)\b",
        after,
        re.IGNORECASE,
    ):
        return True
    if re.match(r"^section\s+(?:19|20)\d{2}$", matched, re.IGNORECASE) and re.match(r"^\s+[A-Z]", after):
        return True
    return False


def discover_all_revised_acts() -> list[tuple[int, int]]:
    alpha_path = DATA_DIR / "_alpha.html"
    raw = fetch_bytes(ALPHA_URL, alpha_path, delay=0.2).decode("utf-8", errors="replace")
    pairs = sorted(
        set(re.findall(r"/eli/(\d{4})/act/(\d+)/front/revised/en/html", raw)),
        key=lambda t: (int(t[0]), int(t[1])),
    )
    return [(int(y), int(n)) for y, n in pairs]


def parse_revised_html(raw: bytes, year: int, number: int, url: str) -> dict:
    html_text = raw.decode("utf-8", errors="replace")
    slug = f"act_{year}_{number}_rev"

    # Extract official Act title from <title> or header
    title_m = re.search(r"<p[^>]*class=\"new-blue-header-title\"[^>]*>(.*?)</p>", html_text, re.S | re.I)
    if not title_m:
        title_m = re.search(r"<title>(.*?)</title>", html_text, re.S | re.I)
    title = strip_tags(title_m.group(1)) if title_m else f"Act {number} of {year}"
    title = re.sub(r"\s*\|\s*(?:Revised Acts|Law Reform).*$", "", title, flags=re.I).strip()
    if not title:
        title = f"Act {number} of {year}"

    upd_m = re.search(r"Updated\s+to\s+([0-9]{1,2}\s+[A-Za-z]+\s+\d{4})", html_text)
    updated_to = upd_m.group(1) if upd_m else ""

    sec_matches = list(
        re.finditer(
            r'<section([^>]*class="sect"[^>]*)>(.*?)</section>',
            html_text,
            re.S,
        )
    )

    sections: list[dict] = []
    seen_numbers: dict[str, int] = {}
    numbering_faults: list[dict] = []
    repealed_count = 0

    for m in sec_matches:
        attrs = m.group(1)
        inner = m.group(2)
        id_m = re.search(r'id="SEC([^"]+)"', attrs)
        dn_m = re.search(r'data-number="([^"]+)"', attrs)
        num_div_m = re.search(r'<div[^>]*class="number"[^>]*>(.*?)</div>', inner, re.S | re.I)
        div_num = strip_annotations_markers(strip_tags(num_div_m.group(1))).strip().rstrip(".") if num_div_m else ""
        # Priority: id="SEC..." (always includes letter suffixes like 10A/33AO), then <div class="number">, then data-number
        if id_m and re.match(r"^\d+[A-Za-z]{0,5}$", id_m.group(1).strip()):
            sec_num = id_m.group(1).strip()
        elif div_num and re.match(r"^\d+[A-Za-z]{0,5}$", div_num):
            sec_num = div_num
        elif dn_m:
            sec_num = dn_m.group(1).strip().rstrip(".")
        else:
            continue

        ann_m = re.search(r'<div[^>]*class="[^"]*annotations[^"]*"[^>]*>(.*)$', inner, re.S | re.I)
        if not ann_m:
            ann_m = re.search(r"<p[^>]*>\s*Annotations\s*</p>(.*)$", inner, re.S | re.I)
        if ann_m:
            body_html = inner[: ann_m.start()]
            ann_text = strip_tags(ann_m.group(1))
        else:
            body_html = inner
            ann_text = ""

        t_m = re.search(r'<div[^>]*class="title"[^>]*>(.*?)</div>', body_html, re.S)
        sec_title = strip_annotations_markers(strip_tags(t_m.group(1))) if t_m else ""
        op_html = re.sub(r'<div[^>]*class="(?:title|number)"[^>]*>.*?</div>', " ", body_html, flags=re.S)
        op_text_raw = strip_tags(op_html)
        if "Annotations" in op_text_raw:
            parts = op_text_raw.split("Annotations", 1)
            op_text_raw = parts[0].strip()
            if not ann_text:
                ann_text = parts[1].strip()

        op_without_num = re.sub(rf"^{re.escape(sec_num)}\.?\s*[—–-]?\s*", "", op_text_raw).strip()
        cleaned_check = re.sub(r"\b[FICE]\d+\b", "", op_without_num)
        cleaned_check = re.sub(r"[\[\]\(\)\s…\.\d—–-]", "", cleaned_check)
        is_repealed = len(cleaned_check) == 0 and ("…" in op_without_num or "..." in op_without_num)
        if is_repealed:
            repealed_count += 1

        status = "repealed" if is_repealed else "inForce"
        op_clean = strip_annotations_markers(op_text_raw)

        repeal_note = ""
        if is_repealed and ann_text:
            rm = re.search(r"((?:Repealed|Deleted)\s+\([^)]+\)\s+by\s+[^.;]{10,160})", ann_text, re.I)
            if rm:
                repeal_note = rm.group(1).strip()

        is_amending = (
            bool(AMENDING_SECTION_TITLE_RE.match(sec_title))
            or bool(
                re.search(
                    r"\b(?:Act\s+(?:of\s+)?\d{4}|Principal\s+Act|Regulations\s+\d{4})\s+is\s+(?:hereby\s+)?amended\b",
                    op_clean[:450],
                    re.IGNORECASE,
                )
            )
            or bool(
                re.search(
                    r"\b(?:by\s+(?:the\s+)?(?:insertion|substitution|deletion|repeal)\s+of\s+the\s+following\s+(?:section|Part|Chapter|subsection)|is\s+amended\s+by\s+(?:inserting|substituting|deleting|repealing)|the\s+following\s+(?:section|subsection|paragraph|is)\s+(?:is\s+)?substituted\s+for|the\s+words\s+.*\s+are\s+hereby\s+(?:substituted|repealed|deleted))\b",
                    op_clean[:500],
                    re.IGNORECASE,
                )
            )
        )
        # Also strip quoted statutory text blocks (“...”) when scanning for internal refs,
        # since quoted blocks in amending sections refer to the amended Principal Act.
        op_unquoted = re.sub(r"“[^”]{20,}”", " ", op_clean)
        refs: list[dict] = []
        if not is_repealed and not is_amending:
            for rm in SEC_REF_RE.finditer(op_unquoted):
                if is_external_citation(op_unquoted, rm.start(), rm.end()):
                    continue
                tgt_sec = rm.group(1)
                tgt_sub = rm.group(2) or ""
                s_idx = max(0, rm.start() - 35)
                e_idx = min(len(op_unquoted), rm.end() + 45)
                c_idx = max(0, rm.start() - 160)
                ce_idx = min(len(op_unquoted), rm.end() + 160)
                refs.append(
                    {
                        "target_section": tgt_sec,
                        "target_subsection": tgt_sub,
                        "quote": op_unquoted[s_idx:e_idx].strip(),
                        "context": op_unquoted[c_idx:ce_idx].strip(),
                    }
                )

        # Prefer explicit operative leading number (e.g. "16F.—") if LRC HTML id="SEC16E" has a markup typo
        body_num_m = re.match(r"^(\d+[A-Za-z]{0,5})\.\s*[—–-]", op_clean)
        if body_num_m:
            sec_num = body_num_m.group(1)
        if not op_clean:
            continue

        # Detect whether this <section> lives inside a Schedule block (e.g. Schedule 2 Rules in EPEA 1997)
        sched_pos = html_text.find('class="sched"')
        if sched_pos == -1:
            sched_pos = html_text.find('id="SCHED')
        in_schedule = sched_pos != -1 and m.start() > sched_pos

        seen_numbers[sec_num] = seen_numbers.get(sec_num, 0) + 1
        if seen_numbers[sec_num] > 1:
            prov_label = f"Schedule Rule {sec_num}" if in_schedule else f"s.{sec_num}"
            detail_msg = (
                f"Schedule rule number '{sec_num}' duplicates body section {sec_num} in LRC consolidated {title} (LRC consolidation numbering anomaly)"
                if in_schedule
                else f"Section {sec_num} appears {seen_numbers[sec_num]} times in {title}"
            )
            numbering_faults.append(
                {
                    "family": "numbering",
                    "kind": "duplicate_section_number",
                    "basis": "mechanical",
                    "provision": prov_label,
                    "in_schedule": in_schedule,
                    "detail": detail_msg,
                }
            )

        sections.append(
            {
                "number": sec_num,
                "title": sec_title[:100],
                "status": status,
                "is_amending": is_amending,
                "repeal_note": repeal_note,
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
        "sha256": hashlib.sha256(raw).hexdigest()[:16],
        "section_count": len(sections),
        "repealed_count": repealed_count,
        "ref_count": sum(len(s["refs"]) for s in sections),
        "sections": sections,
        "numbering_faults": numbering_faults,
    }


def process_one(pair: tuple[int, int]) -> dict | None:
    year, number = pair
    slug = f"act_{year}_{number}_rev"
    url = f"https://revisedacts.lawreform.ie/eli/{year}/act/{number}/revised/en/html"
    html_path = HTML_DIR / f"{slug}.html"
    json_path = JSON_DIR / f"{slug}.json"
    try:
        raw = fetch_bytes(url, html_path, delay=0.15)
        parsed = parse_revised_html(raw, year, number, url)
        if parsed["section_count"] == 0:
            return None
        json_path.parent.mkdir(parents=True, exist_ok=True)
        json_path.write_text(json.dumps(parsed, ensure_ascii=False), encoding="utf-8")

        status_map = {s["number"]: s["status"] for s in parsed["sections"]}
        rep_refs = 0
        miss_refs = 0
        for s in parsed["sections"]:
            if s["status"] != "inForce":
                continue
            for r in s["refs"]:
                tgt = r["target_section"]
                if tgt not in status_map:
                    miss_refs += 1
                elif status_map[tgt] == "repealed":
                    rep_refs += 1

        return {
            "slug": slug,
            "year": year,
            "number": number,
            "title": parsed["title"],
            "updated_to": parsed["updated_to"],
            "url": url,
            "section_count": parsed["section_count"],
            "repealed_count": parsed["repealed_count"],
            "ref_count": parsed["ref_count"],
            "refs_to_repealed": rep_refs,
            "refs_to_missing": miss_refs,
            "numbering_faults": len(parsed["numbering_faults"]),
            "json": str(json_path.relative_to(ROOT)),
        }
    except Exception as exc:
        print(f"[revised] WARN {year}/{number}: {exc}")
        return None


def main() -> None:
    pairs = discover_all_revised_acts()
    print(f"[revised] discovered {len(pairs)} consolidated English LRC Revised Acts (1924–2025)")

    entries: list[dict] = []
    done = 0
    with concurrent.futures.ThreadPoolExecutor(max_workers=4) as pool:
        for res in pool.map(process_one, pairs):
            done += 1
            if res is not None:
                entries.append(res)
            if done % 100 == 0 or done == len(pairs):
                tot_sec = sum(e["section_count"] for e in entries)
                tot_rep = sum(e["refs_to_repealed"] for e in entries)
                tot_miss = sum(e["refs_to_missing"] for e in entries)
                print(
                    f"[revised] progress {done}/{len(pairs)} -> {len(entries)} parsed | "
                    f"{tot_sec:,} sections | {tot_rep:,} live->repealed refs | {tot_miss:,} live->missing refs",
                    flush=True,
                )

    entries.sort(key=lambda e: (e["year"], e["number"]))
    (DATA_DIR / "index.json").write_text(json.dumps(entries, indent=2, ensure_ascii=False), encoding="utf-8")
    print(f"[revised] wrote data/revised/index.json ({len(entries)} Revised Acts)")


if __name__ == "__main__":
    main()
