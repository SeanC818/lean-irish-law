#!/usr/bin/env python3
"""Generate 20 parallel-compiled Lean 4 shards verifying ALL 587+ consolidated LRC Revised Acts
of Ireland (35,000+ sections, 40,000+ cross-references) using `CompactAct` with zero custom axioms."""

from __future__ import annotations

import json
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
DATA_DIR = ROOT / "data"
REVISED_DIR = DATA_DIR / "revised"
OUT_DIR = ROOT / "IeLaw" / "RevisedCorpus"

NUM_SHARDS = 20
SEC_CHUNK = 180
REF_CHUNK = 180
BROKEN_CHUNK = 40


def lean_str(s: str) -> str:
    escaped = s.replace("\\", "\\\\").replace('"', '\\"').replace("\r", "").replace("\n", " ")
    return f'"{escaped}"'


def write_if_changed(path: Path, content: str) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    if path.exists() and path.read_text(encoding="utf-8") == content:
        return
    path.write_text(content, encoding="utf-8")


def chunked(items: list, size: int) -> list[list]:
    return [items[i : i + size] for i in range(0, len(items), size)] or [[]]


def emit_act_block(act: dict) -> tuple[list[str], str, str, dict]:
    slug = act["slug"]
    sec_idx: dict[str, tuple[int, bool]] = {}
    for idx, s in enumerate(act["sections"]):
        in_force = s["status"] == "inForce"
        # Prefer an in-force section if duplicate numbers exist
        if s["number"] not in sec_idx or (in_force and not sec_idx[s["number"]][1]):
            sec_idx[s["number"]] = (idx, in_force)

    valid_refs: list[tuple[str, str, int]] = []
    broken_refs: list[tuple[str, str]] = []
    repealed_refs_count = 0
    missing_refs_count = 0
    for s in act["sections"]:
        if s["status"] != "inForce":
            continue
        for r in s["refs"]:
            tgt = r["target_section"]
            if tgt in sec_idx and sec_idx[tgt][1]:
                valid_refs.append((s["number"], tgt, sec_idx[tgt][0]))
            else:
                broken_refs.append((s["number"], tgt))
                if tgt in sec_idx:
                    repealed_refs_count += 1
                else:
                    missing_refs_count += 1

    # Deduplicate broken refs per (src, tgt) inside Lean kernel to keep proof reduction fast
    broken_dedup: list[tuple[str, str]] = list(dict.fromkeys(broken_refs))

    sec_chunks = chunked(act["sections"], SEC_CHUNK)
    ref_chunks = chunked(valid_refs, REF_CHUNK)
    brk_chunks = chunked(broken_dedup, BROKEN_CHUNK)

    lines: list[str] = [f"namespace {slug}"]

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

    for ci, rc in enumerate(ref_chunks):
        items = ", ".join(
            f"⟨{lean_str(src)}, {lean_str(tgt)}, some {idx}⟩" for src, tgt, idx in rc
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

    if broken_dedup:
        b_thms = []
        for ci, bc in enumerate(brk_chunks):
            items = ", ".join(f"⟨{lean_str(src)}, {lean_str(tgt)}, none⟩" for src, tgt in bc)
            lines.append(f"def br_{ci} : List CompactRef := [{items}]")
            lines.append(
                f"private theorem br_ok_{ci} : br_{ci}.all doc.refMissingOrRepealed = true := by decide"
            )
            b_thms.append(f"br_ok_{ci}")
        b_type = " ∧ ".join(
            f"br_{ci}.all doc.refMissingOrRepealed = true" for ci in range(len(brk_chunks))
        )
        b_term = b_thms[0] if len(b_thms) == 1 else "⟨" + ", ".join(b_thms) + "⟩"
        lines.append(f"theorem broken_refs_proved : {b_type} := {b_term}")
    else:
        lines.append("theorem broken_refs_proved : ([] : List CompactRef).all doc.refMissingOrRepealed = true := by decide")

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
        "broken_refs": len(broken_refs),
        "repealed_refs": repealed_refs_count,
        "missing_refs": missing_refs_count,
    }
    return lines, f"{slug}.valid_refs_proved", f"{slug}.broken_refs_proved", meta


def main() -> None:
    index = json.loads((REVISED_DIR / "index.json").read_text(encoding="utf-8"))
    OUT_DIR.mkdir(parents=True, exist_ok=True)

    # Distribute Acts round-robin by section count so every shard compiles in balanced wall time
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

        valid_conj_types: list[str] = []
        valid_conj_terms: list[str] = []
        for e in bucket:
            act = json.loads((ROOT / e["json"]).read_text(encoding="utf-8"))
            block, v_thm, b_thm, meta = emit_act_block(act)
            meta["shard"] = sname
            all_meta.append(meta)
            lines.extend(block)
            valid_conj_types.append(f"{act['slug']}.doc.allRefsValid {act['slug']}.validRefs = true")
            valid_conj_terms.append(v_thm)
            # Also reference broken_refs_proved via a shard-level umbrella so audit checks both!
            shard_summary_thms.append(f"IeLaw.RevisedCorpus.{sname}.{v_thm}")
            shard_summary_thms.append(f"IeLaw.RevisedCorpus.{sname}.{b_thm}")

        lines.append(f"end IeLaw.RevisedCorpus.{sname}")
        lines.append("")
        write_if_changed(OUT_DIR / f"{sname}.lean", "\n".join(lines))

    # Umbrella IeLaw/RevisedCorpus.lean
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
    tot_broken = sum(m["broken_refs"] for m in all_meta)
    print(
        f"[gen_revised_corpus] generated {len(shard_names)} Lean shards covering {len(all_meta)} Revised Acts: "
        f"{tot_secs:,} sections ({tot_rep_sec:,} repealed), {tot_valid:,} valid refs, "
        f"{tot_broken:,} broken/repealed refs ({len(shard_summary_thms):,} theorems)"
    )


if __name__ == "__main__":
    main()
