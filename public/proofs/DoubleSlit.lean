import Std

/-! # The double slit: interference and which-path information

Take equal amplitudes ψ₁ = 1 and ψ₂ = ±1 from the two slits, where the sign
is set by the path difference in half-wavelengths, k:

  ψ₂ = +1 if k is even (crests meet crests), −1 if k is odd.

1. With no which-path record, the screen intensity is |ψ₁ + ψ₂|², which is
   4 at bright fringes and 0 at dark fringes.
2. With a which-path record, the intensities add instead:
   |ψ₁|² + |ψ₂|² = 2 everywhere, and the fringes vanish.
3. Interference only moves light around: averaged over a bright/dark pair, the
   intensity is the same 2 per point. No probability is created or lost.

Scope: real amplitudes ±1 and integer path differences; fringe spacing
Δy = λL/d and the full wavefunction are in the post, not here. -/
namespace DoubleSlit

/-- Amplitude from slit 2 at path difference `k` half-wavelengths. -/
def amp2 (k : Nat) : Int := if k % 2 = 0 then 1 else -1

/-- Intensity with interference: |ψ₁ + ψ₂|². -/
def coherent (k : Nat) : Int := (1 + amp2 k) * (1 + amp2 k)

/-- Intensity once which-path information exists: |ψ₁|² + |ψ₂|². -/
def whichPath (k : Nat) : Int := 1 * 1 + amp2 k * amp2 k

theorem bright_fringe (k : Nat) (h : k % 2 = 0) : coherent k = 4 := by
  simp [coherent, amp2, h]

theorem dark_fringe (k : Nat) (h : k % 2 = 1) : coherent k = 0 := by
  simp [coherent, amp2, h]

theorem no_fringes_with_which_path (k : Nat) : whichPath k = 2 := by
  unfold whichPath amp2
  split <;> decide

theorem interference_conserves (k : Nat) : coherent k + coherent (k + 1) = 2 * whichPath k := by
  unfold coherent whichPath amp2
  by_cases h1 : k % 2 = 0 <;> by_cases h2 : (k + 1) % 2 = 0 <;> simp [h1, h2] <;> omega

#print axioms interference_conserves
end DoubleSlit
