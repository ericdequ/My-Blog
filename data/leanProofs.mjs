// Machine-checked results shown by <LeanProof id="..." />.
// Each `theorem` must name a declaration in `public/proofs/<file>`; the popout
// lifts that declaration's source out of the file on demand.

const leanProofs = {
  'reverse-microwave': {
    file: 'ReverseMicrowave.lean',
    title: 'Reverse microwave cooling physics',
    scope:
      'These proofs check the algebra of the cooling laws used in the post, with whole-kelvin temperatures. They do not model a real appliance or its materials.',
    claims: [
      {
        theorem: 'hot_object_loses_heat',
        claim:
          'Under Newton’s law of cooling, an object hotter than its surroundings always loses heat.',
      },
      {
        theorem: 'passive_cooling_bounded',
        claim:
          'Passive cooling never overshoots: the object ends between room temperature and where it started.',
      },
      {
        theorem: 'radiates_iff_hotter',
        claim:
          'An object radiates net heat away exactly when it is hotter than its surroundings (Stefan–Boltzmann).',
      },
      {
        theorem: 'radiation_stops_at_ambient',
        claim:
          'So radiation alone can never chill a drink below room temperature; going colder takes a heat pump.',
      },
      {
        theorem: 'rejects_more_than_removes',
        claim: 'Any active cooler dumps more heat into the room than it pulls out of the drink.',
      },
      {
        theorem: 'absolute_zero_unreachable',
        claim:
          'Under the Carnot limit, no finite amount of work removes heat at absolute zero, which is why quantum computers run at millikelvin.',
      },
    ],
  },
  'ric-browser': {
    file: 'RicBrowser.lean',
    title: 'Ric Browser ranking and privacy',
    scope:
      'These proofs check a precise model of the ranking formula and the device upload. They do not check a running browser, and the weights in the post still need to be chosen.',
    claims: [
      {
        theorem: 'score_monotone',
        claim:
          'With non-negative weights, a page that is at least as relevant, personal, trusted, original and in context, and no more manipulative, never scores lower.',
      },
      {
        theorem: 'rank_ignores_bids',
        claim:
          'Changing what any publisher pays leaves the organic ranking exactly the same: payment cannot buy position.',
      },
      {
        theorem: 'rank_ids_ignore_bids',
        claim: 'Read as page ids, the order a user sees is identical whatever the bids.',
      },
      {
        theorem: 'upload_independent_of_history',
        claim:
          'Two devices with different private histories send identical feedback signals; the upload type has no field for history.',
      },
    ],
  },
  'ric-net': {
    file: 'RicNet.lean',
    title: 'Ric Net cache policy and local matching',
    scope:
      'These proofs check a model of one node’s cache and of local re-ranking. They do not check a deployed network, BLAKE3 itself, or the phase 1 hosted setup.',
    claims: [
      {
        theorem: 'origin_only_never_cached',
        claim:
          'Starting from an empty node, no sequence of promotions and evictions ever caches origin-only (copyrighted or paywalled) content.',
      },
      {
        theorem: 'run_keeps_index',
        claim: 'Evicting cached copies never removes a page from the searchable index.',
      },
      {
        theorem: 'localPick_sound',
        claim:
          'Ric OS only returns pages the network offered and that pass the private preference evaluated on the device.',
      },
      {
        theorem: 'localPick_length',
        claim: 'Local picking never returns more results than requested (e.g. 12 of 100).',
      },
      {
        theorem: 'pageId_version_free',
        claim: 'A page’s identity is the same across versions: lineage is separate from version.',
      },
    ],
  },
  'ric-monetization': {
    file: 'RicMonetization.lean',
    title: 'Ric monetization: consent and payouts',
    scope:
      'These proofs check a model of payouts and data contracts in cents and basis points. They are not payment code and do not make any transaction legal.',
    claims: [
      {
        theorem: 'pay_conserves',
        claim:
          'Every payout split adds back to the amount paid, to the cent, even after integer rounding.',
      },
      {
        theorem: 'buyer_example',
        claim: 'The $10 buyer example splits exactly into $8.00, $1.50 and $0.50.',
      },
      {
        theorem: 'tier0_never_disclosed',
        claim:
          'Tier 0 data (passwords, keys, government IDs) is never disclosed under any contract.',
      },
      {
        theorem: 'disclose_sound',
        claim: 'Only fields the contract authorizes are ever released.',
      },
      {
        theorem: 'revoked_discloses_nothing',
        claim: 'Once a contract is revoked, nothing further is released.',
      },
      {
        theorem: 'quality_parity',
        claim: 'Turning Earn Mode on or off does not change core product quality.',
      },
      {
        theorem: 'earns_without_user_data',
        claim:
          'If every user stays fully private, revenue equals the non-data streams: the model does not depend on selling data.',
      },
    ],
  },
  'ric-os': {
    file: 'RicOS.lean',
    title: 'Ric OS vault, consent and evidence',
    scope:
      'These proofs check a model of the vault policy engine. They do not check the daemon, the encryption, or what network metadata can still reveal.',
    claims: [
      {
        theorem: 'unlock_iff_two',
        claim:
          'The vault unlocks exactly when at least two of passphrase, recovery key and authorized device are present.',
      },
      {
        theorem: 'explicit_beats_habit',
        claim:
          'An explicit instruction overrides any number of repeated behaviors pointing the other way.',
      },
      {
        theorem: 'query_sound',
        claim:
          'An app receives a value only for the claim, app, purpose and time window the entry allows.',
      },
      {
        theorem: 'never_shared_stays_local',
        claim: 'Entries marked “never share” never appear in a cloud payload.',
      },
      {
        theorem: 'forget_removes',
        claim: 'Forgetting a memory removes it from the vault.',
      },
      {
        theorem: 'reveal_needs_both',
        claim: 'Identity is revealed only when both people consent.',
      },
    ],
  },
  epr: {
    file: 'EPR.lean',
    title: 'EPR, Bell and the CHSH bound',
    scope:
      'These proofs check the Bell/CHSH counting argument. ER = EPR and the entropy–area relations are physics conjectures and formulas, not formalized here.',
    claims: [
      {
        theorem: 'chsh_run_is_two',
        claim:
          'If measurement outcomes are fixed in advance, every CHSH run gives exactly +2 or −2.',
      },
      {
        theorem: 'local_bound',
        claim: 'So over any number of runs, local hidden variables keep |S| ≤ 2.',
      },
      {
        theorem: 'quantum_beats_local',
        claim:
          'Quantum mechanics reaches S = 2√2, i.e. S² = 8 > 4, which no local model can match.',
      },
    ],
  },
  bbm92: {
    file: 'BBM92.lean',
    title: 'BBM92 sifting and eavesdropper detection',
    scope:
      'These proofs count equally likely cases for one protocol round. They do not model photon loss, detector noise, or the general attacks covered by full security proofs.',
    claims: [
      {
        theorem: 'sifting_keeps_half',
        claim:
          'Alice and Bob pick matching bases in exactly 2 of 4 equally likely cases, so sifting keeps half the pairs.',
      },
      {
        theorem: 'matching_bases_agree',
        claim: 'With |Φ⁺⟩ and matching bases, Bob’s bit always equals Alice’s.',
      },
      {
        theorem: 'intercept_resend_qber',
        claim:
          'An intercept-resend eavesdropper causes errors in exactly 1 of 4 equally likely cases: a 25% QBER.',
      },
      {
        theorem: 'attack_detected',
        claim: '25% is far above the ≈11% threshold, so the attack is detected.',
      },
    ],
  },
  ekert91: {
    file: 'Ekert91.lean',
    title: 'Ekert91 settings and the CHSH test',
    scope:
      'These proofs count setting combinations and check the local CHSH bound. They do not model optics, loss, or finite-sample statistics.',
    claims: [
      {
        theorem: 'two_key_rounds',
        claim:
          'With Alice at 0°/22.5°/45° and Bob at 22.5°/45°/67.5°, exactly 2 of the 9 setting pairs match and make key.',
      },
      {
        theorem: 'four_chsh_rounds',
        claim: 'Exactly 4 setting pairs form the CHSH test.',
      },
      {
        theorem: 'key_and_test_disjoint',
        claim: 'No key round is reused in the Bell test.',
      },
      {
        theorem: 'local_runs_bounded',
        claim:
          'If outcomes are fixed in advance (as by an intercepting Eve), every CHSH run stays within ±2.',
      },
      {
        theorem: 'entangled_violates',
        claim: 'The entangled state gives S = 2√2, so S² = 8 exceeds the local maximum of 4.',
      },
    ],
  },
  teleportation: {
    file: 'Teleportation.lean',
    title: 'Quantum teleportation corrections',
    scope:
      'These proofs track Pauli operators up to global phase, which is all the correction step needs. They do not model amplitudes, noise or fidelity.',
    claims: [
      {
        theorem: 'correction_restores',
        claim:
          'For each of the four Bell outcomes, Bob’s correction X^{m₂} then Z^{m₁} restores the original state.',
      },
      {
        theorem: 'corrections_distinct',
        claim:
          'The four outcomes need four different corrections, so both classical bits are required.',
      },
      {
        theorem: 'blind_guess_one_in_four',
        claim:
          'Without Alice’s bits, any fixed guess is right only 1 time in 4: no faster-than-light signalling.',
      },
    ],
  },
  'quantum-repeaters': {
    file: 'QuantumRepeaters.lean',
    title: 'Fiber loss and entanglement swapping',
    scope:
      'These proofs use whole decibels and segment counts. They do not model memory decoherence, purification, swap errors or timing.',
    claims: [
      {
        theorem: 'loss_100km',
        claim: 'At 0.2 dB/km, 100 km costs 20 dB: two orders of magnitude (1% survives).',
      },
      {
        theorem: 'loss_500km',
        claim: '500 km costs 100 dB: ten orders of magnitude (10⁻¹⁰ survives).',
      },
      {
        theorem: 'segment_50km',
        claim: 'Split into ten 50 km segments, each one loses only one order of magnitude.',
      },
      {
        theorem: 'loss_additive',
        claim: 'Loss in decibels adds up over consecutive spans of fiber.',
      },
      {
        theorem: 'swaps_eq',
        claim: 'Joining n segments into one end-to-end pair takes n − 1 Bell measurements.',
      },
    ],
  },
  'double-slit': {
    file: 'DoubleSlit.lean',
    title: 'Double slit interference',
    scope:
      'These proofs use equal real amplitudes ±1 and whole half-wavelength path differences. Fringe spacing and the full wavefunction are in the post, not formalized.',
    claims: [
      {
        theorem: 'bright_fringe',
        claim:
          'With no which-path record, paths that differ by a whole wavelength add up to a bright fringe (intensity 4).',
      },
      {
        theorem: 'dark_fringe',
        claim: 'Paths that differ by half a wavelength cancel completely (intensity 0).',
      },
      {
        theorem: 'no_fringes_with_which_path',
        claim:
          'Once which-path information exists, intensities add instead, giving a flat 2 with no fringes.',
      },
      {
        theorem: 'interference_conserves',
        claim:
          'Interference only moves light around: a bright plus a dark fringe add up to exactly the no-fringe total.',
      },
    ],
  },
  'observer-effect': {
    file: 'ObserverEffect.lean',
    title: 'Wave–particle duality relation',
    scope:
      'These proofs check Englert’s duality relation for pure two-path states with p in steps of 1/100. They say nothing about consciousness, which is a matter of interpretation.',
    claims: [
      {
        theorem: 'duality',
        claim:
          'Fringe visibility and which-path knowledge always satisfy V² + D² = 1: knowing the path costs the fringes.',
      },
      {
        theorem: 'certain_path_no_fringes',
        claim: 'A certain path (p = 0 or 1) leaves no interference at all.',
      },
      {
        theorem: 'even_split_full_fringes',
        claim: 'An even split (p = ½) gives full fringes and no path information.',
      },
    ],
  },
  qed: {
    file: 'QED.lean',
    title: 'QED’s famous numbers',
    scope:
      'These proofs check arithmetic on rounded physical constants. They do not derive the QED formulas themselves.',
    claims: [
      {
        theorem: 'g2_above',
        claim: 'Schwinger’s α/2π, with α = 1/137.036, is above 0.00116.',
      },
      {
        theorem: 'g2_below',
        claim: '…and below 0.00117, matching the measured anomalous moment ≈ 0.0011597.',
      },
      {
        theorem: 'lamb_shift_energy',
        claim: 'The 1057.8 MHz Lamb shift corresponds to an energy between 4.37 and 4.38 μeV.',
      },
    ],
  },
  'morphic-resonance': {
    file: 'MorphicResonance.lean',
    title: 'Morphic resonance: probability and evidence',
    scope:
      'These proofs check the probability bookkeeping and Bayesian updating. They say nothing about whether morphic fields exist.',
    claims: [
      {
        theorem: 'shift_bounds',
        claim:
          'For P(E|M) = P(E) + ΔP to stay a probability, ΔP must lie between −P(E) and 1 − P(E).',
      },
      {
        theorem: 'no_evidence_no_update',
        claim:
          'If the data are equally likely with or without the field, belief in it should not change.',
      },
      {
        theorem: 'evidence_needed',
        claim:
          'Only a likelihood ratio above 1, data more likely with the field than without, can raise belief in it.',
      },
    ],
  },
  'quantum-gravity': {
    file: 'QuantumGravity.lean',
    title: 'Planck length, area gap and string levels',
    scope:
      'These proofs check arithmetic on rounded constants and simple spectra. They do not test any theory of quantum gravity.',
    claims: [
      {
        theorem: 'planck_length',
        claim: '√(ħG/c³) is between 1.61 and 1.62 × 10⁻³⁵ m.',
      },
      {
        theorem: 'casimir_monotone',
        claim: 'In loop quantum gravity, a link’s area contribution j(j+1) grows with its spin j.',
      },
      {
        theorem: 'area_gap',
        claim:
          'So the smallest nonzero area comes from a single spin-½ link: there is an area gap.',
      },
      {
        theorem: 'graviton_massless',
        claim: 'Closed bosonic strings at level N = 1 are massless, where the graviton appears.',
      },
      {
        theorem: 'ground_state_tachyon',
        claim:
          'The bosonic string’s ground state (N = 0) has negative mass squared: a tachyon, which superstrings remove.',
      },
    ],
  },
  'quantum-relativity': {
    file: 'QuantumRelativity.lean',
    title: 'Time dilation and no-signalling',
    scope:
      'These proofs check exact values at chosen speeds and measurement angles. They do not formalize relativity or quantum mechanics in general.',
    claims: [
      {
        theorem: 'gamma_at_06c',
        claim: 'At 0.6c the Lorentz factor is exactly 5/4.',
      },
      {
        theorem: 'twin_ages_8',
        claim: 'So a traveller at 0.6c for 10 Earth years ages 8 years.',
      },
      {
        theorem: 'gamma_at_08c',
        claim: 'At 0.8c the Lorentz factor is exactly 5/3.',
      },
      {
        theorem: 'gamma_ge_one',
        claim: 'Below light speed, 1 − v²/c² never exceeds 1, so moving clocks never run fast.',
      },
      {
        theorem: 'no_signalling',
        claim:
          'For an entangled singlet, Bob’s chance of “up” is ½ whatever axis Alice measures: entanglement can’t send messages.',
      },
    ],
  },
  vqe: {
    file: 'VQE.lean',
    title: 'The variational principle behind VQE',
    scope:
      'These proofs use whole-number weights and integer energies and assume the trial state has been expanded in the energy eigenbasis.',
    claims: [
      {
        theorem: 'variational',
        claim:
          'A weighted average of energies, each at least E₀, is never below E₀: every VQE energy is an upper bound on the ground state.',
      },
      {
        theorem: 'ground_state_attains',
        claim: 'Putting all the weight on the ground state attains the bound exactly.',
      },
    ],
  },
  aqc: {
    file: 'AQC.lean',
    title: 'Adiabatic encodings and TSP penalties',
    scope:
      'These proofs cover the endpoint encoding and penalty terms. Runtime, the minimum gap and noise need separate analysis.',
    claims: [
      {
        theorem: 'groundLabels_iff_minimizers',
        claim:
          'Rescaling costs by a positive factor and adding an offset leaves the ground states exactly the optimal solutions.',
      },
      {
        theorem: 'interp_start',
        claim: 'The interpolated Hamiltonian starts exactly at H_initial…',
      },
      {
        theorem: 'interp_end',
        claim: '…and ends exactly at H_problem.',
      },
      {
        theorem: 'penalty_zero_iff',
        claim:
          'A TSP constraint term (1 − Σx)² is zero exactly when each city has one slot and each slot one city.',
      },
      {
        theorem: 'violation_costs_A',
        claim:
          'Any constraint violation costs at least A, so with A large enough no invalid tour can win.',
      },
    ],
  },
  trotterization: {
    file: 'Trotterization.lean',
    title: 'Trotter error and commutators',
    scope:
      'These proofs check the second-order identity and commutation facts on concrete 2×2 integer matrices. The general error bound is stated in the post, not formalized.',
    claims: [
      {
        theorem: 'x_z_anticommute',
        claim: 'The Pauli matrices X and Z anticommute: XZ = −ZX.',
      },
      {
        theorem: 'x_z_dont_commute',
        claim:
          'So their commutator is nonzero, and a Hamiltonian with both terms always has Trotter error.',
      },
      {
        theorem: 'trotter_error_is_commutator',
        claim: 'The second-order mismatch between e^A e^B and e^(A+B) is exactly ½[A, B].',
      },
      {
        theorem: 'diagonal_commute',
        claim: 'Diagonal terms commute, so splitting them introduces no error.',
      },
    ],
  },
  'phase-estimation': {
    file: 'PhaseEstimation.lean',
    title: 'Phase estimation readout',
    scope:
      'These proofs check the inverse QFT exactly for 2 qubits and phase kickback for 3 qubits. The general n-qubit analysis is in the post.',
    claims: [
      {
        theorem: 'inverse_qft_reads_m',
        claim:
          'For an exact phase, the inverse QFT puts all the amplitude on the right answer (checked exactly for all 2-qubit cases).',
      },
      {
        theorem: 'kickback_shifts_bits',
        claim:
          'Qubit j controlling U^{2ʲ} multiplies the phase by 2ʲ, shifting its binary digits for the QFT to decode.',
      },
      {
        theorem: 'success_probability_bound',
        claim:
          'Since π² < 10, an inexact phase still yields the nearest estimate with probability above 0.4.',
      },
    ],
  },
  'ternary-logic': {
    file: 'TernaryLogic.lean',
    title: 'Balanced ternary counting',
    scope:
      'These proofs check exact counting facts about ternary digits. They do not model qutrit hardware or any speedup.',
    claims: [
      {
        theorem: 'covers_range',
        claim: 'Three balanced trits (−1, 0, +1) represent every integer from −13 to 13…',
      },
      {
        theorem: 'twenty_seven_values',
        claim: '…each exactly once, with no separate sign bit.',
      },
      {
        theorem: 'five_trits_between_7_and_8_bits',
        claim: 'Five trits hold between 7 and 8 bits of information.',
      },
      {
        theorem: 'radix_economy',
        claim:
          'Counting past 729 costs 18 for ternary versus 20 for binary: base 3 is more economical.',
      },
    ],
  },
  'quantum-simulation': {
    file: 'QuantumSimulation.lean',
    title: 'The cost of classical simulation',
    scope: 'These proofs check exact arithmetic on memory and shot counts.',
    claims: [
      {
        theorem: 'fifty_qubits',
        claim: 'Storing a 50-qubit state takes 2⁵⁰ × 16 bytes ≈ 18 petabytes.',
      },
      {
        theorem: 'one_more_qubit_doubles',
        claim: 'Every extra qubit exactly doubles the memory needed.',
      },
      {
        theorem: 'shots_for_one_percent',
        claim:
          '1% precision needs about 10⁴ measurement shots, and 10× more precision needs 100× more shots.',
      },
    ],
  },
  'ai-error-correction': {
    file: 'AIErrorCorrection.lean',
    title: 'Benchmarking math and wave-encoded embeddings',
    scope:
      'These proofs use integer models: Walsh–Hadamard square waves stand in for sinusoidal tones and embeddings have integer entries. The sinusoidal version follows from the same orthogonality argument with a DFT.',
    claims: [
      {
        theorem: 'rb_error_per_clifford',
        claim: 'For one qubit with RB decay p = 0.998, the error per Clifford is exactly 0.001.',
      },
      {
        theorem: 'average_fidelity',
        claim: 'A process fidelity of 0.997 is an average gate fidelity of 0.998 for one qubit.',
      },
      {
        theorem: 'fidelity_decay',
        claim: 'At p = 0.99, only about 36.6% of the signal survives 100 gates.',
      },
      {
        theorem: 'roundtrip',
        claim: 'Embeddings encoded as orthogonal waves decode back exactly.',
      },
      {
        theorem: 'correlation_is_similarity',
        claim:
          'Correlating two waves gives the embeddings’ dot product: a matched filter does similarity search.',
      },
      {
        theorem: 'linear',
        claim: 'Encoding is linear, so noise added to a wave decodes as its own separate part.',
      },
      {
        theorem: 'guard_band_flags',
        claim:
          'Interference in the reserved guard tone shows up only in the guard slot, where it is detected.',
      },
      {
        theorem: 'parity_detects',
        claim: 'The 4-bit parity tone catches any single coordinate corrupted by 1 to 15 steps.',
      },
    ],
  },
  'acoustic-quantum': {
    file: 'AcousticQuantum.lean',
    title: 'Acoustic qubits: the temperature check',
    scope:
      'These proofs check arithmetic on Boltzmann’s and Planck’s constants. They do not model resonator design or coupling.',
    claims: [
      {
        theorem: 'tuning_fork_is_classical',
        claim:
          'A 440 Hz tuning fork at room temperature holds about 1.4 × 10¹⁰ thermal phonons: it is classical.',
      },
      {
        theorem: 'gigahertz_resonator_is_cold',
        claim: 'A 6 GHz resonator at 10 mK has hf > 28 kT, so it sits in its quantum ground state.',
      },
    ],
  },
  'ai-energy': {
    file: 'AIEnergy.lean',
    title: 'AI electricity table, row by row',
    scope:
      'These proofs check the table’s arithmetic exactly. The underlying per-query estimates come from published outside analyses and are not verified here.',
    claims: [
      {
        theorem: 'visits_to_queries',
        claim:
          '590 million visits at 1, 5 and 10 queries per visit give 0.59, 2.95 and 5.9 billion queries.',
      },
      {
        theorem: 'low_efficiency',
        claim: 'At 3.96 Wh per query, the totals are 2.34, 11.68 and 23.36 million kWh.',
      },
      {
        theorem: 'medium_efficiency',
        claim: 'At 2.97 Wh per query, the totals are 1.75, 8.76 and 17.52 million kWh.',
      },
      {
        theorem: 'high_efficiency',
        claim: 'At 1.98 Wh per query, the totals are 1.17, 5.84 and 11.68 million kWh.',
      },
      {
        theorem: 'rounded_values_disagree',
        claim: 'The previously shown rounded values (e.g. 3.9 Wh) do not reproduce the totals.',
      },
    ],
  },
  'quantum-music': {
    file: 'QuantumMusic.lean',
    title: 'Pitch arithmetic and qubit counting',
    scope:
      'These proofs check exact arithmetic about tuning, MIDI and Grover search counts. They make no claim about quantum hardware for music today.',
    claims: [
      {
        theorem: 'pythagorean_comma',
        claim: 'Twelve pure fifths (3¹²) overshoot seven octaves (2¹⁹): the Pythagorean comma.',
      },
      {
        theorem: 'et_fifth_narrow',
        claim: 'So the equal-tempered fifth is slightly narrow of a pure 3:2.',
      },
      {
        theorem: 'midi_qubits',
        claim: 'Seven qubits index exactly the 128 MIDI notes.',
      },
      {
        theorem: 'grover_calls',
        claim: 'Grover search over a million melodies takes about 804 checks…',
      },
      {
        theorem: 'classical_average',
        claim: '…versus 524,288 on average classically.',
      },
    ],
  },
  'quantum-plants': {
    file: 'QuantumPlants.lean',
    title: 'Quantum sensing numbers for plant biology',
    scope:
      'These proofs check arithmetic on rounded physical constants. They do not test any claim about plant communication.',
    claims: [
      {
        theorem: 'nv_splitting_1uT',
        claim: 'A 1 μT field splits an NV centre’s resonance lines by 56 kHz.',
      },
      {
        theorem: 'p680_photon_energy',
        claim: 'A 680 nm photon, the one photosystem II uses, carries about 1.82 eV.',
      },
      {
        theorem: 'heisenberg_gain',
        claim:
          'With a million spins, entanglement can improve sensing by at most another factor of 1000.',
      },
    ],
  },
  'quantum-economics': {
    file: 'QuantumEconomics.lean',
    title: 'Quantum market growth arithmetic',
    scope:
      'These proofs check arithmetic on McKinsey’s published forecasts. They do not validate the forecasts themselves.',
    claims: [
      {
        theorem: 'implied_cagr',
        claim: 'Growing from $1B (2025) to $4.4B (2028) means about 64% growth per year.',
      },
      {
        theorem: 'value_vs_revenue',
        claim:
          'Even the low $1.3T value estimate is over 18× the high $72B revenue estimate: most of the payoff goes to users.',
      },
      {
        theorem: 'revenue_range_wide',
        claim:
          'The 2035 revenue forecasts span more than a 2.5× range, so treat them as scenarios.',
      },
    ],
  },
  'temperature-time': {
    file: 'TemperatureTime.lean',
    title: 'Temperature, chemistry and time dilation',
    scope:
      'These proofs check arithmetic on rounded physical constants and the symmetry of the proposed formula. They do not test the hypothesis experimentally.',
    claims: [
      {
        theorem: 'hypothesis_symmetric',
        claim:
          'The proposed formula gives the same result 20° hotter and 20° colder, so it can’t explain why hot water dissolves faster.',
      },
      {
        theorem: 'q10_rule',
        claim: 'Chemistry’s rule of thumb, ×2 per 10 °C, makes 60 °C water 16× faster than 20 °C.',
      },
      {
        theorem: 'thermal_dilation_tiny',
        claim:
          'Real thermal time dilation for water at 300 K is only 2–3 × 10⁻¹², and it slows hot clocks.',
      },
    ],
  },
  'chronos-kairos': {
    file: 'ChronosKairos.lean',
    title: 'Entropy, Planck time and clock time',
    scope:
      'These proofs check exact counts and arithmetic on rounded constants. Whether time is fundamentally discrete remains an open question.',
    claims: [
      {
        theorem: 'microstates',
        claim:
          'Twenty coins can show 10 heads in 184,756 ways but all heads in just one: why entropy, and time’s arrow, has a direction.',
      },
      {
        theorem: 'planck_time',
        claim: 'The Planck time √(ħG/c⁵) is about 5.39 × 10⁻⁴⁴ s.',
      },
      {
        theorem: 'seconds_per_day',
        claim: 'A day of clock time is exactly 86,400 seconds.',
      },
    ],
  },
  'plant-time': {
    file: 'PlantTime.lean',
    title: 'Growth rates versus time dilation',
    scope:
      'These proofs check exact arithmetic on published values; they do not model biology or relativity in general.',
    claims: [
      {
        theorem: 'doublings_per_day',
        claim: 'Bacteria doubling every 20 minutes go through 72 doublings a day…',
      },
      {
        theorem: 'one_cell_one_day',
        claim: '…which would turn one cell into about 4.7 × 10²¹: fast biology, not faster time.',
      },
      {
        theorem: 'gps_net',
        claim:
          'GPS clocks gain 45.9 μs/day from gravity and lose 7.2 μs/day from speed: a net +38.7 μs/day.',
      },
    ],
  },
  'time-warping': {
    file: 'TimeWarping.lean',
    title: 'Proper time and molecular speeds',
    scope: 'These proofs check exact arithmetic on rounded constants at chosen speeds.',
    claims: [
      {
        theorem: 'proper_time_06c',
        claim: 'At 0.6c, 10 years for the stationary observer are 8 years on the moving clock.',
      },
      {
        theorem: 'water_vrms',
        claim: 'A water molecule at 300 K moves at about 645 m/s (root-mean-square).',
      },
      {
        theorem: 'far_below_light',
        claim: 'That is under 3 millionths of light speed, so thermal time dilation is negligible.',
      },
    ],
  },
  photosynthesis: {
    file: 'QPhotosynthesis.lean',
    title: 'Photosynthesis: atoms, photons and E = mc²',
    scope:
      'These proofs check exact arithmetic on rounded constants. They do not model the quantum dynamics of light harvesting.',
    claims: [
      {
        theorem: 'equation_balances',
        claim: 'The photosynthesis equation balances: 6 C, 12 H and 18 O atoms on each side.',
      },
      {
        theorem: 'stored_energy_mass_fraction',
        claim:
          'The energy stored in glucose adds only 1–2 × 10⁻¹⁰ of its mass: light becomes bonds, not mass.',
      },
      {
        theorem: 'energy_per_glucose',
        claim: 'Each glucose molecule stores about 29.7 eV.',
      },
      {
        theorem: 'efficiency_below_35_percent',
        claim:
          'With at least 48 red photons per glucose, at most about 35% of the light energy can be stored.',
      },
    ],
  },
  'solar-ac': {
    file: 'SolarAC.lean',
    title: 'How fast sunlight oscillates',
    scope: 'These proofs check exact arithmetic with the speed of light and typical efficiencies.',
    claims: [
      {
        theorem: 'green_light_frequency',
        claim: 'Green light oscillates about 5.45 × 10¹⁴ times per second.',
      },
      {
        theorem: 'far_above_grid',
        claim: 'That is over a trillion times the 60 Hz grid: sunlight is not usable AC.',
      },
      {
        theorem: 'system_efficiency',
        claim:
          'A 20% panel with a 97% inverter delivers 19.4%, so dropping the inverter could gain at most 0.6 points.',
      },
    ],
  },
  'wireless-tesla': {
    file: 'WirelessTesla.lean',
    title: 'How fast wireless power fades',
    scope:
      'These proofs check exact arithmetic on the near-field scaling law and global energy figures. The dipole formula itself is taken from standard electromagnetism.',
    claims: [
      {
        theorem: 'double_distance',
        claim: 'Near-field power falls as 1/R⁶: doubling the distance cuts it 64-fold.',
      },
      {
        theorem: 'metre_to_kilometre',
        claim: 'Going from 1 m to 1 km cuts it by a factor of 10¹⁸.',
      },
      {
        theorem: 'atmosphere_too_small',
        claim:
          'The atmosphere’s entire electrical circuit (~250 MW) is under 0.01% of world electricity demand.',
      },
    ],
  },
  'grid-resilience': {
    file: 'GridResilience.lean',
    title: 'Grid losses and microgrid redundancy',
    scope:
      'These proofs check exact arithmetic for idealized cases. Real outages are often correlated, which reduces the redundancy benefit.',
    claims: [
      {
        theorem: 'tenfold_voltage',
        claim: 'Sending the same power at 10× the voltage cuts line losses 100-fold.',
      },
      {
        theorem: 'three_microgrids',
        claim:
          'Three independent microgrids that each fail 1% of the time all fail together only once in a million.',
      },
      {
        theorem: 'more_grids_better',
        claim: 'Each additional independent microgrid divides the blackout odds by another 100.',
      },
    ],
  },
  'wireless-resonance': {
    file: 'WirelessResonance.lean',
    title: 'Resonant wireless power numbers',
    scope:
      'These proofs check exact arithmetic with bounds on π and √101. The efficiency formula is taken from standard coupled-mode theory.',
    claims: [
      {
        theorem: 'qi_band_resonance',
        claim: '10 μH and 100 nF resonate at about 159 kHz, inside the Qi charging band.',
      },
      {
        theorem: 'link_efficiency',
        claim: 'With k = 0.1 and Q = 100 on both coils, the best link efficiency is about 82%.',
      },
      {
        theorem: 'near_field_falloff',
        claim: 'Doubling the gap between coils cuts the delivered power 64-fold.',
      },
    ],
  },
  'wpt-beaming': {
    file: 'WPTBeaming.lean',
    title: 'Beamed power over long distances',
    scope:
      'These proofs check exact arithmetic on the Friis and Goubau relations, which are taken from standard antenna theory.',
    claims: [
      {
        theorem: 'inverse_square',
        claim: 'A focused beam’s received power falls only as 1/D²: doubling distance quarters it.',
      },
      {
        theorem: 'geo_receiver_size',
        claim:
          'Beaming 5.8 GHz power from geostationary orbit with a 1 km transmitter needs a receiver about 4.7 km across for ~98% capture.',
      },
    ],
  },
  'iot-power': {
    file: 'IoTPower.lean',
    title: 'The RF power budget for IoT',
    scope:
      'These proofs check exact arithmetic on the Friis equation with π bounds. Real links lose more to antenna mismatch, obstacles and rectifier efficiency.',
    claims: [
      {
        theorem: 'friis_10m',
        claim:
          'A 1 W, 915 MHz transmitter delivers about 6.8 μW at 10 m: enough for sleepy sensors.',
      },
      {
        theorem: 'node_gap',
        claim: 'A 1 W device, such as a full blockchain node, would need about 147,000 times more.',
      },
      {
        theorem: 'double_distance',
        claim:
          'Received power falls with the square of distance: at twice the range, a quarter of the power.',
      },
    ],
  },
  'emf-therapy': {
    file: 'EMFTherapy.lean',
    title: 'Induced fields in EMF therapy',
    scope:
      'These proofs check Faraday-law arithmetic for typical device settings. Whether a therapy works is a question for clinical trials, not formal proof, and nothing here is medical advice.',
    claims: [
      {
        theorem: 'tms_field',
        claim: 'TMS induces about 250 V/m in the brain, enough to fire neurons (~100 V/m).',
      },
      {
        theorem: 'pemf_field',
        claim: 'A typical PEMF device induces about 0.5 V/m, 500 times weaker.',
      },
      {
        theorem: 'non_ionizing',
        claim:
          'Low-frequency fields are non-ionizing: a 50 Hz photon has 10¹³ times too little energy.',
      },
    ],
  },
  rsa: {
    file: 'RSA.lean',
    title: 'RSA, worked and checked',
    scope:
      'These proofs check exact arithmetic on toy keys. Real RSA keys use primes of 1024 bits or more, and padding schemes not modelled here.',
    claims: [
      {
        theorem: 'keys',
        claim: 'With p = 61 and q = 53, the keys e = 17 and d = 2753 satisfy e·d ≡ 1 mod φ(n).',
      },
      {
        theorem: 'encrypt_65',
        claim: 'Encrypting 65 gives 2790…',
      },
      {
        theorem: 'decrypt_2790',
        claim: '…and decrypting 2790 gives 65 back.',
      },
      {
        theorem: 'roundtrip_all',
        claim:
          'For a toy key with n = 55, decryption recovers every one of the 55 possible messages.',
      },
    ],
  },
  'quadratic-sieve': {
    file: 'QuadraticSieve.lean',
    title: 'The quadratic sieve on 1649',
    scope:
      'These proofs check every arithmetic step of the worked example. They do not analyse the algorithm’s running time.',
    claims: [
      {
        theorem: 'smooth_values',
        claim: '41² − 1649 = 32 = 2⁵ and 43² − 1649 = 200 = 2³·5² are smooth over small primes.',
      },
      {
        theorem: 'product_is_square',
        claim: 'Their product 6400 = 80² is a perfect square.',
      },
      {
        theorem: 'congruence_of_squares',
        claim: 'So (41·43)² ≡ 80² (mod 1649), with 41·43 ≡ 114.',
      },
      {
        theorem: 'factor_found',
        claim: 'gcd(114 − 80, 1649) = 17, revealing 1649 = 17 × 97.',
      },
    ],
  },
  benford: {
    file: 'BenfordsLaw.lean',
    title: "Benford's law, checked",
    scope: 'These proofs check exact integer arithmetic; they do not test any particular dataset.',
    claims: [
      {
        theorem: 'probabilities_sum_to_one',
        claim: 'The nine Benford probabilities add up to exactly 1 (the product telescopes to 10).',
      },
      {
        theorem: 'leading_one_30_1_percent',
        claim: 'The leading digit 1 has probability log₁₀ 2, between 30.1% and 30.2%.',
      },
      {
        theorem: 'leading_nine_4_6_percent',
        claim: 'The leading digit 9 has probability log₁₀(10/9), between 4.5% and 4.6%.',
      },
      {
        theorem: 'powers_of_two',
        claim: 'Of 2¹ through 2¹⁰⁰, exactly 30 start with a 1, close to the predicted 30.1.',
      },
    ],
  },
  'unit-circle': {
    file: 'UnitCircle.lean',
    title: 'Unit circle facts, checked',
    scope:
      'These proofs check exact arithmetic with bounds on π; they do not formalize trigonometric functions.',
    claims: [
      {
        theorem: 'key_points_on_circle',
        claim: 'The 30°, 45° and 60° points all satisfy x² + y² = 1.',
      },
      {
        theorem: 'tree_height',
        claim: 'The tree in the example is between 11.54 and 11.55 m tall.',
      },
      {
        theorem: 'pendulum_period',
        claim: 'A 1 m pendulum has a period of about 2.0 s (T² ≈ 4.02 s²).',
      },
    ],
  },
  portfolio: {
    file: 'Portfolio.lean',
    title: 'The two-asset portfolio, solved exactly',
    scope:
      'These proofs check the post’s two-asset example exactly on a fine grid of weights. They do not model markets or any quantum algorithm.',
    claims: [
      {
        theorem: 'min_variance',
        claim: 'No mix of the two assets has variance below 1/30 (risk ≈ 18.3%).',
      },
      {
        theorem: 'attained_at_two_thirds',
        claim: 'The minimum is reached with 2/3 in asset A and 1/3 in asset B.',
      },
      {
        theorem: 'risk_limit_infeasible',
        claim:
          'So a 10% risk limit is impossible for these assets: an optimizer must report it infeasible.',
      },
      {
        theorem: 'return_at_min_variance',
        claim: 'The minimum-risk portfolio returns 17/3% ≈ 5.67%.',
      },
    ],
  },
  'logistics-optimization': {
    file: 'LogisticsOptimization.lean',
    title: 'The size of routing problems',
    scope:
      'These proofs check exact counts of tours and qubits; they make no claim about algorithm performance.',
    claims: [
      {
        theorem: 'ten_cities',
        claim: 'A round trip through 10 cities has 181,440 possible tours.',
      },
      {
        theorem: 'twenty_cities',
        claim: 'Through 20 cities it has about 6.1 × 10¹⁶.',
      },
      {
        theorem: 'one_more_city',
        claim:
          'Each added city multiplies the count again: 11 cities have 10× as many tours as 10.',
      },
      {
        theorem: 'qubits',
        claim: 'The standard QAOA encoding needs n² qubits: 100 for 10 cities, 400 for 20.',
      },
    ],
  },
  'airline-routing': {
    file: 'AirlineRouting.lean',
    title: 'Why winds matter for routing',
    scope: 'These proofs check exact arithmetic on a sample flight.',
    claims: [
      {
        theorem: 'tailwind',
        claim: 'A 5000 km leg at 900 km/h takes 5 h with a 100 km/h tailwind…',
      },
      {
        theorem: 'headwind',
        claim: '…and 6.25 h with a 100 km/h headwind.',
      },
      {
        theorem: 'headwind_costs_25_percent',
        claim: 'That is 25% more time, and roughly 25% more fuel.',
      },
    ],
  },
  'quantum-logistics': {
    file: 'QuantumLogistics.lean',
    title: 'Delivery routing by the numbers',
    scope: 'These proofs check exact arithmetic; the UPS figures are as reported by UPS.',
    claims: [
      {
        theorem: 'one_twenty_stops',
        claim: 'A route with 120 stops has 120! possible orders, a number with exactly 199 digits.',
      },
      {
        theorem: 'orion_consistent',
        claim:
          'UPS’s reported savings (100M miles, 10M gallons) imply about 10 miles per gallon, consistent with delivery trucks.',
      },
    ],
  },
  'q-navigation': {
    file: 'QNavigation.lean',
    title: 'Quantum navigation numbers',
    scope:
      'These proofs check exact arithmetic on rounded constants for typical sensor parameters.',
    claims: [
      {
        theorem: 'gravity_phase',
        claim:
          'A rubidium atom interferometer with T = 0.1 s sees about 1.58 million radians of phase from Earth’s gravity.',
      },
      {
        theorem: 'classical_drift',
        claim: 'A 10 μg accelerometer bias drifts about 635 m in an hour…',
      },
      {
        theorem: 'quantum_drift_cm',
        claim: '…while a 1000× more stable quantum sensor drifts about 63 cm.',
      },
      {
        theorem: 'light_per_ns',
        claim:
          'Light travels about 30 cm per nanosecond, so each nanosecond of clock error is ~30 cm of range.',
      },
    ],
  },
  qpr: {
    file: 'QPR.lean',
    title: 'Packing bounds and QUBO size',
    scope:
      'These proofs check exact arithmetic and a simple volume bound. They do not evaluate solver performance.',
    claims: [
      {
        theorem: 'volume_lower_bound',
        claim:
          'If items’ total volume exceeds k bins’ capacity, they can’t fit in k bins: a bound every packing answer must respect.',
      },
      {
        theorem: 'two_trucks_needed',
        claim: '50 boxes of 0.9 m³ need at least two 33 m³ trucks.',
      },
      {
        theorem: 'qubo_variables',
        claim: 'Routing 50 stops in the standard QUBO encoding takes 2,500 binary variables.',
      },
    ],
  },
  'whale-codas': {
    file: 'WhaleCodas.lean',
    title: 'Counting sperm whale codas',
    scope:
      'These proofs check arithmetic on the counts published by Sharma et al. (2024). They do not test what the codas mean.',
    claims: [
      {
        theorem: 'rhythm_times_tempo',
        claim: '18 rhythm types × 5 tempo types give 90 rhythm–tempo combinations.',
      },
      {
        theorem: 'versus_previous',
        claim:
          'The 143 frequently used combinations are between 6 and 7 times the 21 types previously described for the clan.',
      },
    ],
  },
  'iot-relationship': {
    file: 'IoTRelationship.lean',
    title: 'Counting device relationships',
    scope: 'These proofs check exact counts for the example sizes in the post.',
    claims: [
      {
        theorem: 'thousand_devices',
        claim: '1,000 devices have 499,500 possible pairwise relationships.',
      },
      {
        theorem: 'sparse_graph',
        claim:
          'With 10 real links each, they have only 5,000 edges, about 1% of the possible pairs.',
      },
      {
        theorem: 'three_hops',
        claim: 'Three hops at 10 links per device can reach up to 1,000 devices.',
      },
    ],
  },
  painters: {
    file: 'Painters.lean',
    title: 'Spacetime interval and Hubble time',
    scope:
      'These proofs check exact arithmetic for a concrete boost and rounded cosmological constants.',
    claims: [
      {
        theorem: 'interval_invariant',
        claim:
          'A Lorentz boost at 3/5 the speed of light leaves the spacetime interval unchanged (checked on a grid of events).',
      },
      {
        theorem: 'hubble_time',
        claim:
          'With H₀ = 70 km/s/Mpc, the Hubble time 1/H₀ is between 13.9 and 14.0 billion years.',
      },
    ],
  },
  tvinci: {
    file: 'Tvinci.lean',
    title: 'Royalty arithmetic for the marketplace',
    scope:
      'These proofs check exact cent arithmetic for royalties and fee splits. They do not model pricing, demand or law.',
    claims: [
      {
        theorem: 'multiplexer_example',
        claim: 'A 3¢ part used 100 times earns its inventor exactly $3.00.',
      },
      {
        theorem: 'machine_example',
        claim: 'A machine’s royalties are the sum over its parts: 100 × 3¢ + 4 × 25¢ = 400¢.',
      },
      {
        theorem: 'split_conserves',
        claim: 'Splitting any payment between platform and creators never creates or loses a cent.',
      },
      {
        theorem: 'dashboard_rates',
        claim: 'The dashboard examples work out to about 0.17¢ per use and $6.55 per MWh.',
      },
    ],
  },
  'aux-cord': {
    file: 'AuxCord.lean',
    title: 'The aux cord and quantum I/O',
    scope:
      'These proofs check an orthogonal-channel model and exact arithmetic for the post’s examples. Real multiplexing also faces drift, crosstalk and amplifier distortion, which are not modelled.',
    claims: [
      {
        theorem: 'channels_separate',
        claim: 'Signals mixed onto one line on orthogonal channels separate back out exactly.',
      },
      {
        theorem: 'thousand_qubits',
        claim:
          'For 1,000 qubits: 2,167 cables in a typical design today versus 250 with 8-way multiplexing and fixed-frequency qubits.',
      },
      {
        theorem: 'over_eight_times_fewer',
        claim: 'That is more than 8× fewer cables into the fridge.',
      },
      {
        theorem: 'channels_per_line',
        claim: 'A 4 GHz band at 50 MHz spacing fits at most 80 channels per line.',
      },
      {
        theorem: 'loading_time',
        claim:
          'But loading 2³⁰ 16-bit numbers at 10 Gbit/s still takes about 1.7 s: input grows linearly with data.',
      },
      {
        theorem: 'holevo_shots',
        claim:
          'And reading 2⁵⁰ one-bit values from 50 qubits needs over 2.25 × 10¹³ shots (Holevo).',
      },
      {
        theorem: 'shots_for_precision',
        claim: 'Three decimal places of precision need about a million shots.',
      },
    ],
  },
  'infinite-tokens': {
    file: 'InfiniteTokens.lean',
    title: 'The real ceilings on tokens per second',
    scope:
      'These proofs check a decoding bound and exact arithmetic on exact SI constants. They bound what physics allows and check the time-dilation loophole’s algebra; they do not predict what hardware will achieve, and the loophole slows your clock rather than speeding up the computer.',
    claims: [
      {
        theorem: 'sequential_bound',
        claim:
          'A decoder that accepts at most d + 1 tokens per step makes at most (d + 1)·s tokens in s steps: tokens can’t be skipped.',
      },
      {
        theorem: 'holevo_token_ceiling',
        claim:
          '1,000 qubits measured a million times a second can emit at most about 59 million 17-bit tokens per second.',
      },
      {
        theorem: 'margolus_levitin_per_kg',
        claim: 'One kilogram of mass-energy allows at most about 5.4 × 10⁵⁰ operations per second.',
      },
      {
        theorem: 'twice_the_energy',
        claim: 'The limit is linear in energy: infinite speed would need infinite energy.',
      },
      {
        theorem: 'landauer_one_megawatt',
        claim:
          'A 1 MW budget at room temperature allows at most about 3.5 × 10²⁶ bit erasures per second.',
      },
      {
        theorem: 'tokens_per_kg',
        claim:
          'Even so, 1 kg could in principle produce over 6 × 10³⁸ tokens per second: finite, but ~35 orders of magnitude above today.',
      },
      {
        theorem: 'hover_speedup',
        claim:
          'Hovering at r = rₛ·n²/(n² − 1) near a black hole slows your clock exactly n-fold, always strictly outside the horizon.',
      },
      {
        theorem: 'unbounded',
        claim:
          'So any target of tokens per second of your time is reachable: unbounded, though never infinite.',
      },
      {
        theorem: 'thousandfold',
        claim: 'At 1.000001 rₛ, 2,522 tokens/s becomes 2.5 million per second of your time.',
      },
      {
        theorem: 'twin_at_099c',
        claim: 'A round trip at 0.99c gives a time dilation factor of about 7.09.',
      },
    ],
  },
  'digit-sum': {
    file: 'DecimalDigits.lean',
    title: 'Digit sums and divisibility by 3 and 9',
    scope:
      'This proof covers every finite list of decimal digits, leading zeros included. It does not cover other bases.',
    claims: [
      {
        theorem: 'residues',
        claim:
          'A number and the sum of its digits always leave the same remainder when divided by 3 and by 9, which is why the divisibility tests work.',
      },
    ],
  },
}

export default leanProofs
