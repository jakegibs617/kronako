# Kronako Design Foundation

## Direction

The redesign should feel like a compact gallery archive: neutral surfaces, warm but restrained accents, generous image space, and typography that supports the work without becoming decorative.

## Typography

- Primary UI/body: system sans stack via `--font-sans`.
- Editorial headings: Georgia stack via `--font-serif`.
- Body text starts at `16px`, with fixed responsive breakpoints rather than viewport-scaled body copy.
- Letter spacing remains `0` for headings and normal prose. Small uppercase UI labels use positive tracking only.

## Color Palette

- Ink: `#181613`
- Muted text: `#68625b`
- Paper: `#f7f4ee`
- Surface: `#fffdfa`
- Line: `#ddd6cc`
- Warm accent: `#8f3f2d`
- Cool focus/accent: `#315c67`

## Spacing And Layout

- Spacing tokens run from `--space-1` through `--space-8`.
- Main content width is capped at `1180px`.
- Narrow reading/detail content is capped at `760px`.
- Cards use an 8px maximum radius.
- Artwork cards use a stable `4 / 5` image ratio by default.

## Responsive Baseline

- Archive grids collapse from responsive multi-column layouts to one column below `760px`.
- Bottom navigation scrolls horizontally on small screens to avoid text overlap.
- Artwork detail images use `object-fit: contain` with a viewport-height cap.

## Reusable Styles

- `.button` and existing `.w3-button` now share the same baseline button treatment.
- Links and controls have visible focus states.
- `.grid`, `.card`, `.featured-image`, `.content`, `.specs`, and `.pagination` are ready for the rebuilt templates.
