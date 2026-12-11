#!/usr/bin/env python3
"""Build a Cross-Act Citation Graph across all 587 consolidated LRC Revised Acts of Ireland,
finding live sections of Act A that cite REPEALED or valid sections of Act B, and generating
IeLaw/CrossAct/Graph.lean for Lean 4 kernel verification."""

from __future__ import annotations

import json
import re
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
REVISED_DIR = ROOT / "data" / "revised"
OUT_JSON = ROOT / "data" / "cross_act_summary.json"
OUT_LEAN = ROOT / "IeLaw" / "CrossAct" / "Graph.lean"

# Match explicit cross-Act citations:
# "section 42 of the Residential Tenancies Act 2004" or "section 33AK(5) of the Central Bank Act 1942"
CROSS_ACT_RE = re.compile(
    r"\bsection\s+(\d+[A-Z]{0,4})(?:\s*\([^)]+\))*\s+of\s+the\s+([A-Z][A-Za-z0-9(),’'& -]{3,95}?\s+Act,?\s*\d{4})\b"
)

SAVING_REPEAL_RE = re.compile(
    r"\b(?:"
    r"notwithstanding\s+(?:the\s+)?repeal|"
    r"despite\s+(?:the\s+)?repeal|"
    r"prior\s+to\s+(?:its|the|such)\s+repeal|"
    r"before\s+(?:its|the|such)\s+repeal|"
    r"immediately\s+before\s+(?:the|that)\s+(?:commencement|repeal|dissolution|transfer|establishment|passing|operative)|"
    r"in\s+force\s+(?:immediately\s+)?before\s+(?:the|that)|"
    r"continue(?:s|d)?\s+to\s+(?:have\s+effect|apply|be\s+in\s+force)|"
    r"shall\s+continue\s+(?:in\s+force|to\s+apply|to\s+have\s+effect)|"
    r"has\s+not\s+yet\s+been\s+(?:determined|decided|completed|finalised)|"
    r"repealed\s+by\s+(?:this\s+Act|section)|"
    r"former\s+section|"
    r"as\s+it\s+stood\s+before"
    r")\b",
    re.IGNORECASE,
)


def norm_title(t: str) -> str:
    t = t.lower().replace(",", "").replace("’", "'")
    t = re.sub(r"\s+", " ", t).strip()
    return t


def lean_str(s: str) -> str:
    escaped = s.replace("\\", "\\\\").replace('"', '\\"').replace("\r", "").replace("\n", " ")
    return f'"{escaped}"'


