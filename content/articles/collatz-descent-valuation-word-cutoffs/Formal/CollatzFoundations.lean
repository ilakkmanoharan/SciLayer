import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
import Lean.Elab.Tactic.Omega

/-!
# Descent, halving blocks, and valuation-word cutoffs for Collatz

Ilakkuvaselvi Manoharan
Independent Researcher, Naperville, Illinois, USA
ORCID 0009-0008-8073-5416

OpenAI Codex assisted with drafting and formalization.
Run in the Left to Solve Codespace with `lake env lean CollatzFoundations.lean`.
-/

namespace CollatzFoundations

def ordinary (n : ℕ) : ℕ :=
  if n % 2 = 0 then n / 2 else 3 * n + 1

def orbit (n : ℕ) : ℕ → ℕ
  | 0 => n
  | k + 1 => ordinary (orbit n k)

private theorem orbit_pos (n k : ℕ) (hn : 0 < n) : 0 < orbit n k := by
  induction k with
  | zero => exact hn
  | succ k ih =>
    change 0 < ordinary (orbit n k)
    unfold ordinary
    split <;> omega

private theorem orbit_add (n i j : ℕ) :
    orbit n (i + j) = orbit (orbit n i) j := by
  induction j with
  | zero => rfl
  | succ j ih =>
    change ordinary (orbit n (i + j)) = ordinary (orbit (orbit n i) j)
    rw [ih]

/-- The ordinary eventual descent criterion, with the positive seed explicit. -/
theorem eventual_descent_iff :
    (∀ n : ℕ, 1 < n → ∃ k : ℕ, 0 < k ∧ orbit n k < n) ↔
      ∀ n : ℕ, 0 < n → ∃ k : ℕ, orbit n k = 1 := by
  constructor
  · intro descent n
    induction n using Nat.strongRecOn with
    | ind n ih =>
      intro hn
      by_cases hOne : n = 1
      · exact ⟨0, hOne⟩
      · obtain ⟨i, _, hi⟩ := descent n (by omega)
        obtain ⟨j, hj⟩ := ih (orbit n i) hi (orbit_pos n i hn)
        exact ⟨i + j, (orbit_add n i j).trans hj⟩
  · intro reaches n hn
    obtain ⟨k, hk⟩ := reaches n (by omega)
    cases k with
    | zero => change n = 1 at hk; omega
    | succ k => exact ⟨k + 1, by omega, by rw [hk]; exact hn⟩

/-- Two successive halvings after the initial odd step give three-step descent. -/
theorem descent_mod_four_one (q : ℕ) (hq : 0 < q) :
    orbit (4 * q + 1) 3 < 4 * q + 1 := by
  have h₁ : ordinary (4 * q + 1) = 4 * (3 * q + 1) := by
    simp only [ordinary, if_neg (show (4 * q + 1) % 2 ≠ 0 by omega)]
    omega
  have h₂ : ordinary (4 * (3 * q + 1)) = 2 * (3 * q + 1) := by
    simp only [ordinary, if_pos (show (4 * (3 * q + 1)) % 2 = 0 by omega)]
    omega
  have h₃ : ordinary (2 * (3 * q + 1)) = 3 * q + 1 := by
    simp only [ordinary, if_pos (show (2 * (3 * q + 1)) % 2 = 0 by omega)]
    omega
  change ordinary (ordinary (ordinary (4 * q + 1))) < 4 * q + 1
  rw [h₁, h₂, h₃]
  omega

private theorem odd_pair (x : ℕ) (hx : x % 2 = 1) :
    orbit x 2 + 1 = 3 * (x + 1) / 2 := by
  simp only [orbit, ordinary]
  simp [show x % 2 ≠ 0 by omega, show (3 * x + 1) % 2 = 0 by omega]
  omega

private theorem odd_run (x r u : ℕ) (hx : x + 1 = 2 ^ r * u) :
    orbit x (2 * r) + 1 = 3 ^ r * u := by
  induction r generalizing x u with
  | zero => simpa [orbit] using hx
  | succ r ih =>
    have hfactor : x + 1 = 2 * (2 ^ r * u) := by
      calc
        x + 1 = 2 ^ (r + 1) * u := hx
        _ = 2 * (2 ^ r * u) := by rw [pow_succ]; ring
    have hnext : orbit x 2 + 1 = 2 ^ r * (3 * u) := by
      rw [odd_pair x (by omega), hfactor]
      rw [show 2 ^ r * (3 * u) = 3 * (2 ^ r * u) by ring]
      omega
    rw [show 2 * (r + 1) = 2 + 2 * r by omega, orbit_add, ih _ _ hnext, pow_succ]
    ring

