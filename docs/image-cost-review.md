# Image cost and presentation review

## Decision and follow-up: 2027-01-07

Keep Next Image for now, with a 31-day minimum optimization cache lifetime and
container-aware hero/card/article sizes. Preserve readable full-resolution artwork,
transparent pixels, and animation. Markdown images that were already native stay native;
load them lazily with asynchronous decoding rather than adding optimizer work.

**On January 7, 2027 (or after 30 full days live, if merged later), switch to native
`<img>` with pre-generated responsive WebP `srcSet` variants if image prices have not
dropped.** This is a tracked review note, not an automatically scheduled change or reminder.
Compare equivalent post-deployment windows and image cost per 1,000 requests as well as
total spend, so growing traffic does not hide an efficiency improvement. Include image
transformations, cache writes/reads, and data transfer. Preserve dimensions/aspect ratios,
lazy loading below the fold, and eager loading for the main hero when evaluating `<img>`.
Measure mobile LCP, transferred bytes, image sharpness, and layout shift before switching.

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
- The minimum TTL applies to optimized images; when replacing any image, use a new filename
  to avoid serving stale artwork for up to 31 days. Static imports already have content hashes.
- Native Markdown images use original WebP bytes, not a new runtime optimization pipeline.

## Before merge

Run `node --test scripts/image-policy.test.cjs`, content validation, lint and a full build.
Review preview home/article/project pages on desktop and mobile. Record any unavailable
preview or pre-existing check failures in the PR rather than claiming verified performance.
