import Init.Data.Nat.Coprime
import Init.Data.Int.Pow

namespace BealResearch

theorem fourth_power_pair_of_four_two
    (fourTwo : ∀ a b c n : Nat, 4 ≤ n → a ≠ 0 → b ≠ 0 → c ≠ 0 →
      a.Coprime b → a.Coprime c → b.Coprime c → a ^ 4 + b ^ 2 ≠ c ^ n)
    {a b c n : Nat} (hn : 4 ≤ n) (ha : a ≠ 0) (hb : b ≠ 0) (hc : c ≠ 0)
    (hab : a.Coprime b) (hac : a.Coprime c) (hbc : b.Coprime c) :
    a ^ 4 + b ^ 4 ≠ c ^ n := by
  have h := fourTwo a (b ^ 2) c n hn ha (Nat.ne_of_gt (Nat.pow_pos (Nat.pos_of_ne_zero hb))) hc
    (Nat.Coprime.pow_right 2 hab) hac (Nat.Coprime.pow_left 2 hbc)
  simpa only [← Nat.pow_mul, show 2 * 2 = 4 by decide] using h

theorem square_progression_of_darmon_merel
    (noProgression : ∀ a b c n : Nat, 3 ≤ n →
      0 < a → 0 < b → 0 < c → a ≠ b →
      a.Coprime b → a.Coprime c → b.Coprime c →
      a ^ n + b ^ n ≠ 2 * c ^ n)
    {u v w p : Nat} (hp : 3 ≤ p) (hv : 0 < v) (hvu : v < u) (hw : 0 < w)
    (huv : u.Coprime v) (huw : u.Coprime w) (hvw : v.Coprime w) :
    (u ^ 2) ^ p + (v ^ 2) ^ p ≠ 2 * w ^ p := by
  have hu := Nat.lt_trans hv hvu
  have hsq : v ^ 2 < u ^ 2 := Nat.pow_lt_pow_left hvu (by decide)
  exact noProgression (u ^ 2) (v ^ 2) w p hp
    (Nat.pow_pos hu) (Nat.pow_pos hv) hw (Nat.ne_of_gt hsq)
    (Nat.Coprime.pow 2 2 huv) (Nat.Coprime.pow_left 2 huw) (Nat.Coprime.pow_left 2 hvw)

theorem absorb_two_power_coefficient (a b n r : Nat) :
    a ^ n + 2 ^ (n + r) * b ^ n = a ^ n + 2 ^ r * (2 * b) ^ n := by
  rw [Nat.pow_add, Nat.mul_pow, ← Nat.mul_assoc, Nat.mul_comm (2 ^ n) (2 ^ r)]

def SignedExclusion (p q r : Nat) : Prop :=
  ∀ a b w : Int, a.natAbs ≠ 0 → b.natAbs ≠ 0 → w.natAbs ≠ 0 →
    a.natAbs.Coprime b.natAbs → a.natAbs.Coprime w.natAbs →
    b.natAbs.Coprime w.natAbs → a ^ p + b ^ q + w ^ r ≠ 0

abbrev SignedQuarticExclusion (p q : Nat) : Prop := SignedExclusion p q 4

private theorem int_odd_power_neg (a : Int) {n : Nat} (hn : n % 2 = 1) :
    (-a) ^ n = -(a ^ n) := by
  rw [Int.neg_pow, hn]
  simp

private theorem cast_power_sum {a b c x y z : Nat}
    (h : a ^ x + b ^ y = c ^ z) : (a : Int) ^ x + (b : Int) ^ y = (c : Int) ^ z := by
  simpa only [Int.natCast_add, Int.natCast_pow] using
    congrArg (fun n : Nat => (n : Int)) h

theorem positive_placements_of_signed {p q r a b w : Nat}
    (hp : p % 2 = 1) (hq : q % 2 = 1) (noSigned : SignedExclusion p q r)
    (ha : a ≠ 0) (hb : b ≠ 0) (hw : w ≠ 0)
    (hab : a.Coprime b) (haw : a.Coprime w) (hbw : b.Coprime w) :
    (a ^ p + b ^ q ≠ w ^ r) ∧ (a ^ p + w ^ r ≠ b ^ q) ∧
      (b ^ q + w ^ r ≠ a ^ p) := by
  refine ⟨?_, ?_, ?_⟩
  · intro h
    have heq := cast_power_sum h
    apply noSigned (-(a : Int)) (-(b : Int)) (w : Int)
      (by simpa using ha) (by simpa using hb) (by simpa using hw)
      (by simpa using hab) (by simpa using haw) (by simpa using hbw)
    rw [int_odd_power_neg _ hp, int_odd_power_neg _ hq]
    omega
  · intro h
    have heq := cast_power_sum h
    apply noSigned (a : Int) (-(b : Int)) (w : Int)
      (by simpa using ha) (by simpa using hb) (by simpa using hw)
      (by simpa using hab) (by simpa using haw) (by simpa using hbw)
    rw [int_odd_power_neg _ hq]
    omega
  · intro h
    have heq := cast_power_sum h
    apply noSigned (-(a : Int)) (b : Int) (w : Int)
      (by simpa using ha) (by simpa using hb) (by simpa using hw)
      (by simpa using hab) (by simpa using haw) (by simpa using hbw)
    rw [int_odd_power_neg _ hp]
    omega

