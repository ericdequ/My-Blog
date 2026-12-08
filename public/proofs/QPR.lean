import Std

/-! # Quantum Pack & Route: the math under the hood

1. Bin packing has a simple lower bound: if the items' total volume exceeds
   k bins' worth, no packing fits in k bins, so at least
   ⌈total volume / bin volume⌉ bins are needed. Any solver's answer, quantum
   or classical, can be checked against it.
2. Example: 50 boxes of 0.9 m³ each (45 m³) need at least 2 trucks of
   33 m³, since 45 > 33.
3. QUBO size: routing one vehicle through n stops with one binary variable
   per (stop, position) uses n² variables, so 50 stops already need 2500.
   That is why large instances are split (for example by clustering)
   before going to the annealer.

Scope: exact arithmetic. -/
namespace QPR

/-- If the total volume exceeds k bins' capacity, k bins cannot hold it. -/
theorem volume_lower_bound (total k cap : Nat) (h : k * cap < total) :
    ¬ total ≤ k * cap := by
  omega

/-- Volumes in tenths of a cubic metre: 50 × 9 = 450 > 330 = one truck. -/
theorem two_trucks_needed : 1 * 330 < 50 * 9 ∧ 50 * 9 ≤ 2 * 330 := by decide

theorem qubo_variables : 50 * 50 = 2500 := by decide

#print axioms volume_lower_bound
end QPR
