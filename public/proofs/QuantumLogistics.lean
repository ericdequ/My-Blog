import Std

/-! # Delivery routing: the 199-digit number

1. A driver with 120 stops can visit them in 120! orders, a number with
   exactly 199 digits: 10¹⁹⁸ ≤ 120! < 10¹⁹⁹.
2. UPS reports that its classical ORION routing system saves about 100
   million miles and 10 million gallons of fuel a year, consistent with
   delivery trucks averaging around 10 miles per gallon. Large savings
   already come from classical optimization; quantum methods have to beat
   that baseline.

Scope: exact arithmetic. -/
namespace QuantumLogistics

def fact : Nat → Nat
  | 0 => 1
  | n + 1 => (n + 1) * fact n

theorem one_twenty_stops : 10 ^ 198 ≤ fact 120 ∧ fact 120 < 10 ^ 199 := by decide

theorem orion_consistent : 100000000 / 10000000 = 10 := by decide

#print axioms one_twenty_stops
end QuantumLogistics
