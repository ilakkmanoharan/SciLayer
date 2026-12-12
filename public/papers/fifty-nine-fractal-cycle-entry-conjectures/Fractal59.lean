import Lean

/-!
# Fifty-nine fractal-inspired cycle-entry questions

Research companion for Ilakkuvaselvi Manoharan
(Independent Researcher, Naperville, Illinois, USA, ORCID 0009-0008-8073-5416).

The definitions `conjecture01` through `conjecture59` state the open targets.
The certified statements concern positivity, the designated finite orbits,
the count of cycles containing one, and an exact Vicsek block inequality.
-/

namespace Fractal59

structure Rule where
  name : String
  modulus : Nat
  a : Nat → Nat
  b : Nat → Nat
  cycle : List Nat

def Rule.step (rule : Rule) (n : Nat) : Nat :=
  let r := n % rule.modulus
  rule.a r * (n / rule.modulus) + rule.b r

def iterate (f : Nat → Nat) : Nat → Nat → Nat
  | 0, n => n
  | k + 1, n => iterate f k (f n)

def trace (f : Nat → Nat) : Nat → Nat → List Nat
  | 0, _ => []
  | k + 1, n => n :: trace f k (f n)

theorem trace_getElem?_eq_some (f : Nat → Nat) (k n j : Nat) (hj : j < k) :
    (trace f k n)[j]? = some (iterate f j n) := by
  induction k generalizing n j with
  | zero => omega
  | succ k ih =>
      cases j with
      | zero => rfl
      | succ j => exact ih (f n) j (Nat.lt_of_succ_lt_succ hj)

def Rule.UniversalCycleEntry (rule : Rule) : Prop :=
  ∀ n : Nat, 0 < n → ∃ k : Nat, iterate rule.step k n ∈ rule.cycle

def Rule.WellFormed (rule : Rule) : Prop :=
  0 < rule.modulus ∧
    ∀ r : Fin rule.modulus, 0 < rule.a r.val ∧ (0 < r.val → 0 < rule.b r.val)

instance (rule : Rule) : Decidable rule.WellFormed := by
  unfold Rule.WellFormed
  infer_instance

def Rule.CycleEdges (rule : Rule) : Prop :=
  rule.cycle.map rule.step = rule.cycle.drop 1 ++ rule.cycle.take 1

def Rule.CycleCertificate (rule : Rule) : Prop :=
  rule.cycle ≠ [] ∧
  rule.cycle.all (fun n => decide (0 < n)) = true ∧
  rule.cycle.Nodup ∧
  rule.CycleEdges ∧
  iterate rule.step rule.cycle.length rule.cycle.head! = rule.cycle.head! ∧
  trace rule.step rule.cycle.length rule.cycle.head! = rule.cycle

instance (rule : Rule) : Decidable rule.CycleCertificate := by
  unfold Rule.CycleCertificate Rule.CycleEdges
  infer_instance

def Rule.DistinctFrom (left right : Rule) : Prop :=
  let multiple := max 1 (left.modulus * right.modulus)
  left.step multiple ≠ right.step multiple ∨
    ∃ k : Fin 64, left.step (k.val + 1) ≠ right.step (k.val + 1)

instance (left right : Rule) : Decidable (left.DistinctFrom right) := by
  unfold Rule.DistinctFrom
  infer_instance

private def literal (name : String) (m : Nat) (a b : Array Nat) (cycle : List Nat) : Rule :=
  ⟨name, m, (fun r => a[r]!), (fun r => b[r]!), cycle⟩

private def middleDigits : Nat → Nat → Nat
  | 0, _ => 0
  | d + 1, r => (if r % 3 = 1 then 1 else 0) + middleDigits d (r / 3)

def deletedCells (d : Nat) : Rule :=
  let m := 3 ^ d
  let h := (m - 1) / 2
  let last := 5 * 3 ^ (d - 2)
  let expands := fun r => 2 ≤ middleDigits d r
  ⟨s!"Deleted cells d={d}", m,
    (fun r => if expands r then m + 1 else 1),
    (fun r => if r = 0 then 0 else if expands r then r + 1 else h),
    (List.range (last + 1 - h)).map (h + ·)⟩

private def binaryWeight : Nat → Nat → Nat
  | 0, _ => 0
  | d + 1, r => r % 2 + binaryWeight d (r / 2)

