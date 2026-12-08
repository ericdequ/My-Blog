import Std

/-! # Quantum gravity: Planck length, area gap and string levels

1. The Planck length ℓₚ = √(ħG/c³) is between 1.61 and 1.62 × 10⁻³⁵ m:
   checked as 1.61² < ħG/c³ × 10⁷⁰ < 1.62² with ħ = 1.0546 × 10⁻³⁴ J·s,
   G = 6.674 × 10⁻¹¹ m³/(kg·s²), c = 2.998 × 10⁸ m/s.
2. Loop quantum gravity area eigenvalues are 8πγℓₚ² Σ √(j(j+1)) with
   j = k/2. Since j(j+1) = k(k+2)/4 grows with k, the smallest nonzero area
   comes from a single j = ½ link: there is an area gap.
3. Closed bosonic strings obey α′M² = 4(N − 1) for level N, so N = 1 is
   massless, which is where the graviton appears, and N = 0 is the tachyon.

Scope: integer arithmetic on rounded constants and spectra; no dynamics. -/
namespace QuantumGravity

/-- ħG/c³ in units of 10⁻⁷⁴ m², bracketed by 1.61² and 1.62² (×10⁴). -/
theorem planck_length :
    161 * 161 * 2998 ^ 3 < 10546 * 6674 * 10 ^ 7 ∧
      10546 * 6674 * 10 ^ 7 < 162 * 162 * 2998 ^ 3 := by
  decide

/-- 4·j(j+1) for j = k/2. -/
def casimir4 (k : Nat) : Nat := k * (k + 2)

theorem casimir_monotone (k m : Nat) (h : k ≤ m) : casimir4 k ≤ casimir4 m :=
  Nat.mul_le_mul h (by omega)

theorem area_gap (k : Nat) (hk : 1 ≤ k) : casimir4 1 ≤ casimir4 k :=
  casimir_monotone 1 k hk

/-- α′M² for a closed bosonic string at level N. -/
def closedMassSq (n : Int) : Int := 4 * (n - 1)

theorem graviton_massless : closedMassSq 1 = 0 := by decide
theorem ground_state_tachyon : closedMassSq 0 < 0 := by decide

#print axioms planck_length
#print axioms area_gap
end QuantumGravity
