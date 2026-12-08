import assert from 'node:assert/strict'
import fs from 'node:fs'
import test from 'node:test'
import leanProofs from '../data/leanProofs.mjs'
import { extractDeclaration, tokenizeLean } from '../lib/lean.mjs'

test('every listed theorem exists in its Lean file, with no sorry', () => {
  for (const [id, entry] of Object.entries(leanProofs)) {
    const path = `public/proofs/${entry.file}`
    assert.ok(fs.existsSync(path), `${id}: missing ${path}`)
    const source = fs.readFileSync(path, 'utf8')
    assert.doesNotMatch(source, /\bsorry\b|\badmit\b/, `${id}: ${entry.file} uses sorry or admit`)
    assert.ok(entry.claims.length > 0, `${id}: no claims`)
    for (const { theorem, claim } of entry.claims) {
      assert.ok(claim?.trim(), `${id}.${theorem}: empty claim`)
      assert.ok(extractDeclaration(source, theorem), `${id}: ${theorem} not in ${entry.file}`)
    }
  }
})

test('every proof post embeds its popout', () => {
  const embeds = {
    reversemicrowave: 'reverse-microwave',
    RicBrowser: 'ric-browser',
    'ric-net-localized-internet': 'ric-net',
    'ric-os-browser-monetization': 'ric-monetization',
    'ric-os-user-owned-ai-relationship': 'ric-os',
  }
  for (const [slug, id] of Object.entries(embeds)) {
    const post = fs.readFileSync(`data/blog/inventions/${slug}.md`, 'utf8')
    assert.match(post, new RegExp(`<LeanProof id="${id}" />`), `${slug} must embed ${id}`)
  }
})

test('extraction keeps doc and line comments and stops at the blank line', () => {
  const src = [
    'def a := 1',
    '',
    '-- note',
    '/-- Doc. -/',
    'theorem foo_bar (n : Nat) : n = n := by',
    '  rfl',
    '',
    'theorem foo : True := trivial',
  ].join('\n')
  assert.equal(
    extractDeclaration(src, 'foo_bar'),
    '-- note\n/-- Doc. -/\ntheorem foo_bar (n : Nat) : n = n := by\n  rfl'
  )
  assert.equal(extractDeclaration(src, 'foo'), 'theorem foo : True := trivial')
  assert.equal(extractDeclaration(src, 'fo'), null)
  assert.equal(extractDeclaration(null, 'foo'), null)
})

test('tokenizer is lossless and classifies Lean syntax', () => {
  const src = '/-- d -/\ntheorem t (n : Nat) : n ≤ n + 1 := by omega -- done\n#print axioms t'
  const tokens = tokenizeLean(src)
  assert.equal(tokens.map((t) => t.text).join(''), src)
  const kindOf = (text) => tokens.find((t) => t.text === text)?.kind
  assert.equal(kindOf('/-- d -/'), 'comment')
  assert.equal(kindOf('theorem'), 'keyword')
  assert.equal(kindOf('Nat'), 'type')
  assert.equal(kindOf('≤'), 'symbol')
  assert.equal(kindOf('1'), 'number')
  assert.equal(kindOf('omega'), 'tactic')
  assert.equal(kindOf('-- done'), 'comment')
  assert.equal(kindOf('#print'), 'command')
  assert.deepEqual(tokenizeLean(''), [])
})
