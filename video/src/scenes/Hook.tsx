import React from "react";
import { interpolate, spring, useVideoConfig } from "remotion";
import { Fade, Kicker, Line, Stage, mix, prog, useT, useVertical } from "../components";
import { amount, brief, euro, uscAtCliff } from "../data";
import { colors, fonts } from "../theme";

const { usc } = brief;

const Row: React.FC<{ label: string; value: React.ReactNode; strong?: boolean; highlight?: number; size: number }> = ({ label, value, strong, highlight = 0, size }) => (
  <div
    style={{
      display: "flex",
      justifyContent: "space-between",
      alignItems: "baseline",
      padding: `${size * 0.42}px ${size * 0.5}px`,
      margin: `0 ${-size * 0.5}px`,
      borderRadius: 10,
      background: `rgba(242, 178, 76, ${0.22 * highlight})`,
      fontSize: strong ? size * 1.04 : size,
      fontWeight: strong ? 600 : 400,
    }}
  >
    <span style={{ color: strong ? colors.ink : colors.inkSoft }}>{label}</span>
    <span style={{ fontFamily: fonts.mono, fontVariantNumeric: "tabular-nums", color: colors.ink, fontWeight: strong ? 700 : 400 }}>{value}</span>
  </div>
);

const Payslip: React.FC<{ width: number }> = ({ width }) => {
  const t = useT();
  const { fps } = useVideoConfig();
  const enter = spring({ frame: t - 66, fps, config: { damping: 200, mass: 0.9 } });
  const gross = prog(t, 108, 130);
  const uscP = prog(t, 140, 162);
  const net = prog(t, 158, 200);
  const stamp = spring({ frame: t - 204, fps, config: { damping: 13, stiffness: 160 } });
  const glowGross = interpolate(t, [104, 116, 150, 175], [0, 1, 1, 0], { extrapolateLeft: "clamp", extrapolateRight: "clamp" });
  const glowUsc = interpolate(t, [136, 150, 190, 215], [0, 1, 1, 0], { extrapolateLeft: "clamp", extrapolateRight: "clamp" });
  const size = width / 19;

  const grossCents = gross >= 1 ? usc.grossAfter : usc.grossBefore + Math.round(gross * 100);
  const uscCents = Math.round(uscP * uscAtCliff);
  const netCents = net >= 1 ? usc.netAfter : Math.round(mix(net, usc.netBefore, usc.netAfter));

  return (
    <div
      style={{
        width,
        position: "relative",
        transform: `translateY(${(1 - enter) * 80}px) rotate(${(1 - enter) * 2.5}deg)`,
        opacity: enter,
      }}
    >
      <div
        style={{
          background: colors.paperBright,
          borderRadius: 18,
          padding: `${size * 1.6}px ${size * 1.7}px ${size * 1.3}px`,
          boxShadow: "0 1px 0 rgba(255,255,255,0.9) inset, 0 40px 80px -30px rgba(16,36,29,0.35), 0 12px 24px -12px rgba(16,36,29,0.25)",
          border: `1px solid ${colors.rule}`,
          color: colors.ink,
        }}
      >
        <div style={{ display: "flex", justifyContent: "space-between", alignItems: "baseline", marginBottom: size * 0.9 }}>
          <span style={{ fontFamily: fonts.serif, fontSize: size * 1.35, fontWeight: 600, letterSpacing: "-0.01em" }}>Annual payslip</span>
          <span style={{ fontFamily: fonts.mono, fontSize: size * 0.62, letterSpacing: "0.12em", color: colors.inkSoft }}>2026</span>
        </div>
        <Row size={size} label="Gross pay" value={amount(grossCents)} highlight={glowGross} />
        <Row size={size} label="Income tax" value={amount(0)} />
        <Row size={size} label="PRSI" value={amount(0)} />
        <Row size={size} label="USC" value={amount(uscCents)} highlight={glowUsc} />
        <div style={{ height: 2, background: colors.ink, opacity: 0.85, margin: `${size * 0.55}px 0 ${size * 0.2}px` }} />
        <Row size={size * 1.12} strong label="Net pay" value={amount(netCents)} />
      </div>
      {/* +€1 chip */}
      <div
        style={{
          position: "absolute",
          right: -size * 0.9,
          top: size * 3.9,
          fontFamily: fonts.mono,
          fontSize: size * 0.8,
          fontWeight: 700,
          background: colors.green,
          color: colors.paper,
          padding: `${size * 0.2}px ${size * 0.45}px`,
          borderRadius: 999,
          opacity: prog(t, 106, 118),
          transform: `scale(${mix(prog(t, 106, 124), 0.6, 1)})`,
        }}
      >
        +€1
      </div>
      {/* loss stamp */}
      <div
        style={{
          position: "absolute",
          right: -size * 1.1,
          bottom: -size * 1.4,
          fontFamily: fonts.mono,
          fontWeight: 700,
          fontSize: size * 1.25,
          background: colors.gold,
          color: colors.greenDeep,
          padding: `${size * 0.3}px ${size * 0.7}px`,
          borderRadius: 14,
          boxShadow: "0 18px 40px -12px rgba(16,36,29,0.45)",
          transform: `rotate(-4deg) scale(${mix(stamp, 1.6, 1)})`,
          opacity: Math.min(1, stamp * 1.5),
        }}
      >
        −{euro(usc.loss)}
      </div>
    </div>
  );
};

