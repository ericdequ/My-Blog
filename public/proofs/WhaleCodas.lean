import Std

/-! # The sperm whale "phonetic alphabet": counting codas

Sharma et al. (Nature Communications, 2024) analysed 8 719 codas and found
that each coda combines a rhythm type (18 kinds) and a tempo type (5 kinds),
modulated by rubato and ornamentation.

1. Rhythm × tempo alone gives 18 × 5 = 90 combinations.
2. At least 143 combinations are used frequently, compared with 21 coda types
   previously described for the same clan: about 6.8 times as many (between
   6× and 7×), the "nearly an order of magnitude" the authors report.
3. Combinatorial systems grow multiplicatively: each extra binary feature
   doubles the possible inventory.

Scope: exact arithmetic on the published counts. -/
namespace WhaleCodas

theorem rhythm_times_tempo : 18 * 5 = 90 := by decide

theorem versus_previous : 6 * 21 < 143 ∧ 143 < 7 * 21 := by decide

theorem binary_feature_doubles (n : Nat) : n * 2 = n + n := by omega

#print axioms versus_previous
end WhaleCodas
