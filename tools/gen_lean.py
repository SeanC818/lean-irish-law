#!/usr/bin/env python3
"""Generate Lean 4 modules from cached official Irish Constitution & enacted eISB Act XML JSON.
Emits ONLY non-empty proof theorems (zero empty-list fillers), checks BOTH source and target
section indices, and requires explicit subsection presence when a subsection is cited."""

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
    return [items[i : i + size] for i in range(0, len(items), size)]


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
        "Archival index of all 52 bilingual Bunreacht na hÉireann articles (240-char excerpts +",
        "16-hex SHA-256 prefixes of the full official HTML-extracted text):",
        f"- EN: {data['sources']['en']} (full HTML sha256: `{data['source_sha256']['en']}`)",
        f"- GA: {data['sources']['ga']} (full HTML sha256: `{data['source_sha256']['ga']}`)",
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
    print(f"[gen] wrote {out.relative_to(ROOT)} ({len(articles)} bilingual article excerpts + full-text SHA-256 prefixes)")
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

        valid_refs: list[tuple[str, int, dict, int]] = []
        unresolved_sub_refs: list[tuple[str, dict]] = []
        failing_refs: list[tuple[str, dict]] = []
        seen_valid: set[tuple[str, str, str]] = set()

        for s_i, s in enumerate(act["sections"]):
            for r in s["refs"]:
                tgt = r["target_section"]
                sub = r["target_subsection"]
                if tgt in sec_idx:
                    t_i, subs = sec_idx[tgt]
                    if sub == "" or sub in subs:
                        k = (s["number"], tgt, sub)
                        if k not in seen_valid:
                            seen_valid.add(k)
                            valid_refs.append((s["number"], s_i, r, t_i))
                    elif len(subs) == 0:
                        # Do NOT silently accept nonexistent subsections when XML had no parsed subsections!
                        unresolved_sub_refs.append((s["number"], r))
                    else:
                        failing_refs.append((s["number"], r))
                else:
                    failing_refs.append((s["number"], r))

        is_sequential = all(
            s["number"] == str(i + 1) for i, s in enumerate(act["sections"])
        )

        sec_chunks = chunked(act["sections"], SEC_CHUNK) or [[]]
        ref_chunks = chunked(valid_refs, REF_CHUNK)

        lines = [
            "import IeLaw.Kernel",
            "",
            "/-!",
            f"# IeLaw.Acts.{mod} (Generated)",
            "",
            f"Official eISB XML: {act['url']}",
            f"Title: {act['title']} (No. {act['number']} of {act['year']})",
            f"Sections: {len(act['sections'])} | Proved-valid unique internal refs (both endpoints): {len(valid_refs)} | Flagged refs: {len(failing_refs)}",
            "-/",
            "",
            f"namespace IeLaw.Acts.{mod}",
            "",
            "set_option maxRecDepth 50000",
            "set_option maxHeartbeats 4000000",
            "",
        ]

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

        for ci, rc in enumerate(ref_chunks):
            lines.append(f"def validCrossRefs_{ci} : List CrossRef :=")
            lines.append("  [")
            for i, (src_num, src_idx, r, tgt_idx) in enumerate(rc):
                sep = "," if i + 1 < len(rc) else ""
                lines.append(
                    f"    {{ sourceSection := {lean_str(src_num)}, "
                    f"sourceIdx := some {src_idx}, "
                    f"targetSection := {lean_str(r['target_section'])}, "
                    f"targetSubsection := {lean_str(r['target_subsection'])}, "
                    f"targetIdx := some {tgt_idx}, "
                    f"quote := {lean_str(r['quote'][:100])} }}{sep}"
                )
            lines.extend(["  ]", ""])

        ref_expr = " ++ ".join(f"validCrossRefs_{ci}" for ci in range(len(ref_chunks))) if ref_chunks else "[]"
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

        if is_sequential:
            offset = 0
            slice_names: list[str] = []
            for ci, sc in enumerate(sec_chunks):
                sname = f"seq_slice_{ci}"
                slice_names.append(sname)
                lines.append(
                    f"private theorem {sname} : doc.hasSequentialSlice {offset} {len(sc)} = true := by decide"
                )
                offset += len(sc)
            conj_type = " ∧ ".join(
                f"doc.hasSequentialSlice {ci * SEC_CHUNK} {len(sc)} = true"
                for ci, sc in enumerate(sec_chunks)
            )
            conj_term = ", ".join(slice_names)
            proof_body = slice_names[0] if len(slice_names) == 1 else f"⟨{conj_term}⟩"
            lines.extend(
                [
                    "",
                    f"theorem sequential_section_numbers : doc.totalSections = {len(act['sections'])} ∧ ({conj_type}) := ⟨by decide, {proof_body}⟩",
                    "",
                ]
            )

        if ref_chunks:
            for ci in range(len(ref_chunks)):
                lines.append(
                    f"private theorem valid_refs_chunk_{ci} : doc.allWitnessedRefsValid validCrossRefs_{ci} = true := by decide"
                )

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
                    "theorem valid_refs_checked : doc.allWitnessedRefsValid validCrossRefs = true :=",
                    f"  {combined_proof}",
                    "",
                ]
            )

        # Emit `flagged_refs_all_fail` ONLY when non-empty (zero empty-list fillers!)
        if failing_refs:
            lines.extend(
                [
                    "set_option maxRecDepth 20000 in",
                    "theorem flagged_refs_all_fail :",
                    "    flaggedCrossRefs.all (fun r => !doc.refExistsAnywhere r) = true := by decide",
                    "",
                ]
            )

        lines.extend([f"end IeLaw.Acts.{mod}", ""])

        out = acts_dir / f"{mod}.lean"
        write_if_changed(out, "\n".join(lines))
        print(
            f"[gen] wrote {out.relative_to(ROOT)} "
            f"({len(act['sections'])} sections, {len(valid_refs)} unique proved-valid refs, "
            f"{len(failing_refs)} flagged, {len(unresolved_sub_refs)} unresolved-subsec skipped)"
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
                "has_valid_thm": bool(ref_chunks),
                "has_flagged_thm": bool(failing_refs),
                "unresolved_subsection_refs": len(unresolved_sub_refs),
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

    (DATA_DIR / "generated_summary.json").write_text(
        json.dumps(summary, indent=2, ensure_ascii=False), encoding="utf-8"
    )
    return summary


def main() -> None:
    gen_constitution_corpus()
    gen_acts()
    root_lean = "\n".join(
        [
            "import IeLaw.Kernel",
            "import IeLaw.Constitution.Bilingual",
            "import IeLaw.Constitution.Corpus",
            "import IeLaw.Constitution.Referendum",
            "import IeLaw.Constitution.Legislation",
            "import IeLaw.Constitution.Emergency",
            "import IeLaw.Constitution.Government",
            "import IeLaw.Constitution.Presidency",
            "import IeLaw.Constitution.Oireachtas",
            "import IeLaw.Constitution.CourtsAndEU",
            "import IeLaw.Constitution.Amendments",
            "import IeLaw.Constitution.Theorems",
            "import IeLaw.Constitution.Registry",
            "import IeLaw.Tax.IncomeTax2026",
            "import IeLaw.Statutes",
            "import IeLaw.Acts",
            "import IeLaw.RevisedCorpus",
            "import IeLaw.CrossAct.Graph",
            "import IeLaw.Bills.LiveLint",
            "import IeLaw.Bills.PdfLint",
            "import IeLaw.Bills.AmendmentLint",
            "import IeLaw.Sim",
            "",
        ]
    )
    write_if_changed((IE_LAW_DIR / ".." / "IeLaw.lean").resolve(), root_lean)


if __name__ == "__main__":
    main()
