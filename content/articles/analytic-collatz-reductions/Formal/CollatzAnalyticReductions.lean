import Init

/-!
# Analytic reductions for Collatz

Ilakkuvaselvi Manoharan, Independent Researcher, Naperville, Illinois, USA.
ORCID 0009-0008-8073-5416. OpenAI Codex assisted with the formalization.
Generated from the three preserved modules in this directory.
-/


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


/-!
The finite-descent reduction underpinning a Collatz logarithmic criterion.
Ilakkuvaselvi Manoharan, Independent Researcher, Naperville, Illinois, USA.
ORCID 0009-0008-8073-5416. OpenAI Codex assisted with the formalization.
-/

namespace CollatzHarmonicCriterion

def ordinary (n : Nat) : Nat := if n % 2 = 0 then n / 2 else 3 * n + 1

def orbit : Nat → Nat → Nat
  | n, 0 => n
  | n, i + 1 => ordinary (orbit n i)

theorem orbit_add (n i j : Nat) : orbit n (i + j) = orbit (orbit n j) i := by
  induction i with
  | zero => rw [Nat.zero_add]; rfl
  | succ i ih => rw [Nat.succ_add]; simp only [orbit, ih]

theorem orbit_pos (n : Nat) (hn : 0 < n) (i : Nat) : 0 < orbit n i := by
  induction i with
  | zero => exact hn
  | succ i ih =>
    change 0 < ordinary (orbit n i)
    unfold ordinary
    split <;> omega

def InjectiveOrbit (n : Nat) : Prop :=
  ∀ i j : Nat, orbit n i = orbit n j → i = j

/-- A predicate on a seed and a finite clock supplies an actual smaller iterate. -/
def DescentCertificate (cert : Nat → Nat → Prop) : Prop :=
  ∀ n k, 0 < n → cert n k →
    (∀ i < k, ∀ j < k, orbit n i = orbit n j → i = j) →
    ∃ i ≤ k, orbit n i < n

/-- The open premise asks for the certificate only on tails at their minimum. -/
def ForcedCertificate (cert : Nat → Nat → Prop) : Prop :=
  ∀ n, 1 < n → InjectiveOrbit n → (∀ i, n ≤ orbit n i) → ∃ k, cert n k

def CycleExclusion : Prop :=
  ∀ n k, 0 < n → 0 < k → orbit n k = n → n = 1 ∨ n = 2 ∨ n = 4

theorem exists_least_of_exists (p : Nat → Prop) (hex : ∃ n, p n) :
    ∃ m, p m ∧ ∀ n, p n → m ≤ n := by
  obtain ⟨a, ha⟩ := hex
  induction a using Nat.strongRecOn with
  | ind a ih =>
    by_cases h : ∃ n < a, p n
    · obtain ⟨n, hn, hpn⟩ := h
      exact ih n hn hpn
    · refine ⟨a, ha, fun n hpn => ?_⟩
      by_cases hn : n < a
      · exact False.elim (h ⟨n, hn, hpn⟩)
      · omega

theorem forced_iff_no_injective (cert : Nat → Nat → Prop) (hsound : DescentCertificate cert) :
    ForcedCertificate cert ↔ ∀ n, 0 < n → ¬ InjectiveOrbit n := by
  constructor
  · intro h n hn hinj
    obtain ⟨m, ⟨t, ht⟩, hlo⟩ :=
      exists_least_of_exists (fun m => ∃ t, orbit n t = m) ⟨n, 0, rfl⟩
    have hm : 0 < m := ht ▸ orbit_pos n hn t
    have hi : InjectiveOrbit m := by
      intro i j hij
      have he : orbit n (i + t) = orbit n (j + t) := by
        simpa only [orbit_add, ht] using hij
      have heq := hinj (i + t) (j + t) he
      omega
    have hmne : m ≠ 1 := by
      intro he
      have hcycle : orbit m 3 = orbit m 0 := by rw [he]; decide
      have hbad := hi 3 0 hcycle
      omega
    have hmin (i : Nat) : m ≤ orbit m i :=
      hlo _ ⟨i + t, by rw [orbit_add, ht]⟩
    obtain ⟨k, hk⟩ := h m (by omega) hi hmin
    obtain ⟨i, _, hd⟩ := hsound m k hm hk (fun a _ b _ he => hi a b he)
    have hlow := hmin i
    omega
  · intro h n hn hi _
    exact False.elim (h n (by omega) hi)

