#!/usr/bin/env python3
"""Discover, fetch, cache, and parse ALL consolidated Law Reform Commission Revised Acts
from revisedacts.lawreform.ie (1924–present).

Distinguishes 3-valued `ProvisionStatus` (`inForce`, `repealed`, `uncommenced`), extracts
LRC Editorial Notes (E-notes) resolving re-enactments under Interpretation Act 2005 s. 26(2)(f),
excludes Schedule rules from body sections, and preserves opening `F..[` markers in `text_marked`."""

from __future__ import annotations

import concurrent.futures
import hashlib
import json
import re
import time
import urllib.request
from html import unescape
from pathlib import Path

from law_patterns import AMENDING_OR_REPEAL_TITLE_RE, HISTORY_PRECEDING_RE

ROOT = Path(__file__).resolve().parent.parent
DATA_DIR = ROOT / "data" / "revised"
HTML_DIR = DATA_DIR / "html"
JSON_DIR = DATA_DIR / "parsed"
USER_AGENT = "lean-irish-law/0.1 (research; https://github.com/SeanC818/lean-irish-law)"
ALPHA_URL = "https://revisedacts.lawreform.ie/revacts/alpha"

SEC_REF_RE = re.compile(
    r"\bsection\s+(\d+[A-Z]{0,3})(?:\s*\(\s*(\d+[A-Za-z]?)\s*\))?(?:\s*\(\s*[a-z0-9]+\s*\))*",
    re.IGNORECASE,
)

# Note: `(?-i:[A-Z])` enforces CASE-SENSITIVE uppercase so "of this Act" / "in relation" are NEVER treated as external!
EXTERNAL_AFTER_RE = re.compile(
    r"^\s*(?:[\]\)]\s*)?"
    r"(?:,\s*(?:as\s+the\s+case\s+may\s+be\s*,?\s*)?)?"
    r"(?:(?:,|and|or)\s+(?:under\s+)?(?:subsection\s+\([^)]+\)\s+of\s+)?(?:section\s+)?(?:\(\s*[a-z0-9]+\s*\)|\d+[A-Z]{0,3}(?:\s*\(\s*[a-z0-9]+\s*\))*)\s*)*"
    r"(?:,\s*(?:and|or)\s+\d+[A-Z]{0,3}(?:\s*\(\s*[a-z0-9]+\s*\))*\s*)?"
    r"(?:,\s*as\s+the\s+case\s+may\s+be\s*,?\s*)?"
    r"(?:\)\s*Regulations\b|"
    r"(?:of|into|in)\s*,\s*and\s+[^.;]{1,80}?\s+to\s*,\s*(?:the\b|(?-i:[A-Z]))|"
    r"(?:of|into|in)\s+(?:the\s+(?:Act\b|Principal\b|(?-i:[A-Z]))|that\s+(?:Act\b|section\b|(?-i:[A-Z]))|(?:an?|any|each)\s+(?:Act\b|(?-i:[A-Z]))|(?-i:[A-Z])))",
    re.IGNORECASE,
)

EXTERNAL_BEFORE_RE = re.compile(
    r"(?:Act\s+\d{4}\s*\($|Act,?\s*\d{4}\s+is\s+amended|Principal\s+Act\s+is\s+amended|"
    r"Regulations\s+\d{4}|of\s+the\s+Act\s+of\s+\d{4}\s+is\s+amended|"
    r"substituted\s+for\s+$|the\s+said\s+$|"
    r"\bthat\s+$|\bin\s+this\s+$|\bpursuant\s+to\s+$)",
    re.IGNORECASE,
)

UNCOMMENCED_SECTION_RE = re.compile(
    r"(?:This\s+section\s+was\s+not\s+commenced|Section\s+not\s+commenced|"
    r"section\s+inserted\s+by\s+[^.;]{5,180}?not\s+commenced\s+as\s+of\s+date\s+of\s+revision|"
    r"not\s+commenced\s+as\s+of\s+date\s+of\s+revision)",
    re.IGNORECASE,
)

