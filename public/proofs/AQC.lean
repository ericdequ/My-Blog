import Std

/-! # Adiabatic quantum computing: encodings and penalties

1. Ground-state labels are the minimizers. If each candidate's energy is a
   positive integer rescaling of its cost plus an offset, the ground states
   are exactly the optimal solutions. (Same theorem and proof as
   `AdiabaticEncoding.lean`.)
2. The interpolation H(s) = (1 − s)H_initial + s·H_problem starts at
   H_initial and ends at H_problem. With s = k/N in N steps, N·H(k) =
   (N − k)·H_initial + k·H_problem.
3. TSP constraint penalties. Each constraint term A(1 − Σ x)² is zero exactly
   when the row or column has exactly one 1, and costs at least A otherwise.
   Valid tours pay no penalty and every violation is charged.

Scope: these results cover the endpoint encoding. Runtime, the minimum gap and
noise need separate analysis. -/
namespace AQC

def Minimizes {X : Type} (f : X → Int) (x : X) : Prop :=
  ∀ y, f x ≤ f y

theorem groundLabels_iff_minimizers {X : Type} (cost : X → Int)
    (scale offset : Int) (positive : 0 < scale) (x : X) :
    Minimizes (fun y => scale * cost y + offset) x ↔ Minimizes cost x := by
  unfold Minimizes
  simp only [Int.add_le_add_iff_right]
  constructor
  · intro h y
    exact Int.le_of_mul_le_mul_left (h y) positive
  · intro h y
    exact Int.mul_le_mul_of_nonneg_left (h y) (by omega)

/-- N·H(k/N) for diagonal energies `h0`, `h1` at step `k` of `n`. -/
def interp (n k : Nat) (h0 h1 : Int) : Int := (n - k : Nat) * h0 + (k : Int) * h1

theorem interp_start (n : Nat) (h0 h1 : Int) : interp n 0 h0 h1 = n * h0 := by
  simp [interp]

theorem interp_end (n : Nat) (h0 h1 : Int) : interp n n h0 h1 = n * h1 := by
  simp [interp]

/-- One constraint term (1 − s)² for a row or column sum `s`. -/
def penalty (s : Int) : Int := (1 - s) * (1 - s)

theorem penalty_zero_iff (s : Int) : penalty s = 0 ↔ s = 1 := by
  unfold penalty
  rw [Int.mul_eq_zero]
  constructor
  · intro h; omega
  · intro h; omega

theorem penalty_at_least_one (s : Int) (h : s ≠ 1) : 1 ≤ penalty s := by
  unfold penalty
  rcases Int.lt_or_gt_of_ne (show 1 - s ≠ 0 by omega) with hneg | hpos
  · have := Int.mul_pos (show 0 < -(1 - s) by omega) (show 0 < -(1 - s) by omega)
    rw [Int.neg_mul_neg] at this
    omega
  · have := Int.mul_pos hpos hpos
    omega

/-- With weight A > 0, a violated constraint costs at least A. -/
theorem violation_costs_A (a s : Int) (ha : 0 < a) (h : s ≠ 1) : a ≤ a * penalty s := by
  have h1 := penalty_at_least_one s h
  have := Int.mul_le_mul_of_nonneg_left h1 (show 0 ≤ a by omega)
  omega

#print axioms groundLabels_iff_minimizers
#print axioms penalty_zero_iff
#print axioms violation_costs_A
end AQC
