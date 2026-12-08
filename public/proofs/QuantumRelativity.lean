import Std

/-! # Time dilation and no-signalling

1. Special relativity: γ = 1/√(1 − v²/c²). At v = 0.6c, γ = 5/4 exactly
   (a 3-4-5 triangle), and at v = 0.8c, γ = 5/3. A traveller at 0.6c for
   10 Earth years ages 8 years.
2. γ ≥ 1 for every speed below c, because 1 − v²/c² ≤ 1.
3. Entanglement cannot carry messages. For a singlet pair, Bob's chance of
   "up" is ½ whether Alice measures along the same axis (perfect
   anti-correlation) or a perpendicular one (no correlation). Joint
   probabilities are in quarters.

Scope: exact rational checks at chosen speeds and angles. -/
namespace QuantumRelativity

/-- γ = 5/4 at v = 3/5 c: (5/4)² · (1 − 9/25) = 1, i.e. 25·16 = 16·25. -/
theorem gamma_at_06c : 25 * (25 - 9) = 16 * 25 := by decide

/-- γ = 5/3 at v = 4/5 c: 25·(25 − 16) = 9·25. -/
theorem gamma_at_08c : 25 * (25 - 16) = 9 * 25 := by decide

/-- Proper time: 10 years × 4/5 = 8 years aboard. -/
theorem twin_ages_8 : 10 * 4 / 5 = 8 := by decide

/-- With speeds as fractions v/c = n/d (n < d), 1 − v²/c² never exceeds 1,
so γ ≥ 1. -/
theorem gamma_ge_one (n d : Nat) : d * d - n * n ≤ d * d := Nat.sub_le _ _

/-- Joint probabilities (↑↑, ↑↓, ↓↑, ↓↓) in quarters for a singlet. -/
def sameAxis : List Nat := [0, 2, 2, 0]
def perpendicular : List Nat := [1, 1, 1, 1]

/-- Bob's "up" probability: P(↑↑) + P(↓↑). -/
def bobUp (j : List Nat) : Nat := j.getD 0 0 + j.getD 2 0

theorem no_signalling : bobUp sameAxis = 2 ∧ bobUp perpendicular = 2 := by decide

#print axioms no_signalling
end QuantumRelativity
