import Std

/-! # Ric OS: vault, consent and evidence invariants

A small model of six commitments from the Ric OS post.

1. The vault unlocks with any two of passphrase, recovery key and authorized
   device, and never with one.
2. An explicit instruction beats every lower kind of evidence, however much of
   it there is.
3. An app receives a value only for the claim, app, purpose and time window
   the entry allows.
4. Entries marked "never share" never appear in a cloud payload.
5. Forgetting a memory removes it and keeps every other one.
6. Identity is revealed only if both people consent.

Scope: these theorems verify the model in this file, not the Ric OS daemon. -/
namespace RicOS

/-! ## Two-of-three recovery -/

def unlocks (pass recovery device : Bool) : Bool :=
  (pass && recovery) || (pass && device) || (recovery && device)

theorem unlock_iff_two (p r d : Bool) :
    unlocks p r d = true ↔ 2 ≤ p.toNat + r.toNat + d.toNat := by
  cases p <;> cases r <;> cases d <;> decide

theorem one_factor_never_unlocks : unlocks true false false = false ∧
    unlocks false true false = false ∧ unlocks false false true = false := by decide

/-! ## Evidence priority -/

inductive Source where
  | explicit     -- explicit instruction
  | confirmed    -- user-confirmed inference
  | repeated     -- repeated behavior
  | temporary    -- temporary context
  | global       -- global statistics
  deriving DecidableEq, Repr

structure Signal where
  src : Source
  val : Bool
  deriving DecidableEq, Repr

def priority : List Source := [.explicit, .confirmed, .repeated, .temporary, .global]

def firstFrom (ss : List Signal) (src : Source) : Option Bool :=
  (ss.find? fun s => s.src == src).map (·.val)

/-- Take the first signal from the highest-priority source present. -/
def resolve (ss : List Signal) : Option Bool := priority.findSome? (firstFrom ss)

theorem explicit_wins (ss : List Signal) (s : Signal)
    (h : ss.find? (fun s => s.src == .explicit) = some s) : resolve ss = some s.val := by
  simp [resolve, priority, List.findSome?, firstFrom, h]

theorem find_explicit_after (lower : List Signal) (e : Signal) (he : e.src = .explicit)
    (hl : ∀ s ∈ lower, s.src ≠ .explicit) :
    (lower ++ [e]).find? (fun s => s.src == .explicit) = some e := by
  induction lower with
  | nil => simp [List.find?, he]
  | cons s rest ih =>
    have hs : s.src ≠ .explicit := hl s (by simp)
    have hb : (s.src == Source.explicit) = false := by simp [hs]
    have hr : ∀ t ∈ rest, t.src ≠ .explicit := fun t ht => hl t (by simp [ht])
    simp [List.find?, hb, ih hr]

/-- An explicit correction overrides any amount of lower-level evidence. -/
theorem explicit_overrides (lower : List Signal) (v : Bool)
    (hl : ∀ s ∈ lower, s.src ≠ .explicit) :
    resolve (lower ++ [⟨.explicit, v⟩]) = some v :=
  explicit_wins _ _ (find_explicit_after lower _ rfl hl)

/-- Even `n` repeated behaviors pointing the other way lose. -/
theorem explicit_beats_habit (n : Nat) (v : Bool) :
    resolve (List.replicate n ⟨.repeated, !v⟩ ++ [⟨.explicit, v⟩]) = some v :=
  explicit_overrides _ v fun s hs => by
    rw [List.eq_of_mem_replicate hs]
    simp

/-! ## Scoped claims -/

inductive Purpose where
  | personalization
  | advertising
  | insurance
  | employment
  deriving DecidableEq, Repr

structure Entry where
  key : Nat
  value : Nat
  apps : List Nat
  prohibited : List Purpose
  expires : Nat
  cloud : Bool   -- false = cloudSharing "never"

/-- An app asks for one claim and gets one scoped value, never the vault. -/
def query (vault : List Entry) (app : Nat) (purpose : Purpose) (now key : Nat) :
    Option Nat :=
  (vault.find? fun e =>
    decide (e.key = key ∧ app ∈ e.apps ∧ purpose ∉ e.prohibited ∧ now < e.expires)).map
    (·.value)

theorem query_sound (vault : List Entry) (app : Nat) (purpose : Purpose) (now key v : Nat)
    (h : query vault app purpose now key = some v) :
    ∃ e ∈ vault, e.value = v ∧ e.key = key ∧ app ∈ e.apps ∧
      purpose ∉ e.prohibited ∧ now < e.expires := by
  unfold query at h
  cases hf : vault.find? (fun e =>
      decide (e.key = key ∧ app ∈ e.apps ∧ purpose ∉ e.prohibited ∧ now < e.expires)) with
  | none => rw [hf] at h; simp at h
  | some e =>
    rw [hf] at h
    have hv : e.value = v := by simpa using h
    have hp := List.find?_some hf
    simp only [decide_eq_true_eq] at hp
    exact ⟨e, List.mem_of_find?_eq_some hf, hv, hp⟩

/-! ## Cloud payloads and forgetting -/

def cloudPayload (vault : List Entry) : List Entry := vault.filter (·.cloud)

theorem never_shared_stays_local (vault : List Entry) (e : Entry) (h : e.cloud = false) :
    e ∉ cloudPayload vault := fun hm => by
  have hc : e.cloud = true := (List.mem_filter.mp hm).2
  rw [hc] at h
  cases h

def forget (key : Nat) (vault : List Entry) : List Entry :=
  vault.filter fun e => decide (e.key ≠ key)

theorem forget_removes (key : Nat) (vault : List Entry) (e : Entry)
    (h : e ∈ forget key vault) : e.key ≠ key := by
  unfold forget at h
  simpa using (List.mem_filter.mp h).2

theorem forget_keeps_others (key : Nat) (vault : List Entry) (e : Entry)
    (hm : e ∈ vault) (hk : e.key ≠ key) : e ∈ forget key vault :=
  List.mem_filter.mpr ⟨hm, by simpa using hk⟩

/-! ## Mutual consent -/

def reveal (a b : Bool) : Bool := a && b

theorem reveal_needs_both (a b : Bool) : reveal a b = true → a = true ∧ b = true := by
  cases a <;> cases b <;> decide

theorem reveal_symm (a b : Bool) : reveal a b = reveal b a := by
  cases a <;> cases b <;> rfl

#print axioms unlock_iff_two
#print axioms explicit_beats_habit
#print axioms query_sound
#print axioms never_shared_stays_local
end RicOS
