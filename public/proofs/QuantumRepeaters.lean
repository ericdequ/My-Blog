import Std

/-! # Quantum repeaters: fibre loss and entanglement swapping

1. Fibre loss in decibels grows linearly with distance: at 0.2 dB/km, L km
   costs 0.2·L dB, and every 10 dB divides the surviving photons by 10. So
   100 km leaves 10⁻², and 500 km leaves 10⁻¹⁰.
2. Cutting 500 km into 10 segments of 50 km means each segment only has to
   beat 10 dB (10⁻¹), which heralded memories can retry until it works.
3. Entanglement swapping: n linked segments need n − 1 Bell measurements to
   become one end-to-end pair, and 2ᵏ segments can be joined in k nested
   rounds.

Scope: integer decibels and segment counts; no memory decoherence,
purification or timing is modelled. -/
namespace QuantumRepeaters

/-- Loss in decibels for `km` kilometres at 0.2 dB/km (= 2 dB per 10 km). -/
def lossDb (km : Nat) : Nat := 2 * km / 10

/-- Orders of magnitude of photon loss: 10 dB is one factor of ten. -/
def decades (km : Nat) : Nat := lossDb km / 10

theorem loss_100km : lossDb 100 = 20 ∧ decades 100 = 2 := by decide
theorem loss_500km : lossDb 500 = 100 ∧ decades 500 = 10 := by decide

/-- Ten 50 km segments each lose only one decade instead of ten. -/
theorem segment_50km : decades 50 = 1 ∧ 10 * 50 = 500 := by decide

/-- Loss in dB is additive over consecutive spans (for whole 5 km steps). -/
theorem loss_additive (a b : Nat) : lossDb (5 * a + 5 * b) = lossDb (5 * a) + lossDb (5 * b) := by
  unfold lossDb
  omega

/-- Bell measurements needed to merge `n` segments into one pair. -/
def swaps : Nat → Nat
  | 0 => 0
  | 1 => 0
  | n + 2 => swaps (n + 1) + 1

theorem swaps_eq (n : Nat) (h : 1 ≤ n) : swaps n = n - 1 := by
  induction n with
  | zero => omega
  | succ n ih =>
    cases n with
    | zero => rfl
    | succ m =>
      simp only [swaps]
      have := ih (by omega)
      omega

/-- Nested swapping: halving 2^(k+1) segments takes one round, leaving 2^k. -/
def rounds : Nat → Nat
  | 0 => 0
  | k + 1 => rounds k + 1

theorem nested_rounds (k : Nat) : rounds k = k := by
  induction k with
  | zero => rfl
  | succ k ih => simp [rounds, ih]

#print axioms swaps_eq
end QuantumRepeaters
