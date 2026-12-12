import React from "react";
import { interpolate, random } from "remotion";
import { Counter, Fade, Kicker, Line, Stage, prog, useT, useVertical } from "../components";
import { articles, int, summary } from "../data";
import { colors, fonts } from "../theme";

const Big: React.FC<{ children: React.ReactNode; size: number; color?: string }> = ({ children, size, color = colors.green }) => (
  <div style={{ fontFamily: fonts.serif, fontSize: size, lineHeight: 0.92, letterSpacing: "-0.035em", fontWeight: 300, color }}>{children}</div>
);

export const Corpus: React.FC = () => {
  const vertical = useVertical();
  const t = useT();
  const acts = summary.revised_acts_ingested;
  const n = Math.floor(interpolate(t, [20, 100], [0, acts], { extrapolateLeft: "clamp", extrapolateRight: "clamp" }));
  const fieldW = vertical ? 904 : 1640;
  const cols = vertical ? 29 : 59;
  const pitch = fieldW / cols;
  const r = vertical ? 7 : 6;
  return (
    <Stage tone="paper">
      <div style={{ position: "absolute", left: vertical ? 88 : 140, right: vertical ? 88 : 140, top: vertical ? 220 : 110 }}>
        <Fade at={0}>
          <Kicker tone="paper">Revised Acts from the Law Reform Commission</Kicker>
        </Fade>
        <div style={{ display: "flex", flexDirection: vertical ? "column" : "row", gap: vertical ? 56 : 160, marginTop: vertical ? 56 : 60 }}>
          <div>
            <Big size={vertical ? 220 : 230}>
              <Counter to={acts} at={20} len={80} format={int} />
            </Big>
            <Line at={30} style={{ fontSize: 34, marginTop: 18, color: colors.ink, fontWeight: 500 }}>
              Revised Acts
            </Line>
          </div>
          <div>
            <Big size={vertical ? 220 : 230}>
              <Counter to={summary.revised_body_sections_verified} at={34} len={90} format={int} />
            </Big>
            <Line at={44} style={{ fontSize: 34, marginTop: 18, color: colors.ink, fontWeight: 500 }}>
              sections tracked
            </Line>
          </div>
        </div>
        <svg width={fieldW} height={Math.ceil(acts / cols) * pitch} style={{ display: "block", marginTop: vertical ? 70 : 64 }}>
          {Array.from({ length: acts }).map((_, i) => {
            const x = (i % cols) * pitch + pitch / 2;
            const y = Math.floor(i / cols) * pitch + pitch / 2;
            const on = i < n ? 1 : 0;
            return <circle key={i} cx={x} cy={y} r={r} fill={colors.green} opacity={on ? 0.82 : 0.08} />;
          })}
        </svg>
        <Fade at={104} style={{ fontSize: vertical ? 28 : 26, color: colors.inkSoft, marginTop: 30, maxWidth: 1100, lineHeight: 1.45 }}>
          Each dot is one Act. Each section is marked in force, repealed or not yet commenced.
        </Fade>
      </div>
    </Stage>
  );
};

