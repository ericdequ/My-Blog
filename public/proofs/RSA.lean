import Std

/-! # RSA: a complete worked example, checked

1. Textbook RSA with p = 61, q = 53: n = 3233, φ(n) = 60 · 52 = 3120,
   e = 17, d = 2753, and e·d = 46 801 = 15 · 3120 + 1, so e·d ≡ 1 (mod φ).
2. Encrypting m = 65 gives c = 65¹⁷ mod 3233 = 2790, and decrypting gives
   2790²⁷⁵³ mod 3233 = 65 back.
3. Decryption undoes encryption for every message: with p = 5, q = 11,
   e = 3, d = 27, all 55 values of m < 55 round-trip exactly.

Scope: exact arithmetic on toy keys. Real keys use primes of 1024+ bits. -/
namespace RSA

theorem keys : 61 * 53 = 3233 ∧ 60 * 52 = 3120 ∧ 17 * 2753 % 3120 = 1 := by decide

theorem encrypt_65 : 65 ^ 17 % 3233 = 2790 := by decide

set_option maxRecDepth 100000 in
theorem decrypt_2790 : 2790 ^ 2753 % 3233 = 65 := by decide

theorem roundtrip_all : ∀ m < 55, (m ^ 3 % 55) ^ 27 % 55 = m := by decide

#print axioms roundtrip_all
end RSA
