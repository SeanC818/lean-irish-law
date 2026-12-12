# Launch video

A muted, captioned launch film for lean-irish-law, built with [Remotion](https://www.remotion.dev) 4.

| Composition | Size | Length | Output |
| --- | --- | --- | --- |
| `Demo` | 1920×1080, 30 fps | about 86 s | `out/demo.mp4` |
| `DemoVertical` | 1080×1920, 30 fps | about 42 s | `out/demo-vertical.mp4` |

There is no voiceover or music. Everything is carried by on-screen type, so it works as an autoplay video.

## Preview

```bash
cd video
npm install
npm run studio        # same as: npx remotion studio
```

## Render

```bash
cd video
npm run render                 # both cuts into out/
npm run render:landscape       # out/demo.mp4 only
npm run render:vertical        # out/demo-vertical.mp4 only
```

Remotion 4 bundles its own ffmpeg, so no system ffmpeg is needed. The first render downloads
Chrome Headless Shell.

The web copy and poster in `../results/media/` are made from the landscape render:

```bash
npx remotion ffmpeg -y -i out/demo.mp4 -c:v libx264 -preset slow -crf 21 \
  -pix_fmt yuv420p -movflags +faststart -an ../results/media/demo.mp4
npx remotion still Demo ../results/media/demo-poster.jpg --frame=262 --image-format=jpeg --jpeg-quality=90
```

A single frame for checking layout:

```bash
npx remotion still Demo still.png --frame=1100
```

## Where the numbers come from

`npm run studio` and `npm run render` first run `scripts/sync-data.mjs`. It reads
`../results/summary.json` and the article registry in `../IeLaw/Constitution/Registry.lean`,
checks that they agree, and writes `src/data.generated.json`. The USC and PRSI examples are in
`src/data.ts`, each next to the Lean theorem that proves it (`IeLaw/Tax/IncomeTax2026.lean`).
Do not type figures into the scenes.

## Layout

- `src/Root.tsx`: the two compositions and their scene lists. A scene's `dur` below its `base`
  plays it faster in that cut.
- `src/Timeline.tsx`: sequences the scenes with an upward wipe between them.
- `src/scenes/`: one file per act (hook, statute, premise, scale, findings, close).
- `src/components.tsx`: text reveals, counters, the typewriter and the frame.
- `src/theme.ts`: colours and fonts. Fraunces, Inter and JetBrains Mono come from Google Fonts
  through `@remotion/google-fonts`. `public/fonts/` holds a small OFL subset of JetBrains Mono for
  the `≥` and `¬` that the Lean code uses.

No harps, shamrocks, State branding, logos, stock footage or third-party audio. The closing card
says "Independent project. Not a government website."
