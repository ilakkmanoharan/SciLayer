import CollatzTailDensity
import Mathlib.Tactic.IntervalCases

/-!
# Fixed-window parity witnesses for the Collatz residue 27 modulo 4096

Ilakkuvaselvi Manoharan
Independent Researcher, Naperville, Illinois, USA
ORCID 0009-0008-8073-5416

This extends the residue-27 reduction in Left to Solve PR #248096 with a
finite parity window. The shortcut and ordinary counting bridge comes from
the author's odd-density development in PR #251173. OpenAI Codex assisted.
-/

namespace CollatzResidue27

open CollatzTailDensity

private theorem shortcut_add_even (x k : ℕ) :
    shortcut (x + 2 * k) =
      shortcut x + (if x % 2 = 0 then 1 else 3) * k := by
  unfold shortcut
  rw [show (x + 2 * k) % 2 = x % 2 by omega]
  split <;> omega

/-- The count of odd inputs through `t` shortcuts is unchanged under a
shift of the seed by a multiple of `2^t`. -/
theorem oddCount_add_pow (t x k : ℕ) :
    oddCount t (x + 2 ^ t * k) = oddCount t x := by
  induction t generalizing x k with
  | zero => rfl
  | succ t ih =>
    rw [show 2 ^ (t + 1) * k = 2 * (2 ^ t * k) by rw [pow_succ]; ac_rfl]
    simp only [oddCount, show (x + 2 * (2 ^ t * k)) % 2 = x % 2 by omega,
      shortcut_add_even]
    rw [Nat.mul_left_comm (if x % 2 = 0 then 1 else 3), ih]

private theorem count_reduce (q t : ℕ) (ht : t ≤ 16) :
    oddCount t (27 + 4096 * q) = oddCount t (27 + 4096 * (q % 16)) := by
  have hrepr : 27 + 4096 * q = 27 + 4096 * (q % 16) + 2 ^ 16 * (q / 16) := by
    omega
  rw [hrepr, show (16 : ℕ) = t + (16 - t) by omega, pow_add, Nat.mul_assoc,
    oddCount_add_pow]

private theorem count_exact_table (r : ℕ) (hr : r < 16) :
    (oddCount 16 (27 + 4096 * r) = 10 ↔ r ∈ [4, 5, 9, 11]) ∧
    (oddCount 16 (27 + 4096 * r) = 9 ↔ r = 13) ∧
    (oddCount 16 (27 + 4096 * r) ≤ 10 ↔ r ∈ [4, 5, 9, 11, 13]) := by
  interval_cases r <;> decide

/-- Credit `17*16 - 27*p` is 2 in four classes and 29 in one class.
The remaining classes have negative credit at 16 shortcuts. -/
theorem credit_at_sixteen (q : ℕ) :
    (oddCount 16 (27 + 4096 * q) = 10 ↔ q % 16 ∈ [4, 5, 9, 11]) ∧
    (oddCount 16 (27 + 4096 * q) = 9 ↔ q % 16 = 13) ∧
    (oddCount 16 (27 + 4096 * q) ≤ 10 ↔ q % 16 ∈ [4, 5, 9, 11, 13]) := by
  rw [count_reduce q 16 (by decide)]
  exact count_exact_table _ (by omega)

private theorem credit_exists_table (r : ℕ) (hr : r < 16) :
    (∃ t : Fin 17, 27 * oddCount (t : ℕ) (27 + 4096 * r) < 17 * (t : ℕ)) ↔
      r ∈ [4, 5, 9, 11, 13] := by
  interval_cases r <;> decide

/-- Exactly five cofactor classes have positive parity credit at some
shortcut prefix of length at most 16. -/
theorem credit_by_sixteen (q : ℕ) :
    (∃ t : ℕ, t ≤ 16 ∧ 27 * oddCount t (27 + 4096 * q) < 17 * t) ↔
      q % 16 ∈ [4, 5, 9, 11, 13] := by
  have htable := credit_exists_table (q % 16) (by omega)
  constructor
  · rintro ⟨t, ht, hcredit⟩
    rw [count_reduce q t ht] at hcredit
    exact htable.mp ⟨⟨t, by omega⟩, hcredit⟩
  · intro h
    obtain ⟨t, hcredit⟩ := htable.mpr h
    have ht : (t : ℕ) ≤ 16 := by have := t.isLt; omega
    refine ⟨t, ht, ?_⟩
    simpa only [count_reduce q t ht] using hcredit

