import React from "react";
import { interpolate, spring, useVideoConfig } from "remotion";
import { Check, Fade, Kicker, Line, Stage, Typed, Words, mix, prog, useT, useVertical, type Seg } from "../components";
import { colors, fonts } from "../theme";

export const Question: React.FC = () => {
  const vertical = useVertical();
  const t = useT();
  const code = prog(t, 58, 80);
  return (
    <Stage tone="paper">
      <div
        style={{
          position: "absolute",
          inset: 0,
          display: "flex",
          flexDirection: "column",
          justifyContent: "center",
          padding: vertical ? "0 88px" : "0 160px",
        }}
      >
        <Fade at={0}>
          <Kicker tone="paper">The idea</Kicker>
        </Fade>
        <div style={{ fontFamily: fonts.serif, fontSize: vertical ? 112 : 132, lineHeight: 1.06, letterSpacing: "-0.025em", marginTop: 40, maxWidth: vertical ? 900 : 1600 }}>
          {vertical ? (
            <>
              <div>
                <Words text="What if" at={6} stagger={4} />
              </div>
              <div>
                <Words text="Irish law were" at={14} stagger={4} />
              </div>
            </>
          ) : (
            <div>
              <Words text="What if Irish law were" at={6} stagger={4} />
            </div>
          )}
          <div style={{ margin: "0.06em 0 0.1em" }}>
            <span
              style={{
                display: "inline-block",
                fontFamily: fonts.mono,
                fontSize: "0.78em",
                letterSpacing: "-0.03em",
                padding: "0.02em 0.2em 0.06em",
                marginLeft: "-0.1em",
                borderRadius: "0.12em",
                background: `linear-gradient(${colors.green}, ${colors.green}) left / ${code * 100}% 100% no-repeat`,
                transform: `translateY(${(1 - prog(t, 30, 52)) * 40}px)`,
                opacity: prog(t, 30, 44),
                color: code > 0.5 ? colors.paper : colors.ink,
              }}
            >
              open-source code
            </span>
          </div>
          {vertical ? (
            <>
              <div>
                <Words text="a computer" at={64} stagger={4} />
              </div>
              <div>
                <Words text="can check?" at={72} stagger={4} />
              </div>
            </>
          ) : (
            <div>
              <Words text="a computer can check?" at={64} stagger={4} />
            </div>
          )}
        </div>
      </div>
    </Stage>
  );
};

const kw = colors.gold;
const id = "#f4efe4";
const ty = "#9fd3bf";
const num = "#ffd58f";
const cm = "rgba(244,239,228,0.45)";

const leanLines = (vertical: boolean): Seg[][] => [
  [{ s: "-- Art. 12.4.1°, Irish text", c: cm }],
  [{ s: "def ", c: kw }, { s: "eligiblePresidentGa", c: id, w: 700 }, { s: vertical ? "" : " (completedYears : ", c: id }, ...(vertical ? [] : [{ s: "Nat", c: ty }, { s: ") : ", c: id }, { s: "Prop", c: ty }, { s: " :=", c: id }])],
  ...(vertical ? [[{ s: "    (completedYears : ", c: id }, { s: "Nat", c: ty }, { s: ") : ", c: id }, { s: "Prop", c: ty }, { s: " :=", c: id }]] : []),
  [{ s: "  completedYears ≥ ", c: id }, { s: "35", c: num, w: 700 }],
  [{ s: "" }],
  [{ s: "theorem ", c: kw }, { s: "art12_4_1_irish_excludes_34", c: id }, { s: " :", c: id }],
  [{ s: "    ¬ eligiblePresidentGa ", c: id }, { s: "34", c: num }, { s: " := ", c: id }, { s: "by", c: kw }],
  [{ s: "  decide", c: kw }],
];

const TextCard: React.FC<{
  lang: string;
  before: string;
  key_: string;
  after: string;
  gloss: string;
  at: number;
  hl: number;
  dim: number;
  win?: boolean;
  size: number;
}> = ({ lang, before, key_, after, gloss, at, hl, dim, win, size }) => {
  const t = useT();
  const p = prog(t, at, at + 26);
  return (
    <div
      style={{
        flex: 1,
        opacity: p * (win ? 1 : mix(dim, 1, 0.42)),
        transform: `translateY(${(1 - p) * 30}px)`,
        background: "rgba(244,239,228,0.06)",
        border: `1px solid ${win && dim > 0 ? colors.gold : "rgba(244,239,228,0.16)"}`,
        borderRadius: 18,
        padding: "30px 36px 32px",
      }}
    >
      <div style={{ display: "flex", justifyContent: "space-between", alignItems: "center" }}>
        <Kicker tone="green" style={{ fontSize: 18, color: win ? colors.gold : "rgba(244,239,228,0.7)" }}>
          {lang}
        </Kicker>
        {win ? (
          <span style={{ fontFamily: fonts.mono, fontSize: 16, letterSpacing: "0.12em", color: colors.greenDeep, background: colors.gold, padding: "4px 10px", borderRadius: 6, opacity: dim, textTransform: "uppercase" }}>
            prevails
          </span>
        ) : null}
      </div>
      <div style={{ fontFamily: fonts.serif, fontSize: size, lineHeight: 1.32, marginTop: 16, fontWeight: 300 }}>
        {before}
        <span style={{ position: "relative", whiteSpace: "nowrap", fontWeight: 400, fontStyle: "italic" }}>
          <span style={{ position: "absolute", left: 0, right: 0, bottom: "0.04em", height: 3, background: colors.gold, transformOrigin: "left", transform: `scaleX(${hl})` }} />
          {key_}
        </span>
        {after}
      </div>
      <div style={{ fontFamily: fonts.sans, fontSize: size * 0.62, marginTop: 18, color: colors.gold, opacity: hl, fontWeight: 500 }}>→ {gloss}</div>
    </div>
  );
};

