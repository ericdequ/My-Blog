// Match these to SectionContainer and the final mobile viewport containment rules.
const HERO_SIZES =
  '(max-width: 640px) min(358px, calc(100vw - 64px)), (min-width: 1280px) 1024px, (min-width: 1152px) 1056px, calc(100vw - 96px)'
const CARD_SIZES =
  '(max-width: 640px) min(358px, calc(100vw - 32px)), (min-width: 1152px) 352px, (min-width: 768px) 33vw, 100vw'
const ARTICLE_SIZES =
  '(min-width: 1280px) 768px, (min-width: 640px) calc(100vw - 96px), calc(100vw - 64px)'

function localImageSource(src, siteUrl) {
  if (typeof src !== 'string' || !src.startsWith('https://')) return src
  try {
    const image = new URL(src)
    const site = new URL(siteUrl)
    if (image.hostname.replace(/^www\./, '') !== site.hostname.replace(/^www\./, '')) return src
    return `${image.pathname}${image.search}${image.hash}`
  } catch {
    return src
  }
}

module.exports = { HERO_SIZES, CARD_SIZES, ARTICLE_SIZES, localImageSource }
