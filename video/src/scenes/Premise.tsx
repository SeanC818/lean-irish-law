import React from "react";
import { Code, H, In, Mark, Page, useSizes, type CodeLine } from "../components";
import { colors, fonts } from "../theme";

// The site hero, word for word.
export const Question: React.FC = () => {
  const s = useSizes();
  return (
    <Page>
      <In at={0}>
        <H size={s.h1}>
          Irish law as <span style={{ whiteSpace: "nowrap" }}>open-source</span> code
        </H>
      </In>
      <In at={14} style={{ marginTop: 32, fontSize: s.v ? 48 : 52, lineHeight: 1.4, maxWidth: "32ch" }}>
        Constitutional, tax and leave rules, checked by computer.
      </In>
    </Page>
  );
};

// The same text and Lean source as the site hero (IeLaw/Constitution/Bilingual.lean).
const ga: CodeLine[] = [["def eligiblePresidentGa (completedYears : Nat) : Prop :="], ["  ", { mark: "completedYears ≥ 35" }]];
const en: CodeLine[] = [["def eligiblePresidentEnLiteral (completedYears : Nat) : Prop :="], ["  ", { mark: "completedYears ≥ 34" }]];
const proof: CodeLine[] = [
  ["theorem art12_4_1_primacy_excludes_34 : ¬ eligiblePresident 34 := by"],
  ["  unfold eligiblePresident resolveByArt25_5_4 eligiblePresidentGa"],
  ["  omega"],
];

export const Align: React.FC = () => {
  const s = useSizes();
  const quote: React.CSSProperties = { margin: 0, fontFamily: fonts.serif, fontSize: s.v ? 40 : 36, lineHeight: 1.45, color: colors.ink };
  const rows: { at: number; markAt: number; left: React.ReactNode; code: CodeLine[] }[] = [
    {
      at: 10,
      markAt: 50,
      left: (
        <p lang="ga" style={quote}>
          Gach saoránach ag a bhfuil <Mark at={50}>cúig bliana tríochad slán</Mark>, is intofa chun oifig an uachtaráin é.
        </p>
      ),
      code: ga,
    },
    {
      at: 110,
      markAt: 150,
      left: (
        <p style={quote}>
          Every citizen who has <Mark at={150}>reached his thirty-fifth year</Mark> of age is eligible for election to the office of President.
        </p>
      ),
      code: en,
    },
    {
      at: 220,
      markAt: 0,
      left: <p style={{ margin: 0, fontSize: s.v ? 38 : 34, lineHeight: 1.45 }}>Article 25.5.4° says the Irish text prevails, so 34 is too young.</p>,
      code: proof,
    },
  ];
  return (
    <Page>
      <In at={0} style={{ display: "flex", justifyContent: "space-between", fontSize: s.small, color: colors.muted, marginTop: s.v ? 0 : -40 }}>
        <span>Article 12.4.1°</span>
        <span style={{ color: colors.accent, textDecoration: "underline", textUnderlineOffset: "0.2em", textDecorationThickness: 2 }}>IeLaw/Constitution/Bilingual.lean</span>
      </In>
      <div style={{ display: "grid", gridTemplateColumns: s.v ? "1fr" : "500px 1fr", gap: s.v ? "24px" : "40px 56px", alignItems: "start", marginTop: s.v ? 56 : 44 }}>
        {rows.map((r, i) => (
          <React.Fragment key={i}>
            <In at={r.at} style={{ marginTop: s.v && i > 0 ? 40 : 0 }}>{r.left}</In>
            <In at={r.at + 12}>
              <Code lines={r.code} markAt={r.markAt} />
            </In>
          </React.Fragment>
        ))}
      </div>
    </Page>
  );
};
