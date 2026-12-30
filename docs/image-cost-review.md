# Image cost and presentation review

## Decision: ready-made copies (30 December 2026)

The 31-day optimizer cache from early December was not enough: the optimizer was still the
largest usage charge on the Vercel account at the end of the month. This replaces it, as the
January 7 follow-up in the first version of this note planned.

- `scripts/web-images.js` runs before every build and makes WebP copies of each picture in
  `public`, 256, 640 and 960 pixels wide, in `public/img` (not committed). Copies are kept in
  `.next/cache`, so later builds only spend time on new or changed pictures.
- `lib/web-image-loader.js` is the Next Image loader. It points heroes, cards, logos and
  avatars at those files, so `/_next/image` is never requested and responsive sizes still work.
- Markdown images keep using the original full-resolution files, as before.
- Browsers keep a copy for 31 days. When replacing a picture, use a new filename.

To check the effect, compare equal traffic windows of image transformations, cache writes and
cache reads for this project. Do not claim a saving before that.

Baseline: December 1–7, 2026, $0.7746 accrued image transformations + cache writes +
cache reads for this project, before team credits. This is not an invoice or a projected
monthly amount. Exact expected savings are unknown. Initial new cache keys can temporarily
increase transformations. Do not buy Observability Plus just to measure savings; use the
existing project-grouped billing usage, traffic totals, and browser checks.

## Asset policy

- Every PNG/JPEG/GIF/BMP/TIFF in `public` has a WebP counterpart recorded in
  `image-conversions.json`; existing WebP files are not recompressed or overwritten.
- Lossless conversion is used unless it increases file size. Larger outputs use quality-75–90 WebP (maximum per-channel RMS error below 6/255), preserving dimensions and alpha exactly.
  Animated GIF conversion preserves frame count, total duration, loop count, and transparency. Encoding and measured error are recorded per asset.
- Originals remain available for previously published URLs, cached feeds, and cross-site
  consumers. Application/content references now use the new WebP counterparts. Browser
  favicon ICOs and vector SVGs remain in their appropriate original formats.
- Third-party remote images are not downloaded, renamed speculatively, or converted; only
  locally owned source assets are in this migration. Existing external links remain valid.
- Prefer WebP for new raster artwork. Keep SVG for vector logos/icons and ICO browser fallbacks.
- When replacing any image, use a new filename to avoid serving stale artwork for up to 31
  days. Static imports already have content hashes.
- Native Markdown images use original WebP bytes, not a new runtime optimization pipeline.

## Before merge

Run `node --test scripts/image-policy.test.cjs scripts/web-images.test.cjs`, content validation, lint and a full build.
Review preview home/article/project pages on desktop and mobile. Record any unavailable
preview or pre-existing check failures in the PR rather than claiming verified performance.
