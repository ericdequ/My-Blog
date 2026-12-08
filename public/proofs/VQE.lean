import Std

/-! # VQE: the variational principle

VQE works because of one inequality: for any trial state,

  E(θ) = ⟨ψ(θ)|H|ψ(θ)⟩ ≥ E₀,

the ground-state energy. Writing the trial state in the energy eigenbasis,
E(θ) is a weighted average of eigenvalues Eᵢ with weights |cᵢ|², and an
average can never fall below its smallest term.

1. For any nonnegative weights over energies all at least E_min, the weighted
   sum is at least (total weight) × E_min.
2. Equality holds when all the weight sits on the ground state, so the
   minimum of E(θ) is E₀ exactly when the ansatz can reach the ground state.

Scope: weights are whole numbers (unnormalized |cᵢ|²) and energies integers;
the eigen-decomposition itself is assumed. -/
namespace VQE

/-- Σ wᵢ Eᵢ -/
def expect : List (Nat × Int) → Int
  | [] => 0
  | (w, e) :: r => (w : Int) * e + expect r

/-- Σ wᵢ -/
def weight : List (Nat × Int) → Int
  | [] => 0
  | (w, _) :: r => (w : Int) + weight r

theorem variational (emin : Int) (l : List (Nat × Int)) (h : ∀ p ∈ l, emin ≤ p.2) :
    weight l * emin ≤ expect l := by
  induction l with
  | nil => simp [weight, expect]
  | cons p r ih =>
    obtain ⟨w, e⟩ := p
    have he : emin ≤ e := h (w, e) (by simp)
    have hr := ih (fun q hq => h q (by simp [hq]))
    have k := Int.mul_nonneg (show (0 : Int) ≤ w by omega) (show 0 ≤ e - emin by omega)
    rw [Int.mul_sub] at k
    simp only [weight, expect]
    rw [Int.add_mul]
    omega

/-- All weight on the ground state: the bound is attained. -/
theorem ground_state_attains (w : Nat) (e0 : Int) :
    weight [(w, e0)] * e0 = expect [(w, e0)] := by
  simp [weight, expect]

#print axioms variational
end VQE
