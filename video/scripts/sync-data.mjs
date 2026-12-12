// Reads the project's audited figures and writes src/data.generated.json.
// Sources: ../results/summary.json and the constitutional registry in Lean.
// Runs automatically before `npm run studio` and `npm run render`.
import { readFileSync, writeFileSync } from "node:fs";
import { dirname, join } from "node:path";
import { fileURLToPath } from "node:url";

const here = dirname(fileURLToPath(import.meta.url));
const root = join(here, "..", "..");
const summary = JSON.parse(readFileSync(join(root, "results", "summary.json"), "utf8"));
const registry = readFileSync(join(root, "IeLaw", "Constitution", "Registry.lean"), "utf8");

const articles = [...registry.matchAll(/⟨"([0-9a-z]+)",\s+"[^"]*",\s+\.(tier[A-D]_\w+)/g)].map(
  ([, id, tier]) => ({ id, formalised: tier !== "tierD_indexedOnly" }),
);

const formalised = articles.filter((a) => a.formalised).length;
if (articles.length !== summary.constitution_articles_indexed) {
  throw new Error(`Registry has ${articles.length} articles, summary says ${summary.constitution_articles_indexed}`);
}
if (formalised !== summary.constitution_articles_formalized_in_lean) {
  throw new Error(`Registry formalises ${formalised}, summary says ${summary.constitution_articles_formalized_in_lean}`);
}

const pick = [
  "handwritten_core_theorems",
  "revised_acts_ingested",
  "revised_body_sections_verified",
  "constitution_articles_indexed",
  "constitution_articles_formalized_in_lean",
  "valid_two_endpoint_refs_non_overlapping",
  "flagged_two_endpoint_repealed_candidates",
  "revised_flagged_repealed_refs_both_endpoints",
  "cross_act_flagged_repealed_edges_both_endpoints",
  "flagged_candidates_total",
];
const out = { summary: Object.fromEntries(pick.map((k) => [k, summary[k]])), articles };
const wording = summary.flagged_by_family?.wording;
out.summary.flagged_wording = wording;

writeFileSync(join(here, "..", "src", "data.generated.json"), JSON.stringify(out, null, 2) + "\n");
console.log(`data.generated.json: ${articles.length} articles (${formalised} formalised), ${pick.length + 1} figures`);
