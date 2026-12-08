// Pure helpers for showing Lean 4 source. No React, so they run in node tests.

const escapeRegExp = (s) => s.replace(/[.*+?^${}()|[\]\\]/g, '\\$&')

/**
 * Return one top-level declaration (with its doc comment and any line comments
 * directly above it) from a Lean file, or null if the name is not declared.
 * A declaration ends at the first blank line, which is how these files are laid out.
 */
export function extractDeclaration(source, name) {
  if (typeof source !== 'string' || !name) return null
  const lines = source.replace(/\r\n?/g, '\n').split('\n')
  const head = new RegExp(
    `^(?:@\\[[^\\]]*\\]\\s*)?(?:private |protected |noncomputable )*(?:theorem|lemma|def|abbrev|structure|inductive|instance|example) ${escapeRegExp(
      name
    )}(?=[\\s:({[]|$)`
  )
  const start = lines.findIndex((line) => head.test(line))
  if (start === -1) return null

  let from = start
  if (from > 0 && lines[from - 1].trimEnd().endsWith('-/')) {
    let i = from - 1
    while (i >= 0 && !lines[i].trimStart().startsWith('/-')) i--
    if (i >= 0) from = i
  }
  while (from > 0 && lines[from - 1].trimStart().startsWith('--')) from--

  let to = start + 1
  while (to < lines.length && lines[to].trim() !== '') to++
  return lines.slice(from, to).join('\n')
}

const KEYWORDS =
  'theorem|lemma|def|abbrev|structure|inductive|namespace|end|where|deriving|import|by|fun|match|with|if|then|else|have|show|let|in|at|instance|example|open|variable|private|protected'
const TACTICS =
  'intro|intros|exact|simp|simp_all|simpa|omega|decide|rfl|rw|cases|induction|obtain|rcases|unfold|by_cases|refine|apply|constructor|split|using|only|next|nofun|calc|norm_num|linarith|ring|trivial|contradiction|assumption|subst|ext|funext|generalizing'

const TOKEN = new RegExp(
  [
    '(\\/-[\\s\\S]*?(?:-\\/|$))', // 1 block or doc comment
    '(--[^\\n]*)', // 2 line comment
    '("(?:\\\\.|[^"\\\\])*")', // 3 string
    `(#[a-z_]+)`, // 4 command
    `\\b(${KEYWORDS})\\b`, // 5 keyword
    `\\b(${TACTICS})\\b`, // 6 tactic
    "\\b([A-Z][A-Za-z0-9_']*)", // 7 type or namespace
    '\\b(\\d+)\\b', // 8 number
    '([∀∃→↔∧∨¬≤≥≠∈∉⟨⟩·λ←⊆∘▸⊢])', // 9 symbol
  ].join('|'),
  'g'
)
const KINDS = [
  null,
  'comment',
  'comment',
  'string',
  'command',
  'keyword',
  'tactic',
  'type',
  'number',
  'symbol',
]

/** Split Lean source into `{ kind, text }` tokens; `kind` is null for plain text. */
export function tokenizeLean(source) {
  const text = String(source ?? '')
  const out = []
  let last = 0
  for (const m of text.matchAll(TOKEN)) {
    if (m.index > last) out.push({ kind: null, text: text.slice(last, m.index) })
    const group = m.findIndex((g, i) => i > 0 && g !== undefined)
    out.push({ kind: KINDS[group], text: m[0] })
    last = m.index + m[0].length
  }
  if (last < text.length) out.push({ kind: null, text: text.slice(last) })
  return out
}
