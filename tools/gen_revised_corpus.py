#!/usr/bin/env python3
"""Generate 20 parallel-compiled Lean 4 shards verifying ALL 587+ consolidated LRC Revised Acts
of Ireland using `CompactAct` (checking BOTH in-force source AND target endpoints in Lean's
kernel, emitting ONLY non-vacuous theorems — zero empty-list filler theorems)."""

from __future__ import annotations

import json
import re
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
DATA_DIR = ROOT / "data"
REVISED_DIR = DATA_DIR / "revised"
OUT_DIR = ROOT / "IeLaw" / "RevisedCorpus"

NUM_SHARDS = 20
SEC_CHUNK = 180
REF_CHUNK = 180
BROKEN_CHUNK = 40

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
    r"as\s+it\s+stood\s+before|"
    r"transitional\s+provisions?|"
    r"saving\s+for"
    r")\b",
    re.IGNORECASE,
)


def lean_str(s: str) -> str:
    escaped = s.replace("\\", "\\\\").replace('"', '\\"').replace("\r", "").replace("\n", " ")
    return f'"{escaped}"'


def write_if_changed(path: Path, content: str) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    if path.exists() and path.read_text(encoding="utf-8") == content:
        return
    path.write_text(content, encoding="utf-8")


def chunked(items: list, size: int) -> list[list]:
    return [items[i : i + size] for i in range(0, len(items), size)]


