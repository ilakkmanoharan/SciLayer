import Init.Data.Nat.Coprime
import Init.Data.Fin.Lemmas

namespace BealResearch

private theorem residue_sum (m a b x y : Nat) :
    (a ^ x + b ^ y) % m = ((a % m) ^ x + (b % m) ^ y) % m := by
  calc
    (a ^ x + b ^ y) % m = ((a ^ x) % m + (b ^ y) % m) % m :=
      Nat.add_mod _ _ _
    _ = (((a % m) ^ x) % m + ((b % m) ^ y) % m) % m := by
      rw [Nat.pow_mod a x m, Nat.pow_mod b y m]
    _ = ((a % m) ^ x + (b % m) ^ y) % m := (Nat.add_mod _ _ _).symm

private theorem no_sum31_cubic_quintic :
    ∀ a b : Fin 31, (a.val ^ 3 + b.val ^ 5) % 31 ≠ 12 ∧
      (a.val ^ 3 + b.val ^ 5) % 31 ≠ 19 := by decide

theorem signature_3_5_11_mod31 {a b c : Nat} (h : a ^ 3 + b ^ 5 = c ^ 11) :
    c % 31 ≠ 10 ∧ c % 31 ≠ 21 := by
  have hsum := no_sum31_cubic_quintic ⟨a % 31, Nat.mod_lt _ (by decide)⟩
    ⟨b % 31, Nat.mod_lt _ (by decide)⟩
  change ((a % 31) ^ 3 + (b % 31) ^ 5) % 31 ≠ 12 ∧
    ((a % 31) ^ 3 + (b % 31) ^ 5) % 31 ≠ 19 at hsum
  rw [← residue_sum, h, Nat.pow_mod c 11 31] at hsum
  constructor
  · intro hc
    rw [hc] at hsum
    exact hsum.2 rfl
  · intro hc
    rw [hc] at hsum
    exact hsum.1 rfl

theorem signature_3_5_4_mod31 {a b c : Nat} (h : a ^ 3 + b ^ 5 = c ^ 4) :
    c % 31 ≠ 3 ∧ c % 31 ≠ 28 := by
  have hsum := no_sum31_cubic_quintic ⟨a % 31, Nat.mod_lt _ (by decide)⟩
    ⟨b % 31, Nat.mod_lt _ (by decide)⟩
  change ((a % 31) ^ 3 + (b % 31) ^ 5) % 31 ≠ 12 ∧
    ((a % 31) ^ 3 + (b % 31) ^ 5) % 31 ≠ 19 at hsum
  rw [← residue_sum, h, Nat.pow_mod c 4 31] at hsum
  constructor
  · intro hc
    rw [hc] at hsum
    exact hsum.2 rfl
  · intro hc
    rw [hc] at hsum
    exact hsum.2 rfl

set_option maxRecDepth 4096 in
set_option maxHeartbeats 2000000 in
private theorem no_sum67_cubic_eleventh :
    ∀ a b : Fin 67, let r := (a.val ^ 3 + b.val ^ 11) % 67
      ¬ (r = 17 ∨ r = 18 ∨ r = 19 ∨ r = 48 ∨ r = 49 ∨ r = 50) := by decide

theorem signature_3_11_5_mod67 {a b c : Nat} (h : a ^ 3 + b ^ 11 = c ^ 5) :
    ¬ (c % 67 = 4 ∨ c % 67 = 11 ∨ c % 67 = 21 ∨ c % 67 = 46 ∨
      c % 67 = 56 ∨ c % 67 = 63) := by
  have hsum := no_sum67_cubic_eleventh ⟨a % 67, Nat.mod_lt _ (by decide)⟩
    ⟨b % 67, Nat.mod_lt _ (by decide)⟩
  dsimp only at hsum
  rw [← residue_sum, h, Nat.pow_mod c 5 67] at hsum
  rintro (hc | hc | hc | hc | hc | hc) <;> rw [hc] at hsum <;> exact hsum (by decide)

