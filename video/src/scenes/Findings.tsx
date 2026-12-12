import React from "react";
import { spring, useVideoConfig } from "remotion";
import { Counter, Fade, Kicker, Line, Stage, mix, prog, useT, useVertical } from "../components";
import { brief, euro, int, summary } from "../data";
import { colors, fonts } from "../theme";

const muted = "rgba(244,239,228,0.66)";

const Layout: React.FC<{
  n: number;
  topic: string;
  title: React.ReactNode[];
  body: React.ReactNode;
  visual: React.ReactNode;
  note: React.ReactNode;
}> = ({ n, topic, title, body, visual, note }) => {
  const vertical = useVertical();
  const head = (
    <>
      <Fade at={0}>
        <Kicker tone="green">
          Finding {n} of 3 · {topic}
        </Kicker>
      </Fade>
      <div style={{ fontFamily: fonts.serif, fontSize: vertical ? 84 : 84, lineHeight: 1.04, letterSpacing: "-0.02em", marginTop: 30 }}>
        {title.map((l, i) => (
          <Line key={i} at={6 + i * 10}>
            {l}
          </Line>
        ))}
      </div>
      <Fade at={34} style={{ fontSize: vertical ? 32 : 30, lineHeight: 1.45, marginTop: 30, color: "rgba(244,239,228,0.86)", maxWidth: 680 }}>
        {body}
      </Fade>
    </>
  );
  const foot = (
    <Fade at={96} style={{ fontSize: vertical ? 24 : 22, lineHeight: 1.5, color: muted, borderTop: `1px solid ${colors.ruleOnGreen}`, paddingTop: 20 }}>
      {note}
    </Fade>
  );
  if (vertical) {
    return (
      <Stage tone="green">
        <div style={{ position: "absolute", left: 88, right: 88, top: 190 }}>{head}</div>
        <div style={{ position: "absolute", left: 88, right: 88, top: 900 }}>{visual}</div>
        <div style={{ position: "absolute", left: 88, right: 88, bottom: 150 }}>{foot}</div>
      </Stage>
    );
  }
  return (
    <Stage tone="green">
      <div style={{ position: "absolute", left: 140, top: 170, width: 720 }}>{head}</div>
      <div style={{ position: "absolute", left: 980, right: 140, top: 170, height: 640, display: "flex", flexDirection: "column", justifyContent: "center" }}>{visual}</div>
      <div style={{ position: "absolute", left: 140, right: 140, bottom: 110 }}>{foot}</div>
    </Stage>
  );
};

const Week: React.FC<{ pay: number; label: string; value: string; at: number; loss?: boolean }> = ({ pay, label, value, at, loss }) => {
  const t = useT();
  const p = prog(t, at, at + 24);
  return (
    <div
      style={{
        display: "flex",
        justifyContent: "space-between",
        alignItems: "center",
        padding: "28px 34px",
        borderRadius: 16,
        background: loss ? "rgba(242,178,76,0.12)" : "rgba(244,239,228,0.06)",
        border: `1px solid ${loss ? colors.gold : colors.ruleOnGreen}`,
        opacity: p,
        transform: `translateX(${(1 - p) * 40}px)`,
      }}
    >
      <div>
        <div style={{ fontFamily: fonts.mono, fontSize: 44, fontWeight: 500 }}>{euro(pay)}</div>
        <div style={{ fontSize: 20, color: muted, marginTop: 6, letterSpacing: "0.08em", textTransform: "uppercase" }}>a week</div>
      </div>
      <div style={{ textAlign: "right" }}>
        <div style={{ fontFamily: fonts.mono, fontSize: 44, fontWeight: 700, color: loss ? colors.gold : colors.paper }}>{value}</div>
        <div style={{ fontSize: 20, color: muted, marginTop: 6, letterSpacing: "0.08em", textTransform: "uppercase" }}>{label}</div>
      </div>
    </div>
  );
};

