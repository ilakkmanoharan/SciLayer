import Init.Data.Nat.Coprime

namespace BealResearch

theorem primitive_residues_every_modulus
    (m x y z : Nat) (hm : 0 < m) (hy : y ≠ 0) :
    ∃ a b c : Nat, 0 < a ∧ 0 < b ∧ 0 < c ∧
      Nat.Coprime a b ∧ Nat.Coprime a c ∧ Nat.Coprime b c ∧
      (a ^ x + b ^ y) % m = (c ^ z) % m := by
  refine ⟨1, m, 1, by decide, hm, by decide, by simp, by simp, by simp, ?_⟩
  cases y with
  | zero => exact False.elim (hy rfl)
  | succ y =>
    rw [Nat.one_pow, Nat.one_pow, Nat.pow_succ, Nat.add_mul_mod_self_right]

end BealResearch
