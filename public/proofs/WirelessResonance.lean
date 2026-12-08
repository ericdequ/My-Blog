import Std

/-! # Resonant wireless power: frequency and efficiency

1. Resonance: f₀ = 1/(2π√(LC)). With L = 10 μH and C = 100 nF, √(LC) = 1 μs
   and f₀ ≈ 159 kHz, inside the 87–205 kHz band Qi phone chargers use.
   Checked as 2π × 1 μs × 159 kHz < 1 < 2π × 1 μs × 160 kHz.
2. Link efficiency: with coupling k and coil quality factors Q₁, Q₂, the best
   efficiency is η = k²Q₁Q₂/(1 + √(1 + k²Q₁Q₂))². For k = 0.1 and
   Q₁ = Q₂ = 100, k²Q₁Q₂ = 100 and η ≈ 82%: between 81% and 83%, using
   10.04 < √101 < 10.05.
3. Near-field power falls as 1/R⁶ (see the Secure Energy post): doubling the
   gap cuts it 64-fold.

Scope: exact integer arithmetic with 3.14159 < π < 3.1416. -/
namespace WirelessResonance

theorem qi_band_resonance : 2 * 31416 * 159 < 10 ^ 7 ∧ 2 * 314159 * 160 > 10 ^ 8 := by decide

theorem sqrt_101 : 1004 ^ 2 < 101 * 10 ^ 4 ∧ 101 * 10 ^ 4 < 1005 ^ 2 := by decide

/-- η > 0.81 because 0.81·(1 + 10.05)² < 100, and η < 0.83 because
0.83·(1 + 10.04)² > 100 (scaled by 10⁸). -/
theorem link_efficiency : 81 * 1105 ^ 2 < 10 ^ 8 ∧ 10 ^ 8 < 83 * 1104 ^ 2 := by decide

theorem near_field_falloff (R : Nat) : (2 * R) ^ 6 = 64 * R ^ 6 := by
  rw [Nat.mul_pow]

#print axioms link_efficiency
end WirelessResonance
