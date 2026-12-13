import Init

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
