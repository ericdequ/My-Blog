import Std

/-! Companion to the QCS and Ric's Notebook articles on adiabatic computing.
For a final diagonal cost Hamiltonian, assume each candidate's energy is a
positive integer rescaling of its integer objective plus a constant offset.
The ground-state basis labels then coincide exactly with the minimizers.
This statement concerns the endpoint encoding. Runtime, noise and the
probability of preparing a ground state require separate analysis.
-/
namespace AdiabaticEncoding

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

#print axioms groundLabels_iff_minimizers
end AdiabaticEncoding
