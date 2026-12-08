import Std

/-! # The observer effect: wave–particle duality as an equation

For a particle that takes path 1 with probability p and path 2 with 1 − p,
Englert's duality relation links how visible the fringes can be (V) with how
well the path can be known (D):

  V = 2√(p(1 − p)),  D = |2p − 1|,  V² + D² = 4p(1 − p) + (2p − 1)² = 1.

Gaining which-path knowledge (D ↑) must cost fringe visibility (V ↓), and this
holds whatever records the path: a detector, a stray photon or air molecules.
No mind is required.

1. The identity holds for every p = n/100 (checked for all 101 values).
2. A perfect path record (p = 0 or 1) leaves no fringes, and equal paths
   (p = ½) give full visibility with no path information.

Scope: pure two-path states with p in steps of 1/100. -/
namespace ObserverEffect

/-- 100² · (V² + D²) for p = n/100. -/
def total (n : Int) : Int := 4 * n * (100 - n) + (2 * n - 100) * (2 * n - 100)

theorem duality (n : Fin 101) : total ((n : Nat) : Int) = 100 * 100 := by
  revert n
  decide

/-- p = 0 or 1: full path knowledge (D = 1) and no fringes (V = 0). -/
theorem certain_path_no_fringes : 4 * 0 * (100 - 0) = (0 : Int) ∧ 4 * 100 * (100 - 100) = (0 : Int) := by
  decide

/-- p = ½: full fringes (V = 1) and no path knowledge (D = 0). -/
theorem even_split_full_fringes : 4 * 50 * (100 - 50) = (100 * 100 : Int) ∧ 2 * 50 - 100 = (0 : Int) := by
  decide

#print axioms duality
end ObserverEffect
