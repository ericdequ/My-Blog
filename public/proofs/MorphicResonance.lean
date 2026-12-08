import Std

/-! # Morphic resonance: what the proposed formula must satisfy

The post models a morphic field as a shift in probability,
  P(E | M) = P(E) + ΔP(M).

1. For P(E | M) to be a probability, the shift must satisfy
   −P(E) ≤ ΔP(M) ≤ 1 − P(E); probabilities are in thousandths here.
2. Evidence: posterior odds = prior odds × likelihood ratio. If the data are
   equally likely with or without the field (ratio 1), belief should not
   move. To support the hypothesis, an experiment must find a ratio above 1
   that ordinary causes cannot explain.

Scope: this checks the bookkeeping of the formula and of Bayesian updating.
It says nothing about whether morphic fields exist. -/
namespace MorphicResonance

/-- Probability in thousandths (0..1000). -/
def valid (p : Int) : Prop := 0 ≤ p ∧ p ≤ 1000

theorem shift_bounds (p dp : Int) (hp : valid p) :
    valid (p + dp) ↔ -p ≤ dp ∧ dp ≤ 1000 - p := by
  unfold valid at *
  omega

/-- Odds as a fraction num/den; multiplying by a likelihood ratio lr/1. -/
def update (num den lr : Nat) : Nat × Nat := (num * lr, den)

theorem no_evidence_no_update (num den : Nat) : update num den 1 = (num, den) := by
  simp [update]

theorem evidence_needed (num den lr : Nat) (h : num > 0) (hlr : lr > 1) :
    (update num den lr).1 > num := by
  simp only [update]
  have : num * 2 ≤ num * lr := Nat.mul_le_mul (Nat.le_refl num) hlr
  omega

#print axioms shift_bounds
end MorphicResonance
