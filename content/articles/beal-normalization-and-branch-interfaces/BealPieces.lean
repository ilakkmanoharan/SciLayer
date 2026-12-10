import FormalConjectures.Wikipedia.BealConjecture

/- Kernel-checked against the exact pinned proposition definition. See check_normalization.sh. -/

namespace BealResearch

def Admissible (n : ℕ) : Prop := n = 4 ∨ (Nat.Prime n ∧ 2 < n)

theorem admissible_gt_two {n : ℕ} (hn : Admissible n) : 2 < n := by
  rcases hn with h | ⟨_, h⟩
  · omega
  · exact h

theorem exists_admissible_dvd (n : ℕ) (hn : 2 < n) :
    ∃ d, Admissible d ∧ d ∣ n := by
  induction n using Nat.strong_induction_on with
  | h n ih =>
    by_cases hfour : 4 ∣ n
    · exact ⟨4, Or.inl rfl, hfour⟩
    have hp := Nat.minFac_prime (n := n) (by omega)
    by_cases htwo : n.minFac = 2
    · have hd : 2 ∣ n := htwo ▸ Nat.minFac_dvd n
      obtain ⟨k, hk⟩ := hd
      have hkgt : 2 < k := by
        by_contra h
        have : k = 2 := by omega
        exact hfour ⟨1, by omega⟩
      obtain ⟨d, had, hd⟩ := ih k (by omega) hkgt
      exact ⟨d, had, dvd_trans hd ⟨2, by omega⟩⟩
    · exact ⟨n.minFac, Or.inr ⟨hp, by have := hp.two_le; omega⟩, Nat.minFac_dvd n⟩

theorem common_exponent_shadow
    {a b c x y z d : ℕ} (ha : a ≠ 0) (hb : b ≠ 0) (hc : c ≠ 0)
    (hflt : FermatLastTheoremFor d)
    (hx : d ∣ x) (hy : d ∣ y) (hz : d ∣ z) :
    a ^ x + b ^ y ≠ c ^ z := by
  obtain ⟨i, rfl⟩ := hx
  obtain ⟨j, rfl⟩ := hy
  obtain ⟨k, rfl⟩ := hz
  simpa only [Nat.mul_comm d, pow_mul] using
    hflt (a ^ i) (b ^ j) (c ^ k) (pow_ne_zero _ ha) (pow_ne_zero _ hb) (pow_ne_zero _ hc)

theorem prime_dvd_all_of_dvd_left_pair
    {p a b c x y z : ℕ} (hp : Nat.Prime p)
    (ha : p ∣ a) (hb : p ∣ b) (hx : x ≠ 0) (hy : y ≠ 0)
    (heq : a ^ x + b ^ y = c ^ z) : p ∣ c := by
  have h : p ∣ c ^ z := heq ▸ dvd_add (dvd_pow ha hx) (dvd_pow hb hy)
  exact hp.dvd_of_dvd_pow h

theorem prime_dvd_all_of_dvd_outer_pair
    {p a b c x y z : ℕ} (hp : Nat.Prime p)
    (ha : p ∣ a) (hc : p ∣ c) (hx : x ≠ 0) (hz : z ≠ 0)
    (heq : a ^ x + b ^ y = c ^ z) : p ∣ b := by
  have hs : p ∣ a ^ x + b ^ y := heq.symm ▸ dvd_pow hc hz
  exact hp.dvd_of_dvd_pow ((Nat.dvd_add_iff_right (dvd_pow ha hx)).mpr hs)