def emit_act_block(act: dict) -> tuple[list[str], list[str], dict]:
    slug = act["slug"]
    sec_idx: dict[str, tuple[int, bool]] = {}
    for idx, s in enumerate(act["sections"]):
        in_force = s["status"] == "inForce"
        if s["number"] not in sec_idx or (in_force and not sec_idx[s["number"]][1]):
            sec_idx[s["number"]] = (idx, in_force)

    valid_refs_map: dict[tuple[str, str], tuple[int, int]] = {}
    repealed_refs_map: dict[tuple[str, str], tuple[int, int]] = {}
    saving_refs_seen: set[tuple[str, str]] = set()
    absent_refs_map: dict[tuple[str, str], int] = {}

    for s_idx, s in enumerate(act["sections"]):
        if s["status"] != "inForce":
            continue
        snum = s["number"]
        for r in s["refs"]:
            tgt = r["target_section"]
            ctx = r.get("context", r["quote"])
            if tgt in sec_idx and sec_idx[tgt][1]:
                valid_refs_map.setdefault((snum, tgt), (s_idx, sec_idx[tgt][0]))
            elif tgt in sec_idx:
                if SAVING_REPEAL_RE.search(ctx):
                    saving_refs_seen.add((snum, tgt))
                else:
                    repealed_refs_map.setdefault((snum, tgt), (s_idx, sec_idx[tgt][0]))
            else:
                absent_refs_map.setdefault((snum, tgt), s_idx)

    valid_refs = [(src, s_i, tgt, t_i) for (src, tgt), (s_i, t_i) in valid_refs_map.items()]
    repealed_refs = [(src, s_i, tgt, t_i) for (src, tgt), (s_i, t_i) in repealed_refs_map.items()]
    absent_refs = [(src, s_i, tgt) for (src, tgt), s_i in absent_refs_map.items()]

    sec_chunks = chunked(act["sections"], SEC_CHUNK) or [[]]
    ref_chunks = chunked(valid_refs, REF_CHUNK)
    rep_chunks = chunked(repealed_refs, BROKEN_CHUNK)
    abs_chunks = chunked(absent_refs, BROKEN_CHUNK)

    lines: list[str] = [f"namespace {slug}"]
    emitted_thms: list[str] = []

    for ci, sc in enumerate(sec_chunks):
        items = ", ".join(
            f"⟨{lean_str(s['number'])}, {'true' if s['status'] == 'inForce' else 'false'}⟩"
            for s in sc
        )
        lines.append(f"def sc_{ci} : Array CompactSec := #[{items}]")

    chunks_arr = "#[" + ", ".join(f"sc_{ci}" for ci in range(len(sec_chunks))) + "]"
    lines.append(
        f"def doc : CompactAct := ⟨{lean_str(slug)}, {act['year']}, {act['number']}, {SEC_CHUNK}, {chunks_arr}⟩"
    )

    # Emit ONLY non-empty (non-vacuous!) proof theorems
    if ref_chunks:
        for ci, rc in enumerate(ref_chunks):
            items = ", ".join(
                f"⟨{lean_str(src)}, {s_i}, {lean_str(tgt)}, some {t_i}⟩"
                for src, s_i, tgt, t_i in rc
            )
            lines.append(f"def vr_{ci} : List CompactRef := [{items}]")
            lines.append(f"private theorem vr_ok_{ci} : doc.allRefsValid vr_{ci} = true := by decide")

        vr_expr = " ++ ".join(f"vr_{ci}" for ci in range(len(ref_chunks)))
        lines.append(f"def validRefs : List CompactRef := {vr_expr}")

        def build_append(idxs: list[int]) -> str:
            if len(idxs) == 1:
                return f"vr_ok_{idxs[0]}"
            h = idxs[0]
            tail_e = " ++ ".join(f"vr_{i}" for i in idxs[1:])
            return f"doc.allRefsValid_append vr_{h} ({tail_e}) vr_ok_{h} ({build_append(idxs[1:])})"

        lines.append(
            f"theorem valid_refs_proved : doc.allRefsValid validRefs = true := {build_append(list(range(len(ref_chunks))))}"
        )
        emitted_thms.append(f"{slug}.valid_refs_proved")

    if rep_chunks:
        r_thms = []
        for ci, rc in enumerate(rep_chunks):
            items = ", ".join(
                f"⟨{lean_str(src)}, {s_i}, {lean_str(tgt)}, some {t_i}⟩"
                for src, s_i, tgt, t_i in rc
            )
            lines.append(f"def rr_{ci} : List CompactRef := [{items}]")
            lines.append(
                f"private theorem rr_ok_{ci} : rr_{ci}.all doc.refTargetsRepealed = true := by decide"
            )
            r_thms.append(f"rr_ok_{ci}")
        r_type = " ∧ ".join(
            f"rr_{ci}.all doc.refTargetsRepealed = true" for ci in range(len(rep_chunks))
        )
        r_term = r_thms[0] if len(r_thms) == 1 else "⟨" + ", ".join(r_thms) + "⟩"
        lines.append(f"theorem repealed_refs_proved : {r_type} := {r_term}")
        emitted_thms.append(f"{slug}.repealed_refs_proved")

    if abs_chunks:
        a_thms = []
        for ci, ac in enumerate(abs_chunks):
            items = ", ".join(
                f"⟨{lean_str(src)}, {s_i}, {lean_str(tgt)}, none⟩" for src, s_i, tgt in ac
            )
            lines.append(f"def ar_{ci} : List CompactRef := [{items}]")
            lines.append(
                f"private theorem ar_ok_{ci} : ar_{ci}.all doc.refAbsent = true := by decide"
            )
            a_thms.append(f"ar_ok_{ci}")
        a_type = " ∧ ".join(
            f"ar_{ci}.all doc.refAbsent = true" for ci in range(len(abs_chunks))
        )
        a_term = a_thms[0] if len(a_thms) == 1 else "⟨" + ", ".join(a_thms) + "⟩"
        lines.append(f"theorem absent_refs_proved : {a_type} := {a_term}")
        emitted_thms.append(f"{slug}.absent_refs_proved")

    lines.append(f"end {slug}")
    lines.append("")

    meta = {
        "slug": slug,
        "year": act["year"],
        "number": act["number"],
        "title": act["title"],
        "updated_to": act.get("updated_to", ""),
        "url": act["url"],
        "sections": len(act["sections"]),
        "repealed_sections": act["repealed_count"],
        "valid_refs": len(valid_refs),
        "repealed_refs": len(repealed_refs),
        "saving_refs": len(saving_refs_seen),
        "missing_refs": len(absent_refs),
    }
    return lines, emitted_thms, meta