theorem collatz_of_certificate (cert : Nat → Nat → Prop) (hsound : DescentCertificate cert)
    (hcert : ForcedCertificate cert) (hcycles : CycleExclusion) :
    ∀ n, 0 < n → ∃ t, orbit n t = 1 := by
  intro n hn
  have hrepeat : ∃ a b, a < b ∧ orbit n a = orbit n b := by
    by_cases h : ∃ a b, a < b ∧ orbit n a = orbit n b
    · exact h
    · apply False.elim ((forced_iff_no_injective cert hsound).mp hcert n hn ?_)
      intro i j hij
      by_cases hlt : i < j
      · exact False.elim (h ⟨i, j, hlt, hij⟩)
      by_cases hgt : j < i
      · exact False.elim (h ⟨j, i, hgt, hij.symm⟩)
      omega
  obtain ⟨a, b, hab, heq⟩ := hrepeat
  have hperiod : orbit (orbit n a) (b - a) = orbit n a := by
    rw [← orbit_add, show b - a + a = b by omega, heq]
  rcases hcycles (orbit n a) (b - a) (orbit_pos n hn a) (by omega) hperiod with h | h | h
  · exact ⟨a, h⟩
  · refine ⟨1 + a, ?_⟩
    rw [orbit_add, h]
    decide
  · refine ⟨2 + a, ?_⟩
    rw [orbit_add, h]
    decide

#print axioms orbit_add
#print axioms orbit_pos
#print axioms exists_least_of_exists
#print axioms forced_iff_no_injective
#print axioms collatz_of_certificate

end CollatzHarmonicCriterion


/-!
# Integer odd-window arithmetic for Collatz

Ilakkuvaselvi Manoharan, Independent Researcher, Naperville, Illinois, USA.
ORCID: 0009-0008-8073-5416. OpenAI Codex assisted with the argument and Lean formalization.

This standalone file uses core Lean and defines the ordinary map with its parity test.
The small-orbit table adapts the source in Left to Solve PR 288015.
-/
set_option autoImplicit false
set_option maxRecDepth 8192
set_option exponentiation.threshold 1200

namespace CollatzWindowArithmetic

theorem sequence_envelope (M j : Nat) (y o : Nat → Nat)
    (h0 : o 0 = 0)
    (hstep : ∀ i < j,
      (o (i + 1) = o i ∧ 2 * y (i + 1) = y i) ∨
      (o (i + 1) = o i + 1 ∧ (2 * M) * y (i + 1) ≤ y i * (3 * M + 1))) :
    y j * (2 ^ j * M ^ o j) ≤ y 0 * (3 * M + 1) ^ o j := by
  induction j with
  | zero => simp [h0]
  | succ j ih =>
    have hprev := ih (fun i hi => hstep i (Nat.lt_trans hi (Nat.lt_succ_self j)))
    rcases hstep j (Nat.lt_succ_self j) with ⟨ho, he⟩ | ⟨ho, hw⟩
    · calc
        _ = (2 * y (j + 1)) * (2 ^ j * M ^ o j) := by
          rw [ho, Nat.pow_succ]; ac_rfl
        _ = y j * (2 ^ j * M ^ o j) := by rw [he]
        _ ≤ y 0 * (3 * M + 1) ^ o j := hprev
        _ = _ := by rw [ho]
    · calc
        _ = ((2 * M) * y (j + 1)) * (2 ^ j * M ^ o j) := by
          simp only [ho, Nat.pow_succ]
          ac_rfl
        _ ≤ (y j * (3 * M + 1)) * (2 ^ j * M ^ o j) := Nat.mul_le_mul_right _ hw
        _ = (3 * M + 1) * (y j * (2 ^ j * M ^ o j)) := by ac_rfl
        _ ≤ (3 * M + 1) * (y 0 * (3 * M + 1) ^ o j) := Nat.mul_le_mul_left _ hprev
        _ = _ := by rw [ho, Nat.pow_succ]; ac_rfl

