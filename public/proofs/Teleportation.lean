import Std

/-! # Quantum teleportation: the correction table

After Alice's Bell measurement with outcome bits (m₁, m₂), Bob's qubit is
X^{m₂} Z^{m₁} |ψ⟩ up to a global phase. He undoes it by applying X^{m₂} and
then Z^{m₁}.

Paulis up to phase form the group (ℤ₂)², written here as a pair of bits
(x, z) meaning X^x Z^z; multiplying Paulis adds the bits mod 2.

1. For every outcome, Bob's correction restores |ψ⟩ (up to phase).
2. The four outcomes need four different corrections, so Alice must send
   both classical bits: teleportation cannot beat light.
3. Without those bits Bob's best guess is right only 1 time in 4.

Scope: Paulis are tracked up to global phase, which is all teleportation
needs; amplitudes are not modelled. -/
namespace Teleportation

/-- X^x Z^z up to phase. -/
structure Pauli where
  x : Bool
  z : Bool
  deriving DecidableEq, Repr

def Pauli.mul (p q : Pauli) : Pauli := ⟨p.x ^^ q.x, p.z ^^ q.z⟩

def I : Pauli := ⟨false, false⟩

/-- What Alice's outcome (m₁, m₂) did to Bob's qubit. -/
def errorOf (m₁ m₂ : Bool) : Pauli := ⟨m₂, m₁⟩

/-- Bob's correction for that outcome. -/
def correction (m₁ m₂ : Bool) : Pauli := ⟨m₂, m₁⟩

theorem correction_restores (m₁ m₂ : Bool) :
    (correction m₁ m₂).mul (errorOf m₁ m₂) = I := by
  cases m₁ <;> cases m₂ <;> decide

/-- Different outcomes need different corrections: both bits matter. -/
theorem corrections_distinct (a₁ a₂ b₁ b₂ : Bool) :
    correction a₁ a₂ = correction b₁ b₂ → a₁ = b₁ ∧ a₂ = b₂ := by
  cases a₁ <;> cases a₂ <;> cases b₁ <;> cases b₂ <;> decide

/-- Any fixed guess `g` is the right correction for exactly 1 of 4 outcomes. -/
theorem blind_guess_one_in_four (g : Pauli) :
    ([(false, false), (false, true), (true, false), (true, true)].filter
      fun o => correction o.1 o.2 = g).length = 1 := by
  obtain ⟨x, z⟩ := g
  cases x <;> cases z <;> decide

#print axioms correction_restores
end Teleportation