export const Hook: React.FC = () => {
  const vertical = useVertical();
  const t = useT();
  const headSize = vertical ? 118 : 128;
  const highlight = prog(t, 52, 80);

  const headline = (
    <div style={{ fontFamily: fonts.serif, fontSize: headSize, lineHeight: 1.02, letterSpacing: "-0.025em", fontWeight: 400 }}>
      <Line at={6}>A €1 pay rise</Line>
      <Line at={22}>that costs you</Line>
      <Line at={38}>
        <span style={{ position: "relative", fontWeight: 600, color: colors.green, fontStyle: "italic" }}>
          <span
            style={{
              position: "absolute",
              left: "-0.04em",
              right: "-0.06em",
              bottom: "0.12em",
              height: "0.26em",
              background: colors.gold,
              opacity: 0.85,
              transformOrigin: "left",
              transform: `scaleX(${highlight})`,
              zIndex: 0,
            }}
          />
          <span style={{ position: "relative" }}>{euro(usc.loss)}.</span>
        </span>
      </Line>
    </div>
  );

  const caption = (
    <Fade at={226} style={{ fontSize: vertical ? 28 : 26, color: colors.inkSoft, lineHeight: 1.45, maxWidth: vertical ? 860 : 640 }}>
      Single employee on 2026 rates. Every figure here is calculated by a Lean model of the tax rules.
    </Fade>
  );

  if (vertical) {
    return (
      <Stage tone="paper">
        <div style={{ position: "absolute", left: 88, right: 88, top: 170 }}>
          <Fade at={0}>
            <Kicker tone="paper">Universal Social Charge · 2026</Kicker>
          </Fade>
          <div style={{ marginTop: 40 }}>{headline}</div>
        </div>
        <div style={{ position: "absolute", left: 100, top: 750 }}>
          <Payslip width={780} />
        </div>
        <div style={{ position: "absolute", left: 88, right: 88, top: 1610 }}>{caption}</div>
      </Stage>
    );
  }

  return (
    <Stage tone="paper">
      <div style={{ position: "absolute", left: 140, top: 250, width: 900 }}>
        <Fade at={0}>
          <Kicker tone="paper">Universal Social Charge · 2026</Kicker>
        </Fade>
        <div style={{ marginTop: 44 }}>{headline}</div>
        <div style={{ marginTop: 56 }}>{caption}</div>
      </div>
      <div style={{ position: "absolute", left: 1110, top: 200 }}>
        <Payslip width={640} />
      </div>
    </Stage>
  );
};
