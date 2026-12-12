import React from "react";
import { Composition } from "remotion";
import "./theme";
import { Timeline, totalFrames, type SceneSpec } from "./Timeline";
import { Hook } from "./scenes/Hook";
import { Why } from "./scenes/Why";
import { Align, Question } from "./scenes/Premise";
import { Constitution, Corpus, References } from "./scenes/Scale";
import { Prsi, Repealed, Typo } from "./scenes/Findings";
import { Cta, Honesty } from "./scenes/Close";

// Landscape launch film, about 85 seconds.
export const landscape: SceneSpec[] = [
  { id: "hook", label: "The €1 rise", base: 300, C: Hook },
  { id: "why", label: "The statute", base: 270, C: Why },
  { id: "question", label: "The idea", base: 165, C: Question },
  { id: "align", label: "Art. 12.4.1°", base: 450, C: Align },
  { id: "corpus", label: "Revised Acts", base: 180, C: Corpus },
  { id: "constitution", label: "Constitution", base: 190, C: Constitution },
  { id: "references", label: "Cross-references", base: 180, C: References },
  { id: "prsi", label: "Finding 1", base: 190, C: Prsi },
  { id: "typo", label: "Finding 2", base: 200, C: Typo },
  { id: "repealed", label: "Finding 3", base: 200, C: Repealed },
  { id: "honesty", label: "Caveat", base: 190, C: Honesty },
  { id: "cta", label: "", base: 270, C: Cta },
];

// Vertical cut, about 40 seconds. Scenes with `dur` below `base` play faster.
export const vertical: SceneSpec[] = [
  { id: "hook", label: "The €1 rise", base: 300, dur: 270, C: Hook },
  { id: "question", label: "The idea", base: 165, dur: 120, C: Question },
  { id: "align", label: "Art. 12.4.1°", base: 450, dur: 360, C: Align },
  { id: "constitution", label: "Constitution", base: 190, dur: 150, C: Constitution },
  { id: "references", label: "Cross-references", base: 180, dur: 140, C: References },
  { id: "honesty", label: "Caveat", base: 190, dur: 150, C: Honesty },
  { id: "cta", label: "", base: 270, dur: 180, C: Cta },
];

const Landscape: React.FC = () => <Timeline scenes={landscape} />;
const Vertical: React.FC = () => <Timeline scenes={vertical} />;

export const RemotionRoot: React.FC = () => (
  <>
    <Composition id="Demo" component={Landscape} durationInFrames={totalFrames(landscape)} fps={30} width={1920} height={1080} />
    <Composition id="DemoVertical" component={Vertical} durationInFrames={totalFrames(vertical)} fps={30} width={1080} height={1920} />
  </>
);