private theorem nonzero_residue_of_coprime {a c m : Nat} (hm : 1 < m)
    (hac : a.Coprime c) (hc : c % m = 0) : a % m ≠ 0 := by
  intro ha
  have hg := Nat.dvd_gcd (Nat.dvd_of_mod_eq_zero ha) (Nat.dvd_of_mod_eq_zero hc)
  change a.gcd c = 1 at hac
  rw [hac] at hg
  have := Nat.le_of_dvd (by decide : 0 < 1) hg
  omega

private theorem zero_sum31_cubic_quintic :
    ∀ a b : Fin 31, a.val ≠ 0 → (a.val ^ 3 + b.val ^ 5) % 31 = 0 →
      a.val ^ 3 % 31 = 1 ∨ a.val ^ 3 % 31 = 30 := by decide

theorem signature_3_5_11_cubic_residue_of_mod31_zero {a b c : Nat}
    (h : a ^ 3 + b ^ 5 = c ^ 11) (hac : a.Coprime c) (hc : c % 31 = 0) :
    a ^ 3 % 31 = 1 ∨ a ^ 3 % 31 = 30 := by
  have hsum : ((a % 31) ^ 3 + (b % 31) ^ 5) % 31 = 0 := by
    rw [← residue_sum, h, Nat.pow_mod c 11 31, hc] <;> decide
  have hr := zero_sum31_cubic_quintic
    ⟨a % 31, Nat.mod_lt _ (by decide)⟩ ⟨b % 31, Nat.mod_lt _ (by decide)⟩
    (nonzero_residue_of_coprime (by decide) hac hc) hsum
  rw [Nat.pow_mod a 3 31]
  exact hr

private theorem zero_sum31_quintic_eleventh :
    ∀ a b : Fin 31, a.val ≠ 0 → (a.val ^ 5 + b.val ^ 11) % 31 = 0 →
      let r := a.val ^ 5 % 31
      r = 1 ∨ r = 5 ∨ r = 6 ∨ r = 25 ∨ r = 26 ∨ r = 30 := by decide

theorem signature_5_11_3_quintic_residue_of_mod31_zero {a b c : Nat}
    (h : a ^ 5 + b ^ 11 = c ^ 3) (hac : a.Coprime c) (hc : c % 31 = 0) :
    let r := a ^ 5 % 31
    r = 1 ∨ r = 5 ∨ r = 6 ∨ r = 25 ∨ r = 26 ∨ r = 30 := by
  have hsum : ((a % 31) ^ 5 + (b % 31) ^ 11) % 31 = 0 := by
    rw [← residue_sum, h, Nat.pow_mod c 3 31, hc] <;> decide
  have hr := zero_sum31_quintic_eleventh
    ⟨a % 31, Nat.mod_lt _ (by decide)⟩ ⟨b % 31, Nat.mod_lt _ (by decide)⟩
    (nonzero_residue_of_coprime (by decide) hac hc) hsum
  dsimp only
  rw [Nat.pow_mod a 5 31]
  exact hr

private theorem fourth_mod16_table :
    ∀ a : Fin 16, a.val ^ 4 % 16 = a.val % 2 := by decide

theorem fourth_mod16 (a : Nat) : a ^ 4 % 16 = a % 2 := by
  rw [Nat.pow_mod a 4 16]
  have h := fourth_mod16_table ⟨a % 16, Nat.mod_lt _ (by decide)⟩
  change (a % 16) ^ 4 % 16 = a % 16 % 2 at h
  omega

