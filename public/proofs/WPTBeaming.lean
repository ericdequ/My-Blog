import Std

/-! # Long-range wireless power needs big, focused antennas

1. Far-field beams spread out: received power falls as 1/D² (Friis), so
   doubling the distance quarters it. That is far gentler than the 1/R⁶ of
   coupled coils, which is why long-range systems use microwaves or lasers.
2. Goubau's beam parameter τ = √(AₜAᵣ)/(λD) sets beam efficiency
   η ≈ 1 − e^{−τ²}; τ = 2 gives about 98%. For circular antennas
   τ = π rₜ rᵣ/(λD).
3. Space solar power from geostationary orbit (D = 36 000 km) at 5.8 GHz
   with a 1 km transmitter needs a receiver of radius about 2.37 km (4.7 km
   across) to reach τ ≥ 2: π·500·2370·f ≥ 2·c·D.

Scope: exact integer arithmetic with π > 3.14159 and c = 299 792 458 m/s. -/
namespace WPTBeaming

theorem inverse_square (D : Nat) : (2 * D) ^ 2 = 4 * D ^ 2 := by
  rw [Nat.mul_pow]

/-- π·rₜ·rᵣ·f ≥ 2·c·D with rₜ = 500 m, rᵣ = 2370 m, f = 5.8 GHz,
D = 3.6 × 10⁷ m (π scaled by 10⁵). -/
theorem geo_receiver_size :
    2 * 299792458 * 36 * 10 ^ 6 * 10 ^ 5 ≤ 314159 * 500 * 2370 * 58 * 10 ^ 8 := by decide

#print axioms geo_receiver_size
end WPTBeaming