theorem below_of_envelope {M p q k : Nat} {y o : Nat → Nat}
    (h0 : o 0 = 0)
    (hstep : ∀ i < q * k, M ≤ y i →
      (o (i + 1) = o i ∧ 2 * y (i + 1) = y i) ∨
      (o (i + 1) = o i + 1 ∧ (2 * M) * y (i + 1) ≤ y i * (3 * M + 1)))
    (hfactor : 2 * (3 * M + 1) ^ p ≤ 2 ^ q * M ^ p)
    (hsize : y 0 < M * 2 ^ k)
    (hodd : o (q * k) ≤ p * k) :
    ∃ j ≤ q * k, y j < M := by
  apply Classical.byContradiction
  intro h
  have hlarge : ∀ i ≤ q * k, M ≤ y i := by
    intro i hi
    exact Nat.le_of_not_gt (fun hm => h ⟨i, hi, hm⟩)
  let d := p * k - o (q * k)
  let C := 3 * M + 1
  have hsum : o (q * k) + d = p * k := by dsimp [d]; omega
  have hMC : M ≤ C := by dsimp [C]; omega
  have hbound : y (q * k) * (2 ^ (q * k) * M ^ o (q * k)) ≤ y 0 * C ^ o (q * k) :=
    sequence_envelope M (q * k) y o h0 (fun i hi => hstep i hi (hlarge i (Nat.le_of_lt hi)))
  have hpowM : M ^ d ≤ C ^ d := Nat.pow_le_pow_left hMC d
  have hfactorK := Nat.pow_le_pow_left hfactor k
  have hfactor' : 2 ^ k * C ^ (p * k) ≤ 2 ^ (q * k) * M ^ (p * k) := by
    simpa only [Nat.mul_pow, ← Nat.pow_mul] using hfactorK
  have hscaled : (2 ^ k * y (q * k)) * C ^ (p * k) ≤ y 0 * C ^ (p * k) := by
    calc
      _ = y (q * k) * (2 ^ k * C ^ (p * k)) := by ac_rfl
      _ ≤ y (q * k) * (2 ^ (q * k) * M ^ (p * k)) := Nat.mul_le_mul_left _ hfactor'
      _ = (y (q * k) * (2 ^ (q * k) * M ^ o (q * k))) * M ^ d := by
        rw [← hsum, Nat.pow_add]; ac_rfl
      _ ≤ (y 0 * C ^ o (q * k)) * M ^ d := Nat.mul_le_mul_right _ hbound
      _ ≤ (y 0 * C ^ o (q * k)) * C ^ d := Nat.mul_le_mul_left _ hpowM
      _ = _ := by rw [← hsum, Nat.pow_add]; ac_rfl
  have hCpos : 0 < C ^ (p * k) := Nat.pow_pos (by dsimp [C]; omega)
  have hy : 2 ^ k * y (q * k) ≤ y 0 := Nat.le_of_mul_le_mul_right hscaled hCpos
  have hMy : M ≤ y (q * k) := hlarge (q * k) (Nat.le_refl _)
  have hlo : M * 2 ^ k ≤ y 0 := by
    rw [Nat.mul_comm M (2 ^ k)]
    exact Nat.le_trans (Nat.mul_le_mul_left (2 ^ k) hMy) hy
  exact (Nat.not_lt_of_ge hlo) hsize

end CollatzWindowArithmetic

open CollatzWindowArithmetic

namespace CollatzOddArithmetic

def shortcut (x : Nat) : Nat :=
  if x % 2 = 0 then x / 2 else (3 * x + 1) / 2

def ordinary (x : Nat) : Nat :=
  if x % 2 = 0 then x / 2 else 3 * x + 1

def iterate (step : Nat → Nat) (x : Nat) : Nat → Nat
  | 0 => x
  | j + 1 => step (iterate step x j)

def oddCount (x : Nat) : Nat → Nat
  | 0 => 0
  | j + 1 => oddCount x j + (if iterate shortcut x j % 2 = 0 then 0 else 1)

