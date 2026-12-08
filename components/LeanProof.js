import { useCallback, useEffect, useId, useMemo, useRef, useState } from 'react'
import { createPortal } from 'react-dom'
import siteMetadata from '@/data/siteMetadata'
import { extractDeclaration, tokenizeLean } from '@/lib/lean.mjs'

// The claims registry is a separate chunk, so posts don't ship every proof's
// metadata. It and the Lean source load once, on intent (hover/focus) or open.
let registryRequest = null
function loadEntry(id) {
  registryRequest ??= import('@/data/leanProofs.mjs').then((m) => m.default)
  registryRequest.catch(() => (registryRequest = null))
  return registryRequest.then((registry) => {
    const entry = registry[id]
    if (!entry) throw new Error(`LeanProof: unknown id "${id}"`)
    return entry
  })
}

const sourceCache = new Map()
function loadSource(file) {
  if (!sourceCache.has(file)) {
    const request = fetch(`/proofs/${encodeURIComponent(file)}`).then((res) => {
      if (!res.ok) throw new Error(`HTTP ${res.status}`)
      return res.text()
    })
    request.catch(() => sourceCache.delete(file)) // allow retry after a failure
    sourceCache.set(file, request)
  }
  return sourceCache.get(file)
}

const TOKEN_CLASS = {
  comment: 'text-slate-500 italic',
  string: 'text-amber-300',
  command: 'text-fuchsia-300',
  keyword: 'text-violet-300 font-semibold',
  tactic: 'text-sky-300',
  type: 'text-emerald-300',
  number: 'text-orange-300',
  symbol: 'text-pink-300',
}

function ProofIcon({ className }) {
  return (
    <svg viewBox="0 0 24 24" fill="none" aria-hidden="true" className={className}>
      <path
        d="M12 2.75 4.5 5.6v5.65c0 4.6 3.13 8.86 7.5 10 4.37-1.14 7.5-5.4 7.5-10V5.6L12 2.75Z"
        fill="currentColor"
        fillOpacity=".18"
        stroke="currentColor"
        strokeWidth="1.5"
        strokeLinejoin="round"
      />
      <path
        d="m8.75 12.25 2.25 2.25 4.25-4.75"
        stroke="currentColor"
        strokeWidth="2"
        strokeLinecap="round"
        strokeLinejoin="round"
      />
    </svg>
  )
}

function LeanCode({ code, numbered = false }) {
  const tokens = useMemo(() => tokenizeLean(code), [code])
  const lineCount = useMemo(() => code.split('\n').length, [code])
  return (
    <div className="flex overflow-hidden rounded-xl bg-slate-950 text-xs leading-6 sm:text-[13px] ring-1 ring-white/10">
      {numbered && (
        <pre
          aria-hidden="true"
          className="m-0 shrink-0 select-none bg-transparent px-3 py-3 text-right text-slate-600"
        >
          {Array.from({ length: lineCount }, (_, i) => i + 1).join('\n')}
        </pre>
      )}
      <pre className="m-0 min-w-0 flex-1 overflow-x-auto bg-transparent px-4 py-3 text-slate-200">
        <code className="font-mono">
          {tokens.map((t, i) =>
            t.kind ? (
              <span key={i} className={TOKEN_CLASS[t.kind]}>
                {t.text}
              </span>
            ) : (
              t.text
            )
          )}
        </code>
      </pre>
    </div>
  )
}

function CopyButton({ text, label = 'Copy' }) {
  const [copied, setCopied] = useState(false)
  useEffect(() => {
    if (!copied) return
    const t = setTimeout(() => setCopied(false), 1600)
    return () => clearTimeout(t)
  }, [copied])
  return (
    <button
      type="button"
      disabled={!text}
      onClick={() =>
        navigator.clipboard?.writeText(text).then(
          () => setCopied(true),
          () => {}
        )
      }
      className="rounded-lg px-2.5 py-1 text-xs font-medium text-slate-300 ring-1 ring-white/15 transition hover:bg-white/10 hover:text-white focus:outline-none focus-visible:ring-2 focus-visible:ring-primary-400 disabled:opacity-40"
    >
      <span aria-live="polite">{copied ? 'Copied ✓' : label}</span>
    </button>
  )
}

function useLockBody(locked) {
  useEffect(() => {
    if (!locked) return
    const { body, documentElement } = document
    const prev = { overflow: body.style.overflow, paddingRight: body.style.paddingRight }
    const gap = window.innerWidth - documentElement.clientWidth
    body.style.overflow = 'hidden'
    if (gap > 0) body.style.paddingRight = `${gap}px`
    return () => Object.assign(body.style, prev)
  }, [locked])
}

const FOCUSABLE =
  'a[href],button:not([disabled]),textarea,input,select,summary,[tabindex]:not([tabindex="-1"])'

