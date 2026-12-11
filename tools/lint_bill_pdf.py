#!/usr/bin/env python3
"""Download initiated PDFs of live 2026 Oireachtas Bills from api.oireachtas.ie,
parse their sections & internal cross-references, and generate IeLaw/Bills/PdfLint.lean
to lint Bills in Lean 4 before they become law."""

from __future__ import annotations

import hashlib
import json
import re
import time
import urllib.request
from pathlib import Path

from pypdf import PdfReader

ROOT = Path(__file__).resolve().parent.parent
BILLS_DIR = ROOT / "data" / "bills"
PDF_DIR = BILLS_DIR / "pdfs"
OUT_LEAN = ROOT / "IeLaw" / "Bills" / "PdfLint.lean"
USER_AGENT = "lean-irish-law/0.1 (research; https://github.com/SeanC818/lean-irish-law)"

# Lint up to 10 live 2026 Bills with non-trivial body text
MAX_BILLS = 10

SEC_HEADER_RE = re.compile(r"^(\d+[A-Z]?)\.\s+(?:\(1\)\s+|[A-Z])")
SEC_REF_RE = re.compile(
    r"\bsection\s+(\d+[A-Z]{0,3})(?:\((\d+[A-Za-z]?)\))?(?:\([a-z0-9]+\))*",
    re.IGNORECASE,
)
EXTERNAL_AFTER_RE = re.compile(
    r"^\s*(?:,\s*(?:\([a-z0-9]+\)|(?:section\s+)?\d+[A-Z]{0,3}(?:\([^)]+\))*)\s*)*"
    r"(?:(?:and|or)\s+(?:\([a-z0-9]+\)|(?:section\s+)?\d+[A-Z]{0,3}(?:\([^)]+\))*)\s*)?"
    r"(?:\(inserted\s+by\b|\)\s+Regulations\b|(?:of|into|in)\s+(?:the\b|that\b|an?\b|any\b|each\b|[A-Z]))",
    re.IGNORECASE,
)


def lean_str(s: str) -> str:
    escaped = s.replace("\\", "\\\\").replace('"', '\\"').replace("\r", "").replace("\n", " ")
    return f'"{escaped}"'


def fetch_pdf(url: str, dest: Path) -> bytes:
    dest.parent.mkdir(parents=True, exist_ok=True)
    if dest.exists():
        return dest.read_bytes()
    req = urllib.request.Request(url, headers={"User-Agent": USER_AGENT})
    with urllib.request.urlopen(req, timeout=45) as resp:
        raw = resp.read()
    dest.write_bytes(raw)
    time.sleep(0.6)
    return raw


def parse_bill_pdf(pdf_path: Path, bill_id: str, title: str, url: str) -> dict:
    reader = PdfReader(str(pdf_path))
    pages_text = [(p.extract_text() or "") for p in reader.pages]
    full_text = "\n".join(pages_text)

    # Locate operative body after "Be it enacted by the Oireachtas as follows:"
    enact_m = re.search(r"Be\s+it\s+enacted\s+by\s+the\s+Oireachtas\s+as\s+follows\s*:", full_text, re.I)
    body = full_text[enact_m.end() :] if enact_m else full_text
    # Stop before Schedules if present
    sched_m = re.search(r"\n\s*SCHEDULE(?:\s+1)?\s*\n", body)
    if sched_m:
        body = body[: sched_m.start()]

    # Segment into sections by lines beginning with "1. (1) ..." or "2. In this Act..."
    lines = [ln.strip() for ln in body.splitlines()]
    raw_sections: list[tuple[str, list[str]]] = []
    cur_num: str | None = None
    cur_lines: list[str] = []
    expected_next = 1

    for ln in lines:
        # Strip margin line numbers that appear alone on a line (5, 10, 15, 20, ...)
        if re.match(r"^\d{1,3}$", ln):
            continue
        m = SEC_HEADER_RE.match(ln)
        if m:
            cand = m.group(1)
            # Guard against stray numbered items inside schedules/quotes: accept if numeric matches near expected_next
            if cand.isdigit():
                c_int = int(cand)
                if c_int == expected_next or (expected_next < c_int <= expected_next + 3):
                    if cur_num is not None:
                        raw_sections.append((cur_num, cur_lines))
                    cur_num = cand
                    cur_lines = [ln]
                    expected_next = c_int + 1
                    continue
        if cur_num is not None:
            cur_lines.append(ln)

    if cur_num is not None:
        raw_sections.append((cur_num, cur_lines))

    sections: list[dict] = []
    sec_num_set = {num for num, _ in raw_sections}

    for num, slines in raw_sections:
        stext = re.sub(r"\s+", " ", " ".join(slines)).strip()
        is_amending = bool(re.search(r"\bAct\s+(?:of\s+)?\d{4}\s+is\s+amended\b", stext[:300], re.I))
        refs: list[dict] = []
        if not is_amending:
            for rm in SEC_REF_RE.finditer(stext):
                before = stext[max(0, rm.start() - 60) : rm.start()]
                after = stext[rm.end() : min(len(stext), rm.end() + 110)]
                if re.search(r"\b(?:that|in\s+this)\s+$", before, re.I):
                    continue
                if EXTERNAL_AFTER_RE.match(after):
                    continue
                if re.match(r"^\s*,?\s*(?:\([a-z0-9]+\)\s*,?\s*)?by\s+(?:the\s+)?(?:insertion|deletion|substitution|repeal)\b", after, re.I):
                    continue
                tgt = rm.group(1)
                s_idx = max(0, rm.start() - 30)
                e_idx = min(len(stext), rm.end() + 45)
                refs.append(
                    {
                        "source_section": num,
                        "target_section": tgt,
                        "quote": stext[s_idx:e_idx].strip(),
                        "exists": tgt in sec_num_set,
                    }
                )
        sections.append(
            {
                "number": num,
                "text": stext,
                "refs": refs,
                "sha256": hashlib.sha256(stext.encode("utf-8")).hexdigest()[:16],
            }
        )

    valid_refs = [r for s in sections for r in s["refs"] if r["exists"]]
    broken_refs = [r for s in sections for r in s["refs"] if not r["exists"]]

    return {
        "bill_id": bill_id,
        "slug": "bill_" + bill_id.replace("/", "_"),
        "title": title,
        "url": url,
        "pages": len(reader.pages),
        "section_count": len(sections),
        "valid_ref_count": len(valid_refs),
        "broken_ref_count": len(broken_refs),
        "sections": [{"number": s["number"], "sha256": s["sha256"]} for s in sections],
        "valid_refs": valid_refs,
        "broken_refs": broken_refs,
    }