def thueMorse (d : Nat) : Rule :=
  let m := 2 ^ d
  let expands := fun r => binaryWeight d r % 2 = 1
  ⟨s!"Thue-Morse d={d}", m,
    (fun r => if expands r then m + 1 else 1),
    (fun r => if r = 0 then 0 else if expands r then r + 1 else 1),
    [1, 2, 3]⟩

def deletedCellsFamilyConjecture : Prop :=
  ∀ d : Nat, 2 ≤ d → (deletedCells d).UniversalCycleEntry

def thueMorseFamilyConjecture : Prop :=
  ∀ d : Nat, 2 ≤ d → (thueMorse d).UniversalCycleEntry

def rule01 : Rule :=
  literal "Ternary seven-cycle" 3 #[1, 4, 4]
    #[0, 4, 3] [4, 8, 11, 15, 5, 7, 12]

def rule02 : Rule :=
  literal "Sierpiński triangle" 3 #[1, 4, 1]
    #[0, 4, 3] [4, 8, 5]

def rule03 : Rule :=
  literal "Koch curve" 4 #[1, 1, 7, 5]
    #[0, 3, 4, 7] [3, 7, 12]

def rule04 : Rule :=
  literal "Cantor dust" 4 #[1, 1, 5, 5]
    #[0, 2, 6, 8] [1, 2, 6, 11, 18, 26, 36, 9, 4]

def rule05 : Rule :=
  literal "Vicsek fractal" 5 #[1, 7, 8, 9, 1]
    #[0, 6, 9, 8, 5] [1, 6, 13, 26, 41, 62, 105, 21, 34, 11, 20, 4, 5]

def rule06 : Rule :=
  literal "Hexaflake" 7 #[1, 11, 1, 2, 8, 8, 5]
    #[0, 2, 6, 5, 12, 6, 9] [1, 2, 6, 9, 7]

def rule07 : Rule :=
  literal "Sierpiński carpet" 8 #[1, 3, 1, 1, 11, 9, 5, 5]
    #[0, 7, 5, 7, 6, 6, 8, 5] [1, 7, 5, 6, 8]

def rule08 : Rule :=
  literal "Three-of-four Cantor product" 9 #[1, 2, 17, 2, 7, 10, 11, 16, 1]
    #[0, 3, 5, 6, 9, 7, 13, 14, 5] [5, 7, 14, 17, 6, 13, 16, 30, 12, 8]

def rule09 : Rule :=
  literal "Pentaflake" 6 #[1, 4, 7, 2, 3, 7]
    #[0, 16, 5, 8, 3, 10] [1, 16, 9, 10, 6]

def rule10 : Rule :=
  literal "Gosper curve" 7 #[1, 2, 2, 1, 10, 5, 13]
    #[0, 15, 15, 14, 19, 12, 1] [2, 15, 19, 22, 21, 3, 14]

def rule11 : Rule :=
  literal "Menger sponge" 20 #[1, 9, 31, 13, 32, 39, 6, 13, 7, 23, 1, 6, 16, 7, 39, 15, 3, 8, 7, 15]
    #[0, 18, 14, 8, 26, 33, 54, 53, 43, 10, 52, 13, 6, 58, 8, 46, 48, 37, 25, 21] [46, 66, 72, 54, 86, 78]

def rule12 : Rule :=
  literal "Terdragon" 3 #[1, 4, 3]
    #[0, 6, 3] [1, 6, 2, 3]

def rule13 : Rule :=
  literal "Hilbert curve" 4 #[1, 5, 4, 4]
    #[0, 3, 4, 4] [1, 3, 4]

def rule14 : Rule :=
  literal "Sierpiński pentagon" 5 #[1, 9, 3, 3, 1]
    #[0, 8, 7, 4, 9] [2, 7, 10]

def rule15 : Rule :=
  literal "Sierpiński hexagon" 6 #[1, 4, 2, 11, 1, 6]
    #[0, 8, 9, 4, 6, 1] [2, 9, 15, 26, 17, 13, 16, 8, 11, 7, 12]

def rule16 : Rule :=
  literal "Minkowski sausage" 8 #[1, 2, 1, 8, 1, 4, 3, 15]
    #[0, 4, 15, 2, 3, 10, 2, 3] [1, 4, 3, 2, 15, 18, 17, 8]

