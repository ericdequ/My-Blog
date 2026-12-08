import Std

/-! # The quadratic sieve on N = 1649, step by step

√1649 ≈ 40.6, so try x = 41, 42, 43, … and keep values Q(x) = x² − N that
factor over the small primes {2, 3, 5, 7}:

1. Q(41) = 1681 − 1649 = 32 = 2⁵ and Q(43) = 1849 − 1649 = 200 = 2³·5².
2. Their product 32 · 200 = 6400 = 80² is a perfect square. Over (2, 3, 5, 7)
   the exponent vectors are (5,0,0,0) and (3,0,2,0); mod 2 both are (1,0,0,0),
   so their sum is 0 mod 2. Finding such combinations is the linear-algebra
   step.
3. So (41·43)² ≡ 80² (mod 1649), and 41 · 43 = 1763 ≡ 114 (mod 1649).
4. gcd(114 − 80, 1649) = gcd(34, 1649) = 17, a factor: 1649 = 17 · 97.

Scope: exact arithmetic on this example. -/
namespace QuadraticSieve

theorem smooth_values : 41 ^ 2 - 1649 = 2 ^ 5 ∧ 43 ^ 2 - 1649 = 2 ^ 3 * 5 ^ 2 := by decide

theorem product_is_square : 32 * 200 = 80 ^ 2 := by decide

theorem congruence_of_squares : (41 * 43) % 1649 = 114 ∧ (114 ^ 2) % 1649 = (80 ^ 2) % 1649 := by decide

theorem factor_found : Nat.gcd (114 - 80) 1649 = 17 ∧ 17 * 97 = 1649 := by decide

#print axioms factor_found
end QuadraticSieve
