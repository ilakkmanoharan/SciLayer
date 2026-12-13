import Mathlib.Data.Finset.Lattice.Fold
import Mathlib.Data.Fintype.Card
import Mathlib.Data.Nat.Find
import Lean.Elab.Tactic.Omega

/-!
# Counting and cofinal amplification bounds

Ilakkuvaselvi Manoharan, Independent Researcher, Naperville, Illinois, USA
ORCID 0009-0008-8073-5416. OpenAI Codex assisted with drafting and Lean code.
-/

namespace CollatzSurplus

/-- An injective sequence of naturals exceeds each fixed bound after a finite index. -/
theorem eventually_gt_of_injective (x : ℕ → ℕ) (hx : Function.Injective x) (B : ℕ) :
    ∃ N, ∀ k ≥ N, B < x k := by
  classical
  let indices := (Finset.range (B + 1)).image fun y =>
    if hy : ∃ k, x k = y then Nat.find hy else 0
  refine ⟨indices.sup id + 1, ?_⟩
  intro k hk
  by_contra! hle
  have hy : ∃ j, x j = x k := ⟨k, rfl⟩
  have hmem : k ∈ indices := by
    refine Finset.mem_image.mpr ⟨x k, Finset.mem_range.mpr (by omega), ?_⟩
    rw [dif_pos hy]
    exact hx (Nat.find_spec hy)
  have hsup : k ≤ indices.sup id := Finset.le_sup (f := id) hmem
  omega

/-- Some value in a prefix of length `m + 1` of an injective sequence is at least `m`. -/
theorem prefix_has_large_value (x : ℕ → ℕ) (hx : Function.Injective x) (m : ℕ) :
    ∃ j ≤ m, m ≤ x j := by
  by_contra! hsmall
  let toFin (j : Fin (m + 1)) : Fin m := ⟨x j, hsmall j (by omega)⟩
  have htoFin : Function.Injective toFin := by
    intro a b heq
    apply Fin.ext
    exact hx (congrArg Fin.val heq)
  have hcard := Fintype.card_le_of_injective toFin htoFin
  simp only [Fintype.card_fin] at hcard
  omega

/-- A pointwise polynomial bound of degree `q` on `(x k)^(q+1)` rules out injectivity. -/
theorem not_injective_of_power_bound (x : ℕ → ℕ) (q C : ℕ)
    (h : ∀ k, x k ^ (q + 1) ≤ C * (k + 1) ^ q) : ¬ Function.Injective x := by
  intro hx
  let m := C * 2 ^ q + 1
  obtain ⟨j, hj, hlarge⟩ := prefix_has_large_value x hx m
  have hm : 0 < m := by simp [m]
  have hindex : j + 1 ≤ 2 * m := by omega
  have hpow : m ^ (q + 1) ≤ (C * 2 ^ q) * m ^ q := by
    calc
      m ^ (q + 1) ≤ x j ^ (q + 1) := Nat.pow_le_pow_left hlarge _
      _ ≤ C * (j + 1) ^ q := h j
      _ ≤ C * (2 * m) ^ q := Nat.mul_le_mul_left C (Nat.pow_le_pow_left hindex _)
      _ = (C * 2 ^ q) * m ^ q := by rw [mul_pow, mul_assoc]
  rw [pow_succ, Nat.mul_comm (m ^ q) m] at hpow
  have hpower_pos (r : ℕ) : 0 < m ^ r := by
    induction r with
    | zero =>
      change 0 < (1 : ℕ)
      decide
    | succ r ih => rw [pow_succ]; exact Nat.mul_pos ih hm
  have hcancel : m ≤ C * 2 ^ q := Nat.le_of_mul_le_mul_right hpow (hpower_pos q)
  omega

/-- A cofinal upper bound on `num / den`, with bounded remaining factor, forces a repeat. -/
theorem not_injective_of_cofinal_ratio_bound (x num den : ℕ → ℕ) (C B : ℕ)
    (hden : ∀ k, 0 < den k)
    (hbalance : ∀ k, x k * den k ≤ C * num k)
    (hcofinal : ∀ N, ∃ k ≥ N, num k ≤ B * den k) : ¬ Function.Injective x := by
  intro hx
  obtain ⟨N, hlarge⟩ := eventually_gt_of_injective x hx (C * B)
  obtain ⟨k, hk, hratio⟩ := hcofinal N
  have hmul : x k * den k ≤ (C * B) * den k := by
    calc
      x k * den k ≤ C * num k := hbalance k
      _ ≤ C * (B * den k) := Nat.mul_le_mul_left C hratio
      _ = (C * B) * den k := (Nat.mul_assoc _ _ _).symm
  exact (not_le_of_gt (hlarge k hk)) (Nat.le_of_mul_le_mul_right hmul (hden k))

end CollatzSurplus

#print axioms CollatzSurplus.eventually_gt_of_injective
#print axioms CollatzSurplus.prefix_has_large_value
#print axioms CollatzSurplus.not_injective_of_power_bound
#print axioms CollatzSurplus.not_injective_of_cofinal_ratio_bound
