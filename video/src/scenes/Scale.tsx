import React from "react";
import { H, In, Page, prog, useSizes, useT } from "../components";
import { articles, int, summary } from "../data";
import { colors } from "../theme";

export const Corpus: React.FC = () => (
  <Page>
    <In at={0}>
      <H>
        All {int(summary.revised_acts_ingested)} Revised Acts are tracked section by section: {int(summary.revised_body_sections_verified)} sections, each in force, repealed or not yet commenced.
      </H>
    </In>
  </Page>
);

export const Constitution: React.FC = () => {
  const s = useSizes();
  const t = useT();
  const fill = prog(t, 50, 66);
  const cols = s.v ? 7 : 13;
  return (
    <Page>
      <In at={0}>
        <H>
          {summary.constitution_articles_formalized_in_lean} of the {summary.constitution_articles_indexed} articles of the Constitution have rules in Lean.
        </H>
      </In>
      <In at={20} style={{ marginTop: s.v ? 96 : 72 }}>
        <ol style={{ listStyle: "none", padding: 0, margin: 0, display: "grid", gridTemplateColumns: `repeat(${cols}, 1fr)`, gap: 8, width: s.v ? "100%" : 1300, fontSize: s.small, fontVariantNumeric: "tabular-nums" }}>
          {articles.map((a) => {
            const on = a.formalised ? fill : 0;
            return (
              <li
                key={a.id}
                style={{
                  textAlign: "center",
                  lineHeight: "64px",
                  borderRadius: 6,
                  border: `2px solid ${on > 0.5 ? colors.accent : colors.line}`,
                  background: `rgba(13, 102, 72, ${on})`,
                  color: on > 0.5 ? colors.bg : colors.muted,
                  fontWeight: on > 0.5 ? 600 : 400,
                }}
              >
                {a.id}
              </li>
            );
          })}
        </ol>
      </In>
    </Page>
  );
};

export const References: React.FC = () => (
  <Page>
    <In at={0}>
      <H>
        {int(summary.valid_two_endpoint_refs_non_overlapping)} cross-references were matched to the section they point to, and that section’s status checked.
      </H>
    </In>
  </Page>
);