theorem iterate_add (step : Nat → Nat) (x a b : Nat) :
    iterate step x (a + b) = iterate step (iterate step x a) b := by
  induction b with
  | zero => rfl
  | succ b ih =>
    change step (iterate step x (a + b)) = step (iterate step (iterate step x a) b)
    exact congrArg step ih

theorem ordinary_prefix (x j : Nat) :
    iterate ordinary x (j + oddCount x j) = iterate shortcut x j := by
  induction j with
  | zero => rfl
  | succ j ih =>
    let y := iterate shortcut x j
    by_cases hy : y % 2 = 0
    · have ht : j + 1 + oddCount x (j + 1) = (j + oddCount x j) + 1 := by
        change j + 1 + (oddCount x j + (if y % 2 = 0 then 0 else 1)) = _
        rw [if_pos hy]
        omega
      rw [ht, iterate_add, ih]
      change ordinary y = shortcut y
      simp [ordinary, shortcut, hy]
    · have he : (3 * y + 1) % 2 = 0 := by omega
      have ho : ordinary y = 3 * y + 1 := by simp [ordinary, hy]
      have ht : j + 1 + oddCount x (j + 1) = (j + oddCount x j) + 2 := by
        change j + 1 + (oddCount x j + (if y % 2 = 0 then 0 else 1)) = _
        rw [if_neg hy]
        omega
      rw [ht, iterate_add, ih]
      change ordinary (ordinary y) = shortcut y
      rw [ho]
      simp [ordinary, shortcut, he, hy]

private theorem step_estimate (M x j : Nat) (hM : M ≤ iterate shortcut x j) :
    (oddCount x (j + 1) = oddCount x j ∧
      2 * iterate shortcut x (j + 1) = iterate shortcut x j) ∨
    (oddCount x (j + 1) = oddCount x j + 1 ∧
      (2 * M) * iterate shortcut x (j + 1) ≤ iterate shortcut x j * (3 * M + 1)) := by
  let y := iterate shortcut x j
  by_cases hy : y % 2 = 0
  · left
    constructor
    · change oddCount x j + (if y % 2 = 0 then 0 else 1) = oddCount x j
      simp [hy]
    · change 2 * shortcut y = y
      simp only [shortcut, if_pos hy]
      omega
  · right
    constructor
    · change oddCount x j + (if y % 2 = 0 then 0 else 1) = oddCount x j + 1
      rw [if_neg hy]
    · change (2 * M) * shortcut y ≤ y * (3 * M + 1)
      have hs : 2 * shortcut y = 3 * y + 1 := by
        simp only [shortcut, if_neg hy]
        omega
      calc
        _ = M * (2 * shortcut y) := by ac_rfl
        _ = M * (3 * y + 1) := by rw [hs]
        _ = 3 * M * y + M := by simp only [Nat.mul_add, Nat.mul_one]; ac_rfl
        _ ≤ 3 * M * y + y := Nat.add_le_add_left hM _
        _ = _ := by simp only [Nat.mul_add, Nat.mul_one]; ac_rfl

/-- Pointwise integer orbit-product upper bound. -/
theorem shortcut_envelope (M x j : Nat) (hM : ∀ i < j, M ≤ iterate shortcut x i) :
    iterate shortcut x j * (2 ^ j * M ^ oddCount x j) ≤ x * (3 * M + 1) ^ oddCount x j :=
  sequence_envelope M j (iterate shortcut x) (oddCount x) rfl
    (fun i hi => step_estimate M x i (hM i hi))

set_option maxHeartbeats 0 in
/-- The exact ratio holds for the 1200-step block and the 756-odd quota. -/
theorem ratio_margin : 2 * (1501 : Nat) ^ 756 ≤ 2 ^ 1200 * 500 ^ 756 := by
  decide

