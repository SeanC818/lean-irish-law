import React from "react";
import { Code, H, In, Mark, Page, Table, useSizes, type CodeLine } from "../components";
import { brief, euro, int, summary } from "../data";

// IeLaw/Tax/IncomeTax2026.lean
const prsiProof: CodeLine[] = [
  ["theorem prsi_352_cliff_edge_oct2026 :"],
  ["    prsiWeeklyCents 35_200 435 ", { mark: "= 0" }, " ∧"],
  ["    prsiWeeklyCents 35_201 435 ", { mark: "= 331" }, " ∧"],
  ["    (35_201 - prsiWeeklyCents 35_201 435) < (35_200 - prsiWeeklyCents 35_200 435) := by"],
  ["  decide"],
];

export const Prsi: React.FC = () => {
  const { prsi } = brief;
  const s = useSizes();
  return (
    <Page>
      <In at={0}>
        <H>
          At October 2026 PRSI rates, {euro(prsi.after)} a week takes home {euro(prsi.weeklyLoss)} less than {euro(prsi.before)}, or {euro(prsi.annualLoss)} over 52 weeks.
        </H>
      </In>
      <In at={30} style={{ marginTop: s.v ? 96 : 72, maxWidth: s.v ? undefined : 1400 }}>
        <Code lines={prsiProof} markAt={60} />
      </In>
    </Page>
  );
};

export const Typo: React.FC = () => {
  const s = useSizes();
  return (
    <Page>
      <In at={0}>
        <H>Consumer Credit Act 1995 section 8J(2) cites a repealed coins rule, possibly a typo for 6I.</H>
      </In>
      <div style={{ marginTop: s.v ? 96 : 72 }}>
        <Table
          width={s.v ? undefined : 900}
          head={["Central Bank Act 1942", "Subject", "Repealed"]}
          rows={[
            { at: 30, cells: [<>Section 6<Mark at={70}>1</Mark></>, "Coins", "1951"] },
            { at: 46, cells: [<>Section 6<Mark at={70}>I</Mark></>, "Reports", "2010"] },
          ]}
        />
      </div>
    </Page>
  );
};

export const Repealed: React.FC = () => {
  const s = useSizes();
  return (
    <Page>
      <In at={0}>
        <H>Sections in force cite a repealed section {int(summary.flagged_two_endpoint_repealed_candidates)} times.</H>
      </In>
      <div style={{ marginTop: s.v ? 96 : 72 }}>
        <Table
          width={s.v ? undefined : 900}
          rows={[
            { at: 24, cells: ["Repealed references within one Act", int(summary.revised_flagged_repealed_refs_both_endpoints)] },
            { at: 36, cells: ["Repealed references between Acts", int(summary.cross_act_flagged_repealed_edges_both_endpoints)] },
            { at: 48, cells: ["Possible wording slips", int(summary.flagged_wording)] },
            { at: 64, strong: true, cells: ["Leads to check", int(summary.flagged_candidates_total)] },
          ]}
        />
      </div>
    </Page>
  );
};
