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

theorem value_add (k j n : ℕ) :
    value (k+j) n = value j (value k n) := by
  induction j with
  | zero => rfl
  | succ j ih =>
    change shortcut (value (k+j) n) = shortcut (value j (value k n))
    rw [ih]

theorem lowerAfterSteps (j n : ℕ) : n ≤ 2^j*value j n := by
  induction j with
  | zero => simp [value]
  | succ j ih =>
    have h : value j n ≤ 2*shortcut (value j n) := by
      unfold shortcut
      split <;> omega
    calc
      n ≤ 2^j*value j n := ih
      _ ≤ 2^j*(2*shortcut (value j n)) := Nat.mul_le_mul_left _ h
      _ = 2^(j+1)*value (j+1) n := by rw [pow_succ, value]; ring

theorem allOddNoDescent (k d : ℕ) (hk : k ≤ d) :
    2^d-1 ≤ value k (2^d-1) := by
  have hpow : 2^d = 2^k*2^(d-k) := by rw [← pow_add, Nat.add_sub_of_le hk]
  have hfactor : 2^k ≤ 3^k := Nat.pow_le_pow_left (by decide) _
  conv_rhs => rw [hpow, (allOdd k (2^(d-k)) (Nat.two_pow_pos _)).1]
  exact Nat.sub_le_sub_right (hpow ▸ Nat.mul_le_mul_right (2^(d-k)) hfactor) 1

theorem evenDepthPowerGap (m : ℕ) :
    2^m*(2^(2*m)-1) ≤ 3^(2*m)-1 := by
  have h8 : 2^m*2^(2*m)=8^m := by
    rw [pow_mul, ← mul_pow]
    rfl
  have h9 : 3^(2*m)=9^m := by rw [pow_mul]; rfl
  have h89 : 8^m ≤ 9^m := Nat.pow_le_pow_left (by decide) _
  have hp : 0 < 2^m := Nat.two_pow_pos _
  have hx : 2^m*(2^(2*m)-1)+2^m=8^m := by
    rw [← h8, ← Nat.mul_succ]
    congr 1
    have := Nat.two_pow_pos (2*m)
    omega
  omega

theorem plateauNoDescent (m k : ℕ) (hk : k ≤ 3*m) :
    2^(2*m)-1 ≤ value k (2^(2*m)-1) := by
  by_cases he : k ≤ 2*m
  · exact allOddNoDescent k (2*m) he
  · let j := k-2*m
    have hj : j ≤ m := by dsimp [j]; omega
    have hsplit : 2*m+j = k := by dsimp [j]; omega
    have ho : value (2*m) (2^(2*m)-1)=3^(2*m)-1 := by
      simpa using (allOdd (2*m) 1 (by decide)).1
    rw [← hsplit, value_add, ho]
    have hg : 2^j*(2^(2*m)-1) ≤ 3^(2*m)-1 :=
      (Nat.mul_le_mul_right _ (Nat.pow_le_pow_right (by decide) hj)).trans
        (evenDepthPowerGap m)
    have hs := hg.trans (lowerAfterSteps j (3^(2*m)-1))
    by_contra! h
    exact (not_lt_of_ge hs) (Nat.mul_lt_mul_of_pos_left h (Nat.two_pow_pos _))

theorem plateauRepresentative (m d : ℕ) (hd : 2*m ≤ d) :
    (2^(2*m)-1) % 2^d = 2^(2*m)-1 := by
  apply Nat.mod_eq_of_lt
  have hp := Nat.two_pow_pos (2*m)
  have hle : 2^(2*m) ≤ 2^d := Nat.pow_le_pow_right (by decide) hd
  omega

theorem plateauSurvives (m d : ℕ) (hm : 1 ≤ m)
    (hl : 2*m ≤ d) (hu : d ≤ 3*m) :
    let n := 2^(2*m)-1
    1 < n ∧ n % 2^d = n ∧ ∀ k ≤ d, n ≤ value k n := by
  have hpow : 2^2 ≤ 2^(2*m) := Nat.pow_le_pow_right (by decide) (by omega)
  exact ⟨by omega, plateauRepresentative m d hl,
    fun k hk => plateauNoDescent m k (hk.trans hu)⟩

def oddCount : ℕ → ℕ → ℕ
  | 0, _ => 0
  | k+1, n => oddCount k n + value k n % 2

theorem evenScaled (x : ℕ) (h : x % 2 = 0) :
    2*shortcut x = x := by
  simp only [shortcut, if_pos h]
  omega

