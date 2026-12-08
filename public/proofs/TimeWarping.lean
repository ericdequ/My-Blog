import Std

/-! # Time dilation and molecular speeds

1. Proper time: a moving clock records Δτ = Δt·√(1 − v²/c²), less than the
   stationary observer's Δt. Equivalently Δt = γΔτ with γ ≥ 1. At
   v = 0.6c, a 10-year observer interval is 8 years on the moving clock.
2. Molecules: ½m⟨v²⟩ = (3/2)k_BT, so v_rms = √(3k_BT/m). For water (18 u) at
   300 K, v_rms ≈ 645 m/s, between 640 and 650.
3. That is about 2 × 10⁻⁶ of light speed, so thermal time dilation is of
   order 10⁻¹²: real (atomic clocks correct for it) but negligible day to
   day.

Scope: exact integer arithmetic on rounded constants. -/
namespace TimeWarping

/-- At v = 3/5 c: Δτ = Δt·4/5, so 10 years → 8 years, and (4/5)² = 1 − (3/5)². -/
theorem proper_time_06c : 10 * 4 / 5 = 8 ∧ 4 * 4 + 3 * 3 = 5 * 5 := by decide

/-- 640² < 3k_BT/m < 650² with k_B = 1.380649e-23, T = 300, m = 18 × 1.66054e-27. -/
theorem water_vrms :
    640 ^ 2 * (18 * 166054) < 3 * 1380649 * 300 * 1000 ∧
      3 * 1380649 * 300 * 1000 < 650 ^ 2 * (18 * 166054) := by
  decide

/-- 650 m/s is less than 3 × 10⁻⁶ of c (299 792 458 m/s). -/
theorem far_below_light : 650 * 1000000 < 3 * 299792458 := by decide

#print axioms water_vrms
end TimeWarping
