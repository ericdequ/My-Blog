import Std

/-! # Tesla-style wireless power: how fast it fades

1. For two coaxial coils far apart (R ≫ r₁, r₂), the mutual inductance is
   M ≈ μ₀πN₁N₂r₁²r₂²/(2R³), and the power delivered scales as (ωMI₁)², so
   P ∝ 1/R⁶. Doubling the distance cuts power 2⁶ = 64-fold, and going from
   1 m to 1 km cuts it by 10¹⁸.
2. The Earth's whole fair-weather "global circuit" carries about 1 kA at
   about 250 kV: roughly 250 MW. World electricity use averages about
   30 000 TWh/yr ≈ 3.4 TW, so the atmosphere's electricity is under 0.01% of
   demand. It is not an unlimited supply.

Scope: exact arithmetic; the dipole formula is assumed from standard
electromagnetism. -/
namespace WirelessTesla

theorem double_distance (R : Nat) : (2 * R) ^ 6 = 64 * R ^ 6 := by
  rw [Nat.mul_pow]

theorem metre_to_kilometre : (1000 : Nat) ^ 6 = 10 ^ 18 := by decide

/-- 250 MW against 30 000 TWh/yr (= 3.0e16 Wh over 8760 h): under 10⁻⁴. -/
theorem atmosphere_too_small :
    1000 * 250000 * 8760 * 10000 < 30000 * 10 ^ 12 := by decide

#print axioms double_distance
end WirelessTesla
