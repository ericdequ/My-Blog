import Std

/-! # Benford's law: checking the numbers

1. The probabilities P(d) = log₁₀(1 + 1/d) sum to exactly 1: the product
   ∏ (d + 1)/d for d = 1..9 telescopes to 10/1, and log₁₀ 10 = 1. Checked as
   2·3·…·10 = 10 × (1·2·…·9).
2. P(1) = log₁₀ 2 is 30.1%: 10^0.301 < 2 < 10^0.302, i.e.
   10³⁰¹ < 2¹⁰⁰⁰ < 10³⁰².
3. P(9) = log₁₀(10/9) is 4.6%: 0.045 < log₁₀(10/9) < 0.046, i.e.
   10⁴⁵ · 9¹⁰⁰⁰ < 10¹⁰⁰⁰ < 10⁴⁶ · 9¹⁰⁰⁰.
4. Powers of two follow the law: of 2¹ … 2¹⁰⁰, exactly 30 start with a 1,
   close to the predicted 30.1.

Scope: exact integer arithmetic. -/
namespace BenfordsLaw

def prod : List Nat → Nat
  | [] => 1
  | x :: xs => x * prod xs

theorem probabilities_sum_to_one :
    prod [2, 3, 4, 5, 6, 7, 8, 9, 10] = 10 * prod [1, 2, 3, 4, 5, 6, 7, 8, 9] := by decide

set_option maxRecDepth 100000 in
theorem leading_one_30_1_percent : 10 ^ 301 < 2 ^ 1000 ∧ 2 ^ 1000 < 10 ^ 302 := by decide

set_option maxRecDepth 100000 in
theorem leading_nine_4_6_percent :
    10 ^ 45 * 9 ^ 1000 < 10 ^ 1000 ∧ 10 ^ 1000 < 10 ^ 46 * 9 ^ 1000 := by decide

/-- Leading digit, using at most `fuel` divisions by 10. -/
def lead : Nat → Nat → Nat
  | 0, n => n
  | fuel + 1, n => if n < 10 then n else lead fuel (n / 10)

theorem powers_of_two :
    ((List.range 100).filter fun k => lead 40 (2 ^ (k + 1)) = 1).length = 30 := by decide

#print axioms probabilities_sum_to_one
end BenfordsLaw