def main() -> None:
    index = json.loads((REVISED_DIR / "index.json").read_text(encoding="utf-8"))

    # Load title -> Act lookup
    acts_by_title: dict[str, dict] = {}
    acts_loaded: list[dict] = []
    for e in index:
        act = json.loads((ROOT / e["json"]).read_text(encoding="utf-8"))
        acts_loaded.append(act)
        nt = norm_title(act["title"])
        acts_by_title[nt] = act

    valid_edges: list[dict] = []
    repealed_edges: list[dict] = []
    saving_edges: list[dict] = []
    missing_edges: list[dict] = []

    # Precompute section status map per Act
    status_maps: dict[str, dict[str, str]] = {}
    repeal_maps: dict[str, dict[str, str]] = {}
    for act in acts_loaded:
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

    for src_act in acts_loaded:
        src_slug = src_act["slug"]
        for s in src_act["sections"]:
            if s["status"] != "inForce":
                continue
            # Skip consequential amending sections that are modifying the target Act
            if re.match(r"^(?:Amendment|Amendments|Insertion|Substitution|Repeal|Revocation)\s+of\b", s.get("title", ""), re.I):
                continue
            text = s.get("text", "")
            if re.search(r"\b(?:Act\s+(?:of\s+)?\d{4}|Principal\s+Act)\s+is\s+(?:hereby\s+)?amended\b", text[:400], re.I):
                continue
            unquoted = re.sub(r"“[^”]{20,}”", " ", text)

            for m in CROSS_ACT_RE.finditer(unquoted):
                tgt_sec = m.group(1)
                tgt_title_raw = m.group(2)
                tgt_act = acts_by_title.get(norm_title(tgt_title_raw))
                if tgt_act is None or tgt_act["slug"] == src_slug:
                    continue
                tgt_slug = tgt_act["slug"]
                sm = status_maps[tgt_slug]
                q = unquoted[max(0, m.start() - 30) : min(len(unquoted), m.end() + 40)].strip()
                ctx = unquoted[max(0, m.start() - 160) : min(len(unquoted), m.end() + 160)].strip()
                edge = {
                    "src_slug": src_slug,
                    "src_title": src_act["title"],
                    "src_url": src_act["url"],
                    "src_section": s["number"],
                    "tgt_slug": tgt_slug,
                    "tgt_title": tgt_act["title"],
                    "tgt_url": tgt_act["url"],
                    "tgt_section": tgt_sec,
                    "quote": q,
                }
                if tgt_sec in sm:
                    if sm[tgt_sec] == "inForce":
                        valid_edges.append(edge)
                    else:
                        edge["repeal_note"] = repeal_maps[tgt_slug].get(tgt_sec, "")
                        if SAVING_REPEAL_RE.search(ctx):
                            saving_edges.append(edge)
                        else:
                            repealed_edges.append(edge)
                else:
                    missing_edges.append(edge)

    # Deduplicate repealed, saving, and valid edges by (src_slug, src_section, tgt_slug, tgt_section)
    def dedup_edges(edges: list[dict]) -> list[dict]:
        seen = set()
        out = []
        for e in edges:
            k = (e["src_slug"], e["src_section"], e["tgt_slug"], e["tgt_section"])
            if k not in seen:
                seen.add(k)
                out.append(e)
        return out

    unique_rep = dedup_edges(repealed_edges)
    unique_sav = dedup_edges(saving_edges)
    unique_val = dedup_edges(valid_edges)

    summary = {
        "valid_cross_act_edges": len(unique_val),
        "repealed_cross_act_edges": len(unique_rep),
        "saving_cross_act_edges": len(unique_sav),
        "missing_cross_act_edges": len(missing_edges),
        "repealed_findings": unique_rep,
        "saving_findings": unique_sav,
    }
    OUT_JSON.write_text(json.dumps(summary, indent=2, ensure_ascii=False), encoding="utf-8")

    # Emit Lean 4 cross-Act graph verification module checking BOTH source (inForce=true)
    # and target (inForce=true or inForce=false) directly inside Lean 4's kernel!
    OUT_LEAN.parent.mkdir(parents=True, exist_ok=True)
    involved_acts = sorted(
        {e["src_slug"] for e in unique_val}
        | {e["tgt_slug"] for e in unique_val}
        | {e["src_slug"] for e in unique_rep}
        | {e["tgt_slug"] for e in unique_rep}
    )
    tgt_idx_map: dict[tuple[str, str], tuple[int, bool]] = {}
    tgt_entries: list[tuple[str, str, bool]] = []
    for aslug in involved_acts:
        for sec_num, st in sorted(status_maps[aslug].items()):
            idx = len(tgt_entries)
            in_f = st == "inForce"
            tgt_idx_map[(aslug, sec_num)] = (idx, in_f)
            tgt_entries.append((aslug, sec_num, in_f))

    # Chunk target entries into 200-item arrays (two-level O(1) lookup, zero array copying!)
    CHUNK = 200
    t_chunks = [tgt_entries[i : i + CHUNK] for i in range(0, len(tgt_entries), CHUNK)] or [[]]

    lines = [
        "import IeLaw.Kernel",
        "",
        "/-!",
        "# IeLaw.CrossAct.Graph (Generated)",
        "",
        "Whole-of-Ireland Cross-Act Citation Graph across all 587 consolidated LRC Revised Acts.",
        f"Proves {len(unique_val):,} valid cross-Act citations and {len(unique_rep):,} live citations to REPEALED sections in another Act.",
        "-/",
        "",
        "namespace IeLaw.CrossAct.Graph",
        "",
        "set_option maxRecDepth 50000",
        "set_option maxHeartbeats 4000000",
        "",
        "structure TargetEntry where",
        "  actSlug : String",
        "  secNum  : String",
        "  inForce : Bool",
        "  deriving DecidableEq, Repr",
        "",
        "structure CrossActEdge where",
        "  srcAct  : String",
        "  srcSec  : String",
        "  srcIdx  : Nat",
        "  tgtAct  : String",
        "  tgtSec  : String",
        "  tgtIdx  : Nat",
        "  deriving DecidableEq, Repr",
        "",
    ]

    for ci, ch in enumerate(t_chunks):
        items = ", ".join(
            f"⟨{lean_str(a)}, {lean_str(s)}, {'true' if inf else 'false'}⟩" for a, s, inf in ch
        )
        lines.append(f"def tbl_{ci} : Array TargetEntry := #[{items}]")
    lines.append(f"def tblChunks : Array (Array TargetEntry) := #[" + ", ".join(f"tbl_{ci}" for ci in range(len(t_chunks))) + "]")
    lines.extend(
        [
            "",
            f"def getTarget (i : Nat) : Option TargetEntry :=",
            f"  match tblChunks[i / {CHUNK}]? with",
            "  | none => none",
            f"  | some c => c[i % {CHUNK}]?",
            "",
            "def edgeValidInForce (e : CrossActEdge) : Bool :=",
            "  match getTarget e.srcIdx, getTarget e.tgtIdx with",
            "  | some s, some t =>",
            "    s.actSlug == e.srcAct && s.secNum == e.srcSec && s.inForce &&",
            "    t.actSlug == e.tgtAct && t.secNum == e.tgtSec && t.inForce",
            "  | _, _ => false",
            "",
            "def edgeTargetsRepealed (e : CrossActEdge) : Bool :=",
            "  match getTarget e.srcIdx, getTarget e.tgtIdx with",
            "  | some s, some t =>",
            "    s.actSlug == e.srcAct && s.secNum == e.srcSec && s.inForce &&",
            "    t.actSlug == e.tgtAct && t.secNum == e.tgtSec && !t.inForce",
            "  | _, _ => false",
            "",
            "theorem edgeValidInForce_sound (e : CrossActEdge) (h : edgeValidInForce e = true) :",
            "    ∃ s t, getTarget e.srcIdx = some s ∧ s.actSlug = e.srcAct ∧ s.secNum = e.srcSec ∧ s.inForce = true ∧",
            "           getTarget e.tgtIdx = some t ∧ t.actSlug = e.tgtAct ∧ t.secNum = e.tgtSec ∧ t.inForce = true := by",
            "  unfold edgeValidInForce at h",
            "  cases hs : getTarget e.srcIdx with",
            "  | none => simp [hs] at h",
            "  | some s =>",
            "    cases ht : getTarget e.tgtIdx with",
            "    | none => simp [hs, ht] at h",
            "    | some t =>",
            "      simp only [hs, ht, Bool.and_eq_true, beq_iff_eq] at h",
            "      exact ⟨s, t, rfl, h.1.1.1.1.1, h.1.1.1.1.2, h.1.1.1.2, rfl, h.1.1.2, h.1.2, h.2⟩",
            "",
            "theorem edgeTargetsRepealed_sound (e : CrossActEdge) (h : edgeTargetsRepealed e = true) :",
            "    ∃ s t, getTarget e.srcIdx = some s ∧ s.actSlug = e.srcAct ∧ s.secNum = e.srcSec ∧ s.inForce = true ∧",
            "           getTarget e.tgtIdx = some t ∧ t.actSlug = e.tgtAct ∧ t.secNum = e.tgtSec ∧ t.inForce = false := by",
            "  unfold edgeTargetsRepealed at h",
            "  cases hs : getTarget e.srcIdx with",
            "  | none => simp [hs] at h",
            "  | some s =>",
            "    cases ht : getTarget e.tgtIdx with",
            "    | none => simp [hs, ht] at h",
            "    | some t =>",
            "      simp only [hs, ht, Bool.and_eq_true, beq_iff_eq, Bool.not_eq_true'] at h",
            "      exact ⟨s, t, rfl, h.1.1.1.1.1, h.1.1.1.1.2, h.1.1.1.2, rfl, h.1.1.2, h.1.2, h.2⟩",
            "",
        ]
    )

    # Chunk valid edges & repealed edges
    v_chunks = [unique_val[i : i + 180] for i in range(0, len(unique_val), 180)] or [[]]
    for ci, ch in enumerate(v_chunks):
        items = ", ".join(
            f"⟨{lean_str(e['src_slug'])}, {lean_str(e['src_section'])}, {tgt_idx_map[(e['src_slug'], e['src_section'])][0]}, "
            f"{lean_str(e['tgt_slug'])}, {lean_str(e['tgt_section'])}, {tgt_idx_map[(e['tgt_slug'], e['tgt_section'])][0]}⟩"
            for e in ch
        )
        lines.append(f"def validEdges_{ci} : List CrossActEdge := [{items}]")
        lines.append(f"private theorem validEdges_ok_{ci} : validEdges_{ci}.all edgeValidInForce = true := by decide")

    v_conj_t = " ∧ ".join(f"validEdges_{ci}.all edgeValidInForce = true" for ci in range(len(v_chunks)))
    v_conj_p = f"validEdges_ok_0" if len(v_chunks) == 1 else "⟨" + ", ".join(f"validEdges_ok_{ci}" for ci in range(len(v_chunks))) + "⟩"
    lines.append(f"theorem all_valid_cross_act_edges_proved : {v_conj_t} := {v_conj_p}")
    lines.append("")

    r_chunks = [unique_rep[i : i + 180] for i in range(0, len(unique_rep), 180)] or [[]]
    for ci, ch in enumerate(r_chunks):
        items = ", ".join(
            f"⟨{lean_str(e['src_slug'])}, {lean_str(e['src_section'])}, {tgt_idx_map[(e['src_slug'], e['src_section'])][0]}, "
            f"{lean_str(e['tgt_slug'])}, {lean_str(e['tgt_section'])}, {tgt_idx_map[(e['tgt_slug'], e['tgt_section'])][0]}⟩"
            for e in ch
        )
        lines.append(f"def repealedEdges_{ci} : List CrossActEdge := [{items}]")
        lines.append(f"private theorem repealedEdges_ok_{ci} : repealedEdges_{ci}.all edgeTargetsRepealed = true := by decide")

    r_conj_t = " ∧ ".join(f"repealedEdges_{ci}.all edgeTargetsRepealed = true" for ci in range(len(r_chunks)))
    r_conj_p = f"repealedEdges_ok_0" if len(r_chunks) == 1 else "⟨" + ", ".join(f"repealedEdges_ok_{ci}" for ci in range(len(r_chunks))) + "⟩"
    lines.append(f"theorem all_repealed_cross_act_edges_proved : {r_conj_t} := {r_conj_p}")
    lines.extend(["", "end IeLaw.CrossAct.Graph", ""])

    content = "\n".join(lines)
    if not OUT_LEAN.exists() or OUT_LEAN.read_text(encoding="utf-8") != content:
        OUT_LEAN.write_text(content, encoding="utf-8")

    print(
        f"[cross_act] {len(unique_val):,} valid cross-Act edges, "
        f"{len(unique_rep):,} LIVE->REPEALED cross-Act bugs, "
        f"{len(missing_edges):,} missing cross-Act candidates"
    )
    for e in unique_rep[:8]:
        print(
            f"  BUG: {e['src_title'][:38]} s.{e['src_section']} -> "
            f"REPEALED {e['tgt_title'][:38]} s.{e['tgt_section']} ({e.get('repeal_note', '')[:55]})"
        )


if __name__ == "__main__":
    main()
