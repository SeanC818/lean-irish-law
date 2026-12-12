import React from "react";
import { Fade, Kicker, Line, Stage, prog, useT, useVertical } from "../components";
import { brief, euro } from "../data";
import { colors, fonts } from "../theme";

// Net pay around the threshold, mirroring uscAnnualCents in IeLaw/Tax/IncomeTax2026.lean
// (income tax and PRSI are €0 here). Used only to draw the shape of the cliff.
const uscCents = (g: number) => {
  if (g <= 1_300_000) return 0;
  const b1 = Math.min(g, 1_201_200);
  const b2 = Math.min(g - 1_201_200, 2_870_000 - 1_201_200);
  return Math.floor((b1 * 5) / 1000) + Math.floor((b2 * 20) / 1000);
};
const net = (g: number) => g - uscCents(g);

const Chart: React.FC<{ w: number; h: number }> = ({ w, h }) => {
  const t = useT();
  const x0 = 1_294_000;
  const x1 = 1_313_000;
  const y0 = 1_290_000;
  const y1 = 1_306_000;
  const X = (g: number) => ((g - x0) / (x1 - x0)) * w;
  const Y = (n: number) => h - ((n - y0) / (y1 - y0)) * h;
  const pre = `M ${X(x0)} ${Y(net(x0))} L ${X(1_300_000)} ${Y(net(1_300_000))}`;
  const post = `M ${X(1_300_001)} ${Y(net(1_300_001))} L ${X(x1)} ${Y(net(x1))}`;
  const pPre = prog(t, 96, 126);
  const pDrop = prog(t, 126, 140);
  const pPost = prog(t, 140, 190);
  const be = brief.usc.breakEven;
  const showBe = prog(t, 182, 200);
  const label: React.CSSProperties = { fontFamily: fonts.mono, fontSize: 20, letterSpacing: "0.04em", fill: "rgba(244,239,228,0.7)" };
  return (
    <svg width={w} height={h + 60} style={{ overflow: "visible" }}>
      {/* €13,000 net reference */}
      <line x1={0} x2={w} y1={Y(1_300_000)} y2={Y(1_300_000)} stroke="rgba(244,239,228,0.28)" strokeDasharray="4 8" strokeWidth={2} opacity={prog(t, 80, 100)} />
      <text x={0} y={Y(1_300_000) - 14} style={label} opacity={prog(t, 80, 100)}>
        €13,000 net pay
      </text>
      <path d={pre} stroke={colors.paper} strokeWidth={5} fill="none" strokeLinecap="round" pathLength={1} strokeDasharray={1} strokeDashoffset={1 - pPre} />
      <line
        x1={X(1_300_000)}
        x2={X(1_300_000)}
        y1={Y(net(1_300_000))}
        y2={Y(net(1_300_000)) + (Y(net(1_300_001)) - Y(net(1_300_000))) * pDrop}
        stroke={colors.gold}
        strokeWidth={5}
        strokeLinecap="round"
      />
      <path d={post} stroke={colors.paper} strokeWidth={5} fill="none" strokeLinecap="round" pathLength={1} strokeDasharray={1} strokeDashoffset={1 - pPost} />
      <circle cx={X(1_300_000)} cy={Y(1_300_000)} r={9} fill={colors.gold} opacity={pDrop} />
      <circle cx={X(be)} cy={Y(net(be))} r={9} fill={colors.paper} opacity={showBe} />
      <g opacity={showBe}>
        <text x={X(be) + 18} y={Y(net(be)) + 50} style={{ ...label, fill: colors.paper }}>
          back to €13,000 net
        </text>
        <text x={X(be) + 18} y={Y(net(be)) + 78} style={{ ...label, fill: colors.gold }}>
          at {euro(be)} gross
        </text>
      </g>
      <g opacity={pDrop}>
        <text x={X(1_300_000) + 18} y={Y(net(1_300_001)) + 10} style={{ ...label, fill: colors.gold }}>
          −{euro(brief.usc.loss)}
        </text>
      </g>
      <line x1={0} x2={w} y1={h + 20} y2={h + 20} stroke="rgba(244,239,228,0.28)" strokeWidth={2} opacity={prog(t, 80, 100)} />
      <text x={0} y={h + 54} style={label} opacity={prog(t, 80, 100)}>
        gross pay →
      </text>
      <text x={X(1_300_000)} y={h + 54} textAnchor="middle" style={label} opacity={prog(t, 80, 100)}>
        €13,000
      </text>
    </svg>
  );
};

export const Why: React.FC = () => {
  const vertical = useVertical();
  const head = (
    <div style={{ fontFamily: fonts.serif, fontSize: vertical ? 104 : 108, lineHeight: 1.04, letterSpacing: "-0.02em" }}>
      <Line at={4}>The cause is</Line>
      <Line at={22}>
        a <span style={{ fontStyle: "italic", color: colors.gold }}>cliff edge</span>
      </Line>
      <Line at={34}>in the law.</Line>
    </div>
  );
  const statute = (
    <Fade at={58}>
      <div style={{ borderLeft: `3px solid ${colors.gold}`, paddingLeft: 32 }}>
        <Kicker tone="green" style={{ fontSize: 20 }}>
          Taxes Consolidation Act 1997, section 531AM(2)
        </Kicker>
        <div style={{ fontFamily: fonts.serif, fontSize: 40, lineHeight: 1.3, marginTop: 18, fontWeight: 300 }}>
          Income of €13,000 or less pays no USC.
          <br />
          One cent more, and USC is due on <em style={{ color: colors.gold }}>all</em> of it.
        </div>
        <div style={{ fontSize: 20, marginTop: 14, color: "rgba(244,239,228,0.6)" }}>Our plain-English summary of the USC exemption.</div>
      </div>
    </Fade>
  );

  if (vertical) {
    return (
      <Stage tone="green">
        <div style={{ position: "absolute", left: 88, right: 88, top: 200 }}>{head}</div>
        <div style={{ position: "absolute", left: 88, right: 88, top: 680 }}>{statute}</div>
        <div style={{ position: "absolute", left: 88, top: 1130 }}>
          <Chart w={880} h={460} />
        </div>
      </Stage>
    );
  }
  return (
    <Stage tone="green">
      <div style={{ position: "absolute", left: 140, top: 170, width: 880 }}>{head}</div>
      <div style={{ position: "absolute", left: 140, top: 640, width: 820 }}>{statute}</div>
      <div style={{ position: "absolute", left: 1100, top: 300 }}>
        <Chart w={680} h={480} />
      </div>
    </Stage>
  );
};