/-- The paired odd step and first halving repeat exactly `r` times. The first
`r - 1` pairs end at an odd state when `r > 0`, and the last pair ends at an even state. -/
theorem shortcut_odd_run_parities (x r u : ℕ) (hx : x + 1 = 2 ^ r * u)
    (hu : u % 2 = 1) :
    (∀ t : ℕ, t < r → orbit x (2 * t) % 2 = 1) ∧
      orbit x (2 * r) % 2 = 0 := by
  constructor
  · intro t ht
    have hpow : 2 ^ t * 2 ^ (r - t) = 2 ^ r := by
      rw [← pow_add, show t + (r - t) = r by omega]
    have hfactor : x + 1 = 2 ^ t * (2 ^ (r - t) * u) := by
      rw [← Nat.mul_assoc, hpow]
      exact hx
    have h := odd_run x t _ hfactor
    obtain ⟨d, hd⟩ : ∃ d : ℕ, r - t = d + 1 := ⟨r - t - 1, by omega⟩
    rw [hd, pow_succ, show 3 ^ t * (2 ^ d * 2 * u) = 2 * (3 ^ t * 2 ^ d * u) by ring] at h
    omega
  · have hp : ∀ t : ℕ, 3 ^ t % 2 = 1 := by
      intro t
      induction t with
      | zero => decide
      | succ t ih => rw [pow_succ, Nat.mul_mod, ih]
    have h := odd_run x r u hx
    have hm : (3 ^ r * u) % 2 = 1 := by
      rw [Nat.mul_mod, hp r, hu]
    omega

private theorem even_run (s v : ℕ) : orbit (2 ^ s * v) s = v := by
  induction s with
  | zero => simp [orbit]
  | succ s ih =>
    have hfactor : 2 ^ (s + 1) * v = 2 * (2 ^ s * v) := by rw [pow_succ]; ring
    have hstep : orbit (2 ^ (s + 1) * v) 1 = 2 ^ s * v := by
      rw [hfactor]
      simp [orbit, ordinary]
    calc
      orbit (2 ^ (s + 1) * v) (s + 1) = orbit (2 ^ (s + 1) * v) (1 + s) := by
        rw [Nat.add_comm 1 s]
      _ = orbit (orbit (2 ^ (s + 1) * v) 1) s := orbit_add _ _ _
      _ = v := by rwa [hstep]

/-- `x + 1 = 2 ^ r * u` and `3 ^ r * u - 1 = 2 ^ s * v` give the block endpoint.
Odd `u` and `v` give the maximal runs, as in `shortcut_odd_run_parities`. -/
theorem block_endpoint (x r u s v : ℕ) (hx : x + 1 = 2 ^ r * u)
    (hcontract : 3 ^ r * u = 2 ^ s * v + 1) :
    orbit x (2 * r + s) = v := by
  have hrun := odd_run x r u hx
  have hend : orbit x (2 * r) = 2 ^ s * v := by omega
  rw [orbit_add, hend, even_run]

def halvings (a : ℕ → ℕ) : ℕ → ℕ
  | 0 => 0
  | k + 1 => halvings a k + a k

def offset (a : ℕ → ℕ) : ℕ → ℕ
  | 0 => 0
  | k + 1 => 3 * offset a k + 2 ^ halvings a k

/-- The exact integer identity uses only the relation defining an odd-to-odd step. -/
theorem affine_orbit (x a : ℕ → ℕ) (hstep : ∀ i, 2 ^ a i * x (i + 1) = 3 * x i + 1)
    (k : ℕ) : 2 ^ halvings a k * x k = 3 ^ k * x 0 + offset a k := by
  induction k with
  | zero => simp [halvings, offset]
  | succ k ih =>
    calc
      2 ^ halvings a (k + 1) * x (k + 1) =
          2 ^ halvings a k * (2 ^ a k * x (k + 1)) := by
            simp only [halvings, pow_add, Nat.mul_assoc]
      _ = 3 * (2 ^ halvings a k * x k) + 2 ^ halvings a k := by rw [hstep k]; ring
      _ = 3 ^ (k + 1) * x 0 + offset a (k + 1) := by
        rw [ih]
        simp only [offset, pow_succ]
        ring

