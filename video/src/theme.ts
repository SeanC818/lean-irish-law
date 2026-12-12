import { continueRender, delayRender, staticFile } from "remotion";
import { loadFont as loadFraunces } from "@remotion/google-fonts/Fraunces";
import { loadFont as loadInter } from "@remotion/google-fonts/Inter";
import { loadFont as loadMono } from "@remotion/google-fonts/JetBrainsMono";

const fraunces = loadFraunces("normal", { weights: ["300", "400", "600"], subsets: ["latin", "latin-ext"] });
loadFraunces("italic", { weights: ["300", "400"], subsets: ["latin", "latin-ext"] });
const inter = loadInter("normal", { weights: ["400", "500", "600"], subsets: ["latin", "latin-ext"] });
const mono = loadMono("normal", { weights: ["400", "500", "700"], subsets: ["latin", "latin-ext"] });

// The Google Fonts latin subset has no ≥, so add a self-hosted OFL subset for the Lean symbols.
if (typeof document !== "undefined") {
  const handle = delayRender("Lean symbol font");
  const face = new FontFace("JetBrains Mono", `url(${staticFile("fonts/jetbrains-mono-symbols.woff2")})`, {
    weight: "100 800",
    unicodeRange: "U+AC, U+2192, U+2265, U+2713",
  });
  face
    .load()
    .then((f) => {
      (document.fonts as unknown as { add: (f: FontFace) => void }).add(f);
      continueRender(handle);
    })
    .catch(() => continueRender(handle));
}

export const fonts = {
  serif: fraunces.fontFamily,
  sans: inter.fontFamily,
  mono: mono.fontFamily,
};

export const colors = {
  green: "#0b3b2e",
  greenDeep: "#072a20",
  greenSoft: "#164d3d",
  gold: "#f2b24c",
  goldInk: "#a8701a", // gold darkened for text on paper (contrast)
  paper: "#f4efe4",
  paperBright: "#fbf8f1",
  ink: "#10241d",
  inkSoft: "#4b5a52",
  rule: "rgba(11, 59, 46, 0.16)",
  ruleOnGreen: "rgba(244, 239, 228, 0.18)",
  loss: "#b5432f",
};

export type Tone = "paper" | "green";

export const toneColors = (tone: Tone) =>
  tone === "paper"
    ? { bg: colors.paper, fg: colors.ink, soft: colors.inkSoft, accent: colors.green, gold: colors.goldInk, rule: colors.rule }
    : { bg: colors.green, fg: colors.paper, soft: "rgba(244,239,228,0.68)", accent: colors.gold, gold: colors.gold, rule: colors.ruleOnGreen };