theorem oddScaled (n x : ℕ) (h : x % 2 ≠ 0) (hn : n ≤ x) :
    n*(2*shortcut x) ≤ (3*n+1)*x := by
  have hh : 2*shortcut x = 3*x+1 := by
    simp only [shortcut, if_neg h]
    omega
  rw [hh]
  calc
    _ = 3*n*x+n := by ring
    _ ≤ 3*n*x+x := Nat.add_le_add_left hn _
    _ = _ := by ring

theorem survivalEnvelope (n k : ℕ) (live : ∀ i < k, n ≤ value i n) :
    2^k*n^(oddCount k n)*value k n ≤ (3*n+1)^(oddCount k n)*n := by
  induction k with
  | zero => simp [oddCount, value]
  | succ k ih =>
    let x := value k n
    let a := oddCount k n
    have prev : 2^k*n^a*x ≤ (3*n+1)^a*n :=
      ih (fun i hi => live i (Nat.lt_trans hi (Nat.lt_succ_self k)))
    change 2^(k+1)*n^(a+x%2)*shortcut x ≤ (3*n+1)^(a+x%2)*n
    by_cases he : x%2 = 0
    · rw [he, Nat.add_zero, pow_succ]
      calc
        _ = (2^k*n^a)*(2*shortcut x) := by ring
        _ = 2^k*n^a*x := by rw [evenScaled x he]
        _ ≤ _ := prev
    · have ho : x%2 = 1 := by omega
      rw [ho, pow_succ n, pow_succ (3*n+1), pow_succ 2]
      calc
        _ = (2^k*n^a)*(n*(2*shortcut x)) := by ring
        _ ≤ (2^k*n^a)*((3*n+1)*x) := Nat.mul_le_mul_left _
          (oddScaled n x he (live k (Nat.lt_succ_self k)))
        _ = (3*n+1)*(2^k*n^a*x) := by ring
        _ ≤ (3*n+1)*((3*n+1)^a*n) := Nat.mul_le_mul_left _ prev
        _ = _ := by ring

/-- On a surviving branch, the odd count of each prefix must meet this bound. -/
theorem survivalOddBudget (n k : ℕ) (hn : 0 < n)
    (live : ∀ i ≤ k, n ≤ value i n) :
    2^k*n^(oddCount k n) ≤ (3*n+1)^(oddCount k n) := by
  have h₁ := Nat.mul_le_mul_left (2^k*n^(oddCount k n)) (live k le_rfl)
  have h₂ := survivalEnvelope n k (fun i hi => live i (Nat.le_of_lt hi))
  exact Nat.le_of_mul_le_mul_right (h₁.trans h₂) hn

theorem exitByOddBudget (n k : ℕ) (hn : 0 < n)
    (budget : (3*n+1)^(oddCount k n) < 2^k*n^(oddCount k n)) :
    ∃ j ≤ k, value j n < n := by
  by_contra! h
  exact (not_lt_of_ge (survivalOddBudget n k hn h)) budget

/-- A representative's verified exit remains an exit at every deeper precision. -/
theorem cannotKeepRepresentative (n depth : ℕ) (hn : 0 < n)
    (budget : (3*n+1)^(oddCount depth n) < 2^depth*n^(oddCount depth n)) :
    ∀ d ≥ depth, ¬ (∀ j ≤ d, n ≤ value j n) := by
  obtain ⟨j, hj, h⟩ := exitByOddBudget n depth hn budget
  intro d hd live
  exact (not_lt_of_ge (live j (hj.trans hd))) h

theorem oddCount_le (k n : ℕ) : oddCount k n ≤ k := by
  induction k with
  | zero => exact Nat.le_refl 0
  | succ k ih =>
    have hp := Nat.mod_lt (value k n) (by decide : 0 < 2)
    simp only [oddCount]
    omega

theorem cycleAfterOne (h n c : ℕ) (hh : value h n = 1) :
    value (h+2*c) n = 1 ∧ oddCount (h+2*c) n = oddCount h n+c := by
  induction c with
  | zero => simpa using hh
  | succ c ih =>
    obtain ⟨hv, hc⟩ := ih
    rw [show h+2*(c+1) = (h+2*c)+2 by omega]
    change shortcut (shortcut (value (h+2*c) n)) = 1 ∧
      oddCount (h+2*c) n + value (h+2*c) n%2 +
        shortcut (value (h+2*c) n)%2 = oddCount h n+(c+1)
    rw [hv, hc]
    change 1 = 1 ∧ oddCount h n+c+1+0 = oddCount h n+(c+1)
    omega

