import Mathlib.Logic.Function.Iterate
import Mathlib.Tactic.Ring

namespace ResidueDescent

def shortcut (n : ℕ) := if n % 2 = 0 then n / 2 else (3*n+1)/2
def multiplier (n : ℕ) := if n % 2 = 0 then 1 else 3

def value : ℕ → ℕ → ℕ
  | 0, n => n
  | k+1, n => shortcut (value k n)

def coefficient : ℕ → ℕ → ℕ
  | 0, _ => 1
  | k+1, n => multiplier (value k n) * coefficient k n

theorem shortcutLift (n t : ℕ) :
    shortcut (n+2*t) = shortcut n + multiplier n*t := by
  have h : (n+2*t) % 2 = n % 2 := by omega
  unfold shortcut multiplier
  rw [h]
  split <;> omega

theorem lift (k n t : ℕ) :
    value k (n+2^k*t) = value k n + coefficient k n*t := by
  induction k generalizing t with
  | zero => simp [value, coefficient]
  | succ k ih =>
    have hs : 2^(k+1)*t = 2^k*(2*t) := by rw [pow_succ]; ring
    rw [hs, value, ih (2*t), value, coefficient]
    have ht : coefficient k n*(2*t) = 2*(coefficient k n*t) := by ring
    rw [ht, shortcutLift]
    ring

theorem shortcutLower (n : ℕ) : multiplier n*n ≤ 2*shortcut n := by
  unfold multiplier shortcut
  split <;> omega

theorem affineLower (k n : ℕ) : coefficient k n*n ≤ 2^k*value k n := by
  induction k with
  | zero => simp [coefficient, value]
  | succ k ih =>
    rw [value, coefficient, pow_succ]
    calc
      _ = multiplier (value k n)*(coefficient k n*n) := by ring
      _ ≤ multiplier (value k n)*(2^k*value k n) := Nat.mul_le_mul_left _ ih
      _ = 2^k*(multiplier (value k n)*value k n) := by ring
      _ ≤ 2^k*(2*shortcut (value k n)) := Nat.mul_le_mul_left _ (shortcutLower _)
      _ = _ := by ring

theorem descentForcesContraction (k n : ℕ) (h : value k n < n) :
    coefficient k n < 2^k := by
  by_contra! hA
  have h₁ := Nat.mul_le_mul_right n hA
  have h₂ := Nat.mul_lt_mul_of_pos_left h (Nat.two_pow_pos k)
  exact (not_lt_of_ge (h₁.trans (affineLower k n))) h₂

/-- One descent at the base of a progression certifies every upward lift. -/
theorem descentLifts (k extra r t : ℕ) (h : value k r < r) :
    value k (r+2^(k+extra)*t) < r+2^(k+extra)*t := by
  rw [pow_add, Nat.mul_assoc, lift]
  have hm := Nat.mul_le_mul_right (2^extra*t)
    (Nat.le_of_lt (descentForcesContraction k r h))
  exact Nat.add_lt_add_of_lt_of_le h hm

theorem allOdd (k t : ℕ) (ht : 0 < t) :
    value k (2^k*t-1) = 3^k*t-1 ∧ coefficient k (2^k*t-1) = 3^k := by
  induction k generalizing t with
  | zero => simp [value, coefficient]
  | succ k ih =>
    have hp : 2^(k+1)*t = 2^k*(2*t) := by rw [pow_succ]; ring
    obtain ⟨hv, hc⟩ := ih (2*t) (by omega)
    rw [hp, value, coefficient, hv, hc]
    have he : 3^k*(2*t)=2*(3^k*t) := by ring
    rw [he]
    have hpos : 0 < 3^k*t := Nat.mul_pos (Nat.pow_pos (by decide)) ht
    have hodd : (2*(3^k*t)-1)%2 ≠ 0 := by omega
    have hr : 3^(k+1)*t = 3*(3^k*t) := by rw [pow_succ]; ring
    unfold shortcut multiplier
    simp only [if_neg hodd]
    constructor
    · rw [hr]
      omega
    · rw [pow_succ, Nat.mul_comm]

