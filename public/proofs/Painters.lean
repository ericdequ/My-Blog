import Std

/-! # Spacetime and expansion: checking the equations

1. The spacetime interval ds² = −c²dt² + dx² is the same for every
   inertial observer. In units with c = 1 and a boost at v = 3/5 (γ = 5/4),
   4t′ = 5t − 3x and 4x′ = 5x − 3t, and −t′² + x′² = −t² + x² holds for
   every integer t, x from −9 to 9.
2. The Hubble time 1/H₀ with H₀ = 70 km/s/Mpc is about 14 billion years:
   1 Mpc = 3.0857 × 10¹⁹ km, so 1/H₀ = 4.41 × 10¹⁷ s, between 13.9 and
   14.0 Gyr (1 Gyr = 3.156 × 10¹⁶ s). That is close to the measured age of
   the universe, 13.8 Gyr.

Scope: exact integer arithmetic on rounded constants. -/
namespace Painters

/-- −t² + x² for a pair of coordinates. -/
def interval (t x : Int) : Int := x * x - t * t

/-- Event (t, x) for t, x in −9..9, encoded from Fin 19. -/
def coord (i : Fin 19) : Int := ((i : Nat) : Int) - 9

set_option maxRecDepth 100000 in
/-- 16 × interval, before and after the boost (4t′ = 5t − 3x, 4x′ = 5x − 3t). -/
theorem interval_invariant :
    ∀ t : Fin 19, ∀ x : Fin 19,
      interval (5 * coord t - 3 * coord x) (5 * coord x - 3 * coord t) =
        16 * interval (coord t) (coord x) := by
  decide

theorem hubble_time :
    139 * 3156 * 70 * 10 ^ 12 < 30857 * 10 ^ 15 ∧ 30857 * 10 ^ 15 < 140 * 3156 * 70 * 10 ^ 12 := by
  decide

#print axioms hubble_time
end Painters
