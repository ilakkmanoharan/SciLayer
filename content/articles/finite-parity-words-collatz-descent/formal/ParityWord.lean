import Mathlib.Algebra.Order.Ring.Int
import Mathlib.Data.Nat.ModEq
import Mathlib.Logic.Function.Iterate
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Lean.Elab.Tactic.Omega

/-!
# Finite parity words for shortcut Collatz

Ilakkuvaselvi Manoharan, Independent Researcher, Naperville, Illinois, USA
ORCID 0009-0008-8073-5416

The arithmetic is written with cleared denominators. The descent margin is an integer.
OpenAI Codex assisted with the Lean draft.
-/

namespace CollatzParityWord

open Function

/-- The shortcut step combines an odd step and its following halving. -/
def shortcutCollatz (n : ℕ) : ℕ :=
  if n % 2 = 0 then n / 2 else (3 * n + 1) / 2

/-- True records an odd state. -/
def parityBit (n : ℕ) : Bool := decide (n % 2 ≠ 0)

abbrev ParityWord := List Bool

/-- The first `k` parities, in time order. -/
def parityWord : ℕ → ℕ → ParityWord
  | 0, _ => []
  | k + 1, n => parityBit n :: parityWord k (shortcutCollatz n)

theorem shortcut_pos (n : ℕ) (hn : 0 < n) : 0 < shortcutCollatz n := by
  unfold shortcutCollatz
  split <;> omega

