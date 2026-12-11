#!/usr/bin/env python3
"""Build a Cross-Act Citation Graph across all 587 consolidated LRC Revised Acts of Ireland,
strictly separating repealing/amending clauses, amendment-history parentheticals, transitional
savings, LRC E-note re-enactment resolutions, and uncommenced sections before emitting
`IeLaw/CrossAct/Graph.lean` for both-endpoint Lean 4 verification."""

from __future__ import annotations

import json
import re
from pathlib import Path

from law_patterns import (
    AMENDING_OR_REPEAL_TITLE_RE,
    AMEND_PAREN_NESTED_RE,
    HISTORY_PRECEDING_RE,
    OPERATIVE_REPEAL_OR_AMEND_RE,
    SAVING_REPEAL_RE,
)

ROOT = Path(__file__).resolve().parent.parent
REVISED_DIR = ROOT / "data" / "revised"
OUT_JSON = ROOT / "data" / "cross_act_summary.json"
OUT_LEAN = ROOT / "IeLaw" / "CrossAct" / "Graph.lean"

# Match explicit cross-Act citations after amendment-history parentheticals are stripped
CROSS_ACT_RE = re.compile(
    r"\bsection\s+(\d+[A-Z]{0,4})(?:\s*\(\s*[a-z0-9]+\s*\))*\s+of\s+the\s+([A-Z][A-Za-z0-9(),’'& -]{3,95}?\s+Act,?\s*\d{4})\b"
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

    acts_by_title: dict[str, dict] = {}
    acts_loaded: list[dict] = []
    for e in index:
        act = json.loads((ROOT / e["json"]).read_text(encoding="utf-8"))
        acts_loaded.append(act)
        acts_by_title[norm_title(act["title"])] = act

    status_maps: dict[str, dict[str, str]] = {}
    repeal_maps: dict[str, dict[str, str]] = {}
    reenact_maps: dict[str, dict[str, str]] = {}
    for act in acts_loaded:
        sm: dict[str, str] = {}
        rm: dict[str, str] = {}
        em: dict[str, str] = {}
        for s in act["sections"]:
            num = s["number"]
            if num not in sm or s["status"] == "inForce":
                sm[num] = s["status"]
            if s.get("repeal_note"):
                rm[num] = s["repeal_note"]
            if s.get("reenactment_note"):
                em[num] = s["reenactment_note"]
        status_maps[act["slug"]] = sm
        repeal_maps[act["slug"]] = rm
        reenact_maps[act["slug"]] = em

    valid_edges: list[dict] = []
    repealed_edges: list[dict] = []
    saving_edges: list[dict] = []
    reenact_edges: list[dict] = []
    uncomm_edges: list[dict] = []
    missing_edges: list[dict] = []

    for src_act in acts_loaded:
        src_slug = src_act["slug"]
        for s in src_act["sections"]:
            if s["status"] != "inForce":
                continue
            if s.get("is_amending", False) or AMENDING_OR_REPEAL_TITLE_RE.match(s.get("title", "")):
                continue
            text = s.get("text", "")
            if re.search(r"\b(?:Act\s+(?:of\s+)?\d{4}|Principal\s+Act)\s+is\s+(?:hereby\s+)?amended\b", text[:400], re.I):
                continue
            if re.search(r"\bthe\s+following\s+(?:are|is)\s+(?:hereby\s+)?repealed\b", text[:250], re.I):
                continue

            # Strip quoted amendment blocks AND nested "(as amended by section ...)" parentheticals
            # so Refugee Act 1996 s.13 (as amended by Immigration Act 2003 s.7(h)) never binds s.13 to Immigration Act 2003!
            cleaned = re.sub(r"“[^”]{20,}”", " ", text)
            cleaned = AMEND_PAREN_NESTED_RE.sub(" ", cleaned)
            cleaned = re.sub(r"\s+", " ", cleaned)

            for m in CROSS_ACT_RE.finditer(cleaned):
                before = cleaned[max(0, m.start() - 50) : m.start()]
                clause = cleaned[max(0, m.start() - 40) : min(len(cleaned), m.end() + 70)]
                if HISTORY_PRECEDING_RE.search(before):
                    continue
                if OPERATIVE_REPEAL_OR_AMEND_RE.search(clause):
                    continue

                tgt_sec = m.group(1)
                tgt_title_raw = m.group(2)
                tgt_act = acts_by_title.get(norm_title(tgt_title_raw))
                if tgt_act is None or tgt_act["slug"] == src_slug:
                    continue
                tgt_slug = tgt_act["slug"]
                sm = status_maps[tgt_slug]
                q = cleaned[max(0, m.start() - 30) : min(len(cleaned), m.end() + 40)].strip()
                ctx = cleaned[max(0, m.start() - 160) : min(len(cleaned), m.end() + 160)].strip()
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
                st = sm.get(tgt_sec)
                if st == "inForce":
                    valid_edges.append(edge)
                elif st == "repealed":
                    edge["repeal_note"] = repeal_maps[tgt_slug].get(tgt_sec, "")
                    if tgt_sec in reenact_maps[tgt_slug]:
                        edge["reenactment_note"] = reenact_maps[tgt_slug][tgt_sec]
                        reenact_edges.append(edge)
                    elif SAVING_REPEAL_RE.search(ctx):
                        saving_edges.append(edge)
                    else:
                        repealed_edges.append(edge)
                elif st == "uncommenced":
                    uncomm_edges.append(edge)
                else:
                    missing_edges.append(edge)

    def dedup_edges(edges: list[dict]) -> list[dict]:
        seen = set()
        out = []
        for e in edges:
            k = (e["src_slug"], e["src_section"], e["tgt_slug"], e["tgt_section"])
            if k not in seen:
                seen.add(k)
                out.append(e)
        return out

    unique_sav = dedup_edges(saving_edges)
    sav_keys = {(e["src_slug"], e["src_section"], e["tgt_slug"], e["tgt_section"]) for e in unique_sav}
    unique_reenact = dedup_edges(reenact_edges)
    reenact_keys = {(e["src_slug"], e["src_section"], e["tgt_slug"], e["tgt_section"]) for e in unique_reenact}

    # Enforce ZERO overlap between faults.csv and transitional_savings.csv / resolved_by_reenactment.csv!
    unique_rep = [
        e
        for e in dedup_edges(repealed_edges)
        if (e["src_slug"], e["src_section"], e["tgt_slug"], e["tgt_section"]) not in sav_keys
        and (e["src_slug"], e["src_section"], e["tgt_slug"], e["tgt_section"]) not in reenact_keys
    ]
    unique_uncomm = dedup_edges(uncomm_edges)
    unique_val = dedup_edges(valid_edges)
    unique_miss = dedup_edges(missing_edges)

    summary = {
        "valid_cross_act_edges": len(unique_val),
        "repealed_cross_act_edges": len(unique_rep),
        "saving_cross_act_edges": len(unique_sav),
        "reenactment_resolved_cross_act_edges": len(unique_reenact),
        "uncommenced_cross_act_edges": len(unique_uncomm),
        "missing_cross_act_edges": len(unique_miss),
        "repealed_findings": unique_rep,
        "saving_findings": unique_sav,
        "reenactment_findings": unique_reenact,
        "uncommenced_findings": unique_uncomm,
        "missing_findings": unique_miss,
    }
    OUT_JSON.write_text(json.dumps(summary, indent=2, ensure_ascii=False), encoding="utf-8")

    # Emit Lean 4 cross-Act graph verification module checking BOTH source and target status!
    OUT_LEAN.parent.mkdir(parents=True, exist_ok=True)
    involved_acts = sorted(
        {e["src_slug"] for e in unique_val}
        | {e["tgt_slug"] for e in unique_val}
        | {e["src_slug"] for e in unique_rep}
        | {e["tgt_slug"] for e in unique_rep}
    )
    tgt_idx_map: dict[tuple[str, str], tuple[int, str]] = {}
    tgt_entries: list[tuple[str, str, str]] = []
    for aslug in involved_acts:
        for sec_num, st in sorted(status_maps[aslug].items()):
            idx = len(tgt_entries)
            tgt_idx_map[(aslug, sec_num)] = (idx, st)
            tgt_entries.append((aslug, sec_num, st))

    def lean_status(st: str) -> str:
        if st == "inForce":
            return ".inForce"
        if st == "uncommenced":
            return ".uncommenced"
        return ".repealed"

    CHUNK = 200
    t_chunks = [tgt_entries[i : i + CHUNK] for i in range(0, len(tgt_entries), CHUNK)] or [[]]

    lines = [
        "import IeLaw.Kernel",
        "",
        "/-!",
        "# IeLaw.CrossAct.Graph (Generated)",
        "",
        "Whole-of-Ireland Cross-Act Citation Graph across all 587 consolidated LRC Revised Acts.",
        f"Checks both endpoints for {len(unique_val):,} valid cross-Act citations and {len(unique_rep):,} non-saving live citations to repealed sections.",
        "-/",
        "",
        "namespace IeLaw.CrossAct.Graph",
        "open IeLaw",
        "",
        "set_option maxRecDepth 50000",
        "set_option maxHeartbeats 4000000",
        "",
        "structure TargetEntry where",
        "  actSlug : String",
        "  secNum  : String",
        "  status  : ProvisionStatus",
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
            f"⟨{lean_str(a)}, {lean_str(s)}, {lean_status(st)}⟩" for a, s, st in ch
        )
        lines.append(f"def tbl_{ci} : Array TargetEntry := #[{items}]")
    lines.append("def tblChunks : Array (Array TargetEntry) := #[" + ", ".join(f"tbl_{ci}" for ci in range(len(t_chunks))) + "]")
    lines.extend(
        [
            "",
            "def getTarget (i : Nat) : Option TargetEntry :=",
            f"  match tblChunks[i / {CHUNK}]? with",
            "  | none => none",
            f"  | some c => c[i % {CHUNK}]?",
            "",
            "def edgeValidInForce (e : CrossActEdge) : Bool :=",
            "  match getTarget e.srcIdx, getTarget e.tgtIdx with",
            "  | some s, some t =>",
            "    s.actSlug == e.srcAct && s.secNum == e.srcSec && s.status == .inForce &&",
            "    t.actSlug == e.tgtAct && t.secNum == e.tgtSec && t.status == .inForce",
            "  | _, _ => false",
            "",
            "def edgeTargetsRepealed (e : CrossActEdge) : Bool :=",
            "  match getTarget e.srcIdx, getTarget e.tgtIdx with",
            "  | some s, some t =>",
            "    s.actSlug == e.srcAct && s.secNum == e.srcSec && s.status == .inForce &&",
            "    t.actSlug == e.tgtAct && t.secNum == e.tgtSec && t.status == .repealed",
            "  | _, _ => false",
            "",
            "theorem edgeValidInForce_sound (e : CrossActEdge) (h : edgeValidInForce e = true) :",
            "    ∃ s t, getTarget e.srcIdx = some s ∧ s.actSlug = e.srcAct ∧ s.secNum = e.srcSec ∧ s.status = .inForce ∧",
            "           getTarget e.tgtIdx = some t ∧ t.actSlug = e.tgtAct ∧ t.secNum = e.tgtSec ∧ t.status = .inForce := by",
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
            "    ∃ s t, getTarget e.srcIdx = some s ∧ s.actSlug = e.srcAct ∧ s.secNum = e.srcSec ∧ s.status = .inForce ∧",
            "           getTarget e.tgtIdx = some t ∧ t.actSlug = e.tgtAct ∧ t.secNum = e.tgtSec ∧ t.status = .repealed := by",
            "  unfold edgeTargetsRepealed at h",
            "  cases hs : getTarget e.srcIdx with",
            "  | none => simp [hs] at h",
            "  | some s =>",
            "    cases ht : getTarget e.tgtIdx with",
            "    | none => simp [hs, ht] at h",
            "    | some t =>",
            "      simp only [hs, ht, Bool.and_eq_true, beq_iff_eq] at h",
            "      exact ⟨s, t, rfl, h.1.1.1.1.1, h.1.1.1.1.2, h.1.1.1.2, rfl, h.1.1.2, h.1.2, h.2⟩",
            "",
        ]
    )

    if unique_val:
        v_chunks = [unique_val[i : i + 180] for i in range(0, len(unique_val), 180)]
        for ci, ch in enumerate(v_chunks):
            items = ", ".join(
                f"⟨{lean_str(e['src_slug'])}, {lean_str(e['src_section'])}, {tgt_idx_map[(e['src_slug'], e['src_section'])][0]}, "
                f"{lean_str(e['tgt_slug'])}, {lean_str(e['tgt_section'])}, {tgt_idx_map[(e['tgt_slug'], e['tgt_section'])][0]}⟩"
                for e in ch
            )
            lines.append(f"def validEdges_{ci} : List CrossActEdge := [{items}]")
            lines.append(f"private theorem validEdges_ok_{ci} : validEdges_{ci}.all edgeValidInForce = true := by decide")
        v_conj_t = " ∧ ".join(f"validEdges_{ci}.all edgeValidInForce = true" for ci in range(len(v_chunks)))
        v_conj_p = "validEdges_ok_0" if len(v_chunks) == 1 else "⟨" + ", ".join(f"validEdges_ok_{ci}" for ci in range(len(v_chunks))) + "⟩"
        lines.append(f"theorem all_valid_cross_act_edges_proved : {v_conj_t} := {v_conj_p}")
        lines.append("")

    if unique_rep:
        r_chunks = [unique_rep[i : i + 180] for i in range(0, len(unique_rep), 180)]
        for ci, ch in enumerate(r_chunks):
            items = ", ".join(
                f"⟨{lean_str(e['src_slug'])}, {lean_str(e['src_section'])}, {tgt_idx_map[(e['src_slug'], e['src_section'])][0]}, "
                f"{lean_str(e['tgt_slug'])}, {lean_str(e['tgt_section'])}, {tgt_idx_map[(e['tgt_slug'], e['tgt_section'])][0]}⟩"
                for e in ch
            )
            lines.append(f"def repealedEdges_{ci} : List CrossActEdge := [{items}]")
            lines.append(f"private theorem repealedEdges_ok_{ci} : repealedEdges_{ci}.all edgeTargetsRepealed = true := by decide")
        r_conj_t = " ∧ ".join(f"repealedEdges_{ci}.all edgeTargetsRepealed = true" for ci in range(len(r_chunks)))
        r_conj_p = "repealedEdges_ok_0" if len(r_chunks) == 1 else "⟨" + ", ".join(f"repealedEdges_ok_{ci}" for ci in range(len(r_chunks))) + "⟩"
        lines.append(f"theorem all_repealed_cross_act_edges_proved : {r_conj_t} := {r_conj_p}")
        lines.append("")

    lines.extend(["end IeLaw.CrossAct.Graph", ""])

    content = "\n".join(lines)
    if not OUT_LEAN.exists() or OUT_LEAN.read_text(encoding="utf-8") != content:
        OUT_LEAN.write_text(content, encoding="utf-8")

    print(
        f"[cross_act] {len(unique_val):,} valid cross-Act edges, {len(unique_rep):,} flagged repealed edges "
        f"(+{len(unique_sav)} savings, +{len(unique_reenact)} LRC-resolved re-enactments, "
        f"+{len(unique_uncomm)} uncommenced, +{len(unique_miss)} missing)"
    )


if __name__ == "__main__":
    main()