def rule17 : Rule :=
  literal "Two-by-five Cantor product" 10 #[1, 13, 10, 8, 4, 1, 6, 4, 8, 1]
    #[0, 17, 16, 1, 20, 9, 17, 12, 11, 14] [16, 23, 17]

def rule18 : Rule :=
  literal "Three-by-four Cantor product" 12 #[1, 1, 8, 12, 17, 5, 4, 3, 10, 5, 1, 5]
    #[0, 9, 1, 1, 8, 16, 3, 5, 17, 8, 3, 1] [1, 9, 8, 17, 21, 13, 10, 3]

def rule19 : Rule :=
  literal "Four-by-five Cantor product" 20 #[1, 8, 14, 10, 23, 1, 9, 3, 13, 6, 1, 12, 20, 15, 9, 13, 5, 5, 6, 17]
    #[0, 16, 33, 11, 36, 14, 7, 39, 26, 14, 17, 32, 4, 9, 31, 38, 35, 14, 23, 15] [16, 35, 51, 56, 45]

def rule20 : Rule :=
  literal "Eleven-of-thirteen Cantor set" 11 #[1, 11, 5, 12, 7, 1, 2, 3, 9, 4, 11]
    #[0, 22, 17, 15, 17, 3, 7, 20, 1, 14, 8] [3, 15, 24, 27, 5]

def rule21 : Rule :=
  literal "Thirteen-of-fifteen Cantor set" 13 #[1, 8, 2, 6, 2, 8, 16, 5, 1, 6, 1, 7, 6]
    #[0, 15, 19, 6, 17, 1, 23, 13, 1, 13, 4, 18, 6] [1, 15, 21, 2, 19, 39, 3, 6, 23, 5]

def rule22 : Rule :=
  literal "Three-by-five Cantor product" 15 #[1, 4, 5, 5, 14, 3, 11, 29, 5, 12, 3, 3, 11, 6, 7]
    #[0, 11, 11, 25, 2, 19, 12, 19, 9, 1, 12, 17, 13, 7, 26] [1, 11, 17, 16, 15]

def rule23 : Rule :=
  literal "Four-by-four Cantor product" 16 #[1, 5, 6, 2, 10, 5, 3, 23, 3, 7, 3, 16, 1, 2, 13, 10]
    #[0, 19, 10, 18, 21, 3, 21, 6, 4, 29, 16, 1, 28, 1, 5, 7] [4, 21, 8]

def rule24 : Rule :=
  literal "Quadratic Koch" 5 #[1, 7, 3, 2, 4]
    #[0, 7, 9, 5, 1] [1, 7, 12, 15, 3, 5]

def rule25 : Rule :=
  literal "Revised Peano" 9 #[1, 11, 5, 4, 7, 2, 8, 5, 4]
    #[0, 11, 13, 9, 3, 3, 2, 6, 7] [2, 13, 10, 22, 17, 11, 18]

def rule26 : Rule :=
  literal "Revised Sierpiński arrowhead" 3 #[1, 4, 1]
    #[0, 9, 1] [1, 9, 3]

def rule27 : Rule :=
  literal "17-of-35 Cantor" 17 #[1, 21, 4, 15, 12, 7, 8, 8, 2, 4, 4, 7, 3, 15, 7, 14, 5]
    #[0, 16, 14, 34, 28, 2, 19, 6, 5, 33, 28, 14, 7, 4, 28, 3, 11] [18, 37, 64, 49, 31, 35, 58, 30, 19]

def rule28 : Rule :=
  literal "19-of-39 Cantor" 19 #[1, 22, 3, 3, 5, 9, 2, 16, 13, 4, 13, 2, 2, 4, 16, 5, 2, 8, 5]
    #[0, 12, 7, 37, 6, 30, 13, 18, 5, 27, 23, 19, 20, 21, 13, 17, 2, 26, 3] [1, 12, 20, 34, 22, 40, 13, 21, 10, 23, 11, 19]

def rule29 : Rule :=
  literal "23-of-47 Cantor" 23 #[1, 26, 18, 14, 15, 21, 15, 2, 14, 4, 12, 18, 12, 18, 7, 10, 10, 4, 18, 14, 8, 2, 2]
    #[0, 24, 16, 14, 39, 10, 10, 17, 25, 17, 24, 24, 42, 37, 17, 8, 3, 19, 26, 23, 9, 8, 12] [1, 24, 50, 69, 3, 14, 17, 19, 23]

