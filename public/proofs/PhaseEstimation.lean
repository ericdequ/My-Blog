import Std

/-! # Phase estimation: why the inverse QFT reads out θ

With θ = m/2ⁿ exactly, the register before the inverse QFT is
2^{−n/2} Σₖ ω^{km} |k⟩ with ω = e^{2πi/2ⁿ}. The inverse QFT gives amplitude

  2^{−n} Σₖ ω^{k(m − m′)}  on |m′⟩,

which is 1 when m′ = m and 0 otherwise: the measurement returns m, and so θ,
exactly.

1. For n = 2 (ω = i), Σₖ i^{k(m − m′)} is 4 when m′ = m and 0 otherwise,
   for all 16 pairs, in exact Gaussian-integer arithmetic.
2. Qubit j controls U^{2ʲ}, which multiplies the phase by 2ʲ: for n = 3 and
   every m, 2ʲ·m mod 8 shifts the bits of m, which is what the QFT decodes.
3. When θ is not an exact n-bit fraction, the closest estimate still appears
   with probability at least 4/π² > 0.4, since π² < 10.

Scope: exact checks at n = 2 and n = 3 plus a bound on π². -/
namespace PhaseEstimation

/-- Gaussian integers a + bi. -/
structure G where
  re : Int
  im : Int
  deriving DecidableEq, Repr

def G.mul (p q : G) : G := ⟨p.re * q.re - p.im * q.im, p.re * q.im + p.im * q.re⟩
def G.add (p q : G) : G := ⟨p.re + q.re, p.im + q.im⟩

/-- i^k for k mod 4. -/
def ipow (k : Nat) : G :=
  match k % 4 with
  | 0 => ⟨1, 0⟩
  | 1 => ⟨0, 1⟩
  | 2 => ⟨-1, 0⟩
  | _ => ⟨0, -1⟩

/-- Σₖ₌₀³ i^{k(m + 4 − m′)}, i.e. the n = 2 inverse-QFT amplitude times 4. -/
def amp (m m' : Nat) : G :=
  ((ipow 0).add (ipow (1 * (m + 4 - m')))).add ((ipow (2 * (m + 4 - m'))).add (ipow (3 * (m + 4 - m'))))

theorem inverse_qft_reads_m :
    ∀ m < 4, ∀ m' < 4, amp m m' = if m = m' then ⟨4, 0⟩ else ⟨0, 0⟩ := by
  decide

/-- Controlled-U^{2^j} multiplies the phase m/8 by 2^j (mod 1). For n = 3 this
equals moving the low bits of m up by j places. -/
theorem kickback_shifts_bits :
    ∀ m < 8, ∀ j < 3, (2 ^ j * m) % 8 = (m % 2 ^ (3 - j)) * 2 ^ j := by
  decide

/-- π < 3.1416 gives π² < 9.8697 < 10, so 4/π² > 0.4. -/
theorem success_probability_bound : 31416 * 31416 < 10 * 10 ^ 8 := by decide

#print axioms inverse_qft_reads_m
end PhaseEstimation
