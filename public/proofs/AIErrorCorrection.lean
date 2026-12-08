import Std

/-! # AI-assisted error correction: benchmarking math and wave-encoded embeddings

Part 1, randomized benchmarking.
* RB fits survival P(m) = A·pᵐ + B and reports the error per Clifford
  r = (d − 1)(1 − p)/d with d = 2ⁿ. For one qubit and p = 0.998, r = 0.001.
* Average gate fidelity from process fidelity: F_avg = (d·F_pro + 1)/(d + 1).
  For d = 2 and F_pro = 0.997, F_avg = 0.998.
* Errors compound: at p = 0.99, 100 gates keep 0.99¹⁰⁰ ≈ 0.366 ≈ 1/e.

Part 2, mapping embeddings to waves. An embedding v ∈ ℤ⁴ becomes a waveform
s = H·v whose basis "tones" are the Walsh–Hadamard square waves (rows of H).
They are orthogonal, so:
* Decoding is exact: H·(H·v) = 4v.
* Correlating two waveforms gives 4 × the dot product of the embeddings, so
  similarity search becomes a matched filter (checked for all ±1 vectors).
* Encoding is linear: noise added to the wave adds its own decoded part.

Part 3, acoustic checks.
* Guard band: dimension 4 is reserved (kept 0). Clean signals decode with 0
  there; anything else flags interference.
* Parity tone: a 4-bit checksum (sum mod 16) changes whenever one quantized
  component is corrupted by 1 to 15 steps, so the error is detected.

Scope: integer models. Real systems use sinusoids (the same orthogonality
argument with a DFT) and real-valued embeddings. -/
namespace AIErrorCorrection

/-! ## Randomized benchmarking -/

/-- r = (d−1)(1−p)/d for d = 2, p = 998/1000: 1·2/(2·1000) = 1/1000. -/
theorem rb_error_per_clifford : (2 - 1) * (1000 - 998) * 1000 = 1 * (2 * 1000) := by decide

/-- F_avg = (2·0.997 + 1)/3 = 0.998, scaled by 1000. -/
theorem average_fidelity : (2 * 997 + 1000) = 998 * 3 := by decide

/-- 0.366 < 0.99¹⁰⁰ < 0.367. -/
theorem fidelity_decay :
    366 * 100 ^ 100 < 1000 * 99 ^ 100 ∧ 1000 * 99 ^ 100 < 367 * 100 ^ 100 := by decide

/-! ## Embeddings as waves -/

structure V where
  a : Int
  b : Int
  c : Int
  d : Int
  deriving DecidableEq, Repr

/-- Multiply by the 4×4 Walsh–Hadamard matrix (its own inverse up to 4). -/
def hadamard (v : V) : V :=
  ⟨v.a + v.b + v.c + v.d, v.a - v.b + v.c - v.d, v.a + v.b - v.c - v.d, v.a - v.b - v.c + v.d⟩

def encode := hadamard
def decode := hadamard

def V.add (u v : V) : V := ⟨u.a + v.a, u.b + v.b, u.c + v.c, u.d + v.d⟩
def V.scale (k : Int) (v : V) : V := ⟨k * v.a, k * v.b, k * v.c, k * v.d⟩

theorem roundtrip (v : V) : decode (encode v) = V.scale 4 v := by
  obtain ⟨a, b, c, d⟩ := v
  simp only [decode, encode, hadamard, V.scale, V.mk.injEq]
  omega

theorem linear (u v : V) : encode (u.add v) = (encode u).add (encode v) := by
  obtain ⟨a, b, c, d⟩ := u
  obtain ⟨e, f, g, h⟩ := v
  simp only [encode, hadamard, V.add, V.mk.injEq]
  omega

def dot (u v : V) : Int := u.a * v.a + u.b * v.b + u.c * v.c + u.d * v.d

def pm (x : Bool) : Int := if x then 1 else -1

/-- Matched filter: wave correlation = 4 × embedding similarity, for every pair
of ±1 embeddings (256 cases). -/
theorem correlation_is_similarity (a b c d e f g h : Bool) :
    dot (encode ⟨pm a, pm b, pm c, pm d⟩) (encode ⟨pm e, pm f, pm g, pm h⟩) =
      4 * dot ⟨pm a, pm b, pm c, pm d⟩ ⟨pm e, pm f, pm g, pm h⟩ := by
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> cases f <;> cases g <;> cases h <;>
    decide

/-! ## Acoustic checks -/

/-- Guard band: an embedding with the reserved 4th slot at 0 decodes with 0
there. -/
theorem guard_band_clean (a b c : Int) : (decode (encode ⟨a, b, c, 0⟩)).d = 0 := by
  simp only [decode, encode, hadamard]
  omega

/-- Interference in the reserved tone shows up only in the reserved slot. -/
theorem guard_band_flags (v : V) (n : Int) :
    decode ((encode v).add (encode ⟨0, 0, 0, n⟩)) = (V.scale 4 v).add ⟨0, 0, 0, 4 * n⟩ := by
  obtain ⟨a, b, c, d⟩ := v
  simp only [decode, encode, hadamard, V.add, V.scale, V.mk.injEq]
  omega

/-- Parity tone: corrupting one 4-bit-quantized component by 1..15 steps
changes the checksum sum mod 16. -/
theorem parity_detects (s δ : Nat) (h1 : 0 < δ) (h2 : δ < 16) : (s + δ) % 16 ≠ s % 16 := by
  omega

#print axioms roundtrip
#print axioms correlation_is_similarity
#print axioms parity_detects
end AIErrorCorrection
