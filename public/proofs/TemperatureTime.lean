import Std

/-! # Does temperature change the speed of time?

1. The post's hypothesis t′ = t/√(1 − k(T − T₀)²) depends on (T − T₀)², so it
   predicts the same change for water 20 °C hotter and 20 °C colder. It
   cannot explain why hot water dissolves sugar faster than cold.
2. Chemistry explains it instead: by the Arrhenius law, rates rise steeply
   with temperature. A common rule of thumb is ×2 per 10 °C, so going from
   20 °C to 60 °C is 2⁴ = 16× faster.
3. Thermal time dilation is real, but it goes the other way and is tiny. A
   molecule's clock runs slow by ⟨v²⟩/2c² = 3k_BT/(2mc²). For water at 300 K
   that is about 2.3 × 10⁻¹²: hot clocks run slower, not faster.

Scope: exact integer arithmetic on rounded constants
(k_B = 1.380649 × 10⁻²³ J/K, 1 u = 1.66054 × 10⁻²⁷ kg, c² exact). -/
namespace TemperatureTime

/-- The hypothesis treats +d and −d degrees identically. -/
theorem hypothesis_symmetric (d : Int) : d * d = (-d) * (-d) := by
  rw [Int.neg_mul_neg]

/-- 20 °C → 60 °C is four 10 °C steps: 2⁴ = 16× faster. -/
theorem q10_rule : 2 ^ ((60 - 20) / 10) = 16 := by decide

/-- 3kT/(2mc²) for H₂O (18 u) at 300 K lies between 2 and 3 × 10⁻¹². -/
theorem thermal_dilation_tiny :
    2 * (2 * 18 * 166054 * 89875517873681764) < 3 * 1380649 * 300 * 1000 * 10 ^ 12 ∧
      3 * 1380649 * 300 * 1000 * 10 ^ 12 < 3 * (2 * 18 * 166054 * 89875517873681764) := by
  decide

#print axioms thermal_dilation_tiny
end TemperatureTime
