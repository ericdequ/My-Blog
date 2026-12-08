import Std

/-! # QED: checking two famous numbers

1. Schwinger's one-loop anomalous magnetic moment of the electron,
     a = α / 2π,
   with α = 1/137.036 and 3.14159 < π < 3.1416, lies between 0.00116 and
   0.00117. (The measured value is a ≈ 0.0011597.)
2. The hydrogen Lamb shift, ν ≈ 1057.8 MHz, corresponds to an energy
   E = hν between 4.37 and 4.38 μeV, with h = 6.626 × 10⁻³⁴ J·s and
   1 eV = 1.602 × 10⁻¹⁹ J.

Scope: exact integer arithmetic on rounded constants. The proofs check the
arithmetic, not QED's derivation of these formulas. -/
namespace QED

/-- 1/a = 2π/α = 274.072·π. Using π ≥ 3.14159: 274.072·π·0.00117 > 1. -/
theorem g2_above : 274072 * 314159 * 117 > 10 ^ 13 := by decide

/-- Using π ≤ 3.1416: 274.072·π·0.00116 < 1. -/
theorem g2_below : 274072 * 31416 * 116 < 10 ^ 12 := by decide

/-- E = hν in units of 10⁻¹⁰ eV: 6.626e-34 × 1.0578e9 / 1.602e-19. -/
theorem lamb_shift_energy :
    1602 * 43700 < 6626 * 10578 ∧ 6626 * 10578 < 1602 * 43800 := by decide

#print axioms g2_above
end QED
