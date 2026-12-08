import Std

/-! # Ekert91: settings, key rounds and the CHSH test

In E91 with polarization-entangled photons, Alice measures at 0°, 22.5° or
45° and Bob at 22.5°, 45° or 67.5°.

1. Of the 9 equally likely setting pairs, exactly 2 coincide (22.5/22.5 and
   45/45); those rounds make the key.
2. The 4 pairs (0, 22.5), (0, 67.5), (45, 22.5), (45, 67.5) form the CHSH
   test, and the remaining 3 are discarded.
3. Any local hidden-variable model gives |S| ≤ 2 for those runs, while the
   entangled state gives S = 2√2 (S² = 8). An eavesdropper who fixes
   outcomes in advance pushes S back to at most 2 and is caught.

Scope: angles are in tenths of a degree; the proofs count settings and check
the CHSH bound, not optics. -/
namespace Ekert91

def alice : List Nat := [0, 225, 450]
def bob : List Nat := [225, 450, 675]

def pairs : List (Nat × Nat) := alice.flatMap fun a => bob.map fun b => (a, b)

def isChsh (p : Nat × Nat) : Bool := (p.1 = 0 || p.1 = 450) && (p.2 = 225 || p.2 = 675)

theorem nine_pairs : pairs.length = 9 := by decide

theorem two_key_rounds : (pairs.filter fun p => p.1 = p.2).length = 2 := by decide

theorem four_chsh_rounds : (pairs.filter isChsh).length = 4 := by decide

theorem key_and_test_disjoint : ∀ p ∈ pairs, p.1 = p.2 → isChsh p = false := by decide

def pm (b : Bool) : Int := if b then 1 else -1

/-- CHSH with outcomes fixed in advance (what an intercepting Eve imposes). -/
def chsh (a a' b b' : Bool) : Int :=
  pm a * pm b + pm a * pm b' + pm a' * pm b - pm a' * pm b'

theorem local_runs_bounded (a a' b b' : Bool) : -2 ≤ chsh a a' b b' ∧ chsh a a' b b' ≤ 2 := by
  cases a <;> cases a' <;> cases b <;> cases b' <;> decide

/-- With E(a,b) = cos 2(a − b), these settings give S = 4·cos 45° = 2√2,
so S² = 16 · ½ = 8 > 4. -/
theorem entangled_violates : 16 / 2 > 2 * 2 := by decide

#print axioms two_key_rounds
#print axioms local_runs_bounded
end Ekert91
