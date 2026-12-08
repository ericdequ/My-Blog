import Std

/-! # Acoustic quantum computing: the temperature check

A mechanical mode of frequency f at temperature T holds on average
n̄ = 1/(e^{hf/kT} − 1) ≈ kT/(hf) thermal phonons. A qubit needs n̄ ≪ 1.

1. A 440 Hz tuning fork at room temperature (300 K) holds about 1.4 × 10¹⁰
   thermal phonons: it is a classical object, not a qubit.
2. A 6 GHz mechanical resonator at 10 mK has hf ≈ 28.8 kT, so
   n̄ ≈ e^{−28.8} ≈ 3 × 10⁻¹³: effectively in its quantum ground state.
   This is how real quantum acoustics experiments work.
3. Encoding two levels as two frequencies is fine, but driving a transition
   needs the frequency matched to the level spacing and a pulse area
   Ωt = π/2 (for a Hadamard-like rotation); frequency alone fixes no gate.

Scope: arithmetic on k = 1.380649 × 10⁻²³ J/K and h = 6.62607 × 10⁻³⁴ J·s. -/
namespace AcousticQuantum

/-- kT/(hf) for 440 Hz at 300 K lies between 1.4 and 1.5 × 10¹⁰:
k·300 vs 1.4e10·h·440, all scaled to integers. -/
theorem tuning_fork_is_classical :
    14 * 662607 * 440 < 10 * 1380649 * 300 ∧
      10 * 1380649 * 300 < 15 * 662607 * 440 := by
  decide

/-- hf/kT for 6 GHz at 10 mK exceeds 28: h·6e9 > 28·k·0.01, i.e.
6.62607e-34 × 6e9 > 28 × 1.380649e-23 × 1e-2, scaled by 10³⁶. -/
theorem gigahertz_resonator_is_cold : 662607 * 6 * 10 > 28 * 1380649 := by
  decide

#print axioms tuning_fork_is_classical
end AcousticQuantum
