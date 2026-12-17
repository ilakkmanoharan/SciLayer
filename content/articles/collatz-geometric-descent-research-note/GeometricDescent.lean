import Lean

/-!
# A Research Note on Geometric Descent for Collatz

Ilakkuvaselvi Manoharan
Independent Researcher, Naperville, Illinois, USA
ORCID 0009-0008-8073-5416

https://sci-layer.vercel.app/articles/collatz-geometric-descent-research-note

The theorem formalizes the conditional ranking criterion in the note.
Constructing a rank that satisfies the hypothesis remains open.
OpenAI Codex assisted with the formalization.

Reproduce with `lean +leanprover/lean4:v4.33.1 GeometricDescent.lean`.
-/

namespace GeometricDescent

def step (n : Nat) : Nat :=
  if n % 2 = 0 then n / 2 else 3 * n + 1

def orbit (n : Nat) : Nat → Nat
  | 0 => n
  | k + 1 => step (orbit n k)

private theorem step_pos (n : Nat) (hn : 0 < n) : 0 < step n := by
  unfold step
  split <;> omega

private theorem orbit_pos (n k : Nat) (hn : 0 < n) : 0 < orbit n k := by
  induction k with
  | zero => exact hn
  | succ k ih => exact step_pos (orbit n k) ih

private theorem orbit_add (n i j : Nat) :
    orbit n (i + j) = orbit (orbit n i) j := by
  induction j with
  | zero => rfl
  | succ j ih =>
      change step (orbit n (i + j)) = step (orbit (orbit n i) j)
      rw [ih]

/-- Eventual strict descent of a natural-valued rank implies that every
positive seed reaches 1 under the ordinary Collatz map. -/
theorem convergence_of_eventual_rank_descent (rank : Nat → Nat)
    (descent : ∀ n : Nat, 1 < n → ∃ k : Nat, 0 < k ∧
      rank (orbit n k) < rank n) :
    ∀ n : Nat, 0 < n → ∃ k : Nat, orbit n k = 1 := by
  have reachesByRank : ∀ r n : Nat, rank n = r → 0 < n →
      ∃ k : Nat, orbit n k = 1 := by
    intro r
    induction r using Nat.strongRecOn with
    | ind r ih =>
        intro n hr hn
        by_cases hOne : n = 1
        · exact ⟨0, hOne⟩
        · obtain ⟨i, _, hi⟩ := descent n (by omega)
          have hLower : rank (orbit n i) < r := by
            simpa only [hr] using hi
          obtain ⟨j, hj⟩ :=
            ih (rank (orbit n i)) hLower (orbit n i) rfl (orbit_pos n i hn)
          exact ⟨i + j, (orbit_add n i j).trans hj⟩
  intro n hn
  exact reachesByRank (rank n) n rfl hn

end GeometricDescent

#print axioms GeometricDescent.convergence_of_eventual_rank_descent
