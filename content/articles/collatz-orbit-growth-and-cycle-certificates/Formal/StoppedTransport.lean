import Mathlib.Order.Basic
import Lean.Elab.Tactic.Omega

/-!
# Full-support stopped transport

Ilakkuvaselvi Manoharan, Independent Researcher, Naperville, Illinois, USA
ORCID 0009-0008-8073-5416. OpenAI Codex assisted with drafting and Lean code.
-/

namespace CollatzStoppedTransport

/-- If a hit persists and every seed hits, each finite prefix hits by a common time. -/
theorem finite_prefix_hitting_time (hit : ℕ → ℕ → Prop)
    (hmono : ∀ n s t, s ≤ t → hit n s → hit n t)
    (hhits : ∀ n, ∃ t, hit n t) (m : ℕ) :
    ∃ t, ∀ n < m, hit n t := by
  induction m with
  | zero => exact ⟨0, fun _ hn => (Nat.not_lt_zero _ hn).elim⟩
  | succ m ih =>
    obtain ⟨t, ht⟩ := ih
    obtain ⟨s, hs⟩ := hhits m
    refine ⟨max t s, fun n hn => ?_⟩
    by_cases heq : n = m
    · subst n
      exact hmono m s _ (by omega) hs
    · exact hmono n t _ (by omega) (ht n (by omega))

/-- Full support and small tails make arbitrarily small unabsorbed mass equivalent
to eventual hitting of every seed. The order on weights may be instantiated by ℝ. -/
theorem arbitrarily_small_mass_iff_all_hit {W : Type*} [Preorder W] [Zero W]
    (hit : ℕ → ℕ → Prop) (weight mass : ℕ → W)
    (hmono : ∀ n s t, s ≤ t → hit n s → hit n t)
    (hpositive : ∀ n, 0 < weight n)
    (hmissing : ∀ n t, ¬ hit n t → weight n ≤ mass t)
    (htail : ∀ ε, 0 < ε → ∃ m, ∀ t, (∀ n < m, hit n t) → mass t < ε) :
    (∀ ε, 0 < ε → ∃ t, mass t < ε) ↔ ∀ n, ∃ t, hit n t := by
  constructor
  · intro hsmall n
    obtain ⟨t, ht⟩ := hsmall (weight n) (hpositive n)
    exact ⟨t, Classical.byContradiction fun hnot => (not_lt_of_ge (hmissing n t hnot)) ht⟩
  · intro hhits ε hε
    obtain ⟨m, hm⟩ := htail ε hε
    obtain ⟨t, ht⟩ := finite_prefix_hitting_time hit hmono hhits m
    exact ⟨t, hm t ht⟩

end CollatzStoppedTransport

#print axioms CollatzStoppedTransport.finite_prefix_hitting_time
#print axioms CollatzStoppedTransport.arbitrarily_small_mass_iff_all_hit
