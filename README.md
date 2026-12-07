# Portfolio

Pavel Krutsko's portfolio. Astro 7, plain CSS with tokens from Figma, images through `astro:assets`.
Design source: Figma file "Test", homepage frame **Home v3** (`231:15234`).

## Run

```bash
npm install
npm run dev      # http://localhost:4321
npm run build    # static output in dist/
```

## Structure

- `src/pages/index.astro` — homepage (Header → Hero → Selected work → What I do → About → Contact CTA → Footer)
- `src/pages/work/` — case studies (DISio, Artchain); shared case components in `src/components/case/`
- `src/components/` — one component per section
- `src/styles/global.css` — fonts and design tokens
- `src/site.ts` — name, contact links, CV file
- `showreel/` — original prototype of the hero showreel (the site uses `src/components/Showreel.astro`)
- `tools/video-fx/` — local tool for the portrait loop video
- `tools/cv/` — source of the CV: edit `cv.html`, run `tools/cv/build.sh` to print `public/…_CV.pdf` with headless Chrome
- `tools/og/` — link-preview cards: `tools/og/build.sh` screenshots `og.html` into `public/og/` (one per page, set with the `image` prop of `Base.astro`)
- `middleware.ts` — password gate for the NDA case (Vercel only); shows a short summary and how to ask for access

## Fonts

ABC Areal and ABC Areal Mono (Dinamo, Free Fonts License) are in `public/fonts/` as WOFF2.
Young Serif (the "clear." accent) is SIL OFL.

## Deploy

Vercel detects Astro automatically: import the repo, keep the default build (`npm run build`, output `dist`).