def rule30 : Rule :=
  literal "Hilbert octant" 8 #[1, 9, 8, 8, 8, 8, 8, 8]
    #[0, 3, 8, 8, 8, 8, 8, 8] [1, 3, 8]

def rule31 : Rule :=
  literal "Vicsek corners and center" 9 #[10, 1, 10, 1, 10, 1, 10, 1, 10]
    #[0, 2, 4, 2, 6, 4, 8, 4, 10] [2, 4, 6, 8, 10, 3]

def rule32 : Rule :=
  literal "Ternary Cantor endpoints" 3 #[4, 1, 4]
    #[0, 2, 3] [3, 4]

def rule33 : Rule :=
  literal "Binary Sierpinski triangle" 4 #[1, 1, 1, 5]
    #[0, 2, 3, 4] [1, 2, 3, 4]

def rule34 : Rule :=
  deletedCells 2

def rule35 : Rule :=
  deletedCells 3

def rule36 : Rule :=
  deletedCells 4

def rule37 : Rule :=
  deletedCells 5

def rule38 : Rule :=
  deletedCells 6

def rule39 : Rule :=
  deletedCells 7

def rule40 : Rule :=
  deletedCells 8

def rule41 : Rule :=
  deletedCells 9

def rule42 : Rule :=
  deletedCells 10

def rule43 : Rule :=
  thueMorse 2

def rule44 : Rule :=
  thueMorse 3

def rule45 : Rule :=
  thueMorse 4

def rule46 : Rule :=
  thueMorse 5

def rule47 : Rule :=
  thueMorse 6

def rule48 : Rule :=
  thueMorse 7

def rule49 : Rule :=
  thueMorse 8

def rule50 : Rule :=
  thueMorse 9

def rule51 : Rule :=
  thueMorse 10

def rule52 : Rule :=
  literal "Bedford-McMullen carpet" 6 #[7, 7, 7, 1, 7, 1]
    #[0, 2, 3, 1, 5, 1] [1, 2, 3]

def rule53 : Rule :=
  literal "Pascal cells modulo 3" 9 #[10, 1, 1, 10, 10, 1, 10, 19, 10]
    #[0, 3, 3, 4, 5, 3, 7, 15, 9] [3, 4, 5]

def rule54 : Rule :=
  literal "Fibonacci-word curve" 13 #[1, 14, 1, 1, 14, 1, 14, 1, 1, 14, 1, 1, 14]
    #[0, 2, 1, 1, 5, 1, 7, 1, 1, 10, 1, 1, 13] [1, 2]

def rule55 : Rule :=
  literal "Paperfolding dragon" 16 #[1, 17, 17, 1, 17, 17, 1, 1, 17, 17, 17, 1, 1, 17, 1, 1]
    #[0, 2, 3, 8, 5, 6, 8, 8, 9, 10, 11, 8, 8, 14, 8, 8] [8, 9, 10, 11]

def rule56 : Rule :=
  literal "Vicsek cross adjacency" 5 #[3, 3, 9, 3, 3]
    #[0, 2, 4, 2, 3] [2, 4, 3]

def rule57 : Rule :=
  literal "Rauzy substitution" 7 #[1, 8, 1, 15, 1, 8, 1]
    #[0, 2, 3, 7, 3, 6, 3] [1, 2, 3, 7]

def rule58 : Rule :=
  literal "Sierpinski tetrahedron omitted-corner weights" 8 #[1, 1, 1, 9, 1, 9, 9, 17]
    #[0, 3, 3, 4, 3, 6, 7, 15] [3, 4]

def rule59 : Rule :=
  literal "Koch turns at two scales" 16 #[1, 1, 17, 1, 1, 1, 17, 1, 33, 1, 17, 1, 1, 1, 17, 1]
    #[0, 8, 3, 8, 8, 8, 7, 8, 17, 8, 11, 8, 8, 8, 15, 8] [8, 17, 9]

def conjecture01 : Prop := rule01.UniversalCycleEntry

def conjecture02 : Prop := rule02.UniversalCycleEntry

def conjecture03 : Prop := rule03.UniversalCycleEntry

def conjecture04 : Prop := rule04.UniversalCycleEntry

def conjecture05 : Prop := rule05.UniversalCycleEntry

def conjecture06 : Prop := rule06.UniversalCycleEntry

