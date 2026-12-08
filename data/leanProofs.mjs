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
}

export default leanProofs