def main() -> None:
    index = json.loads((REVISED_DIR / "index.json").read_text(encoding="utf-8"))
    OUT_DIR.mkdir(parents=True, exist_ok=True)

    weighted = sorted(index, key=lambda e: -e["section_count"])
    buckets: list[list[dict]] = [[] for _ in range(NUM_SHARDS)]
    bucket_load = [0] * NUM_SHARDS
    for e in weighted:
        lightest = min(range(NUM_SHARDS), key=lambda i: bucket_load[i])
        buckets[lightest].append(e)
        bucket_load[lightest] += e["section_count"] + e["ref_count"]

    shard_names: list[str] = []
    shard_summary_thms: list[str] = []
    all_meta: list[dict] = []

    for si, bucket in enumerate(buckets):
        if not bucket:
            continue
        bucket.sort(key=lambda e: (e["year"], e["number"]))
        sname = f"Shard{si:02d}"
        shard_names.append(sname)

        lines: list[str] = [
            "import IeLaw.Kernel",
            "",
            f"/-! # IeLaw.RevisedCorpus.{sname} (Generated) — {len(bucket)} consolidated LRC Revised Acts -/",
            "",
            f"namespace IeLaw.RevisedCorpus.{sname}",
            "open IeLaw",
            "",
            "set_option maxRecDepth 50000",
            "set_option maxHeartbeats 4000000",
            "",
        ]

        for e in bucket:
            act = json.loads((ROOT / e["json"]).read_text(encoding="utf-8"))
            block, thms, meta = emit_act_block(act)
            meta["shard"] = sname
            all_meta.append(meta)
            lines.extend(block)
            for t in thms:
                shard_summary_thms.append(f"IeLaw.RevisedCorpus.{sname}.{t}")

        lines.append(f"end IeLaw.RevisedCorpus.{sname}")
        lines.append("")
        write_if_changed(OUT_DIR / f"{sname}.lean", "\n".join(lines))

    umbrella = [f"import IeLaw.RevisedCorpus.{s}" for s in shard_names] + [""]
    write_if_changed(ROOT / "IeLaw" / "RevisedCorpus.lean", "\n".join(umbrella))

    all_meta.sort(key=lambda m: (m["year"], m["number"]))
    (DATA_DIR / "revised_corpus_summary.json").write_text(
        json.dumps(all_meta, indent=2, ensure_ascii=False), encoding="utf-8"
    )
    (DATA_DIR / "revised_corpus_theorems.json").write_text(
        json.dumps(shard_summary_thms, indent=2), encoding="utf-8"
    )
    tot_secs = sum(m["sections"] for m in all_meta)
    tot_rep_sec = sum(m["repealed_sections"] for m in all_meta)
    tot_valid = sum(m["valid_refs"] for m in all_meta)
    tot_rep = sum(m["repealed_refs"] for m in all_meta)
    tot_sav = sum(m["saving_refs"] for m in all_meta)
    tot_miss = sum(m["missing_refs"] for m in all_meta)
    print(
        f"[gen_revised_corpus] generated {len(shard_names)} Lean shards covering {len(all_meta)} Revised Acts: "
        f"{tot_secs:,} sections ({tot_rep_sec:,} repealed), {tot_valid:,} unique valid refs, "
        f"{tot_rep:,} unique dangling repealed refs (+{tot_sav:,} transitional savings separated), "
        f"{tot_miss:,} unique absent candidates ({len(shard_summary_thms):,} non-vacuous theorems)"
    )


if __name__ == "__main__":
    main()