export const Prsi: React.FC = () => {
  const { prsi } = brief;
  const t = useT();
  return (
    <Layout
      n={1}
      topic="PRSI"
      title={["One cent over", "€352 a week."]}
      body={
        <>
          From October 2026, that cent leaves a Class A employee <b style={{ color: colors.gold }}>{euro(prsi.weeklyLoss)}</b> a week worse off.
        </>
      }
      visual={
        <div style={{ display: "flex", flexDirection: "column", gap: 22 }}>
          <Week pay={prsi.before} label="PRSI" value={euro(0)} at={40} />
          <Week pay={prsi.after} label="take-home pay" value={`−${euro(prsi.weeklyLoss)}`} at={58} loss />
          <div style={{ display: "flex", alignItems: "baseline", gap: 20, marginTop: 18, opacity: prog(t, 80, 100) }}>
            <span style={{ fontFamily: fonts.serif, fontSize: 76, color: colors.gold, letterSpacing: "-0.02em" }}>{euro(prsi.annualLoss)}</span>
            <span style={{ fontSize: 26, color: muted }}>over 52 weeks</span>
          </div>
        </div>
      }
      note={
        <>
          Class A rate {prsi.ratePct} from October 2026. The model matches the Department of Social Protection’s own €377 worked example ({euro(prsi.deptExampleCharge)}).
        </>
      }
    />
  );
};

export const Typo: React.FC = () => {
  const t = useT();
  const { fps } = useVideoConfig();
  const vertical = useVertical();
  const swap = prog(t, 70, 84);
  const ring = spring({ frame: t - 52, fps, config: { damping: 16 } });
  const arrow = prog(t, 34, 52);
  const cards = prog(t, 88, 110);
  const box: React.CSSProperties = {
    borderRadius: 16,
    padding: "24px 30px",
    border: `1px solid ${colors.ruleOnGreen}`,
    background: "rgba(244,239,228,0.06)",
  };
  const small: React.CSSProperties = { fontFamily: fonts.mono, fontSize: 18, letterSpacing: "0.12em", textTransform: "uppercase", color: muted };
  return (
    <Layout
      n={2}
      topic="Consumer Credit Act 1995"
      title={["Section 61", "or section 6I?"]}
      body={<>A rule about annual reports points to a section about coins. A possible typo.</>}
      visual={
        <div style={{ display: "flex", flexDirection: "column", gap: 0 }}>
          <div style={{ ...box, opacity: prog(t, 24, 40) }}>
            <div style={small}>Consumer Credit Act 1995</div>
            <div style={{ fontFamily: fonts.serif, fontSize: 40, marginTop: 8 }}>section 8J(2)</div>
          </div>
          <div style={{ display: "flex", alignItems: "center", gap: 16, height: 76, paddingLeft: 42 }}>
            <div style={{ width: 2, height: 76 * arrow, background: colors.gold, alignSelf: "flex-start" }} />
            <span style={{ ...small, color: colors.gold, opacity: arrow }}>cites</span>
          </div>
          <div style={{ ...box, borderColor: colors.gold, opacity: prog(t, 44, 56) }}>
            <div style={small}>Central Bank Act 1942</div>
            <div style={{ fontFamily: fonts.serif, fontSize: 40, marginTop: 8, display: "flex", alignItems: "baseline" }}>
              section&nbsp;
              <span style={{ fontFamily: fonts.mono, fontSize: 44, fontWeight: 700 }}>6</span>
              <span style={{ position: "relative", display: "inline-block", width: "0.72em", textAlign: "center", fontFamily: fonts.mono, fontSize: 44, fontWeight: 700 }}>
                <span style={{ position: "absolute", inset: "-0.1em -0.05em", border: `3px solid ${colors.gold}`, borderRadius: 10, transform: `scale(${mix(ring, 1.6, 1)})`, opacity: ring }} />
                1
              </span>
              <span style={{ marginLeft: 28, fontFamily: fonts.mono, fontSize: 30, color: colors.gold, opacity: swap, transform: `translateX(${(1 - swap) * -16}px)`, display: "inline-block" }}>
                or 6I?
              </span>
            </div>
          </div>
          <div style={{ display: "grid", gridTemplateColumns: "1fr 1fr", gap: 18, marginTop: 22, opacity: cards, transform: `translateY(${(1 - cards) * 20}px)` }}>
            <div style={{ ...box, padding: "20px 24px" }}>
              <div style={{ fontFamily: fonts.mono, fontSize: 30, fontWeight: 700 }}>s.61</div>
              <div style={{ fontSize: vertical ? 24 : 22, marginTop: 8, color: "rgba(244,239,228,0.86)" }}>Coins. Repealed 1951.</div>
              <div style={{ ...small, fontSize: 15, marginTop: 10 }}>what it cites</div>
            </div>
            <div style={{ ...box, padding: "20px 24px", borderColor: colors.gold }}>
              <div style={{ fontFamily: fonts.mono, fontSize: 30, fontWeight: 700, color: colors.gold }}>s.6I</div>
              <div style={{ fontSize: vertical ? 24 : 22, marginTop: 8, color: "rgba(244,239,228,0.86)" }}>Reports. Repealed 2010.</div>
              <div style={{ ...small, fontSize: 15, marginTop: 10, color: colors.gold }}>possibly meant</div>
            </div>
          </div>
        </div>
      }
      note={<>A possible typo and a lead to check, not a confirmed error. Found by checking a cross-reference against the status of its target.</>}
    />
  );
};