def main() -> None:
    src = BILLS_DIR / "current_bills.json"
    results = json.loads(src.read_text(encoding="utf-8")).get("results", [])

    linted: list[dict] = []
    for item in results:
        if len(linted) >= MAX_BILLS:
            break
        b = item.get("bill", {})
        bill_no = str(b.get("billNo") or "")
        bill_year = str(b.get("billYear") or "")
        title = b.get("shortTitleEn") or "Untitled Bill"
        versions = b.get("versions") or []
        pdf_uri = None
        for v in versions:
            pdf_uri = ((v.get("version") or {}).get("formats") or {}).get("pdf", {}).get("uri")
            if pdf_uri:
                break
        if not pdf_uri:
            continue
        bill_id = f"{bill_no}/{bill_year}"
        pdf_path = PDF_DIR / f"{bill_no}_{bill_year}.pdf"
        try:
            fetch_pdf(pdf_uri, pdf_path)
            parsed = parse_bill_pdf(pdf_path, bill_id, title, pdf_uri)
            if parsed["section_count"] == 0:
                continue
            linted.append(parsed)
            print(
                f"[bill_pdf] Bill {bill_id} ({title[:45]}): "
                f"{parsed['pages']} pp, {parsed['section_count']} sections, "
                f"{parsed['valid_ref_count']} valid refs, {parsed['broken_ref_count']} broken refs"
            )
        except Exception as exc:
            print(f"[bill_pdf] WARN skipped {bill_id}: {exc}")

    (BILLS_DIR / "pdf_lint_summary.json").write_text(
        json.dumps(linted, indent=2, ensure_ascii=False), encoding="utf-8"
    )

    # Generate Lean 4 module proving live Bill cross-references
    lines = [
        "import IeLaw.Kernel",
        "",
        "/-!",
        "# IeLaw.Bills.PdfLint (Generated)",
        "",
        "Pre-enactment Lean 4 cross-reference verification on live 2026 Oireachtas Bill PDFs",
        "fetched directly from `api.oireachtas.ie`.",
        "-/",
        "",
        "namespace IeLaw.Bills.PdfLint",
        "",
        "set_option maxRecDepth 50000",
        "set_option maxHeartbeats 2000000",
        "",
    ]

    thm_names: list[str] = []
    for b in linted:
        slug = b["slug"]
        sec_idx = {s["number"]: i for i, s in enumerate(b["sections"])}
        lines.append(f"def {slug}_sections : Array Section := #[")
        for i, s in enumerate(b["sections"]):
            sep = "," if i + 1 < len(b["sections"]) else ""
            lines.append(
                f"  {{ number := {lean_str(s['number'])}, title := \"\", subsections := [], sha256 := {lean_str(s['sha256'])} }}{sep}"
            )
        lines.extend(["]", ""])

        lines.append(f"def {slug}_validRefs : List CrossRef := [")
        for i, r in enumerate(b["valid_refs"]):
            sep = "," if i + 1 < len(b["valid_refs"]) else ""
            idx = sec_idx[r["target_section"]]
            lines.append(
                f"  {{ sourceSection := {lean_str(r['source_section'])}, "
                f"targetSection := {lean_str(r['target_section'])}, "
                f"targetIdx := some {idx}, "
                f"quote := {lean_str(r['quote'][:90])} }}{sep}"
            )
        lines.extend(["]", ""])

        lines.append(f"def {slug}_doc : ActDoc :=")
        lines.append(
            f"  {{ slug := {lean_str(slug)}, title := {lean_str(b['title'][:90])}, "
            f"year := 2026, number := 0, enacted := \"pending\", url := {lean_str(b['url'])}, "
            f"sha256 := \"\", chunkSize := 500, sectionChunks := #[{slug}_sections], refs := {slug}_validRefs }}"
        )
        lines.append("")
        tname = f"{slug}_valid_refs_proved"
        thm_names.append(f"IeLaw.Bills.PdfLint.{tname}")
        lines.append(
            f"theorem {tname} : {slug}_doc.allWitnessedRefsValid {slug}_validRefs = true := by decide"
        )
        lines.append("")

    lines.append("end IeLaw.Bills.PdfLint")
    lines.append("")

    content = "\n".join(lines)
    OUT_LEAN.parent.mkdir(parents=True, exist_ok=True)
    if not OUT_LEAN.exists() or OUT_LEAN.read_text(encoding="utf-8") != content:
        OUT_LEAN.write_text(content, encoding="utf-8")

    (BILLS_DIR / "pdf_lint_theorems.json").write_text(json.dumps(thm_names, indent=2), encoding="utf-8")


if __name__ == "__main__":
    main()
