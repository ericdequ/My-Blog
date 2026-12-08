import Std

/-! # Ric OS + Ric Browser monetization: consent and payout invariants

A small model of five commitments from the monetization post.

1. A payout split never creates or loses money, even with integer rounding.
2. The worked examples in the post add up exactly.
3. Only authorized, non-Tier-0 fields are ever disclosed, and a revoked
   contract discloses nothing.
4. Private users get the same core product as users who opt into Earn Mode.
5. When every user stays private, user-data revenue is zero, so the business
   runs on its other streams alone.

Scope: these theorems verify the model in this file, not payment code or law.
Amounts are in cents and shares in basis points (10000 = 100%). -/
namespace RicMonetization

structure Payout where
  user : Nat
  qcs : Nat
  reserve : Nat   -- audit/security reserve or third party; absorbs rounding
  deriving DecidableEq, Repr

def Payout.total (p : Payout) : Nat := p.user + p.qcs + p.reserve

/-- Split `amt` cents with `u` and `q` basis points; the remainder goes to the
reserve, so rounding never leaks money. -/
def pay (amt u q : Nat) : Payout :=
  { user := amt * u / 10000
    qcs := amt * q / 10000
    reserve := amt - amt * u / 10000 - amt * q / 10000 }

theorem pay_conserves (amt u q : Nat) (h : u + q ≤ 10000) : (pay amt u q).total = amt := by
  have h1 : amt * (u + q) ≤ amt * 10000 := Nat.mul_le_mul (Nat.le_refl amt) h
  rw [Nat.mul_add] at h1
  simp only [pay, Payout.total]
  omega

/-! ## The post's worked examples, checked to the cent -/

-- Buyer pays $10: user $8.00, QCS $1.50, reserve $0.50.
theorem buyer_example : pay 1000 8000 1500 = ⟨800, 150, 50⟩ := by decide
-- Researcher pays $25: user $20.00, QCS $4.00, reserve $1.00.
theorem researcher_example : pay 2500 8000 1600 = ⟨2000, 400, 100⟩ := by decide
-- Advertiser pays $0.50 per view: user $0.30, QCS $0.15, publisher $0.05.
theorem advertiser_example : pay 50 6000 3000 = ⟨30, 15, 5⟩ := by decide
-- Referral commission $12: user $4.00, creator $1.00, QCS $7.00.
theorem referral_example : 400 + 100 + 700 = 1200 := rfl
-- Cooperative dividend shares in percent.
theorem cooperative_example : 80 + 12 + 5 + 3 = 100 := rfl

/-! ## Disclosure follows the data contract -/

structure Field where
  name : Nat
  tier : Nat   -- 0 = passwords, keys, government IDs

structure Contract where
  authorized : List Nat
  revoked : Bool

/-- Fields released under contract `c`. -/
def disclose (c : Contract) (profile : List Field) : List Field :=
  profile.filter fun f => decide (c.revoked = false ∧ f.tier ≠ 0 ∧ f.name ∈ c.authorized)

theorem disclose_sound (c : Contract) (profile : List Field) (f : Field)
    (h : f ∈ disclose c profile) :
    f ∈ profile ∧ c.revoked = false ∧ f.tier ≠ 0 ∧ f.name ∈ c.authorized := by
  simp only [disclose, List.mem_filter, decide_eq_true_eq] at h
  exact h

/-- Tier 0 data is never commercially transferable, under any contract. -/
theorem tier0_never_disclosed (c : Contract) (profile : List Field) (f : Field)
    (ht : f.tier = 0) : f ∉ disclose c profile :=
  fun h => (disclose_sound c profile f h).2.2.1 ht

/-- After revocation, nothing further is released. -/
theorem revoked_discloses_nothing (c : Contract) (profile : List Field)
    (hr : c.revoked = true) (f : Field) : f ∉ disclose c profile := by
  intro h
  have := (disclose_sound c profile f h).2.1
  rw [hr] at this
  cases this

/-! ## Privacy is free -/

structure User where
  earnMode : Bool
  prefs : List Nat

/-- Core product quality depends on the user's preferences only. -/
def coreQuality (rankWith : List Nat → Nat) (u : User) : Nat := rankWith u.prefs

theorem quality_parity (rankWith : List Nat → Nat) (u : User) (b : Bool) :
    coreQuality rankWith { u with earnMode := b } = coreQuality rankWith u := rfl

def dataRevenue (fee : Nat) : List User → Nat
  | [] => 0
  | u :: us => (if u.earnMode then fee else 0) + dataRevenue fee us

def revenue (base fee : Nat) (users : List User) : Nat := base + dataRevenue fee users

theorem all_private_data_revenue_zero (fee : Nat) (us : List User)
    (h : ∀ u ∈ us, u.earnMode = false) : dataRevenue fee us = 0 := by
  induction us with
  | nil => rfl
  | cons u us ih =>
    have hu : u.earnMode = false := h u (by simp)
    have hrest := ih (fun v hv => h v (by simp [hv]))
    simp [dataRevenue, hu, hrest]

/-- With every user at maximum privacy, revenue is exactly the non-data streams. -/
theorem earns_without_user_data (base fee : Nat) (us : List User)
    (h : ∀ u ∈ us, u.earnMode = false) : revenue base fee us = base := by
  simp [revenue, all_private_data_revenue_zero fee us h]

#print axioms pay_conserves
#print axioms tier0_never_disclosed
#print axioms earns_without_user_data
end RicMonetization