export const Repealed: React.FC = () => {
  const t = useT();
  const vertical = useVertical();
  const within = summary.revised_flagged_repealed_refs_both_endpoints;
  const across = summary.cross_act_flagged_repealed_edges_both_endpoints;
  const total = summary.flagged_two_endpoint_repealed_candidates;
  const bar = prog(t, 50, 80);
  const W = vertical ? 904 : 800;
  return (
    <Layout
      n={3}
      topic="Repealed references"
      title={[
        <>
          <span style={{ color: colors.gold, fontStyle: "italic" }}>
            <Counter to={total} at={8} len={50} format={int} />
          </span>{" "}
          references
        </>,
        "to repealed law.",
      ]}
      body={<>Sections still in force that cite sections which have been repealed.</>}
      visual={
        <div>
          <div style={{ display: "flex", width: W, height: 74, borderRadius: 12, overflow: "hidden" }}>
            <div style={{ width: (W * within) / total * bar, background: colors.paper, transition: "none" }} />
            <div style={{ width: (W * across) / total * prog(t, 70, 90), background: colors.gold }} />
          </div>
          <div style={{ display: "flex", justifyContent: "space-between", marginTop: 22, width: W }}>
            <div style={{ opacity: prog(t, 60, 76) }}>
              <div style={{ fontFamily: fonts.mono, fontSize: 48, fontWeight: 700 }}>{int(within)}</div>
              <div style={{ fontSize: 22, color: muted, marginTop: 4 }}>within the same Act</div>
            </div>
            <div style={{ textAlign: "right", opacity: prog(t, 80, 96) }}>
              <div style={{ fontFamily: fonts.mono, fontSize: 48, fontWeight: 700, color: colors.gold }}>{int(across)}</div>
              <div style={{ fontSize: 22, color: muted, marginTop: 4 }}>across Acts</div>
            </div>
          </div>
          <div
            style={{
              marginTop: 46,
              paddingTop: 26,
              borderTop: `1px solid ${colors.ruleOnGreen}`,
              fontSize: 28,
              lineHeight: 1.45,
              opacity: prog(t, 104, 124),
              color: "rgba(244,239,228,0.86)",
            }}
          >
            With {summary.flagged_wording} possible wording slips, that’s{" "}
            <span style={{ fontFamily: fonts.mono, fontWeight: 700, color: colors.gold }}>{int(summary.flagged_candidates_total)}</span> leads to check.
          </div>
        </div>
      }
      note={
        <>
          Candidates, not confirmed errors. Some repealed references still have legal effect under the Interpretation Act 2005, ss.26–27, or transitional savings.
        </>
      }
    />
  );
};

