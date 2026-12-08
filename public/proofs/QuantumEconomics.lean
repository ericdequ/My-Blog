import Std

/-! # Quantum economics: checking the growth arithmetic

Figures from McKinsey's Quantum Technology Monitor (2025 and 2026 editions):
quantum computing companies earned more than $1 billion in 2025, possibly
$4.4 billion by 2028; quantum computing revenue could reach $28–72 billion by
2035; and the economic value created for companies could be $1.3–2.7
trillion by 2035.

1. Growing from $1.0B (2025) to $4.4B (2028) means roughly 64% a year:
   1.63³ < 4.4 < 1.64³.
2. Value created for users dwarfs vendor revenue: even the low $1.3T value
   estimate is more than 18 times the high $72B revenue estimate.
3. The 2035 revenue range is wide: the high case is more than 2.5× the low.

Scope: arithmetic only; the forecasts themselves are McKinsey's. -/
namespace QuantumEconomics

theorem implied_cagr : 163 ^ 3 < 44 * 10 ^ 5 ∧ 44 * 10 ^ 5 < 164 ^ 3 := by decide

theorem value_vs_revenue : 1300 > 18 * 72 := by decide

theorem revenue_range_wide : 72 * 10 > 25 * 28 := by decide

#print axioms implied_cagr
end QuantumEconomics