theorem high_even_base_power_mod16 {a n : Nat} (ha : a % 2 = 0) (hn : 4 ≤ n) :
    a ^ n % 16 = 0 := by
  have hfour : a ^ 4 % 16 = 0 := (fourth_mod16 a).trans ha
  have hn' : n = 4 + (n - 4) := by omega
  calc
    a ^ n % 16 = (a ^ 4 * a ^ (n - 4)) % 16 := by rw [← Nat.pow_add, ← hn']
    _ = 0 := by rw [Nat.mul_mod, hfour]; simp

private theorem odd_exponent_residue_table :
    ∀ (a : Fin 16) (n : Fin 4) (r : Fin 16), n.val % 2 = 1 →
      (r.val = 1 ∨ r.val = 7 ∨ r.val = 9 ∨ r.val = 15) →
      a.val ^ n.val % 16 = r.val → a.val = r.val := by decide

theorem odd_base_power_period_mod16 {a n : Nat} (ha : a % 2 = 1) :
    a ^ n % 16 = a ^ (n % 4) % 16 := by
  have hfour : a ^ 4 % 16 = 1 := (fourth_mod16 a).trans ha
  calc
    a ^ n % 16 = ((a ^ 4) ^ (n / 4) * a ^ (n % 4)) % 16 := by
      rw [← Nat.pow_mul, ← Nat.pow_add]
      congr 2
      omega
    _ = a ^ (n % 4) % 16 := by
      rw [Nat.mul_mod, Nat.pow_mod (a ^ 4) (n / 4) 16, hfour]
      simp

theorem odd_power_reflects_square_one_mod16 {a n r : Nat}
    (ha : a % 2 = 1) (hn : n % 2 = 1)
    (hr : r = 1 ∨ r = 7 ∨ r = 9 ∨ r = 15) (heq : a ^ n % 16 = r) :
    a % 16 = r := by
  rw [odd_base_power_period_mod16 ha, Nat.pow_mod a (n % 4) 16] at heq
  have hrlt : r < 16 := by omega
  exact odd_exponent_residue_table ⟨a % 16, Nat.mod_lt _ (by decide)⟩
    ⟨n % 4, Nat.mod_lt _ (by decide)⟩ ⟨r, hrlt⟩
    (by change n % 4 % 2 = 1; omega) hr heq

theorem odd_power_reflects_unit_sign_mod16 {a n : Nat}
    (ha : a % 2 = 1) (hn : n % 2 = 1) :
    (a ^ n % 16 = 1 → a % 16 = 1) ∧ (a ^ n % 16 = 15 → a % 16 = 15) :=
  ⟨odd_power_reflects_square_one_mod16 ha hn (Or.inl rfl),
    odd_power_reflects_square_one_mod16 ha hn (Or.inr (Or.inr (Or.inr rfl)))⟩

theorem fourth_right_odd_base_mod16_of_left_even
    {a b w p q : Nat} (ha : a % 2 = 0) (hp : 4 ≤ p)
    (hb : b % 2 = 1) (hq : q % 2 = 1) (hw : w % 2 = 1)
    (heq : a ^ p + b ^ q = w ^ 4) : b % 16 = 1 := by
  apply (odd_power_reflects_unit_sign_mod16 hb hq).1
  have h := congrArg (fun n : Nat => n % 16) heq
  rw [Nat.add_mod, high_even_base_power_mod16 ha hp, fourth_mod16, hw] at h
  simpa using h

theorem fourth_left_odd_base_mod16_of_right_even
    {a b w p q : Nat} (ha : a % 2 = 0) (hp : 4 ≤ p)
    (hb : b % 2 = 1) (hq : q % 2 = 1) (hw : w % 2 = 1)
    (heq : b ^ q + w ^ 4 = a ^ p) : b % 16 = 15 := by
  apply (odd_power_reflects_unit_sign_mod16 hb hq).2
  have h := congrArg (fun n : Nat => n % 16) heq
  rw [Nat.add_mod, high_even_base_power_mod16 ha hp, fourth_mod16, hw] at h
  omega

private theorem cubic_table_mod16 :
    ∀ a : Fin 16, a.val % 4 = 2 → a.val ^ 3 % 16 = 8 := by decide

theorem cubic_mod16_of_two_mod_four {a : Nat} (ha : a % 4 = 2) :
    a ^ 3 % 16 = 8 := by
  rw [Nat.pow_mod a 3 16]
  exact cubic_table_mod16 ⟨a % 16, Nat.mod_lt _ (by decide)⟩
    (by change a % 16 % 4 = 2; omega)

theorem mixed_fourth_cubic_mod16_of_two_mod_four {a b w q : Nat}
    (ha : a % 4 = 2) (hb : b % 2 = 1) (hw : w % 2 = 1) (hq : q % 2 = 1) :
    (a ^ 3 + b ^ q = w ^ 4 → b % 16 = 9) ∧
      (b ^ q + w ^ 4 = a ^ 3 → b % 16 = 7) := by
  have hcube := cubic_mod16_of_two_mod_four ha
  have hfour := (fourth_mod16 w).trans hw
  constructor
  · intro heq
    apply odd_power_reflects_square_one_mod16 hb hq (Or.inr (Or.inr (Or.inl rfl)))
    have h := congrArg (fun n : Nat => n % 16) heq
    rw [Nat.add_mod, hcube, hfour] at h
    omega
  · intro heq
    apply odd_power_reflects_square_one_mod16 hb hq (Or.inr (Or.inl rfl))
    have h := congrArg (fun n : Nat => n % 16) heq
    rw [Nat.add_mod, hcube, hfour] at h
    omega

set_option maxRecDepth 4096 in
set_option maxHeartbeats 2000000 in
private theorem odd_pair_mod16_table :
    ∀ (a b : Fin 16) (p q : Fin 4),
      a.val % 2 = 1 → b.val % 2 = 1 → p.val % 2 = 1 → q.val % 2 = 1 →
      ((a.val ^ p.val + b.val ^ q.val) % 16 = 0 →
        b.val = (16 - a.val ^ (p.val * q.val) % 16) % 16) ∧
      ((a.val ^ p.val) % 16 = (b.val ^ q.val) % 16 →
        b.val = a.val ^ (p.val * q.val) % 16) := by decide

theorem mixed_fourth_mod16_of_even_fourth_base {a b w p q : Nat}
    (ha : a % 2 = 1) (hb : b % 2 = 1) (hw : w % 2 = 0)
    (hp : p % 2 = 1) (hq : q % 2 = 1) :
    (a ^ p + b ^ q = w ^ 4 →
      b % 16 = (16 - (a % 16) ^ ((p % 4) * (q % 4)) % 16) % 16) ∧
    (b ^ q + w ^ 4 = a ^ p →
      b % 16 = (a % 16) ^ ((p % 4) * (q % 4)) % 16) := by
  have hfour := (fourth_mod16 w).trans hw
  have hpa := (odd_base_power_period_mod16 (n := p) ha).trans (Nat.pow_mod a (p % 4) 16)
  have hqb := (odd_base_power_period_mod16 (n := q) hb).trans (Nat.pow_mod b (q % 4) 16)
  have htable := odd_pair_mod16_table ⟨a % 16, Nat.mod_lt _ (by decide)⟩
    ⟨b % 16, Nat.mod_lt _ (by decide)⟩ ⟨p % 4, Nat.mod_lt _ (by decide)⟩
    ⟨q % 4, Nat.mod_lt _ (by decide)⟩
    (by change a % 16 % 2 = 1; omega) (by change b % 16 % 2 = 1; omega)
    (by change p % 4 % 2 = 1; omega) (by change q % 4 % 2 = 1; omega)
  constructor
  · intro heq
    apply htable.1
    have h := congrArg (fun n : Nat => n % 16) heq
    rw [Nat.add_mod, hpa, hqb, hfour, ← Nat.add_mod] at h
    exact h
  · intro heq
    apply htable.2
    have h := congrArg (fun n : Nat => n % 16) heq
    rw [Nat.add_mod, hqb, hfour, hpa] at h
    simpa using h.symm

def HasPrimitiveUnitResidueWitness (x y z : Nat) : Prop :=
  ∃ a b c : Nat, 1 < a ∧ 1 < b ∧ 1 < c ∧
    a.Coprime b ∧ a.Coprime c ∧ b.Coprime c ∧ (a * b * c).Coprime (31 * 67) ∧
    (a ^ x + b ^ y) % (16 * 31 * 67) = (c ^ z) % (16 * 31 * 67) ∧
    a ^ x + b ^ y ≠ c ^ z

theorem signature_3_5_11_all_placements_pass_combined_sieve :
    HasPrimitiveUnitResidueWitness 3 5 11 ∧
      HasPrimitiveUnitResidueWitness 3 11 5 ∧
      HasPrimitiveUnitResidueWitness 5 11 3 := by
  refine ⟨⟨11, 13, 4, ?_⟩, ⟨49, 48, 65, ?_⟩, ⟨53, 11, 6, ?_⟩⟩ <;> decide

end BealResearch