REENACTMENT_ENOTE_RE = re.compile(
    r"((?:the\s+provision\s+)?appears\s+to\s+refer\s+to\s+[^.;]{3,160}|"
    r"by\s+virtue\s+of\s+Interpretation\s+Act\s+2005[^.;]{0,120}|"
    r"construed\s+as\s+a\s+reference\s+to\s+[^.;]{3,140})",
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


def mark_lrc_splices(text: str) -> str:
    """Replace opening LRC amendment markers (`F123 [`) with `⟦` while preserving `]`
    so repeated-word scans can accurately distinguish LRC splice artifacts from prose."""
    marked = re.sub(r"\b[FICE]\d+\s*\[", " ⟦ ", text)
    return re.sub(r"\s+", " ", marked).strip()


def strip_all_lrc_markers(text: str) -> str:
    """Remove BOTH opening `F123 [` markers AND closing `]` markers for clean prose."""
    cleaned = re.sub(r"\b[FICE]\d+\s*\[", " ", text)
    cleaned = cleaned.replace("]", " ")
    return re.sub(r"\s+", " ", cleaned).strip()


def strip_balanced_parens_prefix(s: str) -> str:
    """Strip leading balanced parenthetical qualifiers (up to 2 nesting levels) such as
    `(inserted by section 26 of the Housing (Miscellaneous Provisions) Act, 1992)` or
    `(with all necessary modifications)` before testing an external-Act tail."""
    out = s
    for _ in range(3):
        m = re.match(r"^\s*\((?:[^()]|\([^()]*\))*\)\s*", out)
        if not m:
            break
        out = out[m.end() :]
    return out


def is_external_citation(full_text: str, start: int, end: int) -> bool:
    before = full_text[max(0, start - 95) : start]
    after = full_text[end : min(len(full_text), end + 190)]
    matched = full_text[start:end]

    # Explicitly KEEP internal "section N of this Act" / "section N in this Act"!
    if re.match(r"^\s*(?:of|in)\s+this\s+Act\b", after, re.IGNORECASE):
        return False

    if re.search(r"\bin\s+this\s+$", before, re.IGNORECASE):
        return True
    if re.search(r"\bthat\s+$", before, re.IGNORECASE):
        return True
    if HISTORY_PRECEDING_RE.search(before):
        return True
    if EXTERNAL_BEFORE_RE.search(before):
        return True

    # Test both raw `after` and `after` with leading balanced parentheticals stripped
    after_stripped = strip_balanced_parens_prefix(after)
    if EXTERNAL_AFTER_RE.match(after) or EXTERNAL_AFTER_RE.match(after_stripped):
        return True

    # Also catch "(other than section 50) of the Consumer Protection Act 2007"
    if re.match(r"^\s*\)\s*(?:of|in)\s+(?:the\s+(?:Act\b|Principal\b|(?-i:[A-Z]))|(?-i:[A-Z]))", after):
        return True

    if re.match(r"^\s*\)\s*(?:\([^)]+\)\s*)?Regulations\b", after, re.IGNORECASE):
        return True
    if re.match(
        r"^\s*,?\s*(?:\(\s*[a-z0-9]+\s*\)\s*,?\s*)?by\s+(?:the\s+)?(?:insertion|deletion|substitution|repeal)\b",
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

    title_m = re.search(r"<p[^>]*class=\"new-blue-header-title\"[^>]*>(.*?)</p>", html_text, re.S | re.I)
    if not title_m:
        title_m = re.search(r"<title>(.*?)</title>", html_text, re.S | re.I)
    title = strip_tags(title_m.group(1)) if title_m else f"Act {number} of {year}"
    title = re.sub(r"\s*\|\s*(?:Revised Acts|Law Reform).*$", "", title, flags=re.I).strip()
    if not title:
        title = f"Act {number} of {year}"

    upd_m = re.search(r"Updated\s+to\s+([0-9]{1,2}\s+[A-Za-z]+\s+\d{4})", html_text)
    updated_to = upd_m.group(1) if upd_m else ""

    # Cut cleanly before Schedules so Schedule rules (e.g. EPEA 1997 Schedule 2 Rules SEC101-SEC250)
    # are NEVER merged into the Act's body section table!
    sched_m = re.search(r'<section[^>]*class="[^"]*sched[^"]*"|<div[^>]*id="SCHED', html_text, re.I)
    body_only_html = html_text[: sched_m.start()] if sched_m else html_text

    sec_matches = list(
        re.finditer(
            r'<section([^>]*class="sect"[^>]*)>(.*?)</section>',
            body_only_html,
            re.S,
        )
    )

    sections: list[dict] = []
    seen_numbers: dict[str, int] = {}
    numbering_faults: list[dict] = []
    repealed_count = 0
    uncommenced_count = 0

    for m in sec_matches:
        attrs = m.group(1)
        inner = m.group(2)
        id_m = re.search(r'id="SEC([^"]+)"', attrs)
        dn_m = re.search(r'data-number="([^"]+)"', attrs)
        num_div_m = re.search(r'<div[^>]*class="number"[^>]*>(.*?)</div>', inner, re.S | re.I)
        div_num = strip_all_lrc_markers(strip_tags(num_div_m.group(1))).strip().rstrip(".") if num_div_m else ""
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
        sec_title = strip_all_lrc_markers(strip_tags(t_m.group(1))) if t_m else ""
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
        is_ellipsis_only = len(cleaned_check) == 0 and ("…" in op_without_num or "..." in op_without_num)

        has_repeal_ann = bool(re.search(r"\b(?:Repealed|Deleted)\s+\([^)]+\)\s+by\b", ann_text, re.I))
        has_whole_sec_uncommenced = bool(
            re.search(r"\b(?:This\s+section\s+was\s+not\s+commenced|Section\s+not\s+commenced)\b", ann_text, re.I)
            or (is_ellipsis_only and UNCOMMENCED_SECTION_RE.search(ann_text) and not has_repeal_ann)
        )

        if has_whole_sec_uncommenced:
            status = "uncommenced"
            uncommenced_count += 1
        elif is_ellipsis_only:
            status = "repealed"
            repealed_count += 1
        else:
            status = "inForce"

        op_marked = mark_lrc_splices(op_text_raw)
        op_clean = strip_all_lrc_markers(op_text_raw)

        repeal_note = ""
        if status == "repealed" and ann_text:
            rm = re.search(r"((?:Repealed|Deleted)\s+\([^)]+\)\s+by\s+[^.;]{10,160})", ann_text, re.I)
            if rm:
                repeal_note = rm.group(1).strip()

        # Extract LRC Editorial Notes resolving re-enactment under Interpretation Act 2005 s. 26(2)(f)
        reenactment_note = ""
        if status == "repealed" and ann_text:
            em = REENACTMENT_ENOTE_RE.search(ann_text)
            if em:
                reenactment_note = em.group(1).strip()

        is_amending = (
            bool(AMENDING_OR_REPEAL_TITLE_RE.match(sec_title))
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

        op_unquoted = re.sub(r"“[^”]{20,}”", " ", op_clean)
        refs: list[dict] = []
        if status == "inForce" and not is_amending:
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

        # Prefer explicit operative leading number ONLY when id="SEC..." differs by a letter typo (e.g. 16F vs 16E)
        body_num_m = re.match(r"^(\d+[A-Za-z]{0,5})\.\s*[—–-]", op_clean)
        if body_num_m:
            sec_num = body_num_m.group(1)
        if not op_clean:
            continue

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
                "title": sec_title[:100],
                "status": status,
                "is_amending": is_amending,
                "repeal_note": repeal_note,
                "reenactment_note": reenactment_note,
                "refs": refs,
                "text": op_clean,
                "text_marked": op_marked,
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
        "uncommenced_count": uncommenced_count,
        "ref_count": sum(len(s["refs"]) for s in sections),
        "sections": sections,
        "numbering_faults": numbering_faults,
    }


def process_one(pair: tuple[int, int]) -> dict:
    year, number = pair
    slug = f"act_{year}_{number}_rev"
    url = f"https://revisedacts.lawreform.ie/eli/{year}/act/{number}/revised/en/html"
    html_path = HTML_DIR / f"{slug}.html"
    json_path = JSON_DIR / f"{slug}.json"
    raw = fetch_bytes(url, html_path, delay=0.15)
    parsed = parse_revised_html(raw, year, number, url)
    if parsed["section_count"] == 0:
        return {"_empty": True, "slug": slug}
    json_path.parent.mkdir(parents=True, exist_ok=True)
    json_path.write_text(json.dumps(parsed, ensure_ascii=False), encoding="utf-8")

    # Prefer inForce if duplicate section numbers ever exist
    status_map: dict[str, str] = {}
    for s in parsed["sections"]:
        num = s["number"]
        if num not in status_map or s["status"] == "inForce":
            status_map[num] = s["status"]

    rep_refs = 0
    uncomm_refs = 0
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
            elif status_map[tgt] == "uncommenced":
                uncomm_refs += 1

    return {
        "slug": slug,
        "year": year,
        "number": number,
        "title": parsed["title"],
        "updated_to": parsed["updated_to"],
        "url": url,
        "section_count": parsed["section_count"],
        "repealed_count": parsed["repealed_count"],
        "uncommenced_count": parsed["uncommenced_count"],
        "ref_count": parsed["ref_count"],
        "refs_to_repealed": rep_refs,
        "refs_to_uncommenced": uncomm_refs,
        "refs_to_missing": miss_refs,
        "numbering_faults": len(parsed["numbering_faults"]),
        "json": str(json_path.relative_to(ROOT)),
    }


def main() -> None:
    pairs = discover_all_revised_acts()
    print(f"[revised] discovered {len(pairs)} consolidated English LRC Revised Acts (1924–2025)")

    entries: list[dict] = []
    empty_count = 0
    done = 0
    with concurrent.futures.ThreadPoolExecutor(max_workers=4) as pool:
        for res in pool.map(process_one, pairs):
            done += 1
            if res.get("_empty"):
                empty_count += 1
            else:
                entries.append(res)
            if done % 150 == 0 or done == len(pairs):
                tot_sec = sum(e["section_count"] for e in entries)
                tot_rep = sum(e["refs_to_repealed"] for e in entries)
                tot_unc = sum(e["refs_to_uncommenced"] for e in entries)
                tot_miss = sum(e["refs_to_missing"] for e in entries)
                print(
                    f"[revised] progress {done}/{len(pairs)} -> {len(entries)} parsed | "
                    f"{tot_sec:,} body sections | {tot_rep:,} live->repealed | "
                    f"{tot_unc:,} live->uncommenced | {tot_miss:,} live->missing",
                    flush=True,
                )

    entries.sort(key=lambda e: (e["year"], e["number"]))
    (DATA_DIR / "index.json").write_text(json.dumps(entries, indent=2, ensure_ascii=False), encoding="utf-8")
    print(f"[revised] wrote data/revised/index.json ({len(entries)} Revised Acts, {empty_count} empty skipped)")


if __name__ == "__main__":
    main()