def conjecture07 : Prop := rule07.UniversalCycleEntry

def conjecture08 : Prop := rule08.UniversalCycleEntry

def conjecture09 : Prop := rule09.UniversalCycleEntry

def conjecture10 : Prop := rule10.UniversalCycleEntry

def conjecture11 : Prop := rule11.UniversalCycleEntry

def conjecture12 : Prop := rule12.UniversalCycleEntry

def conjecture13 : Prop := rule13.UniversalCycleEntry

def conjecture14 : Prop := rule14.UniversalCycleEntry

def conjecture15 : Prop := rule15.UniversalCycleEntry

def conjecture16 : Prop := rule16.UniversalCycleEntry

def conjecture17 : Prop := rule17.UniversalCycleEntry

def conjecture18 : Prop := rule18.UniversalCycleEntry

def conjecture19 : Prop := rule19.UniversalCycleEntry

def conjecture20 : Prop := rule20.UniversalCycleEntry

def conjecture21 : Prop := rule21.UniversalCycleEntry

def conjecture22 : Prop := rule22.UniversalCycleEntry

def conjecture23 : Prop := rule23.UniversalCycleEntry

def conjecture24 : Prop := rule24.UniversalCycleEntry

def conjecture25 : Prop := rule25.UniversalCycleEntry

def conjecture26 : Prop := rule26.UniversalCycleEntry

def conjecture27 : Prop := rule27.UniversalCycleEntry

def conjecture28 : Prop := rule28.UniversalCycleEntry

def conjecture29 : Prop := rule29.UniversalCycleEntry

def conjecture30 : Prop := rule30.UniversalCycleEntry

def conjecture31 : Prop := rule31.UniversalCycleEntry

def conjecture32 : Prop := rule32.UniversalCycleEntry

def conjecture33 : Prop := rule33.UniversalCycleEntry

def conjecture34 : Prop := rule34.UniversalCycleEntry

def conjecture35 : Prop := rule35.UniversalCycleEntry

def conjecture36 : Prop := rule36.UniversalCycleEntry

def conjecture37 : Prop := rule37.UniversalCycleEntry

def conjecture38 : Prop := rule38.UniversalCycleEntry

def conjecture39 : Prop := rule39.UniversalCycleEntry

def conjecture40 : Prop := rule40.UniversalCycleEntry

def conjecture41 : Prop := rule41.UniversalCycleEntry

def conjecture42 : Prop := rule42.UniversalCycleEntry

def conjecture43 : Prop := rule43.UniversalCycleEntry

def conjecture44 : Prop := rule44.UniversalCycleEntry

def conjecture45 : Prop := rule45.UniversalCycleEntry

def conjecture46 : Prop := rule46.UniversalCycleEntry

def conjecture47 : Prop := rule47.UniversalCycleEntry

def conjecture48 : Prop := rule48.UniversalCycleEntry

def conjecture49 : Prop := rule49.UniversalCycleEntry

def conjecture50 : Prop := rule50.UniversalCycleEntry

def conjecture51 : Prop := rule51.UniversalCycleEntry

def conjecture52 : Prop := rule52.UniversalCycleEntry

def conjecture53 : Prop := rule53.UniversalCycleEntry

def conjecture54 : Prop := rule54.UniversalCycleEntry

def conjecture55 : Prop := rule55.UniversalCycleEntry

def conjecture56 : Prop := rule56.UniversalCycleEntry

def conjecture57 : Prop := rule57.UniversalCycleEntry

def conjecture58 : Prop := rule58.UniversalCycleEntry

def conjecture59 : Prop := rule59.UniversalCycleEntry

def catalogue : List Rule :=
  [rule01, rule02, rule03, rule04, rule05, rule06, rule07, rule08, rule09, rule10,
   rule11, rule12, rule13, rule14, rule15, rule16, rule17, rule18, rule19, rule20,
   rule21, rule22, rule23, rule24, rule25, rule26, rule27, rule28, rule29, rule30,
   rule31, rule32, rule33, rule34, rule35, rule36, rule37, rule38, rule39, rule40,
   rule41, rule42, rule43, rule44, rule45, rule46, rule47, rule48, rule49, rule50,
   rule51, rule52, rule53, rule54, rule55, rule56, rule57, rule58, rule59]

set_option maxRecDepth 16384
set_option maxHeartbeats 0

theorem catalogue_size : catalogue.length = 59 := by decide

