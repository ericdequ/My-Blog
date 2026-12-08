import Std

/-! # What can harvested radio power run?

1. Friis: received power is Pᵣ = Pₜ·Gₜ·Gᵣ·(λ/(4πd))². A 1 W, 915 MHz
   transmitter with simple antennas (gains 1) delivers about 6.8 μW at 10 m:
   between 6.7 and 6.9 μW.
2. That powers a sensor that wakes now and then (μW average), but a device
   drawing 1 W, like a full blockchain node, would need about 150 000 times
   more.
3. Received power falls with the square of distance: at 20 m it is a quarter.

Scope: exact integer arithmetic with 3.1415 < π < 3.1416 and
c = 299 792 458 m/s. -/
namespace IoTPower

/-- 6.7e-6 < (c/(4π·d·f))² < 6.9e-6 for d = 10 m, f = 915 MHz. -/
theorem friis_10m :
    67 * (4 * 31416 * 10 * (915 * 10 ^ 6)) ^ 2 < 299792458 ^ 2 * 10 ^ 7 * 10 ^ 8 ∧
      299792458 ^ 2 * 10 ^ 7 * 10 ^ 8 < 69 * (4 * 31415 * 10 * (915 * 10 ^ 6)) ^ 2 := by
  decide

/-- 1 W ÷ 6.8 μW ≈ 147 000. -/
theorem node_gap : 1000000 / 68 * 10 > 140000 := by decide

theorem double_distance (d : Nat) : (2 * d) ^ 2 = 4 * d ^ 2 := by
  rw [Nat.mul_pow]

#print axioms friis_10m
end IoTPower
