import React from "react";
import { Check, Fade, Kicker, Line, Stage, prog, useT, useVertical } from "../components";
import { int, summary } from "../data";
import { colors, fonts } from "../theme";

export const Honesty: React.FC = () => {
  const vertical = useVertical();
  const t = useT();
  return (
    <Stage tone="paper">
      <div style={{ position: "absolute", inset: 0, display: "flex", flexDirection: "column", justifyContent: "center", padding: vertical ? "0 88px" : "0 160px" }}>
        <Fade at={0}>
          <Kicker tone="paper">A note on what this is</Kicker>
        </Fade>
        <div style={{ fontFamily: fonts.serif, fontSize: vertical ? 96 : 116, lineHeight: 1.06, letterSpacing: "-0.025em", marginTop: 40 }}>
          <Line at={6}>The model isn’t</Line>
          <Line at={16}>the statute.</Line>
          <div style={{ height: vertical ? 40 : 30 }} />
          {(vertical ? ["It’s a tool for", "finding questions", "worth asking."] : ["It’s a tool for finding", "questions worth asking."]).map((l, i, all) => (
            <Line key={i} at={48 + i * 10} style={{ color: colors.green }}>
              <span style={{ fontStyle: "italic", position: "relative" }}>
                {l}
                {i === all.length - 1 ? <span style={{ position: "absolute", left: 0, right: 0, bottom: "0.02em", height: 6, background: colors.gold, transformOrigin: "left", transform: `scaleX(${prog(t, 76, 100)})` }} /> : null}
              </span>
            </Line>
          ))}
        </div>
        <Fade at={96} style={{ marginTop: 50, fontSize: vertical ? 26 : 24, color: colors.inkSoft, lineHeight: 1.5, maxWidth: 1100}}>
          Lean checks the rules as written in the model. Reading the statutes into that model happens outside the Lean kernel.
        </Fade>
      </div>
    </Stage>
  );
};


const theorems = ["usc_13000_cliff_edge", "prsi_352_cliff_edge_oct2026", "art12_4_1_primacy_requires_35", "registry_formalized_article_count"];

const Proofs: React.FC<{ width?: number }> = ({ width = 560 }) => {
  const t = useT();
  return (
    <div style={{ width, background: colors.greenDeep, borderRadius: 20, border: "1px solid rgba(244,239,228,0.12)", padding: "34px 38px", boxShadow: "0 40px 80px -40px rgba(0,0,0,0.7)", opacity: prog(t, 30, 56), transform: `translateY(${(1 - prog(t, 30, 56)) * 30}px)` }}>
      <div style={{ fontFamily: fonts.mono, fontSize: 16, letterSpacing: "0.14em", color: "rgba(244,239,228,0.45)", textTransform: "uppercase" }}>lake build</div>
      {theorems.map((name, i) => {
        const p = prog(t, 56 + i * 9, 70 + i * 9);
        return (
          <div key={name} style={{ display: "flex", alignItems: "center", gap: 16, marginTop: i === 0 ? 24 : 16, opacity: p, fontFamily: fonts.mono, fontSize: 21, color: colors.paper }}>
            <Check size={24} color={colors.gold} progress={p} />
            {name}
          </div>
        );
      })}
      <div style={{ marginTop: 28, paddingTop: 20, borderTop: "1px solid rgba(244,239,228,0.12)", fontSize: 20, color: "rgba(244,239,228,0.7)", opacity: prog(t, 96, 116) }}>
        {int(summary.handwritten_core_theorems)} hand-written core theorems in all
      </div>
    </div>
  );
};

export const Cta: React.FC = () => {
  const vertical = useVertical();
  const t = useT();
  const rule = prog(t, 40, 80);
  return (
    <Stage tone="green" folio={false}>
      <div style={{ position: "absolute", inset: 0, display: "flex", flexDirection: "column", justifyContent: "center", padding: vertical ? "0 88px" : "0 160px" }}>
        <div style={{ fontFamily: fonts.serif, fontSize: vertical ? 120 : 150, lineHeight: 1.0, letterSpacing: "-0.03em" }}>
          <Line at={6}>Irish law</Line>
          <Line at={18}>
            as <span style={{ fontStyle: "italic", color: colors.gold }}>open-source</span>
          </Line>
          <Line at={30}>code.</Line>
        </div>
        <div style={{ height: 2, background: colors.gold, width: vertical ? 904 : 1100, transformOrigin: "left", transform: `scaleX(${rule})`, marginTop: vertical ? 70 : 60, opacity: 0.8 }} />
        <Fade at={52} style={{ marginTop: 40, fontFamily: fonts.mono, fontSize: vertical ? 38 : 44, color: colors.paper, fontWeight: 500, letterSpacing: "-0.01em" }}>
          github.com/SeanC818/lean-irish-law
        </Fade>
        <Fade at={64} style={{ marginTop: 20, fontSize: vertical ? 28 : 28, color: "rgba(244,239,228,0.78)" }}>
          Bunreacht na hÉireann · Revised Acts ·{vertical ? <br /> : " "}Tax and pay rules, checked in Lean 4
        </Fade>
        {vertical ? (
          <div style={{ marginTop: 70 }}>
            <Proofs width={904} />
          </div>
        ) : null}
      </div>
      {vertical ? null : (
        <div style={{ position: "absolute", right: 150, top: 260 }}>
          <Proofs />
        </div>
      )}
      <div style={{ position: "absolute", left: vertical ? 88 : 160, right: vertical ? 88 : 160, bottom: vertical ? 120 : 70 }}>
        <Fade at={78}>
          <Kicker tone="green" style={{ fontSize: vertical ? 22 : 20 }}>
            Independent project. Not a government website.
          </Kicker>
          <div style={{ marginTop: 12, fontSize: vertical ? 22 : 19, color: "rgba(244,239,228,0.6)", lineHeight: 1.5 }}>
            Not affiliated with the Government of Ireland,{vertical ? <br /> : " "}the Oireachtas or the Law Reform Commission.
          </div>
        </Fade>
      </div>
    </Stage>
  );
};
