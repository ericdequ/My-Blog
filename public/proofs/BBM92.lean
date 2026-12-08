import Std

/-! # BBM92: sifting and eavesdropper detection

A small model of the BBM92 entanglement-based key distribution protocol.

1. Alice and Bob each pick one of two bases at random; they agree in exactly
   half of the four equally likely cases, so sifting keeps half the pairs.
2. With the |Φ⁺⟩ state, matching bases give identical bits.
3. An intercept-resend eavesdropper who guesses a basis introduces errors in
   exactly a quarter of sifted bits: a 25% QBER.
4. That is far above the ≈11% QBER up to which BBM92 (like BB84) can still
   distil a secret key, so the attack is detected.

Scope: the model counts equally likely cases; it does not model photon loss,
detector noise or general attacks. -/
namespace BBM92

inductive Basis where
  | rect   -- H/V
  | diag   -- ±45°
  deriving DecidableEq, Repr

def bases : List Basis := [.rect, .diag]

/-- Of the 4 equally likely basis pairs, 2 match. -/
theorem sifting_keeps_half :
    ((bases.flatMap fun a => bases.map fun b => (a, b)).filter fun p => p.1 = p.2).length = 2 ∧
      (bases.flatMap fun a => bases.map fun b => (a, b)).length = 4 := by
  decide

/-- |Φ⁺⟩ = (|HH⟩ + |VV⟩)/√2 in the measured basis: Bob's bit equals Alice's. -/
def phiPlusBob (alice : Bool) : Bool := alice

theorem matching_bases_agree (alice : Bool) : phiPlusBob alice = alice := rfl

/-- Intercept-resend: Eve measures in `eve` basis and resends. If she used the
wrong basis, Bob's result is a fair coin `coin`. -/
def bobBit (sifted : Basis) (eve : Basis) (aliceBit coin : Bool) : Bool :=
  if eve = sifted then aliceBit else coin

/-- All equally likely (Eve basis, coin) cases for one sifted bit. -/
def outcomes (sifted : Basis) (aliceBit : Bool) : List Bool :=
  bases.flatMap fun eve => [false, true].map fun coin => bobBit sifted eve aliceBit coin

/-- Exactly 1 of the 4 equally likely cases is an error: QBER = 25%. -/
theorem intercept_resend_qber (sifted : Basis) (aliceBit : Bool) :
    ((outcomes sifted aliceBit).filter fun b => b ≠ aliceBit).length = 1 ∧
      (outcomes sifted aliceBit).length = 4 := by
  cases sifted <;> cases aliceBit <;> decide

/-- 25% is well above the 11% security threshold. -/
theorem attack_detected : 25 > 11 := by decide

#print axioms intercept_resend_qber
end BBM92