theorem catalogue_wellFormed_check :
    catalogue.all (fun rule => decide rule.WellFormed) = true := by native_decide

theorem catalogue_cycle_check :
    catalogue.all (fun rule => decide rule.CycleCertificate) = true := by native_decide

theorem catalogue_cycleCertificate (rule : Rule) (h : rule ∈ catalogue) :
    rule.CycleCertificate := by
  exact of_decide_eq_true ((List.all_eq_true.mp catalogue_cycle_check) rule h)

theorem Rule.step_positive (rule : Rule) (hw : rule.WellFormed)
    (n : Nat) (hn : 0 < n) : 0 < rule.step n := by
  let r : Fin rule.modulus := ⟨n % rule.modulus, Nat.mod_lt _ hw.1⟩
  obtain ⟨ha, hb⟩ := hw.2 r
  change 0 < rule.a r.val * (n / rule.modulus) + rule.b r.val
  by_cases hr : 0 < r.val
  · have h := hb hr
    omega
  · have hr0 : n % rule.modulus = 0 := by
      change ¬ 0 < n % rule.modulus at hr
      omega
    have hq : 0 < n / rule.modulus := by
      by_cases hz : n / rule.modulus = 0
      · have heq := Nat.mod_add_div n rule.modulus
        rw [hr0, hz, Nat.mul_zero, Nat.zero_add] at heq
        omega
      · exact Nat.pos_of_ne_zero hz
    have h := Nat.mul_pos ha hq
    omega

theorem catalogue_positive (rule : Rule) (h : rule ∈ catalogue)
    (n : Nat) (hn : 0 < n) : 0 < rule.step n := by
  exact rule.step_positive (of_decide_eq_true
    ((List.all_eq_true.mp catalogue_wellFormed_check) rule h)) n hn

theorem Rule.leastPeriod_of_certificate (rule : Rule) (hc : rule.CycleCertificate) :
    0 < rule.cycle.length ∧
      iterate rule.step rule.cycle.length rule.cycle.head! = rule.cycle.head! ∧
      ∀ j : Nat, 0 < j → j < rule.cycle.length →
        iterate rule.step j rule.cycle.head! ≠ rule.cycle.head! := by
  refine ⟨List.length_pos_iff.mpr hc.1, hc.2.2.2.2.1, ?_⟩
  intro j hj hlt hr
  cases j with
  | zero => omega
  | succ j =>
      have ht := trace_getElem?_eq_some rule.step rule.cycle.length rule.cycle.head!
        (j + 1) hlt
      rw [hc.2.2.2.2.2, hr] at ht
      cases he : rule.cycle with
      | nil => exact False.elim (hc.1 he)
      | cons n ns =>
          rw [he] at ht
          have hs : ns[j]? = some n := ht
          have hn : n ∈ ns := List.mem_iff_getElem?.mpr ⟨j, hs⟩
          exact (List.nodup_cons.mp (he ▸ hc.2.2.1)).1 hn

theorem catalogue_leastPeriod (rule : Rule) (h : rule ∈ catalogue) :
    0 < rule.cycle.length ∧
      iterate rule.step rule.cycle.length rule.cycle.head! = rule.cycle.head! ∧
      ∀ j : Nat, 0 < j → j < rule.cycle.length →
        iterate rule.step j rule.cycle.head! ≠ rule.cycle.head! :=
  rule.leastPeriod_of_certificate (catalogue_cycleCertificate rule h)

theorem Rule.iterate_mem_cycle (rule : Rule) (hc : rule.CycleEdges)
    {n : Nat} (hn : n ∈ rule.cycle) (k : Nat) :
    iterate rule.step k n ∈ rule.cycle := by
  induction k generalizing n with
  | zero => exact hn
  | succ k ih =>
      apply ih
      have he : rule.step n ∈ rule.cycle.map rule.step := List.mem_map_of_mem hn
      rw [hc] at he
      rcases List.mem_append.mp he with hd | ht
      · exact List.mem_of_mem_drop hd
      · exact List.mem_of_mem_take ht