function ProofDialog({ id, entry, onClose, visible }) {
  const titleId = useId()
  const panelRef = useRef(null)
  const [tab, setTab] = useState('claims')
  const [openClaim, setOpenClaim] = useState(entry.claims[0]?.theorem ?? null)
  const [state, setState] = useState({ status: 'loading', source: '' })
  const [attempt, setAttempt] = useState(0)

  useEffect(() => {
    let live = true
    loadSource(entry.file).then(
      (source) => live && setState({ status: 'ready', source }),
      () => live && setState({ status: 'error', source: '' })
    )
    return () => {
      live = false
    }
  }, [entry.file, attempt])

  const retry = () => {
    setState({ status: 'loading', source: '' })
    setAttempt((n) => n + 1)
  }

  useLockBody(true)

  useEffect(() => {
    const panel = panelRef.current
    panel?.focus({ preventScroll: true })
    const onKey = (e) => {
      if (e.key === 'Escape') {
        e.stopPropagation()
        onClose()
        return
      }
      if (e.key !== 'Tab' || !panel) return
      const nodes = [...panel.querySelectorAll(FOCUSABLE)].filter((n) => n.offsetParent !== null)
      if (!nodes.length) return
      const first = nodes[0]
      const last = nodes[nodes.length - 1]
      if (e.shiftKey && (document.activeElement === first || document.activeElement === panel)) {
        e.preventDefault()
        last.focus()
      } else if (!e.shiftKey && document.activeElement === last) {
        e.preventDefault()
        first.focus()
      }
    }
    document.addEventListener('keydown', onKey)
    return () => document.removeEventListener('keydown', onKey)
  }, [onClose])

  const githubUrl = `${siteMetadata.siteRepo}/blob/master/public/proofs/${entry.file}`
  const snippets = useMemo(() => {
    const map = {}
    for (const c of entry.claims) map[c.theorem] = extractDeclaration(state.source, c.theorem)
    return map
  }, [entry.claims, state.source])

  const tabClass = (name) =>
    `relative rounded-lg px-3 py-1.5 text-sm font-medium transition focus:outline-none focus-visible:ring-2 focus-visible:ring-primary-400 ${
      tab === name ? 'bg-white/10 text-white' : 'text-slate-400 hover:text-slate-200'
    }`

  return (
    <div
      className="fixed inset-0 z-[100] flex items-end justify-center sm:items-center sm:p-6"
      role="presentation"
    >
      <div
        aria-hidden="true"
        onClick={onClose}
        className={`absolute inset-0 bg-slate-950/70 backdrop-blur-sm transition-opacity duration-200 motion-reduce:transition-none ${
          visible ? 'opacity-100' : 'opacity-0'
        }`}
      />
      <div
        ref={panelRef}
        role="dialog"
        aria-modal="true"
        aria-labelledby={titleId}
        tabIndex={-1}
        className={`relative flex max-h-[92vh] w-full max-w-3xl flex-col overflow-hidden rounded-t-3xl border border-white/10 bg-slate-900 text-slate-200 shadow-2xl shadow-primary-900/40 transition duration-200 ease-out focus:outline-none motion-reduce:transition-none sm:max-h-[85vh] sm:rounded-3xl ${
          visible ? 'translate-y-0 opacity-100 sm:scale-100' : 'translate-y-6 opacity-0 sm:scale-95'
        }`}
      >
        <div className="mx-auto mt-2 h-1 w-10 rounded-full bg-white/20 sm:hidden" />
        <header className="flex items-start gap-3 border-b border-white/10 px-5 pb-4 pt-4 sm:px-6">
          <span
            aria-hidden="true"
            className="mt-0.5 grid h-9 w-9 shrink-0 place-items-center rounded-xl bg-gradient-to-br from-primary-500 to-secondary-500 text-lg font-bold text-white"
          >
            <ProofIcon className="h-6 w-6" />
          </span>
          <div className="min-w-0 flex-1">
            <p className="text-xs font-semibold uppercase tracking-wider text-primary-300">
              Machine-checked · Lean 4
            </p>
            <h2 id={titleId} className="truncate text-lg font-bold text-white">
              {entry.title}
            </h2>
            <p className="font-mono text-xs text-slate-400">{entry.file}</p>
          </div>
          <button
            type="button"
            onClick={onClose}
            aria-label="Close proofs"
            className="-mr-1 rounded-lg p-2 text-slate-400 transition hover:bg-white/10 hover:text-white focus:outline-none focus-visible:ring-2 focus-visible:ring-primary-400"
          >
            <svg viewBox="0 0 20 20" fill="currentColor" className="h-5 w-5" aria-hidden="true">
              <path d="M6.28 5.22a.75.75 0 0 0-1.06 1.06L8.94 10l-3.72 3.72a.75.75 0 1 0 1.06 1.06L10 11.06l3.72 3.72a.75.75 0 1 0 1.06-1.06L11.06 10l3.72-3.72a.75.75 0 0 0-1.06-1.06L10 8.94 6.28 5.22Z" />
            </svg>
          </button>
        </header>

        <div className="flex items-center gap-1 border-b border-white/10 px-5 py-2 sm:px-6">
          <button type="button" className={tabClass('claims')} onClick={() => setTab('claims')}>
            Claims <span className="ml-1 text-slate-500">{entry.claims.length}</span>
          </button>
          <button type="button" className={tabClass('source')} onClick={() => setTab('source')}>
            Full source
          </button>
          <div className="ml-auto">
            <CopyButton text={state.source} label={tab === 'source' ? 'Copy file' : 'Copy all'} />
          </div>
        </div>

        <div className="min-h-0 flex-1 overflow-y-auto overscroll-contain px-5 py-4 sm:px-6">
          {state.status === 'error' && (
            <div className="mb-4 flex items-center justify-between gap-3 rounded-xl border border-red-400/30 bg-red-500/10 px-4 py-3 text-sm text-red-200">
              <span>Couldn’t load the Lean source.</span>
              <button
                type="button"
                onClick={retry}
                className="rounded-lg px-3 py-1 font-medium ring-1 ring-red-300/40 hover:bg-red-400/10"
              >
                Retry
              </button>
            </div>
          )}

          {tab === 'claims' ? (
            <ol className="m-0 list-none space-y-2 p-0">
              {entry.claims.map(({ theorem, claim }, i) => {
                const expanded = openClaim === theorem
                const snippet = snippets[theorem]
                return (
                  <li
                    key={theorem}
                    className={`m-0 rounded-2xl border transition ${
                      expanded
                        ? 'border-primary-400/40 bg-primary-500/[0.07]'
                        : 'border-white/10 hover:border-white/20'
                    }`}
                  >
                    <button
                      type="button"
                      aria-expanded={expanded}
                      onClick={() => setOpenClaim(expanded ? null : theorem)}
                      className="flex w-full items-start gap-3 rounded-2xl px-4 py-3 text-left focus:outline-none focus-visible:ring-2 focus-visible:ring-primary-400"
                    >
                      <span className="mt-0.5 grid h-6 w-6 shrink-0 place-items-center rounded-full bg-emerald-400/15 text-xs font-bold text-emerald-300">
                        ✓
                      </span>
                      <span className="min-w-0 flex-1">
                        <span className="block text-[15px] leading-snug text-slate-100">
                          {claim}
                        </span>
                        <code className="mt-1 block truncate font-mono text-xs text-slate-400">
                          {theorem}
                        </code>
                      </span>
                      <svg
                        viewBox="0 0 20 20"
                        fill="currentColor"
                        aria-hidden="true"
                        className={`mt-1 h-4 w-4 shrink-0 text-slate-500 transition-transform ${
                          expanded ? 'rotate-180' : ''
                        }`}
                      >
                        <path d="M5.23 7.21a.75.75 0 0 1 1.06.02L10 11.17l3.71-3.94a.75.75 0 1 1 1.08 1.04l-4.25 4.5a.75.75 0 0 1-1.08 0l-4.25-4.5a.75.75 0 0 1 .02-1.06Z" />
                      </svg>
                    </button>
                    {expanded && (
                      <div className="px-4 pb-4">
                        {state.status === 'loading' && (
                          <div className="h-24 animate-pulse rounded-xl bg-white/5" />
                        )}
                        {state.status === 'ready' &&
                          (snippet ? (
                            <LeanCode code={snippet} />
                          ) : (
                            <p className="text-sm text-slate-400">
                              Declaration not found in the file — see Full source.
                            </p>
                          ))}
                      </div>
                    )}
                  </li>
                )
              })}
            </ol>
          ) : state.status === 'ready' ? (
            <LeanCode code={state.source.trimEnd()} numbered />
          ) : state.status === 'loading' ? (
            <div className="h-72 animate-pulse rounded-xl bg-white/5" />
          ) : null}
        </div>

        <footer className="border-t border-white/10 px-5 py-3 text-xs sm:px-6 sm:py-4 sm:text-sm">
          <p className="m-0 text-slate-400">
            <span className="font-semibold text-slate-300">What this proves: </span>
            {entry.scope}
          </p>
          <div className="mt-3 flex flex-wrap items-center gap-x-4 gap-y-2 text-xs">
            <a
              href={githubUrl}
              target="_blank"
              rel="noopener noreferrer"
              className="font-medium text-primary-300 hover:text-primary-200"
            >
              View on GitHub ↗
            </a>
            <a
              href={`/proofs/${entry.file}`}
              download
              className="font-medium text-primary-300 hover:text-primary-200"
            >
              Download .lean
            </a>
            <span className="text-slate-500">
              Lean 4.19 · core only · compiled in CI, no <code>sorry</code>
            </span>
          </div>
        </footer>
      </div>
    </div>
  )
}

