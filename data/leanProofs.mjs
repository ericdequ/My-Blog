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
}

export default leanProofs
