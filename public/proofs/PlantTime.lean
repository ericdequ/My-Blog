import Std

/-! # Growth rates versus time dilation

1. Bacteria that double every 20 minutes go through 72 doublings a day; if
   nothing limited them, one cell would become 2⁷² ≈ 4.7 × 10²¹. That is
   fast biology, but their clocks tick at the same rate as ours.
2. Real time dilation on Earth: GPS satellite clocks gain about 45.9 μs/day
   from weaker gravity and lose about 7.2 μs/day from their speed, a net
   +38.7 μs/day that the system corrects for.
3. Hafele–Keating (1971): flying clocks eastward lost 59 ns and westward
   gained 273 ns relative to ground clocks, within error of the predictions.
4. Cosmological time dilation: light from a supernova at redshift z = 1
   plays out (1 + z) = 2 times slower.

Scope: exact arithmetic on published values. -/
namespace PlantTime

theorem doublings_per_day : 24 * 60 / 20 = 72 := by decide

theorem one_cell_one_day : 4 * 10 ^ 21 < 2 ^ 72 ∧ 2 ^ 72 < 5 * 10 ^ 21 := by decide

/-- In tenths of a microsecond per day. -/
theorem gps_net : (459 : Int) - 72 = 387 := by decide

#print axioms gps_net
end PlantTime