theorem quartic_placements_of_signed {p q a b w : Nat}
    (hp : p % 2 = 1) (hq : q % 2 = 1) (noSigned : SignedQuarticExclusion p q)
    (ha : a ≠ 0) (hb : b ≠ 0) (hw : w ≠ 0)
    (hab : a.Coprime b) (haw : a.Coprime w) (hbw : b.Coprime w) :
    (a ^ p + b ^ q ≠ w ^ 4) ∧ (a ^ p + w ^ 4 ≠ b ^ q) ∧ (b ^ q + w ^ 4 ≠ a ^ p) :=
  positive_placements_of_signed hp hq noSigned ha hb hw hab haw hbw

theorem fourth_right_of_equal_power_square
    (noSquare : ∀ a b d n : Nat, 4 ≤ n → a ≠ 0 → b ≠ 0 → d ≠ 0 →
      a.Coprime b → a.Coprime d → b.Coprime d → a ^ n + b ^ n ≠ d ^ 2)
    {a b w n : Nat} (hn : 4 ≤ n) (ha : a ≠ 0) (hb : b ≠ 0) (hw : w ≠ 0)
    (hab : a.Coprime b) (haw : a.Coprime w) (hbw : b.Coprime w) :
    a ^ n + b ^ n ≠ w ^ 4 := by
  have h := noSquare a b (w ^ 2) n hn ha hb
    (Nat.ne_of_gt (Nat.pow_pos (Nat.pos_of_ne_zero hw))) hab
    (Nat.Coprime.pow_right 2 haw) (Nat.Coprime.pow_right 2 hbw)
  simpa only [← Nat.pow_mul, show 2 * 2 = 4 by decide] using h

theorem fourth_left_of_equal_power_square
    (noSquare : ∀ a b d : Int, ∀ n : Nat, 4 ≤ n →
      a.natAbs ≠ 0 → b.natAbs ≠ 0 → d.natAbs ≠ 0 →
      a.natAbs.Coprime b.natAbs → a.natAbs.Coprime d.natAbs →
      b.natAbs.Coprime d.natAbs → a ^ n + b ^ n ≠ d ^ 2)
    {a b w n : Nat} (hn : 4 ≤ n) (hodd : n % 2 = 1)
    (ha : a ≠ 0) (hb : b ≠ 0) (hw : w ≠ 0)
    (hab : a.Coprime b) (haw : a.Coprime w) (hbw : b.Coprime w) :
    b ^ n + w ^ 4 ≠ a ^ n := by
  intro h
  have heq := cast_power_sum h
  have hw' : w ^ 2 ≠ 0 := Nat.ne_of_gt (Nat.pow_pos (Nat.pos_of_ne_zero hw))
  apply noSquare (a : Int) (-(b : Int)) ((w ^ 2 : Nat) : Int) n hn
    (by simpa using ha) (by simpa using hb) (by simpa using hw')
    (by simpa using hab) (by simpa using Nat.Coprime.pow_right 2 haw)
    (by simpa using Nat.Coprime.pow_right 2 hbw)
  rw [int_odd_power_neg _ hodd, Int.natCast_pow, ← Int.pow_mul]
  change (a : Int) ^ n + -((b : Int) ^ n) = (w : Int) ^ 4
  omega

theorem all_bases_gt_one_of_catalan
    (noConsecutive : ∀ a c x z : Nat, 1 < a → 1 < c → 2 < x → 2 < z →
      a ^ x + 1 ≠ c ^ z)
    {a b c x y z : Nat} (ha : 0 < a) (hb : 0 < b) (hc : 0 < c)
    (hx : 2 < x) (hy : 2 < y) (hz : 2 < z)
    (heq : a ^ x + b ^ y = c ^ z) : 1 < a ∧ 1 < b ∧ 1 < c := by
  have hapos : 0 < a ^ x := Nat.pow_pos ha
  have hbpos : 0 < b ^ y := Nat.pow_pos hb
  have hc' : 1 < c := by
    by_cases hc1 : c = 1
    · simp [hc1] at heq
      omega
    · omega
  have hcz : 4 ≤ c ^ z := by
    have h2c : 2 ≤ c := by omega
    exact Nat.le_trans (Nat.pow_le_pow_left h2c 2)
      (Nat.pow_le_pow_right hc (by omega : 2 ≤ z))
  have hab : ¬ (a = 1 ∧ b = 1) := by
    rintro ⟨rfl, rfl⟩
    simp at heq
    omega
  refine ⟨?_, ?_, hc'⟩
  · by_cases ha1 : a = 1
    · have hb' : 1 < b := by omega
      exact False.elim (noConsecutive b c y z hb' hc' hy hz
        (by simpa [ha1, Nat.add_comm] using heq))
    · omega
  · by_cases hb1 : b = 1
    · have ha' : 1 < a := by omega
      exact False.elim (noConsecutive a c x z ha' hc' hx hz (by simpa [hb1] using heq))
    · omega

end BealResearch
