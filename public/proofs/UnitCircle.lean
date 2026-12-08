import Std

/-! # The unit circle: checking the key points

1. Every key point lies on the unit circle, x² + y² = 1. Writing coordinates
   over a common denominator of 2: (√3/2, 1/2) gives 3/4 + 1/4 = 1 and
   (√2/2, √2/2) gives 2/4 + 2/4 = 1.
2. The tree problem: h = 20·tan 30° = 20/√3, so h² = 400/3. Since
   11.54² · 3 < 400 < 11.55² · 3, the height is between 11.54 and 11.55 m
   (11.547 m).
3. A 1 m pendulum swinging at small angles has period T = 2π√(L/g) ≈ 2.0 s.
   With g = 9.81 m/s², T² = 4π²/9.81 lies between 4.02 and 4.03 s².

Scope: exact integer arithmetic with 3.14159 < π < 3.1416. -/
namespace UnitCircle

/-- Numerators over 4 of x² + y² for the 30°, 45° and 60° points. -/
theorem key_points_on_circle : 3 + 1 = 4 ∧ 2 + 2 = 4 ∧ 1 + 3 = 4 := by decide

theorem tree_height : 1154 ^ 2 * 3 < 400 * 10 ^ 4 ∧ 400 * 10 ^ 4 < 1155 ^ 2 * 3 := by decide

/-- 4.02 × 9.81 < 4π² < 4.03 × 9.81, with π scaled by 10⁵. -/
theorem pendulum_period :
    402 * 981 * 10 ^ 10 < 4 * 314159 ^ 2 * 10 ^ 4 ∧ 4 * 31416 ^ 2 * 10 ^ 6 < 403 * 981 * 10 ^ 10 := by
  decide

#print axioms tree_height
end UnitCircle
