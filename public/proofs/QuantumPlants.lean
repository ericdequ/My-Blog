import Std

/-! # Quantum sensors for plants: what the numbers allow

1. NV-centre magnetometry: an electron spin shifts by γ ≈ 28 GHz/T, and the
   two ODMR lines (mₛ = ±1) split by 2γB. A 1 μT field splits them by
   56 kHz, which is easily resolved.
2. Photosynthesis runs on red photons. At 680 nm (P680, photosystem II),
   E = hc/λ ≈ 1.82 eV, using hc = 1239.84 eV·nm.
3. Sensing limits: averaging N independent spins improves precision by √N
   (standard quantum limit), while entangled spins can approach N (Heisenberg
   limit). For N = 10⁶ the possible extra gain is √N = 1000.

Scope: arithmetic on rounded constants. -/
namespace QuantumPlants

/-- 2 × 28 GHz/T × 1 μT = 56 kHz. -/
theorem nv_splitting_1uT : 2 * 28000000000 / 1000000 = 56000 := by decide

/-- 1239.84 / 680 is between 1.82 and 1.83 eV. -/
theorem p680_photon_energy : 182 * 680 < 123984 ∧ 123984 < 183 * 680 := by decide

/-- √(10⁶) = 10³: the most entanglement can add over independent spins. -/
theorem heisenberg_gain : 1000 * 1000 = 10 ^ 6 ∧ 10 ^ 6 / 1000 = 1000 := by decide

#print axioms p680_photon_energy
end QuantumPlants
