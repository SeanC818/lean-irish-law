import React, { createContext, useContext } from "react";
import { AbsoluteFill, Easing, interpolate, useCurrentFrame, useVideoConfig } from "remotion";
import { colors, fonts, toneColors, type Tone } from "./theme";

// ---------- timing ----------

type SceneInfo = { speed: number; dur: number; index: number; total: number; label: string };
const SceneCtx = createContext<SceneInfo>({ speed: 1, dur: 300, index: 1, total: 1, label: "" });

export const SceneProvider = SceneCtx.Provider;

/** Scene-local time in "design frames": scenes are authored at speed 1 and can be compressed. */
export const useT = () => {
  const frame = useCurrentFrame();
  const { speed } = useContext(SceneCtx);
  return frame * speed;
};

export const useScene = () => useContext(SceneCtx);

export const useVertical = () => {
  const { width, height } = useVideoConfig();
  return height > width;
};

export const easeOut = Easing.bezier(0.16, 1, 0.3, 1);
export const easeInOut = Easing.bezier(0.65, 0, 0.35, 1);

/** 0→1 progress between design frames a and b. */
export const prog = (t: number, a: number, b: number, easing = easeOut) =>
  interpolate(t, [a, b], [0, 1], { extrapolateLeft: "clamp", extrapolateRight: "clamp", easing });

export const mix = (p: number, a: number, b: number) => a + (b - a) * p;

// ---------- type ----------

/** A line that slides up out of a mask. */
export const Line: React.FC<{
  at: number;
  len?: number;
  children: React.ReactNode;
  style?: React.CSSProperties;
  from?: number;
}> = ({ at, len = 26, children, style, from = 1.05 }) => {
  const t = useT();
  const p = prog(t, at, at + len);
  return (
    <span style={{ display: "block", overflow: "hidden", paddingBottom: "0.12em", marginBottom: "-0.12em", ...style }}>
      <span
        style={{
          display: "block",
          transform: `translateY(${(1 - p) * from * 100}%)`,
          opacity: interpolate(p, [0, 0.4], [0, 1], { extrapolateRight: "clamp" }),
        }}
      >
        {children}
      </span>
    </span>
  );
};

/** Word-by-word rise, keeping natural wrapping. */
export const Words: React.FC<{
  text: string;
  at: number;
  stagger?: number;
  len?: number;
  style?: React.CSSProperties;
  wordStyle?: (word: string, i: number) => React.CSSProperties | undefined;
}> = ({ text, at, stagger = 3, len = 22, style, wordStyle }) => {
  const t = useT();
  const words = text.split(" ");
  return (
    <span style={style}>
      {words.map((w, i) => {
        const p = prog(t, at + i * stagger, at + i * stagger + len);
        return (
          <span key={i} style={{ display: "inline-block", overflow: "hidden", verticalAlign: "top", paddingBottom: "0.14em", marginBottom: "-0.14em" }}>
            <span
              style={{
                display: "inline-block",
                transform: `translateY(${(1 - p) * 105}%)`,
                ...wordStyle?.(w, i),
              }}
            >
              {w}
              {i < words.length - 1 ? " " : ""}
            </span>
          </span>
        );
      })}
    </span>
  );
};

export const Fade: React.FC<{ at: number; len?: number; y?: number; children: React.ReactNode; style?: React.CSSProperties; out?: number }> = ({
  at,
  len = 20,
  y = 16,
  children,
  style,
  out,
}) => {
  const t = useT();
  const p = prog(t, at, at + len);
  const o = out === undefined ? 1 : 1 - prog(t, out, out + 14, easeInOut);
  return <div style={{ opacity: p * o, transform: `translateY(${(1 - p) * y}px)`, ...style }}>{children}</div>;
};

export type Seg = { s: string; c?: string; w?: number };

/** Typewriter for code. Reveals characters across all lines in order, with a block caret. */
export const Typed: React.FC<{ lines: Seg[][]; at: number; cps?: number; caretColor?: string }> = ({ lines, at, cps = 2.2, caretColor = colors.gold }) => {
  const t = useT();
  const shown = Math.max(0, Math.floor((t - at) * cps));
  let remaining = shown;
  let frontier = -1;
  const rendered = lines.map((segs, li) => {
    const lineLen = segs.reduce((n, g) => n + g.s.length, 0);
    let budget = Math.min(lineLen, remaining);
    remaining -= budget;
    if (frontier < 0 && (budget < lineLen || remaining === 0)) frontier = li;
    if (remaining > 0) remaining -= 1;
    return segs.map((g, si) => {
      const take = Math.max(0, Math.min(g.s.length, budget));
      budget -= take;
      return (
        <span key={si} style={{ color: g.c, fontWeight: g.w }}>
          {g.s.slice(0, take)}
        </span>
      );
    });
  });
  const total = lines.reduce((n, l) => n + l.reduce((m, g) => m + g.s.length, 0) + 1, 0);
  const blink = Math.floor(t / 15) % 2 === 0;
  return (
    <>
      {rendered.map((segs, li) => (
        <div key={li} style={{ minHeight: "1.55em", whiteSpace: "pre" }}>
          {segs}
          {t >= at && (li === frontier || (frontier < 0 && li === lines.length - 1)) && (shown < total || blink) ? (
            <span style={{ display: "inline-block", width: "0.55em", height: "1.1em", verticalAlign: "-0.2em", background: caretColor, marginLeft: 3, opacity: shown >= total ? 0.7 : 1 }} />
          ) : null}
        </div>
      ))}
    </>
  );
};

