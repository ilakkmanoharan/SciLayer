import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Data.Rat.Cast.Order
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A finite correction bound for Collatz waves

Ilakkuvaselvi Manoharan
Independent Researcher, Naperville, Illinois, USA
ORCID 0009-0008-8073-5416

This file proves the finite rational-product estimate from the ordered
input lower bounds. The residue and orbit arguments are in `finite-correction.md`.
OpenAI Codex assisted with the formalization.
-/

open scoped BigOperators

namespace CollatzWaveDamping

private theorem binomial_bound (z : ℚ) (hz : 0 ≤ z) :
    (1 + z) ^ 9 * (1 - 4 * z) ≤ 1 + 5 * z := by
  let remainder := z ^ 3 * (60 + 210 * z + 378 * z ^ 2 + 420 * z ^ 3 +
    300 * z ^ 4 + 135 * z ^ 5 + 35 * z ^ 6 + 4 * z ^ 7)
  have hnonneg : 0 ≤ remainder := by
    dsimp [remainder]
    positivity
  calc
    (1 + z) ^ 9 * (1 - 4 * z) = 1 + 5 * z - remainder := by
      dsimp [remainder]
      ring
    _ ≤ 1 + 5 * z := sub_le_self _ hnonneg

private theorem pointwise_correction (x : ℚ) (hx : 4 < 3 * x) :
    (1 + 1 / (3 * x)) ^ 9 ≤ (3 * x + 5) / (3 * x - 4) := by
  have hxpos : 0 < x := by linarith
  let z := 1 / (3 * x)
  have hzx : z * (3 * x) = 1 := div_mul_cancel₀ _ (by positivity)
  have hbound := binomial_bound z (by
    dsimp [z]
    positivity)
  apply (le_div_iff₀ (sub_pos.mpr hx)).2
  change (1 + z) ^ 9 * (3 * x - 4) ≤ 3 * x + 5
  calc
    (1 + z) ^ 9 * (3 * x - 4) = ((1 + z) ^ 9 * (1 - 4 * z)) * (3 * x) := by
      rw [mul_assoc, sub_mul, one_mul, mul_assoc, hzx, mul_one]
    _ ≤ (1 + 5 * z) * (3 * x) := mul_le_mul_of_nonneg_right hbound (by positivity)
    _ = 3 * x + 5 := by rw [add_mul, one_mul, mul_assoc, hzx, mul_one]

/-- A lower envelope with spacing three gives a telescoping bound on the
product of ninth powers of the odd Collatz correction factors. -/
theorem finite_correction_ninth_power (M : ℚ) (hM : 5 ≤ M) (x : ℕ → ℚ)
    (n : ℕ) (hx : ∀ j < n, M + 3 * (j : ℚ) - 1 ≤ x j) :
    (∏ j ∈ Finset.range n, (1 + 1 / (3 * x j)) ^ 9) ≤
      (3 * M + 9 * (n : ℚ) - 7) / (3 * M - 7) := by
  have hMpos : 0 < 3 * M - 7 := by linarith
  induction n with
  | zero => simp [hMpos.ne']
  | succ n ih =>
      have hxn := hx n (Nat.lt_succ_self n)
      have hcount : (0 : ℚ) ≤ (n : ℚ) := by positivity
      have hxgt : 4 < 3 * x n := by linarith
      have hxpos : 0 < x n := by linarith
      have hden : 0 < 3 * M + 9 * (n : ℚ) - 7 := by linarith
      have hratio : (3 * x n + 5) / (3 * x n - 4) ≤
          (3 * M + 9 * (n : ℚ) + 2) / (3 * M + 9 * (n : ℚ) - 7) := by
        apply (div_le_div_iff₀ (sub_pos.mpr hxgt) hden).2
        nlinarith only [hxn]
      have hrecursive := ih (fun j hj => hx j (Nat.lt.step hj))
      have hfactor := (pointwise_correction (x n) hxgt).trans hratio
      rw [Finset.prod_range_succ]
      calc
        _ ≤ ((3 * M + 9 * (n : ℚ) - 7) / (3 * M - 7)) *
            ((3 * M + 9 * (n : ℚ) + 2) / (3 * M + 9 * (n : ℚ) - 7)) :=
          mul_le_mul hrecursive hfactor (by positivity) (div_nonneg hden.le hMpos.le)
        _ = _ := by
          push_cast
          field_simp [hMpos.ne', hden.ne'] <;> ring

/-- The residues 1 and 5 modulo 6 have at most one representative in each
half-open interval of the form `[3k, 3k + 3)`. -/
theorem sorted_residue_lower_envelope (M : ℕ) (x : ℕ → ℕ) (n : ℕ)
    (hM : M ≤ x 0) (hres : ∀ j < n, x j % 6 = 1 ∨ x j % 6 = 5)
    (hstep : ∀ j, j + 1 < n → x j < x (j + 1)) (j : ℕ) (hj : j < n) :
    M + 3 * j ≤ x j + 1 := by
  have hrank : ∀ i < n, x 0 / 3 + i ≤ x i / 3 := by
    intro i
    induction i with
    | zero => simp
    | succ i ih =>
        intro hi
        have hprev : i < n := by omega
        have hprevRes := hres i hprev
        have hnextRes := hres (i + 1) hi
        have hlt := hstep i hi
        have hprevRank := ih hprev
        omega
  have hfirst := hres 0 (Nat.zero_lt_of_lt hj)
  have hlast := hres j hj
  have hbound := hrank j hj
  omega

/-- The finite correction bound for an increasing list of odd integers
coprime to three and bounded below by `M`. -/
theorem sorted_residue_correction (M : ℕ) (hM : 5 ≤ M) (x : ℕ → ℕ) (n : ℕ)
    (hmin : M ≤ x 0) (hres : ∀ j < n, x j % 6 = 1 ∨ x j % 6 = 5)
    (hstep : ∀ j, j + 1 < n → x j < x (j + 1)) :
    (∏ j ∈ Finset.range n, (1 + 1 / (3 * (x j : ℚ))) ^ 9) ≤
      (3 * (M : ℚ) + 9 * (n : ℚ) - 7) / (3 * (M : ℚ) - 7) := by
  apply finite_correction_ninth_power (M : ℚ) (by exact_mod_cast hM) (fun j => x j) n
  intro j hj
  have hbound := sorted_residue_lower_envelope M x n hmin hres hstep j hj
  have hcast : (M : ℚ) + 3 * (j : ℚ) ≤ (x j : ℚ) + 1 := by exact_mod_cast hbound
  linarith

end CollatzWaveDamping

#print axioms CollatzWaveDamping.sorted_residue_lower_envelope
#print axioms CollatzWaveDamping.sorted_residue_correction