theorem classCertificateIff (k extra r : ℕ) :
    (∀ t, value k (r+2^(k+extra)*t) < r+2^(k+extra)*t) ↔ value k r < r := by
  constructor
  · intro h
    simpa using h 0
  · intro h t
    exact descentLifts k extra r t h

theorem precisionComplete (n : ℕ) :
    (∃ k extra, ∀ t, value k (n % 2^(k+extra)+2^(k+extra)*t) <
      n % 2^(k+extra)+2^(k+extra)*t) ↔ ∃ k, value k n < n := by
  constructor
  · rintro ⟨k, extra, h⟩
    exact ⟨k, by simpa only [Nat.mod_add_div] using h (n / 2^(k+extra))⟩
  · rintro ⟨k, hk⟩
    refine ⟨k, n, ?_⟩
    have hp : n < 2^(k+n) := by
      calc
        n < 2^n := Nat.lt_two_pow_self
        _ ≤ 2^(k+n) := Nat.pow_le_pow_right (by decide) (by omega)
    rw [Nat.mod_eq_of_lt hp]
    intro t
    exact descentLifts k n n t hk

def standard (n : ℕ) := if n % 2 = 0 then n/2 else 3*n+1

theorem shortcutStandard (n : ℕ) : ∃ s, standard^[s] n = shortcut n := by
  by_cases h : n%2 = 0
  · exact ⟨1, by simp [standard, shortcut, h]⟩
  · refine ⟨2, ?_⟩
    rw [show (2:ℕ) = 1+1 from rfl, Function.iterate_add_apply]
    have he : (3*n+1)%2 = 0 := by omega
    simp [standard, shortcut, h, he]

theorem shortcutStandardIterate (k n : ℕ) : ∃ s, standard^[s] n = value k n := by
  induction k with
  | zero => exact ⟨0, rfl⟩
  | succ k ih =>
    obtain ⟨s, hs⟩ := ih
    obtain ⟨j, hj⟩ := shortcutStandard (value k n)
    exact ⟨j+s, by rw [Function.iterate_add_apply, hs, hj, value]⟩

theorem firstFrontierClass (t : ℕ) : value 2 (5+4*t) < 5+4*t := by
  exact descentLifts 2 0 5 t (by decide)

set_option maxRecDepth 8192 in
theorem slowFrontierClass (t : ℕ) :
    value 105 (9444732965739290428095+2^105*t) <
      9444732965739290428095+2^105*t := by
  exact descentLifts 105 0 _ t (by decide +kernel)

theorem boundedSurvivor (r : ℕ → ℕ) (B : ℕ)
    (mono : ∀ i j, i ≤ j → r i ≤ r j)
    (positive : ∀ d, 1 < r d) (bound : ∀ d, r d ≤ B)
    (live : ∀ d k, k ≤ d → r d ≤ value k (r d)) :
    ∃ n > 1, ∀ k, n ≤ value k n := by
  induction B with
  | zero => exact (by have := positive 0; have := bound 0; omega)
  | succ B ih =>
    by_cases h : ∃ d, r d = B+1
    · obtain ⟨d, hd⟩ := h
      refine ⟨r d, positive d, ?_⟩
      intro k
      have he : r (max d k) = r d := by
        have hl := mono d (max d k) (Nat.le_max_left _ _)
        have hu := bound (max d k)
        omega
      simpa only [he] using live (max d k) k (Nat.le_max_right _ _)
    · exact ih (fun d => by
        have hl := bound d
        have hn : r d ≠ B+1 := fun e => h ⟨d, e⟩
        omega)

set_option maxRecDepth 8192 in
set_option maxHeartbeats 3000000 in
theorem slowFrontierFirstDescent : ∀ k : Fin 105,
    9444732965739290428095 ≤ value k.val 9444732965739290428095 := by
  decide +kernel

#print axioms slowFrontierFirstDescent
#print axioms boundedSurvivor
#print axioms classCertificateIff
#print axioms precisionComplete
#print axioms shortcutStandardIterate
#print axioms firstFrontierClass
#print axioms slowFrontierClass
#print axioms lift
#print axioms affineLower
#print axioms descentForcesContraction
#print axioms descentLifts
#print axioms allOdd

end ResidueDescent
