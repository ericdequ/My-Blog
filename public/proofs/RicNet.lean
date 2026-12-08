import Std

/-! # Ric Net: cache policy and local matching

A small model of four commitments from the Ric Net post.

1. Origin-only content (copyrighted or paywalled) is never cached by a node,
   whatever sequence of promotions and evictions it sees.
2. Eviction drops the cached copy but keeps the page searchable.
3. Ric OS picks from the network's candidates locally: the result is a subset
   of the candidates and never longer than requested.
4. A page's identity separates lineage from version.

Scope: these theorems verify the model in this file, not a deployed network. -/
namespace RicNet

inductive CacheClass where
  | free
  | conditional
  | originOnly
  deriving DecidableEq, Repr

structure Content where
  id : Nat
  cls : CacheClass
  publisherAllows : Bool   -- machine-readable publisher policy

def cacheable (c : Content) : Bool :=
  match c.cls with
  | .free => true
  | .conditional => c.publisherAllows
  | .originOnly => false

structure Node where
  cache : List Content
  index : List Nat   -- searchable metadata

def Node.empty : Node := { cache := [], index := [] }

/-- `promote c k`: demand score K(c,n) = k reached the node. -/
inductive Event where
  | promote (c : Content) (k : Int)
  | evict (id : Nat)

/-- One step with promotion threshold `θ`. -/
def step (θ : Int) (n : Node) : Event → Node
  | .promote c k =>
    if cacheable c = true ∧ θ ≤ k then { cache := c :: n.cache, index := c.id :: n.index }
    else n
  | .evict i => { n with cache := n.cache.filter fun c => decide (c.id ≠ i) }

def run (θ : Int) : Node → List Event → Node
  | n, [] => n
  | n, e :: es => run θ (step θ n e) es

/-- Every cached item is allowed to be cached. -/
def Safe (n : Node) : Prop := ∀ c ∈ n.cache, cacheable c = true

theorem empty_safe : Safe Node.empty := by
  intro c hc
  simp [Node.empty] at hc

theorem step_safe (θ : Int) (n : Node) (e : Event) (h : Safe n) : Safe (step θ n e) := by
  unfold Safe at *
  cases e with
  | promote c k =>
    intro x hx
    simp only [step] at hx
    by_cases hc : cacheable c = true ∧ θ ≤ k
    · rw [if_pos hc] at hx
      simp only [List.mem_cons] at hx
      rcases hx with rfl | hx
      · exact hc.1
      · exact h x hx
    · rw [if_neg hc] at hx
      exact h x hx
  | evict i =>
    intro x hx
    simp only [step, List.mem_filter] at hx
    exact h x hx.1

theorem run_safe (θ : Int) (es : List Event) : ∀ n, Safe n → Safe (run θ n es) := by
  induction es with
  | nil => intro n h; exact h
  | cons e es ih => intro n h; exact ih _ (step_safe θ n e h)

/-- Starting from an empty node, no event sequence ever caches origin-only content. -/
theorem origin_only_never_cached (θ : Int) (es : List Event) (c : Content)
    (hc : c ∈ (run θ Node.empty es).cache) : c.cls ≠ .originOnly := by
  intro hcls
  have := run_safe θ es Node.empty empty_safe c hc
  simp [cacheable, hcls] at this

/-! ## Eviction keeps pages searchable -/

theorem evict_keeps_index (θ : Int) (n : Node) (i : Nat) :
    (step θ n (.evict i)).index = n.index := rfl

theorem step_keeps_index (θ : Int) (n : Node) (e : Event) :
    ∀ i ∈ n.index, i ∈ (step θ n e).index := by
  intro i hi
  cases e with
  | promote c k =>
    simp only [step]
    by_cases hc : cacheable c = true ∧ θ ≤ k
    · rw [if_pos hc]; exact List.mem_cons_of_mem _ hi
    · rw [if_neg hc]; exact hi
  | evict j => exact hi

/-- Metadata is never lost, whatever happens to the cached copies. -/
theorem run_keeps_index (θ : Int) (es : List Event) :
    ∀ n, ∀ i ∈ n.index, i ∈ (run θ n es).index := by
  induction es with
  | nil => intro n i hi; exact hi
  | cons e es ih => intro n i hi; exact ih _ i (step_keeps_index θ n e i hi)

/-! ## Private matching happens on the device -/

/-- Ric Net returns `cands`; Ric OS keeps the first `k` that pass the private
predicate `pref`, which is evaluated locally and never sent. -/
def localPick (pref : Nat → Bool) (k : Nat) (cands : List Nat) : List Nat :=
  (cands.filter pref).take k

theorem localPick_sound (pref : Nat → Bool) (k : Nat) (cands : List Nat) (x : Nat)
    (h : x ∈ localPick pref k cands) : x ∈ cands ∧ pref x = true :=
  List.mem_filter.mp ((List.take_sublist k (cands.filter pref)).subset h)

theorem localPick_length (pref : Nat → Bool) (k : Nat) (cands : List Nat) :
    (localPick pref k cands).length ≤ k := by
  unfold localPick
  rw [List.length_take]
  exact Nat.min_le_left _ _

/-! ## Lineage is separate from version -/

structure PageDoc where
  origin : Nat
  path : Nat
  contentId : Nat
  fingerprint : Nat
  version : Nat

/-- `H` stands for BLAKE3; nothing here depends on how it works. -/
def pageId (H : List Nat → Nat) (d : PageDoc) : Nat :=
  H [d.origin, d.path, d.contentId, d.fingerprint]

theorem pageId_version_free (H : List Nat → Nat) (d : PageDoc) (v : Nat) :
    pageId H { d with version := v } = pageId H d := rfl

/-- The example diversity mix covers exactly the whole feed. -/
theorem diversity_mix_total : 60 + 20 + 10 + 10 = 100 := rfl

#print axioms origin_only_never_cached
#print axioms run_keeps_index
#print axioms localPick_sound
end RicNet