theorem power_shadow {a n d : ℕ} (hd : d ∣ n) :
    ∃ a' : ℕ, (a' ^ d = a ^ n) ∧ (a ≠ 0 → a' ≠ 0) := by
  obtain ⟨k, rfl⟩ := hd
  exact ⟨a ^ k, by rw [← pow_mul, Nat.mul_comm], fun ha => pow_ne_zero _ ha⟩

private theorem positive_finset_gcd {a b c : ℕ} (ha : a ≠ 0) :
    0 < Finset.gcd {a, b, c} id := by
  apply Nat.pos_of_ne_zero
  intro hz
  have hd : Finset.gcd {a, b, c} id ∣ a := Finset.gcd_dvd (by simp)
  exact ha (by simpa [hz] using hd)

theorem common_prime_iff_gcd_gt_one {a b c : ℕ} (ha : a ≠ 0) :
    (∃ p : ℕ, Nat.Prime p ∧ p ∣ a ∧ p ∣ b ∧ p ∣ c) ↔
      1 < Finset.gcd {a, b, c} id := by
  constructor
  · rintro ⟨p, hp, hpa, hpb, hpc⟩
    have hd : p ∣ Finset.gcd {a, b, c} id := by
      apply Finset.dvd_gcd
      intro u hu
      simp only [Finset.mem_insert, Finset.mem_singleton] at hu
      rcases hu with rfl | rfl | rfl
      · exact hpa
      · exact hpb
      · exact hpc
    exact lt_of_lt_of_le hp.one_lt (Nat.le_of_dvd (positive_finset_gcd ha) hd)
  · intro hg
    let g := Finset.gcd {a, b, c} id
    have hg' : 1 < g := hg
    have hp := Nat.minFac_prime (n := g) (by omega)
    have hd := Nat.minFac_dvd g
    have hga : g ∣ a := Finset.gcd_dvd (by simp)
    have hgb : g ∣ b := Finset.gcd_dvd (by simp)
    have hgc : g ∣ c := Finset.gcd_dvd (by simp)
    exact ⟨g.minFac, hp, dvd_trans hd hga, dvd_trans hd hgb, dvd_trans hd hgc⟩

private theorem coprime_of_no_shared_prime {a b : ℕ}
    (h : ∀ p, Nat.Prime p → p ∣ a → p ∣ b → False) : a.Coprime b := by
  change a.gcd b = 1
  by_contra hne
  have hp := Nat.minFac_prime hne
  have hd := Nat.minFac_dvd (a.gcd b)
  exact h _ hp (dvd_trans hd (Nat.gcd_dvd_left a b)) (dvd_trans hd (Nat.gcd_dvd_right a b))

theorem pairwise_of_primitive_power_sum
    {a b c x y z : ℕ} (hx : x ≠ 0) (hy : y ≠ 0) (hz : z ≠ 0)
    (ha : a ≠ 0) (hg : Finset.gcd {a, b, c} id = 1)
    (heq : a ^ x + b ^ y = c ^ z) : a.Coprime b ∧ a.Coprime c ∧ b.Coprime c := by
  have hn (p : ℕ) (hp : Nat.Prime p) (hpa : p ∣ a) (hpb : p ∣ b) (hpc : p ∣ c) :
      False := by
    have hgt := (common_prime_iff_gcd_gt_one (b := b) (c := c) ha).mp
      ⟨p, hp, hpa, hpb, hpc⟩
    omega
  refine ⟨coprime_of_no_shared_prime ?_, coprime_of_no_shared_prime ?_,
    coprime_of_no_shared_prime ?_⟩
  · intro p hp hpa hpb
    exact hn p hp hpa hpb (prime_dvd_all_of_dvd_left_pair hp hpa hpb hx hy heq)
  · intro p hp hpa hpc
    exact hn p hp hpa (prime_dvd_all_of_dvd_outer_pair hp hpa hpc hx hz heq) hpc
  · intro p hp hpb hpc
    have heq' : b ^ y + a ^ x = c ^ z := by simpa only [Nat.add_comm] using heq
    exact hn p hp (prime_dvd_all_of_dvd_outer_pair hp hpb hpc hy hz heq') hpb hpc

def NormalizedBeal : Prop :=
  ∀ {a b c x y z : ℕ}, a ≠ 0 → b ≠ 0 → c ≠ 0 →
    Admissible x → Admissible y → Admissible z →
    a ^ x + b ^ y = c ^ z → 1 < Finset.gcd {a, b, c} id

theorem normalized_beal_iff : NormalizedBeal ↔ BealConjecture.bealConjecture := by
  constructor
  · intro h a b c x y z ha hb hc hx hy hz heq
    obtain ⟨dx, hdx, i, rfl⟩ := exists_admissible_dvd x hx
    obtain ⟨dy, hdy, j, rfl⟩ := exists_admissible_dvd y hy
    obtain ⟨dz, hdz, k, rfl⟩ := exists_admissible_dvd z hz
    have heq' : (a ^ i) ^ dx + (b ^ j) ^ dy = (c ^ k) ^ dz := by
      simpa only [← pow_mul, Nat.mul_comm i dx, Nat.mul_comm j dy, Nat.mul_comm k dz]
        using heq
    let g := Finset.gcd {a ^ i, b ^ j, c ^ k} id
    have hg : 1 < g :=
      h (pow_ne_zero _ ha) (pow_ne_zero _ hb) (pow_ne_zero _ hc) hdx hdy hdz heq'
    have hp := Nat.minFac_prime (n := g) (by omega)
    have hpg := Nat.minFac_dvd g
    have hga : g ∣ a ^ i := Finset.gcd_dvd (by simp)
    have hpa : g.minFac ∣ a := hp.dvd_of_dvd_pow (dvd_trans hpg hga)
    have hgb : g ∣ b ^ j := Finset.gcd_dvd (by simp)
    have hpb : g.minFac ∣ b := hp.dvd_of_dvd_pow (dvd_trans hpg hgb)
    have hgc : g ∣ c ^ k := Finset.gcd_dvd (by simp)
    have hpc : g.minFac ∣ c := hp.dvd_of_dvd_pow (dvd_trans hpg hgc)
    exact (common_prime_iff_gcd_gt_one ha).mp ⟨g.minFac, hp, hpa, hpb, hpc⟩
  · intro h a b c x y z ha hb hc hx hy hz heq
    exact h ha hb hc (admissible_gt_two hx) (admissible_gt_two hy)
      (admissible_gt_two hz) heq

def NormalizedPrimitiveExclusion : Prop :=
  ∀ {a b c x y z : ℕ}, a ≠ 0 → b ≠ 0 → c ≠ 0 →
    Admissible x → Admissible y → Admissible z →
    a.Coprime b → a.Coprime c → b.Coprime c → a ^ x + b ^ y ≠ c ^ z

theorem primitive_exclusion_iff_beal :
    NormalizedPrimitiveExclusion ↔ BealConjecture.bealConjecture := by
  rw [← normalized_beal_iff]
  constructor
  · intro h a b c x y z ha hb hc hx hy hz heq
    by_contra hnot
    have hpos := positive_finset_gcd (b := b) (c := c) ha
    have hgone : Finset.gcd {a, b, c} id = 1 := by omega
    have hx' : x ≠ 0 := by have := admissible_gt_two hx; omega
    have hy' : y ≠ 0 := by have := admissible_gt_two hy; omega
    have hz' : z ≠ 0 := by have := admissible_gt_two hz; omega
    obtain ⟨hab, hac, hbc⟩ := pairwise_of_primitive_power_sum hx' hy' hz' ha hgone heq
    exact h ha hb hc hx hy hz hab hac hbc heq
  · intro h a b c x y z ha hb hc hx hy hz hab _ _ heq
    obtain ⟨p, hp, hpa, hpb, _⟩ :=
      (common_prime_iff_gcd_gt_one ha).mpr (h ha hb hc hx hy hz heq)
    have hd := Nat.dvd_gcd hpa hpb
    change a.gcd b = 1 at hab
    rw [hab] at hd
    exact (not_le_of_gt hp.one_lt) (Nat.le_of_dvd (by decide) hd)

def NoPrimitiveCounterexample (x y z : ℕ) : Prop :=
  ∀ {a b c : ℕ}, a ≠ 0 → b ≠ 0 → c ≠ 0 →
    a ^ x + b ^ y = c ^ z → 1 < Finset.gcd {a, b, c} id

theorem beal_of_signature_branches
    (repeated : ∀ x y z, Admissible x → Admissible y → Admissible z →
      (x = y ∨ x = z ∨ y = z) → NoPrimitiveCounterexample x y z)
    (withFour : ∀ x y z, Admissible x → Admissible y → Admissible z →
      x ≠ y → x ≠ z → y ≠ z →
      (x = 4 ∨ y = 4 ∨ z = 4) → NoPrimitiveCounterexample x y z)
    (oddPrimes : ∀ x y z, Nat.Prime x → Nat.Prime y → Nat.Prime z →
      2 < x → 2 < y → 2 < z →
      x ≠ y → x ≠ z → y ≠ z → NoPrimitiveCounterexample x y z) :
    BealConjecture.bealConjecture := by
  apply normalized_beal_iff.mp
  intro a b c x y z ha hb hc hx hy hz heq
  by_cases hrepeated : x = y ∨ x = z ∨ y = z
  · exact repeated x y z hx hy hz hrepeated ha hb hc heq
  have hxy : x ≠ y := fun h => hrepeated (Or.inl h)
  have hxz : x ≠ z := fun h => hrepeated (Or.inr (Or.inl h))
  have hyz : y ≠ z := fun h => hrepeated (Or.inr (Or.inr h))
  by_cases hfour : x = 4 ∨ y = 4 ∨ z = 4
  · exact withFour x y z hx hy hz hxy hxz hyz hfour ha hb hc heq
  rcases hx with hx | ⟨hpx, hx⟩
  · exact False.elim (hfour (Or.inl hx))
  rcases hy with hy | ⟨hpy, hy⟩
  · exact False.elim (hfour (Or.inr (Or.inl hy)))
  rcases hz with hz | ⟨hpz, hz⟩
  · exact False.elim (hfour (Or.inr (Or.inr hz)))
  exact oddPrimes x y z hpx hpy hpz hx hy hz hxy hxz hyz ha hb hc heq

end BealResearch