theorem catalogue_omitsOne_nonhitter (rule : Rule) (h : rule ∈ catalogue)
    (hnot : 1 ∉ rule.cycle) : ∃ n : Nat, 0 < n ∧ ∀ k : Nat, iterate rule.step k n ≠ 1 := by
  have hc := catalogue_cycleCertificate rule h
  have hn : rule.cycle.head! ∈ rule.cycle := by
    cases he : rule.cycle with
    | nil => exact False.elim (hc.1 he)
    | cons n ns =>
        change n ∈ n :: ns
        simp
  refine ⟨rule.cycle.head!, of_decide_eq_true ((List.all_eq_true.mp hc.2.1) _ hn), ?_⟩
  intro k he
  have hm := rule.iterate_mem_cycle hc.2.2.2.1 hn k
  rw [he] at hm
  exact hnot hm

theorem catalogue_containsOne_count :
    (catalogue.filter (fun rule => rule.cycle.contains 1)).length = 29 := by native_decide

theorem catalogue_omitsOne_count :
    (catalogue.filter (fun rule => !(rule.cycle.contains 1))).length = 30 := by native_decide

theorem catalogue_exact_distinct : catalogue.Pairwise Rule.DistinctFrom := by
  native_decide

theorem Rule.DistinctFrom.has_witness {left right : Rule} (h : left.DistinctFrom right) :
    ∃ n : Nat, 0 < n ∧ left.step n ≠ right.step n := by
  rcases h with hm | ⟨k, hk⟩
  · exact ⟨max 1 (left.modulus * right.modulus), by omega, hm⟩
  · exact ⟨k.val + 1, by omega, hk⟩

theorem vicsekCross_center_identity (n : Nat) (h : n % 5 = 2) :
    5 * (2 * rule56.step n + 1) = 9 * (2 * n + 1) := by
  simp [Rule.step, rule56, literal, h]
  omega

theorem vicsekCross_contraction_lower (n : Nat) (h : n % 5 ≠ 2) :
    3 * (2 * n + 1) + 2 ≤ 5 * (2 * rule56.step n + 1) := by
  have hr : n % 5 = 0 ∨ n % 5 = 1 ∨ n % 5 = 3 ∨ n % 5 = 4 := by omega
  rcases hr with hr | hr | hr | hr <;>
    simp [Rule.step, rule56, literal, hr] <;> omega

theorem vicsekCross_growth_then_contract (n k : Nat) (hk : 0 < k)
    (hg : ∀ j : Nat, j < k → iterate rule56.step j n % 5 = 2)
    (hs : iterate rule56.step k n % 5 ≠ 2) :
    n < rule56.step (iterate rule56.step k n) := by
  induction k generalizing n with
  | zero => omega
  | succ k ih =>
      have hcenter := vicsekCross_center_identity n (hg 0 (by omega))
      change n < rule56.step (iterate rule56.step k (rule56.step n))
      by_cases hz : k = 0
      · subst k
        have hcontract := vicsekCross_contraction_lower (rule56.step n) hs
        change n < rule56.step (rule56.step n)
        omega
      · have htail := ih (rule56.step n) (by omega)
          (fun j hj => hg (j + 1) (by omega)) hs
        omega

theorem rule30_certificate : rule30.CycleCertificate :=
  catalogue_cycleCertificate rule30 (by simp [catalogue])

theorem rule31_certificate : rule31.CycleCertificate :=
  catalogue_cycleCertificate rule31 (by simp [catalogue])

theorem rule32_certificate : rule32.CycleCertificate :=
  catalogue_cycleCertificate rule32 (by simp [catalogue])

theorem rule33_certificate : rule33.CycleCertificate :=
  catalogue_cycleCertificate rule33 (by simp [catalogue])

theorem rule34_certificate : rule34.CycleCertificate :=
  catalogue_cycleCertificate rule34 (by simp [catalogue])

theorem rule35_certificate : rule35.CycleCertificate :=
  catalogue_cycleCertificate rule35 (by simp [catalogue])

theorem rule36_certificate : rule36.CycleCertificate :=
  catalogue_cycleCertificate rule36 (by simp [catalogue])

theorem rule37_certificate : rule37.CycleCertificate :=
  catalogue_cycleCertificate rule37 (by simp [catalogue])

theorem rule38_certificate : rule38.CycleCertificate :=
  catalogue_cycleCertificate rule38 (by simp [catalogue])

theorem rule39_certificate : rule39.CycleCertificate :=
  catalogue_cycleCertificate rule39 (by simp [catalogue])

theorem rule40_certificate : rule40.CycleCertificate :=
  catalogue_cycleCertificate rule40 (by simp [catalogue])

