import Std

/-! # The aux cord: what one shared line can and cannot fix

An "aux cord" carries many signals at once on one analog line. For a quantum
computer that means frequency-multiplexing many qubits' control and readout
signals onto shared cables.

What holds up:
1. Separation is exact. Signals placed on orthogonal channels can be pulled
   apart again with no crosstalk. Checked with 4 Walsh–Hadamard channels:
   decoding returns 4 × each signal.
2. Lines shrink. Today a typical design uses a drive line and a flux line
   per qubit plus 6-way shared readout: 2n + ⌈n/6⌉ lines, which is 2167 for
   1000 qubits. With fixed-frequency qubits (no flux lines) and 8-way
   multiplexed drive and readout, the count is ⌈n/8⌉ + ⌈n/8⌉ = 250, more
   than 8× fewer cables and correspondingly less heat into the fridge.
3. The limit is bandwidth. A 4 GHz band with 50 MHz channel spacing fits at
   most 80 channels on one line.

What does not hold up:
4. Input. A line carrying C bits/s needs at least N·b/C seconds to deliver N
   numbers of b bits. 2³⁰ 16-bit values at 10 Gbit/s take about 1.7 s, so
   loading still grows linearly with the data.
5. Output. By Holevo's bound, n qubits yield at most n classical bits per
   shot. Reading out 2⁵⁰ one-bit values from 50 qubits needs at least
   2⁵⁰/50 ≈ 2.25 × 10¹³ shots.
6. Precision. Estimating a probability to ±ε takes about 1/ε² shots; ε = 10⁻³
   needs 10⁶.

Scope: exact integer arithmetic and an orthogonal-channel model. -/
namespace AuxCord

/-! ## 1. Exact separation -/

structure V where
  a : Int
  b : Int
  c : Int
  d : Int
  deriving DecidableEq, Repr

/-- Mix 4 channels onto one line, or unmix them: the Walsh–Hadamard matrix. -/
def hadamard (v : V) : V :=
  ⟨v.a + v.b + v.c + v.d, v.a - v.b + v.c - v.d, v.a + v.b - v.c - v.d, v.a - v.b - v.c + v.d⟩

theorem channels_separate (v : V) : hadamard (hadamard v) = ⟨4 * v.a, 4 * v.b, 4 * v.c, 4 * v.d⟩ := by
  obtain ⟨a, b, c, d⟩ := v
  simp only [hadamard, V.mk.injEq]
  omega

/-! ## 2–3. Fewer lines, bounded by bandwidth -/

def ceilDiv (n k : Nat) : Nat := (n + k - 1) / k

def linesToday (n : Nat) : Nat := 2 * n + ceilDiv n 6
def linesAuxCord (n : Nat) : Nat := ceilDiv n 8 + ceilDiv n 8

theorem thousand_qubits : linesToday 1000 = 2167 ∧ linesAuxCord 1000 = 250 := by decide

theorem over_eight_times_fewer : 8 * linesAuxCord 1000 < linesToday 1000 := by decide

/-- 4000 MHz of band at 50 MHz spacing. -/
theorem channels_per_line : 4000 / 50 = 80 := by decide

/-! ## 4–6. Limits no cable removes -/

/-- 2³⁰ × 16 bits at 10¹⁰ bit/s: between 1.7 and 1.8 seconds (tenths). -/
theorem loading_time : 17 * 10 ^ 10 < 2 ^ 30 * 16 * 10 ∧ 2 ^ 30 * 16 * 10 < 18 * 10 ^ 10 := by decide

theorem holevo_shots : 2 ^ 50 / 50 = 22517998136852 := by decide

theorem shots_for_precision : (10 ^ 3) * (10 ^ 3) = 10 ^ 6 := by decide

#print axioms channels_separate
#print axioms over_eight_times_fewer
end AuxCord
