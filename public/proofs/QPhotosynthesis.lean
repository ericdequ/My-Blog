import Std

/-! # Photosynthesis: atoms, photons and E = mc²

1. The equation 6CO₂ + 6H₂O → C₆H₁₂O₆ + 6O₂ balances: 6 carbon, 12 hydrogen
   and 18 oxygen atoms on each side. The plant's new mass is made of those
   atoms, taken from air and water.
2. Making one mole of glucose stores about 2870 kJ. By E = mc², that energy
   adds Δm = ΔE/c² ≈ 3.2 × 10⁻¹¹ kg, between 1 and 2 × 10⁻¹⁰ of the
   glucose's 180 g. Light becomes chemical energy, not mass.
3. Per molecule that is 2870/96.485 ≈ 29.7 eV. Photosynthesis needs at least
   48 photons (8 per O₂), and at 680 nm each carries about 1.82 eV, so the
   best-case light-to-chemical efficiency is under 35%.

Scope: exact integer arithmetic on rounded constants. -/
namespace QPhotosynthesis

/-- (C, H, O) counts. -/
def reactants : Nat × Nat × Nat := (6 * 1, 6 * 2 * 1, 6 * 2 + 6 * 1)
def products : Nat × Nat × Nat := (6, 12, 6 + 6 * 2)

theorem equation_balances : reactants = products := by decide

/-- Δm/m = 2.87e6 J / (0.18016 kg × c²) lies between 10⁻¹⁰ and 2 × 10⁻¹⁰. -/
theorem stored_energy_mass_fraction :
    18016 * 89875517873681764 < 287 * 10 ^ 19 ∧
      287 * 10 ^ 19 < 2 * (18016 * 89875517873681764) := by
  decide

/-- 29.7 eV < 2870 kJ/mol ÷ 96.485 kJ/(mol·eV) < 29.8 eV. -/
theorem energy_per_glucose : 297 * 96485 < 2870 * 10 ^ 4 ∧ 2870 * 10 ^ 4 < 298 * 96485 := by
  decide

/-- 29.8 eV < 35% × 48 photons × 1.82 eV. -/
theorem efficiency_below_35_percent : 298 * 10 ^ 3 < 35 * 48 * 182 := by decide

#print axioms stored_energy_mass_fraction
end QPhotosynthesis
