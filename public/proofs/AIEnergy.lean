import Std

/-! # AI energy table: checking every row

Total electricity (kWh) = total queries × electricity per query. The
published totals match per-query figures of 0.00396, 0.00297 and 0.00198 kWh
(3.96, 2.97 and 1.98 Wh), not the rounded 0.0039, 0.0029 and 0.0019.

Totals are checked exactly in units of 10⁻⁵ kWh. Queries per visit are 1, 5
and 10 on 590 million visits. -/
namespace AIEnergy

def total (queries perQuery : Nat) : Nat := queries * perQuery / 100000

theorem visits_to_queries : 590000000 * 5 = 2950000000 ∧ 590000000 * 10 = 5900000000 := by decide

theorem low_efficiency :
    total 590000000 396 = 2336400 ∧ total 2950000000 396 = 11682000 ∧
      total 5900000000 396 = 23364000 := by decide

theorem medium_efficiency :
    total 590000000 297 = 1752300 ∧ total 2950000000 297 = 8761500 ∧
      total 5900000000 297 = 17523000 := by decide

theorem high_efficiency :
    total 590000000 198 = 1168200 ∧ total 2950000000 198 = 5841000 ∧
      total 5900000000 198 = 11682000 := by decide

/-- The rounded per-query values would not reproduce the totals. -/
theorem rounded_values_disagree : total 590000000 390 ≠ 2336400 := by decide

#print axioms low_efficiency
end AIEnergy