/-- The same classes satisfy the ordinary parity witness from the parent
reduction. The ordinary prefix from `(3*n+1)/2` has at most 24 steps. -/
theorem ordinary_witness (q : ℕ) (hq : q % 16 ∈ [4, 5, 9, 11, 13]) :
    ∃ m : ℕ, m ≤ 24 ∧ 27 * m + 10 ≤
      44 * evenCount m ((3 * (27 + 4096 * q) + 1) / 2) := by
  let x := 27 + 4096 * q
  let y := (3 * x + 1) / 2
  have hx : x % 2 ≠ 0 := by dsimp [x]; omega
  have hp := (credit_at_sixteen q).2.2.mpr hq
  change (if x % 2 = 0 then 0 else 1) + oddCount 15 (shortcut x) ≤ 10 at hp
  have hpy : 1 + oddCount 15 y ≤ 10 := by
    rwa [if_neg hx, show shortcut x = y by simp [shortcut, hx, y]] at hp
  refine ⟨15 + oddCount 15 y, by omega, ?_⟩
  change 27 * (15 + oddCount 15 y) + 10 ≤ 44 * evenCount (15 + oddCount 15 y) y
  rw [(shortcut_prefix 15 y).2]
  omega

private theorem pow_mul_succ (t a : ℕ) : 2 ^ (t + 1) * a = 2 * (2 ^ t * a) := by
  rw [pow_succ]
  ac_rfl

private theorem odd_factor_exponent (a b u v : ℕ) (hu : u % 2 = 1) (hv : v % 2 = 1)
    (h : 2 ^ a * u = 2 ^ b * v) : a = b := by
  induction a generalizing b with
  | zero =>
    cases b with
    | zero => rfl
    | succ b =>
      rw [pow_zero, one_mul, pow_mul_succ] at h
      omega
  | succ a ih =>
    cases b with
    | zero =>
      rw [pow_zero, one_mul, pow_mul_succ] at h
      omega
    | succ b =>
      rw [pow_mul_succ, pow_mul_succ] at h
      exact congrArg Nat.succ (ih b (by omega))

/-- Two classes left over after the first maximal halving run in PR #248096
have a residual witness in at most four ordinary steps. -/
theorem residual_second_wave (q k u e v : ℕ) (hq : q % 16 = 9 ∨ q % 16 = 11)
    (hu : 138 + 19683 * q = 2 ^ k * u) (hv : 3 ^ k * u = 2 ^ e * v + 1)
    (hvo : v % 2 = 1) :
    ∃ m : ℕ, m ≤ 4 ∧ 27 * m + 39 + 10 * k ≤ 44 * evenCount m v + 17 * e := by
  have hqo : q % 2 = 1 := by rcases hq with h | h <;> omega
  have hk : k = 0 := by
    cases k with
    | zero => rfl
    | succ k =>
      rw [pow_mul_succ] at hu
      omega
  subst k
  simp only [pow_zero, one_mul] at hu hv
  have hprod : 2 ^ e * v = 137 + 19683 * q := by omega
  rcases hq with h9 | h11
  · let base := 44321 + 78732 * (q / 16)
    have hbase : 2 ^ 2 * base = 137 + 19683 * q := by dsimp [base]; omega
    have hbaseOdd : base % 2 = 1 := by dsimp [base]; omega
    have he : e = 2 := odd_factor_exponent e 2 v base hvo hbaseOdd (hprod.trans hbase.symm)
    have hvb : v = base := by rw [he] at hprod; omega
    have hp : oddCount 2 v = 1 := by
      rw [hvb, show base = 1 + 2 ^ 2 * (11080 + 19683 * (q / 16)) by dsimp [base]; omega,
        oddCount_add_pow]
      decide
    have hc : evenCount 3 v = 2 := by simpa only [hp] using (shortcut_prefix 2 v).2
    exact ⟨3, by decide, by rw [hc, he]; decide⟩
  · let base := 108325 + 157464 * (q / 16)
    have hbase : 2 ^ 1 * base = 137 + 19683 * q := by dsimp [base]; omega
    have hbaseOdd : base % 2 = 1 := by dsimp [base]; omega
    have he : e = 1 := odd_factor_exponent e 1 v base hvo hbaseOdd (hprod.trans hbase.symm)
    have hvb : v = base := by rw [he] at hprod; omega
    have hp : oddCount 3 v = 1 := by
      rw [hvb, show base = 5 + 2 ^ 3 * (13540 + 19683 * (q / 16)) by dsimp [base]; omega,
        oddCount_add_pow]
      decide
    have hc : evenCount 4 v = 3 := by simpa only [hp] using (shortcut_prefix 3 v).2
    exact ⟨4, by decide, by rw [hc, he]; decide⟩

end CollatzResidue27

#print axioms CollatzResidue27.oddCount_add_pow
#print axioms CollatzResidue27.credit_at_sixteen
#print axioms CollatzResidue27.credit_by_sixteen
#print axioms CollatzResidue27.ordinary_witness
#print axioms CollatzResidue27.residual_second_wave
