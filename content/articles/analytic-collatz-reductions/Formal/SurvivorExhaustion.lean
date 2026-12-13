import Init

/-!
Finite survivor exhaustion for the ordinary Collatz rule.
Ilakkuvaselvi Manoharan, Independent Researcher, Naperville, Illinois, USA.
ORCID 0009-0008-8073-5416. OpenAI Codex assisted with the formalization.
-/

namespace CollatzSurvivorExhaustion

def walk (step : Nat → Nat) : Nat → Nat → Nat
  | 0, n => n
  | j + 1, n => step (walk step j n)

theorem walk_add (step : Nat → Nat) (i j n : Nat) :
    walk step (i + j) n = walk step i (walk step j n) := by
  induction i with
  | zero => rw [Nat.zero_add]; rfl
  | succ i ih => rw [Nat.succ_add]; simp only [walk, ih]

theorem walk_pos (step : Nat → Nat) (hpos : ∀ n, 0 < n → 0 < step n)
    (j n : Nat) (hn : 0 < n) : 0 < walk step j n := by
  induction j with
  | zero => exact hn
  | succ j ih => exact hpos (walk step j n) ih

def Survives (step : Nat → Nat) (k n : Nat) : Prop :=
  0 < n ∧ ∀ j ≤ k, n ≤ walk step j n ∧ walk step j n ≠ 1

theorem allHit_iff_finiteExhaustion (step : Nat → Nat)
    (hpos : ∀ n, 0 < n → 0 < step n) :
    (∀ n, 0 < n → ∃ j, walk step j n = 1) ↔
      ∀ N, ∃ k, ∀ n ≤ N, ¬ Survives step k n := by
  constructor
  · intro hall N
    induction N with
    | zero =>
      exact ⟨0, fun n hn hs => (Nat.not_lt_of_ge hn) hs.1⟩
    | succ N ih =>
      obtain ⟨k, hk⟩ := ih
      obtain ⟨j, hj⟩ := hall (N + 1) (Nat.succ_pos N)
      refine ⟨max k j, fun n hn hs => ?_⟩
      by_cases hsN : n ≤ N
      · exact hk n hsN ⟨hs.1, fun i hi => hs.2 i (Nat.le_trans hi (Nat.le_max_left k j))⟩
      · have heq : n = N + 1 := by omega
        subst n
        exact (hs.2 j (Nat.le_max_right k j)).2 hj
  · intro hex n
    induction n using Nat.strongRecOn with
    | ind n ih =>
      intro hn
      by_cases hhit : ∃ j, walk step j n = 1
      · exact hhit
      · have hmin : ∀ j, n ≤ walk step j n := by
          intro j
          by_cases hsmall : walk step j n < n
          · obtain ⟨i, hi⟩ := ih _ hsmall (walk_pos step hpos j n hn)
            exact False.elim (hhit ⟨i + j, by rw [walk_add]; exact hi⟩)
          · omega
        obtain ⟨k, hk⟩ := hex n
        exact False.elim (hk n (Nat.le_refl _) ⟨hn, fun j _ => ⟨hmin j, fun hj => hhit ⟨j, hj⟩⟩⟩)

def ordinary (n : Nat) : Nat := if n % 2 = 0 then n / 2 else 3 * n + 1

theorem ordinary_pos (n : Nat) (hn : 0 < n) : 0 < ordinary n := by
  unfold ordinary
  split <;> omega

theorem collatz_iff_finiteExhaustion :
    (∀ n, 0 < n → ∃ j, walk ordinary j n = 1) ↔
      ∀ N, ∃ k, ∀ n ≤ N, ¬ Survives ordinary k n :=
  allHit_iff_finiteExhaustion ordinary ordinary_pos

#print axioms walk_add
#print axioms walk_pos
#print axioms allHit_iff_finiteExhaustion
#print axioms ordinary_pos
#print axioms collatz_iff_finiteExhaustion

end CollatzSurvivorExhaustion