export const Constitution: React.FC = () => {
  const vertical = useVertical();
  const t = useT();
  const total = summary.constitution_articles_indexed;
  const formal = summary.constitution_articles_formalized_in_lean;
  const cols = vertical ? 6 : 13;
  const cell = vertical ? 138 : 112;
  const gap = vertical ? 15 : 14;
  let rank = 0;
  const ranks = articles.map((a) => (a.formalised ? ++rank : 0));
  const fillStart = 70;
  const fillEnd = 140;
  const filled = interpolate(t, [fillStart, fillEnd], [0, formal], { extrapolateLeft: "clamp", extrapolateRight: "clamp" });
  return (
    <Stage tone="paper">
      <div style={{ position: "absolute", left: vertical ? 88 : 140, right: vertical ? 88 : 140, top: vertical ? 230 : 130 }}>
        <Fade at={0}>
          <Kicker tone="paper">The Constitution</Kicker>
        </Fade>
        <div style={{ display: "flex", flexDirection: vertical ? "column" : "row", alignItems: vertical ? "flex-start" : "flex-end", justifyContent: "space-between", marginTop: 30 }}>
          <div style={{ fontFamily: fonts.serif, fontSize: vertical ? 76 : 80, lineHeight: 1.04, letterSpacing: "-0.02em", maxWidth: 1000 }}>
            <Line at={6}>{total} articles indexed.</Line>
            <Line at={18}>
              <span style={{ fontStyle: "italic", color: colors.green }}>
                <Counter to={formal} at={fillStart} len={fillEnd - fillStart} format={(v) => String(Math.round(v))} />
              </span>{" "}
              with rules in Lean.
            </Line>
          </div>
        </div>
        <div
          style={{
            display: "grid",
            gridTemplateColumns: `repeat(${cols}, ${cell}px)`,
            gap,
            marginTop: vertical ? 70 : 56,
          }}
        >
          {articles.map((a, i) => {
            const appear = prog(t, 24 + i * 0.7, 40 + i * 0.7);
            const on = a.formalised ? prog(t, fillStart + ((ranks[i] - 1) / formal) * (fillEnd - fillStart), fillStart + ((ranks[i] - 1) / formal) * (fillEnd - fillStart) + 10) : 0;
            return (
              <div
                key={a.id}
                style={{
                  height: vertical ? 112 : 92,
                  borderRadius: 10,
                  border: `1.5px solid ${on > 0.5 ? colors.green : colors.rule}`,
                  background: `rgba(11,59,46,${on})`,
                  color: on > 0.5 ? colors.gold : colors.inkSoft,
                  display: "flex",
                  alignItems: "flex-end",
                  padding: "0 0 12px 14px",
                  fontFamily: fonts.mono,
                  fontSize: vertical ? 26 : 22,
                  fontWeight: on > 0.5 ? 700 : 400,
                  opacity: appear,
                  transform: `scale(${0.9 + 0.1 * appear})`,
                }}
              >
                {a.id}
              </div>
            );
          })}
        </div>
        <Fade at={150} style={{ fontSize: vertical ? 28 : 26, color: colors.inkSoft, marginTop: 30, lineHeight: 1.45 }}>
          {Math.round(filled) >= formal ? `The other ${total - formal} articles have their text indexed but no rules in Lean yet.` : " "}
        </Fade>
      </div>
    </Stage>
  );
};

export const References: React.FC = () => {
  const vertical = useVertical();
  const t = useT();
  const W = vertical ? 904 : 1640;
  const H = vertical ? 560 : 330;
  const nodes = vertical ? 46 : 80;
  const arcs = 140;
  return (
    <Stage tone="paper">
      <div style={{ position: "absolute", left: vertical ? 88 : 140, right: vertical ? 88 : 140, top: vertical ? 300 : 150 }}>
        <Fade at={0}>
          <Kicker tone="paper">Cross-references</Kicker>
        </Fade>
        <div style={{ marginTop: 40 }}>
          <Big size={vertical ? 236 : 230}>
            <Counter to={summary.valid_two_endpoint_refs_non_overlapping} at={12} len={90} format={int} />
          </Big>
          <Line at={26} style={{ fontFamily: fonts.serif, fontSize: vertical ? 56 : 60, marginTop: 20, letterSpacing: "-0.015em" }}>
            cross-references checked.
          </Line>
        </div>
        <svg width={W} height={H} style={{ display: "block", marginTop: vertical ? 130 : 30, overflow: "visible" }}>
          {Array.from({ length: arcs }).map((_, i) => {
            const a = Math.floor(random(`a${i}`) * nodes);
            const span = 1 + Math.floor(random(`b${i}`) ** 1.6 * (nodes * (vertical ? 0.75 : 0.4)));
            const b = a + span < nodes ? a + span : Math.max(0, a - span);
            const xa = (a + 0.5) * (W / nodes);
            const xb = (b + 0.5) * (W / nodes);
            const base = H - 8;
            const hgt = Math.min(H - 20, Math.abs(xb - xa) * (vertical ? 0.95 : 0.62));
            const p = prog(t, 30 + i * 0.55, 60 + i * 0.55);
            const d = `M ${xa} ${base} C ${xa} ${base - hgt}, ${xb} ${base - hgt}, ${xb} ${base}`;
            return <path key={i} d={d} fill="none" stroke={i % 23 === 0 ? colors.goldInk : colors.green} strokeOpacity={i % 23 === 0 ? 0.9 : 0.28} strokeWidth={i % 23 === 0 ? 2.5 : 1.5} pathLength={1} strokeDasharray={1} strokeDashoffset={1 - p} />;
          })}
          {Array.from({ length: nodes }).map((_, i) => (
            <circle key={i} cx={(i + 0.5) * (W / nodes)} cy={H - 8} r={4} fill={colors.green} opacity={prog(t, 20 + i * 0.3, 34 + i * 0.3)} />
          ))}
        </svg>
        <Fade at={110} style={{ fontSize: vertical ? 28 : 26, color: colors.inkSoft, marginTop: 24, lineHeight: 1.45, maxWidth: 1200 }}>
          Every reference is matched to the section it points to, and that section’s status is checked.
        </Fade>
      </div>
    </Stage>
  );
};
