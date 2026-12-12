import React from "react";
import { H, In, Page, prog, useSizes, useT } from "../components";
import { brief, euro } from "../data";
import { colors, fonts } from "../theme";

// Take-home pay around the threshold, mirroring uscAnnualCents in IeLaw/Tax/IncomeTax2026.lean
// (income tax and PRSI are €0 here).
const uscCents = (g: number) => {
  if (g <= 1_300_000) return 0;
  const b1 = Math.min(g, 1_201_200);
  const b2 = Math.min(g - 1_201_200, 2_870_000 - 1_201_200);
  return Math.floor((b1 * 5) / 1000) + Math.floor((b2 * 20) / 1000);
};
const net = (g: number) => g - uscCents(g);

const Chart: React.FC<{ w: number; h: number }> = ({ w, h }) => {
  const t = useT();
  const s = useSizes();
  const x0 = 1_294_000;
  const x1 = 1_313_000;
  const y0 = 1_290_000;
  const y1 = 1_306_000;
  const X = (g: number) => ((g - x0) / (x1 - x0)) * w;
  const Y = (n: number) => h - ((n - y0) / (y1 - y0)) * h;
  const be = brief.usc.breakEven;
  const draw = prog(t, 40, 90);
  const label: React.CSSProperties = { fontFamily: fonts.sans, fontSize: s.small, fill: colors.muted, fontVariantNumeric: "tabular-nums" };
  const strong: React.CSSProperties = { ...label, fill: colors.ink, fontWeight: 600 };
  const path = `M ${X(x0)} ${Y(net(x0))} L ${X(1_300_000)} ${Y(net(1_300_000))} L ${X(1_300_001)} ${Y(net(1_300_001))} L ${X(x1)} ${Y(net(x1))}`;
  return (
    <svg width={w} height={h + 70} style={{ overflow: "visible", display: "block" }}>
      <line x1={0} x2={w} y1={h} y2={h} stroke={colors.line} strokeWidth={2} />
      <line x1={0} x2={w} y1={Y(1_300_000)} y2={Y(1_300_000)} stroke={colors.line} strokeWidth={2} />
      <text x={0} y={Y(1_300_000) - 16} style={label}>
        €13,000 take-home
      </text>
      <path d={path} stroke={colors.accent} strokeWidth={4} fill="none" strokeLinejoin="round" style={{ clipPath: `inset(-20px ${(1 - draw) * 100}% -20px -20px)` }} />
      <g opacity={prog(t, 70, 86)}>
        <text x={X(1_300_000) + 18} y={Y(net(1_300_001)) + 10} style={strong}>
          −{euro(brief.usc.loss)}
        </text>
      </g>
      <g opacity={prog(t, 90, 106)}>
        <circle cx={X(be)} cy={Y(net(be))} r={7} fill={colors.accent} />
        <text x={X(be) + 18} y={Y(net(be)) + 40} style={strong}>
          {euro(be)}
        </text>
      </g>
      <text x={0} y={h + 50} style={label}>
        Gross pay
      </text>
      <text x={X(1_300_000)} y={h + 50} textAnchor="middle" style={label}>
        €13,000
      </text>
    </svg>
  );
};

export const Why: React.FC = () => {
  const s = useSizes();
  return (
    <Page>
      <In at={0}>
        <H>Above €13,000 a year, USC taxes the whole salary.</H>
      </In>
      <In at={20} style={{ marginTop: 24, fontSize: s.small, color: colors.muted }}>
        Taxes Consolidation Act 1997, s.531AM(2)
      </In>
      <div style={{ marginTop: s.v ? 120 : 70 }}>
        <Chart w={s.v ? 840 : 1100} h={s.v ? 560 : 400} />
      </div>
    </Page>
  );
};
