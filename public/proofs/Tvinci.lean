import Std

/-! # The modular invention marketplace: royalty arithmetic

Prices are kept in whole cents, so every split is exact.

1. A part priced at 3¢ used 100 times in a machine earns its inventor 300¢,
   which is $3.00, as in the founding prompt.
2. A machine's royalties are Σ priceᵢ × countᵢ over its parts. Splitting a
   payment between creator and platform by basis points, with the remainder
   to the creator, never creates or loses a cent.
3. The dashboard examples imply about 0.17¢ per use ($5 721.34 over 3.4
   million builds) and about $6.55 per MWh ($812.77 for 124 MWh).

Scope: exact integer arithmetic. -/
namespace Tvinci

theorem multiplexer_example : 3 * 100 = 300 := by decide

def royalties : List (Nat × Nat) → Nat
  | [] => 0
  | (price, count) :: rest => price * count + royalties rest

/-- A machine with 100 multiplexers at 3¢ and 4 valves at 25¢ owes 400¢. -/
theorem machine_example : royalties [(3, 100), (25, 4)] = 400 := by decide

/-- Platform takes `fee` basis points; the creator gets the rest. -/
def split (amount fee : Nat) : Nat × Nat :=
  (amount * fee / 10000, amount - amount * fee / 10000)

theorem split_conserves (amount fee : Nat) (h : fee ≤ 10000) :
    (split amount fee).1 + (split amount fee).2 = amount := by
  have : amount * fee ≤ amount * 10000 := Nat.mul_le_mul (Nat.le_refl amount) h
  simp only [split]
  omega

/-- 572 134¢ / 3 400 000 uses ≈ 0.168¢; 81 277¢ / 124 MWh ≈ 655¢. -/
theorem dashboard_rates : 572134 * 1000 / 3400000 = 168 ∧ 81277 / 124 = 655 := by decide

#print axioms split_conserves
end Tvinci
