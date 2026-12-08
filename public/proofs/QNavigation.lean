import Std

/-! # Quantum navigation: interferometers, drift and timing

1. Atom-interferometer accelerometers read acceleration as a phase
   Δφ = k_eff·a·T². With rubidium's two-photon k_eff = 4π/780 nm ≈ 1.61 × 10⁷
   rad/m and T = 0.1 s, Earth's gravity produces about 1.58 × 10⁶ rad, so a
   1 mrad phase resolution means about 6 × 10⁻⁹ m/s².
2. Inertial drift grows as ½·b·t². A 10 μg accelerometer bias
   (b ≈ 9.81 × 10⁻⁵ m/s²) gives about 636 m of error after one hour; a
   0.01 μg quantum sensor gives about 0.64 m.
3. Timing: light travels about 30 cm per nanosecond, so a 1 ns clock error
   is about a 30 cm range error.

Scope: exact integer arithmetic on rounded constants. -/
namespace QNavigation

/-- 1.61e7 × 9.81 × 0.01 ≈ 1.58e6 rad: 161 × 981 is between 157 900 and 158 000. -/
theorem gravity_phase : 157900 < 161 * 981 ∧ 161 * 981 < 158000 := by decide

/-- ½ × 9.81e-5 m/s² × (3600 s)² ≈ 635 m (bias written as 981 × 10⁻⁷). -/
theorem classical_drift : 981 * 3600 * 3600 / 2 / 10 ^ 7 = 635 := by decide

/-- A 1000× smaller bias (981 × 10⁻¹⁰ m/s²): about 63 cm after an hour. -/
theorem quantum_drift_cm : 981 * 3600 * 3600 / 2 / 10 ^ 8 = 63 := by decide

/-- Light covers 299 mm (≈ 30 cm) per nanosecond. -/
theorem light_per_ns : 299792458 / 1000000 = 299 := by decide

#print axioms gravity_phase
end QNavigation