export const Align: React.FC = () => {
  const vertical = useVertical();
  const t = useT();
  const { fps } = useVideoConfig();
  const hlGa = prog(t, 110, 140);
  const hlEn = prog(t, 130, 160);
  const dim = prog(t, 196, 220);
  const panel = prog(t, 222, 246);
  const checked = spring({ frame: t - 372, fps, config: { damping: 14, stiffness: 140 } });
  const checkDraw = prog(t, 380, 400);
  const glow = interpolate(t, [372, 392, 440], [0, 1, 0.35], { extrapolateLeft: "clamp", extrapolateRight: "clamp" });
  const size = vertical ? 42 : 36;

  const cards = (
    <div style={{ display: "flex", flexDirection: vertical ? "column" : "row", gap: vertical ? 24 : 32 }}>
      <TextCard
        lang="Gaeilge"
        before="… ag a bhfuil "
        key_="cúig bliana tríochad slán"
        after=" …"
        gloss="35 completed years"
        at={40}
        hl={hlGa}
        dim={dim}
        win
        size={size}
      />
      <TextCard
        lang="English"
        before="… has "
        key_="reached his thirty-fifth year"
        after=" of age …"
        gloss="read literally, admits age 34"
        at={64}
        hl={hlEn}
        dim={dim}
        size={size}
      />
    </div>
  );

  const rule = (
    <Fade at={190} style={{ display: "flex", alignItems: "center", gap: 18, fontSize: vertical ? 26 : 24, color: "rgba(244,239,228,0.82)" }}>
      <span style={{ fontFamily: fonts.mono, color: colors.gold, fontWeight: 500 }}>Art. 25.5.4°</span>
      <span>Where the texts conflict, the Irish text prevails.</span>
    </Fade>
  );

  const code = (
    <div
      style={{
        position: "relative",
        opacity: panel,
        transform: `translateY(${(1 - panel) * 30}px)`,
        background: colors.greenDeep,
        borderRadius: 18,
        border: "1px solid rgba(244,239,228,0.12)",
        padding: vertical ? "44px 40px 64px" : "34px 44px",
        fontFamily: fonts.mono,
        fontSize: vertical ? 29 : 28,
        lineHeight: 1.5,
        boxShadow: `0 30px 60px -30px rgba(0,0,0,0.6), 0 0 ${80 * glow}px ${-10 + 20 * glow}px rgba(242,178,76,${0.35 * glow})`,
      }}
    >
      <div style={{ position: "absolute", top: 18, right: 24, fontSize: 16, letterSpacing: "0.12em", color: "rgba(244,239,228,0.4)", textTransform: "uppercase" }}>Bilingual.lean</div>
      <Typed lines={leanLines(vertical)} at={238} cps={vertical ? 2.6 : 2.4} />
      <div
        style={{
          position: "absolute",
          right: vertical ? 28 : 36,
          bottom: vertical ? -36 : 30,
          display: "flex",
          alignItems: "center",
          gap: 14,
          background: colors.gold,
          color: colors.greenDeep,
          fontFamily: fonts.sans,
          fontWeight: 600,
          fontSize: vertical ? 32 : 30,
          padding: "14px 26px 14px 20px",
          borderRadius: 999,
          transform: `scale(${mix(checked, 0.6, 1)})`,
          opacity: Math.min(1, checked * 2),
          boxShadow: "0 18px 40px -14px rgba(0,0,0,0.6)",
        }}
      >
        <Check size={vertical ? 34 : 32} color={colors.greenDeep} progress={checkDraw} />
        checked by Lean
      </div>
    </div>
  );

  if (vertical) {
    return (
      <Stage tone="green">
        <div style={{ position: "absolute", left: 64, right: 64, top: 230 }}>
          <Fade at={0}>
            <Kicker tone="green">Bunreacht na hÉireann · Art. 12.4.1°</Kicker>
          </Fade>
          <Fade at={8} style={{ fontFamily: fonts.serif, fontSize: 72, lineHeight: 1.08, marginTop: 26, letterSpacing: "-0.02em" }}>
            Who is old enough to be President?
          </Fade>
          <div style={{ marginTop: 56 }}>{cards}</div>
          <div style={{ marginTop: 36 }}>{rule}</div>
          <div style={{ marginTop: 48 }}>{code}</div>
        </div>
      </Stage>
    );
  }

  return (
    <Stage tone="green">
      <div style={{ position: "absolute", left: 140, right: 140, top: 104 }}>
        <div style={{ display: "flex", alignItems: "baseline", justifyContent: "space-between" }}>
          <Fade at={8} style={{ fontFamily: fonts.serif, fontSize: 56, letterSpacing: "-0.015em" }}>
            Who is old enough to be President?
          </Fade>
          <Fade at={0}>
            <Kicker tone="green">Bunreacht na hÉireann · Art. 12.4.1°</Kicker>
          </Fade>
        </div>
        <div style={{ marginTop: 40 }}>{cards}</div>
        <div style={{ marginTop: 26 }}>{rule}</div>
        <div style={{ marginTop: 30 }}>{code}</div>
      </div>
    </Stage>
  );
};
