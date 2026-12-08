import Std

/-! # Trotterization: why non-commuting terms cost accuracy

The first-order Trotter formula

  e^{−iHt} ≈ (e^{−iH₀Δt} e^{−iH₁Δt})ⁿ,  Δt = t/n,

is exact when H₀ and H₁ commute. Otherwise, expanding to second order,

  e^{A}e^{B} = e^{A+B} + ½[A, B] + (third order),

so each step makes an error of about ½‖[H₀, H₁]‖Δt², and n steps make about
t²‖[H₀, H₁]‖/(2n).

1. The second-order identity AB + A²/2 + B²/2 − (A+B)²/2 = ½(AB − BA),
   doubled to stay in integers, checked on the Pauli matrices A = X, B = Z.
2. X and Z anticommute (XZ = −ZX), so [X, Z] ≠ 0 and Trotter error is real.
3. Diagonal terms commute with each other, so for them the product formula
   is exact (checked on examples).

Scope: concrete 2×2 integer matrices; the general error bound is in the post. -/
namespace Trotterization

structure M where
  a : Int
  b : Int
  c : Int
  d : Int
  deriving DecidableEq, Repr

def M.mul (p q : M) : M :=
  ⟨p.a * q.a + p.b * q.c, p.a * q.b + p.b * q.d, p.c * q.a + p.d * q.c, p.c * q.b + p.d * q.d⟩
def M.add (p q : M) : M := ⟨p.a + q.a, p.b + q.b, p.c + q.c, p.d + q.d⟩
def M.sub (p q : M) : M := ⟨p.a - q.a, p.b - q.b, p.c - q.c, p.d - q.d⟩
def M.neg (p : M) : M := ⟨-p.a, -p.b, -p.c, -p.d⟩

def X : M := ⟨0, 1, 1, 0⟩
def Z : M := ⟨1, 0, 0, -1⟩
def Zero : M := ⟨0, 0, 0, 0⟩

def comm (p q : M) : M := (p.mul q).sub (q.mul p)

theorem x_z_anticommute : X.mul Z = (Z.mul X).neg := by decide

theorem x_z_dont_commute : comm X Z ≠ Zero := by decide

/-- Twice the second-order terms of e^A e^B minus those of e^(A+B):
2AB + A² + B² − (A+B)² equals AB − BA = [A, B]. -/
def secondOrderGap (p q : M) : M :=
  ((((p.mul q).add (p.mul q)).add (p.mul p)).add (q.mul q)).sub ((p.add q).mul (p.add q))

theorem trotter_error_is_commutator : secondOrderGap X Z = comm X Z := by decide

/-- Diagonal (commuting) terms leave no second-order gap: Trotter is exact. -/
theorem diagonal_commute :
    comm Z ⟨2, 0, 0, 5⟩ = Zero ∧ comm ⟨3, 0, 0, -3⟩ ⟨-1, 0, 0, 7⟩ = Zero := by
  decide

#print axioms trotter_error_is_commutator
end Trotterization
