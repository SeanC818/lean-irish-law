#!/usr/bin/env python3
"""Generate Lean 4 modules from cached official Irish Constitution & eISB Act JSON."""

from __future__ import annotations

import json
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
DATA_DIR = ROOT / "data"
IE_LAW_DIR = ROOT / "IeLaw"

SEC_CHUNK = 180
REF_CHUNK = 180


def lean_str(s: str) -> str:
    escaped = (
        s.replace("\\", "\\\\")
        .replace('"', '\\"')
        .replace("\r", "")
        .replace("\n", "\\n")
    )
    return f'"{escaped}"'


def write_if_changed(path: Path, content: str) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    if path.exists() and path.read_text(encoding="utf-8") == content:
        return
    path.write_text(content, encoding="utf-8")


def module_name_from_slug(slug: str) -> str:
    return "".join(part.capitalize() for part in slug.split("_"))


def chunked(items: list, size: int) -> list[list]:
    return [items[i : i + size] for i in range(0, len(items), size)] or [[]]


def gen_constitution_corpus() -> int:
    src = DATA_DIR / "constitution" / "bunreacht.json"
    data = json.loads(src.read_text(encoding="utf-8"))
    articles = data["articles"]

    lines = [
        "import IeLaw.Constitution.Bilingual",
        "",
        "/-!",
        "# IeLaw.Constitution.Corpus (Generated)",
        "",
        "Generated directly from official bilingual Bunreacht na hÉireann HTML:",
        f"- EN: {data['sources']['en']} (sha256: `{data['source_sha256']['en'][:16]}...`)",
        f"- GA: {data['sources']['ga']} (sha256: `{data['source_sha256']['ga'][:16]}...`)",
        "-/",
        "",
        "namespace IeLaw.Constitution.Corpus",
        "",
        "def articles : List BilingualArticle :=",
        "  [",
    ]

    for i, a in enumerate(articles):
        sep = "," if i + 1 < len(articles) else ""
        en_excerpt = a["en"][:240]
        ga_excerpt = a["ga"][:240]
        lines.append(
            f"    {{ id := {lean_str(a['id'])}, "
            f"enText := {lean_str(en_excerpt)}, "
            f"gaText := {lean_str(ga_excerpt)}, "
            f"enSha256 := {lean_str(a['en_sha256'][:16])}, "
            f"gaSha256 := {lean_str(a['ga_sha256'][:16])} }}{sep}"
        )

    lines.extend(
        [
            "  ]",
            "",
            f"theorem article_count_exact : articles.length = {len(articles)} := by decide",
            "",
            "theorem all_articles_have_both_languages :",
            '    articles.all (fun a => a.enSha256 != "" && a.gaSha256 != "") = true := by decide',
            "",
            "end IeLaw.Constitution.Corpus",
            "",
        ]
    )

    out = IE_LAW_DIR / "Constitution" / "Corpus.lean"
    write_if_changed(out, "\n".join(lines))
    print(f"[gen] wrote {out.relative_to(ROOT)} ({len(articles)} bilingual articles)")
    return len(articles)


