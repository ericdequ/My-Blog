import Std

/-! Decimal digits are listed least significant first. The proof holds even
with leading zeros. Each base-ten place has residue one modulo 3 and 9. -/
namespace DecimalDigits

def value : List (Fin 10) → Nat
  | [] => 0
  | d :: ds => d.val + 10 * value ds

def digitSum : List (Fin 10) → Nat
  | [] => 0
  | d :: ds => d.val + digitSum ds

theorem residues (ds : List (Fin 10)) :
    value ds % 3 = digitSum ds % 3 ∧ value ds % 9 = digitSum ds % 9 := by
  induction ds with
  | nil => decide
  | cons d ds ih =>
    simp only [value, digitSum]
    obtain ⟨h3, h9⟩ := ih
    constructor <;> omega

#print axioms residues
end DecimalDigits
