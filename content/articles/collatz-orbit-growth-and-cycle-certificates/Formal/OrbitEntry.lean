import Lean
import Mathlib.Data.Nat.Find

/-!
Ilakkuvaselvi Manoharan
Independent Researcher, Naperville, Illinois, USA
ORCID 0009-0008-8073-5416

Generic reverse coverage and natural-valued descent for deterministic maps.
OpenAI Codex assisted with the source.
-/

namespace CollatzRoadmap

def orbit {X : Type*} (f : X → X) : ℕ → X → X
  | 0, x => x
  | k + 1, x => orbit f k (f x)

theorem orbit_add {X : Type*} (f : X → X) (x : X) (i j : ℕ) :
    orbit f (i + j) x = orbit f j (orbit f i x) := by
  induction i generalizing x with
  | zero => rw [Nat.zero_add]; rfl
  | succ i ih =>
      rw [Nat.succ_add]
      exact ih (f x)

def covered {X : Type*} (f : X → X) (target : X → Prop) : ℕ → X → Prop
  | 0, x => target x
  | t + 1, x => covered f target t x ∨ covered f target t (f x)

theorem covered_iff_bounded_hit {X : Type*} (f : X → X)
    (target : X → Prop) (t : ℕ) (x : X) :
    covered f target t x ↔ ∃ k ≤ t, target (orbit f k x) := by
  induction t generalizing x with
  | zero => simp [covered, orbit]
  | succ t ih =>
      change (covered f target t x ∨ covered f target t (f x)) ↔
        ∃ k ≤ t + 1, target (orbit f k x)
      rw [ih x, ih (f x)]
      constructor
      · rintro (⟨k, hk, hh⟩ | ⟨k, hk, hh⟩)
        · exact ⟨k, by omega, hh⟩
        · exact ⟨k + 1, by omega, hh⟩
      · rintro ⟨k, hk, hh⟩
        cases k with
        | zero => exact Or.inl ⟨0, Nat.zero_le t, hh⟩
        | succ k => exact Or.inr ⟨k, by omega, hh⟩

def ordinaryStep (n : ℕ) : ℕ :=
  if n % 2 = 0 then n / 2 else 3 * n + 1

def shortcutStep (n : ℕ) : ℕ :=
  if n % 2 = 0 then n / 2 else (3 * n + 1) / 2

theorem ordinary_predecessors (x m : ℕ) :
    ordinaryStep x = m ↔ x = 2 * m ∨ (m % 6 = 4 ∧ x = (m - 1) / 3) := by
  unfold ordinaryStep
  split <;> omega

theorem shortcut_predecessors (x m : ℕ) :
    shortcutStep x = m ↔ x = 2 * m ∨ (m % 3 = 2 ∧ x = (2 * m - 1) / 3) := by
  unfold shortcutStep
  split <;> omega

theorem hits_of_eventual_rank_descent {X : Type*}
    (f : X → X) (target : X → Prop) (rank : X → ℕ)
    (descends : ∀ x, ¬ target x → ∃ k > 0, rank (orbit f k x) < rank x) :
    ∀ x, ∃ k, target (orbit f k x) := by
  classical
  have byRank : ∀ r x, rank x = r → ∃ k, target (orbit f k x) := by
    intro r
    induction r using Nat.strongRecOn with
    | ind r ih =>
        intro x hx
        by_cases hit : target x
        · exact ⟨0, hit⟩
        · obtain ⟨i, _, hi⟩ := descends x hit
          have hLower : rank (orbit f i x) < r := by simpa only [hx] using hi
          obtain ⟨j, hj⟩ := ih (rank (orbit f i x)) hLower (orbit f i x) rfl
          exact ⟨i + j, by rw [orbit_add]; exact hj⟩
  intro x
  exact byRank (rank x) x rfl

theorem one_step_rank_of_hits {X : Type*} (f : X → X) (target : X → Prop)
    (hits : ∀ x, ∃ k, target (orbit f k x)) :
    ∃ rank : X → ℕ, ∀ x, ¬ target x → rank (f x) < rank x := by
  classical
  refine ⟨fun x => Nat.find (hits x), ?_⟩
  intro x hx
  change Nat.find (hits (f x)) < Nat.find (hits x)
  have hhit := Nat.find_spec (hits x)
  cases htime : Nat.find (hits x) with
  | zero =>
      rw [htime] at hhit
      exact (hx hhit).elim
  | succ k =>
      rw [htime] at hhit
      have hprev : target (orbit f k (f x)) := hhit
      exact Nat.lt_succ_of_le (Nat.find_min' (hits (f x)) hprev)

theorem hits_iff_eventual_rank_descent {X : Type*} (f : X → X) (target : X → Prop) :
    (∀ x, ∃ k, target (orbit f k x)) ↔
      ∃ rank : X → ℕ, ∀ x, ¬ target x → ∃ k > 0, rank (orbit f k x) < rank x := by
  constructor
  · intro h
    obtain ⟨rank, hRank⟩ := one_step_rank_of_hits f target h
    exact ⟨rank, fun x hx => ⟨1, by decide, hRank x hx⟩⟩
  · rintro ⟨rank, hRank⟩
    exact hits_of_eventual_rank_descent f target rank hRank

end CollatzRoadmap

#print axioms CollatzRoadmap.covered_iff_bounded_hit
#print axioms CollatzRoadmap.ordinary_predecessors
#print axioms CollatzRoadmap.shortcut_predecessors
#print axioms CollatzRoadmap.hits_of_eventual_rank_descent
#print axioms CollatzRoadmap.one_step_rank_of_hits
#print axioms CollatzRoadmap.hits_iff_eventual_rank_descent
