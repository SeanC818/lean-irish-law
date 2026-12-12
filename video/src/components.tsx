import React, { createContext, useContext } from "react";
import { AbsoluteFill, Easing, interpolate, useCurrentFrame, useVideoConfig } from "remotion";
import { colors, fonts } from "./theme";

type SceneInfo = { speed: number };
const SceneCtx = createContext<SceneInfo>({ speed: 1 });
export const SceneProvider = SceneCtx.Provider;

/** Scene-local time in design frames. Shorter cuts play the same scene faster. */
export const useT = () => useCurrentFrame() * useContext(SceneCtx).speed;

export const useVertical = () => {
  const { width, height } = useVideoConfig();
  return height > width;
};

const easeOut = Easing.out(Easing.exp);

/** 0 to 1 between design frames a and b, exponential ease-out. */
export const prog = (t: number, a: number, b: number) =>
  interpolate(t, [a, b], [0, 1], { extrapolateLeft: "clamp", extrapolateRight: "clamp", easing: easeOut });

/** One plain entrance: fade in while rising 12px. */
export const In: React.FC<{ at: number; children: React.ReactNode; style?: React.CSSProperties }> = ({ at, children, style }) => {
  const p = prog(useT(), at, at + 16);
  return <div style={{ opacity: p, transform: `translateY(${(1 - p) * 12}px)`, ...style }}>{children}</div>;
};

/** The site's pale-green highlight, fading in at a given frame. */
export const Mark: React.FC<{ at: number; children: React.ReactNode }> = ({ at, children }) => {
  const p = prog(useT(), at, at + 16);
  return (
    <span style={{ background: `rgba(13, 102, 72, ${0.18 * p})`, borderRadius: 3, padding: "0 0.12em", boxDecorationBreak: "clone", WebkitBoxDecorationBreak: "clone" }}>
      {children}
    </span>
  );
};

/** Page sizes, about twice the site's scale. */
export const useSizes = () => {
  const v = useVertical();
  return {
    v,
    x: v ? 80 : 160,
    top: v ? 260 : 170,
    width: v ? 920 : 1600,
    h1: v ? 96 : 112,
    h2: v ? 68 : 76,
    body: v ? 38 : 40,
    small: v ? 30 : 30,
    code: v ? 22 : 23,
  };
};

/** One off-white page with content from the top-left margin. */
export const Page: React.FC<{ children: React.ReactNode }> = ({ children }) => {
  const s = useSizes();
  return (
    <AbsoluteFill style={{ background: colors.bg, color: colors.text, fontFamily: fonts.sans, fontSize: s.body, lineHeight: 1.5 }}>
      {s.v ? (
        <div style={{ position: "absolute", left: s.x, width: s.width, top: 0, bottom: 0, display: "flex", flexDirection: "column", justifyContent: "center" }}>
          <div>{children}</div>
        </div>
      ) : (
        <div style={{ position: "absolute", left: s.x, top: s.top, width: s.width }}>{children}</div>
      )}
    </AbsoluteFill>
  );
};

export const H: React.FC<{ children: React.ReactNode; size?: number; style?: React.CSSProperties }> = ({ children, size, style }) => {
  const s = useSizes();
  return (
    <h2
      style={{
        margin: 0,
        fontFamily: fonts.serif,
        fontWeight: 400,
        fontSize: size ?? s.h2,
        lineHeight: 1.15,
        letterSpacing: "-0.015em",
        color: colors.ink,
        textWrap: "balance",
        maxWidth: s.v ? undefined : "28ch",
        ...style,
      }}
    >
      {children}
    </h2>
  );
};

export type CodeLine = (string | { mark: string })[];

/** A code block styled like the site's pre, with optional highlighted spans. */
export const Code: React.FC<{ lines: CodeLine[]; markAt?: number; style?: React.CSSProperties }> = ({ lines, markAt = 0, style }) => {
  const s = useSizes();
  return (
    <pre
      style={{
        margin: 0,
        background: colors.code,
        color: colors.ink,
        borderRadius: 10,
        padding: s.v ? "20px 24px" : "22px 32px",
        fontFamily: fonts.mono,
        fontSize: s.code,
        lineHeight: 1.6,
        whiteSpace: "pre-wrap",
        ...style,
      }}
    >
      {lines.map((l, i) => (
        <span key={i} style={{ display: "block", paddingLeft: "4ch", textIndent: "-4ch" }}>
          {l.map((part, j) => (typeof part === "string" ? <React.Fragment key={j}>{part}</React.Fragment> : <Mark key={j} at={markAt}>{part.mark}</Mark>))}
        </span>
      ))}
    </pre>
  );
};

/** A plain table like the site's USC table: hairline rows, right-aligned numbers. */
export const Table: React.FC<{ head?: string[]; rows: { cells: React.ReactNode[]; strong?: boolean; at: number }[]; width?: number }> = ({ head, rows, width }) => {
  const s = useSizes();
  const cell = (i: number, strong?: boolean): React.CSSProperties => ({
    padding: 0,
    height: s.v ? 84 : 88,
    textAlign: i === 0 ? "left" : "right",
    borderBottom: `1px solid ${colors.line}`,
    fontWeight: strong ? 600 : 400,
    color: strong ? colors.ink : colors.text,
  });
  const t = useT();
  return (
    <table style={{ borderCollapse: "collapse", fontVariantNumeric: "tabular-nums", width: width ?? (s.v ? "100%" : 1000), fontSize: s.body }}>
      {head ? (
        <thead style={{ opacity: prog(t, rows[0].at, rows[0].at + 16) }}>
          <tr>
            {head.map((h, i) => (
              <th key={i} style={{ ...cell(i, true) }}>
                {h}
              </th>
            ))}
          </tr>
        </thead>
      ) : null}
      <tbody>
        {rows.map((r, ri) => {
          const p = prog(t, r.at, r.at + 16);
          return (
            <tr key={ri} style={{ opacity: p }}>
              {r.cells.map((c, i) => (
                <td key={i} style={cell(i, r.strong)}>
                  {c}
                </td>
              ))}
            </tr>
          );
        })}
      </tbody>
    </table>
  );
};

/** Scene entrance: a plain cross-fade over the outgoing scene. */
/** Scene change: the outgoing scene fades out, then the next fades in, so text never overlaps. */
export const Enter: React.FC<{ len: number; dur: number; first: boolean; last: boolean; children: React.ReactNode }> = ({ len, dur, first, last, children }) => {
  const frame = useCurrentFrame();
  const clamp = { extrapolateLeft: "clamp", extrapolateRight: "clamp" } as const;
  const fadeIn = first ? 1 : interpolate(frame, [len / 2, len], [0, 1], { ...clamp, easing: easeOut });
  const fadeOut = last ? 1 : interpolate(frame, [dur - len, dur - len / 2], [1, 0], clamp);
  return <AbsoluteFill style={{ opacity: Math.min(fadeIn, fadeOut) }}>{children}</AbsoluteFill>;
};
