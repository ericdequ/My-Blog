import Std

/-! # Chronos, kairos and the arrow of time

1. The arrow of time is statistical. Boltzmann's entropy is S = k_B ln Ω.
   Among 20 coins, "10 heads" can happen in C(20,10) = 184 756 ways but "all
   heads" in just 1, so shuffling drifts toward the mixed state, and going
   back is overwhelmingly unlikely, not impossible.
2. Planck time t_P = √(ħG/c⁵) ≈ 5.39 × 10⁻⁴⁴ s: checked as
   5.39² < ħG/c⁵ × 10⁸⁸ < 5.40² with ħ = 1.0546 × 10⁻³⁴, G = 6.674 × 10⁻¹¹,
   c = 2.998 × 10⁸ (SI units).
3. Clock time (the post's "kairos") is discrete by construction: a day is
   86 400 s and the SI second is 9 192 631 770 caesium oscillations.

Scope: exact arithmetic. Whether time itself is discrete is open. -/
namespace ChronosKairos

def fact : Nat → Nat
  | 0 => 1
  | n + 1 => (n + 1) * fact n

theorem microstates : fact 20 / (fact 10 * fact 10) = 184756 := by decide

theorem planck_time :
    539 ^ 2 * 2998 ^ 5 < 10546 * 6674 * 10 ^ 15 ∧ 10546 * 6674 * 10 ^ 15 < 540 ^ 2 * 2998 ^ 5 := by
  decide

theorem seconds_per_day : 24 * 60 * 60 = 86400 := by decide

#print axioms microstates
end ChronosKairos
