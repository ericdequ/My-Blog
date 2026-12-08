import Std

/-! # EPR, Bell and CHSH: what entanglement rules out

Einstein, Podolsky and Rosen argued that measurement outcomes must be fixed in
advance by local "hidden variables". Bell showed this is testable. In the CHSH
form, Alice picks setting a or a′, Bob picks b or b′, and each outcome is ±1:

  S = E(a,b) + E(a,b′) + E(a′,b) − E(a′,b′)

1. If outcomes are fixed in advance, every run gives S = ±2, so the average
   satisfies |S| ≤ 2.
2. Quantum mechanics predicts S = 2√2 (Tsirelson's bound), so S² = 8 > 4:
   no local hidden-variable model reproduces it.

Scope: the proofs cover the counting argument. Spacetime geometry (ER = EPR)
is a conjecture and is not formalized here. -/
namespace EPR

/-- A ±1 measurement outcome. -/
def pm (b : Bool) : Int := if b then 1 else -1

/-- The CHSH combination for one run with predetermined outcomes. -/
def chsh (a a' b b' : Bool) : Int :=
  pm a * pm b + pm a * pm b' + pm a' * pm b - pm a' * pm b'

/-- Every local deterministic run gives exactly ±2. -/
theorem chsh_run_is_two (a a' b b' : Bool) : chsh a a' b b' = 2 ∨ chsh a a' b b' = -2 := by
  cases a <;> cases a' <;> cases b <;> cases b' <;> decide

/-- Summing over any list of runs, the total is at most 2 per run. -/
def total : List (Bool × Bool × Bool × Bool) → Int
  | [] => 0
  | (a, a', b, b') :: rs => chsh a a' b b' + total rs

theorem local_bound (rs : List (Bool × Bool × Bool × Bool)) :
    -2 * rs.length ≤ total rs ∧ total rs ≤ 2 * rs.length := by
  induction rs with
  | nil => simp [total]
  | cons r rs ih =>
    obtain ⟨a, a', b, b'⟩ := r
    have h := chsh_run_is_two a a' b b'
    simp only [total, List.length_cons]
    omega

/-- Tsirelson: quantum mechanics reaches S = 2√2, i.e. S² = 8, beyond the local
maximum S² = 4. Here √2 enters only through (√2)² = 2. -/
theorem quantum_beats_local : (2 * 2) * 2 > 2 * 2 := by decide

#print axioms local_bound
end EPR