/-- A prefix can be tested for survival without dividing by powers of two. -/
theorem survives_affine_iff (x a : ℕ → ℕ)
    (hstep : ∀ i, 2 ^ a i * x (i + 1) = 3 * x i + 1) (k : ℕ) :
    x 0 ≤ x k ↔ 2 ^ halvings a k * x 0 ≤ 3 ^ k * x 0 + offset a k := by
  rw [← affine_orbit x a hstep k]
  exact ⟨fun h => Nat.mul_le_mul_left _ h,
    fun h => Nat.le_of_mul_le_mul_left h (by positivity)⟩

/-- In a cylinder with smaller multiplicative numerator, surviving that endpoint
places an upper bound on the starting value. -/
theorem contracting_prefix_cutoff (x a : ℕ → ℕ)
    (hstep : ∀ i, 2 ^ a i * x (i + 1) = 3 * x i + 1) (k : ℕ)
    (hcontract : 3 ^ k ≤ 2 ^ halvings a k) :
    x 0 ≤ x k ↔ (2 ^ halvings a k - 3 ^ k) * x 0 ≤ offset a k := by
  have hmul : 2 ^ halvings a k * x 0 =
      (2 ^ halvings a k - 3 ^ k) * x 0 + 3 ^ k * x 0 := by
    rw [← Nat.add_mul, Nat.sub_add_cancel hcontract]
  rw [survives_affine_iff x a hstep k, hmul]
  omega

private theorem scaled_prefix_bound (x a : ℕ → ℕ)
    (hstep : ∀ i, 2 ^ a i * x (i + 1) = 3 * x i + 1) (k : ℕ)
    (hfloor : ∀ i < k, 1000 ≤ x i) :
    (1000 ^ k * 2 ^ halvings a k) * x k ≤ 3001 ^ k * x 0 := by
  induction k with
  | zero => simp [halvings]
  | succ k ih =>
    have hlocal : 1000 * (3 * x k + 1) ≤ 3001 * x k := by
      have hk := hfloor k (by omega)
      omega
    have hprefix := ih (fun i hi => hfloor i (by omega))
    calc
      (1000 ^ (k + 1) * 2 ^ halvings a (k + 1)) * x (k + 1) =
          (1000 ^ k * 2 ^ halvings a k) * (1000 * (2 ^ a k * x (k + 1))) := by
        simp only [halvings, pow_add, pow_one]
        ring
      _ ≤ (1000 ^ k * 2 ^ halvings a k) * (3001 * x k) := by
        apply Nat.mul_le_mul_left
        rwa [hstep k]
      _ = 3001 * ((1000 ^ k * 2 ^ halvings a k) * x k) := by ring
      _ ≤ 3001 * (3001 ^ k * x 0) := Nat.mul_le_mul_left _ hprefix
      _ = 3001 ^ (k + 1) * x 0 := by rw [pow_succ]; ring

/-- The integer 3001/1000 budget forces descent somewhere in the prefix. -/
theorem threshold_forces_prefix_descent (x a : ℕ → ℕ)
    (hstep : ∀ i, 2 ^ a i * x (i + 1) = 3 * x i + 1) (k : ℕ)
    (hseed : 1000 ≤ x 0) (hbudget : 3001 ^ k < 2 ^ halvings a k * 1000 ^ k) :
    ∃ i ≤ k, x i < x 0 := by
  by_contra! h
  have hbound := scaled_prefix_bound x a hstep k
    (fun i hi => hseed.trans (h i (Nat.le_of_lt hi)))
  have hfactor : 3001 ^ k < 1000 ^ k * 2 ^ halvings a k := by
    simpa only [Nat.mul_comm] using hbudget
  have hstrict := Nat.mul_lt_mul_of_pos_right hfactor (show 0 < x 0 by omega)
  have hcompare := Nat.mul_le_mul_left (1000 ^ k * 2 ^ halvings a k) (h k (Nat.le_refl k))
  exact (Nat.not_lt_of_ge (hcompare.trans hbound)) hstrict

end CollatzFoundations

#print axioms CollatzFoundations.eventual_descent_iff
#print axioms CollatzFoundations.descent_mod_four_one
#print axioms CollatzFoundations.shortcut_odd_run_parities
#print axioms CollatzFoundations.block_endpoint
#print axioms CollatzFoundations.affine_orbit
#print axioms CollatzFoundations.survives_affine_iff
#print axioms CollatzFoundations.contracting_prefix_cutoff
#print axioms CollatzFoundations.threshold_forces_prefix_descent
