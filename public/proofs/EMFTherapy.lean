import Std

/-! # EMF therapy: how strong is the induced field?

A changing magnetic field induces an electric field in tissue. For a circular
path of radius r inside a uniform field, Faraday's law gives
E = (r/2)·dB/dt.

1. TMS (transcranial magnetic stimulation, FDA-cleared for depression):
   dB/dt ≈ 10⁴ T/s and r ≈ 5 cm give E ≈ 250 V/m, above the roughly
   100 V/m needed to fire cortical neurons. That is why it can change brain
   activity.
2. A typical PEMF device at dB/dt ≈ 20 T/s gives E ≈ 0.5 V/m, 500 times
   weaker. It cannot fire neurons; any effect must come from subtler cell
   signalling.
3. Low-frequency fields are non-ionizing. A 50 Hz photon carries about
   2 × 10⁻¹³ eV, more than 10¹³ times too little to ionize a molecule
   (~12.4 eV).

Scope: exact arithmetic; clinical effectiveness is a question for trials. -/
namespace EMFTherapy

/-- E in mV/m = (r in mm / 2) × dB/dt in T/s. -/
def inducedField (rmm dBdt : Nat) : Nat := rmm * dBdt / 2

theorem tms_field : inducedField 50 10000 = 250000 ∧ 250000 > 100 * 1000 := by decide

theorem pemf_field : inducedField 50 20 = 500 ∧ 500 * 500 = 250000 := by decide

/-- 4.1357e-15 eV·s × 50 Hz × 10¹³ < 12.4 eV. -/
theorem non_ionizing : 41357 * 50 < 124 * 10 ^ 5 := by decide

#print axioms tms_field
end EMFTherapy