private theorem ratio_margin_at (M : Nat) (hM : 500 ≤ M) :
    2 * (3 * M + 1) ^ 756 ≤ 2 ^ 1200 * M ^ 756 := by
  have hcross : 500 * (3 * M + 1) ≤ 1501 * M := by omega
  have hpow := Nat.pow_le_pow_left hcross 756
  have hscaled : (2 * (3 * M + 1) ^ 756) * 500 ^ 756 ≤
      (2 ^ 1200 * M ^ 756) * 500 ^ 756 := by
    calc
      _ = 2 * (500 * (3 * M + 1)) ^ 756 := by rw [Nat.mul_pow]; ac_rfl
      _ ≤ 2 * (1501 * M) ^ 756 := Nat.mul_le_mul_left _ hpow
      _ = (2 * 1501 ^ 756) * M ^ 756 := by rw [Nat.mul_pow, Nat.mul_assoc]
      _ ≤ (2 ^ 1200 * 500 ^ 756) * M ^ 756 := Nat.mul_le_mul_right _ ratio_margin
      _ = _ := by ac_rfl
  exact Nat.le_of_mul_le_mul_right hscaled (Nat.pow_pos (by decide))

theorem dyadic_window_forces_below {x k : Nat}
    (hsize : x < 500 * 2 ^ k) (hodd : oddCount x (1200 * k) ≤ 756 * k) :
    ∃ j ≤ 1200 * k, iterate shortcut x j < 500 :=
  below_of_envelope (y := iterate shortcut x) (o := oddCount x) (M := 500)
    (p := 756) (q := 1200) (k := k) rfl (fun i _ hi => step_estimate 500 x i hi)
    ratio_margin hsize hodd

/-- Any nonempty window meeting the quota certifies strict descent from a seed at least 500. -/
theorem positive_window_forces_descent {x k : Nat}
    (hx : 500 ≤ x) (hk : 0 < k) (hodd : oddCount x (1200 * k) ≤ 756 * k) :
    ∃ j ≤ 1200 * k, iterate shortcut x j < x := by
  have hp : 1 < (2 : Nat) ^ k := Nat.one_lt_pow (by omega : k ≠ 0) (by decide : 1 < (2 : Nat))
  have hsize : x < x * 2 ^ k := by
    simpa using Nat.mul_lt_mul_of_pos_left hp (by omega : 0 < x)
  exact below_of_envelope (y := iterate shortcut x) (o := oddCount x) (M := x)
    (p := 756) (q := 1200) (k := k) rfl (fun i _ hi => step_estimate x x i hi)
    (ratio_margin_at x hx) hsize hodd

private theorem shortcut_iterate_pos (x j : Nat) (hx : 0 < x) : 0 < iterate shortcut x j := by
  induction j with
  | zero => exact hx
  | succ j ih =>
    change 0 < shortcut (iterate shortcut x j)
    simp only [shortcut]
    split <;> omega

private theorem oddCount_le (x j : Nat) : oddCount x j ≤ j := by
  induction j with
  | zero => exact Nat.le_refl _
  | succ j ih =>
    simp only [oddCount]
    split <;> omega


end CollatzOddArithmetic

namespace CollatzSmallOrbit
def shortcut (n : Nat) : Nat :=
  if n % 2 = 0 then n / 2 else (3 * n + 1) / 2

def iterate (n : Nat) : Nat → Nat
  | 0 => n
  | t + 1 => shortcut (iterate n t)

theorem ratio_margin : (3 : Nat) ^ 63 * 1000 ^ 100 < 2 ^ 100 * 999 ^ 100 := by
  decide

theorem multiplicative_margin : (1501 : Nat) ^ 63 < 2 ^ 100 * 500 ^ 63 := by
  decide

private def at128 (n : Nat) : Bool :=
  let last := iterate n 128
  last == 1 || last == 2

set_option maxRecDepth 4096 in
set_option maxHeartbeats 0 in
private theorem checked_table : (List.range 499).all (fun n => at128 (n + 1)) = true := by
  decide

