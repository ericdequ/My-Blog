import Std

/-! # Infinite tokens per second? Checking the ceilings

Can quantum computers generate infinite tokens per second? These theorems
check the physical and logical limits that any computer, quantum or not,
must obey.

1. Sequential decoding. Each token depends on the ones before it, so a
   decoder that accepts at most d + 1 tokens per step (d = speculative
   draft length) makes at most (d + 1)·s tokens in s steps. Speed comes
   from faster steps or longer accepted drafts, never from skipping steps.
2. Readout (Holevo). Measuring n qubits yields at most n bits. A token from
   a 2¹⁷-word vocabulary carries 17 bits, so 1000 qubits measured a million
   times a second can emit at most about 5.9 × 10⁷ tokens per second.
3. Energy (Margolus–Levitin). A system with energy E performs at most
   4E/h elementary operations per second. One kilogram of mass-energy
   (E = mc²) allows between 5.4 and 5.5 × 10⁵⁰ operations per second.
   The bound is linear: twice the energy gives twice the operations, never
   infinitely many.
4. Heat (Landauer). Erasing a bit at 300 K costs at least k_B T ln 2. A
   1 MW budget allows between 3.4 and 3.5 × 10²⁶ irreversible bit
   erasures per second (using 0.6931 < ln 2 < 0.6932).
5. Headroom. Even so, at about 8 × 10¹¹ operations per token (a 400B-
   parameter model), 1 kg's Margolus–Levitin budget would allow over 6 ×
   10³⁸ tokens per second. Enormous, and finite.

Scope: exact integer arithmetic on exact SI constants
(h = 6.62607015 × 10⁻³⁴ J·s, k_B = 1.380649 × 10⁻²³ J/K, c exact). -/
namespace InfiniteTokens

/-! ## 1. Sequential decoding -/

/-- Tokens accepted in each decoding step. -/
def total : List Nat → Nat
  | [] => 0
  | a :: rest => a + total rest

theorem sequential_bound (d : Nat) (steps : List Nat) (h : ∀ a ∈ steps, a ≤ d + 1) :
    total steps ≤ (d + 1) * steps.length := by
  induction steps with
  | nil => simp [total]
  | cons a rest ih =>
    have ha : a ≤ d + 1 := h a (by simp)
    have hr := ih (fun b hb => h b (by simp [hb]))
    simp only [total, List.length_cons, Nat.mul_succ]
    omega

/-! ## 2. Readout -/

/-- 1000 qubits × 10⁶ shots/s ÷ 17 bits per token. -/
theorem holevo_token_ceiling : 1000 * 10 ^ 6 / 17 = 58823529 := by decide

theorem vocab_bits : 2 ^ 17 = 131072 := by decide

/-! ## 3. Energy -/

/-- 4·c²/h per kilogram, between 5.4 and 5.5 × 10⁵⁰ (scaled by 10⁻⁴²). -/
theorem margolus_levitin_per_kg :
    54 * 10 ^ 7 * 662607015 < 4 * 89875517873681764 ∧
      4 * 89875517873681764 < 55 * 10 ^ 7 * 662607015 := by
  decide

/-- Operations per second for energy `e` in units of h/4: linear in e. -/
theorem twice_the_energy (e : Nat) : 4 * (2 * e) = 2 * (4 * e) := by omega

/-! ## 4. Heat -/

/-- 10⁶ W ÷ (k_B · 300 K · ln 2), between 3.4 and 3.5 × 10²⁶ per second. -/
theorem landauer_one_megawatt :
    34 * 1380649 * 300 * 6932 < 10 ^ 14 ∧ 10 ^ 14 < 35 * 1380649 * 300 * 6931 := by
  decide

/-! ## 5. Headroom -/

/-- 5.4 × 10⁵⁰ ops/s ÷ 8 × 10¹¹ ops/token > 6 × 10³⁸ tokens/s. -/
theorem tokens_per_kg : 6 * 10 ^ 38 * (8 * 10 ^ 11) < 54 * 10 ^ 49 := by decide

#print axioms sequential_bound
#print axioms margolus_levitin_per_kg
end InfiniteTokens
