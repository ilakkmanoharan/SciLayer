import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.Order.Field.Rat
import Mathlib.Data.Fintype.Card
import Mathlib.Logic.Function.Iterate
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity

set_option autoImplicit false
set_option linter.unusedSectionVars false
namespace UAC
open Function Finset
open scoped BigOperators

-- Typed systems; arbitrary carrier types.
structure System (X : Type*) where
  step : X → X

def trajectory {X : Type*} (F : X → X) (x : X) : Nat → X
  | 0 => x
  | n+1 => F (trajectory F x n)

theorem uac002 {X : Type*} (F : X → X) (x : X) (n : Nat) :
    trajectory F x n = (F^[n]) x := by
  induction n with
  | zero => rfl
  | succ n ih => rw [trajectory, ih, Function.iterate_succ_apply' ]

def ExactFactor {X Y : Type*} (F : X → X) (G : Y → Y) (q : X → Y) : Prop :=
  ∀ x, q (F x) = G (q x)

def Congruence {X Y : Type*} (F : X → X) (q : X → Y) : Prop :=
  ∀ x z, q x = q z → q (F x) = q (F z)

theorem uac004 {X Y : Type*} (F : X → X) (q : X → Y) (hs : Surjective q) :
    Congruence F q ↔ ∃! G, ExactFactor F G q := by
  constructor
  · intro h
    let r : Y → X := fun y => Classical.choose (hs y)
    have hr : ∀ y, q (r y) = y := fun y => Classical.choose_spec (hs y)
    let G : Y → Y := fun y => q (F (r y))
    have hG : ExactFactor F G q := fun x => h x (r (q x)) (hr (q x)).symm
    refine ⟨G, hG, ?_⟩
    intro G' hG'
    funext y
    obtain ⟨x, rfl⟩ := hs y
    exact (hG' x).symm.trans (hG x)
  · rintro ⟨G,hG,_⟩ x z hx
    rw [hG x, hG z, hx]

theorem uac005 {X Y : Type*} (F : X → X) (G : Y → Y) (q : X → Y) :
    ExactFactor F G q ↔ ∀ n x, q (trajectory F x n) = trajectory G (q x) n := by
  constructor
  · intro h n x
    induction n with
    | zero => rfl
    | succ n ih => exact (h _).trans (congrArg G ih)
  · intro h x
    exact h 1 x

theorem uac006 {X Y Z : Type*} {F : X → X} {G : Y → Y} {H : Z → Z}
    {q : X → Y} {r : Y → Z} (hq : ExactFactor F G q) (hr : ExactFactor G H r) :
    ExactFactor F H (r ∘ q) := fun x => (congrArg r (hq x)).trans (hr (q x))

theorem uac007 {X Y A : Type*} {F : X → X} {G : Y → Y} {q : X → Y}
    (h : ExactFactor F G q) (O : Y → A) (x z : X) (hz : q x = q z) (n : Nat) :
    O (q (trajectory F x n)) = O (q (trajectory F z n)) := by
  rw [(uac005 F G q).mp h n x, (uac005 F G q).mp h n z, hz]

theorem uac008 {X Y : Type*} {F : X → X} {G : Y → Y} {q : X → Y}
    (h : ExactFactor F G q) (x : X) (n : Nat) (hx : trajectory F x n = x) :
    trajectory G (q x) n = q x := by
  rw [← (uac005 F G q).mp h n x, hx]

theorem uac009_repeat {X : Type*} [Fintype X] (F : X → X) (x : X) :
    ∃ i j : Fin (Fintype.card X + 1), i ≠ j ∧ trajectory F x i = trajectory F x j := by
  classical
  by_contra h
  push Not at h
  have hi : Injective (fun i : Fin (Fintype.card X+1) => trajectory F x i) := by
    intro i j he
    by_contra hn
    exact h i j hn he
  have hc := Fintype.card_le_of_injective _ hi
  simp at hc

theorem uac010 {X Y : Type*} {F : X → X} {G : Y → Y} {q : X → Y}
    (h : ExactFactor F G q) (A : Y → Prop) (x : X) :
    (∃ n, A (q (trajectory F x n))) ↔ ∃ n, A (trajectory G (q x) n) := by
  simp_rw [(uac005 F G q).mp h]

-- Finite stochastic algebra over any ordered field K.
section Stochastic
variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
variable {X Y Z W : Type*} [Fintype X] [Fintype Y] [Fintype Z] [Fintype W]
theorem mul_sum_uac {I : Type*} (s : Finset I) (a : K) (f : I → K) :
    a * (∑ i ∈ s, f i) = ∑ i ∈ s, a * f i := by
  classical
  induction s using Finset.induction_on with
  | empty => simp
  | insert i s hi ih => simp [hi, mul_add, ih]
theorem sum_mul_uac {I : Type*} (s : Finset I) (a : K) (f : I → K) :
    (∑ i ∈ s, f i) * a = ∑ i ∈ s, f i * a := by
  simp_rw [mul_comm _ a]
  exact mul_sum_uac s a f
theorem delta_sum {I : Type*} [Fintype I] [DecidableEq I] (i : I) (f : I → K) :
    (∑ j, if i = j then f j else 0) = f i := by
  rw [Finset.sum_eq_single i]
  · simp
  · intro j _ hj
    simp [Ne.symm hj]
  · simp

def Prob (p : X → K) : Prop := (∀ x, 0 ≤ p x) ∧ ∑ x, p x = 1
def Kernel (P : X → Y → K) : Prop := ∀ x, Prob (P x)
def evolve (p : X → K) (P : X → Y → K) (y : Y) : K := ∑ x, p x * P x y
def comp (P : X → Y → K) (Q : Y → Z → K) (x : X) (z : Z) : K := evolve (P x) Q z

theorem uac012 {p : X → K} {P : X → Y → K} (hp : Prob p) (hP : Kernel P) :
    Prob (evolve p P) := by
  constructor
  · intro y
    exact sum_nonneg fun x _ => mul_nonneg (hp.1 x) ((hP x).1 y)
  · unfold evolve
    rw [sum_comm]
    simp_rw [← mul_sum_uac, fun x => (hP x).2, mul_one]
    exact hp.2

def indicator [DecidableEq Y] (q : X → Y) (x : X) (y : Y) : K :=
  if q x = y then 1 else 0
def push [DecidableEq Y] (q : X → Y) (p : X → K) : Y → K :=
  evolve p (indicator q)
theorem indicator_kernel [DecidableEq Y] (q : X → Y) :
    Kernel (indicator (K:=K) q) := by
  intro x
  constructor
  · intro y
    unfold indicator
    split <;> simp
  · exact delta_sum (K:=K) (q x) (fun _ => 1)

theorem uac013 [DecidableEq Y] (q : X → Y) {p : X → K} (hp : Prob p) :
    Prob (push q p) := uac012 hp (indicator_kernel q)

theorem uac021_assoc (p : X → K) (P : X → Y → K) (Q : Y → Z → K) :
    evolve (evolve p P) Q = evolve p (comp P Q) := by
  funext z
  simp only [evolve, comp]
  simp_rw [sum_mul_uac, mul_sum_uac, mul_assoc]
  exact sum_comm

theorem uac021_kernel {P : X → Y → K} {Q : Y → Z → K} (hP : Kernel P) (hQ : Kernel Q) :
    Kernel (comp P Q) := fun x => uac012 (hP x) hQ

def Row [DecidableEq Y] (P : X → X → K) (q : X → Y) (x : X) : Y → K := push q (P x)
def Lumpable [DecidableEq Y] (P : X → X → K) (q : X → Y) : Prop :=
  ∀ x z, q x = q z → Row P q x = Row P q z

theorem uac015 [DecidableEq Y] {P : X → X → K} {q : X → Y}
    (hP : Kernel P) (h : Lumpable P q) (s : Y → X) (hs : ∀ y, q (s y) = y) :
    ∃! Q : Y → Y → K, Kernel Q ∧ ∀ x, Row P q x = Q (q x) := by
  let Q := fun y => Row P q (s y)
  refine ⟨Q, ⟨fun y => uac013 q (hP (s y)), fun x => h x (s (q x)) (hs (q x)).symm⟩, ?_⟩
  intro Q' hQ'
  funext y b
  have h' := congrFun (hQ'.2 (s y)) b
  rw [hs y] at h'
  exact h'.symm

theorem uac016 [DecidableEq Y] {P : X → X → K} {Q : Y → Y → K} {q : X → Y}
    (h : ∀ x, Row P q x = Q (q x)) (p : X → K) :
    push q (evolve p P) = evolve (push q p) Q := by
  unfold push
  rw [uac021_assoc, uac021_assoc]
  congr 1
  funext x y
  change Row P q x y = _
  rw [h x]
  simp only [comp, evolve, indicator, ite_mul, one_mul, zero_mul]
  exact (delta_sum (q x) (fun b => Q b y)).symm

theorem uac017 [DecidableEq Y] {P : X → X → K} {Q : Y → Y → K} {q : X → Y}
    (h : ∀ x, Row P q x = Q (q x)) (p : X → K) (n : Nat) :
    push q (trajectory (fun a => evolve a P) p n) =
      trajectory (fun a => evolve a Q) (push q p) n :=
  (uac005 (fun a => evolve a P) (fun a => evolve a Q) (push q)).mp (uac016 h) n p

theorem uac018 [DecidableEq X] [DecidableEq Y] {P : X → X → K} {Q : Y → Y → K} {q : X → Y}
    (h : ∀ p : X → K, Prob p → push q (evolve p P) = evolve (push q p) Q) :
    ∀ x, Row P q x = Q (q x) := by
  intro x
  let p : X → K := indicator id x
  have hp : Prob p := indicator_kernel id x
  have he : evolve p P = P x := by
    funext z
    simp only [p, evolve, indicator, id_eq, ite_mul, one_mul, zero_mul]
    exact delta_sum x (fun j => P j z)
  have hpush : push q p = indicator id (q x) := by
    funext b
    simp only [p, push, evolve, indicator, id_eq, ite_mul, one_mul, zero_mul]
    exact delta_sum x (fun j => if q j = b then 1 else 0)
  have hh := h p hp
  rw [he, hpush] at hh
  change Row P q x = _ at hh
  rw [hh]
  funext b
  simp only [evolve, indicator, id_eq, ite_mul, one_mul, zero_mul]
  exact delta_sum (q x) (fun j => Q j b)

theorem uac019 [DecidableEq X] [DecidableEq Y] {P : X → X → K} {q : X → Y}
    (hP : Kernel P) (s : Y → X) (hs : ∀ y, q (s y) = y) :
    Lumpable P q ↔ ∃! Q : Y → Y → K, Kernel Q ∧
      ∀ p : X → K, Prob p → push q (evolve p P) = evolve (push q p) Q := by
  have equiv (Q : Y → Y → K) :
      (Kernel Q ∧ ∀ x, Row P q x = Q (q x)) ↔
      (Kernel Q ∧ ∀ p : X → K, Prob p → push q (evolve p P) = evolve (push q p) Q) := by
    constructor
    · rintro ⟨hk, hh⟩
      exact ⟨hk, fun p _ => uac016 hh p⟩
    · rintro ⟨hk, hh⟩
      exact ⟨hk, uac018 hh⟩
  constructor
  · intro h
    obtain ⟨Q,hQ,hu⟩ := uac015 hP h s hs
    exact ⟨Q,(equiv Q).mp hQ, fun R hR => hu R ((equiv R).mpr hR)⟩
  · rintro ⟨Q,hQ,_⟩ x z hx
    have h := ((equiv Q).mpr hQ).2
    rw [h x, h z, hx]

theorem uac023 [DecidableEq Y] {P : X → X → K} {Q : Y → Y → K} {q : X → Y}
    (h : ∀ x, Row P q x = Q (q x)) {p : X → K} (hp : evolve p P = p) :
    evolve (push q p) Q = push q p := by rw [← uac016 h, hp]

def TV (p q : X → K) : K := (∑ x, |p x - q x|) / 2
theorem tv_nonneg (p q : X → K) : 0 ≤ TV p q := by
  unfold TV
  positivity
theorem tv_symm (p q : X → K) : TV p q = TV q p := by
  unfold TV
  simp_rw [abs_sub_comm]
theorem tv_triangle (p q r : X → K) : TV p r ≤ TV p q + TV q r := by
  unfold TV
  have h : (∑ x, |p x - r x|) ≤ ∑ x, (|p x - q x| + |q x - r x|) :=
    sum_le_sum fun x _ => abs_sub_le _ _ _
  rw [sum_add_distrib] at h
  linarith
theorem uac027_bound {p q : X → K} (hp : Prob p) (hq : Prob q) : TV p q ≤ 1 := by
  unfold TV
  have h : (∑ x, |p x - q x|) ≤ ∑ x, (p x + q x) := by
    apply sum_le_sum
    intro x _
    rw [abs_le]
    constructor <;> linarith [hp.1 x,hq.1 x]
  rw [sum_add_distrib,hp.2,hq.2] at h
  linarith

def EpsLumpable [DecidableEq Y] (P : X → X → K) (q : X → Y) (eps : K) : Prop :=
  0 ≤ eps ∧ ∀ x z, q x = q z → TV (Row P q x) (Row P q z) ≤ eps

theorem uac032 [DecidableEq Y] {P : X → X → K} {q : X → Y} {eps : K}
    (h : EpsLumpable P q eps) (s : Y → X) (hs : ∀ y, q (s y) = y) (x : X) :
    TV (Row P q x) (Row P q (s (q x))) ≤ eps := h.2 x _ (hs _).symm

theorem uac013_comp [DecidableEq Y] [DecidableEq Z] (q : X → Y) (r : Y → Z) (p : X → K) :
    push (r ∘ q) p = push r (push q p) := by
  unfold push
  rw [uac021_assoc]
  congr 1
  funext x z
  simp only [comp, evolve, indicator, Function.comp_apply, ite_mul, one_mul, zero_mul]
  exact (delta_sum (q x) (fun b => if r b = z then 1 else 0)).symm

theorem uac022 [DecidableEq Y] [DecidableEq Z]
    {P : X → X → K} {Q : Y → Y → K} {J : Z → Z → K} {q : X → Y} {r : Y → Z}
    (h : ∀ x, Row P q x = Q (q x)) (hr : ∀ y, Row Q r y = J (r y)) :
    ∀ x, Row P (r ∘ q) x = J ((r ∘ q) x) := by
  intro x
  change push (r ∘ q) (P x) = J (r (q x))
  rw [uac013_comp]
  change push r (Row P q x) = _
  rw [h x]
  exact hr (q x)

theorem tv_zero_iff (p q : X → K) : TV p q = 0 ↔ p = q := by
  constructor
  · intro h
    unfold TV at h
    have h0 : (∑ x, |p x - q x|) = 0 := by linarith
    have hz := (sum_eq_zero_iff_of_nonneg (fun x _ => abs_nonneg (p x - q x))).mp h0
    funext x
    have hx := hz x (mem_univ x)
    exact sub_eq_zero.mp (abs_eq_zero.mp hx)
  · rintro rfl
    simp [TV]

theorem abs_scale (a b : K) (ha : 0 ≤ a) : |a*b| = a*|b| := by
  rcases le_total 0 b with hb | hb
  · rw [abs_of_nonneg hb, abs_of_nonneg (mul_nonneg ha hb)]
  · rw [abs_of_nonpos hb, abs_of_nonpos (mul_nonpos_of_nonneg_of_nonpos ha hb), mul_neg]

theorem uac028 (w : X → K) (p q : X → Y → K) (hw : ∀ x, 0 ≤ w x) :
    TV (evolve w p) (evolve w q) ≤ ∑ x, w x * TV (p x) (q x) := by
  unfold TV evolve
  have h : (∑ y, |(∑ x, w x*p x y) - ∑ x, w x*q x y|) ≤
      ∑ y, ∑ x, w x*|p x y-q x y| := by
    apply sum_le_sum
    intro y _
    rw [← sum_sub_distrib]
    simp_rw [← mul_sub]
    calc
      _ ≤ ∑ x, |w x*(p x y-q x y)| := abs_sum_le_sum_abs _ _
      _ = _ := sum_congr rfl fun x _ => abs_scale _ _ (hw x)
  rw [sum_comm] at h
  simp_rw [← mul_sum_uac] at h
  have hh := div_le_div_of_nonneg_right h (show (0:K) ≤ 2 by norm_num)
  convert hh using 1
  simp only [div_eq_mul_inv]
  rw [sum_mul_uac]
  apply sum_congr rfl
  intro x _
  ring

theorem uac030 (p q : X → K) {P : X → Y → K} (hP : Kernel P) :
    TV (evolve p P) (evolve q P) ≤ TV p q := by
  unfold TV evolve
  apply div_le_div_of_nonneg_right _ (by norm_num)
  calc
    _ ≤ ∑ y, ∑ x, |p x-q x| * P x y := by
      apply sum_le_sum
      intro y _
      rw [← sum_sub_distrib]
      simp_rw [← sub_mul]
      calc
        _ ≤ ∑ x, |(p x-q x)*P x y| := abs_sum_le_sum_abs _ _
        _ = _ := by
          apply sum_congr rfl
          intro x _
          rw [mul_comm (p x-q x), abs_scale _ _ ((hP x).1 y), mul_comm]
    _ = _ := by
      rw [sum_comm]
      simp_rw [← mul_sum_uac, fun x => (hP x).2, mul_one]

theorem uac029 [DecidableEq Y] (q : X → Y) (p r : X → K) :
    TV (push q p) (push q r) ≤ TV p r := uac030 p r (indicator_kernel q)

theorem uac033_bound (w : X → K) (p q : X → Y → K) (hw : Prob w) {eps : K}
    (h : ∀ x, TV (p x) (q x) ≤ eps) :
    TV (evolve w p) (evolve w q) ≤ eps := by
  calc
    _ ≤ ∑ x, w x * TV (p x) (q x) := uac028 w p q hw.1
    _ ≤ ∑ x, w x * eps := sum_le_sum fun x _ => mul_le_mul_of_nonneg_left (h x) (hw.1 x)
    _ = eps := by rw [← sum_mul_uac, hw.2, one_mul]

theorem uac033 [DecidableEq Y] (p : X → K) (P : X → X → K) (Q : Y → Y → K)
    (q : X → Y) (hp : Prob p) {eps : K} (h : ∀ x, TV (Row P q x) (Q (q x)) ≤ eps) :
    TV (push q (evolve p P)) (evolve (push q p) Q) ≤ eps := by
  unfold push
  rw [uac021_assoc, uac021_assoc]
  apply uac033_bound _ _ _ hp
  intro x
  have hh : comp (indicator q) Q x = Q (q x) := by
    funext y
    simp only [comp,evolve,indicator,ite_mul,one_mul,zero_mul]
    exact delta_sum (q x) (fun j => Q j y)
  rw [hh]
  exact h x


theorem uac036 (p q O : X → K) (hp : Prob p) (hq : Prob q) (a b : K)
    (ha : ∀ x, a ≤ O x) (hb : ∀ x, O x ≤ b) :
    |(∑ x, p x*O x)-(∑ x,q x*O x)| ≤ (b-a)*TV p q := by
  let d := fun x => p x-q x
  have hz : (∑ x,d x) = 0 := by simp [d,sum_sub_distrib,hp.2,hq.2]
  let m := (a+b)/2
  have hshift : (∑ x,p x*O x)-(∑ x,q x*O x) = ∑ x,d x*(O x-m) := by
    simp_rw [mul_sub,sum_sub_distrib, ← sum_mul_uac,hz,zero_mul,sub_zero]
    simp_rw [d,sub_mul,sum_sub_distrib]
  rw [hshift]
  have hO (x : X) : |O x-m| ≤ (b-a)/2 := by
    rw [abs_le]
    constructor <;> dsimp [m] <;> linarith [ha x,hb x]
  have ha' (x : X) : |d x * (O x-m)| ≤ |d x| *((b-a)/2) := by
    by_cases hdx : 0 ≤ d x
    · rw [abs_scale _ _ hdx,abs_of_nonneg hdx]
      exact mul_le_mul_of_nonneg_left (hO x) hdx
    · have hn : 0 ≤ -d x := by linarith
      have he : |d x * (O x-m)| = |(-d x) * (O x-m)| := by rw [neg_mul,abs_neg]
      rw [he,abs_scale _ _ hn,abs_of_nonpos (by linarith : d x ≤ 0)]
      exact mul_le_mul_of_nonneg_left (hO x) hn
  calc
    _ ≤ ∑ x, |d x * (O x-m)| := abs_sum_le_sum_abs _ _
    _ ≤ ∑ x, |d x| *((b-a)/2) := sum_le_sum fun x _ => ha' x
    _ = _ := by rw [← sum_mul_uac]; unfold TV d; ring

theorem uac111_finite [DecidableEq Y] [DecidableEq Z]
    (p : X → K) (P : X → X → K) (Q : Y → Y → K) (J : Z → Z → K)
    (q : X → Y) (r : Y → Z) (hp : Prob p) (eps1 eps2 : K)
    (h1 : ∀ x, TV (Row P q x) (Q (q x)) ≤ eps1)
    (h2 : ∀ y, TV (Row Q r y) (J (r y)) ≤ eps2) :
    TV (push (r ∘ q) (evolve p P)) (evolve (push (r ∘ q) p) J) ≤ eps1+eps2 := by
  rw [uac013_comp,uac013_comp]
  calc
    _ ≤ TV (push r (push q (evolve p P))) (push r (evolve (push q p) Q)) +
        TV (push r (evolve (push q p) Q)) (evolve (push r (push q p)) J) := tv_triangle _ _ _
    _ ≤ eps1+eps2 := add_le_add
      ((uac029 r _ _).trans (uac033 p P Q q hp h1))
      (uac033 (push q p) Q J r (uac013 q hp) h2)

end Stochastic

-- Abstract error transport: applies once the domain metric contract is proved.
section Error
variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
theorem uac034 {e : Nat → K} {eps : K} (h : ∀ n, e (n+1) ≤ e n + eps) (n : Nat) :
    e n ≤ e 0 + (n : K)*eps := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [Nat.cast_succ]
    calc
      e (n+1) ≤ e n + eps := h n
      _ ≤ e 0 + (n : K)*eps + eps := add_le_add_left ih _
      _ = _ := by ring

theorem uac035 {e : Nat → K} {eps a : K} (ha : 0 ≤ a) (hlt : a < 1)
    (he : 0 ≤ eps) (h : ∀ n, e (n+1) ≤ a*e n + eps) (n : Nat) :
    e n ≤ a^n * e 0 + eps/(1-a) := by
  have hd : 0 < 1-a := sub_pos.mpr hlt
  have hs : a*(eps/(1-a)) + eps = eps/(1-a) := by
    have hh : (eps / (1-a)) * (1-a) = eps := div_mul_cancel₀ _ (ne_of_gt hd)
    linarith only [hh, show (eps/(1-a))*(1-a) = eps/(1-a)-a*(eps/(1-a)) by ring]
  induction n with
  | zero =>
    simp only [pow_zero,one_mul]
    exact le_add_of_nonneg_right (div_nonneg he hd.le)
  | succ n ih =>
    calc
      e (n+1) ≤ a*e n + eps := h n
      _ ≤ a*(a^n*e 0+eps/(1-a))+eps := by
        exact add_le_add_left (mul_le_mul_of_nonneg_left ih ha) _
      _ = a^(n+1)*e 0+eps/(1-a) := by rw [pow_succ, mul_add, add_assoc, hs]; ring

theorem uac110 {X Y : Type*} (F : X → X) (G : Y → Y) (q : X → Y)
    (d : Y → Y → K) (eps : K) (tri : ∀ x y z, d x z ≤ d x y + d y z)
    (nonexp : ∀ x y, d (G x) (G y) ≤ d x y)
    (defect : ∀ x, d (q (F x)) (G (q x)) ≤ eps)
    (x : X) (y : Y) (n : Nat) :
    d (q (trajectory F x n)) (trajectory G y n) ≤ d (q x) y + (n : K)*eps := by
  let e := fun n => d (q (trajectory F x n)) (trajectory G y n)
  apply uac034 (e:=e) (eps:=eps) _ n
  intro i
  change d (q (F (trajectory F x i))) (G (trajectory G y i)) ≤ e i + eps
  calc
    _ ≤ d (q (F (trajectory F x i))) (G (q (trajectory F x i))) +
        d (G (q (trajectory F x i))) (G (trajectory G y i)) := tri _ _ _
    _ ≤ eps + e i := add_le_add (defect _) (nonexp _ _)
    _ = _ := add_comm _ _

theorem uac111 {a b c : K} {eps1 eps2 : K} (h : a ≤ b+c) (h1 : b ≤ eps1) (h2 : c ≤ eps2) :
    a ≤ eps1+eps2 := h.trans (add_le_add h1 h2)
end Error

section TimeBound
variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
variable {X Y : Type*} [Fintype X] [Fintype Y] [DecidableEq Y]
theorem uac034_finite (p : X → K) (r : Y → K) (P : X → X → K) (Q : Y → Y → K)
    (q : X → Y) (hp : Prob p) (hr : Prob r) (hP : Kernel P) (hQ : Kernel Q)
    (eps : K) (h : ∀ x, TV (Row P q x) (Q (q x)) ≤ eps) (n : Nat) :
    TV (push q (trajectory (fun a => evolve a P) p n))
      (trajectory (fun a => evolve a Q) r n) ≤ min 1 (TV (push q p) r + (n : K)*eps) := by
  have hpn (n : Nat) : Prob (trajectory (fun a => evolve a P) p n) := by
    induction n with
    | zero => exact hp
    | succ n ih => exact uac012 ih hP
  have hrn (n : Nat) : Prob (trajectory (fun a => evolve a Q) r n) := by
    induction n with
    | zero => exact hr
    | succ n ih => exact uac012 ih hQ
  apply le_min
  · exact uac027_bound (uac013 q (hpn n)) (hrn n)
  · let e := fun i => TV (push q (trajectory (fun a => evolve a P) p i))
                        (trajectory (fun a => evolve a Q) r i)
    apply uac034 (e:=e) (eps:=eps) _ n
    intro i
    let a := trajectory (fun a => evolve a P) p i
    let b := trajectory (fun a => evolve a Q) r i
    change TV (push q (evolve a P)) (evolve b Q) ≤ e i + eps
    calc
      _ ≤ TV (push q (evolve a P)) (evolve (push q a) Q) +
        TV (evolve (push q a) Q) (evolve b Q) := tv_triangle _ _ _
      _ ≤ eps + e i := add_le_add (uac033 a P Q q (hpn i) h) (uac030 _ _ hQ)
      _ = _ := add_comm _ _
end TimeBound

-- Algebraic finite-network and bilinear interfaces. This avoids assuming
-- analytic Hilbert-space or differential-geometric structure.
section Algebra
variable {K : Type*} [CommSemiring K]
variable {I J L : Type*} [Fintype I] [Fintype J] [Fintype L]
def contract (A : I → J → K) (B : J → L → K) (i : I) (l : L) : K :=
  ∑ j, A i j * B j l
theorem uac049 (f : I → J → K) : (∑ i, ∑ j, f i j) = ∑ j, ∑ i, f i j := sum_comm
end Algebra

-- Ordered field computations: scalar identities do not certify physical field equations.
section Gravity
variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
theorem uac062 (R Lam k T : K) (h : -R + 4*Lam = k*T) :
    R = 4*Lam-k*T := by linarith

theorem uac062_tensor (R Lam k T ricci stress g : K)
    (htrace : -R+4*Lam=k*T) (heq : ricci-R*g/2+Lam*g=k*stress) :
    ricci = k*(stress-T*g/2)+Lam*g := by
  have hh := uac062 R Lam k T htrace
  rw [hh] at heq
  linarith only [heq, show k*(stress-T*g/2)+Lam*g = k*stress-(k*T)*g/2+Lam*g by ring]

theorem uac065 (G M r vol rho : K) (hr : r ≠ 0)
    (hm : M = vol*r^3*rho) : G*M/r^2 = G*vol*rho*r := by
  rw [hm]
  have hh : r^2 ≠ 0 := pow_ne_zero _ hr
  apply (div_eq_iff hh).mpr
  ring

def gravityRatio : ℚ := (59722/64169)*10*(33895/63710)^2
def tidalRatio : ℚ := (59722/64169)*10*(33895/63710)^3
theorem uac066 : (262/100:ℚ) < gravityRatio ∧ gravityRatio < 265/100 := by
  norm_num [gravityRatio]
theorem uac067_numeric : (139/100:ℚ) < tidalRatio ∧ tidalRatio < 142/100 := by
  norm_num [tidalRatio]

theorem uac056 : ¬ ((1-(-1/2):ℚ) ≤ (1-1/2)+(1-1/2)) := by norm_num

theorem uac102 (divG divg divT Lam k : K) (hk : k ≠ 0)
    (hG : divG = 0) (hg : divg = 0) (hEq : divG+Lam*divg=k*divT) :
    divT = 0 := by
  rw [hG,hg,mul_zero,zero_add] at hEq
  exact (mul_eq_zero.mp hEq.symm).resolve_left hk

end Gravity

inductive Base | A | C | G | T deriving DecidableEq, Repr
abbrev Genome := List Base
def Development (E X : Type*) := Genome → E → X → X

def fate (low high u : ℚ) : Nat := if high ≤ u then 2 else if low ≤ u then 1 else 0
theorem uac070 : fate (1/4) (13/20) (4/5) = 2 ∧ fate (1/4) (13/20) (1/10) = 0 := by
  norm_num [fate]

def Steady (N : Nat) (D k : ℚ) (u : Nat → ℚ) : Prop :=
  u 0 = 1 ∧ u N = 0 ∧ ∀ i, 0 < i → i < N →
    D*(u (i-1)-2*u i+u (i+1))-k*u i=0

theorem uac073_local (D k l u r : ℚ) (hd : 0 < D) (hk : 0 < k)
    (hl : u ≤ l) (hr : u ≤ r) (hu : u < 0) :
    D*(l-2*u+r)-k*u > 0 := by
  have h1 : 0 ≤ l-2*u+r := by linarith
  have h2 := mul_nonneg hd.le h1
  have h3 := mul_neg_of_pos_of_neg hk hu
  linarith

theorem uac074_local (D k l u r : ℚ) (hd : 0 < D) (hk : 0 ≤ k)
    (hu : 0 ≤ u) (h : D*(l-2*u+r)-k*u=0) :
    u-l ≤ r-u := by
  by_contra hn
  have hn' : l-2*u+r < 0 := by linarith
  have h1 := mul_neg_of_pos_of_neg hd hn'
  have h2 := mul_nonneg hk hu
  linarith

theorem uac075_local (D k kp l u r v : ℚ) (hd : 0 < D) (hk : 0 ≤ k)
    (hkp : k < kp) (hu : 0 < u) (hv : u ≤ v)
    (hl : l ≤ v-u) (hr : r ≤ v-u) :
    D*(l-2*(v-u)+r)-k*(v-u) < (kp-k)*v := by
  have h1 := mul_nonpos_of_nonneg_of_nonpos hd.le (show l-2*(v-u)+r ≤ 0 by linarith)
  have h2 := mul_nonneg hk (sub_nonneg.mpr hv)
  have h3 := mul_pos (sub_pos.mpr hkp) (hu.trans_le hv)
  linarith

theorem uac077 (low high u v : ℚ) (h : u ≤ v) :
    fate low high u ≤ fate low high v := by
  by_cases hu : high ≤ u
  · have hv : high ≤ v := hu.trans h
    simp [fate,hu,hv]
  · by_cases hv : high ≤ v
    · by_cases hl : low ≤ u <;> simp [fate,hu,hv,hl]
    · by_cases hl : low ≤ u
      · have hlv := hl.trans h
        simp [fate,hu,hv,hl,hlv]
      · by_cases hlv : low ≤ v <;> simp [fate,hu,hv,hl,hlv]

theorem uac078 {I : Type*} [Fintype I] (u v : I → ℚ) (h : ∀ i, v i ≤ u i) (t : ℚ) :
    (univ.filter (fun i => t ≤ v i)).card ≤ (univ.filter (fun i => t ≤ u i)).card := by
  apply card_le_card
  intro i hi
  simp only [mem_filter,mem_univ,true_and] at hi ⊢
  exact hi.trans (h i)

theorem uac080 (lo hi u v delta : ℚ)
    (h : |u-v| ≤ delta) (hlo : delta < |u-lo|) (hhi : delta < |u-hi|) :
    fate lo hi u = fate lo hi v := by
  rw [abs_le] at h
  have same (t : ℚ) (ht : delta < |u-t|) : t ≤ u ↔ t ≤ v := by
    by_cases ht' : t ≤ u
    · rw [abs_of_nonneg (sub_nonneg.mpr ht')] at ht
      constructor
      · intro _
        linarith
      · intro _
        exact ht'
    · rw [abs_of_nonpos (by linarith)] at ht
      constructor
      · intro ha
        exact (ht' ha).elim
      · intro hv
        exfalso
        linarith
  simp only [fate, same hi hhi, same lo hlo]

-- Exact rational certificate. List stores c_79,...,c_0 in reverse order
-- by prepending each computed predecessor; resulting profile is in site order.
def rawProfile (k : ℚ) : Nat → List ℚ
  | 0 => [1,0]
  | n+1 => let c := rawProfile k n
           ((2+k)*c.getD 0 0-c.getD 1 0)::c
def profile (k : ℚ) : List ℚ :=
  let c := rawProfile k 78
  c.map (fun x => x/c.getD 0 0)
def countFates (k : ℚ) : List Nat :=
  let kinds := (profile k).map (fate (1/4) (13/20))
  [kinds.count 2,kinds.count 1,kinds.count 0]
def certificate (k : ℚ) (counts : List Nat) (lo hi : ℚ) : Bool :=
  let p := profile k
  decide (p.length = 80 ∧ (rawProfile k 78).getD 0 0 > 0 ∧
    p.getD 0 0 = 1 ∧ p.getD 79 1 = 0 ∧ countFates k = counts ∧
    lo < p.getD 39 0 ∧ p.getD 39 0 < hi) &&
    (List.range 78).all (fun j =>
      decide (p.getD j 0-(2+k)*p.getD (j+1) 0+p.getD (j+2) 0 = 0)) &&
    (List.range 79).all (fun j => decide (p.getD (j+1) 0 < p.getD j 0))
theorem uac079_a : certificate (1/1000) [14,28,38] (2699/10000) (2701/10000) = true := by native_decide
theorem uac079_b : certificate (1/250) [7,15,58] (843/10000) (845/10000) = true := by native_decide
theorem uac079_c : certificate (2/125) [4,7,69] (71/10000) (74/10000) = true := by native_decide

-- Symbolic itinerary: finite words and exact residual equivalence.
def word {X S : Type*} (F : X → X) (a : X → S) (x : X) : Nat → List S
  | 0 => []
  | n+1 => a x :: word F a (F x) n

theorem trajectory_shift {X : Type*} (F : X → X) (x : X) (n : Nat) :
    trajectory F (F x) n = trajectory F x (n+1) := by
  induction n with
  | zero => rfl
  | succ n ih => exact congrArg F ih

theorem uac083 {X S : Type*} (F : X → X) (a : X → S) (x : X) (m n : Nat) :
    word F a x (m+n) = word F a x m ++ word F a (trajectory F x m) n := by
  induction m generalizing x with
  | zero => simp [word,trajectory]
  | succ m ih =>
    rw [Nat.succ_add,word,word,ih (F x),trajectory_shift]
    rfl

def Residual {X S : Type*} (F : X → X) (a : X → S) (x y : X) : Prop :=
  ∀ n, a (trajectory F x n) = a (trajectory F y n)
theorem uac084_equiv {X S : Type*} (F : X → X) (a : X → S) :
    Equivalence (Residual F a) :=
  ⟨fun _ _ => rfl, fun h n => (h n).symm, fun h h' n => (h n).trans (h' n)⟩
theorem uac084 {X S : Type*} (F : X → X) (a : X → S) {x y : X}
    (h : Residual F a x y) : Residual F a (F x) (F y) := by
  intro n
  rw [trajectory_shift,trajectory_shift]
  exact h (n+1)

theorem uac084_coarsest {X S : Type*} (F : X → X) (a : X → S) (R : X → X → Prop)
    (hf : ∀ x y, R x y → R (F x) (F y))
    (ha : ∀ x y, R x y → a x = a y) (x y : X) (h : R x y) :
    Residual F a x y := by
  intro n
  apply ha
  induction n with
  | zero => exact h
  | succ n ih => exact hf _ _ ih

def shortcut (n : Nat) : Nat := if n % 2 = 0 then n/2 else (3*n+1)/2

theorem uac088 (F : Nat → Nat) (A : Nat → Prop)
    (hp : ∀ n, 0 < n → 0 < F n)
    (desc : ∀ n, 0 < n → ¬ A n → ∃ j, 0 < j ∧ trajectory F n j < n) :
    ∀ n, 0 < n → ∃ i, A (trajectory F n i) := by
  have pos (n : Nat) (hn : 0 < n) (i : Nat) : 0 < trajectory F n i := by
    induction i with
    | zero => exact hn
    | succ i ih => exact hp _ ih
  have add_iter (x i j : Nat) : trajectory F x (i+j) = trajectory F (trajectory F x i) j := by
    induction j with
    | zero => rfl
    | succ j ih => exact congrArg F ih
  intro n
  induction n using Nat.strong_induction_on with
  | h n ih =>
    intro hn
    by_cases ha : A n
    · exact ⟨0,ha⟩
    · obtain ⟨j,_,hj⟩ := desc n hn ha
      obtain ⟨i,hi⟩ := ih _ hj (pos n hn j)
      exact ⟨j+i,by rw [add_iter]; exact hi⟩

theorem uac091 {X : Type*} (F : X → X) (A : X → Prop) (V : X → Nat)
    (h : ∀ x, ¬ A x → V (F x) < V x) (x : X) :
    ∃ n, n ≤ V x ∧ A (trajectory F x n) := by
  have aux : ∀ k (x : X), V x = k → ∃ n, n ≤ k ∧ A (trajectory F x n) := by
    intro k
    induction k using Nat.strong_induction_on with
    | h k ih =>
      intro x hx
      by_cases ha : A x
      · exact ⟨0,Nat.zero_le _,ha⟩
      · obtain ⟨n,hn,hA⟩ := ih (V (F x)) (by rw [← hx];exact h x ha) (F x) rfl
        exact ⟨n+1,by have hh := h x ha; omega, by rw [← trajectory_shift]; exact hA⟩
  exact aux (V x) x rfl

theorem uac105 (E I L : Nat → ℚ) (h : ∀ t, E (t+1)-E t=I t-L t) (T : Nat) :
    E T = E 0 + (∑ t ∈ range T, I t) - ∑ t ∈ range T, L t := by
  induction T with
  | zero => simp
  | succ T ih =>
    rw [sum_range_succ,sum_range_succ]
    linarith only [h T,ih]

theorem uac106 (a b l u r : ℚ) (ha : 0 ≤ a) (hb : 0 ≤ b) (hc : 2*a+b ≤ 1)
    (hl : 0 ≤ l ∧ l ≤ 1) (hu : 0 ≤ u ∧ u ≤ 1) (hr : 0 ≤ r ∧ r ≤ 1) :
    0 ≤ a*l+b*u+a*r ∧ a*l+b*u+a*r ≤ 1 := by
  constructor
  · exact add_nonneg (add_nonneg (mul_nonneg ha hl.1) (mul_nonneg hb hu.1)) (mul_nonneg ha hr.1)
  · have h1 := mul_le_mul_of_nonneg_left hl.2 ha
    have h2 := mul_le_mul_of_nonneg_left hu.2 hb
    have h3 := mul_le_mul_of_nonneg_left hr.2 ha
    linarith

theorem uac107_step (a b l u r e : ℚ) (ha : 0 ≤ a) (hb : 0 ≤ b)
    (hl : |l| ≤ e) (hu : |u| ≤ e) (hr : |r| ≤ e) :
    |a*l+b*u+a*r| ≤ (2*a+b)*e := by
  rw [abs_le] at hl hu hr ⊢
  constructor
  · have h1 := mul_le_mul_of_nonneg_left hl.1 ha
    have h2 := mul_le_mul_of_nonneg_left hu.1 hb
    have h3 := mul_le_mul_of_nonneg_left hr.1 ha
    linarith only [h1,h2,h3,show (2*a+b)*e=2*(a*e)+b*e by ring]
  · have h1 := mul_le_mul_of_nonneg_left hl.2 ha
    have h2 := mul_le_mul_of_nonneg_left hu.2 hb
    have h3 := mul_le_mul_of_nonneg_left hr.2 ha
    linarith only [h1,h2,h3,show (2*a+b)*e=2*(a*e)+b*e by ring]

theorem uac108 (a : ℚ) : -(a*a) ≤ 0 := by nlinarith

theorem uac112 {X : Type*} [DecidableEq X] (F : X → X) (x z y : X)
    (T : Nat) (hne : y ≠ F z) (h : ∀ n, n < T → trajectory F x n ≠ z) :
    ∃ G : X → X, G z ≠ F z ∧ ∀ n, n ≤ T → trajectory G x n = trajectory F x n := by
  let G : X → X := fun a => if a=z then y else F a
  refine ⟨G,by simpa [G] using hne,?_⟩
  intro n
  induction n with
  | zero => intro _; rfl
  | succ n ih =>
    intro hn
    rw [trajectory,trajectory,ih (by omega)]
    simp [G,h n (by omega)]


-- Finite curvature counterexample on the Euclidean four-dimensional model.
def sectionWeight (i j : Fin 4) : Int :=
  if (i.val=0 ∧ j.val=1) ∨ (i.val=1 ∧ j.val=0) ∨
     (i.val=2 ∧ j.val=3) ∨ (i.val=3 ∧ j.val=2) then 1
  else if (i.val=0 ∧ j.val=2) ∨ (i.val=2 ∧ j.val=0) ∨
          (i.val=1 ∧ j.val=3) ∨ (i.val=3 ∧ j.val=1) then -1 else 0
def curvature (i j k l : Fin 4) : Int :=
  sectionWeight i j * ((if i=k ∧ j=l then 1 else 0) - (if i=l ∧ j=k then 1 else 0))
def ricci (j l : Fin 4) : Int :=
  curvature 0 j 0 l + curvature 1 j 1 l + curvature 2 j 2 l + curvature 3 j 3 l
theorem uac063 :
    (∀ i j k l : Fin 4, curvature i j k l = -curvature j i k l ∧
      curvature i j k l = -curvature i j l k ∧
      curvature i j k l = curvature k l i j ∧
      curvature i j k l + curvature i k l j + curvature i l j k = 0) ∧
    (∀ j l : Fin 4, ricci j l = 0) ∧ curvature 0 1 0 1 ≠ 0 := by native_decide

-- A local energy balance and polynomial Gram identity.
theorem uac055_scalar (a b : ℚ) : (a-b)^2 = a^2+b^2-2*a*b := by ring
theorem uac055_gram {I : Type*} [Fintype I] (v w : I → ℚ) :
    (∑ i, (v i-w i)^2) =
      (∑ i, v i^2)+(∑ i, w i^2)-∑ i, 2*v i*w i := by
  simp_rw [uac055_scalar, sum_sub_distrib, sum_add_distrib]
theorem uac072_local (D k x y : ℚ) (hd : 0 < D) (hk : 0 ≤ k) :
    0 ≤ D*(x-y)^2+k*x^2 := by positivity

-- Boolean output is a decidable specification; no new axioms.
def checkPartition {n m : Nat} (P : Fin n → Fin n → ℚ) (q : Fin n → Fin m) : Bool :=
  decide (∀ x z : Fin n, q x = q z → ∀ b : Fin m, Row P q x b = Row P q z b)
theorem uac025 {n m : Nat} (P : Fin n → Fin n → ℚ) (q : Fin n → Fin m) :
    checkPartition P q = true ↔ Lumpable P q := by
  unfold checkPartition Lumpable
  simp only [decide_eq_true_eq]
  constructor
  · intro h x z hz
    funext b
    exact h x z hz b
  · intro h x z hz b
    exact congrFun (h x z hz) b

-- Finite phase-amplitude identity for a supplied exact factor, not a CPTP construction.
theorem uac046 {X Y : Type*} (E : X → X) (G : Y → Y) (C : X → Y)
    (h : ExactFactor E G C) (rho : X) (n : Nat) :
    C (trajectory E rho n) = trajectory G (C rho) n := (uac005 E G C).mp h n rho

-- Quantum adjoint variational reduction: M and N model effect sets,
-- and the hypotheses are the missing spectral and adjoint proof obligations.
theorem uac109_conditional {X Y M N : Type*} (E : X → Y)
    (evalX : M → X → X → ℚ) (evalY : N → Y → Y → ℚ)
    (adj : N → M) (DX : X → X → ℚ) (DY : Y → Y → ℚ)
    (heval : ∀ m x z, evalY m (E x) (E z) = evalX (adj m) x z)
    (upper : ∀ m x z, evalX m x z ≤ DX x z)
    (attain : ∀ y z, ∃ m, DY y z = evalY m y z) (x z : X) :
    DY (E x) (E z) ≤ DX x z := by
  obtain ⟨m,hm⟩ := attain (E x) (E z)
  rw [hm,heval]
  exact upper _ _ _

-- UAC-020: conditional path weight identity, stated without division.
theorem uac020 {I : Type*} [Fintype I] (w p : I → ℚ) (Q : ℚ)
    (h : ∀ i, p i = Q) : (∑ i, w i*p i) = (∑ i, w i)*Q := by
  simp_rw [h, sum_mul_uac]

-- UAC-087 exact arithmetic counterexample at every positive precision:
-- choose a positive half-modulus t; modulus is 2*t.
theorem uac087 (t : Nat) (ht : 0 < t) :
    (2*t) % (2*t) = (4*t) % (2*t) ∧
    shortcut (2*t) % (2*t) ≠ shortcut (4*t) % (2*t) := by
  have hz : 2*t ≠ 0 := by omega
  have hmod : (4*t) % (2*t) = 0 := by
    apply Nat.mod_eq_zero_of_dvd
    exact ⟨2,by omega⟩
  have h1 : shortcut (2*t) = t := by
    unfold shortcut
    have he : 2*t % 2 = 0 := by omega
    rw [if_pos he]
    omega
  have h2 : shortcut (4*t) = 2*t := by
    unfold shortcut
    have he : 4*t % 2 = 0 := by omega
    rw [if_pos he]
    omega
  rw [hmod,Nat.mod_self,h1,h2,Nat.mod_self,Nat.mod_eq_of_lt (by omega : t < 2*t)]
  exact ⟨rfl,by omega⟩

-- Explicit hypothesis specifications, not proved propositions.
structure Benchmark where
  baselineLoss : ℚ
  candidateLoss : ℚ
  candidateCost : ℚ
  budget : ℚ
def improves (b : Benchmark) (margin : ℚ) : Prop :=
  0 < margin ∧ b.candidateLoss + margin ≤ b.baselineLoss ∧ b.candidateCost ≤ b.budget

def QuantumCompression {X Y : Type*} (C : X → Y) (E : X → X) (G : Y → Y)
    (costMicro : ℚ) (costMacro : ℚ) : Prop :=
  ExactFactor E G C ∧ costMacro < costMicro

def GeometryIdentifiable {S K G : Type*} (obs : S → K) (geom : S → G)
    (equiv : G → G → Prop) : Prop :=
  ∀ s t, obs s = obs t → equiv (geom s) (geom t)

def LimitCompatible {S G : Type*} (C : S → G) (F : S → S) (E : G → G)
    (dist : G → G → ℚ) (s : Nat → S) : Prop :=
  ∀ eps : ℚ, 0 < eps → ∃ N, ∀ n, N ≤ n →
    dist (C (F (s n))) (E (C (s n))) ≤ eps

structure GravityObligations where
  covariance : Prop
  lorentzSignature : Prop
  einsteinLimit : Prop
  vacuumDynamics : Prop
  conservation : Prop
  independentObservableTest : Prop
def GravityRecovery (b : GravityObligations) : Prop :=
  b.covariance ∧ b.lorentzSignature ∧ b.einsteinLimit ∧ b.vacuumDynamics ∧
  b.conservation ∧ b.independentObservableTest

def UAC081 (joint genome signal : Benchmark) (margin : ℚ) : Prop :=
  improves joint margin ∧ joint.candidateLoss + margin ≤ genome.candidateLoss ∧
  joint.candidateLoss + margin ≤ signal.candidateLoss

def UAC092 (b : Benchmark) (err maxErr memory originalMemory : ℚ) : Prop :=
  err ≤ maxErr ∧ memory < originalMemory ∧ b.candidateCost ≤ b.budget

def UAC093 (joint genome signal : Benchmark) (margin : ℚ) (perturbationReproduced : Prop) : Prop :=
  UAC081 joint genome signal margin ∧ perturbationReproduced

def UAC095 (combined energy information geometry : Benchmark) (margin : ℚ) : Prop :=
  improves combined margin ∧ combined.candidateLoss+margin ≤ energy.candidateLoss ∧
  combined.candidateLoss+margin ≤ information.candidateLoss ∧
  combined.candidateLoss+margin ≤ geometry.candidateLoss

def UAC100 {S G : Type*} (F : S → S) (C : S → G) (E : G → G)
    (allowed : S → Prop) (dist : G → G → ℚ) (eps : ℚ) : Prop :=
  (∀ s, allowed s → allowed (F s)) ∧
  (∀ s, allowed s → dist (C (F s)) (E (C s)) ≤ eps)

-- Composition of actual independently specified bounds; no hypothesis is asserted.
theorem uac096 {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
    (d a b c e1 e2 e3 : K) (h : d ≤ a+b+c) (h1 : a≤e1) (h2 : b≤e2) (h3 : c≤e3) :
    d ≤ e1+e2+e3 := h.trans (add_le_add (add_le_add h1 h2) h3)


-- UAC-051, 060, 101: cancellation in a supplied associative
-- algebra models inverse changes of internal coordinates.
section Change
variable {A : Type*} [Monoid A]
theorem uac051 (a b S T : A) (h : S*T=1) :
    (a*S)*(T*b)=a*b := by
  simp only [mul_assoc, ← mul_assoc S T b, h, one_mul]
theorem uac060 (v g w S T St Tt : A) (h : S*T=1) (ht : Tt*St=1) :
    (v*Tt)*(St*g*S)*(T*w)=v*g*w := by
  simp only [mul_assoc, ← mul_assoc S T w,h,one_mul, ← mul_assoc Tt St (g*w),ht,one_mul]
end Change

-- UAC-086 finite residue precision: exact affine step under a
-- supplied even difference, proved in natural arithmetic.
theorem uac086_step (n t : Nat) :
    shortcut (n+2*t) = shortcut n + (if n%2=0 then t else 3*t) := by
  have he : (n+2*t)%2=n%2 := by omega
  unfold shortcut
  rw [he]
  split <;> omega

-- UAC-105 cumulative loss bound under nonnegative final energy.
theorem uac105_bound (E I L : Nat → ℚ) (h : ∀ t, E (t+1)-E t=I t-L t) (T : Nat)
    (hE : 0 ≤ E T) : (∑ t ∈ range T,L t) ≤ E 0 + ∑ t ∈ range T,I t := by
  linarith only [uac105 E I L h T,hE]

-- UAC-107 iterated contraction before analytic convergence.
theorem uac107_iter (e : Nat → ℚ) (a : ℚ) (ha : 0 ≤ a)
    (h : ∀ n, e (n+1) ≤ a*e n) (n : Nat) : e n ≤ a^n*e 0 := by
  induction n with
  | zero => simp
  | succ n ih =>
    calc
      _ ≤ a*e n := h n
      _ ≤ a*(a^n*e 0) := mul_le_mul_of_nonneg_left ih ha
      _ = _ := by rw [pow_succ]; ring


-- Remaining target interfaces. These are declarations of mathematical
-- obligations rather than axioms or proofs. Parameters (log, norm, causal
-- reconstruction, etc.) are deliberately explicit, not imported facts.
def ScaleFamily (n : Nat) := Fin (n+1) → Type
structure CoarseLink (X Y : Type*) where
  source : X → X
  target : Y → Y
  project : X → Y
def Observable (X V : Type*) := X → V

def Refinement {X : Type*} (fine coarse : X → X → Prop) : Prop :=
  ∀ x y, fine x y → coarse x y
def StablePartition {X : Type*} [Fintype X] (P : X → X → ℚ)
    (R : X → X → Prop) [DecidableRel R] : Prop :=
  ∀ x y, R x y → ∀ b,
    (∑ z, if R z b then P x z else 0) = ∑ z, if R z b then P y z else 0
def CoarsestStable {X : Type*} (R0 R : X → X → Prop)
    (stable : (X → X → Prop) → Prop) : Prop :=
  Refinement R R0 ∧ stable R ∧
    ∀ S, Refinement S R0 → stable S → Refinement S R

def FiberBound {X Y : Type*} [Fintype X] [Fintype Y] [DecidableEq Y]
    (P : X → X → ℚ) (q : X → Y) (eps : ℚ) : Prop :=
  EpsLumpable P q eps ∧ ∃ x z, q x = q z ∧ TV (Row P q x) (Row P q z) = eps

def ApproxCertificate {X Y : Type*} [Fintype X] [Fintype Y] [DecidableEq Y]
    (P : X → X → ℚ) (Q : Y → Y → ℚ) (q : X → Y) (eps : ℚ) : Prop :=
  Kernel P ∧ Kernel Q ∧ FiberBound P q eps ∧ ∀ x, TV (Row P q x) (Q (q x)) ≤ eps

section Information
variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
variable {X Y Z : Type*} [Fintype X] [Fintype Y] [Fintype Z]
def entropy (log : K → K) (p : X → K) : K := -(∑ x, if p x = 0 then 0 else p x * log (p x))
def jointEntropy (log : K → K) (p : X → Y → K) : K :=
  -(∑ x,∑ y, if p x y = 0 then 0 else p x y * log (p x y))
def mutualInfo (log : K → K) (p : X → Y → K) : K :=
  entropy log (fun x => ∑ y,p x y) + entropy log (fun y => ∑ x,p x y) - jointEntropy log p
def EntropyMonotoneTarget [DecidableEq Y] (log : K → K) (q : X → Y) : Prop :=
  ∀ p : X → K, Prob p → entropy log (push q p) ≤ entropy log p
def mapJoint [DecidableEq Z] (q : X → Z) (p : X → Y → K) (z : Z) (y : Y) : K :=
  ∑ x, if q x=z then p x y else 0
def DataProcessingTarget [DecidableEq Z] (log : K → K) (q : X → Z) : Prop :=
  ∀ p : X → Y → K, (∀ x y, 0≤p x y) → (∑ x,∑ y,p x y)=1 →
    mutualInfo log (mapJoint q p) ≤ mutualInfo log p
def PredictivelySufficient [DecidableEq Z] (q : X → Z) (p : X → Y → K) : Prop :=
  ∀ x y, 0 < (∑ b,p x b) →
    p x y/(∑ b,p x b) = mapJoint q p (q x) y/(∑ b,mapJoint q p (q x) b)
end Information

-- Finite complex-matrix interface with explicit conjugation and
-- positivity test. Concrete complex scalars and spectral proofs remain.
section MatrixTargets
variable {S : Type*} [CommSemiring S]
variable {I J B : Type*} [Fintype I] [Fintype J] [Fintype B]
def adjoint (conj : S → S) (A : I → J → S) : J → I → S := fun j i => conj (A i j)
def trace (A : I → I → S) : S := ∑ i,A i i
def identity [DecidableEq I] : I → I → S := fun i j => if i=j then 1 else 0
def Density (conj : S → S) (positive : S → Prop) (rho : I → I → S) : Prop :=
  adjoint conj rho = rho ∧ trace rho = 1 ∧
    ∀ v : I → S, positive (∑ i,∑ j,conj (v i)*rho i j*v j)
def Unitary [DecidableEq I] (conj : S → S) (U : I → I → S) : Prop :=
  contract (adjoint conj U) U = identity ∧ contract U (adjoint conj U) = identity
def KrausComplete [DecidableEq I] (conj : S → S) (K : B → J → I → S) : Prop :=
  ∀ i j, (∑ b, contract (adjoint conj (K b)) (K b) i j) = identity i j
def KrausMap (conj : S → S) (K : B → J → I → S) (rho : I → I → S) (i j : J) : S :=
  ∑ b, contract (contract (K b) rho) (adjoint conj (K b)) i j
def KrausPreservesTarget [DecidableEq I] (conj : S → S) (positive : S → Prop)
    (K : B → J → I → S) : Prop :=
  KrausComplete conj K → ∀ rho, Density conj positive rho → Density conj positive (KrausMap conj K rho)
def PartialTrace (rho : (I × J) → (I × J) → S) (b c : J) : S := ∑ a,rho (a,b) (a,c)
def LocalTraceTarget (localStep : ((I × J) → (I × J) → S) → (I × J) → (I × J) → S) : Prop :=
  ∀ rho, PartialTrace (localStep rho) = PartialTrace rho
def TensorEvaluation {E V : Type*} [Fintype E] [Fintype V]
    (Tensor : V → E → S) : S := ∑ e, ∏ v,Tensor v e
def BondFactorization (A : I → J → S) : Prop :=
  ∃ L : I → B → S, ∃ R : B → J → S, A = contract L R
end MatrixTargets

section GeometryTargets
variable {V : Type*}
def GraphMetricAxioms (d : V → V → ℚ) : Prop :=
  (∀ x y, 0 ≤ d x y) ∧ (∀ x y, d x y = d y x) ∧
  (∀ x y, d x y = 0 ↔ x=y) ∧ ∀ x y z, d x z ≤ d x y+d y z
def PathLength (w : V → V → ℚ) : List V → ℚ
  | x::y::rest => w x y + PathLength w (y::rest)
  | _ => 0
def ShortestPathSpec (_adj : V → V → Prop) (w d : V → V → ℚ)
    (valid : V → V → List V → Prop) : Prop :=
  (∀ x y, ∃ p, valid x y p ∧ PathLength w p = d x y) ∧
  ∀ x y p, valid x y p → d x y ≤ PathLength w p
def PerturbationBoundTarget (d d' : V → V → ℚ) (n : Nat) (delta : ℚ) : Prop :=
  ∀ x y, |d x y-d' x y| ≤ ((n-1:Nat):ℚ)*delta
end GeometryTargets

def EinsteinComponent (ricci scalar metric stress lam k : ℚ) : Prop :=
  ricci-scalar*metric/2+lam*metric=k*stress

def DiffusionUniqueTarget (N : Nat) (D k : ℚ) : Prop :=
  ∀ u v, Steady N D k u → Steady N D k v → ∀ i, i ≤ N → u i = v i
def MaximumTarget (N : Nat) (D k : ℚ) : Prop :=
  ∀ u, Steady N D k u → ∀ i, i ≤ N → 0≤u i ∧ u i≤1
def MonotoneTarget (N : Nat) (D k : ℚ) : Prop :=
  ∀ u, Steady N D k u → ∀ i, i<N → u (i+1)<u i
def DecayOrderingTarget (N : Nat) (D k kp : ℚ) : Prop :=
  ∀ u v, Steady N D k u → Steady N D kp v → ∀ i, i≤N → v i≤u i
def RefinementWord {X S : Type*} (F : X → X) (a : X → S) (n : Nat) (x y : X) : Prop :=
  word F a x n = word F a y n
def WordStableTarget {X S : Type*} (F : X → X) (a : X → S) (n : Nat) : Prop :=
  (∀ x y, RefinementWord F a n x y ↔ RefinementWord F a (n+1) x y) →
  ∀ x y, RefinementWord F a n x y ↔ Residual F a x y
def ParityResidueTarget (n m k : Nat) : Prop :=
  n % 2^k = m % 2^k → ∀ j, j≤k →
    trajectory shortcut n j % 2^(k-j) = trajectory shortcut m j % 2^(k-j)
def BranchCount (b n : Nat) := b^n
def ScaleDiameter (r : ℚ) (n : Nat) := r^n
def ScalingTarget (log : ℚ → ℚ) (b : Nat) (r : ℚ) : Prop :=
  ∀ n : Nat, 0<n → log ((BranchCount b n : Nat):ℚ)/log (1/ScaleDiameter r n) =
    log (b:ℚ)/log (1/r)
def MeshDistanceTarget (d : Nat → Nat → ℚ) (N : Nat) : Prop :=
  0<N ∧ ∀ i j, i≤N → j≤N → d i j = |(i:ℚ)-(j:ℚ)|/(N:ℚ)
def NormalModeTarget (N : Nat) (v : Nat → ℚ) (eig : ℚ) : Prop :=
  v 0=0 ∧ v N=0 ∧ ∀ i, 0<i → i<N → 2*v i-v (i-1)-v (i+1)=eig*v i


theorem trajectory_add {X : Type*} (F : X → X) (x : X) (i j : Nat) :
    trajectory F x (i+j) = trajectory F (trajectory F x i) j := by
  induction j with
  | zero => rfl
  | succ j ih => exact congrArg F ih

theorem uac009_period {X : Type*} [Fintype X] (F : X → X) (x : X) :
    ∃ i j : Nat, i<j ∧ j≤Fintype.card X ∧
      ∀ k, trajectory F x (i+k) = trajectory F x (j+k) := by
  obtain ⟨i,j,hne,he⟩ := uac009_repeat F x
  have hv : i.val ≠ j.val := fun h => hne (Fin.ext h)
  rcases lt_or_gt_of_ne hv with h | h
  · refine ⟨i.val,j.val,h,by have hh := j.isLt; omega,?_⟩
    intro k
    rw [trajectory_add,trajectory_add,he]
  · refine ⟨j.val,i.val,h,by have hh := i.isLt; omega,?_⟩
    intro k
    rw [trajectory_add,trajectory_add,he]

theorem uac091_invariant {X : Type*} (F : X → X) (A : X → Prop)
    (h : ∀ x,A x → A (F x)) (x : X) (hx : A x) (n : Nat) :
    A (trajectory F x n) := by
  induction n with
  | zero => exact hx
  | succ n ih => exact h _ ih

theorem uac085_fixed {X S : Type*} (F : X → X) (a : X → S) (R : X → X → Prop)
    (h : ∀ x y, R x y ↔ a x = a y ∧ R (F x) (F y))
    (x y : X) (hxy : R x y) : Residual F a x y :=
  uac084_coarsest F a R (fun u v hu => ((h u v).mp hu).2)
    (fun u v hu => ((h u v).mp hu).1) x y hxy

-- The zero-decay linear profile in rational arithmetic.
theorem uac074_linear (N : ℚ) (i : ℚ) :
    (1-(i-1)/N)-2*(1-i/N)+(1-(i+1)/N)=0 := by ring

-- Exact finite matrix multiplication associativity, expressed over
-- an arbitrary ordered field and rectangular arrays.
theorem uac048_assoc {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
    {I J B L : Type*} [Fintype J] [Fintype B] (A : I → J → K)
    (Bmat : J → B → K) (C : B → L → K) :
    contract (contract A Bmat) C = contract A (contract Bmat C) := by
  funext i l
  simp only [contract]
  simp_rw [sum_mul_uac,mul_sum_uac,mul_assoc]
  exact sum_comm

-- Concrete three-state rational example. Two microstates share label 0.
def toyQ (i : Fin 3) : Fin 2 := if i.val=2 then 1 else 0
def toyP (_x y : Fin 3) : ℚ := if y.val=2 then 1/2 else if y.val=0 then 1/2 else 0
def badP (x y : Fin 3) : ℚ := if x.val=1 then (if y.val=2 then 1 else 0) else toyP x y
theorem uac025_good : checkPartition toyP toyQ = true := by native_decide
theorem uac025_bad : checkPartition badP toyQ = false := by native_decide


-- Additional typed target contracts. They specify obligations on
-- supplied operations; no analytic or physical result is postulated.
def LowRankErrorTarget {A : Type*} (norm : A → ℚ) (pair : A → A → ℚ)
    (sub : A → A → A) : Prop :=
  ∀ O a b delta, norm (sub a b) ≤ delta → |pair O (sub a b)| ≤ norm O * delta
def MetricChange {A : Type*} [Monoid A] (g S St : A) : A := St*g*S
def TidalIdentityTarget (G mass r accel tidal : ℚ) : Prop :=
  0<r ∧ accel=G*mass/r^2 ∧ tidal=2*G*mass/r^3
def PhaseGroupTarget {A : Type*} [Monoid A] (phase : ℚ → A) : Prop :=
  phase 0=1 ∧ ∀ t s,phase (t+s)=phase t*phase s
def GeodesicLinearTarget {A : Type*} [AddCommGroup A] (S T : A → A)
    (acc gamma : A) : Prop := S acc+gamma=0 → acc+T gamma=0

theorem uac101_algebra {A : Type*} [AddCommGroup A] (S T : A → A)
    (hadd : ∀ a b,T (a+b)=T a+T b) (h0 : T 0=0) (hinv : ∀ a,T (S a)=a)
    (acc gamma : A) : GeodesicLinearTarget S T acc gamma := by
  intro h
  have hh := congrArg T h
  rw [hadd,hinv,h0] at hh
  exact hh
def GradientFlowTarget (deriv normSquared : ℚ) : Prop := deriv = -normSquared ∧ 0≤normSquared
end UAC
