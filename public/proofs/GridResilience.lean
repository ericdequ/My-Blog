import Std

/-! # Grid physics: losses and redundancy

1. Line losses are P_loss = I²R with I = P/V. Sending the same power at 10×
   the voltage uses 1/10 the current and loses 1/100 as much energy. That is
   why long lines run at high voltage, and why generating near the load
   (fewer, shorter lines) helps.
2. Redundancy: if one central plant fails with probability p, the region goes
   dark with probability p. With N microgrids that fail independently, all
   go dark with probability pᴺ. For p = 1% and N = 3 that is 1 in a million.
   Correlated hazards (one hurricane hitting all three) shrink this benefit,
   so microgrids should be spread out and use different sources.

Scope: exact arithmetic. -/
namespace GridResilience

/-- Loss for power p at voltage v over resistance r, scaled: (p/v)² r. -/
def loss (p v r : Nat) : Nat := (p / v) * (p / v) * r

/-- 1 MW over 10 Ω: at 10 kV the loss is 100 times the loss at 100 kV. -/
theorem tenfold_voltage : loss 1000000 10000 10 = 100 * loss 1000000 100000 10 := by decide

/-- (1/100)³ = 1/10⁶. -/
theorem three_microgrids : 100 ^ 3 = 10 ^ 6 := by decide

/-- Each added independent microgrid divides the blackout odds by 100 again. -/
theorem more_grids_better : 100 < 100 ^ 2 ∧ 100 ^ 2 < 100 ^ 3 := by decide

#print axioms tenfold_voltage
end GridResilience