theorem sixOddFactor (n : ℕ) (hn : 2 ≤ n) :
    (3*n+1)^6 < 2^11*n^6 := by
  have hl : 2*(3*n+1) ≤ 7*n := by omega
  have hp := Nat.pow_le_pow_left hl 6
  rw [mul_pow, mul_pow] at hp
  have hpos : 0 < n^6 := Nat.pow_pos (by omega)
  have hr : (7:ℕ)^6*n^6 < 2^17*n^6 :=
    Nat.mul_lt_mul_of_pos_right (by decide) hpos
  have hd : 2^17*n^6 = 2^6*(2^11*n^6) := by ring
  rw [hd] at hr
  exact Nat.lt_of_mul_lt_mul_left (lt_of_le_of_lt hp hr)

theorem budgetAfterOne (n h : ℕ) (hn : 2 ≤ n) (hh : value h n = 1) :
    let k := 11*h
    (3*n+1)^(oddCount k n) < 2^k*n^(oddCount k n) := by
  let k := 11*h
  let a := oddCount k n
  have hhpos : 0 < h := by
    by_contra! h0
    have hz : h = 0 := by omega
    subst h
    change n = 1 at hh
    omega
  have hc := (cycleAfterOne h n (5*h) hh).2
  rw [show h+2*(5*h)=k by dsimp [k]; omega] at hc
  have ha : a ≤ 6*h := by
    dsimp [a]
    rw [hc]
    have hp := oddCount_le h n
    omega
  have hg := Nat.pow_lt_pow_left (sixOddFactor n hn) hhpos.ne'
  rw [← pow_mul, mul_pow, ← pow_mul, ← pow_mul] at hg
  have hg' : (3*n+1)^(6*h) < 2^k*n^(6*h) := hg
  have hsplit : a+(6*h-a)=6*h := Nat.add_sub_of_le ha
  have hf : n^(6*h-a) ≤ (3*n+1)^(6*h-a) :=
    Nat.pow_le_pow_left (by omega) _
  change (3*n+1)^a < 2^k*n^a
  by_contra! hbad
  have hmul := Nat.mul_le_mul hbad hf
  apply (Nat.lt_irrefl (2^k*n^(6*h)))
  calc
    2^k*n^(6*h) = (2^k*n^a)*n^(6*h-a) := by
      rw [Nat.mul_assoc, ← pow_add, hsplit]
    _ ≤ (3*n+1)^a*(3*n+1)^(6*h-a) := hmul
    _ = (3*n+1)^(6*h) := by rw [← pow_add, hsplit]
    _ < 2^k*n^(6*h) := hg'

#print axioms budgetAfterOne

theorem valuePositive (k n : ℕ) (hn : 0 < n) : 0 < value k n := by
  induction k with
  | zero => exact hn
  | succ k ih =>
    rw [value]
    generalize value k n = x at ih ⊢
    unfold shortcut
    split <;> omega

theorem universalBudgetIffReachesOne :
    (∀ n > 1, ∃ k, (3*n+1)^(oddCount k n) < 2^k*n^(oddCount k n)) ↔
    (∀ n > 0, ∃ k, value k n = 1) := by
  constructor
  · intro budget n
    induction n using Nat.strong_induction_on with
    | h n ih =>
      intro hn
      by_cases he : n = 1
      · exact ⟨0, he⟩
      · obtain ⟨k, hk⟩ := budget n (by omega)
        obtain ⟨j, _, hdesc⟩ := exitByOddBudget n k hn hk
        obtain ⟨t, ht⟩ := ih _ hdesc (valuePositive j n hn)
        exact ⟨j+t, by rw [value_add, ht]⟩
  · intro reaches n hn
    obtain ⟨h, hh⟩ := reaches n (by omega)
    exact ⟨11*h, budgetAfterOne n h (by omega) hh⟩

#print axioms universalBudgetIffReachesOne

set_option maxRecDepth 8192 in
set_option maxHeartbeats 3000000 in
theorem budgetExample27 :
    oddCount 65 27 = 40 ∧ (3*27+1)^(oddCount 65 27) < 2^65*27^(oddCount 65 27) ∧
      value 59 27 < 27 ∧ ∀ k : Fin 59, 27 ≤ value k.val 27 := by
  decide +kernel

#print axioms budgetExample27

#print axioms survivalEnvelope
#print axioms survivalOddBudget
#print axioms exitByOddBudget
#print axioms cannotKeepRepresentative

#print axioms plateauSurvives
#print axioms plateauNoDescent
#print axioms plateauRepresentative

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
