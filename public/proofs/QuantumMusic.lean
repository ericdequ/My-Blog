import Std

/-! # Quantum music: the arithmetic of pitch and qubits

1. Twelve pure fifths (3:2) overshoot seven octaves (2⁷): 3¹² > 2¹⁹, by the
   Pythagorean comma 3¹²/2¹⁹ = 531441/524288 ≈ 1.0136. This is why equal
   temperament exists: its fifth 2^{7/12} ≈ 1.4983 is slightly narrow of 1.5.
2. An octave doubles frequency: A4 = 440 Hz, A5 = 880 Hz, A3 = 220 Hz.
3. Seven qubits index 2⁷ = 128 basis states, exactly the 128 MIDI notes.
4. Grover search over 2²⁰ ≈ 10⁶ candidate melodies needs about
   (π/4)·2¹⁰ ≈ 804 oracle calls, versus about 2¹⁹ = 524288 classical checks
   on average.

Scope: exact integer arithmetic. -/
namespace QuantumMusic

theorem pythagorean_comma : 3 ^ 12 = 531441 ∧ 2 ^ 19 = 524288 ∧ 2 ^ 19 < 3 ^ 12 := by decide

/-- The equal-tempered fifth is narrow: (3/2)¹² > 2⁷, so 2^{7/12} < 3/2. -/
theorem et_fifth_narrow : 2 ^ 7 * 2 ^ 12 < 3 ^ 12 := by decide

theorem octaves : 440 * 2 = 880 ∧ 440 / 2 = 220 := by decide

theorem midi_qubits : 2 ^ 7 = 128 := by decide

/-- (π/4)·1024 is between 804 and 805, using 3.1415 < π < 3.1416. -/
theorem grover_calls :
    804 * 4 * 10000 < 31415 * 1024 ∧ 31416 * 1024 < 805 * 4 * 10000 := by decide

theorem classical_average : 2 ^ 20 / 2 = 524288 := by decide

#print axioms pythagorean_comma
end QuantumMusic
