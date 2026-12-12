import { continueRender, delayRender, staticFile } from "remotion";

// The site's own fonts and light-theme colours (tools/report.html).
const faces: [string, string, string][] = [
  ["Newsreader", "fonts/newsreader-latin-wght-normal.woff2", "200 800"],
  ["DM Sans", "fonts/dm-sans-latin-wght-normal.woff2", "100 900"],
];

if (typeof document !== "undefined") {
  const handle = delayRender("Site fonts");
  Promise.all(
    faces.map(([family, file, weight]) =>
      new FontFace(family, `url(${staticFile(file)})`, { weight }).load().then((f) => {
        (document.fonts as unknown as { add: (f: FontFace) => void }).add(f);
      }),
    ),
  )
    .then(() => continueRender(handle))
    .catch(() => continueRender(handle));
}

export const fonts = {
  serif: "Newsreader, Georgia, serif",
  sans: '"DM Sans", system-ui, sans-serif',
  mono: 'ui-monospace, "SF Mono", Menlo, monospace',
};

export const colors = {
  bg: "#fbfaf6",
  ink: "#17201c",
  text: "#2e3833",
  muted: "#5b6660",
  line: "#dcdfd8",
  accent: "#0d6648",
  code: "#f0efe8",
  mark: "rgba(13, 102, 72, 0.18)",
};