theorem iterate_pos (k n : ℕ) (hn : 0 < n) : 0 < shortcutCollatz^[k] n := by
  induction k with
  | zero => simpa using hn
  | succ k ih => rw [iterate_succ_apply']; exact shortcut_pos _ ih

theorem parityWord_length (k n : ℕ) : (parityWord k n).length = k := by
  induction k generalizing n with
  | zero => rfl
  | succ k ih => simp [parityWord, ih]

theorem parityWord_append (i j n : ℕ) :
    parityWord (i + j) n = parityWord i n ++ parityWord j (shortcutCollatz^[i] n) := by
  induction i generalizing n with
  | zero => simp [parityWord]
  | succ i ih =>
    simp only [Nat.succ_add, parityWord, iterate_succ_apply, ih, List.cons_append]

theorem parityWord_prefix (i k n : ℕ) (hik : i ≤ k) :
    (parityWord k n).take i = parityWord i n := by
  obtain ⟨j, rfl⟩ := Nat.exists_eq_add_of_le hik
  rw [parityWord_append]
  simpa only [parityWord_length] using
    (List.take_append_length (l₁ := parityWord i n)
      (l₂ := parityWord j (shortcutCollatz^[i] n)))

/-- A cleared affine relation, with coefficients in chronological composition order. -/
@[ext] structure AffineBlock where
  multiplier : ℕ
  correction : ℕ
  denominator : ℕ

namespace AffineBlock

def identity : AffineBlock := ⟨1, 0, 1⟩

/-- Apply `u` first, then `v`. -/
def comp (u v : AffineBlock) : AffineBlock :=
  ⟨v.multiplier * u.multiplier, v.multiplier * u.correction + u.denominator * v.correction,
    v.denominator * u.denominator⟩

def bit (b : Bool) : AffineBlock :=
  ⟨if b then 3 else 1, if b then 1 else 0, 2⟩

theorem identity_comp (u : AffineBlock) : identity.comp u = u := by
  ext <;> simp [identity, comp]

theorem comp_identity (u : AffineBlock) : u.comp identity = u := by
  ext <;> simp [identity, comp]

theorem comp_assoc (u v w : AffineBlock) : (u.comp v).comp w = u.comp (v.comp w) := by
  ext <;> simp [comp] <;> ring

theorem comp_spec (u v : AffineBlock) (x y z : ℕ)
    (hu : u.denominator * y = u.multiplier * x + u.correction)
    (hv : v.denominator * z = v.multiplier * y + v.correction) :
    (u.comp v).denominator * z = (u.comp v).multiplier * x + (u.comp v).correction := by
  calc
    _ = u.denominator * (v.denominator * z) := by
      simp only [comp]
      ring
    _ = v.multiplier * (u.denominator * y) + u.denominator * v.correction := by rw [hv]; ring
    _ = _ := by rw [hu]; simp only [comp]; ring

end AffineBlock

def oddCount : ParityWord → ℕ
  | [] => 0
  | b :: w => oddCount w + if b then 1 else 0

def toAffineBlock : ParityWord → AffineBlock
  | [] => AffineBlock.identity
  | b :: w => (AffineBlock.bit b).comp (toAffineBlock w)

def affineCorrection (w : ParityWord) : ℕ := (toAffineBlock w).correction

theorem toAffineBlock_append (u v : ParityWord) :
    toAffineBlock (u ++ v) = (toAffineBlock u).comp (toAffineBlock v) := by
  induction u with
  | nil => simp only [List.nil_append, toAffineBlock, AffineBlock.identity_comp]
  | cons b u ih =>
    simp only [List.cons_append, toAffineBlock, ih, AffineBlock.comp_assoc]

theorem toAffineBlock_denominator (w : ParityWord) :
    (toAffineBlock w).denominator = 2 ^ w.length := by
  induction w with
  | nil => rfl
  | cons b w ih => simp [toAffineBlock, AffineBlock.comp, AffineBlock.bit, ih, pow_succ]

theorem toAffineBlock_multiplier (w : ParityWord) :
    (toAffineBlock w).multiplier = 3 ^ oddCount w := by
  induction w with
  | nil => rfl
  | cons b w ih =>
    cases b <;> simp [toAffineBlock, AffineBlock.comp, AffineBlock.bit, oddCount, ih, pow_succ]

theorem affineCorrection_append_bit (w : ParityWord) (b : Bool) :
    affineCorrection (w ++ [b]) =
      (if b then 3 else 1) * affineCorrection w + 2 ^ w.length * (if b then 1 else 0) := by
  simp [affineCorrection, toAffineBlock_append, toAffineBlock, AffineBlock.comp,
    AffineBlock.bit, AffineBlock.identity, toAffineBlock_denominator]

private theorem shortcut_cleared (n : ℕ) :
    (AffineBlock.bit (parityBit n)).denominator * shortcutCollatz n =
      (AffineBlock.bit (parityBit n)).multiplier * n +
        (AffineBlock.bit (parityBit n)).correction := by
  by_cases he : n % 2 = 0 <;> simp [AffineBlock.bit, parityBit, shortcutCollatz, he] <;> omega

theorem parityWord_affine (k n : ℕ) :
    (toAffineBlock (parityWord k n)).denominator * shortcutCollatz^[k] n =
      (toAffineBlock (parityWord k n)).multiplier * n + affineCorrection (parityWord k n) := by
  unfold affineCorrection
  induction k generalizing n with
  | zero => simp [parityWord, toAffineBlock, AffineBlock.identity]
  | succ k ih =>
    simp only [parityWord, toAffineBlock, iterate_succ_apply]
    exact AffineBlock.comp_spec _ _ _ _ _ (shortcut_cleared n) (ih (shortcutCollatz n))

theorem iterate_eq_affine_word (k n : ℕ) :
    2 ^ k * shortcutCollatz^[k] n =
      3 ^ oddCount (parityWord k n) * n + affineCorrection (parityWord k n) := by
  simpa only [toAffineBlock_denominator, parityWord_length, toAffineBlock_multiplier] using
    parityWord_affine k n

theorem iterate_eq_affine_quotient (k n : ℕ) :
    shortcutCollatz^[k] n =
      (3 ^ oddCount (parityWord k n) * n + affineCorrection (parityWord k n)) / 2 ^ k := by
  rw [← iterate_eq_affine_word, Nat.mul_comm]
  exact (Nat.mul_div_cancel _ (by positivity)).symm

private theorem shortcut_lift (n q : ℕ) :
    shortcutCollatz (n + 2 * q) =
      shortcutCollatz n + (AffineBlock.bit (parityBit n)).multiplier * q := by
  have hmod : (n + 2 * q) % 2 = n % 2 := by omega
  by_cases he : n % 2 = 0 <;>
    simp [shortcutCollatz, hmod, parityBit, AffineBlock.bit, he] <;> omega

theorem parityWord_lift (k n q : ℕ) :
    parityWord k (n + 2 ^ k * q) = parityWord k n := by
  induction k generalizing n q with
  | zero => rfl
  | succ k ih =>
    rw [show 2 ^ (k + 1) * q = 2 * (2 ^ k * q) by rw [pow_succ]; ac_rfl]
    have hparity : parityBit (n + 2 * (2 ^ k * q)) = parityBit n := by
      simp only [parityBit, show (n + 2 * (2 ^ k * q)) % 2 = n % 2 by omega]
    simp only [parityWord, hparity, shortcut_lift]
    rw [Nat.mul_left_comm (AffineBlock.bit (parityBit n)).multiplier, ih]

theorem iterate_lift (k n q : ℕ) :
    shortcutCollatz^[k] (n + 2 ^ k * q) =
      shortcutCollatz^[k] n + 3 ^ oddCount (parityWord k n) * q := by
  have hp : 0 < (2 : ℕ) ^ k := by positivity
  apply Nat.eq_of_mul_eq_mul_left hp
  rw [Nat.mul_add (2 ^ k), iterate_eq_affine_word k (n + 2 ^ k * q), parityWord_lift,
    iterate_eq_affine_word k n]
  ring

private theorem three_pow_mod_two (s : ℕ) : (3 : ℕ) ^ s % 2 = 1 := by
  induction s with
  | zero => decide
  | succ s ih => rw [pow_succ, Nat.mul_mod, ih]

theorem next_parity_flip (k n : ℕ) :
    parityBit (shortcutCollatz^[k] (n + 2 ^ k)) =
      !(parityBit (shortcutCollatz^[k] n)) := by
  rw [show n + 2 ^ k = n + 2 ^ k * 1 by simp, iterate_lift, Nat.mul_one]
  let x := shortcutCollatz^[k] n
  let a := 3 ^ oddCount (parityWord k n)
  change parityBit (x + a) = !parityBit x
  have ha : a % 2 = 1 := three_pow_mod_two _
  by_cases he : x % 2 = 0
  · have hf : (x + a) % 2 ≠ 0 := by omega
    simp [parityBit, he, hf]
  · have hf : (x + a) % 2 = 0 := by omega
    simp [parityBit, he, hf]

theorem parityWord_reduce (k n : ℕ) :
    parityWord k n = parityWord k (n % 2 ^ k) := by
  conv_lhs => rw [← Nat.mod_add_div n (2 ^ k)]
  exact parityWord_lift k (n % 2 ^ k) (n / 2 ^ k)

theorem residue_lift_children (p n : ℕ) (hn : n < 2 * p) :
    n = n % p ∨ n = n % p + p := by
  by_cases hp : n < p
  · exact Or.inl (Nat.mod_eq_of_lt hp).symm
  · right
    have hsub : n - p < p := by omega
    have he : n = n - p + p := by omega
    have hm : n % p = (n - p) % p := by
      conv_lhs => rw [he]
      simp
    rw [hm, Nat.mod_eq_of_lt hsub]
    exact he

theorem parityWord_injective_below (k : ℕ) {m n : ℕ}
    (hm : m < 2 ^ k) (hn : n < 2 ^ k) (h : parityWord k m = parityWord k n) : m = n := by
  induction k generalizing m n with
  | zero => simp only [pow_zero] at hm hn; omega
  | succ k ih =>
    let p : ℕ := 2 ^ k
    have hp : 0 < p := by dsimp [p]; positivity
    have hprefix := congrArg (List.take k) h
    rw [parityWord_prefix _ _ _ (Nat.le_succ k), parityWord_prefix _ _ _ (Nat.le_succ k)]
      at hprefix
    have hres : m % p = n % p := by
      have hw : parityWord k (m % p) = parityWord k (n % p) := by
        simpa only [p, ← parityWord_reduce k m, ← parityWord_reduce k n] using hprefix
      exact ih (Nat.mod_lt m hp) (Nat.mod_lt n hp) hw
    have hbit : parityBit (shortcutCollatz^[k] m) = parityBit (shortcutCollatz^[k] n) := by
      rw [parityWord_append, parityWord_append, hprefix] at h
      have hs : [parityBit (shortcutCollatz^[k] m)] = [parityBit (shortcutCollatz^[k] n)] :=
        (List.append_right_inj (parityWord k n)).mp h
      exact (List.cons.inj hs).1
    have hml : m = m % p ∨ m = m % p + p :=
      residue_lift_children p m (by simpa only [p, pow_succ, Nat.mul_comm] using hm)
    have hnl : n = m % p ∨ n = m % p + p := by
      rw [hres]
      exact residue_lift_children p n (by simpa only [p, pow_succ, Nat.mul_comm] using hn)
    have hne : ∀ b : Bool, b ≠ !b := by intro b; cases b <;> decide
    rcases hml with hml | hml <;> rcases hnl with hnl | hnl
    · exact hml.trans hnl.symm
    · rw [hml, hnl] at hbit
      exact (hne _ (hbit.trans (next_parity_flip k (m % p)))).elim
    · rw [hml, hnl] at hbit
      exact (hne _ (hbit.symm.trans (next_parity_flip k (m % p)))).elim
    · exact hml.trans hnl.symm

theorem parity_eq_iff_modEq (k m n : ℕ) :
    parityWord k m = parityWord k n ↔ m ≡ n [MOD 2 ^ k] := by
  change _ ↔ m % 2 ^ k = n % 2 ^ k
  rw [parityWord_reduce k m, parityWord_reduce k n]
  have hp : 0 < (2 : ℕ) ^ k := by positivity
  exact ⟨parityWord_injective_below k (Nat.mod_lt m hp) (Nat.mod_lt n hp),
    congrArg (parityWord k)⟩

private theorem parityWord_succ_snoc (k n : ℕ) :
    parityWord (k + 1) n = parityWord k n ++ [parityBit (shortcutCollatz^[k] n)] :=
  parityWord_append k 1 n

theorem unique_parity_residue (k : ℕ) (w : ParityWord) (hw : w.length = k) :
    ∃! r, r < 2 ^ k ∧ parityWord k r = w := by
  suffices h : ∃ r, r < 2 ^ k ∧ parityWord k r = w by
    obtain ⟨r, hr⟩ := h
    exact ⟨r, hr, fun n hn => parityWord_injective_below k hn.1 hr.1 (hn.2.trans hr.2.symm)⟩
  induction k generalizing w with
  | zero =>
    have he : w = [] := List.eq_nil_of_length_eq_zero hw
    exact ⟨0, by decide, by rw [he]; rfl⟩
  | succ k ih =>
    have htake : (w.take k).length = k := by
      rw [List.length_take, hw, Nat.min_eq_left (Nat.le_succ k)]
    have hdrop : (w.drop k).length = 1 := by simp [hw]
    obtain ⟨b, hb⟩ := List.length_eq_one_iff.mp hdrop
    have hword : w.take k ++ [b] = w := by
      rw [← hb]
      exact List.take_append_drop k w
    obtain ⟨r, hr, hpar⟩ := ih _ htake
    by_cases hbit : parityBit (shortcutCollatz^[k] r) = b
    · refine ⟨r, ?_, ?_⟩
      · rw [pow_succ]
        omega
      · rw [parityWord_succ_snoc, hpar, hbit, hword]
    · refine ⟨r + 2 ^ k, ?_, ?_⟩
      · rw [pow_succ]
        omega
      · have hother : (!(parityBit (shortcutCollatz^[k] r))) = b := by
          generalize hlast : parityBit (shortcutCollatz^[k] r) = a at hbit ⊢
          cases a <;> cases b <;> simp_all
        rw [parityWord_succ_snoc, next_parity_flip, hother]
        have hl : parityWord k (r + 2 ^ k) = parityWord k r := by
          simpa only [Nat.mul_one] using parityWord_lift k r 1
        rw [hl, hpar, hword]

/-- The length-`k` Boolean words are in bijection with the residues modulo `2^k`. -/
noncomputable def parityResidueEquiv (k : ℕ) :
    Fin (2 ^ k) ≃ {w : ParityWord // w.length = k} := by
  refine Equiv.ofBijective (fun r => ⟨parityWord k r, parityWord_length k r⟩) ⟨?_, ?_⟩
  · intro r s h
    exact Fin.ext (parityWord_injective_below k r.isLt s.isLt (congrArg Subtype.val h))
  · intro w
    obtain ⟨r, hr, _⟩ := unique_parity_residue k w.val w.property
    exact ⟨⟨r, hr.1⟩, Subtype.ext hr.2⟩

/-- The signed affine margin of a word. -/
def margin (w : ParityWord) : ℤ := 2 ^ w.length - 3 ^ oddCount w

theorem descent_iff_affine_inequality (k n : ℕ) :
    shortcutCollatz^[k] n < n ↔
      (affineCorrection (parityWord k n) : ℤ) < margin (parityWord k n) * n := by
  let D : ℤ := 2 ^ k
  let A : ℤ := 3 ^ oddCount (parityWord k n)
  let B : ℤ := affineCorrection (parityWord k n)
  have h : D * (shortcutCollatz^[k] n : ℤ) = A * n + B := by
    dsimp [D, A, B]
    exact_mod_cast iterate_eq_affine_word k n
  have hp : 0 < D := by dsimp [D]; positivity
  rw [margin, parityWord_length]
  change _ ↔ B < (D - A) * n
  constructor
  · intro hn
    have hn' : (shortcutCollatz^[k] n : ℤ) < (n : ℤ) := by exact_mod_cast hn
    have hmul := Int.mul_lt_mul_of_pos_left hn' hp
    rw [h] at hmul
    linarith [sub_mul D A (n : ℤ)]
  · intro hmargin
    by_contra! hn
    have hn' : (n : ℤ) ≤ (shortcutCollatz^[k] n : ℤ) := by exact_mod_cast hn
    have hmul := Int.mul_le_mul_of_nonneg_left hn' (Int.le_of_lt hp)
    rw [h] at hmul
    linarith [sub_mul D A (n : ℤ)]

theorem descent_threshold (k n : ℕ) (hpos : 0 < margin (parityWord k n)) :
    shortcutCollatz^[k] n < n ↔
      (affineCorrection (parityWord k n) : ℤ) / margin (parityWord k n) < (n : ℤ) := by
  rw [descent_iff_affine_inequality, Int.ediv_lt_iff_lt_mul hpos, mul_comm (n : ℤ)]

theorem noncontracting_word_no_descent (k n : ℕ) (h : margin (parityWord k n) ≤ 0) :
    n ≤ shortcutCollatz^[k] n := by
  apply le_of_not_gt
  intro hdesc
  have hlt := (descent_iff_affine_inequality k n).mp hdesc
  have hmul := mul_nonpos_of_nonpos_of_nonneg h (show 0 ≤ (n : ℤ) by positivity)
  have hcorr : (0 : ℤ) ≤ affineCorrection (parityWord k n) := by positivity
  omega

/-- Surviving seeds have avoided strict descent throughout the specified horizon. -/
def Survives (k n : ℕ) : Prop :=
  2 ≤ n ∧ ∀ j ≤ k, n ≤ shortcutCollatz^[j] n

def survivorSet (k : ℕ) : Set ℕ := {n | Survives k n}

theorem survives_mono {i k n : ℕ} (hik : i ≤ k) (hs : Survives k n) : Survives i n :=
  ⟨hs.1, fun j hj => hs.2 j (hj.trans hik)⟩

theorem survivorSet_nested : Antitone survivorSet :=
  fun _ _ h _ hn => survives_mono h hn

theorem survives_iff_all_prefix_inequalities (k n : ℕ) :
    Survives k n ↔ 2 ≤ n ∧ ∀ j ≤ k,
      margin ((parityWord k n).take j) * n ≤
        (affineCorrection ((parityWord k n).take j) : ℤ) := by
  constructor
  · rintro ⟨hn, hs⟩
    refine ⟨hn, fun j hj => ?_⟩
    rw [parityWord_prefix j k n hj]
    exact le_of_not_gt (fun h => (not_lt_of_ge (hs j hj))
      ((descent_iff_affine_inequality j n).mpr h))
  · rintro ⟨hn, hs⟩
    refine ⟨hn, fun j hj => le_of_not_gt (fun h => ?_)⟩
    have hmargin := hs j hj
    rw [parityWord_prefix j k n hj] at hmargin
    exact (not_lt_of_ge hmargin) ((descent_iff_affine_inequality j n).mp h)

theorem survives_iff_contracting_thresholds (k n : ℕ) :
    Survives k n ↔ 2 ≤ n ∧ ∀ j ≤ k,
      0 < margin ((parityWord k n).take j) →
        (n : ℤ) ≤ (affineCorrection ((parityWord k n).take j) : ℤ) /
          margin ((parityWord k n).take j) := by
  constructor
  · rintro ⟨hn, hs⟩
    refine ⟨hn, fun j hj => ?_⟩
    rw [parityWord_prefix j k n hj]
    intro hpos
    exact le_of_not_gt (fun h => (not_lt_of_ge (hs j hj)) ((descent_threshold j n hpos).mpr h))
  · rintro ⟨hn, hs⟩
    refine ⟨hn, fun j hj => ?_⟩
    by_cases hpos : 0 < margin (parityWord j n)
    · have hbound := hs j hj
      rw [parityWord_prefix j k n hj] at hbound
      exact le_of_not_gt (fun h => (not_lt_of_ge (hbound hpos)) ((descent_threshold j n hpos).mp h))
    · exact noncontracting_word_no_descent j n (le_of_not_gt hpos)

end CollatzParityWord

#print axioms CollatzParityWord.shortcut_pos
#print axioms CollatzParityWord.iterate_pos
#print axioms CollatzParityWord.parityWord_length
#print axioms CollatzParityWord.parityWord_append
#print axioms CollatzParityWord.parityWord_prefix
#print axioms CollatzParityWord.AffineBlock.identity_comp
#print axioms CollatzParityWord.AffineBlock.comp_identity
#print axioms CollatzParityWord.AffineBlock.comp_assoc
#print axioms CollatzParityWord.toAffineBlock_append
#print axioms CollatzParityWord.toAffineBlock_denominator
#print axioms CollatzParityWord.toAffineBlock_multiplier
#print axioms CollatzParityWord.affineCorrection_append_bit
#print axioms CollatzParityWord.iterate_eq_affine_word
#print axioms CollatzParityWord.iterate_eq_affine_quotient
#print axioms CollatzParityWord.parityWord_lift
#print axioms CollatzParityWord.iterate_lift
#print axioms CollatzParityWord.next_parity_flip
#print axioms CollatzParityWord.residue_lift_children
#print axioms CollatzParityWord.parity_eq_iff_modEq
#print axioms CollatzParityWord.unique_parity_residue
#print axioms CollatzParityWord.parityResidueEquiv
#print axioms CollatzParityWord.descent_iff_affine_inequality
#print axioms CollatzParityWord.descent_threshold
#print axioms CollatzParityWord.noncontracting_word_no_descent
#print axioms CollatzParityWord.survives_mono
#print axioms CollatzParityWord.survivorSet_nested
#print axioms CollatzParityWord.survives_iff_all_prefix_inequalities
#print axioms CollatzParityWord.survives_iff_contracting_thresholds
