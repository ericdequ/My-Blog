const { test } = require('node:test')
const assert = require('node:assert/strict')
const fs = require('node:fs')
const path = require('node:path')
const crypto = require('node:crypto')
const { localImageSource, HERO_SIZES, CARD_SIZES, ARTICLE_SIZES } = require('../lib/image-policy')
const records = require('../docs/image-conversions.json')

test('own-domain artwork loads from the preview/deployment, external sources stay external', () => {
  const site = 'https://www.example.com'
  assert.equal(localImageSource('https://example.com/a.webp?v=2#art', site), '/a.webp?v=2#art')
  assert.equal(localImageSource('/a.webp', site), '/a.webp')
  assert.equal(
    localImageSource('https://external.example/a.webp', site),
    'https://external.example/a.webp'
  )
  const imported = { src: '/_next/static/media/a.webp', width: 10, height: 10 }
  assert.equal(localImageSource(imported, site), imported)
})

test('responsive sizes include container caps instead of always using viewport width', () => {
  assert.match(HERO_SIZES, /1024px/)
  assert.match(CARD_SIZES, /352px/)
  assert.match(ARTICLE_SIZES, /768px/)
})

test('every migrated asset is an intact WebP and every source is still available', () => {
  assert.ok(records.length)
  for (const record of records) {
    const target = fs.readFileSync(path.join(__dirname, '../public', record.target))
    assert.equal(target.subarray(0, 4).toString(), 'RIFF', record.target)
    assert.equal(target.subarray(8, 12).toString(), 'WEBP', record.target)
    assert.equal(crypto.createHash('sha256').update(target).digest('hex'), record.sha256)
    assert.ok(fs.existsSync(path.join(__dirname, '../public', record.source)))
    assert.ok(record.width > 0 && record.height > 0 && record.frames > 0)
  }
})

test('ready-made WebP copies are cached for 31 days', async () => {
  const { FOLDER } = require('../lib/web-images')
  const rules = await require('../next.config').headers()
  const copies = rules.find((rule) => rule.source === `/${FOLDER}/:path*`)
  assert.deepEqual(copies.headers, [{ key: 'Cache-Control', value: 'public, max-age=2678400' }])
})

test('Markdown transformation preserves text, links and multiple images', () => {
  const esbuild = require('esbuild')
  const Module = require('node:module')
  const result = esbuild.buildSync({
    entryPoints: [path.join(__dirname, '../lib/remark-img-to-jsx.js')],
    bundle: true,
    platform: 'node',
    format: 'cjs',
    write: false,
  })
  const mod = new Module('image-plugin-test', module)
  mod._compile(result.outputFiles[0].text, __filename)
  const image = () => ({ type: 'image', url: records[0].target, alt: 'Artwork' })
  const text = { type: 'text', value: 'Keep this caption' }
  const linked = { type: 'link', url: '/blog', children: [image()] }
  const remote = { type: 'image', url: 'https://external.example/image.webp', alt: 'Remote' }
  const tree = {
    type: 'root',
    children: [{ type: 'paragraph', children: [text, image(), linked, remote] }],
  }
  mod.exports.default()(tree)
  assert.equal(tree.children[0].children[0], text)
  assert.equal(tree.children[0].children.length, 4)
  assert.equal(linked.children[0].name, 'Image')
  assert.equal(
    tree.children[0].children[1].attributes.find((a) => a.name === 'sizes').value,
    ARTICLE_SIZES
  )
  assert.equal(remote.type, 'image')
  assert.equal(remote.data.hProperties.loading, 'lazy')
})

test('every owned raster source has a WebP counterpart', () => {
  const sources = new Set(records.map((record) => record.source))
  const root = path.join(__dirname, '../public')
  const walk = (dir) =>
    fs.readdirSync(dir, { withFileTypes: true }).flatMap((entry) => {
      const file = path.join(dir, entry.name)
      if (file === path.join(root, 'img')) return []
      return entry.isDirectory() ? walk(file) : [file]
    })
  for (const file of walk(root)) {
    if (/\.(png|jpe?g|gif|bmp|tiff?)$/i.test(file)) {
      assert.ok(sources.has('/' + path.relative(root, file).split(path.sep).join('/')), file)
    }
  }
})
