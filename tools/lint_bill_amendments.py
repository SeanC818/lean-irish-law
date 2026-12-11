#!/usr/bin/env python3
"""Live 2026 Oireachtas Bill -> Consolidated LRC Revised Act Section-Level Amendment Linter.

Parses operative body text (strictly AFTER 'Be it enacted by the Oireachtas as follows:', skipping TOC)
of cached live 2026 Bill PDFs, resolves explicit Act citations, `"Principal Act"` / `"Act of YYYY"`
aliases, and inverted `"The Act of YYYY is amended in section X"` syntax, checks every target section
against all 587 consolidated LRC Revised Acts, and generates `IeLaw/Bills/AmendmentLint.lean`
(emitting ONLY non-empty theorems — zero empty-list fillers)."""

from __future__ import annotations

import json
import re
from pathlib import Path

from pypdf import PdfReader

ROOT = Path(__file__).resolve().parent.parent
BILLS_DIR = ROOT / "data" / "bills"
PDF_DIR = BILLS_DIR / "pdfs"
REVISED_DIR = ROOT / "data" / "revised"
OUT_JSON = BILLS_DIR / "amendment_lint_summary.json"
OUT_LEAN = ROOT / "IeLaw" / "Bills" / "AmendmentLint.lean"

# Strict Act title capture: forbids commas or nested "section N" so it never swallows clauses
ACT_TITLE_PAT = r"[A-Z][A-Za-z0-9()’'& -]{3,85}?\s+Act,?\s*\d{4}"

ACT_REF_RE = re.compile(
    rf"\bsection\s+(\d+[A-Z]{{0,4}})(?:\s*\([^)]+\))*\s+of\s+(?:the\s+)?({ACT_TITLE_PAT})\b"
)
ALIAS_DEF_RE = re.compile(
    rf"[“\"'](Act\s+of\s+\d{{4}}|Principal\s+Act)[”\"']\s+means\s+(?:the\s+)?({ACT_TITLE_PAT})\b"
)
ALIAS_REF_RE = re.compile(
    r"\bsection\s+(\d+[A-Z]{0,4})(?:\s*\([^)]+\))*\s+of\s+(?:the\s+)?(Act\s+of\s+\d{4}|Principal\s+Act)\b"
)
# Standard OPC inverted amendment form: "The Act of 1999 is amended in section 9" / "The Electricity Regulation Act 1999 is amended in section 9(1)"
INVERTED_AMEND_RE = re.compile(
    rf"\b(?:The\s+)?(Act\s+of\s+\d{{4}}|Principal\s+Act|{ACT_TITLE_PAT})\s+is\s+(?:hereby\s+)?amended\s+(?:—\s*(?:\([a-z0-9]+\)\s*)?)?in\s+section\s+(\d+[A-Z]{{0,4}})\b"
)
AMEND_DIRECTIVE_RE = re.compile(
    r"\b(?:amendment\s+of\s+section|section\s+\d+[A-Z]{0,4}[^.;]{0,70}?\bis\s+(?:hereby\s+)?(?:amended|repealed|substituted)|"
    r"is\s+(?:hereby\s+)?amended\s+(?:—\s*)?in\s+section|substitution\s+of\s+section|repeal\s+of\s+section)\b",
    re.I,
)
HISTORY_CITE_RE = re.compile(r"\(\s*(?:as\s+)?(?:amended|inserted|substituted)\s+by\s+section\b", re.I)


def norm_title(t: str) -> str:
    t = t.lower().replace(",", "").replace("’", "'")
    t = re.sub(r"\s+", " ", t).strip()
    return t


def clean_title_valid(t: str) -> bool:
    """Reject accidental clause bridges like 'Act of 1866, in respect of...'."""
    if re.search(r"\bsection\s+\d|\bin\s+respect\s+of\b|\bbut\s+for\b", t, re.I):
        return False
    return True


def lean_str(s: str) -> str:
    escaped = s.replace("\\", "\\\\").replace('"', '\\"').replace("\r", "").replace("\n", " ")
    return f'"{escaped}"'


