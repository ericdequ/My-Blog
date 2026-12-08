import Std

/-! # Why quantum systems are hard to simulate classically

1. An n-qubit state has 2ⁿ complex amplitudes. At 16 bytes each (two 64-bit
   floats), 50 qubits need 2⁵⁰ × 16 bytes ≈ 1.8 × 10¹⁶ bytes, about 18
   petabytes.
2. Each extra qubit doubles the memory, so the cost is exponential in n.
3. Measurement is statistical: the standard error falls like 1/√N, so 1%
   precision on an expectation value needs on the order of 10⁴ shots, and
   each further factor of 10 in precision costs 100× more.

Scope: exact arithmetic on these counts. -/
namespace QuantumSimulation

def bytes (n : Nat) : Nat := 2 ^ n * 16

theorem fifty_qubits : bytes 50 = 18014398509481984 ∧ 10 ^ 16 < bytes 50 ∧ bytes 50 < 2 * 10 ^ 16 := by
  decide

theorem one_more_qubit_doubles (n : Nat) : bytes (n + 1) = 2 * bytes n := by
  unfold bytes
  rw [Nat.pow_succ]
  omega

/-- Shots N with 1/√N ≤ ε: N = 1/ε². For ε = 1/100, N = 10⁴. -/
theorem shots_for_one_percent : 100 * 100 = 10 ^ 4 ∧ (10 * 100) * (10 * 100) = 100 * 10 ^ 4 := by
  decide

#print axioms one_more_qubit_doubles
end QuantumSimulation