theorem rule41_certificate : rule41.CycleCertificate :=
  catalogue_cycleCertificate rule41 (by simp [catalogue])

theorem rule42_certificate : rule42.CycleCertificate :=
  catalogue_cycleCertificate rule42 (by simp [catalogue])

theorem rule43_certificate : rule43.CycleCertificate :=
  catalogue_cycleCertificate rule43 (by simp [catalogue])

theorem rule44_certificate : rule44.CycleCertificate :=
  catalogue_cycleCertificate rule44 (by simp [catalogue])

theorem rule45_certificate : rule45.CycleCertificate :=
  catalogue_cycleCertificate rule45 (by simp [catalogue])

theorem rule46_certificate : rule46.CycleCertificate :=
  catalogue_cycleCertificate rule46 (by simp [catalogue])

theorem rule47_certificate : rule47.CycleCertificate :=
  catalogue_cycleCertificate rule47 (by simp [catalogue])

theorem rule48_certificate : rule48.CycleCertificate :=
  catalogue_cycleCertificate rule48 (by simp [catalogue])

theorem rule49_certificate : rule49.CycleCertificate :=
  catalogue_cycleCertificate rule49 (by simp [catalogue])

theorem rule50_certificate : rule50.CycleCertificate :=
  catalogue_cycleCertificate rule50 (by simp [catalogue])

theorem rule51_certificate : rule51.CycleCertificate :=
  catalogue_cycleCertificate rule51 (by simp [catalogue])

theorem rule52_certificate : rule52.CycleCertificate :=
  catalogue_cycleCertificate rule52 (by simp [catalogue])

theorem rule53_certificate : rule53.CycleCertificate :=
  catalogue_cycleCertificate rule53 (by simp [catalogue])

theorem rule54_certificate : rule54.CycleCertificate :=
  catalogue_cycleCertificate rule54 (by simp [catalogue])

theorem rule55_certificate : rule55.CycleCertificate :=
  catalogue_cycleCertificate rule55 (by simp [catalogue])

theorem rule56_certificate : rule56.CycleCertificate :=
  catalogue_cycleCertificate rule56 (by simp [catalogue])

theorem rule57_certificate : rule57.CycleCertificate :=
  catalogue_cycleCertificate rule57 (by simp [catalogue])

theorem rule58_certificate : rule58.CycleCertificate :=
  catalogue_cycleCertificate rule58 (by simp [catalogue])

theorem rule59_certificate : rule59.CycleCertificate :=
  catalogue_cycleCertificate rule59 (by simp [catalogue])

#print axioms rule30_certificate
#print axioms rule31_certificate
#print axioms rule32_certificate
#print axioms rule33_certificate
#print axioms rule34_certificate
#print axioms rule35_certificate
#print axioms rule36_certificate
#print axioms rule37_certificate
#print axioms rule38_certificate
#print axioms rule39_certificate
#print axioms rule40_certificate
#print axioms rule41_certificate
#print axioms rule42_certificate
#print axioms rule43_certificate
#print axioms rule44_certificate
#print axioms rule45_certificate
#print axioms rule46_certificate
#print axioms rule47_certificate
#print axioms rule48_certificate
#print axioms rule49_certificate
#print axioms rule50_certificate
#print axioms rule51_certificate
#print axioms rule52_certificate
#print axioms rule53_certificate
#print axioms rule54_certificate
#print axioms rule55_certificate
#print axioms rule56_certificate
#print axioms rule57_certificate
#print axioms rule58_certificate
#print axioms rule59_certificate

#print axioms catalogue_size
#print axioms catalogue_wellFormed_check
#print axioms catalogue_cycle_check
#print axioms catalogue_cycleCertificate
#print axioms trace_getElem?_eq_some
#print axioms Rule.step_positive
#print axioms catalogue_positive
#print axioms Rule.leastPeriod_of_certificate
#print axioms catalogue_leastPeriod
#print axioms Rule.iterate_mem_cycle
#print axioms catalogue_omitsOne_nonhitter
#print axioms catalogue_containsOne_count
#print axioms catalogue_omitsOne_count
#print axioms catalogue_exact_distinct
#print axioms Rule.DistinctFrom.has_witness
#print axioms vicsekCross_center_identity
#print axioms vicsekCross_contraction_lower
#print axioms vicsekCross_growth_then_contract

end Fractal59
