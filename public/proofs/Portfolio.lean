import Std

/-! # Portfolio optimization: the two-asset example, solved exactly

Assets A and B with expected returns 5% and 7%, variances 0.04 and 0.06, and
covariance 0.02. With weight w in A, the portfolio variance is

  σ²(w) = 0.04w² + 0.06(1 − w)² + 2·0.02·w(1 − w).

1. The minimum-variance weight is w* = (σ_B² − σ_AB)/(σ_A² + σ_B² − 2σ_AB) = 2/3,
   with σ² = 1/30, so σ ≈ 18.3%. Checked on a grid w = k/300: scaled by
   100·300², σ² is always at least 300 000, with equality at k = 200.
2. The example's 10% risk limit (σ ≤ 0.1, so σ² ≤ 0.01) can never be met,
   because 1/30 > 1/100. A correct optimizer must report "infeasible".
3. At w* the expected return is (2/3)·5% + (1/3)·7% = 17/3% ≈ 5.67%.

Scope: exact integer arithmetic on the post's numbers. -/
namespace Portfolio

/-- 100·300²·σ²(k/300). -/
def scaledVar (k : Nat) : Nat := 4 * k * k + 6 * (300 - k) * (300 - k) + 4 * k * (300 - k)

set_option maxRecDepth 100000 in
theorem min_variance : ∀ k ≤ 300, 300000 ≤ scaledVar k := by decide

theorem attained_at_two_thirds : scaledVar 200 = 300000 := by decide

/-- σ² = 1/30 exceeds 0.1² = 1/100. -/
theorem risk_limit_infeasible : 1 * 100 > 1 * 30 := by decide

/-- Return in units of 1/3 %: 2·5 + 1·7 = 17. -/
theorem return_at_min_variance : 2 * 5 + 1 * 7 = 17 := by decide

#print axioms min_variance
end Portfolio