export const Counter: React.FC<{ to: number; at: number; len?: number; format?: (n: number) => string; from?: number }> = ({
  to,
  at,
  len = 50,
  format = (n) => Math.round(n).toLocaleString("en-IE"),
  from = 0,
}) => {
  const t = useT();
  const p = prog(t, at, at + len, Easing.bezier(0.22, 1, 0.36, 1));
  const v = from + (to - from) * p;
  return <span style={{ fontVariantNumeric: "tabular-nums" }}>{format(p >= 1 ? to : v)}</span>;
};

// ---------- frame ----------

export const Kicker: React.FC<{ children: React.ReactNode; tone: Tone; style?: React.CSSProperties }> = ({ children, tone, style }) => {
  const c = toneColors(tone);
  return (
    <div
      style={{
        fontFamily: fonts.mono,
        fontSize: 22,
        letterSpacing: "0.14em",
        textTransform: "uppercase",
        color: c.gold,
        fontWeight: 500,
        ...style,
      }}
    >
      {children}
    </div>
  );
};

const Grain: React.FC<{ tone: Tone }> = ({ tone }) => (
  <svg style={{ position: "absolute", inset: 0, width: "100%", height: "100%", opacity: tone === "paper" ? 0.08 : 0.06, mixBlendMode: tone === "paper" ? "multiply" : "screen", pointerEvents: "none" }}>
    <filter id={`grain-${tone}`}>
      <feTurbulence type="fractalNoise" baseFrequency="0.85" numOctaves="2" stitchTiles="stitch" seed="7" />
      <feColorMatrix type="saturate" values="0" />
    </filter>
    <rect width="100%" height="100%" filter={`url(#grain-${tone})`} />
  </svg>
);

/** Full-bleed scene background, grain, vignette and the running folio. */
export const Stage: React.FC<{ tone: Tone; children: React.ReactNode; folio?: boolean }> = ({ tone, children, folio = true }) => {
  const c = toneColors(tone);
  const vertical = useVertical();
  const { index, total, label } = useScene();
  const pad = vertical ? 64 : 88;
  return (
    <AbsoluteFill style={{ background: c.bg, color: c.fg, fontFamily: fonts.sans, overflow: "hidden" }}>
      <AbsoluteFill
        style={{
          background:
            tone === "paper"
              ? "radial-gradient(120% 90% at 30% 20%, rgba(255,255,255,0.55), rgba(255,255,255,0) 60%), radial-gradient(140% 120% at 50% 50%, rgba(0,0,0,0) 55%, rgba(60,40,10,0.10) 100%)"
              : "radial-gradient(110% 90% at 25% 15%, rgba(40,110,85,0.45), rgba(0,0,0,0) 60%), radial-gradient(140% 120% at 50% 50%, rgba(0,0,0,0) 50%, rgba(0,0,0,0.35) 100%)",
        }}
      />
      <Grain tone={tone} />
      {children}
      {folio ? (
        <div
          style={{
            position: "absolute",
            left: pad,
            right: pad,
            bottom: vertical ? 56 : 44,
            display: "flex",
            justifyContent: "space-between",
            fontFamily: fonts.mono,
            fontSize: vertical ? 20 : 17,
            letterSpacing: "0.12em",
            textTransform: "uppercase",
            color: c.soft,
            opacity: 0.85,
          }}
        >
          <span>lean-irish-law</span>
          <span>
            {label ? `${label} · ` : ""}
            {String(index).padStart(2, "0")}/{String(total).padStart(2, "0")}
          </span>
        </div>
      ) : null}
    </AbsoluteFill>
  );
};

/** Reveals a scene with an upward wipe led by a gold hairline. */
export const Wipe: React.FC<{ len: number; children: React.ReactNode; enabled: boolean; exitAt?: number }> = ({ len, children, enabled, exitAt }) => {
  const frame = useCurrentFrame();
  // The outgoing scene drifts up slightly while the next one wipes over it.
  const exit = exitAt === undefined ? 0 : interpolate(frame, [exitAt, exitAt + len], [0, 1], { extrapolateLeft: "clamp", extrapolateRight: "clamp", easing: easeInOut });
  const exitStyle: React.CSSProperties = exit > 0 ? { transform: `translateY(${-exit * 90}px)`, filter: `brightness(${1 - exit * 0.25})` } : {};
  if (!enabled) return <AbsoluteFill style={exitStyle}>{children}</AbsoluteFill>;
  const p = interpolate(frame, [0, len], [0, 1], { extrapolateLeft: "clamp", extrapolateRight: "clamp", easing: easeInOut });
  const edge = (1 - p) * 100;
  return (
    <AbsoluteFill>
      <AbsoluteFill style={{ clipPath: `inset(${edge}% 0 0 0)`, ...exitStyle }}>{children}</AbsoluteFill>
      {p < 1 ? (
        <div style={{ position: "absolute", left: 0, right: 0, top: `${edge}%`, height: 3, marginTop: -1, background: colors.gold, boxShadow: `0 0 24px ${colors.gold}` }} />
      ) : null}
    </AbsoluteFill>
  );
};

export const Check: React.FC<{ size?: number; color?: string; progress?: number }> = ({ size = 32, color = "currentColor", progress = 1 }) => (
  <svg width={size} height={size} viewBox="0 0 24 24" fill="none" style={{ display: "block" }}>
    <path d="M4 12.5l5 5L20 6.5" stroke={color} strokeWidth={2.6} strokeLinecap="round" strokeLinejoin="round" pathLength={1} strokeDasharray={1} strokeDashoffset={1 - progress} />
  </svg>
);
