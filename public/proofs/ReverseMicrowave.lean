import Std

/-! # The reverse microwave: what cooling physics allows

A small model of the laws the reverse microwave post relies on.

1. Newton's law of cooling, dQ/dt = hA(T − T_env): a hotter object loses heat,
   and at ambient temperature the flow stops.
2. Passive cooling never overshoots: if each step removes between none and all
   of the excess temperature, the object ends between ambient and where it began.
3. Stefan–Boltzmann, P = εσA(T⁴ − T_env⁴): an object radiates net heat away
   exactly when it is hotter than its surroundings, so radiation alone can
   never chill a drink below room temperature.
4. An active cooler (Peltier or compressor) rejects more heat than it removes:
   Q_hot = Q_cold + W.
5. With the Carnot bound Q·(T_h − T_c) ≤ W·T_c, no finite work removes heat at
   absolute zero, which is why quantum computers settle for millikelvin.

Scope: these theorems check the algebra of the laws as stated in the post,
with temperatures in kelvin as integers. They do not model a real device. -/
namespace ReverseMicrowave

/-! ## Newton's law of cooling -/

/-- Heat leaving the object per unit time: hA·(T − T_env). -/
def rate (hA T env : Int) : Int := hA * (T - env)

theorem hot_object_loses_heat (hA T env : Int) (h : 0 < hA) (hot : env < T) :
    0 < rate hA T env :=
  Int.mul_pos h (by omega)

theorem no_flow_at_ambient (hA T : Int) : rate hA T T = 0 := by
  simp [rate]

/-! ## Passive cooling never overshoots ambient -/

/-- Excess temperature above ambient after removing each step's amount. -/
def run : Int → List Int → Int
  | d, [] => d
  | d, r :: rs => run (d - r) rs

/-- Newtonian steps: each removes between none and all of the current excess
(`r = k·d` with `0 ≤ k ≤ 1`). -/
def Newtonian : Int → List Int → Prop
  | _, [] => True
  | d, r :: rs => 0 ≤ r ∧ r ≤ d ∧ Newtonian (d - r) rs

theorem passive_cooling_bounded (rs : List Int) :
    ∀ d, 0 ≤ d → Newtonian d rs → 0 ≤ run d rs ∧ run d rs ≤ d := by
  induction rs with
  | nil => intro d hd _; simp only [run] <;> omega
  | cons r rs ih =>
    intro d hd h
    simp only [Newtonian] at h
    obtain ⟨h1, h2, h3⟩ := h
    have := ih (d - r) (by omega) h3
    simp only [run]
    omega

/-! ## Stefan–Boltzmann: radiation only cools toward ambient -/

/-- Net radiation `T⁴ − T_env⁴` is positive exactly when the object is hotter. -/
theorem radiates_iff_hotter (T env : Nat) : env ^ 4 < T ^ 4 ↔ env < T := by
  constructor
  · intro h
    exact Nat.not_le.mp fun hc => absurd h (Nat.not_lt.mpr (Nat.pow_le_pow_left hc 4))
  · intro h
    exact Nat.pow_lt_pow_left h (by decide)

/-- At or below room temperature, an object cannot radiate net heat away. -/
theorem radiation_stops_at_ambient (T env : Nat) (h : T ≤ env) : ¬ env ^ 4 < T ^ 4 :=
  fun hr => absurd ((radiates_iff_hotter T env).mp hr) (Nat.not_lt.mpr h)

/-! ## Active cooling has a price -/

/-- Energy conservation: heat rejected to the room is the heat removed plus the
work. With any work input, the room gets more heat than the drink loses. -/
theorem rejects_more_than_removes (qCold work : Nat) (hw : 0 < work) :
    qCold < qCold + work := by
  omega

/-- Under the Carnot bound `Q·(T_h − T_c) ≤ W·T_c`, no finite work removes a
positive amount of heat at absolute zero. -/
theorem absolute_zero_unreachable (q work tHot : Nat) (hq : 0 < q) (ht : 0 < tHot)
    (carnot : q * (tHot - 0) ≤ work * 0) : False := by
  rw [Nat.sub_zero, Nat.mul_zero] at carnot
  have := Nat.mul_pos hq ht
  omega

#print axioms passive_cooling_bounded
#print axioms radiates_iff_hotter
#print axioms absolute_zero_unreachable
end ReverseMicrowave
