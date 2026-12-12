import React from "react";
import { AbsoluteFill, Sequence } from "remotion";
import { SceneProvider, Wipe } from "./components";

export type SceneSpec = {
  id: string;
  label: string;
  /** Duration the scene was designed at, in frames. */
  base: number;
  /** Duration in this cut. Shorter durations play the scene faster. */
  dur?: number;
  C: React.FC;
};

export const OVERLAP = 18;

export const totalFrames = (scenes: SceneSpec[]) =>
  scenes.reduce((n, s) => n + (s.dur ?? s.base), 0) - OVERLAP * (scenes.length - 1);

export const Timeline: React.FC<{ scenes: SceneSpec[] }> = ({ scenes }) => {
  let from = 0;
  return (
    <AbsoluteFill style={{ background: "#000" }}>
      {scenes.map((s, i) => {
        const dur = s.dur ?? s.base;
        const start = from;
        from += dur - OVERLAP;
        return (
          <Sequence key={s.id} from={start} durationInFrames={dur} name={s.id}>
            <SceneProvider value={{ speed: s.base / dur, dur, index: i + 1, total: scenes.length, label: s.label }}>
              <Wipe len={OVERLAP + 4} enabled={i > 0} exitAt={i < scenes.length - 1 ? dur - OVERLAP : undefined}>
                <s.C />
              </Wipe>
            </SceneProvider>
          </Sequence>
        );
      })}
    </AbsoluteFill>
  );
};
