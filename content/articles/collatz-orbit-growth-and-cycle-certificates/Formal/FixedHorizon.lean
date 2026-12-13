import Lean
import Mathlib.Order.Basic

/-!
Ilakkuvaselvi Manoharan
Independent Researcher, Naperville, Illinois, USA
ORCID 0009-0008-8073-5416

Finite obstruction used for bounded-horizon potential descent.
OpenAI Codex assisted with the source.
-/

namespace CollatzRoadmap

/-- If strict decreases of length at most `h` can be chained until the
last window of a finite trace, that window contains a value no greater
than the trace's initial value. -/
theorem last_window_of_bounded_descent {X : Type*} [Preorder X]
    (potential : ℕ → X) (N h : ℕ)
    (drop : ∀ i, i + h ≤ N →
      ∃ j, i < j ∧ j ≤ i + h ∧ potential j < potential i) :
    ∃ j, j ≤ N ∧ N < j + h ∧ potential j ≤ potential 0 := by
  have reaches_window : ∀ d i, d = N - i → i ≤ N →
      ∃ j, j ≤ N ∧ N < j + h ∧ potential j ≤ potential i := by
    intro d
    induction d using Nat.strongRecOn with
    | ind d ih =>
        intro i hd hi
        by_cases hwindow : N < i + h
        · exact ⟨i, hi, hwindow, le_rfl⟩
        · obtain ⟨j, hij, hj, hdrop⟩ := drop i (by omega)
          have hjN : j ≤ N := by omega
          have hdecrease : N - j < d := by omega
          obtain ⟨k, hk, hfar, hp⟩ := ih (N - j) hdecrease j rfl hjN
          exact ⟨k, hk, hfar, hp.trans hdrop.le⟩
  exact reaches_window N 0 (by simp) (by omega)

/-- A final window entirely higher than the initial potential rules out
strict descent witnesses of that fixed horizon along the whole trace. -/
theorem no_bounded_descent_of_high_final_window {X : Type*} [Preorder X]
    (potential : ℕ → X) (N h : ℕ)
    (high : ∀ j, j ≤ N → N < j + h → potential 0 < potential j) :
    ¬ (∀ i, i + h ≤ N →
      ∃ j, i < j ∧ j ≤ i + h ∧ potential j < potential i) := by
  intro drop
  obtain ⟨j, hj, hwindow, hp⟩ := last_window_of_bounded_descent potential N h drop
  exact (not_le_of_gt (high j hj hwindow)) hp

end CollatzRoadmap

#print axioms CollatzRoadmap.last_window_of_bounded_descent
#print axioms CollatzRoadmap.no_bounded_descent_of_high_final_window
