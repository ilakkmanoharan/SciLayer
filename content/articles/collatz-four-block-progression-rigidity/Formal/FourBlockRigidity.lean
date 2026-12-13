module

public import Mathlib.Data.Nat.GCD.Basic
public import Mathlib.Logic.Function.Iterate
import Lean.Elab.Tactic.Omega

/-!
# Arithmetic progressions in aligned expanding Collatz blocks

Ilakkuvaselvi Manoharan, Independent Researcher, Naperville, Illinois, USA
ORCID: 0009-0008-8073-5416
-/

public section

namespace CollatzFourBlock

def shortcut (n : ℕ) : ℕ := if n % 2 = 0 then n / 2 else (3 * n + 1) / 2

def allowed (n : ℕ) : Prop :=
  n % 32 = 7 ∨ n % 32 = 9 ∨ n % 32 = 15 ∨ n % 32 = 27

def block (n : ℕ) : ℕ := shortcut^[5] n

def survives : ℕ → ℕ → Prop
  | 0, _ => True
  | k + 1, n => allowed n ∧ survives k (block n)

private def multiplier : ℕ → ℕ → ℕ
  | 0, _ => 1
  | k + 1, n => multiplier k (shortcut n) * (if n % 2 = 0 then 1 else 3)

private theorem shortcut_lift (n q : ℕ) :
    shortcut (n + 2 * q) = shortcut n + (if n % 2 = 0 then 1 else 3) * q := by
  unfold shortcut
  rw [show (n + 2 * q) % 2 = n % 2 by omega]
  split <;> omega

private theorem iterate_lift (k n q : ℕ) :
    shortcut^[k] (n + 2 ^ k * q) = shortcut^[k] n + multiplier k n * q := by
  induction k generalizing n q with
  | zero => simp [multiplier]
  | succ k ih =>
    rw [show 2 ^ (k + 1) * q = 2 * (2 ^ k * q) by rw [pow_succ]; ac_rfl]
    rw [Function.iterate_succ_apply, Function.iterate_succ_apply, shortcut_lift,
      Nat.mul_left_comm (if n % 2 = 0 then 1 else 3), ih]
    simp only [multiplier, Nat.mul_assoc]

private theorem block_formula (n : ℕ) (h : allowed n) :
    block n = 81 * (n / 32) + block (n % 32) := by
  have hn : n = n % 32 + 2 ^ 5 * (n / 32) := by omega
  have hm : multiplier 5 (n % 32) = 81 := by
    rcases h with h | h | h | h <;> rw [h] <;> decide
  conv_lhs => rw [hn]
  rw [block, iterate_lift, hm, Nat.add_comm]
  rfl

private theorem block_values :
    block 7 = 20 ∧ block 9 = 26 ∧ block 15 = 40 ∧ block 27 = 71 := by decide

private theorem allowed_odd (n : ℕ) (h : allowed n) : n % 2 = 1 := by
  unfold allowed at h
  omega

private theorem lifted_residues (n : ℕ) (h : allowed n) (hnext : (block n) % 2 = 1) :
    n % 64 = 27 ∨ n % 64 = 39 ∨ n % 64 = 41 ∨ n % 64 = 47 := by
  have hf := block_formula n h
  rcases block_values with ⟨h7, h9, h15, h27⟩
  rcases h with h | h | h | h <;> simp only [h, h7, h9, h15, h27] at hf <;> omega

private theorem final_gap (a d : ℕ) (ha : allowed a) (hb : allowed (a + d))
    (hc : allowed (a + 2 * d)) : 4 ∣ d := by
  unfold allowed at *
  omega

theorem midpoint_propagates (a d : ℕ) (ha : survives 2 a)
    (hb : survives 2 (a + d)) (hc : survives 2 (a + 2 * d)) :
    ∃ q : ℕ, d = 32 * q ∧
      block (a + d) = block a + 81 * q ∧
      block (a + 2 * d) = block a + 2 * (81 * q) := by
  obtain ⟨ha0, ha1, _⟩ := ha
  obtain ⟨hb0, hb1, _⟩ := hb
  obtain ⟨hc0, hc1, _⟩ := hc
  have ha64 := lifted_residues a ha0 (allowed_odd _ ha1)
  have hb64 := lifted_residues _ hb0 (allowed_odd _ hb1)
  have hc64 := lifted_residues _ hc0 (allowed_odd _ hc1)
  have hd : d % 32 = 0 := by omega
  have hab : (a + d) % 32 = a % 32 := by omega
  have hac : (a + 2 * d) % 32 = a % 32 := by omega
  have hfa := block_formula a ha0
  have hfb := block_formula (a + d) hb0
  have hfc := block_formula (a + 2 * d) hc0
  rw [hab] at hfb
  rw [hac] at hfc
  exact ⟨d / 32, by omega, by omega, by omega⟩

theorem surviving_progression_gap (b a d : ℕ) (ha : survives (b + 1) a)
    (hb : survives (b + 1) (a + d)) (hc : survives (b + 1) (a + 2 * d)) :
    4 * 32 ^ b ∣ d := by
  induction b generalizing a d with
  | zero => simpa using final_gap a d ha.1 hb.1 hc.1
  | succ b ih =>
    obtain ⟨q, hq, hmiddle, hright⟩ := midpoint_propagates a d
      ⟨ha.1, ha.2.1, trivial⟩ ⟨hb.1, hb.2.1, trivial⟩ ⟨hc.1, hc.2.1, trivial⟩
    have hgap : 4 * 32 ^ b ∣ 81 * q :=
      ih (block a) (81 * q) ha.2 (hmiddle ▸ hb.2) (hright ▸ hc.2)
    have hcop : Nat.Coprime (4 * 32 ^ b) 81 :=
      (by decide : Nat.Coprime 4 81).mul_left
        ((by decide : Nat.Coprime 32 81).pow_left b)
    obtain ⟨z, hz⟩ := hcop.dvd_of_dvd_mul_left hgap
    refine ⟨z, ?_⟩
    rw [hq, hz, pow_succ]
    ac_rfl

theorem no_infinite_surviving_progression (a d : ℕ) (hd : 0 < d)
    (ha : ∀ b, survives b a) (hb : ∀ b, survives b (a + d))
    (hc : ∀ b, survives b (a + 2 * d)) : False := by
  have hpow : ∀ b : ℕ, b + 1 ≤ 32 ^ b := by
    intro b
    induction b with
    | zero => decide
    | succ b ih => rw [pow_succ]; omega
  have hdiv := surviving_progression_gap d a d (ha (d + 1)) (hb (d + 1)) (hc (d + 1))
  have hle := Nat.le_of_dvd hd hdiv
  have hbound := hpow d
  omega

end CollatzFourBlock

#print axioms CollatzFourBlock.midpoint_propagates
#print axioms CollatzFourBlock.surviving_progression_gap
#print axioms CollatzFourBlock.no_infinite_surviving_progression
