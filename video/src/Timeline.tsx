import React from "react";
import { AbsoluteFill, Sequence } from "remotion";
import { Enter, SceneProvider } from "./components";
import { colors } from "./theme";

export type SceneSpec = {
  id: string;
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
    <AbsoluteFill style={{ background: colors.bg }}>
      {scenes.map((s, i) => {
        const dur = s.dur ?? s.base;
        const start = from;
        from += dur - OVERLAP;
        return (
          <Sequence key={s.id} from={start} durationInFrames={dur} name={s.id}>
            <SceneProvider value={{ speed: s.base / dur }}>
              <Enter len={OVERLAP} dur={dur} first={i === 0} last={i === scenes.length - 1}>
                <s.C />
              </Enter>
            </SceneProvider>
          </Sequence>
        );
      })}
    </AbsoluteFill>
  );
};
