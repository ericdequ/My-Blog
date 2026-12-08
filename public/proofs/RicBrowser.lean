import Std

/-! # Ric Browser: ranking and privacy invariants

A small model of three commitments from the Ric Browser post.

1. The organic score
     R = α·Q + β·P + γ·T + δ·O + ε·C − λ·M
   is monotone. With non-negative weights, a page that is at least as relevant,
   personal, trusted, original and in context, and no more manipulative, never
   ranks lower.
2. Payment never buys organic rank. Changing any page's bid leaves the ranked
   order exactly the same.
3. The signal a device uploads has no field that could carry private history.

Scope: these theorems verify the model in this file, not a running browser.
Signals are integers so user-tunable weights stay exact. -/
namespace RicBrowser

/-- User-adjustable weights α β γ δ ε λ. -/
structure Weights where
  rel : Int
  pers : Int
  trust : Int
  orig : Int
  ctx : Int
  manip : Int

def Weights.Nonneg (w : Weights) : Prop :=
  0 ≤ w.rel ∧ 0 ≤ w.pers ∧ 0 ≤ w.trust ∧ 0 ≤ w.orig ∧ 0 ≤ w.ctx ∧ 0 ≤ w.manip

structure Page where
  id : Nat
  rel : Int    -- Q(d,q)  query relevance
  pers : Int   -- P(d,u)  personal fit
  trust : Int  -- T(d)    contextual trust
  orig : Int   -- O(d)    originality
  ctx : Int    -- C(d,q)  context
  manip : Int  -- M(d)    manipulation risk
  bid : Nat    -- what the publisher pays; `score` never reads it

/-- R(d,u,q) from the post. -/
def score (w : Weights) (d : Page) : Int :=
  w.rel * d.rel + w.pers * d.pers + w.trust * d.trust + w.orig * d.orig
    + w.ctx * d.ctx - w.manip * d.manip

/-- `d'` is at least as good as `d` on every signal. -/
def Dominates (d d' : Page) : Prop :=
  d.rel ≤ d'.rel ∧ d.pers ≤ d'.pers ∧ d.trust ≤ d'.trust ∧ d.orig ≤ d'.orig ∧
    d.ctx ≤ d'.ctx ∧ d'.manip ≤ d.manip

theorem score_monotone (w : Weights) (hw : w.Nonneg) (d d' : Page)
    (h : Dominates d d') : score w d ≤ score w d' := by
  unfold Weights.Nonneg at hw
  unfold Dominates at h
  obtain ⟨w1, w2, w3, w4, w5, w6⟩ := hw
  obtain ⟨g1, g2, g3, g4, g5, g6⟩ := h
  have k1 := Int.mul_nonneg w1 (show 0 ≤ d'.rel - d.rel by omega)
  have k2 := Int.mul_nonneg w2 (show 0 ≤ d'.pers - d.pers by omega)
  have k3 := Int.mul_nonneg w3 (show 0 ≤ d'.trust - d.trust by omega)
  have k4 := Int.mul_nonneg w4 (show 0 ≤ d'.orig - d.orig by omega)
  have k5 := Int.mul_nonneg w5 (show 0 ≤ d'.ctx - d.ctx by omega)
  have k6 := Int.mul_nonneg w6 (show 0 ≤ d.manip - d'.manip by omega)
  rw [Int.mul_sub] at k1 k2 k3 k4 k5 k6
  unfold score
  omega

/-! ## Ranking ignores payment -/

/-- Insert `d` before the first page that scores strictly lower. -/
def insertBy (w : Weights) (d : Page) : List Page → List Page
  | [] => [d]
  | e :: es => if score w e < score w d then d :: e :: es else e :: insertBy w d es

/-- Organic ranking: insertion sort by `score`, highest first. -/
def rank (w : Weights) : List Page → List Page
  | [] => []
  | d :: ds => insertBy w d (rank w ds)

theorem insertBy_map (w : Weights) (g : Page → Page)
    (hg : ∀ x, score w (g x) = score w x) (d : Page) (es : List Page) :
    insertBy w (g d) (es.map g) = (insertBy w d es).map g := by
  induction es with
  | nil => simp [insertBy]
  | cons e es ih =>
    by_cases h : score w e < score w d
    · simp [insertBy, hg, h]
    · simp [insertBy, hg, h, ih]

/-- Any score-preserving edit commutes with ranking. -/
theorem rank_map (w : Weights) (g : Page → Page)
    (hg : ∀ x, score w (g x) = score w x) (ds : List Page) :
    rank w (ds.map g) = (rank w ds).map g := by
  induction ds with
  | nil => rfl
  | cons d ds ih => simp [rank, ih, insertBy_map w g hg]

/-- Whatever every publisher pays, the organic order is unchanged. -/
theorem rank_ignores_bids (w : Weights) (pay : Page → Nat) (ds : List Page) :
    rank w (ds.map fun d => { d with bid := pay d }) =
      (rank w ds).map fun d => { d with bid := pay d } :=
  rank_map w (fun d => { d with bid := pay d }) (fun _ => rfl) ds

/-- The same statement, read as the list of page ids a user sees. -/
theorem rank_ids_ignore_bids (w : Weights) (pay : Page → Nat) (ds : List Page) :
    (rank w (ds.map fun d => { d with bid := pay d })).map (·.id) =
      (rank w ds).map (·.id) := by
  rw [rank_ignores_bids, List.map_map]
  rfl

/-! ## Local / global split -/

/-- Private state that stays on the device. -/
structure DeviceState where
  history : List Nat
  prefs : List Int
  embedding : List Int

/-- The only thing the device sends to Global Ric. -/
structure Upload where
  page : Nat
  satisfied : Bool
  misleading : Bool

def upload (_s : DeviceState) (page : Nat) (satisfied misleading : Bool) : Upload :=
  ⟨page, satisfied, misleading⟩

/-- Two users with different histories send identical uploads. -/
theorem upload_independent_of_history (s s' : DeviceState) (p : Nat) (a b : Bool) :
    upload s p a b = upload s' p a b := rfl

#print axioms score_monotone
#print axioms rank_ignores_bids
#print axioms upload_independent_of_history
end RicBrowser
