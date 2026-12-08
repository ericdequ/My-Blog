import Std

/-! # Solar "AC": how fast does sunlight oscillate?

1. Green light (550 nm) oscillates at f = c/λ ≈ 5.45 × 10¹⁴ Hz, between
   5.4 and 5.5 × 10¹⁴ Hz.
2. That is more than 10¹² times the 60 Hz grid, so sunlight's oscillation
   can't be used as household AC. Optical "rectennas" that capture it
   directly produce DC, and still need an inverter.
3. Inverters are already efficient. A 20% panel feeding a 97% inverter
   delivers 19.4% end to end, so removing the inverter could gain at most
   3% of output (0.6 points of efficiency).

Scope: exact arithmetic with c = 299 792 458 m/s. -/
namespace SolarAC

theorem green_light_frequency :
    54 * 550 * 10 ^ 4 < 299792458 ∧ 299792458 < 55 * 550 * 10 ^ 4 := by decide

/-- 5.4 × 10¹⁴ Hz ÷ 60 Hz = 9 × 10¹² > 10¹². -/
theorem far_above_grid : 54 * 10 ^ 13 / 60 > 10 ^ 12 := by decide

/-- Efficiencies in tenths of a percent: 20% × 97% = 19.4%. -/
theorem system_efficiency : 20 * 97 / 10 = 194 ∧ 200 - 194 = 6 := by decide

#print axioms green_light_frequency
end SolarAC
