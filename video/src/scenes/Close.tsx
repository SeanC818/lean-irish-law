import React from "react";
import { Code, H, In, Page, useSizes } from "../components";
import { int, summary } from "../data";
import { colors } from "../theme";

export const Honesty: React.FC = () => (
  <Page>
    <In at={0}>
      <H>Lean checks the model, not how the statute was read into it, so each finding is a lead to check.</H>
    </In>
  </Page>
);

// The site's "Run it yourself" section and footer.
export const Cta: React.FC = () => {
  const s = useSizes();
  return (
    <Page>
      <In at={0}>
        <H>Run it yourself</H>
      </In>
      <In at={14} style={{ marginTop: 40, maxWidth: s.v ? undefined : 1100 }}>
        <Code lines={[["git clone https://github.com/SeanC818/lean-irish-law"], ["cd lean-irish-law"], ["./bin/dev"]]} style={{ fontSize: s.v ? 26 : 30 }} />
      </In>
      <In at={28} style={{ marginTop: 40, fontSize: s.v ? 40 : 44, lineHeight: 1.4 }}>
        Lean 4 checks {int(summary.handwritten_core_theorems)} hand-written core theorems.
      </In>
      <In at={40} style={{ marginTop: s.v ? 160 : 140, fontSize: s.small, color: colors.muted, lineHeight: 1.6 }}>
        <div>Independent project. Not a government website.</div>
        <div>Not affiliated with the Government of Ireland, the Oireachtas or the Law Reform Commission.</div>
      </In>
    </Page>
  );
};
