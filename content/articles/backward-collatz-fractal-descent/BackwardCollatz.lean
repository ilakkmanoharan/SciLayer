import Mathlib.Logic.Function.Iterate
import Mathlib.Tactic.Ring

namespace BackwardCollatz

def step (n : ℕ) := if n % 2 = 0 then n / 2 else 3*n+1

theorem positive (n : ℕ) (h : 0 < n) : 0 < step n := by
  unfold step
  split <;> omega

theorem inverseBranches (m n : ℕ) :
    step n = m ↔ n = 2*m ∨ (m % 6 = 4 ∧ n = (m-1)/3) := by
  unfold step
  split <;> omega

inductive InTree : ℕ → Prop
  | root : InTree 1
  | double {m} : InTree m → InTree (2*m)
  | odd {m} : InTree m → m % 6 = 4 → InTree ((m-1)/3)

theorem treeIffReaches (n : ℕ) : InTree n ↔ ∃ k, step^[k] n = 1 := by
  constructor
  · intro h
    induction h with
    | root => exact ⟨0, rfl⟩
    | @double m _ ih =>
      obtain ⟨k, hk⟩ := ih
      exact ⟨k+1, by rw [Function.iterate_succ_apply,
        (inverseBranches m (2*m)).mpr (Or.inl rfl), hk]⟩
    | @odd m _ hm ih =>
      obtain ⟨k, hk⟩ := ih
      exact ⟨k+1, by rw [Function.iterate_succ_apply,
        (inverseBranches m ((m-1)/3)).mpr (Or.inr ⟨hm, rfl⟩), hk]⟩
  · rintro ⟨k, hk⟩
    induction k generalizing n with
    | zero =>
      change n = 1 at hk
      subst n
      exact .root
    | succ k ih =>
      rw [Function.iterate_succ_apply] at hk
      have h := ih (step n) hk
      rcases (inverseBranches (step n) n).mp rfl with hd | ⟨hm, ho⟩
      · exact hd ▸ InTree.double h
      · exact ho ▸ InTree.odd h hm

theorem iteratePositive (k n : ℕ) (hn : 0 < n) : 0 < step^[k] n := by
  induction k generalizing n with
  | zero => exact hn
  | succ k ih =>
    rw [Function.iterate_succ_apply]
    exact ih _ (positive n hn)

theorem descentIffCoverage :
    (∀ n > 1, ∃ k, step^[k] n < n) ↔ ∀ n > 0, InTree n := by
  constructor
  · intro descent n
    induction n using Nat.strong_induction_on with
    | h n ih =>
      intro hn
      by_cases h : n = 1
      · exact h ▸ InTree.root
      · obtain ⟨k, hk⟩ := descent n (by omega)
        obtain ⟨j, hj⟩ := (treeIffReaches _).mp
          (ih _ hk (iteratePositive k n hn))
        exact (treeIffReaches n).mpr ⟨j+k, by
          rw [Function.iterate_add_apply, hj]⟩
  · intro cover n hn
    obtain ⟨k, hk⟩ := (treeIffReaches n).mp (cover n (by omega))
    exact ⟨k, by omega⟩

theorem doublingRayResidues (m : ℕ) :
    (2*m) % 6 = 4 ↔ m % 3 = 2 := by omega

theorem doubleDoubleRayResidues (m : ℕ) :
    (4*m) % 6 = 4 ↔ m % 3 = 1 := by omega

theorem oddBranchRefinesModulus (m k r : ℕ) (hm : m % 6 = 4) :
    (m + 6*3^k*r) % 6 = 4 ∧
    (m + 6*3^k*r - 1)/3 = (m-1)/3 + 2*3^k*r := by
  have h : 6*3^k*r = 3*(2*3^k*r) := by ring
  constructor
  · have hh : 6*3^k*r = 6*(3^k*r) := by ring
    rw [hh]
    omega
  · rw [h]
    omega

theorem repeatedOddInverse (a : ℕ) :
    (4*(1+3*a)) % 6 = 4 := by omega

theorem repeatedOddInverseValue (a : ℕ) :
    (4*(1+3*a)-1)/3 = 1+4*a := by omega

def run : ℕ → ℕ → ℕ
  | 0, n => n
  | k+1, n => run k (step n)

theorem run_eq (k n : ℕ) : run k n = step^[k] n := by
  induction k generalizing n with
  | zero => rfl
  | succ k ih => rw [run, Function.iterate_succ_apply, ih]

set_option maxRecDepth 8192 in
set_option maxHeartbeats 3000000 in
theorem firstFrontierWitness : step^[567] 9444732965739290427393 = 1 := by
  rw [← run_eq]
  decide +kernel

#print axioms firstFrontierWitness
#print axioms repeatedOddInverse
#print axioms repeatedOddInverseValue
#print axioms inverseBranches
#print axioms treeIffReaches
#print axioms descentIffCoverage
#print axioms doublingRayResidues
#print axioms doubleDoubleRayResidues
#print axioms oddBranchRefinesModulus

end BackwardCollatz