/-- Every positive seed below 500 visits 1 within 129 shortcut steps. -/
theorem hits_one_below_500 (n : Nat) (hn : 0 < n) (hbound : n < 500) :
    ∃ t ≤ 129, iterate n t = 1 := by
  cases n with
  | zero => exact (Nat.lt_irrefl 0 hn).elim
  | succ n =>
    have hmem : n ∈ List.range 499 := List.mem_range.mpr (Nat.lt_of_succ_lt_succ hbound)
    have hend : iterate (n + 1) 128 = 1 ∨ iterate (n + 1) 128 = 2 := by
      simpa [at128] using List.all_eq_true.mp checked_table n hmem
    rcases hend with h | h
    · exact ⟨128, by decide, h⟩
    · refine ⟨129, Nat.le_refl _, ?_⟩
      change shortcut (iterate (n + 1) 128) = 1
      rw [h]
      decide

end CollatzSmallOrbit

namespace CollatzOddArithmetic

private theorem matches_prior_shortcut_iterate (x j : Nat) :
    iterate shortcut x j = CollatzSmallOrbit.iterate x j := by
  induction j with
  | zero => rfl
  | succ j ih =>
    change shortcut (iterate shortcut x j) =
      CollatzSmallOrbit.shortcut (CollatzSmallOrbit.iterate x j)
    exact congrArg shortcut ih

theorem shortcut_hits_one_below_500 (x : Nat) (hx : 0 < x) (hbound : x < 500) :
    ∃ j ≤ 129, iterate shortcut x j = 1 := by
  obtain ⟨j, hj, hit⟩ := CollatzSmallOrbit.hits_one_below_500 x hx hbound
  exact ⟨j, hj, (matches_prior_shortcut_iterate x j).trans hit⟩

theorem dyadic_window_hits_one_by {x k : Nat} (hx : 0 < x)
    (hsize : x < 500 * 2 ^ k) (hodd : oddCount x (1200 * k) ≤ 756 * k) :
    ∃ m ≤ 2400 * k + 258, iterate ordinary x m = 1 := by
  obtain ⟨j, hjtime, hj⟩ := dyadic_window_forces_below hsize hodd
  obtain ⟨t, httime, ht⟩ := shortcut_hits_one_below_500 _ (shortcut_iterate_pos x j hx) hj
  refine ⟨(j + t) + oddCount x (j + t), ?_, ?_⟩
  · have hc := oddCount_le x (j + t)
    omega
  · rw [ordinary_prefix, iterate_add, ht]

/-- A sufficient parity condition for the ordinary map on all positive seeds. -/
def PositiveOddWindow : Prop :=
  ∀ x : Nat, 500 ≤ x → ∃ k : Nat, 0 < k ∧ oddCount x (1200 * k) ≤ 756 * k

theorem ordinary_hits_one_of_window (h : PositiveOddWindow) :
    ∀ x : Nat, 0 < x → ∃ m : Nat, iterate ordinary x m = 1 := by
  intro x
  induction x using Nat.strongRecOn with
  | ind x ih =>
    intro hx
    by_cases hsmall : x < 500
    · obtain ⟨t, _, ht⟩ := shortcut_hits_one_below_500 x hx hsmall
      exact ⟨t + oddCount x t, (ordinary_prefix x t).trans ht⟩
    · obtain ⟨k, hk, hodd⟩ := h x (by omega)
      obtain ⟨j, _, hj⟩ := positive_window_forces_descent (by omega) hk hodd
      obtain ⟨t, ht⟩ := ih (iterate shortcut x j) hj (shortcut_iterate_pos x j hx)
      exact ⟨(j + oddCount x j) + t, by rw [iterate_add, ordinary_prefix, ht]⟩

end CollatzOddArithmetic



#print axioms CollatzWindowArithmetic.sequence_envelope
#print axioms CollatzWindowArithmetic.below_of_envelope
#print axioms CollatzOddArithmetic.ordinary_prefix
#print axioms CollatzOddArithmetic.shortcut_envelope
#print axioms CollatzOddArithmetic.ratio_margin
#print axioms CollatzOddArithmetic.dyadic_window_forces_below
#print axioms CollatzOddArithmetic.positive_window_forces_descent
#print axioms CollatzOddArithmetic.shortcut_hits_one_below_500
#print axioms CollatzOddArithmetic.dyadic_window_hits_one_by
#print axioms CollatzOddArithmetic.ordinary_hits_one_of_window
