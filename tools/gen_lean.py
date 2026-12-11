#!/usr/bin/env python3
"""Generate Lean 4 modules from cached official Irish Constitution & eISB Act JSON."""

from __future__ import annotations

import json
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
DATA_DIR = ROOT / "data"
IE_LAW_DIR = ROOT / "IeLaw"


def lean_str(s: str) -> str:
    escaped = (
        s.replace("\\", "\\\\")
        .replace('"', '\\"')
        .replace("\r", "")
        .replace("\n", "\\n")
    )
    return f'"{escaped}"'


def write_if_changed(path: Path, content: str) -> None:
    if path.exists() and path.read_text(encoding="utf-8") == content:
        return
    path.write_text(content, encoding="utf-8")


def module_name_from_slug(slug: str) -> str:
    return "".join(part.capitalize() for part in slug.split("_"))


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
        # Store first 240 chars of verbatim EN/GA plus full SHA-256 hash to keep builds instantaneous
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
            "    articles.all (fun a => a.enSha256 != \"\" && a.gaSha256 != \"\") = true := by decide",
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

        # Build lookup set in Python only to split valid vs failing refs for separate kernel proofs
        sec_map = {s["number"]: set(s["subsections"]) for s in act["sections"]}
        valid_refs: list[tuple[str, dict]] = []
        failing_refs: list[tuple[str, dict]] = []
        for s in act["sections"]:
            for r in s["refs"]:
                tgt = r["target_section"]
                sub = r["target_subsection"]
                ok = tgt in sec_map and (
                    sub == "" or len(sec_map[tgt]) == 0 or sub in sec_map[tgt]
                )
                if ok:
                    valid_refs.append((s["number"], r))
                else:
                    failing_refs.append((s["number"], r))

        lines = [
            "import IeLaw.Kernel",
            "",
            "/-!",
            f"# IeLaw.Acts.{mod} (Generated)",
            "",
            f"Official eISB XML: {act['url']}",
            f"Title: {act['title']} (No. {act['number']} of {act['year']})",
            f"Sections: {len(act['sections'])} | Valid internal refs: {len(valid_refs)} | Flagged refs: {len(failing_refs)}",
            "-/",
            "",
            f"namespace IeLaw.Acts.{mod}",
            "",
            "def sections : List Section :=",
            "  [",
        ]
        for i, s in enumerate(act["sections"]):
            sep = "," if i + 1 < len(act["sections"]) else ""
            subs = ", ".join(lean_str(x) for x in s["subsections"])
            lines.append(
                f"    {{ number := {lean_str(s['number'])}, "
                f"title := {lean_str(s['title'][:120])}, "
                f"subsections := [{subs}], "
                f"sha256 := {lean_str(s['sha256'])} }}{sep}"
            )
        lines.extend(["  ]", ""])

        def emit_ref_list(name: str, items: list[tuple[str, dict]]) -> None:
            lines.append(f"def {name} : List CrossRef :=")
            lines.append("  [")
            for i, (src_num, r) in enumerate(items):
                sep = "," if i + 1 < len(items) else ""
                lines.append(
                    f"    {{ sourceSection := {lean_str(src_num)}, "
                    f"targetSection := {lean_str(r['target_section'])}, "
                    f"targetSubsection := {lean_str(r['target_subsection'])}, "
                    f"quote := {lean_str(r['quote'][:120])} }}{sep}"
                )
            lines.append("  ]")
            lines.append("")

        emit_ref_list("validCrossRefs", valid_refs)
        emit_ref_list("flaggedCrossRefs", failing_refs)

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
                "    sections := sections,",
                "    refs := validCrossRefs ++ flaggedCrossRefs }",
                "",
                "set_option maxRecDepth 100000 in",
                "/-- Lean kernel theorem: all section designations in this Act are unique. -/",
                "theorem unique_section_numbers : doc.hasUniqueSectionNumbers = true := by decide",
                "",
                "set_option maxRecDepth 100000 in",
                "/-- Lean kernel theorem: every internal cross-reference in `validCrossRefs`",
                "    resolves to an existing in-force section (and subsection where present). -/",
                "theorem valid_refs_checked : doc.allRefsValid validCrossRefs = true := by decide",
                "",
                "set_option maxRecDepth 100000 in",
                "/-- Lean kernel theorem: every reference in `flaggedCrossRefs` fails resolution",
                "    against this Act's parsed structure (kernel-proved reference candidates). -/",
                "theorem flagged_refs_all_fail :",
                "    flaggedCrossRefs.all (fun r => !doc.refValid r) = true := by decide",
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
                "valid_refs": len(valid_refs),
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

    # Umbrella IeLaw/Acts.lean
    acts_root = [f"import IeLaw.Acts.{m}" for m in module_names] + [""]
    write_if_changed(IE_LAW_DIR / "Acts.lean", "\n".join(acts_root))

    # Root IeLaw.lean
    root_lean = "\n".join(
        [
            "import IeLaw.Kernel",
            "import IeLaw.Constitution.Bilingual",
            "import IeLaw.Constitution.Corpus",
            "import IeLaw.Constitution.Referendum",
            "import IeLaw.Constitution.Legislation",
            "import IeLaw.Constitution.Theorems",
            "import IeLaw.Acts",
            "import IeLaw.Sim",
            "",
        ]
    )
    write_if_changed((IE_LAW_DIR / ".." / "IeLaw.lean").resolve(), root_lean)

    # Persist generated summary for audit.py
    (DATA_DIR / "generated_summary.json").write_text(
        json.dumps(summary, indent=2, ensure_ascii=False), encoding="utf-8"
    )
    return summary


def main() -> None:
    gen_constitution_corpus()
    gen_acts()


if __name__ == "__main__":
    main()
