import Lean
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
Ilakkuvaselvi Manoharan
Independent Researcher, Naperville, Illinois, USA
ORCID 0009-0008-8073-5416

Classical affine necessity for an accelerated Collatz cycle. The hypotheses
describe exact odd-to-odd transitions. OpenAI Codex assisted with the source.
-/

namespace CollatzRoadmap

def cycleNumerator : List ℕ → ℕ
  | [] => 0
  | b :: bs => 3 ^ bs.length + 2 ^ b * cycleNumerator bs

def RealizesWord (x : ℕ) : List ℕ → ℕ → Prop
  | [], y => x = y
  | b :: bs, y => ∃ z : ℕ, 2 ^ b * z = 3 * x + 1 ∧ RealizesWord z bs y

theorem affine_of_realizesWord (bs : List ℕ) (x y : ℕ)
    (h : RealizesWord x bs y) :
    2 ^ bs.sum * y = 3 ^ bs.length * x + cycleNumerator bs := by
  induction bs generalizing x with
  | nil =>
      change x = y at h
      subst y
      simp [cycleNumerator]
  | cons b bs ih =>
      change ∃ z : ℕ, 2 ^ b * z = 3 * x + 1 ∧ RealizesWord z bs y at h
      obtain ⟨z, hz, htail⟩ := h
      have htailAffine := ih z htail
      simp only [List.sum_cons, List.length_cons, cycleNumerator, pow_add, pow_succ]
      calc
        (2 ^ b * 2 ^ bs.sum) * y = 2 ^ b * (2 ^ bs.sum * y) := by ring
        _ = 3 ^ bs.length * (2 ^ b * z) + 2 ^ b * cycleNumerator bs := by
          rw [htailAffine]
          ring
        _ = 3 ^ bs.length * 3 * x + (3 ^ bs.length + 2 ^ b * cycleNumerator bs) := by
          rw [hz]
          ring

theorem positive_cycle_denominator (bs : List ℕ) (x : ℕ)
    (hne : bs ≠ []) (h : RealizesWord x bs x) :
    3 ^ bs.length < 2 ^ bs.sum ∧
      (2 ^ bs.sum - 3 ^ bs.length) * x = cycleNumerator bs := by
  have haffine := affine_of_realizesWord bs x x h
  have hnum : 0 < cycleNumerator bs := by
    cases bs with
    | nil => exact (hne rfl).elim
    | cons b bs =>
        change 0 < 3 ^ bs.length + 2 ^ b * cycleNumerator bs
        positivity
  have hden : 3 ^ bs.length < 2 ^ bs.sum := by
    by_contra hnot
    have horder : 2 ^ bs.sum ≤ 3 ^ bs.length := by omega
    have hmul := Nat.mul_le_mul_right x horder
    omega
  exact ⟨hden, by rw [Nat.sub_mul]; omega⟩

end CollatzRoadmap

#print axioms CollatzRoadmap.affine_of_realizesWord
#print axioms CollatzRoadmap.positive_cycle_denominator
