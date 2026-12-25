import Lean

/-! Natural-number certificates supporting the finite endpoint obstruction and
    conditional budget. These do not formalize Wilson integration or the gap. -/
namespace LemmaPilot.MidpointObstruction

theorem positive_integer_budget (c m K : Nat)
    (hc : 0 < c) (hm : K < m) :
    K < m * c := by
  have h : 1 ≤ c := by omega
  calc
    K < m := hm
    _ = m * 1 := by simp
    _ ≤ m * c := Nat.mul_le_mul_left m h

theorem threshold_budget (m c K cutoff : Nat)
    (h : cutoff * (4*K) ≤ m*c*c) :
    4*K*cutoff ≤ m*c*c := by
  calc
    4*K*cutoff = cutoff*(4*K) := Nat.mul_comm _ _
    _ ≤ m*c*c := h

theorem finite_covariance_budget (diag off row m : Nat)
    (h : diag + off ≤ row) :
    m * diag + m * off ≤ m * row := by
  rw [← Nat.mul_add]
  exact Nat.mul_le_mul_left m h

theorem double_tail_budget (left right C : Nat)
    (hl : left ≤ C) (hr : right ≤ C) :
    left + right ≤ 2*C := by omega

theorem conditional_mass_budget (good bad total p : Nat)
    (h : total ≤ good + bad) (hb : bad + p ≤ total) :
    p ≤ good := by omega

theorem nested_cost_budget (a b c A B C : Nat)
    (ha : a ≤ A) (hb : b ≤ B) (hc : c ≤ C) :
    a+b+c ≤ A+B+C := by omega

#print axioms positive_integer_budget
#print axioms threshold_budget
#print axioms finite_covariance_budget
#print axioms double_tail_budget
#print axioms conditional_mass_budget
#print axioms nested_cost_budget
end LemmaPilot.MidpointObstruction
