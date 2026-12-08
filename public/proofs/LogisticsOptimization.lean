import Std

/-! # Logistics optimization: how big is the search space?

1. A round trip through n cities has (n − 1)!/2 distinct tours. For 10
   cities that is 181 440; for 20 cities about 6.1 × 10¹⁶.
2. The standard QUBO encoding for QAOA uses one qubit per (city, position)
   pair: n² qubits, so 100 qubits for 10 cities and 400 for 20.
3. Each extra city multiplies the tours by n, so brute force is hopeless
   and every method, classical or quantum, relies on structure and
   heuristics.

Scope: exact counting. -/
namespace LogisticsOptimization

def fact : Nat → Nat
  | 0 => 1
  | n + 1 => (n + 1) * fact n

def tours (n : Nat) : Nat := fact (n - 1) / 2

theorem ten_cities : tours 10 = 181440 := by decide

theorem twenty_cities : tours 20 = 60822550204416000 := by decide

theorem qubits : 10 * 10 = 100 ∧ 20 * 20 = 400 := by decide

theorem one_more_city : tours 11 = 10 * tours 10 := by decide

#print axioms ten_cities
end LogisticsOptimization