/**
 * Inline card that opens a popout with the machine-checked claims for a post.
 * Usage in a post: <LeanProof id="ric-browser" />  (ids live in data/leanProofs.mjs)
 */
export default function LeanProof({ id }) {
  const anchor = `proofs-${id}`
  const triggerRef = useRef(null)
  const [entry, setEntry] = useState(null)
  const [pending, setPending] = useState(false)
  const [failed, setFailed] = useState(false)
  const [visible, setVisible] = useState(false)

  const prefetch = useCallback(() => {
    loadEntry(id)
      .then((e) => loadSource(e.file))
      .catch(() => {})
  }, [id])

  const open = useCallback(() => {
    setPending(true)
    setFailed(false)
    loadEntry(id).then(
      (e) => {
        setEntry(e)
        setPending(false)
        requestAnimationFrame(() => requestAnimationFrame(() => setVisible(true)))
      },
      (err) => {
        console.error(err)
        setPending(false)
        setFailed(true)
      }
    )
  }, [id])

  const close = useCallback(() => {
    setVisible(false)
    const reduce = window.matchMedia?.('(prefers-reduced-motion: reduce)').matches
    setTimeout(
      () => {
        setEntry(null)
        triggerRef.current?.focus({ preventScroll: true })
      },
      reduce ? 0 : 200
    )
    if (window.location.hash === `#${anchor}`) {
      window.history.replaceState(null, '', window.location.pathname + window.location.search)
    }
  }, [anchor])

  // Shareable deep link: /blog/...#proofs-<id> opens the popout.
  useEffect(() => {
    const check = () => {
      if (window.location.hash === `#${anchor}`) open()
    }
    const frame = requestAnimationFrame(check)
    window.addEventListener('hashchange', check)
    return () => {
      cancelAnimationFrame(frame)
      window.removeEventListener('hashchange', check)
    }
  }, [anchor, open])

  return (
    <>
      <div
        id={anchor}
        className="not-prose my-8 overflow-hidden rounded-2xl border border-primary-200 bg-gradient-to-br from-primary-50 via-white to-secondary-100/60 p-[1px] dark:border-primary-500/30 dark:from-primary-900/60 dark:via-gray-900 dark:to-secondary-900/40"
      >
        <div className="flex flex-col gap-4 rounded-2xl px-5 py-4 sm:flex-row sm:items-center">
          <span
            aria-hidden="true"
            className="grid h-11 w-11 shrink-0 place-items-center rounded-xl bg-gradient-to-br from-primary-500 to-secondary-500 text-xl font-bold text-white shadow-lg shadow-primary-500/30"
          >
            <ProofIcon className="h-6 w-6" />
          </span>
          <div className="min-w-0 flex-1">
            <p className="m-0 text-xs font-semibold uppercase tracking-wider text-primary-600 dark:text-primary-300">
              Machine-checked in Lean 4
            </p>
            <p className="m-0 mt-0.5 text-base font-semibold leading-snug text-gray-900 dark:text-gray-100">
              The math in this post, formally proved
            </p>
            <p className="m-0 mt-0.5 text-sm text-gray-600 dark:text-gray-400">
              {failed
                ? 'Couldn’t load the proofs. Try again.'
                : 'See each claim, its Lean proof, and what it covers.'}
            </p>
          </div>
          <button
            ref={triggerRef}
            type="button"
            onClick={open}
            onPointerEnter={prefetch}
            onFocus={prefetch}
            aria-haspopup="dialog"
            aria-busy={pending}
            className="inline-flex shrink-0 items-center justify-center gap-2 rounded-xl bg-gray-900 px-4 py-2.5 text-sm font-semibold text-white shadow-sm transition hover:-translate-y-0.5 hover:bg-primary-600 focus:outline-none focus-visible:ring-2 focus-visible:ring-primary-400 focus-visible:ring-offset-2 active:translate-y-0 disabled:opacity-70 motion-reduce:transform-none dark:bg-white dark:text-gray-900 dark:hover:bg-primary-200 dark:focus-visible:ring-offset-gray-900"
          >
            {pending ? 'Loading…' : 'View proofs'}
            <span aria-hidden="true">→</span>
          </button>
        </div>
      </div>
      {entry &&
        createPortal(
          <ProofDialog id={id} entry={entry} onClose={close} visible={visible} />,
          document.body
        )}
    </>
  )
}