def gen_acts() -> list[dict]:
    index_path = DATA_DIR / "acts" / "index.json"
    index = json.loads(index_path.read_text(encoding="utf-8"))
    acts_dir = IE_LAW_DIR / "Acts"
    acts_dir.mkdir(parents=True, exist_ok=True)

    summary: list[dict] = []
    module_names: list[str] = []

    for entry in index:
        act = json.loads((ROOT / entry["json"]).read_text(encoding="utf-8"))
        mod = module_name_from_slug(act["slug"])
        module_names.append(mod)

        sec_idx: dict[str, tuple[int, set[str]]] = {}
        for idx, s in enumerate(act["sections"]):
            if s["number"] not in sec_idx:
                sec_idx[s["number"]] = (idx, set(s["subsections"]))

        valid_refs: list[tuple[str, dict, int]] = []
        failing_refs: list[tuple[str, dict]] = []
        for s in act["sections"]:
            for r in s["refs"]:
                tgt = r["target_section"]
                sub = r["target_subsection"]
                if tgt in sec_idx:
                    idx, subs = sec_idx[tgt]
                    if sub == "" or len(subs) == 0 or sub in subs:
                        valid_refs.append((s["number"], r, idx))
                        continue
                failing_refs.append((s["number"], r))

        is_sequential = all(
            s["number"] == str(i + 1) for i, s in enumerate(act["sections"])
        )

        sec_chunks = chunked(act["sections"], SEC_CHUNK)
        ref_chunks = chunked(valid_refs, REF_CHUNK)

        lines = [
            "import IeLaw.Kernel",
            "",
            "/-!",
            f"# IeLaw.Acts.{mod} (Generated)",
            "",
            f"Official eISB XML: {act['url']}",
            f"Title: {act['title']} (No. {act['number']} of {act['year']})",
            f"Sections: {len(act['sections'])} | Proved-valid internal refs: {len(valid_refs)} | Flagged refs: {len(failing_refs)}",
            "-/",
            "",
            f"namespace IeLaw.Acts.{mod}",
            "",
            "set_option maxRecDepth 50000",
            "set_option maxHeartbeats 4000000",
            "",
        ]

        # Emit chunked section arrays so 1,400+ section Acts elaborate fast with default recursion depth
        for ci, sc in enumerate(sec_chunks):
            lines.append(f"def sections_{ci} : Array Section :=")
            lines.append("  #[")
            for i, s in enumerate(sc):
                sep = "," if i + 1 < len(sc) else ""
                subs = ", ".join(lean_str(x) for x in s["subsections"])
                lines.append(
                    f"    {{ number := {lean_str(s['number'])}, "
                    f"title := {lean_str(s['title'][:100])}, "
                    f"subsections := [{subs}], "
                    f"sha256 := {lean_str(s['sha256'])} }}{sep}"
                )
            lines.extend(["  ]", ""])

        sec_chunks_expr = "#[" + ", ".join(f"sections_{ci}" for ci in range(len(sec_chunks))) + "]"
        lines.extend([f"def sectionChunks : Array (Array Section) := {sec_chunks_expr}", ""])

        # Emit chunked validCrossRefs lists
        for ci, rc in enumerate(ref_chunks):
            lines.append(f"def validCrossRefs_{ci} : List CrossRef :=")
            lines.append("  [")
            for i, (src_num, r, tgt_idx) in enumerate(rc):
                sep = "," if i + 1 < len(rc) else ""
                lines.append(
                    f"    {{ sourceSection := {lean_str(src_num)}, "
                    f"targetSection := {lean_str(r['target_section'])}, "
                    f"targetSubsection := {lean_str(r['target_subsection'])}, "
                    f"targetIdx := some {tgt_idx}, "
                    f"quote := {lean_str(r['quote'][:100])} }}{sep}"
                )
            lines.extend(["  ]", ""])

        # Right-associated list append matches how we combine proofs below
        ref_expr = " ++ ".join(f"validCrossRefs_{ci}" for ci in range(len(ref_chunks)))
        lines.extend([f"def validCrossRefs : List CrossRef := {ref_expr}", ""])

        lines.append("def flaggedCrossRefs : List CrossRef :=")
        lines.append("  [")
        for i, (src_num, r) in enumerate(failing_refs):
            sep = "," if i + 1 < len(failing_refs) else ""
            lines.append(
                f"    {{ sourceSection := {lean_str(src_num)}, "
                f"targetSection := {lean_str(r['target_section'])}, "
                f"targetSubsection := {lean_str(r['target_subsection'])}, "
                f"targetIdx := none, "
                f"quote := {lean_str(r['quote'][:100])} }}{sep}"
            )
        lines.extend(["  ]", ""])

        lines.extend(
            [
                "def doc : ActDoc :=",
                f"  {{ slug := {lean_str(act['slug'])},",
                f"    title := {lean_str(act['title'])},",
                f"    year := {act['year']},",
                f"    number := {act['number']},",
                f"    enacted := {lean_str(act['enacted'])},",
                f"    url := {lean_str(act['url'])},",
                f"    sha256 := {lean_str(act['sha256'][:16])},",
                f"    chunkSize := {SEC_CHUNK},",
                "    sectionChunks := sectionChunks,",
                "    refs := validCrossRefs ++ flaggedCrossRefs }",
                "",
            ]
        )

        # Sequential section numbering proved slice-by-slice (fast even at 1,448 sections)
        if is_sequential:
            offset = 0
            slice_names: list[str] = []
            for ci, sc in enumerate(sec_chunks):
                sname = f"seq_slice_{ci}"
                slice_names.append(sname)
                lines.extend(
                    [
                        f"private theorem {sname} : doc.hasSequentialSlice {offset} {len(sc)} = true := by decide",
                    ]
                )
                offset += len(sc)
            conj_type = " ∧ ".join(
                f"doc.hasSequentialSlice {ci * SEC_CHUNK} {len(sc)} = true"
                for ci, sc in enumerate(sec_chunks)
            )
            conj_term = ", ".join(slice_names)
            if len(slice_names) == 1:
                proof_body = slice_names[0]
            else:
                proof_body = f"⟨{conj_term}⟩"
            lines.extend(
                [
                    "",
                    "/-- Lean kernel theorem: all section slices are numbered strictly 1..N with no duplicates or gaps. -/",
                    f"theorem sequential_section_numbers : {conj_type} := {proof_body}",
                    "",
                ]
            )

        # Cross-reference validity proved chunk-by-chunk, then composed via `allWitnessedRefsValid_append`
        for ci in range(len(ref_chunks)):
            lines.append(
                f"private theorem valid_refs_chunk_{ci} : doc.allWitnessedRefsValid validCrossRefs_{ci} = true := by decide"
            )

        # Build right-nested proof term matching Lean's right-associative `++`
        def build_append_proof(indices: list[int]) -> str:
            if len(indices) == 1:
                return f"valid_refs_chunk_{indices[0]}"
            head = indices[0]
            tail_expr = " ++ ".join(f"validCrossRefs_{i}" for i in indices[1:])
            tail_proof = build_append_proof(indices[1:])
            return (
                f"doc.allWitnessedRefsValid_append validCrossRefs_{head} ({tail_expr}) "
                f"valid_refs_chunk_{head} ({tail_proof})"
            )

        combined_proof = build_append_proof(list(range(len(ref_chunks))))
        lines.extend(
            [
                "",
                "/-- O(1)-witnessed Lean kernel theorem: EVERY internal cross-reference in `validCrossRefs`",
                "    resolves to an existing in-force section (sound by `ActDoc.refValidWitnessed_sound`). -/",
                "theorem valid_refs_checked : doc.allWitnessedRefsValid validCrossRefs = true :=",
                f"  {combined_proof}",
                "",
                "set_option maxRecDepth 20000 in",
                "/-- Lean kernel theorem: every reference in `flaggedCrossRefs` genuinely fails resolution",
                "    across the entire section array of this Act. -/",
                "theorem flagged_refs_all_fail :",
                "    flaggedCrossRefs.all (fun r => !doc.refExistsAnywhere r) = true := by decide",
                "",
                f"end IeLaw.Acts.{mod}",
                "",
            ]
        )

        out = acts_dir / f"{mod}.lean"
        write_if_changed(out, "\n".join(lines))
        print(
            f"[gen] wrote {out.relative_to(ROOT)} "
            f"({len(act['sections'])} sections, {len(valid_refs)} proved-valid refs, {len(failing_refs)} kernel-flagged refs)"
        )

        summary.append(
            {
                "slug": act["slug"],
                "module": f"IeLaw.Acts.{mod}",
                "title": act["title"],
                "year": act["year"],
                "number": act["number"],
                "url": act["url"],
                "sections": len(act["sections"]),
                "sequential": is_sequential,
                "valid_refs": len(valid_refs),
                "external_refs_skipped": act.get("external_ref_count", 0),
                "flagged_refs": [
                    {
                        "source_section": src_num,
                        "target_section": r["target_section"],
                        "target_subsection": r["target_subsection"],
                        "quote": r["quote"],
                    }
                    for src_num, r in failing_refs
                ],
                "numbering_faults": act["numbering_faults"],
            }
        )

    acts_root = [f"import IeLaw.Acts.{m}" for m in module_names] + [""]
    write_if_changed(IE_LAW_DIR / "Acts.lean", "\n".join(acts_root))

    root_lean = "\n".join(
        [
            "import IeLaw.Kernel",
            "import IeLaw.Constitution.Bilingual",
            "import IeLaw.Constitution.Corpus",
            "import IeLaw.Constitution.Referendum",
            "import IeLaw.Constitution.Legislation",
            "import IeLaw.Constitution.Emergency",
            "import IeLaw.Constitution.Government",
            "import IeLaw.Constitution.Theorems",
            "import IeLaw.Acts",
            "import IeLaw.Bills.LiveLint",
            "import IeLaw.Sim",
            "",
        ]
    )
    write_if_changed((IE_LAW_DIR / ".." / "IeLaw.lean").resolve(), root_lean)

    (DATA_DIR / "generated_summary.json").write_text(
        json.dumps(summary, indent=2, ensure_ascii=False), encoding="utf-8"
    )
    return summary


def main() -> None:
    gen_constitution_corpus()
    gen_acts()


if __name__ == "__main__":
    main()