def main() -> None:
    index = json.loads((REVISED_DIR / "index.json").read_text(encoding="utf-8"))
    acts_by_title: dict[str, dict] = {}
    status_maps: dict[str, dict[str, str]] = {}
    repeal_maps: dict[str, dict[str, str]] = {}

    for e in index:
        act = json.loads((ROOT / e["json"]).read_text(encoding="utf-8"))
        acts_by_title[norm_title(act["title"])] = act
        sm: dict[str, str] = {}
        rm: dict[str, str] = {}
        for s in act["sections"]:
            num = s["number"]
            if num not in sm or s["status"] == "inForce":
                sm[num] = s["status"]
            if s.get("repeal_note"):
                rm[num] = s["repeal_note"]
        status_maps[act["slug"]] = sm
        repeal_maps[act["slug"]] = rm

    bills_meta: dict[str, dict] = {}
    raw_bills = json.loads((BILLS_DIR / "current_bills.json").read_text(encoding="utf-8")).get("results", [])
    for item in raw_bills:
        b = item.get("bill", {})
        bid = f"{b.get('billNo')}_{b.get('billYear')}"
        pdf_uri = ""
        for v in reversed(b.get("versions") or []):
            pdf_uri = ((v.get("version") or {}).get("formats") or {}).get("pdf", {}).get("uri") or ""
            if pdf_uri:
                break
        bills_meta[bid] = {
            "bill_id": f"{b.get('billNo')}/{b.get('billYear')}",
            "slug": f"bill_{bid}",
            "title": re.sub(r"\s+", " ", (b.get("shortTitleEn") or "Untitled Bill")).strip(),
            "url": pdf_uri,
        }

    valid_targets: list[dict] = []
    repealed_targets: list[dict] = []
    uncommenced_targets: list[dict] = []
    missing_targets: list[dict] = []
    out_of_corpus: list[dict] = []
    bills_scanned = 0

    for pdf_path in sorted(PDF_DIR.glob("*.pdf")):
        bid = pdf_path.stem
        meta = bills_meta.get(bid, {"bill_id": bid.replace("_", "/"), "slug": f"bill_{bid}", "title": bid, "url": ""})
        reader = PdfReader(str(pdf_path))
        raw_text = re.sub(r"\s+", " ", " ".join((p.extract_text() or "") for p in reader.pages))
        # Skip Table of Contents before enacting formula!
        enact_m = re.search(r"Be\s+it\s+enacted\s+by\s+the\s+Oireachtas\s+as\s+follows\s*:", raw_text, re.I)
        full_text = raw_text[enact_m.end() :] if enact_m else raw_text
        bills_scanned += 1

        aliases: dict[str, dict | str] = {}
        for am in ALIAS_DEF_RE.finditer(full_text):
            alias_name = re.sub(r"\s+", " ", am.group(1)).strip()
            raw_act_title = am.group(2).strip()
            if not clean_title_valid(raw_act_title):
                continue
            resolved = acts_by_title.get(norm_title(raw_act_title))
            aliases[alias_name] = resolved if resolved is not None else raw_act_title

        hits: list[tuple[str, dict, str, bool]] = []

        def record_ooc(raw_t: str, sec: str, is_amend: bool) -> None:
            if not clean_title_valid(raw_t):
                return
            out_of_corpus.append(
                {
                    "bill_id": meta["bill_id"],
                    "bill_slug": meta["slug"],
                    "target_act_title": raw_t,
                    "target_section": sec,
                    "is_amendment_directive": is_amend,
                }
            )

        for m in ACT_REF_RE.finditer(full_text):
            tgt_sec = m.group(1)
            raw_title = m.group(2).strip()
            if not clean_title_valid(raw_title):
                continue
            ctx = full_text[max(0, m.start() - 45) : min(len(full_text), m.end() + 70)].strip()
            is_amend = bool(AMEND_DIRECTIVE_RE.search(ctx)) and not bool(HISTORY_CITE_RE.search(ctx))
            tgt_act = acts_by_title.get(norm_title(raw_title))
            if tgt_act is None:
                record_ooc(raw_title, tgt_sec, is_amend)
                continue
            hits.append((tgt_sec, tgt_act, ctx, is_amend))

        if aliases:
            for m in ALIAS_REF_RE.finditer(full_text):
                tgt_sec = m.group(1)
                alias_name = re.sub(r"\s+", " ", m.group(2)).strip()
                tgt_act = aliases.get(alias_name)
                if tgt_act is None:
                    continue
                ctx = full_text[max(0, m.start() - 45) : min(len(full_text), m.end() + 70)].strip()
                is_amend = bool(AMEND_DIRECTIVE_RE.search(ctx)) and not bool(HISTORY_CITE_RE.search(ctx))
                if isinstance(tgt_act, str):
                    record_ooc(tgt_act, tgt_sec, is_amend)
                    continue
                hits.append((tgt_sec, tgt_act, ctx, is_amend))

        for m in INVERTED_AMEND_RE.finditer(full_text):
            act_ref = re.sub(r"\s+", " ", m.group(1)).strip()
            tgt_sec = m.group(2)
            ctx = full_text[max(0, m.start() - 25) : min(len(full_text), m.end() + 70)].strip()
            tgt_act = aliases.get(act_ref) if act_ref in aliases else acts_by_title.get(norm_title(act_ref))
            if tgt_act is None:
                if clean_title_valid(act_ref) and not act_ref.startswith("Act of") and act_ref != "Principal Act":
                    record_ooc(act_ref, tgt_sec, True)
                continue
            if isinstance(tgt_act, str):
                record_ooc(tgt_act, tgt_sec, True)
                continue
            hits.append((tgt_sec, tgt_act, ctx, True))

        for tgt_sec, tgt_act, ctx, is_amend in hits:
            tslug = tgt_act["slug"]
            sm = status_maps[tslug]
            rec = {
                "bill_id": meta["bill_id"],
                "bill_slug": meta["slug"],
                "bill_title": meta["title"],
                "bill_url": meta["url"],
                "target_act_slug": tslug,
                "target_act_title": tgt_act["title"],
                "target_act_url": tgt_act["url"],
                "target_section": tgt_sec,
                "is_amendment_directive": is_amend,
                "quote": ctx[:140],
            }
            st = sm.get(tgt_sec)
            if st == "inForce":
                valid_targets.append(rec)
            elif st == "repealed":
                rec["repeal_note"] = repeal_maps[tslug].get(tgt_sec, "")
                repealed_targets.append(rec)
            elif st == "uncommenced":
                uncommenced_targets.append(rec)
            else:
                missing_targets.append(rec)

    def dedup(rows: list[dict]) -> list[dict]:
        # Prefer is_amendment_directive=True if same target appears both ways
        by_k: dict[tuple[str, str, str], dict] = {}
        for r in rows:
            k = (r["bill_slug"], r["target_act_slug"], r["target_section"])
            if k not in by_k or (r["is_amendment_directive"] and not by_k[k]["is_amendment_directive"]):
                by_k[k] = r
        return list(by_k.values())

    u_valid = dedup(valid_targets)
    u_repealed = dedup(repealed_targets)
    u_uncomm = dedup(uncommenced_targets)
    u_missing = dedup(missing_targets)

    u_ooc_seen = set()
    u_ooc = []
    for r in out_of_corpus:
        k = (r["bill_slug"], norm_title(r["target_act_title"]), r["target_section"])
        if k not in u_ooc_seen:
            u_ooc_seen.add(k)
            u_ooc.append(r)

    amend_directives = [r for r in u_valid if r["is_amendment_directive"]]
    plain_citations = [r for r in u_valid if not r["is_amendment_directive"]]

    summary = {
        "bills_scanned": bills_scanned,
        "valid_targets": len(u_valid),
        "valid_amendment_directives": len(amend_directives),
        "valid_plain_citations": len(plain_citations),
        "repealed_targets": len(u_repealed),
        "uncommenced_targets": len(u_uncomm),
        "missing_targets": len(u_missing),
        "out_of_corpus_targets": len(u_ooc),
        "valid_details": u_valid,
        "repealed_details": u_repealed,
        "uncommenced_details": u_uncomm,
        "missing_details": u_missing,
        "out_of_corpus_details": u_ooc,
    }
    OUT_JSON.write_text(json.dumps(summary, indent=2, ensure_ascii=False), encoding="utf-8")

    # Emit Lean 4 verification module (ZERO empty-list theorems!)
    involved = sorted({r["target_act_slug"] for r in u_valid} | {r["target_act_slug"] for r in u_repealed})
    idx_map: dict[tuple[str, str], int] = {}
    entries: list[tuple[str, str, str]] = []
    for tslug in involved:
        for snum, st in sorted(status_maps[tslug].items()):
            idx_map[(tslug, snum)] = len(entries)
            entries.append((tslug, snum, st))

    def lean_status(st: str) -> str:
        if st == "inForce":
            return ".inForce"
        if st == "uncommenced":
            return ".uncommenced"
        return ".repealed"

    CHUNK = 200
    t_chunks = [entries[i : i + CHUNK] for i in range(0, len(entries), CHUNK)] or [[]]

    lines = [
        "import IeLaw.Kernel",
        "",
        "/-!",
        "# IeLaw.Bills.AmendmentLint (Generated)",
        "",
        "Pre-enactment Lean 4 target-section verification linking live 2026 Oireachtas Bill PDFs",
        "directly against Ireland's 587 consolidated LRC Revised Acts (target-side existence & status).",
        f"Checks {len(u_valid)} in-corpus targets ({len(amend_directives)} amendment directives, {len(plain_citations)} citations).",
        "-/",
        "",
        "namespace IeLaw.Bills.AmendmentLint",
        "open IeLaw",
        "",
        "set_option maxRecDepth 50000",
        "set_option maxHeartbeats 2000000",
        "",
        "structure RevisedSecEntry where",
        "  actSlug : String",
        "  secNum  : String",
        "  status  : ProvisionStatus",
        "  deriving DecidableEq, Repr",
        "",
        "structure BillAmendTarget where",
        "  billId  : String",
        "  tgtAct  : String",
        "  tgtSec  : String",
        "  tgtIdx  : Nat",
        "  deriving DecidableEq, Repr",
        "",
    ]

    for ci, ch in enumerate(t_chunks):
        items = ", ".join(
            f"⟨{lean_str(a)}, {lean_str(s)}, {lean_status(st)}⟩" for a, s, st in ch
        )
        lines.append(f"def tbl_{ci} : Array RevisedSecEntry := #[{items}]")
    lines.append("def tblChunks : Array (Array RevisedSecEntry) := #[" + ", ".join(f"tbl_{ci}" for ci in range(len(t_chunks))) + "]")
    lines.extend(
        [
            "",
            "def getTarget (i : Nat) : Option RevisedSecEntry :=",
            f"  match tblChunks[i / {CHUNK}]? with",
            "  | none => none",
            f"  | some c => c[i % {CHUNK}]?",
            "",
            "def targetInForce (t : BillAmendTarget) : Bool :=",
            "  match getTarget t.tgtIdx with",
            "  | none => false",
            "  | some e => e.actSlug == t.tgtAct && e.secNum == t.tgtSec && e.status == .inForce",
            "",
            "def targetRepealed (t : BillAmendTarget) : Bool :=",
            "  match getTarget t.tgtIdx with",
            "  | none => false",
            "  | some e => e.actSlug == t.tgtAct && e.secNum == t.tgtSec && e.status == .repealed",
            "",
            "theorem targetInForce_sound (t : BillAmendTarget) (h : targetInForce t = true) :",
            "    ∃ e, getTarget t.tgtIdx = some e ∧ e.actSlug = t.tgtAct ∧ e.secNum = t.tgtSec ∧ e.status = .inForce := by",
            "  unfold targetInForce at h",
            "  cases hg : getTarget t.tgtIdx with",
            "  | none => simp [hg] at h",
            "  | some e =>",
            "    simp only [hg, Bool.and_eq_true, beq_iff_eq] at h",
            "    exact ⟨e, rfl, h.1.1, h.1.2, h.2⟩",
            "",
            "theorem targetRepealed_sound (t : BillAmendTarget) (h : targetRepealed t = true) :",
            "    ∃ e, getTarget t.tgtIdx = some e ∧ e.actSlug = t.tgtAct ∧ e.secNum = t.tgtSec ∧ e.status = .repealed := by",
            "  unfold targetRepealed at h",
            "  cases hg : getTarget t.tgtIdx with",
            "  | none => simp [hg] at h",
            "  | some e =>",
            "    simp only [hg, Bool.and_eq_true, beq_iff_eq] at h",
            "    exact ⟨e, rfl, h.1.1, h.1.2, h.2⟩",
            "",
        ]
    )

    if u_valid:
        v_items = ", ".join(
            f"⟨{lean_str(r['bill_id'])}, {lean_str(r['target_act_slug'])}, {lean_str(r['target_section'])}, {idx_map[(r['target_act_slug'], r['target_section'])]}⟩"
            for r in u_valid
        )
        lines.append(f"def validTargets : List BillAmendTarget := [{v_items}]")
        lines.append("theorem all_bill_amendment_targets_in_force_proved : validTargets.all targetInForce = true := by decide")
        lines.append("")

    if u_repealed:
        r_items = ", ".join(
            f"⟨{lean_str(r['bill_id'])}, {lean_str(r['target_act_slug'])}, {lean_str(r['target_section'])}, {idx_map[(r['target_act_slug'], r['target_section'])]}⟩"
            for r in u_repealed
        )
        lines.append(f"def repealedTargets : List BillAmendTarget := [{r_items}]")
        lines.append("theorem all_bill_amendment_targets_repealed_proved : repealedTargets.all targetRepealed = true := by decide")
        lines.append("")

    lines.extend(["end IeLaw.Bills.AmendmentLint", ""])

    OUT_LEAN.parent.mkdir(parents=True, exist_ok=True)
    content = "\n".join(lines)
    if not OUT_LEAN.exists() or OUT_LEAN.read_text(encoding="utf-8") != content:
        OUT_LEAN.write_text(content, encoding="utf-8")

    print(
        f"[bill_amendments] scanned {bills_scanned} live 2026 Bill PDFs against 587 Revised Acts: "
        f"{len(u_valid)} in-corpus targets ({len(amend_directives)} amendment directives + {len(plain_citations)} citations), "
        f"{len(u_repealed)} repealed, {len(u_uncomm)} uncommenced, {len(u_missing)} missing, {len(u_ooc)} out-of-corpus"
    )


if __name__ == "__main__":
    main()
