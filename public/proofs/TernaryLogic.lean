import Std

/-! # Balanced ternary: what a trit really buys

1. Balanced ternary (digits −1, 0, +1) represents every integer from −13 to
   13 with three trits, each exactly once, with no separate sign bit.
2. A trit carries log₂ 3 ≈ 1.585 bits: 3⁵ = 243 lies between 2⁷ and 2⁸, so
   five trits hold between 7 and 8 bits.
3. Radix economy: to count past 729, ternary needs 6 digits × 3 states = 18,
   while binary needs 10 digits × 2 states = 20. Base 3 is the most economical
   whole-number base, because e ≈ 2.718 is the true optimum.

Scope: exact counting; nothing here models qutrit hardware. -/
namespace TernaryLogic

def trits : List Int := [-1, 0, 1]

def value (a b c : Int) : Int := 9 * a + 3 * b + c

def allValues : List Int :=
  trits.flatMap fun a => trits.flatMap fun b => trits.map fun c => value a b c

theorem covers_range : ∀ n ∈ (List.range 27).map (fun k : Nat => (k : Int) - 13), n ∈ allValues := by
  decide

theorem twenty_seven_values : allValues.length = 27 ∧ allValues.Nodup := by decide

theorem five_trits_between_7_and_8_bits : 2 ^ 7 < 3 ^ 5 ∧ 3 ^ 5 < 2 ^ 8 := by decide

theorem radix_economy : 3 ^ 6 = 729 ∧ 2 ^ 9 < 729 ∧ 729 ≤ 2 ^ 10 ∧ 3 * 6 < 2 * 10 := by decide

#print axioms twenty_seven_values
end TernaryLogic
