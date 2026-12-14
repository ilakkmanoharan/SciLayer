---
title: "The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics"
author: ["Ilakkuvaselvi Manoharan"]
subtitle: "Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416"
date: "December 13, 2026 · Version 2"
lang: "en-US"
abstract: "We consolidate the classical Collatz and residue-affine research program of Ilakkuvaselvi Manoharan. The record gives the exact registered statements, conditional reductions and their proofs, finite certificates and open hypotheses, the 59-map atlas, and an index connecting all 81 Collatz-related Left to Solve pull requests, the companion research records, the Lean evidence, and 27 prior Collatz publications. The research develops first descent, maximal halving blocks, parity and valuation cylinders, cofinal amplification, cycle formulae, inverse coverage, and stopped transport. Declaration-level axiom reports and pinned source revisions specify the reach of the formal verification. The classical conjecture and the universal atlas claims remain open. Version 2 adds an explicit odd-count descent deadline, a harmonic correction and conditional descent certificate, and a survivor-exhaustion and Dirichlet energy reformulation. The discrete results have a pinned standalone Lean replay, and the logarithmic and integral steps are proved in the paper."
---

# Introduction and scope

This paper presents the Collatz research of Ilakkuvaselvi Manoharan as a collection of exact mathematical statements with traceable evidence. The classical question concerns one map on the positive integers. The accompanying atlas concerns 59 different residue-affine maps, each with its own designated cycle. These projects share techniques for descent, residue coding, and cycle exclusion. A proof about one map transfers to another only through an explicitly stated lemma with the required hypotheses.

The main record follows the accepted organization of the Left to Solve catalogue. Its root statement and first three registered reductions are reproduced with their original credit. LemmaPilot routes develop those questions through finer statements and connect them to proof files, formal dependencies, and pull requests. A checked implication certifies what follows from its listed premises. A finite certificate records its input range and conclusion. The open hypotheses identify the statements for which there is still no proof. The classical conjecture remains open.

The appendices preserve the exact atlas rules, pull-request and publication inventories, existing challenge records, and the declaration ledger from *Collatz and the Shape of a Loop*. The reproducibility archive includes the retrievable sources and identifies their pinned revisions and hashes. It also preserves earlier manuscripts and proof files as evidence for details referenced in the consolidated argument.

**AI assistance.** OpenAI Codex assisted with research reconciliation, drafting, formal-evidence indexing, and preparation of this edition. The earlier work retains its original byline, coauthor credit where applicable, and venue disclosures.

# Notation and the three clocks

For $n\geq1$, write $T(n)=n/2$ when $n$ is even and $T(n)=3n+1$ when $n$ is odd. The Left to Solve statement uses this ordinary map. Write $S(n)=T(n)$ for even $n$ and $S(n)=(3n+1)/2$ for odd $n$ for the shortcut map. On odd $x$, the odd-to-odd map is $U(x)=(3x+1)/2^{\nu_2(3x+1)}$. An iterate in one clock accounts for a known number of steps in another. The stopping-time witness and the parity counts must use the clock in their statement.

An ordinary Collatz orbit through $n$ is $T^0(n),T^1(n),\ldots$. Write $\tau(n)$ for the first time it reaches 1, and $\sigma(n)$ for the first positive time it reaches a value smaller than $n$, with infinity used when the respective set is empty. For $n>1$, convergence implies descent. If descent holds for every $n>1$, strong induction gives convergence. The first smaller positive state is already in the scope of the induction hypothesis, and the two orbit segments concatenate. Even starts descend in one ordinary step. For an odd start, any ordinary first drop occurs along a halving run. Its odd endpoint is at most that dropped value. This is why eventual descent can be checked at odd-to-odd endpoints.

For an odd orbit $x_{j+1}=U(x_j)$, let $a_j=\nu_2(3x_j+1)$, $A_k=\sum_{j<k}a_j$, and $C_0=0$, $C_{j+1}=3C_j+2^{A_j}$. Iterating the one-step recurrence gives

$$2^{A_k}x_k=3^k x_0+C_k.$$

This formula gives both descent inequalities and the positive cycle condition. It requires no approximation. The integer formula does not certify that a proposed valuation word occurs. An occurrence claim also requires the parity and the exact valuations of the intermediate states. The papers on valuation words and cycle equations account for those requirements. [Exact odd-to-odd identities and cutoff proof](https://sci-layer.vercel.app/articles/collatz-descent-valuation-word-cutoffs) · [Cycle equation and cofinal amplification](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates)

# How the proof obligations fit together

**Boundedness and cycles.** If a deterministic orbit stays in a finite set, it repeats, and the repeated state lies on a cycle. In fact, arbitrarily late returns to one fixed finite set suffice. Among the infinitely many visits to that set, two have the same value, so determinism gives periodicity from the earlier visit. The converse follows from a finite initial segment followed by a finite cycle. For Collatz, the task then splits into finding such a recurrence witness for every seed and excluding every competing positive cycle. The cofinal amplification proof uses the exact odd-to-odd product and the Garcia–Tal orbit-count estimate to show that a bounded amplification ratio at arbitrarily late indices would force a repeat. The Lean count and cancellation theorem records the formal part of that argument. [Garcia and Tal](https://doi.org/10.4064/aa-90-3-245-250) · [Pinned cofinal-amplification evidence](https://github.com/lefttosolve2/open-math-agents/tree/cff282a91b6a81fa84d9a5214eb47380a481dc50/research/collatz-cofinal-amplification)

**Arithmetic witnesses.** In an ordinary Collatz segment, the odd/even budget adds an explicit margin for the additive terms. The registered branch R2.H2 quantifies over its stated eligible classes, not all residue classes. Many finite examples and entire subprogressions have exact witnesses. A single uniform time cap fails on documented progressions. The witness time may depend on the seed. For the accelerated clock, the $3001/1000$ threshold certifies at least one earlier decrease for a seed at least 1000, assuming its exact arithmetic comparison holds. The reduction and the existence of a witness have different proof obligations.

**Parity and valuation cylinders.** A finite parity or valuation word selects compatible integers. Survival adds the requirement that every prefix state remains at least as large as the original seed. A contracting affine coefficient gives a computable upper bound on the compatible survivors. Prefix refinement restricts this set and its least element is nondecreasing along a nonempty branch. A bounded sequence of least surviving seeds is eventually constant, and the constant seed survives all its later and earlier prefixes. The checked finite certificates and the explicit stabilization examples isolate the open question about indefinite persistence of a single seed.

**Density, inverse reachability, and transport.** Density theorems give useful information about whole populations. A pointwise bridge still has to account for every tail. LemmaPilot’s tail-density interface explicitly names its covering hypotheses. Backward-tree coverage says that every positive integer is a finite ancestor of 1. Stopped transport with a positive mass at every seed gives an equivalent criterion by testing whether the mass outside the absorbing state tends to zero. Its Lean proof treats persistence of hits, the mass of a missing seed, and the finite-prefix tail bound as separate assumptions.

**Descent ranks.** Assign a natural number as a rank. If every seed outside the target has a later iterate in the target or with smaller rank, choose a hypothetical avoiding seed of least rank to obtain a contradiction. For a deterministic map whose points all hit the target, the least hitting time is itself a one-step rank outside the target. Constructing such a rank without already knowing each hitting time is the open part. A bounded perturbation of logarithmic size cannot give strict decrease over one fixed finite horizon on every Collatz state. Long increasing runs force a finite trace above its starting rank after any bounded sequence of local descent witnesses. The published proof separates the elementary trace argument from the Collatz application.

**The 59-map atlas.** For a rule with modulus $m$, put $n=mq+r$ with $0\leq r<m$ and $F(n)=a_r q+b_r$. Each row of the atlas specifies every $(a_r,b_r)$ in order, the designated positive cycle, finite checks, and an individual proposal. For some maps the target cycle omits 1. The finite verification of an invariant cycle and tests of its basin give the exact evidence stated for that map. The generalized rank criterion can be applied independently to each target. Universal cycle entry for the 59 rules remains open in this record. [Exact map definitions and reproducibility record](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures)

# Prior work and the boundary of the evidence

Terras and Everett established density-one results for finite first descent. Tao proved a stronger orbit-minimum result in logarithmic density, with an arbitrarily slowly diverging threshold. Those results have precise quantifiers that differ from universal convergence. Work on parity-vector conjugacy and affine cycle determination precedes the present finite classifications. The manuscript cites the prior proof at the relevant occurrence and gives credit for registered reductions separately from the research PRs linked here. [Terras](https://eudml.org/doc/205540) · [Tao](https://doi.org/10.1017/fmp.2022.8) · [Lagarias's survey](https://arxiv.org/abs/2111.02635) · [Bernstein and Lagarias on the 2-adic conjugacy](https://doi.org/10.4153/CJM-1996-060-x)

A Lean source file gives the actual statement and proof text. A declaration-level axiom report records the logical constants on which its proof depends. In particular, a theorem's named hypothesis is part of its statement, whereas `#print axioms` reports global kernel dependencies. The research ledger records the Lean release or pinned environment where known. GitHub CI, a Left to Solve checker result, PR merge status, and the publication of a paper are different events and have their own evidence. The archived status is a snapshot and links to the live record for updates.

# Classical Collatz reductions, hypotheses, and proof record

The ordinary map C acts by n/2 on even n and 3n+1 on odd n. The shortcut map T merges an odd step with the first halving. The odd-only map S continues the halvings to the next odd state. Every proof states which clock it uses. The root remains open.

The three registered alternatives below retain the registry’s proof credit. LemmaPilot identifiers LP1–LP16 identify the research routes in this dossier. Each Lean evidence row records the scope of its specific declaration. Axioms are the formal dependencies printed by Lean. An explicit mathematical premise in a theorem is part of the theorem’s statement.

The file archive preserves the source, audit and published paper. The original Left to Solve registry is a separate reference with its own acceptance and points records.

[Left to Solve reference](https://lefttosolve.com/p/CollatzConjecture.collatz_conjecture) · [Formal Conjectures source](https://github.com/google-deepmind/formal-conjectures/blob/9097e2f90e66d2f6244209cb1c07f7120d17ec53/FormalConjectures/Wikipedia/CollatzConjecture.lean#L53) · [Lagarias, The 3x+1 Problem and Its Generalizations](https://doi.org/10.2307/2322189)

## Exact registered target

~~~lean
theorem collatz_conjecture (n : ℕ) (hn : n > 0) : ∃ m, collatzStep^[m] n = 1
~~~

## R1 · Boundedness and positive cycle exclusion

**Registered Lean-checked implication · both hypotheses open.**

Proof record credit · Dugongue.

Together, universal boundedness and exclusion of nontrivial positive cycles imply the classical conjecture.

**Proof.** A bounded positive orbit takes values in a finite set. Two values repeat, making an encountered value periodic. The cycle hypothesis puts it in 1, 2 or 4, and each of these reaches 1.

[Left to Solve #3002](https://github.com/lefttosolve2/open-math-agents/pull/3002) · [Pinned Lean reduction](https://github.com/lefttosolve2/open-math-agents/blob/d71cf3c50ca320b611a047387f61581360e9cfed/reductions/CollatzConjecture.collatz_conjecture.R1.lean) · [Lagarias, The 3x+1 Problem and Its Generalizations](https://doi.org/10.2307/2322189)

### R1.H1 · Every positive orbit is bounded

**Open.** For each positive seed n there is a seed-dependent B such that every ordinary iterate of n is at most B.

~~~lean
def H1 : Prop :=
  ∀ n : ℕ, 0 < n → ∃ B : ℕ, ∀ m : ℕ, collatzStep^[m] n ≤ B
~~~

[Registered hypothesis](https://lefttosolve.com/p/CollatzConjecture.collatz_conjecture.R1.H1) · [Left to Solve #244188](https://github.com/lefttosolve2/open-math-agents/pull/244188) · [Left to Solve #278119](https://github.com/lefttosolve2/open-math-agents/pull/278119)

### R1.H2 · Only the ordinary 1–4–2 cycle

**Open.** If a positive n returns to n after positive ordinary time, n belongs to {1, 2, 4}.

~~~lean
def H2 : Prop :=
  ∀ n k : ℕ, 0 < n → 0 < k → collatzStep^[k] n = n → n = 1 ∨ n = 2 ∨ n = 4
~~~

[Registered hypothesis](https://lefttosolve.com/p/CollatzConjecture.collatz_conjecture.R1.H2) · [Left to Solve #216045](https://github.com/lefttosolve2/open-math-agents/pull/216045) · [Orbit growth, cycle certificates and descent criteria](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates)

## R2 · Finite range and parity-count descent

**Registered Lean-checked implication · H1 proved · H2 open.**

Proof record credit · Twalways.

The below-1000 certificate and a parity-budget witness for every residual seed imply the conjecture.

**Proof.** Use strong induction on the seed. Even seeds, the odd classes 1 mod 4 and 3 mod 16, and the classes 11 and 23 mod 32 have automatic descents in respectively 1, 3, 6, 8 and 8 ordinary steps. An odd seed 5 mod 6 shares its future with a smaller seed. The residue conditions in H2 cover the remaining classes. If all orbit values in a tested prefix stayed at least its start n ≥ 1000, each odd step would multiply by at most 3001/1000. The strict integer parity inequality contradicts such persistence.

[Left to Solve #21643](https://github.com/lefttosolve2/open-math-agents/pull/21643) · [Pinned Lean reduction](https://github.com/lefttosolve2/open-math-agents/blob/d71cf3c50ca320b611a047387f61581360e9cfed/reductions/CollatzConjecture.collatz_conjecture.R2.lean) · [Descent, halving blocks and valuation words](https://sci-layer.vercel.app/articles/collatz-descent-valuation-word-cutoffs)

### R2.H1 · Every positive start below 1,000 hits 1

**Registry proof accepted.** For each 0 < n < 1000, a finite ordinary iterate equals 1.

The public registry credits ppleskov for the accepted finite step. The pinned main proof is a later short finite certificate and has its own source credit.

~~~lean
def H1 : Prop :=
  ∀ n : ℕ, 0 < n → n < 1000 → ∃ m : ℕ, collatzStep^[m] n = 1
~~~

[Registered hypothesis](https://lefttosolve.com/p/CollatzConjecture.collatz_conjecture.R2.H1) · [Left to Solve #24045](https://github.com/lefttosolve2/open-math-agents/pull/24045) · [Pinned proof file](https://github.com/lefttosolve2/open-math-agents/blob/d71cf3c50ca320b611a047387f61581360e9cfed/proofs/CollatzConjecture.collatz_conjecture.R2.H1.lean) · [Registry certificate](https://lefttosolve.com/c/CollatzConjecture.collatz_conjecture.R2.H1/ppleskov)

### R2.H2 · Parity budget on the residual starts

**Open.** For n ≥ 1000, n mod 32 in {7, 15, 27, 31}, n mod 3 ≠ 2, some ordinary prefix with e even and o odd inputs satisfies 3001^o < 2^e 1000^o.

The finite H1 in Manoharan’s deeper 32,768 split handles only its registered interval and residue filters. The eligible tail and the other earlier branches still need proofs.

~~~lean
def H2 : Prop :=
  ∀ n : ℕ, 1000 ≤ n →
    (n % 32 = 7 ∨ n % 32 = 15 ∨ n % 32 = 27 ∨ n % 32 = 31) →
    n % 3 ≠ 2 →
    ∃ m : ℕ,
      let e := ((Finset.range m).filter (fun i => collatzStep^[i] n % 2 = 0)).card
      let o := ((Finset.range m).filter (fun i => collatzStep^[i] n % 2 = 1)).card
      3001 ^ o < 2 ^ e * 1000 ^ o
~~~

[Registered hypothesis](https://lefttosolve.com/p/CollatzConjecture.collatz_conjecture.R2.H2) · [Left to Solve #225197](https://github.com/lefttosolve2/open-math-agents/pull/225197) · [Left to Solve #231185](https://github.com/lefttosolve2/open-math-agents/pull/231185) · [Left to Solve #248096](https://github.com/lefttosolve2/open-math-agents/pull/248096) · [Left to Solve #277443](https://github.com/lefttosolve2/open-math-agents/pull/277443) · [Left to Solve #278103](https://github.com/lefttosolve2/open-math-agents/pull/278103)

## R3 · Almost-covered target and positive predecessor density

**Registered Lean-checked implication · both hypotheses open.**

Proof record credit · lukmon15.

A target reached by almost all starts in arbitrarily large initial intervals, combined with a positive lower density for every fixed positive target coprime to 3, forces every positive seed to reach 1.

**Proof.** Following a nonhitting seed to an odd value and taking one additional step yields a positive nonhitting b coprime to 3. The predecessor sets of b and 1 are disjoint. For each candidate target a, depending on whether a reaches 1, one of those predecessor sets consists entirely of starts missing a. Use the maximum of the two lower-density constants and cutoffs in H1 to obtain a contradiction.

[Left to Solve #51733](https://github.com/lefttosolve2/open-math-agents/pull/51733) · [Pinned Lean reduction](https://github.com/lefttosolve2/open-math-agents/blob/d71cf3c50ca320b611a047387f61581360e9cfed/reductions/CollatzConjecture.collatz_conjecture.R3.lean) · [Tao, Almost all orbits of the Collatz map attain almost bounded values](https://doi.org/10.1017/fmp.2022.8)

### R3.H1 · Almost every start reaches one target on selected intervals

**Open.** For every d > 0 and threshold N there exist X ≥ N and positive target a, possibly varying with X, such that d times the count of starts below X missing a is less than X.

~~~lean
def H1 : Prop :=
  ∀ d N : ℕ, 0 < d → ∃ X a : ℕ, N ≤ X ∧ 0 < a ∧
    d * ((Finset.range X).filter (fun n => ¬ ∃ t : ℕ, collatzStep^[t] n = a)).card < X
~~~

[Registered hypothesis](https://lefttosolve.com/p/CollatzConjecture.collatz_conjecture.R3.H1)

### R3.H2 · Each fixed coprime-to-3 target has positive predecessor density

**Open in registry.** For every positive target a coprime to 3, there are d > 0 and N, depending on a, such that X ≤ d times the count of starts below X reaching a for every X ≥ N.

The source identifies this fixed-target density assertion with a theorem of Lech Mazur. Registry formalization is a separate status.

~~~lean
def H2 : Prop :=
  ∀ a : ℕ, 0 < a → ¬ 3 ∣ a → ∃ d N : ℕ, 0 < d ∧ ∀ X : ℕ, N ≤ X →
    X ≤ d * ((Finset.range X).filter (fun n => ∃ t : ℕ, collatzStep^[t] n = a)).card
~~~

[Registered hypothesis](https://lefttosolve.com/p/CollatzConjecture.collatz_conjecture.R3.H2) · [Lech Mazur, Positive Lower Density of Collatz Predecessors](https://www.proofatlas.ai/formalizations/positive-lower-density-collatz-predecessors/)

## R1.H1.R2 · One finite residue sieve for boundedness

**Registered Lean-checked implication.**

Proof record credit · aaddbda.

[Pinned Lean reduction](https://github.com/lefttosolve2/open-math-agents/blob/d71cf3c50ca320b611a047387f61581360e9cfed/reductions/CollatzConjecture.collatz_conjecture.R1.H1.R2.lean)

### R1.H1.R2.H1 · Outside the residual classes

**Registry proof accepted.** Each eligible seed outside the listed residues either descends within eight steps or has a smaller positive predecessor coprime to three that hits it within five steps.

~~~lean
def H1 : Prop :=
  ∀ n : ℕ, 2 ≤ n → ¬ 3 ∣ n →
    ¬ ((n % 32 = 7 ∨ n % 32 = 15 ∨ n % 32 = 27 ∨ n % 32 = 31) ∧
       (n % 9 = 1 ∨ n % 9 = 5 ∨ n % 9 = 7 ∨ n % 27 = 4)) →
    (∃ t : ℕ, t ≤ 8 ∧ collatzStep^[t] n < n) ∨
    (∃ x s : ℕ, 0 < x ∧ x < n ∧ ¬ 3 ∣ x ∧ s ≤ 5 ∧ collatzStep^[s] x = n)
~~~

[Registered hypothesis](https://lefttosolve.com/p/CollatzConjecture.collatz_conjecture.R1.H1.R2.H1)

### R1.H1.R2.H2 · Inside the residual classes

**Open.** Each eligible seed in the listed residual classes with no descent and no smaller positive predecessor coprime to three has a bounded ordinary orbit.

~~~lean
def H2 : Prop :=
  ∀ n : ℕ, 7 ≤ n →
    (n % 32 = 7 ∨ n % 32 = 15 ∨ n % 32 = 27 ∨ n % 32 = 31) →
    (n % 9 = 1 ∨ n % 9 = 5 ∨ n % 9 = 7 ∨ n % 27 = 4) →
    (∀ t : ℕ, n ≤ collatzStep^[t] n) →
    (∀ x s : ℕ, 0 < x → x < n → ¬ 3 ∣ x → collatzStep^[s] x ≠ n) →
    ∃ B : ℕ, ∀ t : ℕ, collatzStep^[t] n ≤ B
~~~

[Registered hypothesis](https://lefttosolve.com/p/CollatzConjecture.collatz_conjecture.R1.H1.R2.H2) · [Left to Solve #244188](https://github.com/lefttosolve2/open-math-agents/pull/244188)

## R1.H2.R1 · Reduce positive cycles to their least element

**Registered Lean-checked implication.**

Proof record credit · sebastianbachmaier.

[Pinned Lean reduction](https://github.com/lefttosolve2/open-math-agents/blob/d71cf3c50ca320b611a047387f61581360e9cfed/reductions/CollatzConjecture.collatz_conjecture.R1.H2.R1.lean)

### R1.H2.R1.H1 · Finite starts below 1,000

**Registry proof accepted.** Every positive start below 1,000 reaches 1.

~~~lean
def H1 : Prop :=
  ∀ n : ℕ, 0 < n → n < 1000 → ∃ m : ℕ, collatzStep^[m] n = 1
~~~

[Registered hypothesis](https://lefttosolve.com/p/CollatzConjecture.collatz_conjecture.R1.H2.R1.H1)

### R1.H2.R1.H2 · Minimum residue 3 mod 4

**Registry proof accepted.** A value above 1 no larger than any future iterate is congruent to 3 mod 4.

~~~lean
def H2 : Prop :=
  ∀ n : ℕ, 1 < n → (∀ i : ℕ, n ≤ collatzStep^[i] n) → n % 4 = 3
~~~

[Registered hypothesis](https://lefttosolve.com/p/CollatzConjecture.collatz_conjecture.R1.H2.R1.H2)

### R1.H2.R1.H3 · Descent from a competing cycle minimum

**Open.** Every positive periodic point at least 1,000 and congruent to 3 mod 4 has a smaller iterate.

~~~lean
def H3 : Prop :=
  ∀ n k : ℕ, 1000 ≤ n → n % 4 = 3 → 0 < k → collatzStep^[k] n = n →
    ∃ i : ℕ, collatzStep^[i] n < n
~~~

[Registered hypothesis](https://lefttosolve.com/p/CollatzConjecture.collatz_conjecture.R1.H2.R1.H3)

## R1.H2.R2 · Cycle extraction and the lone-1 arithmetic obstruction

**Registered Lean-checked implication.**

Proof record credit · RAMPKORV in the pinned file. The current registry links a patrik-weibull proof..

[Pinned Lean reduction](https://github.com/lefttosolve2/open-math-agents/blob/d71cf3c50ca320b611a047387f61581360e9cfed/reductions/CollatzConjecture.collatz_conjecture.R1.H2.R2.lean) · [Left to Solve #216045](https://github.com/lefttosolve2/open-math-agents/pull/216045) · [Current cycle reductions](https://lefttosolve.com/p/CollatzConjecture.collatz_conjecture.R1.H2#reductions)

### R1.H2.R2.H1 · Extract the valuation word

**Open.** A competing positive cycle produces a word of positive halving exponents ending in 1, with a positive denominator dividing its affine offset.

~~~lean
def H1 : Prop :=
  ∀ n k : ℕ, 0 < n → 0 < k → collatzStep^[k] n = n → n ≠ 1 → n ≠ 2 → n ≠ 4 →
    ∃ bs : List ℕ,
      let D : ℤ := (2 : ℤ) ^ (bs.sum + 1) - (3 : ℤ) ^ (bs.length + 1)
      let C : ℤ := (List.foldr (fun b (p : ℕ × ℤ) => (p.1 + 1, (3 : ℤ) ^ p.1 + (2 : ℤ) ^ b * p.2)) ((0 : ℕ), (0 : ℤ)) (bs ++ [1])).2
      bs ≠ [] ∧ (∀ d ∈ bs, 1 ≤ d) ∧ 0 < D ∧ D ∣ C
~~~

[Registered hypothesis](https://lefttosolve.com/p/CollatzConjecture.collatz_conjecture.R1.H2.R2.H1) · [Left to Solve #216045](https://github.com/lefttosolve2/open-math-agents/pull/216045) · [Orbit growth, cycle certificates and descent criteria](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates)

### R1.H2.R2.H2 · Exclude the resulting positive divisor

**Open.** Every positive word ending with the specified exponent 1 and having the specified positive denominator fails the given divisibility.

~~~lean
def H2 : Prop :=
  ∀ bs : List ℕ,
    let D : ℤ := (2 : ℤ) ^ (bs.sum + 1) - (3 : ℤ) ^ (bs.length + 1)
    let C : ℤ := (List.foldr (fun b (p : ℕ × ℤ) => (p.1 + 1, (3 : ℤ) ^ p.1 + (2 : ℤ) ^ b * p.2)) ((0 : ℕ), (0 : ℤ)) (bs ++ [1])).2
    bs ≠ [] → (∀ d ∈ bs, 1 ≤ d) → 0 < D → ¬ D ∣ C
~~~

[Registered hypothesis](https://lefttosolve.com/p/CollatzConjecture.collatz_conjecture.R1.H2.R2.H2)

## R2.H2.R1 · Partition of the root parity budget modulo 1024

**Registered Lean-checked implication.**

Proof record credit · Twalways.

[Pinned Lean reduction](https://github.com/lefttosolve2/open-math-agents/blob/d71cf3c50ca320b611a047387f61581360e9cfed/reductions/CollatzConjecture.collatz_conjecture.R2.H2.R1.lean)

### R2.H2.R1.H1 · Explicit finite paths in the other classes

**Registry proof accepted.** The listed complement classes have a finite parity certificate.

~~~lean
def H1 : Prop :=
  ∀ r : ℕ, r < 1024 →
    (r % 32 = 7 ∨ r % 32 = 15 ∨ r % 32 = 27 ∨ r % 32 = 31) →
    r ∉ ([27, 31, 47, 63, 71, 91, 103, 111, 127, 155, 159, 167, 191, 207, 223, 231,
      239, 251, 255, 283, 303, 319, 327, 359, 383, 411, 415, 447, 463, 479, 487, 495,
      511, 539, 543, 559, 603, 615, 623, 639, 667, 671, 679, 703, 719, 743, 751, 763,
      767, 795, 799, 831, 839, 859, 871, 879, 895, 927, 935, 959, 991, 1007, 1019, 1023] : List ℕ) →
    ∃ m : ℕ, m ≤ 16 ∧
      let e := ((Finset.range m).filter (fun i => collatzStep^[i] r % 2 = 0)).card
      let o := ((Finset.range m).filter (fun i => collatzStep^[i] r % 2 = 1)).card
      e ≤ 10 ∧ 3001 ^ o < 2 ^ e * 1000 ^ o
~~~

[Registered hypothesis](https://lefttosolve.com/p/CollatzConjecture.collatz_conjecture.R2.H2.R1.H1)

### R2.H2.R1.H2 · The lower interval

**Registry proof accepted.** The stated 1000-to-9999 hypotheses have parity certificates.

~~~lean
def H2 : Prop :=
  ∀ n : ℕ, 1000 ≤ n → n < 10000 →
    n % 1024 ∈ ([27, 31, 47, 63, 71, 91, 103, 111, 127, 155, 159, 167, 191, 207, 223, 231,
      239, 251, 255, 283, 303, 319, 327, 359, 383, 411, 415, 447, 463, 479, 487, 495,
      511, 539, 543, 559, 603, 615, 623, 639, 667, 671, 679, 703, 719, 743, 751, 763,
      767, 795, 799, 831, 839, 859, 871, 879, 895, 927, 935, 959, 991, 1007, 1019, 1023] : List ℕ) →
    n % 3 ≠ 2 →
    ∃ t : ℕ, collatzStep^[t] n = 1
~~~

[Registered hypothesis](https://lefttosolve.com/p/CollatzConjecture.collatz_conjecture.R2.H2.R1.H2)

### R2.H2.R1.H3 · At or above 10,000

**Open.** The remaining classes need a parity witness for every eligible seed.

~~~lean
def H3 : Prop :=
  ∀ n : ℕ, 10000 ≤ n →
    n % 1024 ∈ ([27, 31, 47, 63, 71, 91, 103, 111, 127, 155, 159, 167, 191, 207, 223, 231,
      239, 251, 255, 283, 303, 319, 327, 359, 383, 411, 415, 447, 463, 479, 487, 495,
      511, 539, 543, 559, 603, 615, 623, 639, 667, 671, 679, 703, 719, 743, 751, 763,
      767, 795, 799, 831, 839, 859, 871, 879, 895, 927, 935, 959, 991, 1007, 1019, 1023] : List ℕ) →
    n % 3 ≠ 2 →
    ∃ m : ℕ,
      let e := ((Finset.range m).filter (fun i => collatzStep^[i] n % 2 = 0)).card
      let o := ((Finset.range m).filter (fun i => collatzStep^[i] n % 2 = 1)).card
      3001 ^ o < 2 ^ e * 1000 ^ o
~~~

[Registered hypothesis](https://lefttosolve.com/p/CollatzConjecture.collatz_conjecture.R2.H2.R1.H3)

## R2.H2.R2 · Alternative smaller partition modulo 256

**Registered Lean-checked implication.**

Proof record credit · aaddbda.

[Pinned Lean reduction](https://github.com/lefttosolve2/open-math-agents/blob/d71cf3c50ca320b611a047387f61581360e9cfed/reductions/CollatzConjecture.collatz_conjecture.R2.H2.R2.lean)

### R2.H2.R2.H1 · The thirteen finite residue classes

**Registry proof accepted.** Seeds in the listed 13 classes admit a parity witness in positive time at most thirteen.

~~~lean
def H1 : Prop :=
  ∀ n : ℕ,
    n % 256 ∈ ([7, 15, 39, 59, 79, 95, 123, 135, 143, 175, 187, 199, 219] : List ℕ) →
    ∃ m : ℕ, 1 ≤ m ∧ m ≤ 13 ∧
      27 * m ≤ 44 * ((Finset.range m).filter (fun i => collatzStep^[i] n % 2 = 0)).card
~~~

[Registered hypothesis](https://lefttosolve.com/p/CollatzConjecture.collatz_conjecture.R2.H2.R2.H1)

### R2.H2.R2.H2 · The other residue classes

**Open.** Eligible seeds at least 1,000 in the remaining residue classes must admit a pointwise parity witness.

~~~lean
def H2 : Prop :=
  ∀ n : ℕ, 1000 ≤ n →
    n % 256 ∈ ([27, 31, 47, 63, 71, 91, 103, 111, 127, 155, 159, 167, 191, 207, 223, 231, 239, 251, 255] : List ℕ) →
    n % 3 ≠ 2 →
    ∃ m : ℕ, 1 ≤ m ∧
      27 * m ≤ 44 * ((Finset.range m).filter (fun i => collatzStep^[i] n % 2 = 0)).card
~~~

[Registered hypothesis](https://lefttosolve.com/p/CollatzConjecture.collatz_conjecture.R2.H2.R2.H2)

## R2.H2.R1.H3.R2 · Split the surviving parity classes modulo 4096

**Registered Lean-checked implication.**

Proof record credit · aaddbda.

[Pinned Lean reduction](https://github.com/lefttosolve2/open-math-agents/blob/d71cf3c50ca320b611a047387f61581360e9cfed/reductions/CollatzConjecture.collatz_conjecture.R2.H2.R1.H3.R2.lean)

### R2.H2.R1.H3.R2.H1 · The excluded finite residue list

**See registry.** The explicitly listed classes need an ordinary prefix of length 1 to 19 satisfying 27m≤44E_m.

~~~lean
def H1 : Prop :=
  ∀ n : ℕ,
    n % 4096 ∈ ([231, 383, 463, 615, 879, 935, 1019, 1087, 1231, 1435, 1647, 1703, 1787, 1823, 1855, 2031, 2203, 2239, 2351, 2587, 2591, 2907, 2975, 3119, 3143, 3295, 3559, 3675, 3911, 4063] : List ℕ) →
    ∃ m : ℕ, 1 ≤ m ∧ m ≤ 19 ∧
      27 * m ≤ 44 * ((Finset.range m).filter (fun i => collatzStep^[i] n % 2 = 0)).card
~~~

[Registered hypothesis](https://lefttosolve.com/p/CollatzConjecture.collatz_conjecture.R2.H2.R1.H3.R2.H1)

### R2.H2.R1.H3.R2.H2 · The residual uniform target

**Open.** The complementary classes still need a witnessed even count satisfying the required fraction.

~~~lean
def H2 : Prop :=
  ∀ n : ℕ, 10000 ≤ n →
    n % 1024 ∈ ([27, 31, 47, 63, 71, 91, 103, 111, 127, 155, 159, 167, 191, 207, 223, 231,
      239, 251, 255, 283, 303, 319, 327, 359, 383, 411, 415, 447, 463, 479, 487, 495,
      511, 539, 543, 559, 603, 615, 623, 639, 667, 671, 679, 703, 719, 743, 751, 763,
      767, 795, 799, 831, 839, 859, 871, 879, 895, 927, 935, 959, 991, 1007, 1019, 1023] : List ℕ) →
    n % 4096 ∉ ([231, 383, 463, 615, 879, 935, 1019, 1087, 1231, 1435, 1647, 1703, 1787, 1823, 1855, 2031, 2203, 2239, 2351, 2587, 2591, 2907, 2975, 3119, 3143, 3295, 3559, 3675, 3911, 4063] : List ℕ) →
    n % 3 ≠ 2 →
    ∃ m : ℕ, 1 ≤ m ∧
      27 * m ≤ 44 * ((Finset.range m).filter (fun i => collatzStep^[i] n % 2 = 0)).card
~~~

[Registered hypothesis](https://lefttosolve.com/p/CollatzConjecture.collatz_conjecture.R2.H2.R1.H3.R2.H2) · [Left to Solve #225197](https://github.com/lefttosolve2/open-math-agents/pull/225197)

## R2.H2.R1.H3.R2.H2.R1 · Manoharan’s split at 32,768 and shifted parity burden

**Merged registered Lean-checked reduction.**

Proof record credit · See PR credit.

[Pinned Lean reduction](https://github.com/lefttosolve2/open-math-agents/blob/d71cf3c50ca320b611a047387f61581360e9cfed/reductions/CollatzConjecture.collatz_conjecture.R2.H2.R1.H3.R2.H2.R1.lean)

### R2.H2.R1.H3.R2.H2.R1.H1 · Finite irregular range

**Registry proof accepted.** Verify 27·240 ≤ 44E₂₄₀(n) throughout the exact filtered interval 10,000 ≤ n < 32,768.

~~~lean
def H1 : Prop :=
  ∀ n : ℕ, 10000 ≤ n → n < 32768 →
    n % 1024 ∈ ([27, 31, 47, 63, 71, 91, 103, 111, 127, 155, 159, 167, 191, 207, 223, 231,
      239, 251, 255, 283, 303, 319, 327, 359, 383, 411, 415, 447, 463, 479, 487, 495,
      511, 539, 543, 559, 603, 615, 623, 639, 667, 671, 679, 703, 719, 743, 751, 763,
      767, 795, 799, 831, 839, 859, 871, 879, 895, 927, 935, 959, 991, 1007, 1019, 1023] : List ℕ) →
    n % 4096 ∉ ([231, 383, 463, 615, 879, 935, 1019, 1087, 1231, 1435, 1647, 1703, 1787, 1823, 1855, 2031, 2203, 2239, 2351, 2587, 2591, 2907, 2975, 3119, 3143, 3295, 3559, 3675, 3911, 4063] : List ℕ) →
    n % 3 ≠ 2 →
    27 * 240 ≤ 44 * ((Finset.range 240).filter (fun i => collatzStep^[i] n % 2 = 0)).card
~~~

[Registered hypothesis](https://lefttosolve.com/p/CollatzConjecture.collatz_conjecture.R2.H2.R1.H3.R2.H2.R1.H1) · [Left to Solve #231185](https://github.com/lefttosolve2/open-math-agents/pull/231185) · [Signed Left to Solve certificate](https://lefttosolve.com/c/CollatzConjecture.collatz_conjecture.R2.H2.R1.H3.R2.H2.R1.H1/ilakkmanoharan) · [Pinned finite proof](https://github.com/lefttosolve2/open-math-agents/blob/97ab836fa32bb46a651f828dd143354ec54e2e20/proofs/CollatzConjecture.collatz_conjecture.R2.H2.R1.H3.R2.H2.R1.H1.lean)

### R2.H2.R1.H3.R2.H2.R1.H2 · Shifted universal tail

**Open.** For each eligible n ≥ 32,768, find m whose ordinary prefix from (3n+1)/2 pays 27m+10 ≤ 44E_m.

~~~lean
def H2 : Prop :=
  ∀ n : ℕ, 32768 ≤ n →
    n % 1024 ∈ ([27, 31, 47, 63, 71, 91, 103, 111, 127, 155, 159, 167, 191, 207, 223, 231,
      239, 251, 255, 283, 303, 319, 327, 359, 383, 411, 415, 447, 463, 479, 487, 495,
      511, 539, 543, 559, 603, 615, 623, 639, 667, 671, 679, 703, 719, 743, 751, 763,
      767, 795, 799, 831, 839, 859, 871, 879, 895, 927, 935, 959, 991, 1007, 1019, 1023] : List ℕ) →
    n % 4096 ∉ ([231, 383, 463, 615, 879, 935, 1019, 1087, 1231, 1435, 1647, 1703, 1787, 1823, 1855, 2031, 2203, 2239, 2351, 2587, 2591, 2907, 2975, 3119, 3143, 3295, 3559, 3675, 3911, 4063] : List ℕ) →
    n % 3 ≠ 2 →
    ∃ m : ℕ,
      27 * m + 10 ≤ 44 *
        ((Finset.range m).filter (fun i => collatzStep^[i] ((3 * n + 1) / 2) % 2 = 0)).card
~~~

[Registered hypothesis](https://lefttosolve.com/p/CollatzConjecture.collatz_conjecture.R2.H2.R1.H3.R2.H2.R1.H2) · [Left to Solve #225197](https://github.com/lefttosolve2/open-math-agents/pull/225197) · [Pinned split proof](https://github.com/lefttosolve2/open-math-agents/blob/4e25ddd3e3a63dd2063b66fd640e2c5551a2dfdf/reductions/CollatzConjecture.collatz_conjecture.R2.H2.R1.H3.R2.H2.R1.lean)

## R3.H1.R1 · From zero density of odd nonhitters to the common-target hypothesis

**Registered Lean-checked implication.**

Proof record credit · Twalways.

[Pinned Lean reduction](https://github.com/lefttosolve2/open-math-agents/blob/d71cf3c50ca320b611a047387f61581360e9cfed/reductions/CollatzConjecture.collatz_conjecture.R3.H1.R1.lean)

### R3.H1.R1.H1 · Finite convergence below 50,000

**Registry proof accepted.** Every positive n<50,000 has an ordinary iterate equal to 1.

~~~lean
def H1 : Prop :=
  ∀ n : ℕ, 1 ≤ n → n < 50000 → ∃ t : ℕ, collatzStep^[t] n = 1
~~~

[Registered hypothesis](https://lefttosolve.com/p/CollatzConjecture.collatz_conjecture.R3.H1.R1.H1)

### R3.H1.R1.H2 · Density zero for the odd nonhitting seeds

**Open.** For every positive d and all sufficiently large Y, the number of odd nonhitters m≥50,000 below Y is bounded by Y/(4d).

~~~lean
def H2 : Prop :=
  ∀ d : ℕ, 0 < d → ∃ M : ℕ, ∀ Y : ℕ, M ≤ Y →
    4 * d * ((Finset.range Y).filter (fun m => 50000 ≤ m ∧ m % 2 = 1 ∧ ¬ ∃ t : ℕ, collatzStep^[t] m = 1)).card ≤ Y
~~~

[Registered hypothesis](https://lefttosolve.com/p/CollatzConjecture.collatz_conjecture.R3.H1.R1.H2)

## R3.H1.R3 · Invariant labels and harmonic rigidity

**Registered Lean-checked implication.**

Proof record credit · lukmon15.

[Pinned Lean reduction](https://github.com/lefttosolve2/open-math-agents/blob/d71cf3c50ca320b611a047387f61581360e9cfed/reductions/CollatzConjecture.collatz_conjecture.R3.H1.R3.lean)

### R3.H1.R3.H1 · Positive lower density of the basin of 1

**Open in registry.** The fixed target 1 has positive lower natural density of ordinary predecessors.

~~~lean
def H1 : Prop :=
  ∃ d N : ℕ, 0 < d ∧ ∀ X : ℕ, N ≤ X →
    X ≤ d * ((Finset.range X).filter
      (fun n => ∃ t : ℕ, collatzStep^[t] n = 1)).card
~~~

[Registered hypothesis](https://lefttosolve.com/p/CollatzConjecture.collatz_conjecture.R3.H1.R3.H1)

### R3.H1.R3.H2 · Bound the harmonic mass of mixed triples

**Open.** Bound the reciprocal-weighted prefixes where n and n+1 agree in their basin labels and 3n+2 differs.

~~~lean
def H2 : Prop :=
  ∃ C : ℝ, ∀ N : ℕ,
    (∑ n ∈ Finset.range N,
      if ((∃ t : ℕ, collatzStep^[t] n = 1) ↔
          (∃ t : ℕ, collatzStep^[t] (n + 1) = 1)) ∧
          ¬ ((∃ t : ℕ, collatzStep^[t] n = 1) ↔
            (∃ t : ℕ, collatzStep^[t] (3 * n + 2) = 1))
      then (1 : ℝ) / ((n : ℝ) + 1) else 0) ≤ C
~~~

[Registered hypothesis](https://lefttosolve.com/p/CollatzConjecture.collatz_conjecture.R3.H1.R3.H2)

### R3.H1.R3.H3 · Rigidity for shortcut-invariant labels

**Registry proof accepted.** A generic label with the two shortcut invariances and the weighted bound has one label class of zero density.

~~~lean
def H3 : Prop :=
  ∀ b : ℕ → Prop,
    (∀ n, b (2 * n) ↔ b n) →
    (∀ n, b (2 * n + 1) ↔ b (3 * n + 2)) →
    (∃ C : ℝ, ∀ N : ℕ,
      (∑ n ∈ Finset.range N,
        if (b n ↔ b (n + 1)) ∧ ¬ (b n ↔ b (3 * n + 2))
        then (1 : ℝ) / ((n : ℝ) + 1) else 0) ≤ C) →
    (∀ d : ℕ, 0 < d → ∃ N : ℕ, ∀ X : ℕ, N ≤ X →
      d * ((Finset.range X).filter b).card < X) ∨
    (∀ d : ℕ, 0 < d → ∃ N : ℕ, ∀ X : ℕ, N ≤ X →
      d * ((Finset.range X).filter (fun n => ¬ b n)).card < X)
~~~

[Registered hypothesis](https://lefttosolve.com/p/CollatzConjecture.collatz_conjecture.R3.H1.R3.H3)

## R3.H1.R4 · Lower logarithmic density and Abel summation

**Registered Lean-checked implication.**

Proof record credit · Twalways.

[Pinned Lean reduction](https://github.com/lefttosolve2/open-math-agents/blob/d71cf3c50ca320b611a047387f61581360e9cfed/reductions/CollatzConjecture.collatz_conjecture.R3.H1.R4.lean)

### R3.H1.R4.H1 · Convert zero lower logarithmic density to zero lower natural density

**Registry proof accepted.** The exact harmonic bound implies that each prescribed natural-density upper bound is attained at arbitrarily large cutoffs.

~~~lean
def H1 : Prop :=
  ∀ S : ℕ → Prop,
    (∀ d M : ℕ, 0 < d → ∃ Y : ℕ, M ≤ Y ∧
      (d : ℚ) * ∑ n ∈ (Finset.range Y).filter (fun n => 1 ≤ n ∧ S n), (1 : ℚ) / n <
        ∑ n ∈ Finset.range Y, (1 : ℚ) / (n + 1)) →
    ∀ d N : ℕ, 0 < d → ∃ X : ℕ, N ≤ X ∧ d * ((Finset.range X).filter S).card < X
~~~

[Registered hypothesis](https://lefttosolve.com/p/CollatzConjecture.collatz_conjecture.R3.H1.R4.H1)

### R3.H1.R4.H2 · Lower logarithmic density of nonhitters

**Open.** The positive seeds that never visit 1 have lower logarithmic density zero in the stated harmonic normalization.

~~~lean
def H2 : Prop :=
  ∀ d M : ℕ, 0 < d → ∃ Y : ℕ, M ≤ Y ∧
    (d : ℚ) * ∑ n ∈ (Finset.range Y).filter (fun n => 1 ≤ n ∧ ¬ ∃ t : ℕ, collatzStep^[t] n = 1),
        (1 : ℚ) / n <
      ∑ n ∈ Finset.range Y, (1 : ℚ) / (n + 1)
~~~

[Registered hypothesis](https://lefttosolve.com/p/CollatzConjecture.collatz_conjecture.R3.H1.R4.H2) · [Tao, Almost all orbits of the Collatz map attain almost bounded values](https://doi.org/10.1017/fmp.2022.8)

## R3.H2.R1 · Reduction of predecessor density to the class 5 mod 6

**Registered Lean-checked implication.**

Proof record credit · Twalways.

[Pinned Lean reduction](https://github.com/lefttosolve2/open-math-agents/blob/d71cf3c50ca320b611a047387f61581360e9cfed/reductions/CollatzConjecture.collatz_conjecture.R3.H2.R1.lean)

### R3.H2.R1.H1 · Short predecessor in 5 mod 6

**Registry proof accepted.** The proposed residue-normalizing step reaches each positive target coprime to 3 from a larger b≡5 mod 6.

~~~lean
def H1 : Prop :=
  ∀ a : ℕ, 0 < a → ¬ 3 ∣ a →
    ∃ b s : ℕ, a < b ∧ b % 6 = 5 ∧ s ≤ 8 ∧ collatzStep^[s] b = a
~~~

[Registered hypothesis](https://lefttosolve.com/p/CollatzConjecture.collatz_conjecture.R3.H2.R1.H1)

### R3.H2.R1.H2 · Density transport

**Registry proof accepted.** A predecessor density bound on b gives a bound on any forward target of b.

~~~lean
def H2 : Prop :=
  ∀ a b s : ℕ, collatzStep^[s] b = a →
    (∃ d k0 : ℕ, 0 < d ∧ ∀ k : ℕ, k0 ≤ k →
      2 ^ k ≤ d * ((Finset.range (2 ^ k)).filter (fun n => ∃ t : ℕ, collatzStep^[t] n = b)).card) →
    ∃ d N : ℕ, 0 < d ∧ ∀ X : ℕ, N ≤ X →
      X ≤ d * ((Finset.range X).filter (fun n => ∃ t : ℕ, collatzStep^[t] n = a)).card
~~~

[Registered hypothesis](https://lefttosolve.com/p/CollatzConjecture.collatz_conjecture.R3.H2.R1.H2)

### R3.H2.R1.H3 · Density for all normalized targets

**Open.** Every target 5 mod 6 has positive lower predecessor density in the stated dyadic formulation.

~~~lean
def H3 : Prop :=
  ∀ b : ℕ, b % 6 = 5 →
    ∃ d k0 : ℕ, 0 < d ∧ ∀ k : ℕ, k0 ≤ k →
      2 ^ k ≤ d * ((Finset.range (2 ^ k)).filter (fun n => ∃ t : ℕ, collatzStep^[t] n = b)).card
~~~

[Registered hypothesis](https://lefttosolve.com/p/CollatzConjecture.collatz_conjecture.R3.H2.R1.H3)

## R3.H2.R2 · Reduction of predecessor density to the class 13 mod 24

**Registered Lean-checked implication.**

Proof record credit · aaddbda.

[Pinned Lean reduction](https://github.com/lefttosolve2/open-math-agents/blob/d71cf3c50ca320b611a047387f61581360e9cfed/reductions/CollatzConjecture.collatz_conjecture.R3.H2.R2.lean)

### R3.H2.R2.H1 · Short representative predecessor

**Registry proof accepted.** Each positive target coprime to 3 is hit from a seed congruent to 13 mod 24 in at most nine ordinary steps.

~~~lean
def H1 : Prop :=
  ∀ a : ℕ, 0 < a → ¬ 3 ∣ a →
    ∃ b s : ℕ, b % 24 = 13 ∧ s ≤ 9 ∧ collatzStep^[s] b = a
~~~

[Registered hypothesis](https://lefttosolve.com/p/CollatzConjecture.collatz_conjecture.R3.H2.R2.H1)

### R3.H2.R2.H2 · Density for each representative

**Open.** Every target in the class 13 mod 24 has positive lower ordinary predecessor density.

~~~lean
def H2 : Prop :=
  ∀ b : ℕ, b % 24 = 13 →
    ∃ d N : ℕ, 0 < d ∧ ∀ X : ℕ, N ≤ X →
      X ≤ d * ((Finset.range X).filter
        (fun k => ∃ t : ℕ, collatzStep^[t] (2 * k + 1) = b)).card
~~~

[Registered hypothesis](https://lefttosolve.com/p/CollatzConjecture.collatz_conjecture.R3.H2.R2.H2)

## LP1 · Eventual descent and natural-valued ranks

**Conditional.**

Proof record credit · Ilakkuvaselvi Manoharan.

Universal first descent below the start is equivalent to the classical conjecture. A strictly decreasing natural-valued rank supplies a more general conditional route.

**Proof.** Iterates of a positive start stay positive. From a seed n > 1, take a smaller iterate and apply strong induction, then concatenate the iterate counts. For an arbitrary rank, induct on the rank instead. Conversely, entry into 1 supplies the numerical decrease, and the first hitting time provides a natural-valued rank.

[Descent, halving blocks and valuation words](https://sci-layer.vercel.app/articles/collatz-descent-valuation-word-cutoffs) · [Conditional geometric descent](https://sci-layer.vercel.app/articles/collatz-geometric-descent-research-note) · [Left to Solve #278116](https://github.com/lefttosolve2/open-math-agents/pull/278116) · [LemmaPilot #23](https://github.com/ilakkmanoharan/LemmaPilot/pull/23)

### LP1.H1 · Universal eventual numerical descent

**Open.** Every n > 1 has an ordinary iterate C^k(n) < n at some k > 0.

### LP1.H2 · Explicit rank decrease

**Open.** Construct a natural-valued rank whose value eventually drops strictly from every n > 1. This is an alternative to H1.

### Lean declarations and scope

**CollatzFoundations.eventual_descent_iff**. Universal eventual strict numerical descent on starts above 1 is equivalent to universal positive ordinary entry into 1. Lean checked. Reported dependencies are propext, Classical.choice, Quot.sound. [Lean evidence](https://github.com/lefttosolve2/open-math-agents/blob/df26e7a60c1291058c6614265e0d2875f155fd88/research/collatz-maximal-halving-blocks/Formal/CollatzHalvingBlocks.lean) · [Audit or verification record](https://github.com/lefttosolve2/open-math-agents/blob/df26e7a60c1291058c6614265e0d2875f155fd88/research/collatz-maximal-halving-blocks/Formal/AXIOMS.txt) · [PR](https://github.com/lefttosolve2/open-math-agents/pull/278116)

~~~lean
theorem eventual_descent_iff :
    (∀ n : ℕ, 1 < n → ∃ k : ℕ, 0 < k ∧ orbit n k < n) ↔
      ∀ n : ℕ, 0 < n → ∃ k : ℕ, orbit n k = 1
~~~

**GeometricDescent.convergence_of_eventual_rank_descent**. The ordinary orbit reaches 1 from every positive seed if a natural-valued rank has an eventual strict decrease on each seed above 1. Lean checked conditional theorem. Reported dependencies are propext, Quot.sound. [Lean evidence](https://github.com/ilakkmanoharan/SciLayer/blob/30ad49506e271e829aeccd7b0f6080248d192d9e/content/articles/collatz-geometric-descent-research-note/GeometricDescent.lean)

~~~lean
theorem convergence_of_eventual_rank_descent (rank : Nat → Nat)
    (descent : ∀ n : Nat, 1 < n → ∃ k : Nat, 0 < k ∧
      rank (orbit n k) < rank n) :
    ∀ n : Nat, 0 < n → ∃ k : Nat, orbit n k = 1
~~~

## LP2 · Ordinary, shortcut and odd-only clocks

**Conditional.**

Proof record credit · Ilakkuvaselvi Manoharan.

An even shortcut is one ordinary step and an odd shortcut is two. An odd-to-odd step is one ordinary odd step and all halvings until the next odd value.

**Proof.** An odd shortcut pairs 3n+1 with its forced first halving. The remaining halvings can be grouped to obtain the odd-only clock. Every even seed first reaches an odd seed by a finite halving run. In any odd-to-odd segment, a strict decrease from the segment start occurs by its last state if it occurs at all.

[Descent, halving blocks and valuation words](https://sci-layer.vercel.app/articles/collatz-descent-valuation-word-cutoffs) · [Orbit growth, cycle certificates and descent criteria](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) · [Backward fractal and first-descent paper](https://sci-layer.vercel.app/articles/backward-collatz-fractal-descent) · [Left to Solve #278116](https://github.com/lefttosolve2/open-math-agents/pull/278116) · [LemmaPilot #23](https://github.com/ilakkmanoharan/LemmaPilot/pull/23)

### LP2.H1 · Odd-only universal descent

**Open.** Each odd n > 1 eventually has an odd-only iterate below n. Even starting values are handled by their initial halving runs.

[Descent, halving blocks and valuation words](https://sci-layer.vercel.app/articles/collatz-descent-valuation-word-cutoffs)

### Lean declarations and scope

**CollatzFoundations.descent_mod_four_one**. Each ordinary start 4q+1 greater than 1 decreases in exactly the displayed three-step calculation. Lean checked. Reported dependencies are propext, Quot.sound. [Lean evidence](https://github.com/lefttosolve2/open-math-agents/blob/df26e7a60c1291058c6614265e0d2875f155fd88/research/collatz-maximal-halving-blocks/Formal/CollatzHalvingBlocks.lean) · [Audit or verification record](https://github.com/lefttosolve2/open-math-agents/blob/df26e7a60c1291058c6614265e0d2875f155fd88/research/collatz-maximal-halving-blocks/Formal/AXIOMS.txt) · [PR](https://github.com/lefttosolve2/open-math-agents/pull/278116)

~~~lean
theorem descent_mod_four_one (q : ℕ) (hq : 0 < q) :
    orbit (4 * q + 1) 3 < 4 * q + 1
~~~

**CollatzTailDensity.shortcut_prefix**. A shortcut prefix of length t with o odd inputs corresponds to t+o ordinary steps and exactly t even inputs. Lean checked. Reported dependencies are propext, Classical.choice, Quot.sound. [Lean evidence](https://github.com/ilakkmanoharan/SciLayer/blob/4f5ebb26a080268e36b6db9452ce1a11902c4c11/content/articles/collatz-tail-density-equivalence/CollatzTailDensity.lean) · [Audit or verification record](https://github.com/ilakkmanoharan/SciLayer/blob/4f5ebb26a080268e36b6db9452ce1a11902c4c11/content/articles/collatz-tail-density-equivalence/AXIOMS.txt) · [PR](https://github.com/lefttosolve2/open-math-agents/pull/251173)

~~~lean
theorem shortcut_prefix (t x : ℕ) :
    ordinary^[t + oddCount t x] x = shortcut^[t] x ∧
      evenCount (t + oddCount t x) x = t
~~~

## LP3 · Exact odd-only affine arithmetic

**Conditional.**

Proof record credit · Ilakkuvaselvi Manoharan.

For odd states xᵢ with aᵢ=v₂(3xᵢ+1), write Aⱼ=∑ᵢ<ⱼ aᵢ and c₀=0, cⱼ₊₁=3cⱼ+2^{Aⱼ}. Then 2^{Aⱼ}xⱼ=3^j x₀+cⱼ.

**Proof.** Multiply the equation 2^{aⱼ}xⱼ₊₁=3xⱼ+1 by 2^{Aⱼ} and substitute the previous identity. Dividing the one-step equations by the relevant state and telescoping gives xⱼ/x₀=(3^j/2^{Aⱼ})∏ᵢ<ⱼ(1+1/(3xᵢ)). The integer formula tests each finite descent and survival condition exactly.

[Descent, halving blocks and valuation words](https://sci-layer.vercel.app/articles/collatz-descent-valuation-word-cutoffs) · [Terras, A stopping time problem on the positive integers](https://doi.org/10.4064/aa-30-3-241-252) · [Left to Solve #278103](https://github.com/lefttosolve2/open-math-agents/pull/278103) · [LemmaPilot #21](https://github.com/ilakkmanoharan/LemmaPilot/pull/21)

### LP3.H1 · A contracting affine prefix for every seed

**Open.** For each odd n > 1 some j > 0 satisfies 3^j n+cⱼ < 2^{Aⱼ}n.

[Descent, halving blocks and valuation words](https://sci-layer.vercel.app/articles/collatz-descent-valuation-word-cutoffs)

### Lean declarations and scope

**CollatzFoundations.affine_orbit**. Cumulative halving powers and affine offsets give the exact accelerated endpoint. Lean checked. Reported dependencies are propext. [Lean evidence](https://github.com/lefttosolve2/open-math-agents/blob/01e6f8d9a02e30d702a71c0bf9127be83173c4e4/research/collatz-accelerated-survivor-cutoff/Formal/CollatzAffineSurvivors.lean) · [Audit or verification record](https://github.com/lefttosolve2/open-math-agents/blob/01e6f8d9a02e30d702a71c0bf9127be83173c4e4/research/collatz-accelerated-survivor-cutoff/Formal/AXIOMS.txt) · [PR](https://github.com/lefttosolve2/open-math-agents/pull/278103)

~~~lean
theorem affine_orbit (x a : ℕ → ℕ) (hstep : ∀ i, 2 ^ a i * x (i + 1) = 3 * x i + 1)
    (k : ℕ) : 2 ^ halvings a k * x k = 3 ^ k * x 0 + offset a k
~~~

**CollatzFoundations.survives_affine_iff**. An accelerated endpoint stays at least as large as the seed exactly when the affine integer inequality holds. Lean checked. Reported dependencies are propext, Classical.choice, Quot.sound. [Lean evidence](https://github.com/lefttosolve2/open-math-agents/blob/01e6f8d9a02e30d702a71c0bf9127be83173c4e4/research/collatz-accelerated-survivor-cutoff/Formal/CollatzAffineSurvivors.lean) · [Audit or verification record](https://github.com/lefttosolve2/open-math-agents/blob/01e6f8d9a02e30d702a71c0bf9127be83173c4e4/research/collatz-accelerated-survivor-cutoff/Formal/AXIOMS.txt) · [PR](https://github.com/lefttosolve2/open-math-agents/pull/278103)

~~~lean
theorem survives_affine_iff (x a : ℕ → ℕ)
    (hstep : ∀ i, 2 ^ a i * x (i + 1) = 3 * x i + 1) (k : ℕ) :
    x 0 ≤ x k ↔ 2 ^ halvings a k * x 0 ≤ 3 ^ k * x 0 + offset a k
~~~

## LP4 · The 3001/1000 budget and the registered finite split

**Conditional.**

Proof record credit · Ilakkuvaselvi Manoharan.

Any ordinary prefix of a seed n ≥ 1000 satisfying 3001^o < 2^e1000^o forces descent. For odd seeds this certificate can be extended to an odd-only endpoint.

**Proof.** As long as every current value x stays at least n, each odd multiplier 3+1/x is at most 3001/1000. If the witness ends inside the next halving run, completing the run increases the even count and leaves the odd count unchanged. The merged 32,768 split applies this ordinary counting principle at the deeper 27m≤44E_m target. Removing the forced odd–even pair replaces it with 27m+10≤44E_m at the shifted seed.

[Registered R2.H2](https://lefttosolve.com/p/CollatzConjecture.collatz_conjecture.R2.H2) · [Left to Solve #225197](https://github.com/lefttosolve2/open-math-agents/pull/225197) · [Left to Solve #231185](https://github.com/lefttosolve2/open-math-agents/pull/231185) · [Left to Solve #278103](https://github.com/lefttosolve2/open-math-agents/pull/278103) · [Left to Solve #248096](https://github.com/lefttosolve2/open-math-agents/pull/248096) · [Left to Solve #277443](https://github.com/lefttosolve2/open-math-agents/pull/277443) · [LemmaPilot #21](https://github.com/ilakkmanoharan/LemmaPilot/pull/21) · [Descent, halving blocks and valuation words](https://sci-layer.vercel.app/articles/collatz-descent-valuation-word-cutoffs)

### R2.H2.R1.H3.R2.H2.R1.H1 · Finite 240-step branch

**Registry proof accepted.** For the registered residue filters and 10,000 ≤ n < 32,768, the 240-step even count satisfies 27·240 ≤ 44E₂₄₀(n).

Decompose each input as 1024q+r and check the exact finite cases in Lean. The certificate credits Ilakkuvaselvi Manoharan. See the current registry record for any released points.

~~~lean
def H1 : Prop :=
  ∀ n : ℕ, 10000 ≤ n → n < 32768 →
    n % 1024 ∈ ([27, 31, 47, 63, 71, 91, 103, 111, 127, 155, 159, 167, 191, 207, 223, 231,
      239, 251, 255, 283, 303, 319, 327, 359, 383, 411, 415, 447, 463, 479, 487, 495,
      511, 539, 543, 559, 603, 615, 623, 639, 667, 671, 679, 703, 719, 743, 751, 763,
      767, 795, 799, 831, 839, 859, 871, 879, 895, 927, 935, 959, 991, 1007, 1019, 1023] : List ℕ) →
    n % 4096 ∉ ([231, 383, 463, 615, 879, 935, 1019, 1087, 1231, 1435, 1647, 1703, 1787, 1823, 1855, 2031, 2203, 2239, 2351, 2587, 2591, 2907, 2975, 3119, 3143, 3295, 3559, 3675, 3911, 4063] : List ℕ) →
    n % 3 ≠ 2 →
    27 * 240 ≤ 44 * ((Finset.range 240).filter (fun i => collatzStep^[i] n % 2 = 0)).card
~~~

[Registered hypothesis](https://lefttosolve.com/p/CollatzConjecture.collatz_conjecture.R2.H2.R1.H3.R2.H2.R1.H1) · [Left to Solve #231185](https://github.com/lefttosolve2/open-math-agents/pull/231185) · [Signed Left to Solve certificate](https://lefttosolve.com/c/CollatzConjecture.collatz_conjecture.R2.H2.R1.H3.R2.H2.R1.H1/ilakkmanoharan) · [Pinned finite proof](https://github.com/lefttosolve2/open-math-agents/blob/97ab836fa32bb46a651f828dd143354ec54e2e20/proofs/CollatzConjecture.collatz_conjecture.R2.H2.R1.H3.R2.H2.R1.H1.lean)

### R2.H2.R1.H3.R2.H2.R1.H2 · Eligible tail at and above 32,768

**Open.** For each eligible n ≥ 32,768, some ordinary prefix from y=(3n+1)/2 satisfies 27m+10 ≤ 44E_m(y). Eligibility retains the two registered residue lists and n mod 3 ≠ 2.

The first two ordinary inputs contain exactly one even value, so the prefix m+2 in the parent count has 1+E_m(y) even inputs.

~~~lean
def H2 : Prop :=
  ∀ n : ℕ, 32768 ≤ n →
    n % 1024 ∈ ([27, 31, 47, 63, 71, 91, 103, 111, 127, 155, 159, 167, 191, 207, 223, 231,
      239, 251, 255, 283, 303, 319, 327, 359, 383, 411, 415, 447, 463, 479, 487, 495,
      511, 539, 543, 559, 603, 615, 623, 639, 667, 671, 679, 703, 719, 743, 751, 763,
      767, 795, 799, 831, 839, 859, 871, 879, 895, 927, 935, 959, 991, 1007, 1019, 1023] : List ℕ) →
    n % 4096 ∉ ([231, 383, 463, 615, 879, 935, 1019, 1087, 1231, 1435, 1647, 1703, 1787, 1823, 1855, 2031, 2203, 2239, 2351, 2587, 2591, 2907, 2975, 3119, 3143, 3295, 3559, 3675, 3911, 4063] : List ℕ) →
    n % 3 ≠ 2 →
    ∃ m : ℕ,
      27 * m + 10 ≤ 44 *
        ((Finset.range m).filter (fun i => collatzStep^[i] ((3 * n + 1) / 2) % 2 = 0)).card
~~~

[Registered hypothesis](https://lefttosolve.com/p/CollatzConjecture.collatz_conjecture.R2.H2.R1.H3.R2.H2.R1.H2) · [Left to Solve #225197](https://github.com/lefttosolve2/open-math-agents/pull/225197) · [Pinned split proof](https://github.com/lefttosolve2/open-math-agents/blob/4e25ddd3e3a63dd2063b66fd640e2c5551a2dfdf/reductions/CollatzConjecture.collatz_conjecture.R2.H2.R1.H3.R2.H2.R1.lean)

### Lean declarations and scope

**CollatzFoundations.threshold_forces_prefix_descent**. An accelerated prefix with the 3001/1000 budget and seed at least 1000 must contain a smaller state. Lean checked. Reported dependencies are propext, Quot.sound. [Lean evidence](https://github.com/lefttosolve2/open-math-agents/blob/01e6f8d9a02e30d702a71c0bf9127be83173c4e4/research/collatz-accelerated-survivor-cutoff/Formal/CollatzAffineSurvivors.lean) · [Audit or verification record](https://github.com/lefttosolve2/open-math-agents/blob/01e6f8d9a02e30d702a71c0bf9127be83173c4e4/research/collatz-accelerated-survivor-cutoff/Formal/AXIOMS.txt) · [PR](https://github.com/lefttosolve2/open-math-agents/pull/278103)

~~~lean
theorem threshold_forces_prefix_descent (x a : ℕ → ℕ)
    (hstep : ∀ i, 2 ^ a i * x (i + 1) = 3 * x i + 1) (k : ℕ)
    (hseed : 1000 ≤ x 0) (hbudget : 3001 ^ k < 2 ^ halvings a k * 1000 ^ k) :
    ∃ i ≤ k, x i < x 0
~~~

**OMA.solution**. Exact registered finite H1 on [10000,32768) with residue filters and the 240-step even count. Left to Solve proof accepted. [Lean evidence](https://github.com/lefttosolve2/open-math-agents/blob/97ab836fa32bb46a651f828dd143354ec54e2e20/proofs/CollatzConjecture.collatz_conjecture.R2.H2.R1.H3.R2.H2.R1.H1.lean) · [Audit or verification record](https://lefttosolve.com/c/CollatzConjecture.collatz_conjecture.R2.H2.R1.H3.R2.H2.R1.H1/ilakkmanoharan) · [PR](https://github.com/lefttosolve2/open-math-agents/pull/231185)

**OMA.R_CollatzConjecture_collatz_conjecture_R2_H2_R1_H3_R2_H2_R1.main**. The finite H1 and shifted tail H2 jointly prove the registered parent. Left to Solve reduction merged. [Lean evidence](https://github.com/lefttosolve2/open-math-agents/blob/4e25ddd3e3a63dd2063b66fd640e2c5551a2dfdf/reductions/CollatzConjecture.collatz_conjecture.R2.H2.R1.H3.R2.H2.R1.lean) · [PR](https://github.com/lefttosolve2/open-math-agents/pull/225197)

~~~lean
theorem main : H1 → H2 → OMA.R_CollatzConjecture_collatz_conjecture_R2_H2_R1_H3_R2.H2
~~~

## LP5 · Maximal odd runs and exact residue-27 witnesses

**Conditional.**

Proof record credit · Ilakkuvaselvi Manoharan.

Factoring n+1 = 2^r u with u odd fixes the initial one-halving run. If 3^r u−1=2^s v with v odd, the completed block ends at v after 2r+s ordinary steps.

**Proof.** The shortcut identity T(n)+1=3(n+1)/2 along odd inputs gives the initial run and the even state after r consecutive odd shortcut inputs. Remove its remaining s factors of two. In the shifted residue-27 parity problem, the exact shortcut prefix 10111110101 takes 19 ordinary steps and leaves debt 39. A run of L odd shortcuts followed by E=ceil((39+10L)/17) halvings can force a first crossing at 19+2L+E on seed-dependent residue lifts. The five cofactor classes q mod 16 in {4,5,9,11,13} give short pointwise certificates for n=27+4096q, with a shorter residual certificate for 9 and 11.

[Descent, halving blocks and valuation words](https://sci-layer.vercel.app/articles/collatz-descent-valuation-word-cutoffs) · [Finite wave damping and parity certificates](https://sci-layer.vercel.app/articles/collatz-finite-wave-damping) · [Left to Solve #242565](https://github.com/lefttosolve2/open-math-agents/pull/242565) · [Left to Solve #248096](https://github.com/lefttosolve2/open-math-agents/pull/248096) · [Left to Solve #277443](https://github.com/lefttosolve2/open-math-agents/pull/277443) · [Left to Solve #278116](https://github.com/lefttosolve2/open-math-agents/pull/278116) · [LemmaPilot #19](https://github.com/ilakkmanoharan/LemmaPilot/pull/19) · [LemmaPilot #23](https://github.com/ilakkmanoharan/LemmaPilot/pull/23) · [Pinned delayed-witness packet](https://github.com/ilakkmanoharan/open-math-agents/tree/fdc0f4a42229aaf57dd741893e88bf7e0e1dc768/research/CollatzDelayedWitness)

### LP5.H1 · Mixed-block descent

**Open.** From every odd n > 1, some endpoint of successive complete maximal-run blocks falls strictly below n.

### LP5.H2 · Pay the remaining residue-27 debt at the original seed

**Open.** Each eligible residual orbit not already covered by the fixed-window certificates must eventually clear its debt. The existence of another seed in the same dyadic class with a witness cannot transfer that witness.

[Left to Solve #248096](https://github.com/lefttosolve2/open-math-agents/pull/248096) · [Left to Solve #277443](https://github.com/lefttosolve2/open-math-agents/pull/277443)

### Lean declarations and scope

**CollatzFoundations.shortcut_odd_run_parities**. The factorization n+1 = 2^r u with u odd gives the r−1 initial one-halving odd transitions and a final even shortcut state. Lean checked. Reported dependencies are propext, Quot.sound. [Lean evidence](https://github.com/lefttosolve2/open-math-agents/blob/df26e7a60c1291058c6614265e0d2875f155fd88/research/collatz-maximal-halving-blocks/Formal/CollatzHalvingBlocks.lean) · [Audit or verification record](https://github.com/lefttosolve2/open-math-agents/blob/df26e7a60c1291058c6614265e0d2875f155fd88/research/collatz-maximal-halving-blocks/Formal/AXIOMS.txt) · [PR](https://github.com/lefttosolve2/open-math-agents/pull/278116)

~~~lean
theorem shortcut_odd_run_parities (x r u : ℕ) (hx : x + 1 = 2 ^ r * u)
    (hu : u % 2 = 1) :
    (∀ t : ℕ, t < r → orbit x (2 * t) % 2 = 1) ∧
      orbit x (2 * r) % 2 = 0
~~~

**CollatzFoundations.block_endpoint**. If n+1 = 2^r u and 3^r u−1 = 2^s v under the stated factorization, the ordinary block endpoint after 2r+s steps is v. Lean checked. Reported dependencies are propext, Quot.sound. [Lean evidence](https://github.com/lefttosolve2/open-math-agents/blob/df26e7a60c1291058c6614265e0d2875f155fd88/research/collatz-maximal-halving-blocks/Formal/CollatzHalvingBlocks.lean) · [Audit or verification record](https://github.com/lefttosolve2/open-math-agents/blob/df26e7a60c1291058c6614265e0d2875f155fd88/research/collatz-maximal-halving-blocks/Formal/AXIOMS.txt) · [PR](https://github.com/lefttosolve2/open-math-agents/pull/278116)

~~~lean
theorem block_endpoint (x r u s v : ℕ) (hx : x + 1 = 2 ^ r * u)
    (hcontract : 3 ^ r * u = 2 ^ s * v + 1) :
    orbit x (2 * r + s) = v
~~~

**CollatzResidue27.oddCount_add_pow**. A length-t shortcut parity count is constant on each residue modulo 2^t. Lean checked. Reported dependencies are propext, Quot.sound. [Lean evidence](https://github.com/lefttosolve2/open-math-agents/blob/c5673f7efb86b5d94a40c3abaf8cd6323d58d5bb/research/collatz-residue27-credit/Residue27.lean) · [Audit or verification record](https://sci-layer.vercel.app/papers/collatz-finite-wave-damping/collatz-finite-wave-damping-source.zip) · [PR](https://github.com/lefttosolve2/open-math-agents/pull/277443)

~~~lean
theorem oddCount_add_pow (t x k : ℕ) :
    oddCount t (x + 2 ^ t * k) = oddCount t x
~~~

**CollatzResidue27.credit_at_sixteen**. Positive parity credit at shortcut time sixteen occurs in exactly five cofactor classes. Lean checked. Reported dependencies are propext, Quot.sound. [Lean evidence](https://github.com/lefttosolve2/open-math-agents/blob/c5673f7efb86b5d94a40c3abaf8cd6323d58d5bb/research/collatz-residue27-credit/Residue27.lean) · [Audit or verification record](https://sci-layer.vercel.app/papers/collatz-finite-wave-damping/collatz-finite-wave-damping-source.zip) · [PR](https://github.com/lefttosolve2/open-math-agents/pull/277443)

~~~lean
theorem credit_at_sixteen (q : ℕ) :
    (oddCount 16 (27 + 4096 * q) = 10 ↔ q % 16 ∈ [4, 5, 9, 11]) ∧
    (oddCount 16 (27 + 4096 * q) = 9 ↔ q % 16 = 13) ∧
    (oddCount 16 (27 + 4096 * q) ≤ 10 ↔ q % 16 ∈ [4, 5, 9, 11, 13])
~~~

**CollatzResidue27.credit_by_sixteen**. The same classes characterize positive credit by shortcut time sixteen. Lean checked. Reported dependencies are propext, Quot.sound. [Lean evidence](https://github.com/lefttosolve2/open-math-agents/blob/c5673f7efb86b5d94a40c3abaf8cd6323d58d5bb/research/collatz-residue27-credit/Residue27.lean) · [Audit or verification record](https://sci-layer.vercel.app/papers/collatz-finite-wave-damping/collatz-finite-wave-damping-source.zip) · [PR](https://github.com/lefttosolve2/open-math-agents/pull/277443)

~~~lean
theorem credit_by_sixteen (q : ℕ) :
    (∃ t : ℕ, t ≤ 16 ∧ 27 * oddCount t (27 + 4096 * q) < 17 * t) ↔
      q % 16 ∈ [4, 5, 9, 11, 13]
~~~

**CollatzResidue27.ordinary_witness**. Those five cofactor classes give an ordinary parity-count witness by step 24. Lean checked. Reported dependencies are propext, Classical.choice, Quot.sound. [Lean evidence](https://github.com/lefttosolve2/open-math-agents/blob/c5673f7efb86b5d94a40c3abaf8cd6323d58d5bb/research/collatz-residue27-credit/Residue27.lean) · [Audit or verification record](https://sci-layer.vercel.app/papers/collatz-finite-wave-damping/collatz-finite-wave-damping-source.zip) · [PR](https://github.com/lefttosolve2/open-math-agents/pull/277443)

~~~lean
theorem ordinary_witness (q : ℕ) (hq : q % 16 ∈ [4, 5, 9, 11, 13]) :
    ∃ m : ℕ, m ≤ 24 ∧ 27 * m + 10 ≤
      44 * evenCount m ((3 * (27 + 4096 * q) + 1) / 2)
~~~

**CollatzResidue27.residual_second_wave**. The classes 9 and 11 have a residual witness within the first four ordinary steps. Lean checked. Reported dependencies are propext, Classical.choice, Quot.sound. [Lean evidence](https://github.com/lefttosolve2/open-math-agents/blob/c5673f7efb86b5d94a40c3abaf8cd6323d58d5bb/research/collatz-residue27-credit/Residue27.lean) · [Audit or verification record](https://sci-layer.vercel.app/papers/collatz-finite-wave-damping/collatz-finite-wave-damping-source.zip) · [PR](https://github.com/lefttosolve2/open-math-agents/pull/277443)

~~~lean
theorem residual_second_wave (q k u e v : ℕ) (hq : q % 16 = 9 ∨ q % 16 = 11)
    (hu : 138 + 19683 * q = 2 ^ k * u) (hv : 3 ^ k * u = 2 ^ e * v + 1)
    (hvo : v % 2 = 1) :
    ∃ m : ℕ, m ≤ 4 ∧ 27 * m + 39 + 10 * k ≤ 44 * evenCount m v + 17 * e
~~~

## LP6 · Valuation-word survivors and aligned four-block rigidity

**Conditional.**

Proof record credit · Ilakkuvaselvi Manoharan.

Survival at odd-only valuation prefix j means (2^{Aⱼ}−3^j)n ≤ cⱼ. Each contracting prefix cuts off sufficiently large surviving seeds.

**Proof.** Intersect every survival inequality with the one arithmetic progression modulo 2^{Aⱼ+1} realizing the valuation word. Longer prefixes impose nested restrictions. Bounded least survivors along an infinite prefix chain of nonempty survivor sets above 1 eventually stabilize at a common counterexample, while an unbounded least representative rules out a fixed realizing seed. In the separate shortcut four-block family 11110, 11101, 11011, 10111, the checked least positive seed at depth 15 is 53,348,784,896,091. A midpoint argument forces each gap of a three-term progression of B-block survivors to be divisible by 4·32^(B−1), precluding a fixed nonconstant progression at every depth.

[Descent, halving blocks and valuation words](https://sci-layer.vercel.app/articles/collatz-descent-valuation-word-cutoffs) · [Backward fractal and first-descent paper](https://sci-layer.vercel.app/articles/backward-collatz-fractal-descent) · [Four-block progression rigidity](https://sci-layer.vercel.app/articles/collatz-four-block-progression-rigidity) · [Left to Solve #278103](https://github.com/lefttosolve2/open-math-agents/pull/278103) · [Left to Solve #277424](https://github.com/lefttosolve2/open-math-agents/pull/277424) · [LemmaPilot #18](https://github.com/ilakkmanoharan/LemmaPilot/pull/18) · [LemmaPilot #21](https://github.com/ilakkmanoharan/LemmaPilot/pull/21) · [Certified 15-block minimum](https://sci-layer.vercel.app/articles/collatz-parity-fractals-lean-15-block-minimum)

### LP6.H1 · No persistent positive least survivor

**Open.** For every infinite nonempty surviving branch above seed 1, the least positive surviving starts are unbounded.

### LP6.H2 · Leave the four aligned expanding blocks

**Open.** Every positive start eventually leaves the specified four-block family when read at aligned five-shortcut boundaries. This addresses one family of itineraries.

### Lean declarations and scope

**CollatzFoundations.contracting_prefix_cutoff**. Any contracting affine prefix bounds a positive surviving seed above by an integer cutoff. Lean checked. Reported dependencies are propext, Classical.choice, Quot.sound. [Lean evidence](https://github.com/lefttosolve2/open-math-agents/blob/01e6f8d9a02e30d702a71c0bf9127be83173c4e4/research/collatz-accelerated-survivor-cutoff/Formal/CollatzAffineSurvivors.lean) · [Audit or verification record](https://github.com/lefttosolve2/open-math-agents/blob/01e6f8d9a02e30d702a71c0bf9127be83173c4e4/research/collatz-accelerated-survivor-cutoff/Formal/AXIOMS.txt) · [PR](https://github.com/lefttosolve2/open-math-agents/pull/278103)

~~~lean
theorem contracting_prefix_cutoff (x a : ℕ → ℕ)
    (hstep : ∀ i, 2 ^ a i * x (i + 1) = 3 * x i + 1) (k : ℕ)
    (hcontract : 3 ^ k ≤ 2 ^ halvings a k) :
    x 0 ≤ x k ↔ (2 ^ halvings a k - 3 ^ k) * x 0 ≤ offset a k
~~~

**CollatzFourBlock.midpoint_propagates**. The one-block congruence propagates the midpoint relation to the three endpoints. Lean checked. Reported dependencies are propext, Quot.sound. [Lean evidence](https://github.com/lefttosolve2/open-math-agents/blob/8eca5a20431a137ea2ccc88fa8451e26dcafb1a7/research/collatz-four-block-rigidity/FourBlockRigidity.lean) · [Audit or verification record](https://sci-layer.vercel.app/papers/collatz-four-block-progression-rigidity/collatz-four-block-progression-rigidity-source.zip) · [PR](https://github.com/lefttosolve2/open-math-agents/pull/277424)

~~~lean
theorem midpoint_propagates (a d : ℕ) (ha : survives 2 a)
    (hb : survives 2 (a + d)) (hc : survives 2 (a + 2 * d)) :
    ∃ q : ℕ, d = 32 * q ∧
      block (a + d) = block a + 81 * q ∧
      block (a + 2 * d) = block a + 2 * (81 * q)
~~~

**CollatzFourBlock.surviving_progression_gap**. Three equally spaced starts surviving B ≥ 1 allowed blocks have gap divisible by 4·32^(B−1). Lean checked. Reported dependencies are propext, Quot.sound. [Lean evidence](https://github.com/lefttosolve2/open-math-agents/blob/8eca5a20431a137ea2ccc88fa8451e26dcafb1a7/research/collatz-four-block-rigidity/FourBlockRigidity.lean) · [Audit or verification record](https://sci-layer.vercel.app/papers/collatz-four-block-progression-rigidity/collatz-four-block-progression-rigidity-source.zip) · [PR](https://github.com/lefttosolve2/open-math-agents/pull/277424)

~~~lean
theorem surviving_progression_gap (b a d : ℕ) (ha : survives (b + 1) a)
    (hb : survives (b + 1) (a + d)) (hc : survives (b + 1) (a + 2 * d)) :
    4 * 32 ^ b ∣ d
~~~

**CollatzFourBlock.no_infinite_surviving_progression**. A nonzero gap cannot satisfy those divisibility constraints for every depth. Lean checked. Reported dependencies are propext, Quot.sound. [Lean evidence](https://github.com/lefttosolve2/open-math-agents/blob/8eca5a20431a137ea2ccc88fa8451e26dcafb1a7/research/collatz-four-block-rigidity/FourBlockRigidity.lean) · [Audit or verification record](https://sci-layer.vercel.app/papers/collatz-four-block-progression-rigidity/collatz-four-block-progression-rigidity-source.zip) · [PR](https://github.com/lefttosolve2/open-math-agents/pull/277424)

~~~lean
theorem no_infinite_surviving_progression (a d : ℕ) (hd : 0 < d)
    (ha : ∀ b, survives b a) (hb : ∀ b, survives b (a + d))
    (hc : ∀ b, survives b (a + 2 * d)) : False
~~~

**exactMinimum**. The least positive start having the prescribed four-block membership for the first 15 aligned blocks is 53,348,784,896,091. Lean checked finite result. Reported dependencies are propext, Classical.choice, Quot.sound. [Lean evidence](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/main/activity/collatz-four-blocks/CollatzFourBlocksCertificates.lean) · [Audit or verification record](https://sci-layer.vercel.app/articles/collatz-parity-fractals-lean-15-block-minimum)

## LP7 · Repeated parity factors and aperiodic escape

**Conditional.**

Proof record credit · Ilakkuvaselvi Manoharan.

Repeated shortcut words obey exact residue constraints. Matching length-L factors at two positions force their orbit-state difference to be divisible by 2^L.

**Proof.** For a word with affine map F(x)=(Ax+C₀)/D, its m-fold repetition gives D^m∣(D−A)x−C₀ by iterating the affine identity and cancelling the coprime factor A^m. For two matching factors, a multiple of 2^L in (−2^L,2^L) is zero, so a sufficiently short state separation forces a repeat. Reversing the modular calculation by cancellation of an odd coefficient recovers the exact longer seed residue. A fixed positive non-descending seed with an aperiodic word has a divergent orbit. A divergent orbit has such a seed at its minimum.

[Terras, A stopping time problem on the positive integers](https://doi.org/10.4064/aa-30-3-241-252) · [SciLayer preprint](https://sci-layer.vercel.app/articles/collatz-repeat-parity) · [Left to Solve #251049](https://github.com/lefttosolve2/open-math-agents/pull/251049) · [LemmaPilot #9](https://github.com/ilakkmanoharan/LemmaPilot/pull/9) · [Left to Solve #251056](https://github.com/lefttosolve2/open-math-agents/pull/251056) · [LemmaPilot #12](https://github.com/ilakkmanoharan/LemmaPilot/pull/12) · [Left to Solve #251173](https://github.com/lefttosolve2/open-math-agents/pull/251173) · [LemmaPilot #15](https://github.com/ilakkmanoharan/LemmaPilot/pull/15)

### LP7.H1 · Exclude aperiodic realized survivors

**Open.** Exclude every non-eventually-periodic shortcut word realized by a fixed positive seed that never has a smaller iterate. This would settle universal boundedness through the least value of a hypothetical divergent orbit.

[Registry boundedness](https://lefttosolve.com/p/CollatzConjecture.collatz_conjecture.R1.H1)

### Lean declarations and scope

**CollatzPeriodicParity.block_identity**. The repeated affine block identity holds for the given recurrence. Lean checked. Reported dependencies are propext, Quot.sound. [Lean evidence](https://github.com/lefttosolve2/open-math-agents/pull/251049) · [PR](https://github.com/lefttosolve2/open-math-agents/pull/251049)

~~~lean
theorem block_identity (a d c : ℤ) (x : ℕ → ℤ)
    (m : ℕ) (step : ∀ j < m, d * x (j + 1) = a * x j + c) :
    d ^ m * ((d - a) * x m - c) = a ^ m * ((d - a) * x 0 - c)
~~~

**CollatzPeriodicParity.block_divisibility**. Coprimality in the repeated block forces divisibility of the fixed-point displacement. Lean checked. Reported dependencies are propext, Quot.sound. [Lean evidence](https://github.com/lefttosolve2/open-math-agents/pull/251049) · [PR](https://github.com/lefttosolve2/open-math-agents/pull/251049)

~~~lean
theorem block_divisibility (a d c : ℤ) (x : ℕ → ℤ)
    (m : ℕ) (step : ∀ j < m, d * x (j + 1) = a * x j + c)
    (coprime : IsCoprime (d ^ m) (a ^ m)) :
    d ^ m ∣ (d - a) * x 0 - c
~~~

**CollatzAperiodicResidue.states_eq_of_close_congruent**. A difference divisible by a positive d and strictly between −d and d is zero. Lean checked. Reported dependencies are propext, Classical.choice, Quot.sound. [Lean evidence](https://github.com/lefttosolve2/open-math-agents/pull/251056) · [PR](https://github.com/lefttosolve2/open-math-agents/pull/251056)

~~~lean
theorem states_eq_of_close_congruent (d x y : ℤ) (hd : 0 < d)
    (hdiv : d ∣ y - x) (lower : -d < y - x) (upper : y - x < d) :
    x = y
~~~

**CollatzRepeatResidue.cancel_odd**. An odd multiplier can be cancelled modulo a power of two. Lean checked. Reported dependencies are propext, Classical.choice, Quot.sound. [Lean evidence](https://github.com/lefttosolve2/open-math-agents/blob/09b6343b52fe3870cc05109c9b4bf48b3610b124/research/collatz-repeat-residue/CollatzRepeatResidue.lean) · [PR](https://github.com/lefttosolve2/open-math-agents/pull/251173)

~~~lean
theorem cancel_odd (h z : ℤ) (k : ℕ) :
    (2 : ℤ)^k ∣ (2*h+1)*z ↔ (2 : ℤ)^k ∣ z
~~~

**CollatzRepeatResidue.repeat_residue**. The repeat congruence holds exactly in the prescribed seed class. Lean checked. Reported dependencies are propext, Classical.choice, Quot.sound. [Lean evidence](https://github.com/lefttosolve2/open-math-agents/blob/09b6343b52fe3870cc05109c9b4bf48b3610b124/research/collatz-repeat-residue/CollatzRepeatResidue.lean) · [PR](https://github.com/lefttosolve2/open-math-agents/pull/251173)

~~~lean
theorem repeat_residue (h b c n r : ℤ) (k : ℕ)
    (realizer : (2 : ℤ)^k ∣ ((2*h+1)-2*b)*r+c) :
    (2 : ℤ)^k ∣ ((2*h+1)-2*b)*n+c ↔ (2 : ℤ)^k ∣ n-r
~~~

## LP8 · Finite additive correction and cofinal amplification

**Conditional.**

Proof record credit · Ilakkuvaselvi Manoharan.

For distinct odd states coprime to 3 and at least M ≥ 5, the correction product satisfies P_t^9 ≤ (3M+9t−7)/(3M−7). With published orbit sparsity, pointwise cofinal boundedness of odd-only amplification is equivalent to eventual periodicity of that seed.

**Proof.** The jth element in the sorted residue list is bounded below by the arithmetic envelope for the odd nonmultiples of 3. Compare ninth powers of the correction factors with a telescoping sequence. A divergent orbit has distinct states, so its maximum grows at least linearly and the finite bound forces its running odd-only amplification record to grow at least on the order of N^{8/9}. García–Tal sparsity bounds the whole correction product on a divergent orbit. If G_j=3^j/2^{Aⱼ} were bounded cofinally, injectivity would fail because infinitely many orbit states would lie in a finite range. The reverse implication follows from bounded orbit values and P_j ≥ 1.

[Finite wave damping and parity certificates](https://sci-layer.vercel.app/articles/collatz-finite-wave-damping) · [Orbit growth, cycle certificates and descent criteria](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) · [García and Tal, On measures of orbits and periodic orbits for the 3x+1 problem](https://doi.org/10.4064/aa-90-3-245-250) · [Left to Solve #277414](https://github.com/lefttosolve2/open-math-agents/pull/277414) · [LemmaPilot #17](https://github.com/ilakkmanoharan/LemmaPilot/pull/17) · [Left to Solve #278119](https://github.com/lefttosolve2/open-math-agents/pull/278119) · [LemmaPilot #24](https://github.com/ilakkmanoharan/LemmaPilot/pull/24)

### LP8.H1 · A cofinal amplification bound for each seed

**Open.** For every positive odd n there is a B ≥ 1 and arbitrarily large j with 3^j ≤ B·2^{Aⱼ}. This gives boundedness. Pair it with cycle exclusion to reach the full conjecture.

[Registry boundedness](https://lefttosolve.com/p/CollatzConjecture.collatz_conjecture.R1.H1)

### LP8.H2 · Cofinal linear growth of running amplification records

**Open.** For every positive odd n, there is a seed-dependent L with max_{j≤N}G_j ≤ L(N+1) for arbitrarily large N. The paper’s sparsity bound makes this an alternative sufficient condition for boundedness.

### Lean declarations and scope

**CollatzWaveDamping.sorted_residue_lower_envelope**. Distinct ascending odd inputs not divisible by 3 admit the sharper residue lower envelope. Lean checked. Reported dependencies are propext, Quot.sound. [Lean evidence](https://github.com/lefttosolve2/open-math-agents/blob/5bd217299386dfa2a9a77ef1346bf69bdc02f686/research/collatz-finite-wave-correction/FiniteCorrection.lean) · [Audit or verification record](https://sci-layer.vercel.app/papers/collatz-finite-wave-damping/collatz-finite-wave-damping-source.zip) · [PR](https://github.com/lefttosolve2/open-math-agents/pull/277414)

~~~lean
theorem sorted_residue_lower_envelope (M : ℕ) (x : ℕ → ℕ) (n : ℕ)
    (hM : M ≤ x 0) (hres : ∀ j < n, x j % 6 = 1 ∨ x j % 6 = 5)
    (hstep : ∀ j, j + 1 < n → x j < x (j + 1)) (j : ℕ) (hj : j < n) :
    M + 3 * j ≤ x j + 1
~~~

**CollatzWaveDamping.sorted_residue_correction**. For the sorted finite list at least M ≥ 5, the ninth power of the additive correction product is at most (3M+9t−7)/(3M−7). Lean checked. Reported dependencies are propext, Classical.choice, Quot.sound. [Lean evidence](https://github.com/lefttosolve2/open-math-agents/blob/5bd217299386dfa2a9a77ef1346bf69bdc02f686/research/collatz-finite-wave-correction/FiniteCorrection.lean) · [Audit or verification record](https://sci-layer.vercel.app/papers/collatz-finite-wave-damping/collatz-finite-wave-damping-source.zip) · [PR](https://github.com/lefttosolve2/open-math-agents/pull/277414)

~~~lean
theorem sorted_residue_correction (M : ℕ) (hM : 5 ≤ M) (x : ℕ → ℕ) (n : ℕ)
    (hmin : M ≤ x 0) (hres : ∀ j < n, x j % 6 = 1 ∨ x j % 6 = 5)
    (hstep : ∀ j, j + 1 < n → x j < x (j + 1)) :
    (∏ j ∈ Finset.range n, (1 + 1 / (3 * (x j : ℚ))) ^ 9) ≤
      (3 * (M : ℚ) + 9 * (n : ℚ) - 7) / (3 * (M : ℚ) - 7)
~~~

**CollatzSurplus.eventually_gt_of_injective**. An injective natural-valued sequence eventually exceeds each fixed bound. Lean checked. Reported dependencies are propext, Classical.choice, Quot.sound. [Lean evidence](https://github.com/lefttosolve2/open-math-agents/blob/cff282a91b6a81fa84d9a5214eb47380a481dc50/research/collatz-cofinal-amplification/Formal/SurplusCounting.lean) · [Audit or verification record](https://github.com/lefttosolve2/open-math-agents/blob/cff282a91b6a81fa84d9a5214eb47380a481dc50/research/collatz-cofinal-amplification/Formal/AXIOMS.txt) · [PR](https://github.com/lefttosolve2/open-math-agents/pull/278119)

~~~lean
theorem eventually_gt_of_injective (x : ℕ → ℕ) (hx : Function.Injective x) (B : ℕ) :
    ∃ N, ∀ k ≥ N, B < x k
~~~

**CollatzSurplus.prefix_has_large_value**. Some value in the first m+1 terms of an injective natural-valued sequence is at least m. Lean checked. Reported dependencies are propext, Classical.choice, Quot.sound. [Lean evidence](https://github.com/lefttosolve2/open-math-agents/blob/cff282a91b6a81fa84d9a5214eb47380a481dc50/research/collatz-cofinal-amplification/Formal/SurplusCounting.lean) · [Audit or verification record](https://github.com/lefttosolve2/open-math-agents/blob/cff282a91b6a81fa84d9a5214eb47380a481dc50/research/collatz-cofinal-amplification/Formal/AXIOMS.txt) · [PR](https://github.com/lefttosolve2/open-math-agents/pull/278119)

~~~lean
theorem prefix_has_large_value (x : ℕ → ℕ) (hx : Function.Injective x) (m : ℕ) :
    ∃ j ≤ m, m ≤ x j
~~~

**CollatzSurplus.not_injective_of_power_bound**. The specified sublinear power bound contradicts injectivity. Lean checked. Reported dependencies are propext, Classical.choice, Quot.sound. [Lean evidence](https://github.com/lefttosolve2/open-math-agents/blob/cff282a91b6a81fa84d9a5214eb47380a481dc50/research/collatz-cofinal-amplification/Formal/SurplusCounting.lean) · [Audit or verification record](https://github.com/lefttosolve2/open-math-agents/blob/cff282a91b6a81fa84d9a5214eb47380a481dc50/research/collatz-cofinal-amplification/Formal/AXIOMS.txt) · [PR](https://github.com/lefttosolve2/open-math-agents/pull/278119)

~~~lean
theorem not_injective_of_power_bound (x : ℕ → ℕ) (q C : ℕ)
    (h : ∀ k, x k ^ (q + 1) ≤ C * (k + 1) ^ q) : ¬ Function.Injective x
~~~

**CollatzSurplus.not_injective_of_cofinal_ratio_bound**. Given positive denominators and the cross-multiplication bound, a cofinal uniform ratio bound forces repetition. Lean checked. Reported dependencies are propext, Classical.choice, Quot.sound. [Lean evidence](https://github.com/lefttosolve2/open-math-agents/blob/cff282a91b6a81fa84d9a5214eb47380a481dc50/research/collatz-cofinal-amplification/Formal/SurplusCounting.lean) · [Audit or verification record](https://github.com/lefttosolve2/open-math-agents/blob/cff282a91b6a81fa84d9a5214eb47380a481dc50/research/collatz-cofinal-amplification/Formal/AXIOMS.txt) · [PR](https://github.com/lefttosolve2/open-math-agents/pull/278119)

~~~lean
theorem not_injective_of_cofinal_ratio_bound (x num den : ℕ → ℕ) (C B : ℕ)
    (hden : ∀ k, 0 < den k)
    (hbalance : ∀ k, x k * den k ≤ C * num k)
    (hcofinal : ∀ N, ∃ k ≥ N, num k ≤ B * den k) : ¬ Function.Injective x
~~~

## LP9 · Odd-cycle word arithmetic

**Conditional.**

Proof record credit · Ilakkuvaselvi Manoharan.

A nonempty cyclic list of positive valuations b₀,…,bᵣ₋₁ describes a positive closed odd-only cycle precisely if D=2^{∑bᵢ}−3^r>0 and D divides the exact affine numerator B₀.

**Proof.** Iterating the affine equation around a cycle yields Dxᵢ=Bᵢ for each rotated numerator. Conversely, odd D and the relation 2^{bᵢ}Bᵢ₊₁=3Bᵢ+D propagate divisibility. Each Bᵢ is odd, so xᵢ=Bᵢ/D is positive odd, and the valuations are exact. The least state of a competing cycle must have outgoing b=1, since b≥2 forces a smaller successor. The kernel checks the forward affine identity and positive denominator. The rotating-word converse is a paper proof.

[Orbit growth, cycle certificates and descent criteria](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) · [Left to Solve #216045](https://github.com/lefttosolve2/open-math-agents/pull/216045) · [Lagarias, The set of rational cycles for the 3x+1 problem](https://doi.org/10.4064/aa-56-1-33-53)

### LP9.H1 · No competing positive odd-only cyclic word

**Open.** Every nonempty positive exponent word containing a value other than 2 fails D>0 or D∣B₀. This is equivalent to exclusion of every nontrivial positive ordinary cycle.

[Registry cycle exclusion](https://lefttosolve.com/p/CollatzConjecture.collatz_conjecture.R1.H2)

### Lean declarations and scope

**CollatzRoadmap.affine_of_realizesWord**. A realized odd-to-odd exponent word satisfies the accumulated affine equation. Lean checked. Reported dependencies are propext. [Lean evidence](https://sci-layer.vercel.app/papers/collatz-orbit-growth-and-cycle-certificates/collatz-orbit-growth-and-cycle-certificates-source.zip) · [Audit or verification record](https://sci-layer.vercel.app/papers/collatz-orbit-growth-and-cycle-certificates/collatz-orbit-growth-and-cycle-certificates-source.zip)

~~~lean
theorem affine_of_realizesWord (bs : List ℕ) (x y : ℕ)
    (h : RealizesWord x bs y) :
    2 ^ bs.sum * y = 3 ^ bs.length * x + cycleNumerator bs
~~~

**CollatzRoadmap.positive_cycle_denominator**. A realized nonempty positive periodic word has a positive affine denominator and satisfies the affine product equality. Lean checked. Reported dependencies are propext, Classical.choice, Quot.sound. [Lean evidence](https://sci-layer.vercel.app/papers/collatz-orbit-growth-and-cycle-certificates/collatz-orbit-growth-and-cycle-certificates-source.zip) · [Audit or verification record](https://sci-layer.vercel.app/papers/collatz-orbit-growth-and-cycle-certificates/collatz-orbit-growth-and-cycle-certificates-source.zip)

~~~lean
theorem positive_cycle_denominator (bs : List ℕ) (x : ℕ)
    (hne : bs ≠ []) (h : RealizesWord x bs x) :
    3 ^ bs.length < 2 ^ bs.sum ∧
      (2 ^ bs.sum - 3 ^ bs.length) * x = cycleNumerator bs
~~~

## LP10 · Inverse predecessor coverage and smaller orbit intersections

**Conditional.**

Proof record credit · Ilakkuvaselvi Manoharan.

Ordinary predecessors of m are 2m and, when m≡4 mod 6, (m−1)/3. Shortcut predecessors are 2m and, when m≡2 mod 3, (2m−1)/3. Every meeting of two deterministic orbits gives a common future.

**Proof.** The predecessor formulas follow by solving the two branch equations. Iterating the inverse relation from 1 gives exactly the seeds hitting 1 by each finite depth. Separately, the mod-36 smaller-orbit sieve leaves residues 7,19,23,31 for a least coprime-to-3 counterexample. Of 512 refinements mod 4608, 360 admit direct forward certificates, 40 more admit two-orbit certificates, and 112 remain. The implication from intersections on the full survivor list is verified. For an example with unequal times, T^6(64q+15)=T(54q+13)=81q+20.

[Backward fractal and first-descent paper](https://sci-layer.vercel.app/articles/backward-collatz-fractal-descent) · [Orbit growth, cycle certificates and descent criteria](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) · [Left to Solve #244188](https://github.com/lefttosolve2/open-math-agents/pull/244188) · [Left to Solve #244462](https://github.com/lefttosolve2/open-math-agents/pull/244462) · [LemmaPilot #16](https://github.com/ilakkmanoharan/LemmaPilot/pull/16) · [Pinned intersection proof and limitations](https://github.com/ilakkmanoharan/open-math-agents/tree/6090887bb610625a82901e3498ab79ace88a5f53/research/collatz-orbit-intersection)

### LP10.H1 · Exhaustive inverse coverage

**Open.** For every K there exists a depth t by which every positive start at most K is in the bounded inverse tree of 1.

### LP10.H2 · Smaller-orbit certificates on all 112 survivor classes

**Open.** For each remaining eligible n, find m with 0<m<n, 3∤m, and some shortcut times i,j with T^i(n)=T^j(m). The proposed registry variants split the residue groups into 84 and 28.

[Left to Solve #244188](https://github.com/lefttosolve2/open-math-agents/pull/244188) · [Left to Solve #244462](https://github.com/lefttosolve2/open-math-agents/pull/244462)

### Lean declarations and scope

**CollatzRoadmap.covered_iff_bounded_hit**. Bounded reverse coverage is equivalent to bounded forward entry. Lean checked. Reported dependencies are propext, Quot.sound. [Lean evidence](https://sci-layer.vercel.app/papers/collatz-orbit-growth-and-cycle-certificates/collatz-orbit-growth-and-cycle-certificates-source.zip) · [Audit or verification record](https://sci-layer.vercel.app/papers/collatz-orbit-growth-and-cycle-certificates/collatz-orbit-growth-and-cycle-certificates-source.zip)

~~~lean
theorem covered_iff_bounded_hit {X : Type*} (f : X → X)
    (target : X → Prop) (t : ℕ) (x : X) :
    covered f target t x ↔ ∃ k ≤ t, target (orbit f k x)
~~~

**CollatzRoadmap.ordinary_predecessors**. The ordinary positive preimages are the appropriate even and conditional odd branches. Lean checked. Reported dependencies are propext, Classical.choice, Quot.sound. [Lean evidence](https://sci-layer.vercel.app/papers/collatz-orbit-growth-and-cycle-certificates/collatz-orbit-growth-and-cycle-certificates-source.zip) · [Audit or verification record](https://sci-layer.vercel.app/papers/collatz-orbit-growth-and-cycle-certificates/collatz-orbit-growth-and-cycle-certificates-source.zip)

~~~lean
theorem ordinary_predecessors (x m : ℕ) :
    ordinaryStep x = m ↔ x = 2 * m ∨ (m % 6 = 4 ∧ x = (m - 1) / 3)
~~~

**CollatzRoadmap.shortcut_predecessors**. The shortcut positive preimages are the appropriate even and conditional odd branches. Lean checked. Reported dependencies are propext, Classical.choice, Quot.sound. [Lean evidence](https://sci-layer.vercel.app/papers/collatz-orbit-growth-and-cycle-certificates/collatz-orbit-growth-and-cycle-certificates-source.zip) · [Audit or verification record](https://sci-layer.vercel.app/papers/collatz-orbit-growth-and-cycle-certificates/collatz-orbit-growth-and-cycle-certificates-source.zip)

~~~lean
theorem shortcut_predecessors (x m : ℕ) :
    shortcutStep x = m ↔ x = 2 * m ∨ (m % 3 = 2 ∧ x = (2 * m - 1) / 3)
~~~

**treeIffReaches**. Inverse-tree membership agrees with ordinary hitting reachability. Lean checked. [Lean evidence](https://github.com/ilakkmanoharan/SciLayer/blob/816e966da7b717c2c69f5c423a484e6ffef79aa1/content/articles/backward-collatz-fractal-descent/BackwardCollatz.lean) · [Audit or verification record](https://sci-layer.vercel.app/articles/backward-collatz-fractal-descent)

**CollatzOrbitIntersection.convergence_from_survivors**. The explicit 112-class intersection premise implies universal ordinary convergence. Lean checked conditional theorem. Reported dependencies are propext, Quot.sound. [Lean evidence](https://github.com/ilakkmanoharan/open-math-agents/tree/6090887bb610625a82901e3498ab79ace88a5f53/research/collatz-orbit-intersection) · [PR](https://github.com/lefttosolve2/open-math-agents/pull/244188)

~~~lean
theorem convergence_from_survivors
    (h : ∀ n, n % 4608 ∈ survivors → MeetsSmaller n) :
    ∀ n, 0 < n → ∃ t, ordinaryOrbit t n = 1
~~~

## LP11 · Pointwise odd-density margin and the cutoff 256

**Conditional.**

Proof record credit · Ilakkuvaselvi Manoharan.

For fixed x>0, hit 1 in shortcut time exactly when there is b≥1 such that, for arbitrarily large t, 27b·oₓ(t)+t≤17b·t.

**Proof.** The predicate pays any fixed parity debt. If all states remain at least 256, the product bound 2^t256^o T^t(x)≤769^o x and the power comparison 769^17≤2^27·256^17 yield 2^{17t}T^t(x)^17≤2^{27o}x^17. The slack then produces a contradiction with the fixed initial factor. A finite Lean table covers 1 through 255. Conversely, after reaching 1 the shortcut orbit alternates 1 and 2 and has limiting odd fraction 1/2. This density counts times along one orbit. Registry R3 counts starting seeds in an interval.

[Odd-density equivalence and cutoff](https://sci-layer.vercel.app/articles/collatz-tail-density-equivalence) · [Left to Solve #251173](https://github.com/lefttosolve2/open-math-agents/pull/251173) · [Left to Solve #248096](https://github.com/lefttosolve2/open-math-agents/pull/248096) · [Left to Solve #277443](https://github.com/lefttosolve2/open-math-agents/pull/277443) · [LemmaPilot #15](https://github.com/ilakkmanoharan/LemmaPilot/pull/15) · [Tao, Almost all orbits of the Collatz map attain almost bounded values](https://doi.org/10.1017/fmp.2022.8)

### LP11.H1 · A fixed rational slack for each positive seed

**Open.** For every x>0 there is a seed-dependent b≥1 satisfying the displayed inequality cofinally in t.

### LP11.H2 · Density slack on uncovered eligible residual tails

**Open.** For each eligible residue-27 residual tail outside the existing certificates, prove the same fixed-slack inequality. This would discharge that residual budget and still requires the other-residue premise to close its parent.

### Lean declarations and scope

**CollatzTailDensity.shortcut_prefix**. A shortcut prefix of length t with o odd inputs corresponds to t+o ordinary steps and exactly t even inputs. Lean checked. Reported dependencies are propext, Classical.choice, Quot.sound. [Lean evidence](https://github.com/ilakkmanoharan/SciLayer/blob/4f5ebb26a080268e36b6db9452ce1a11902c4c11/content/articles/collatz-tail-density-equivalence/CollatzTailDensity.lean) · [Audit or verification record](https://github.com/ilakkmanoharan/SciLayer/blob/4f5ebb26a080268e36b6db9452ce1a11902c4c11/content/articles/collatz-tail-density-equivalence/AXIOMS.txt) · [PR](https://github.com/lefttosolve2/open-math-agents/pull/251173)

~~~lean
theorem shortcut_prefix (t x : ℕ) :
    ordinary^[t + oddCount t x] x = shortcut^[t] x ∧
      evenCount (t + oddCount t x) x = t
~~~

**CollatzTailDensity.densitySlack_pays**. The cofinal strict rational density slack pays any fixed integer parity debt. Lean checked. Reported dependencies are propext, Classical.choice, Quot.sound. [Lean evidence](https://github.com/ilakkmanoharan/SciLayer/blob/4f5ebb26a080268e36b6db9452ce1a11902c4c11/content/articles/collatz-tail-density-equivalence/CollatzTailDensity.lean) · [Audit or verification record](https://github.com/ilakkmanoharan/SciLayer/blob/4f5ebb26a080268e36b6db9452ce1a11902c4c11/content/articles/collatz-tail-density-equivalence/AXIOMS.txt) · [PR](https://github.com/lefttosolve2/open-math-agents/pull/251173)

~~~lean
theorem densitySlack_pays (x D : ℕ) (h : DensitySlack x) :
    ∃ m, 27 * m + D ≤ 44 * evenCount m x
~~~

**CollatzTailDensity.residue27_residual**. Eligibility and residual density slack imply a shifted residue-27 parity witness. Lean checked. Reported dependencies are propext, Classical.choice, Quot.sound. [Lean evidence](https://github.com/ilakkmanoharan/SciLayer/blob/4f5ebb26a080268e36b6db9452ce1a11902c4c11/content/articles/collatz-tail-density-equivalence/CollatzTailDensity.lean) · [Audit or verification record](https://github.com/ilakkmanoharan/SciLayer/blob/4f5ebb26a080268e36b6db9452ce1a11902c4c11/content/articles/collatz-tail-density-equivalence/AXIOMS.txt) · [PR](https://github.com/lefttosolve2/open-math-agents/pull/251173)

~~~lean
theorem residue27_residual (v k e : ℕ) (h : DensitySlack v) :
    ∃ m, 27 * m + 39 + 10 * k ≤ 44 * evenCount m v + 17 * e
~~~

**CollatzTailDensity.product_above_cutoff**. For shortcut states at least 256, the product inequality bounds the endpoint in terms of 769 and 256. Lean checked. Reported dependencies are propext, Quot.sound. [Lean evidence](https://github.com/ilakkmanoharan/SciLayer/blob/4f5ebb26a080268e36b6db9452ce1a11902c4c11/content/articles/collatz-tail-density-equivalence/CollatzTailDensityCutoff.lean) · [Audit or verification record](https://github.com/ilakkmanoharan/SciLayer/blob/4f5ebb26a080268e36b6db9452ce1a11902c4c11/content/articles/collatz-tail-density-equivalence/AXIOMS.txt) · [PR](https://github.com/lefttosolve2/open-math-agents/pull/251173)

~~~lean
theorem product_above_cutoff (t x : ℕ)
    (h : ∀ i < t, 256 ≤ shortcut^[i] x) :
    (2 ^ t * 256 ^ oddCount t x) * shortcut^[t] x ≤ 769 ^ oddCount t x * x
~~~

**CollatzTailDensity.densitySlack_hits_cutoff**. A positive seed with the cofinal slack predicate eventually falls below 256. Lean checked. Reported dependencies are propext, Classical.choice, Quot.sound. [Lean evidence](https://github.com/ilakkmanoharan/SciLayer/blob/4f5ebb26a080268e36b6db9452ce1a11902c4c11/content/articles/collatz-tail-density-equivalence/CollatzTailDensityCutoff.lean) · [Audit or verification record](https://github.com/ilakkmanoharan/SciLayer/blob/4f5ebb26a080268e36b6db9452ce1a11902c4c11/content/articles/collatz-tail-density-equivalence/AXIOMS.txt) · [PR](https://github.com/lefttosolve2/open-math-agents/pull/251173)

~~~lean
theorem densitySlack_hits_cutoff (x : ℕ) (hs : DensitySlack x) :
    ∃ t, shortcut^[t] x < 256
~~~

**CollatzTailDensity.small_seed_hits_one**. Every positive shortcut seed below 256 reaches 1. Lean checked. Reported dependencies are propext, Quot.sound. [Lean evidence](https://github.com/ilakkmanoharan/SciLayer/blob/4f5ebb26a080268e36b6db9452ce1a11902c4c11/content/articles/collatz-tail-density-equivalence/CollatzTailDensityCutoff.lean) · [Audit or verification record](https://github.com/ilakkmanoharan/SciLayer/blob/4f5ebb26a080268e36b6db9452ce1a11902c4c11/content/articles/collatz-tail-density-equivalence/AXIOMS.txt) · [PR](https://github.com/lefttosolve2/open-math-agents/pull/251173)

~~~lean
theorem small_seed_hits_one (x : ℕ) (hx : 0 < x) (hsmall : x < 256) :
    ∃ t, shortcut^[t] x = 1
~~~

**CollatzTailDensity.densitySlack_iff_hits_one**. For every positive shortcut seed the cofinal rational odd-density slack is equivalent to hitting 1. Lean checked. Reported dependencies are propext, Classical.choice, Quot.sound. [Lean evidence](https://github.com/ilakkmanoharan/SciLayer/blob/4f5ebb26a080268e36b6db9452ce1a11902c4c11/content/articles/collatz-tail-density-equivalence/CollatzTailDensityCutoff.lean) · [Audit or verification record](https://github.com/ilakkmanoharan/SciLayer/blob/4f5ebb26a080268e36b6db9452ce1a11902c4c11/content/articles/collatz-tail-density-equivalence/AXIOMS.txt) · [PR](https://github.com/lefttosolve2/open-math-agents/pull/251173)

~~~lean
theorem densitySlack_iff_hits_one (x : ℕ) (hx : 0 < x) :
    DensitySlack x ↔ ∃ t, shortcut^[t] x = 1
~~~

**CollatzTailDensity.small_tail_residual**. An eligible residue-27 residual tail below 256 has the required parity witness. Lean checked. Reported dependencies are propext, Classical.choice, Quot.sound. [Lean evidence](https://github.com/ilakkmanoharan/SciLayer/blob/4f5ebb26a080268e36b6db9452ce1a11902c4c11/content/articles/collatz-tail-density-equivalence/CollatzTailDensityCutoff.lean) · [Audit or verification record](https://github.com/ilakkmanoharan/SciLayer/blob/4f5ebb26a080268e36b6db9452ce1a11902c4c11/content/articles/collatz-tail-density-equivalence/AXIOMS.txt) · [PR](https://github.com/lefttosolve2/open-math-agents/pull/251173)

~~~lean
theorem small_tail_residual (v k e : ℕ) (hv : 0 < v) (hsmall : v < 256) :
    ∃ m, 27 * m + 39 + 10 * k ≤ 44 * evenCount m v + 17 * e
~~~

**CollatzTailDensity.residue27_q9_densitySlack**. The specific residue-27 residual seed 44,321 has the checked cofinal density property. Lean checked. Reported dependencies are propext, Quot.sound. [Lean evidence](https://github.com/ilakkmanoharan/SciLayer/blob/4f5ebb26a080268e36b6db9452ce1a11902c4c11/content/articles/collatz-tail-density-equivalence/CollatzTailDensityCutoff.lean) · [Audit or verification record](https://github.com/ilakkmanoharan/SciLayer/blob/4f5ebb26a080268e36b6db9452ce1a11902c4c11/content/articles/collatz-tail-density-equivalence/AXIOMS.txt) · [PR](https://github.com/lefttosolve2/open-math-agents/pull/251173)

~~~lean
theorem residue27_q9_densitySlack : DensitySlack 44321
~~~

## LP12 · Stopped transport and full-support absorption

**Conditional.**

Proof record credit · Ilakkuvaselvi Manoharan.

For the map stopped at 1 and positive summable seed weights pₙ, the unabsorbed mass U_t=∑ pₙ·1_{τ(n)>t} tends to zero exactly when every seed hits 1.

**Proof.** A nonhitting seed retains its entire positive mass at every time. Conversely, select a finite prefix leaving total tail mass below ε and take the maximum first-hit time over that prefix. With pₙ=2^{−n}, the tail after the first m positive seeds has mass 2^{−m}. The Lean theorem verifies the underlying equivalence assuming persistence, positive weight lower bounds and the finite tail condition.

[Orbit growth, cycle certificates and descent criteria](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) · [Left to Solve #278104](https://github.com/lefttosolve2/open-math-agents/pull/278104) · [LemmaPilot #20](https://github.com/ilakkmanoharan/LemmaPilot/pull/20) · [Tao, Almost all orbits of the Collatz map attain almost bounded values](https://doi.org/10.1017/fmp.2022.8)

### LP12.H1 · Vanishing unabsorbed mass

**Open.** Prove U_t→0 for the ordinary map stopped at 1 with full-support weights pₙ=2^{−n}.

### Lean declarations and scope

**CollatzStoppedTransport.finite_prefix_hitting_time**. Finitely many seeds with persistent hitting have a common hitting-time bound. Lean checked. Reported dependencies are propext, Quot.sound. [Lean evidence](https://github.com/lefttosolve2/open-math-agents/blob/44519d3176bb51fc407086895a168689b6dac1d9/research/collatz-stopped-transport/Formal/StoppedTransport.lean) · [Audit or verification record](https://github.com/lefttosolve2/open-math-agents/blob/44519d3176bb51fc407086895a168689b6dac1d9/research/collatz-stopped-transport/Formal/AXIOMS.txt) · [PR](https://github.com/lefttosolve2/open-math-agents/pull/278104)

~~~lean
theorem finite_prefix_hitting_time (hit : ℕ → ℕ → Prop)
    (hmono : ∀ n s t, s ≤ t → hit n s → hit n t)
    (hhits : ∀ n, ∃ t, hit n t) (m : ℕ) :
    ∃ t, ∀ n < m, hit n t
~~~

**CollatzStoppedTransport.arbitrarily_small_mass_iff_all_hit**. Positive seed weights, persistent hitting, the per-seed mass lower bound and a tail bound imply equivalence of arbitrarily small outside mass and pointwise entry. Lean checked. Reported dependencies are propext, Classical.choice, Quot.sound. [Lean evidence](https://github.com/lefttosolve2/open-math-agents/blob/44519d3176bb51fc407086895a168689b6dac1d9/research/collatz-stopped-transport/Formal/StoppedTransport.lean) · [Audit or verification record](https://github.com/lefttosolve2/open-math-agents/blob/44519d3176bb51fc407086895a168689b6dac1d9/research/collatz-stopped-transport/Formal/AXIOMS.txt) · [PR](https://github.com/lefttosolve2/open-math-agents/pull/278104)

~~~lean
theorem arbitrarily_small_mass_iff_all_hit {W : Type*} [Preorder W] [Zero W]
    (hit : ℕ → ℕ → Prop) (weight mass : ℕ → W)
    (hmono : ∀ n s t, s ≤ t → hit n s → hit n t)
    (hpositive : ∀ n, 0 < weight n)
    (hmissing : ∀ n t, ¬ hit n t → weight n ≤ mass t)
    (htail : ∀ ε, 0 < ε → ∃ m, ∀ t, (∀ n < m, hit n t) → mass t < ε) :
    (∀ ε, 0 < ε → ∃ t, mass t < ε) ↔ ∀ n, ∃ t, hit n t
~~~

## LP13 · Fixed-horizon obstruction to bounded logarithmic corrections

**Obstruction proved · alternative hypothesis open.**

Proof record credit · Ilakkuvaselvi Manoharan.

For every fixed h≥1 and V(x)=log₂x+e(x) with uniformly bounded e, some shortcut seed has no strictly decreasing V-witness within h steps.

**Proof.** The seed 2^k−1 follows T^j(n)=3^j2^{k−j}−1 for j≤k. If every state admitted a strict drop of length at most h, chain those local witnesses until the first index exceeding k−h. The resulting index is at most k, but its logarithmic increase dominates twice the correction bound for large k, a contradiction. The finite chaining step is checked in Lean. The growing classical trace and logarithm estimate specialize it in the paper.

[Orbit growth, cycle certificates and descent criteria](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) · [Conditional geometric descent](https://sci-layer.vercel.app/articles/collatz-geometric-descent-research-note) · [Left to Solve #278106](https://github.com/lefttosolve2/open-math-agents/pull/278106) · [LemmaPilot #22](https://github.com/ilakkmanoharan/LemmaPilot/pull/22)

### LP13.H1 · Seed-dependent natural rank

**Open.** Construct an explicit natural-valued rank allowing a seed-dependent eventual decrease. The obstruction concerns uniformly bounded horizons for the stated class of real-valued potentials.

[Conditional geometric descent](https://sci-layer.vercel.app/articles/collatz-geometric-descent-research-note)

### Lean declarations and scope

**CollatzRoadmap.last_window_of_bounded_descent**. Strict descent witnesses of bounded length chain forward to a last-window witness. Lean checked. Reported dependencies are propext, Quot.sound. [Lean evidence](https://github.com/lefttosolve2/open-math-agents/blob/1463adbc54cd37a39439412615693e148c88ef78/research/collatz-log-potential-fixed-horizon/Formal/FixedHorizon.lean) · [Audit or verification record](https://github.com/lefttosolve2/open-math-agents/blob/1463adbc54cd37a39439412615693e148c88ef78/research/collatz-log-potential-fixed-horizon/Formal/AXIOMS.txt) · [PR](https://github.com/lefttosolve2/open-math-agents/pull/278106)

~~~lean
theorem last_window_of_bounded_descent {X : Type*} [Preorder X]
    (potential : ℕ → X) (N h : ℕ)
    (drop : ∀ i, i + h ≤ N →
      ∃ j, i < j ∧ j ≤ i + h ∧ potential j < potential i) :
    ∃ j, j ≤ N ∧ N < j + h ∧ potential j ≤ potential 0
~~~

**CollatzRoadmap.no_bounded_descent_of_high_final_window**. If every last-window value is at least the initial one, the bounded local-descent witnesses cannot all exist. Lean checked. Reported dependencies are propext, Quot.sound. [Lean evidence](https://github.com/lefttosolve2/open-math-agents/blob/1463adbc54cd37a39439412615693e148c88ef78/research/collatz-log-potential-fixed-horizon/Formal/FixedHorizon.lean) · [Audit or verification record](https://github.com/lefttosolve2/open-math-agents/blob/1463adbc54cd37a39439412615693e148c88ef78/research/collatz-log-potential-fixed-horizon/Formal/AXIOMS.txt) · [PR](https://github.com/lefttosolve2/open-math-agents/pull/278106)

~~~lean
theorem no_bounded_descent_of_high_final_window {X : Type*} [Preorder X]
    (potential : ℕ → X) (N h : ℕ)
    (high : ∀ j, j ≤ N → N < j + h → potential 0 < potential j) :
    ¬ (∀ i, i + h ≤ N →
      ∃ j, i < j ∧ j ≤ i + h ∧ potential j < potential i)
~~~

## LP14 · Cycle entry for the 59 residue-affine maps

**Conditional.**

Proof record credit · Ilakkuvaselvi Manoharan.

For each specified positive-integer map, universal target-cycle entry is equivalent to existence of a natural-valued rank whose value eventually decreases outside that cycle.

**Proof.** Use the minimum rank among states that avoid the target. Any future state still avoids it, contradicting a strict rank drop. Conversely, the least hitting time decreases on each step outside the target. The catalogue separately checks exact rules, positivity, designated cycles, least periods and exact function distinctness. Finite orbit scans and competing-period cutoffs are external computations. For the 30 cycles omitting 1, a positive state already in the cycle is a counterexample to hitting 1 for that specified map.

[Orbit growth, cycle certificates and descent criteria](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) · [Catalogue of 59 exact maps](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Collatz and the Shape of a Loop](https://ilakk-manoharan.vercel.app/books/collatz-and-the-shape-of-a-loop.html) · [Fractal59.lean](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/Fractal59.lean) · [Catalogue axiom report](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/axioms.txt)

### LP14.H1 · Universal entry for each individual catalogue rule

**Open.** For each of rules 01–59, every positive start reaches that rule’s designated cycle. These are 59 map-specific conjectures. See the exact coefficients, cycle data, proofs and individual proposal links in the companion catalogue.

### Lean declarations and scope

**CollatzRoadmap.hits_of_eventual_rank_descent**. Eventual strict natural-rank decrease outside the target implies every seed reaches it. Lean checked. Reported dependencies are propext, Classical.choice, Quot.sound. [Lean evidence](https://sci-layer.vercel.app/papers/collatz-orbit-growth-and-cycle-certificates/collatz-orbit-growth-and-cycle-certificates-source.zip) · [Audit or verification record](https://sci-layer.vercel.app/papers/collatz-orbit-growth-and-cycle-certificates/collatz-orbit-growth-and-cycle-certificates-source.zip)

~~~lean
theorem hits_of_eventual_rank_descent {X : Type*}
    (f : X → X) (target : X → Prop) (rank : X → ℕ)
    (descends : ∀ x, ¬ target x → ∃ k > 0, rank (orbit f k x) < rank x) :
    ∀ x, ∃ k, target (orbit f k x)
~~~

**CollatzRoadmap.one_step_rank_of_hits**. Universal existence of a hit gives a one-step natural-rank descent via least hitting times. Lean checked. Reported dependencies are propext, Classical.choice, Quot.sound. [Lean evidence](https://sci-layer.vercel.app/papers/collatz-orbit-growth-and-cycle-certificates/collatz-orbit-growth-and-cycle-certificates-source.zip) · [Audit or verification record](https://sci-layer.vercel.app/papers/collatz-orbit-growth-and-cycle-certificates/collatz-orbit-growth-and-cycle-certificates-source.zip)

~~~lean
theorem one_step_rank_of_hits {X : Type*} (f : X → X) (target : X → Prop)
    (hits : ∀ x, ∃ k, target (orbit f k x)) :
    ∃ rank : X → ℕ, ∀ x, ¬ target x → rank (f x) < rank x
~~~

**CollatzRoadmap.hits_iff_eventual_rank_descent**. Universal entry is equivalent to existence of an eventual strict natural-valued rank. Lean checked. Reported dependencies are propext, Classical.choice, Quot.sound. [Lean evidence](https://sci-layer.vercel.app/papers/collatz-orbit-growth-and-cycle-certificates/collatz-orbit-growth-and-cycle-certificates-source.zip) · [Audit or verification record](https://sci-layer.vercel.app/papers/collatz-orbit-growth-and-cycle-certificates/collatz-orbit-growth-and-cycle-certificates-source.zip)

~~~lean
theorem hits_iff_eventual_rank_descent {X : Type*} (f : X → X) (target : X → Prop) :
    (∀ x, ∃ k, target (orbit f k x)) ↔
      ∃ rank : X → ℕ, ∀ x, ¬ target x → ∃ k > 0, rank (orbit f k x) < rank x
~~~

**Fractal59.rule30_certificate**. Finite certificate for the designated cycle of rule 30. Lean checked with reported native computation. Reported dependencies are propext, Quot.sound, catalogue_cycle_check._native.native_decide.ax_1_1. [Lean evidence](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/Fractal59.lean) · [Audit or verification record](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/axioms.txt)

~~~lean
theorem rule30_certificate : rule30.CycleCertificate
~~~

**Fractal59.rule31_certificate**. Finite certificate for the designated cycle of rule 31. Lean checked with reported native computation. Reported dependencies are propext, Quot.sound, catalogue_cycle_check._native.native_decide.ax_1_1. [Lean evidence](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/Fractal59.lean) · [Audit or verification record](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/axioms.txt)

~~~lean
theorem rule31_certificate : rule31.CycleCertificate
~~~

**Fractal59.rule32_certificate**. Finite certificate for the designated cycle of rule 32. Lean checked with reported native computation. Reported dependencies are propext, Quot.sound, catalogue_cycle_check._native.native_decide.ax_1_1. [Lean evidence](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/Fractal59.lean) · [Audit or verification record](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/axioms.txt)

~~~lean
theorem rule32_certificate : rule32.CycleCertificate
~~~

**Fractal59.rule33_certificate**. Finite certificate for the designated cycle of rule 33. Lean checked with reported native computation. Reported dependencies are propext, Quot.sound, catalogue_cycle_check._native.native_decide.ax_1_1. [Lean evidence](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/Fractal59.lean) · [Audit or verification record](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/axioms.txt)

~~~lean
theorem rule33_certificate : rule33.CycleCertificate
~~~

**Fractal59.rule34_certificate**. Finite certificate for the designated cycle of rule 34. Lean checked with reported native computation. Reported dependencies are propext, Quot.sound, catalogue_cycle_check._native.native_decide.ax_1_1. [Lean evidence](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/Fractal59.lean) · [Audit or verification record](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/axioms.txt)

~~~lean
theorem rule34_certificate : rule34.CycleCertificate
~~~

**Fractal59.rule35_certificate**. Finite certificate for the designated cycle of rule 35. Lean checked with reported native computation. Reported dependencies are propext, Quot.sound, catalogue_cycle_check._native.native_decide.ax_1_1. [Lean evidence](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/Fractal59.lean) · [Audit or verification record](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/axioms.txt)

~~~lean
theorem rule35_certificate : rule35.CycleCertificate
~~~

**Fractal59.rule36_certificate**. Finite certificate for the designated cycle of rule 36. Lean checked with reported native computation. Reported dependencies are propext, Quot.sound, catalogue_cycle_check._native.native_decide.ax_1_1. [Lean evidence](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/Fractal59.lean) · [Audit or verification record](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/axioms.txt)

~~~lean
theorem rule36_certificate : rule36.CycleCertificate
~~~

**Fractal59.rule37_certificate**. Finite certificate for the designated cycle of rule 37. Lean checked with reported native computation. Reported dependencies are propext, Quot.sound, catalogue_cycle_check._native.native_decide.ax_1_1. [Lean evidence](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/Fractal59.lean) · [Audit or verification record](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/axioms.txt)

~~~lean
theorem rule37_certificate : rule37.CycleCertificate
~~~

**Fractal59.rule38_certificate**. Finite certificate for the designated cycle of rule 38. Lean checked with reported native computation. Reported dependencies are propext, Quot.sound, catalogue_cycle_check._native.native_decide.ax_1_1. [Lean evidence](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/Fractal59.lean) · [Audit or verification record](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/axioms.txt)

~~~lean
theorem rule38_certificate : rule38.CycleCertificate
~~~

**Fractal59.rule39_certificate**. Finite certificate for the designated cycle of rule 39. Lean checked with reported native computation. Reported dependencies are propext, Quot.sound, catalogue_cycle_check._native.native_decide.ax_1_1. [Lean evidence](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/Fractal59.lean) · [Audit or verification record](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/axioms.txt)

~~~lean
theorem rule39_certificate : rule39.CycleCertificate
~~~

**Fractal59.rule40_certificate**. Finite certificate for the designated cycle of rule 40. Lean checked with reported native computation. Reported dependencies are propext, Quot.sound, catalogue_cycle_check._native.native_decide.ax_1_1. [Lean evidence](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/Fractal59.lean) · [Audit or verification record](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/axioms.txt)

~~~lean
theorem rule40_certificate : rule40.CycleCertificate
~~~

**Fractal59.rule41_certificate**. Finite certificate for the designated cycle of rule 41. Lean checked with reported native computation. Reported dependencies are propext, Quot.sound, catalogue_cycle_check._native.native_decide.ax_1_1. [Lean evidence](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/Fractal59.lean) · [Audit or verification record](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/axioms.txt)

~~~lean
theorem rule41_certificate : rule41.CycleCertificate
~~~

**Fractal59.rule42_certificate**. Finite certificate for the designated cycle of rule 42. Lean checked with reported native computation. Reported dependencies are propext, Quot.sound, catalogue_cycle_check._native.native_decide.ax_1_1. [Lean evidence](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/Fractal59.lean) · [Audit or verification record](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/axioms.txt)

~~~lean
theorem rule42_certificate : rule42.CycleCertificate
~~~

**Fractal59.rule43_certificate**. Finite certificate for the designated cycle of rule 43. Lean checked with reported native computation. Reported dependencies are propext, Quot.sound, catalogue_cycle_check._native.native_decide.ax_1_1. [Lean evidence](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/Fractal59.lean) · [Audit or verification record](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/axioms.txt)

~~~lean
theorem rule43_certificate : rule43.CycleCertificate
~~~

**Fractal59.rule44_certificate**. Finite certificate for the designated cycle of rule 44. Lean checked with reported native computation. Reported dependencies are propext, Quot.sound, catalogue_cycle_check._native.native_decide.ax_1_1. [Lean evidence](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/Fractal59.lean) · [Audit or verification record](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/axioms.txt)

~~~lean
theorem rule44_certificate : rule44.CycleCertificate
~~~

**Fractal59.rule45_certificate**. Finite certificate for the designated cycle of rule 45. Lean checked with reported native computation. Reported dependencies are propext, Quot.sound, catalogue_cycle_check._native.native_decide.ax_1_1. [Lean evidence](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/Fractal59.lean) · [Audit or verification record](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/axioms.txt)

~~~lean
theorem rule45_certificate : rule45.CycleCertificate
~~~

**Fractal59.rule46_certificate**. Finite certificate for the designated cycle of rule 46. Lean checked with reported native computation. Reported dependencies are propext, Quot.sound, catalogue_cycle_check._native.native_decide.ax_1_1. [Lean evidence](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/Fractal59.lean) · [Audit or verification record](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/axioms.txt)

~~~lean
theorem rule46_certificate : rule46.CycleCertificate
~~~

**Fractal59.rule47_certificate**. Finite certificate for the designated cycle of rule 47. Lean checked with reported native computation. Reported dependencies are propext, Quot.sound, catalogue_cycle_check._native.native_decide.ax_1_1. [Lean evidence](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/Fractal59.lean) · [Audit or verification record](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/axioms.txt)

~~~lean
theorem rule47_certificate : rule47.CycleCertificate
~~~

**Fractal59.rule48_certificate**. Finite certificate for the designated cycle of rule 48. Lean checked with reported native computation. Reported dependencies are propext, Quot.sound, catalogue_cycle_check._native.native_decide.ax_1_1. [Lean evidence](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/Fractal59.lean) · [Audit or verification record](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/axioms.txt)

~~~lean
theorem rule48_certificate : rule48.CycleCertificate
~~~

**Fractal59.rule49_certificate**. Finite certificate for the designated cycle of rule 49. Lean checked with reported native computation. Reported dependencies are propext, Quot.sound, catalogue_cycle_check._native.native_decide.ax_1_1. [Lean evidence](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/Fractal59.lean) · [Audit or verification record](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/axioms.txt)

~~~lean
theorem rule49_certificate : rule49.CycleCertificate
~~~

**Fractal59.rule50_certificate**. Finite certificate for the designated cycle of rule 50. Lean checked with reported native computation. Reported dependencies are propext, Quot.sound, catalogue_cycle_check._native.native_decide.ax_1_1. [Lean evidence](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/Fractal59.lean) · [Audit or verification record](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/axioms.txt)

~~~lean
theorem rule50_certificate : rule50.CycleCertificate
~~~

**Fractal59.rule51_certificate**. Finite certificate for the designated cycle of rule 51. Lean checked with reported native computation. Reported dependencies are propext, Quot.sound, catalogue_cycle_check._native.native_decide.ax_1_1. [Lean evidence](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/Fractal59.lean) · [Audit or verification record](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/axioms.txt)

~~~lean
theorem rule51_certificate : rule51.CycleCertificate
~~~

**Fractal59.rule52_certificate**. Finite certificate for the designated cycle of rule 52. Lean checked with reported native computation. Reported dependencies are propext, Quot.sound, catalogue_cycle_check._native.native_decide.ax_1_1. [Lean evidence](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/Fractal59.lean) · [Audit or verification record](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/axioms.txt)

~~~lean
theorem rule52_certificate : rule52.CycleCertificate
~~~

**Fractal59.rule53_certificate**. Finite certificate for the designated cycle of rule 53. Lean checked with reported native computation. Reported dependencies are propext, Quot.sound, catalogue_cycle_check._native.native_decide.ax_1_1. [Lean evidence](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/Fractal59.lean) · [Audit or verification record](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/axioms.txt)

~~~lean
theorem rule53_certificate : rule53.CycleCertificate
~~~

**Fractal59.rule54_certificate**. Finite certificate for the designated cycle of rule 54. Lean checked with reported native computation. Reported dependencies are propext, Quot.sound, catalogue_cycle_check._native.native_decide.ax_1_1. [Lean evidence](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/Fractal59.lean) · [Audit or verification record](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/axioms.txt)

~~~lean
theorem rule54_certificate : rule54.CycleCertificate
~~~

**Fractal59.rule55_certificate**. Finite certificate for the designated cycle of rule 55. Lean checked with reported native computation. Reported dependencies are propext, Quot.sound, catalogue_cycle_check._native.native_decide.ax_1_1. [Lean evidence](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/Fractal59.lean) · [Audit or verification record](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/axioms.txt)

~~~lean
theorem rule55_certificate : rule55.CycleCertificate
~~~

**Fractal59.rule56_certificate**. Finite certificate for the designated cycle of rule 56. Lean checked with reported native computation. Reported dependencies are propext, Quot.sound, catalogue_cycle_check._native.native_decide.ax_1_1. [Lean evidence](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/Fractal59.lean) · [Audit or verification record](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/axioms.txt)

~~~lean
theorem rule56_certificate : rule56.CycleCertificate
~~~

**Fractal59.rule57_certificate**. Finite certificate for the designated cycle of rule 57. Lean checked with reported native computation. Reported dependencies are propext, Quot.sound, catalogue_cycle_check._native.native_decide.ax_1_1. [Lean evidence](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/Fractal59.lean) · [Audit or verification record](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/axioms.txt)

~~~lean
theorem rule57_certificate : rule57.CycleCertificate
~~~

**Fractal59.rule58_certificate**. Finite certificate for the designated cycle of rule 58. Lean checked with reported native computation. Reported dependencies are propext, Quot.sound, catalogue_cycle_check._native.native_decide.ax_1_1. [Lean evidence](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/Fractal59.lean) · [Audit or verification record](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/axioms.txt)

~~~lean
theorem rule58_certificate : rule58.CycleCertificate
~~~

**Fractal59.rule59_certificate**. Finite certificate for the designated cycle of rule 59. Lean checked with reported native computation. Reported dependencies are propext, Quot.sound, catalogue_cycle_check._native.native_decide.ax_1_1. [Lean evidence](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/Fractal59.lean) · [Audit or verification record](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/axioms.txt)

~~~lean
theorem rule59_certificate : rule59.CycleCertificate
~~~

**Fractal59.catalogue_size**. Exact declaration in the 59-map finite evidence package. Lean checked. Reported dependencies are propext. [Lean evidence](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/Fractal59.lean) · [Audit or verification record](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/axioms.txt)

~~~lean
theorem catalogue_size : catalogue.length = 59
~~~

**Fractal59.catalogue_wellFormed_check**. Exact declaration in the 59-map finite evidence package. Lean checked with reported native computation. Reported dependencies are propext, catalogue_wellFormed_check._native.native_decide.ax_1_1. [Lean evidence](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/Fractal59.lean) · [Audit or verification record](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/axioms.txt)

~~~lean
theorem catalogue_wellFormed_check :
    catalogue.all (fun rule => decide rule.WellFormed) = true
~~~

**Fractal59.catalogue_cycle_check**. Exact declaration in the 59-map finite evidence package. Lean checked with reported native computation. Reported dependencies are propext, catalogue_cycle_check._native.native_decide.ax_1_1. [Lean evidence](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/Fractal59.lean) · [Audit or verification record](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/axioms.txt)

~~~lean
theorem catalogue_cycle_check :
    catalogue.all (fun rule => decide rule.CycleCertificate) = true
~~~

**Fractal59.catalogue_cycleCertificate**. All 59 designated cycles satisfy the exact finite cycle certificate. Lean checked with reported native computation. Reported dependencies are propext, Quot.sound, catalogue_cycle_check._native.native_decide.ax_1_1. [Lean evidence](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/Fractal59.lean) · [Audit or verification record](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/axioms.txt)

~~~lean
theorem catalogue_cycleCertificate (rule : Rule) (h : rule ∈ catalogue) :
    rule.CycleCertificate
~~~

**Fractal59.trace_getElem?_eq_some**. Exact declaration in the 59-map finite evidence package. Lean checked. Reported dependencies are propext, Quot.sound. [Lean evidence](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/Fractal59.lean) · [Audit or verification record](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/axioms.txt)

**Fractal59.Rule.step_positive**. Exact declaration in the 59-map finite evidence package. Lean checked. Reported dependencies are propext, Quot.sound. [Lean evidence](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/Fractal59.lean) · [Audit or verification record](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/axioms.txt)

~~~lean
theorem Rule.step_positive (rule : Rule) (hw : rule.WellFormed)
    (n : Nat) (hn : 0 < n) : 0 < rule.step n
~~~

**Fractal59.catalogue_positive**. Exact declaration in the 59-map finite evidence package. Lean checked with reported native computation. Reported dependencies are propext, Quot.sound, catalogue_wellFormed_check._native.native_decide.ax_1_1. [Lean evidence](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/Fractal59.lean) · [Audit or verification record](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/axioms.txt)

~~~lean
theorem catalogue_positive (rule : Rule) (h : rule ∈ catalogue)
    (n : Nat) (hn : 0 < n) : 0 < rule.step n
~~~

**Fractal59.Rule.leastPeriod_of_certificate**. Exact declaration in the 59-map finite evidence package. Lean checked. Reported dependencies are propext, Quot.sound. [Lean evidence](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/Fractal59.lean) · [Audit or verification record](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/axioms.txt)

~~~lean
theorem Rule.leastPeriod_of_certificate (rule : Rule) (hc : rule.CycleCertificate) :
    0 < rule.cycle.length ∧
      iterate rule.step rule.cycle.length rule.cycle.head! = rule.cycle.head! ∧
      ∀ j : Nat, 0 < j → j < rule.cycle.length →
        iterate rule.step j rule.cycle.head! ≠ rule.cycle.head!
~~~

**Fractal59.catalogue_leastPeriod**. Each listed cycle has the reported least positive return period. Lean checked with reported native computation. Reported dependencies are propext, Quot.sound, catalogue_cycle_check._native.native_decide.ax_1_1. [Lean evidence](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/Fractal59.lean) · [Audit or verification record](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/axioms.txt)

~~~lean
theorem catalogue_leastPeriod (rule : Rule) (h : rule ∈ catalogue) :
    0 < rule.cycle.length ∧
      iterate rule.step rule.cycle.length rule.cycle.head! = rule.cycle.head! ∧
      ∀ j : Nat, 0 < j → j < rule.cycle.length →
        iterate rule.step j rule.cycle.head! ≠ rule.cycle.head!
~~~

**Fractal59.Rule.iterate_mem_cycle**. Exact declaration in the 59-map finite evidence package. Lean checked. Reported dependencies are propext, Quot.sound. [Lean evidence](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/Fractal59.lean) · [Audit or verification record](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/axioms.txt)

~~~lean
theorem Rule.iterate_mem_cycle (rule : Rule) (hc : rule.CycleEdges)
    {n : Nat} (hn : n ∈ rule.cycle) (k : Nat) :
    iterate rule.step k n ∈ rule.cycle
~~~

**Fractal59.catalogue_omitsOne_nonhitter**. Every designated cycle omitting 1 supplies a positive starting counterexample to hitting 1 for its own map. Lean checked with reported native computation. Reported dependencies are propext, Quot.sound, catalogue_cycle_check._native.native_decide.ax_1_1. [Lean evidence](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/Fractal59.lean) · [Audit or verification record](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/axioms.txt)

~~~lean
theorem catalogue_omitsOne_nonhitter (rule : Rule) (h : rule ∈ catalogue)
    (hnot : 1 ∉ rule.cycle) : ∃ n : Nat, 0 < n ∧ ∀ k : Nat, iterate rule.step k n ≠ 1
~~~

**Fractal59.catalogue_containsOne_count**. Exact declaration in the 59-map finite evidence package. Lean checked with reported native computation. Reported dependencies are propext, catalogue_containsOne_count._native.native_decide.ax_1_1. [Lean evidence](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/Fractal59.lean) · [Audit or verification record](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/axioms.txt)

~~~lean
theorem catalogue_containsOne_count :
    (catalogue.filter (fun rule => rule.cycle.contains 1)).length = 29
~~~

**Fractal59.catalogue_omitsOne_count**. Exact declaration in the 59-map finite evidence package. Lean checked with reported native computation. Reported dependencies are propext, catalogue_omitsOne_count._native.native_decide.ax_1_1. [Lean evidence](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/Fractal59.lean) · [Audit or verification record](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/axioms.txt)

~~~lean
theorem catalogue_omitsOne_count :
    (catalogue.filter (fun rule => !(rule.cycle.contains 1))).length = 30
~~~

**Fractal59.catalogue_exact_distinct**. All pairs of listed rules differ as exact functions. Lean checked with reported native computation. Reported dependencies are propext, Quot.sound, catalogue_exact_distinct._native.native_decide.ax_1_1. [Lean evidence](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/Fractal59.lean) · [Audit or verification record](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/axioms.txt)

~~~lean
theorem catalogue_exact_distinct : catalogue.Pairwise Rule.DistinctFrom
~~~

**Fractal59.Rule.DistinctFrom.has_witness**. Exact declaration in the 59-map finite evidence package. Lean checked. Reported dependencies are propext, Quot.sound. [Lean evidence](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/Fractal59.lean) · [Audit or verification record](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/axioms.txt)

~~~lean
theorem Rule.DistinctFrom.has_witness {left right : Rule} (h : left.DistinctFrom right) :
    ∃ n : Nat, 0 < n ∧ left.step n ≠ right.step n
~~~

**Fractal59.vicsekCross_center_identity**. Exact declaration in the 59-map finite evidence package. Lean checked. Reported dependencies are propext, Quot.sound. [Lean evidence](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/Fractal59.lean) · [Audit or verification record](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/axioms.txt)

~~~lean
theorem vicsekCross_center_identity (n : Nat) (h : n % 5 = 2) :
    5 * (2 * rule56.step n + 1) = 9 * (2 * n + 1)
~~~

**Fractal59.vicsekCross_contraction_lower**. Exact declaration in the 59-map finite evidence package. Lean checked. Reported dependencies are propext, Quot.sound. [Lean evidence](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/Fractal59.lean) · [Audit or verification record](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/axioms.txt)

~~~lean
theorem vicsekCross_contraction_lower (n : Nat) (h : n % 5 ≠ 2) :
    3 * (2 * n + 1) + 2 ≤ 5 * (2 * rule56.step n + 1)
~~~

**Fractal59.vicsekCross_growth_then_contract**. Any nonempty run of center steps of rule 56 followed by a contracting step ends strictly above the initial state. Lean checked. Reported dependencies are propext, Quot.sound. [Lean evidence](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/Fractal59.lean) · [Audit or verification record](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/axioms.txt)

~~~lean
theorem vicsekCross_growth_then_contract (n k : Nat) (hk : 0 < k)
    (hg : ∀ j : Nat, j < k → iterate rule56.step j n % 5 = 2)
    (hs : iterate rule56.step k n % 5 ≠ 2) :
    n < rule56.step (iterate rule56.step k n)
~~~

## LP15 · Ternary seven-cycle, phase and mixed-run obstructions

**Conditional.**

Proof record credit · Ilakkuvaselvi Manoharan.

For the ternary map T₃(3q)=q, T₃(3q+1)=4q+4 and T₃(3q+2)=4q+3, the exact designated least-period cycle is 4→8→11→15→5→7→12→4.

**Proof.** Verify the trace and rule out all smaller positive return times. Universal entry is equivalent to eventual numerical descent for all n>15 using the finite base. Separate results give exact stopping and growth for prescribed expanding runs, residue and paired ceiling dynamics, fractional windows, signed-error sums, phase returns modulo 7, and arbitrarily long repeated blocks of four expansions plus one contraction. The repeated-factor and mean contraction-gap arguments exclude particular classes while preserving the pointwise open gap.

[Ternary cycle and curvature](https://sci-layer.vercel.app/articles/collatz-curvature-and-ternary-seven-cycle) · [SciLayer preprint](https://sci-layer.vercel.app/articles/ternary-seven-cycle-least-period) · [Left to Solve #241198](https://github.com/lefttosolve2/open-math-agents/pull/241198) · [Left to Solve #251078](https://github.com/lefttosolve2/open-math-agents/pull/251078) · [Left to Solve #251065](https://github.com/lefttosolve2/open-math-agents/pull/251065) · [Left to Solve #250974](https://github.com/lefttosolve2/open-math-agents/pull/250974) · [Left to Solve #251061](https://github.com/lefttosolve2/open-math-agents/pull/251061) · [LemmaPilot #5](https://github.com/ilakkmanoharan/LemmaPilot/pull/5) · [LemmaPilot #8](https://github.com/ilakkmanoharan/LemmaPilot/pull/8) · [LemmaPilot #10](https://github.com/ilakkmanoharan/LemmaPilot/pull/10) · [LemmaPilot #11](https://github.com/ilakkmanoharan/LemmaPilot/pull/11) · [LemmaPilot #13](https://github.com/ilakkmanoharan/LemmaPilot/pull/13) · [Ternary axiom audit](https://github.com/ilakkmanoharan/open-math-agents/blob/11444f53a728d8404756e9c68ba7ab81bee5ed69/research/ternary-cycle-research-evidence/AXIOMS.md)

### LP15.H1 · Universal ternary first descent above 15

**Open.** Every seed greater than 15 has a smaller ternary iterate. This settles the ternary conjecture through its finite base.

### LP15.H2 · Pointwise restricted ceiling and contraction gaps

**Open.** Every applicable positive seed leaves its restricted ceiling trace, and each hypothetical aperiodic non-descending ternary orbit obeys a sufficient mean contraction-gap bound along arbitrarily long prefixes.

### Lean declarations and scope

**LemmaPilot.Collatz.ternary_cycle_trace**. The displayed trace including the return at time seven holds. Lean checked. Lean reports an empty dependency list. [Lean evidence](https://github.com/ilakkmanoharan/LemmaPilot/blob/b317a9eb7fb5526cb924aac680caa21d61295cce/activity/collatz-ternary-seven-cycle/TernarySevenCycle.lean) · [PR](https://github.com/lefttosolve2/open-math-agents/pull/251078)

**LemmaPilot.Collatz.ternary_least_period**. Seven is the least positive return time of the state 4. Lean checked. Reported dependencies are propext, Quot.sound. [Lean evidence](https://github.com/ilakkmanoharan/LemmaPilot/blob/b317a9eb7fb5526cb924aac680caa21d61295cce/activity/collatz-ternary-seven-cycle/TernarySevenCycle.lean) · [PR](https://github.com/lefttosolve2/open-math-agents/pull/251078)

**LemmaPilot.Collatz.ternary_entry_iff_first_descent**. Universal ternary cycle entry is equivalent to eventual strict descent on every start above 15. Lean source and published proof record. [Lean evidence](https://github.com/ilakkmanoharan/LemmaPilot/blob/b317a9eb7fb5526cb924aac680caa21d61295cce/activity/collatz-ternary-seven-cycle/TernarySevenCycle.lean) · [PR](https://github.com/lefttosolve2/open-math-agents/pull/251078)

**TernaryExitPhase.expanding_phase**. Declaration recorded in TernaryExitPhase.lean. Its exact statement and dependency output appear in the linked source and audit. Lean checked. Reported dependencies are propext, Quot.sound. [Lean evidence](https://github.com/lefttosolve2/open-math-agents/blob/a34479601e6e13102e648f1d2d59a0f6fd9bdb53/research/ternary-exit-phase/TernaryExitPhase.lean#L16) · [Audit or verification record](https://github.com/lefttosolve2/open-math-agents/blob/a34479601e6e13102e648f1d2d59a0f6fd9bdb53/research/ternary-exit-phase/README.md) · [PR](https://github.com/lefttosolve2/open-math-agents/pull/250974)

~~~lean
theorem expanding_phase (x y e : Int) (h : 3 * y = 4 * x + 7 * e) :
    y % 7 = (-(x % 7)) % 7
~~~

**TernaryExitPhase.contracting_phase**. Declaration recorded in TernaryExitPhase.lean. Its exact statement and dependency output appear in the linked source and audit. Lean checked. Reported dependencies are propext, Quot.sound. [Lean evidence](https://github.com/lefttosolve2/open-math-agents/blob/a34479601e6e13102e648f1d2d59a0f6fd9bdb53/research/ternary-exit-phase/TernaryExitPhase.lean#L21) · [Audit or verification record](https://github.com/lefttosolve2/open-math-agents/blob/a34479601e6e13102e648f1d2d59a0f6fd9bdb53/research/ternary-exit-phase/README.md) · [PR](https://github.com/lefttosolve2/open-math-agents/pull/250974)

~~~lean
theorem contracting_phase (x y : Int) (h : 3 * y = x + 2) :
    y % 7 = (5 * (x % 7) + 3) % 7
~~~

**TernaryExitPhase.first_two_contractions**. Declaration recorded in TernaryExitPhase.lean. Its exact statement and dependency output appear in the linked source and audit. Lean checked. Reported dependencies are propext, Classical.choice, Quot.sound. [Lean evidence](https://github.com/lefttosolve2/open-math-agents/blob/a34479601e6e13102e648f1d2d59a0f6fd9bdb53/research/ternary-exit-phase/TernaryExitPhase.lean#L24) · [Audit or verification record](https://github.com/lefttosolve2/open-math-agents/blob/a34479601e6e13102e648f1d2d59a0f6fd9bdb53/research/ternary-exit-phase/README.md) · [PR](https://github.com/lefttosolve2/open-math-agents/pull/250974)

~~~lean
theorem first_two_contractions {k c} (walk : Walk k c) :
    (k = 0 → c = 0) ∧
    (k = 1 → c = 3 ∨ c = 4) ∧
    (k = 2 → c = 2 ∨ c = 3 ∨ c = 4 ∨ c = 5)
~~~

**TernaryExitPhase.return_requires_three**. Declaration recorded in TernaryExitPhase.lean. Its exact statement and dependency output appear in the linked source and audit. Lean checked. Reported dependencies are propext, Classical.choice, Quot.sound. [Lean evidence](https://github.com/lefttosolve2/open-math-agents/blob/a34479601e6e13102e648f1d2d59a0f6fd9bdb53/research/ternary-exit-phase/TernaryExitPhase.lean#L49) · [Audit or verification record](https://github.com/lefttosolve2/open-math-agents/blob/a34479601e6e13102e648f1d2d59a0f6fd9bdb53/research/ternary-exit-phase/README.md) · [PR](https://github.com/lefttosolve2/open-math-agents/pull/250974)

~~~lean
theorem return_requires_three {k : Nat} (walk : Walk k 0) (positive : 0 < k) :
    3 ≤ k
~~~

**TernaryPhaseGaps.phase_cycles**. Declaration recorded in TernaryPhaseGaps.lean. Its exact statement and dependency output appear in the linked source and audit. Lean checked. Lean reports an empty dependency list. [Lean evidence](https://github.com/lefttosolve2/open-math-agents/blob/0cf23fbb3c643a0d82860a1676dfacd5c072502d/research/ternary-phase-gaps/TernaryPhaseGaps.lean#L13) · [Audit or verification record](https://github.com/lefttosolve2/open-math-agents/blob/0cf23fbb3c643a0d82860a1676dfacd5c072502d/research/ternary-phase-gaps/README.md) · [PR](https://github.com/lefttosolve2/open-math-agents/pull/251061)

~~~lean
theorem phase_cycles :
    [0,3,4,2,6,5].map evenPhase = [3,4,2,6,5,0] ∧ evenPhase 1 = 1 ∧
    [0,3,2].map oddPhase = [3,2,0] ∧
    [1,5,6].map oddPhase = [5,6,1] ∧ oddPhase 4 = 4
~~~

**TernaryPhaseGaps.append**. Declaration recorded in TernaryPhaseGaps.lean. Its exact statement and dependency output appear in the linked source and audit. Lean checked. Lean reports an empty dependency list. [Lean evidence](https://github.com/lefttosolve2/open-math-agents/blob/0cf23fbb3c643a0d82860a1676dfacd5c072502d/research/ternary-phase-gaps/TernaryPhaseGaps.lean#L68) · [Audit or verification record](https://github.com/lefttosolve2/open-math-agents/blob/0cf23fbb3c643a0d82860a1676dfacd5c072502d/research/ternary-phase-gaps/README.md) · [PR](https://github.com/lefttosolve2/open-math-agents/pull/251061)

~~~lean
theorem append {m x y z} (h : Run m x y) (hb : Block y z) :
    Run (m+1) x z
~~~

**TernaryPhaseGaps.block_exact**. Declaration recorded in TernaryPhaseGaps.lean. Its exact statement and dependency output appear in the linked source and audit. Lean checked. Reported dependencies are propext, Quot.sound. [Lean evidence](https://github.com/lefttosolve2/open-math-agents/blob/0cf23fbb3c643a0d82860a1676dfacd5c072502d/research/ternary-phase-gaps/TernaryPhaseGaps.lean#L21) · [Audit or verification record](https://github.com/lefttosolve2/open-math-agents/blob/0cf23fbb3c643a0d82860a1676dfacd5c072502d/research/ternary-phase-gaps/README.md) · [PR](https://github.com/lefttosolve2/open-math-agents/pull/251061)

~~~lean
theorem block_exact (x y : Int) :
    Block x y ↔ ∃ u : Int, x = 81*u ∧ 3*y = 256*u+2
~~~

**TernaryPhaseGaps.block_phase**. Declaration recorded in TernaryPhaseGaps.lean. Its exact statement and dependency output appear in the linked source and audit. Lean checked. Reported dependencies are propext, Quot.sound. [Lean evidence](https://github.com/lefttosolve2/open-math-agents/blob/0cf23fbb3c643a0d82860a1676dfacd5c072502d/research/ternary-phase-gaps/TernaryPhaseGaps.lean#L40) · [Audit or verification record](https://github.com/lefttosolve2/open-math-agents/blob/0cf23fbb3c643a0d82860a1676dfacd5c072502d/research/ternary-phase-gaps/README.md) · [PR](https://github.com/lefttosolve2/open-math-agents/pull/251061)

~~~lean
theorem block_phase {x y : Int} (h : Block x y) :
    y % 7 = evenPhase (x % 7)
~~~

**TernaryPhaseGaps.block_growth**. Declaration recorded in TernaryPhaseGaps.lean. Its exact statement and dependency output appear in the linked source and audit. Lean checked. Reported dependencies are propext, Quot.sound. [Lean evidence](https://github.com/lefttosolve2/open-math-agents/blob/0cf23fbb3c643a0d82860a1676dfacd5c072502d/research/ternary-phase-gaps/TernaryPhaseGaps.lean#L46) · [Audit or verification record](https://github.com/lefttosolve2/open-math-agents/blob/0cf23fbb3c643a0d82860a1676dfacd5c072502d/research/ternary-phase-gaps/README.md) · [PR](https://github.com/lefttosolve2/open-math-agents/pull/251061)

~~~lean
theorem block_growth {x y : Int} (h : Block x y) (hx : 2 ≤ x) : x < y
~~~

**TernaryPhaseGaps.shift**. Declaration recorded in TernaryPhaseGaps.lean. Its exact statement and dependency output appear in the linked source and audit. Lean checked. Reported dependencies are propext, Quot.sound. [Lean evidence](https://github.com/lefttosolve2/open-math-agents/blob/0cf23fbb3c643a0d82860a1676dfacd5c072502d/research/ternary-phase-gaps/TernaryPhaseGaps.lean#L54) · [Audit or verification record](https://github.com/lefttosolve2/open-math-agents/blob/0cf23fbb3c643a0d82860a1676dfacd5c072502d/research/ternary-phase-gaps/README.md) · [PR](https://github.com/lefttosolve2/open-math-agents/pull/251061)

~~~lean
theorem shift {m x y} (h : Run m x y) (t : Int) :
    Run m (x + 243^m*t) (y + 256^m*t)
~~~

**TernaryPhaseGaps.power_inverse**. Declaration recorded in TernaryPhaseGaps.lean. Its exact statement and dependency output appear in the linked source and audit. Lean checked. Reported dependencies are propext, Quot.sound. [Lean evidence](https://github.com/lefttosolve2/open-math-agents/blob/0cf23fbb3c643a0d82860a1676dfacd5c072502d/research/ternary-phase-gaps/TernaryPhaseGaps.lean#L74) · [Audit or verification record](https://github.com/lefttosolve2/open-math-agents/blob/0cf23fbb3c643a0d82860a1676dfacd5c072502d/research/ternary-phase-gaps/README.md) · [PR](https://github.com/lefttosolve2/open-math-agents/pull/251061)

~~~lean
theorem power_inverse (m : Nat) : (256^m*187^m : Int)%243 = 1
~~~

**TernaryPhaseGaps.arbitrary_five_step_blocks**. Declaration recorded in TernaryPhaseGaps.lean. Its exact statement and dependency output appear in the linked source and audit. Lean checked. Reported dependencies are propext, Quot.sound. [Lean evidence](https://github.com/lefttosolve2/open-math-agents/blob/0cf23fbb3c643a0d82860a1676dfacd5c072502d/research/ternary-phase-gaps/TernaryPhaseGaps.lean#L83) · [Audit or verification record](https://github.com/lefttosolve2/open-math-agents/blob/0cf23fbb3c643a0d82860a1676dfacd5c072502d/research/ternary-phase-gaps/README.md) · [PR](https://github.com/lefttosolve2/open-math-agents/pull/251061)

~~~lean
theorem arbitrary_five_step_blocks (m : Nat) (c B : Int) :
    ∃ x y : Int, B ≤ x ∧ x % 7 = c % 7 ∧ Run m x y
~~~

**TernaryPhaseGaps.block_itinerary**. Declaration recorded in TernaryPhaseGaps.lean. Its exact statement and dependency output appear in the linked source and audit. Lean checked. Reported dependencies are propext, Classical.choice, Quot.sound. [Lean evidence](https://github.com/lefttosolve2/open-math-agents/blob/0cf23fbb3c643a0d82860a1676dfacd5c072502d/research/ternary-phase-gaps/TernaryPhaseGaps.lean#L31) · [Audit or verification record](https://github.com/lefttosolve2/open-math-agents/blob/0cf23fbb3c643a0d82860a1676dfacd5c072502d/research/ternary-phase-gaps/README.md) · [PR](https://github.com/lefttosolve2/open-math-agents/pull/251061)

~~~lean
theorem block_itinerary {x y : Int} (h : Block x y) (hx : 2 ≤ x) :
    ∃ a b c d : Int,
      x % 3 = 0 ∧ a % 3 = 0 ∧ b % 3 = 0 ∧ c % 3 = 0 ∧ d % 3 = 1 ∧
      3*a = 4*x ∧ 3*b = 4*a ∧ 3*c = 4*b ∧ 3*d = 4*c ∧ 3*y = d+2 ∧
      x < a ∧ a < b ∧ b < c ∧ c < d ∧ x < y
~~~

**TernaryExactStopping.exact_stopping_in_each_class**. Declaration recorded in TernaryExactStopping.lean. Its exact statement and dependency output appear in the linked source and audit. Lean checked. Reported dependencies are propext, Quot.sound. [Lean evidence](https://github.com/lefttosolve2/open-math-agents/blob/11444f53a728d8404756e9c68ba7ab81bee5ed69/research/ternary-cycle-research-evidence/pr8/TernaryExactStopping.lean#L35) · [Audit or verification record](https://github.com/lefttosolve2/open-math-agents/blob/11444f53a728d8404756e9c68ba7ab81bee5ed69/research/ternary-cycle-research-evidence/AXIOMS.md) · [PR](https://github.com/lefttosolve2/open-math-agents/pull/251065)

~~~lean
theorem exact_stopping_in_each_class (k : Nat) (c : Fin 7) (hk : 0 < k) :
    ∃ x last : Nat, 2 ≤ x ∧ x % 7 = c.val ∧ ZeroRun k x last ∧ last % 3 = 1
~~~

**TernaryExactStopping.zero_run**. Declaration recorded in TernaryExactStopping.lean. Its exact statement and dependency output appear in the linked source and audit. Lean checked. Reported dependencies are propext. [Lean evidence](https://github.com/lefttosolve2/open-math-agents/blob/11444f53a728d8404756e9c68ba7ab81bee5ed69/research/ternary-cycle-research-evidence/pr8/TernaryExactStopping.lean#L9) · [Audit or verification record](https://github.com/lefttosolve2/open-math-agents/blob/11444f53a728d8404756e9c68ba7ab81bee5ed69/research/ternary-cycle-research-evidence/AXIOMS.md) · [PR](https://github.com/lefttosolve2/open-math-agents/pull/251065)

~~~lean
theorem zero_run (k u : Nat) : ZeroRun k (3^k*u) (4^k*u)
~~~

**TernaryExactStopping.four_power_mod_three**. Declaration recorded in TernaryExactStopping.lean. Its exact statement and dependency output appear in the linked source and audit. Lean checked. Reported dependencies are propext. [Lean evidence](https://github.com/lefttosolve2/open-math-agents/blob/11444f53a728d8404756e9c68ba7ab81bee5ed69/research/ternary-cycle-research-evidence/pr8/TernaryExactStopping.lean#L18) · [Audit or verification record](https://github.com/lefttosolve2/open-math-agents/blob/11444f53a728d8404756e9c68ba7ab81bee5ed69/research/ternary-cycle-research-evidence/AXIOMS.md) · [PR](https://github.com/lefttosolve2/open-math-agents/pull/251065)

~~~lean
theorem four_power_mod_three (k : Nat) : 4^k % 3 = 1
~~~

**TernaryExactStopping.three_power_mod_seven_ne_zero**. Declaration recorded in TernaryExactStopping.lean. Its exact statement and dependency output appear in the linked source and audit. Lean checked. Reported dependencies are propext, Quot.sound. [Lean evidence](https://github.com/lefttosolve2/open-math-agents/blob/11444f53a728d8404756e9c68ba7ab81bee5ed69/research/ternary-cycle-research-evidence/pr8/TernaryExactStopping.lean#L24) · [Audit or verification record](https://github.com/lefttosolve2/open-math-agents/blob/11444f53a728d8404756e9c68ba7ab81bee5ed69/research/ternary-cycle-research-evidence/AXIOMS.md) · [PR](https://github.com/lefttosolve2/open-math-agents/pull/251065)

~~~lean
theorem three_power_mod_seven_ne_zero (k : Nat) : 3^k % 7 ≠ 0
~~~

**TernaryExactStopping.class_witness**. Declaration recorded in TernaryExactStopping.lean. Its exact statement and dependency output appear in the linked source and audit. Lean checked. Reported dependencies are propext, Quot.sound. [Lean evidence](https://github.com/lefttosolve2/open-math-agents/blob/11444f53a728d8404756e9c68ba7ab81bee5ed69/research/ternary-cycle-research-evidence/pr8/TernaryExactStopping.lean#L31) · [Audit or verification record](https://github.com/lefttosolve2/open-math-agents/blob/11444f53a728d8404756e9c68ba7ab81bee5ed69/research/ternary-cycle-research-evidence/AXIOMS.md) · [PR](https://github.com/lefttosolve2/open-math-agents/pull/251065)

~~~lean
theorem class_witness : ∀ r c : Fin 7, r.val ≠ 0 →
    ∃ u : Fin 21, u.val % 3 = 1 ∧ (r.val*u.val) % 7 = c.val
~~~

**TernaryExpandingBlocks.repeated_block_dvd**. Declaration recorded in TernaryExpandingBlocks.lean. Its exact statement and dependency output appear in the linked source and audit. Lean checked. Reported dependencies are propext, Classical.choice, Quot.sound. [Lean evidence](https://github.com/lefttosolve2/open-math-agents/blob/11444f53a728d8404756e9c68ba7ab81bee5ed69/research/ternary-cycle-research-evidence/pr8/TernaryExpandingBlocks.lean#L28) · [Audit or verification record](https://github.com/lefttosolve2/open-math-agents/blob/11444f53a728d8404756e9c68ba7ab81bee5ed69/research/ternary-cycle-research-evidence/AXIOMS.md) · [PR](https://github.com/lefttosolve2/open-math-agents/pull/251065)

~~~lean
theorem repeated_block_dvd (x e : ℕ → ℤ)
    (step : ∀ t, 3 * x (t + 1) = 4 * x t + 7 * e t)
    (i j k : ℕ) (same : ∀ t < k, e (i + t) = e (j + t)) :
    (3 : ℤ)^k ∣ x j - x i
~~~

**TernaryExpandingBlocks.growth**. Declaration recorded in TernaryExpandingBlocks.lean. Its exact statement and dependency output appear in the linked source and audit. Lean checked. Reported dependencies are propext, Classical.choice, Quot.sound. [Lean evidence](https://github.com/lefttosolve2/open-math-agents/blob/11444f53a728d8404756e9c68ba7ab81bee5ed69/research/ternary-cycle-research-evidence/pr8/TernaryExpandingBlocks.lean#L36) · [Audit or verification record](https://github.com/lefttosolve2/open-math-agents/blob/11444f53a728d8404756e9c68ba7ab81bee5ed69/research/ternary-cycle-research-evidence/AXIOMS.md) · [PR](https://github.com/lefttosolve2/open-math-agents/pull/251065)

~~~lean
theorem growth (x e : ℕ → ℤ)
    (step : ∀ t, 3 * x (t + 1) = 4 * x t + 7 * e t)
    (bit : ∀ t, e t ≤ 1) (t : ℕ) :
    (3 : ℤ)^t * (x t + 7) ≤ 4^t * (x 0 + 7)
~~~

**TernaryExpandingBlocks.repeated_block**. Declaration recorded in TernaryExpandingBlocks.lean. Its exact statement and dependency output appear in the linked source and audit. Lean checked. Reported dependencies are propext, Classical.choice, Quot.sound. [Lean evidence](https://github.com/lefttosolve2/open-math-agents/blob/11444f53a728d8404756e9c68ba7ab81bee5ed69/research/ternary-cycle-research-evidence/pr8/TernaryExpandingBlocks.lean#L9) · [Audit or verification record](https://github.com/lefttosolve2/open-math-agents/blob/11444f53a728d8404756e9c68ba7ab81bee5ed69/research/ternary-cycle-research-evidence/AXIOMS.md) · [PR](https://github.com/lefttosolve2/open-math-agents/pull/251065)

~~~lean
theorem repeated_block (x e : ℕ → ℤ)
    (step : ∀ t, 3 * x (t + 1) = 4 * x t + 7 * e t)
    (i j k : ℕ) (same : ∀ t < k, e (i + t) = e (j + t)) :
    (3 : ℤ)^k * (x (j + k) - x (i + k)) = 4^k * (x j - x i)
~~~

**TernaryFractionalWindows.one_step_nesting**. Declaration recorded in TernaryFractionalWindows.lean. Its exact statement and dependency output appear in the linked source and audit. Lean checked. Reported dependencies are propext, Classical.choice, Quot.sound. [Lean evidence](https://github.com/lefttosolve2/open-math-agents/blob/11444f53a728d8404756e9c68ba7ab81bee5ed69/research/ternary-cycle-research-evidence/pr8/TernaryFractionalWindows.lean#L6) · [Audit or verification record](https://github.com/lefttosolve2/open-math-agents/blob/11444f53a728d8404756e9c68ba7ab81bee5ed69/research/ternary-cycle-research-evidence/AXIOMS.md) · [PR](https://github.com/lefttosolve2/open-math-agents/pull/251065)

~~~lean
theorem one_step_nesting (left next sample scale : Int)
    (lower : 4*left ≤ 3*next) (upper : 3*next ≤ 4*left+scale)
    (member : next ≤ sample ∧ sample < next+scale) :
    4*left ≤ 3*sample ∧ 3*sample < 4*(left+scale)
~~~

**TernaryFractionalWindows.paired_step_nesting**. Declaration recorded in TernaryFractionalWindows.lean. Its exact statement and dependency output appear in the linked source and audit. Lean checked. Reported dependencies are propext, Classical.choice, Quot.sound. [Lean evidence](https://github.com/lefttosolve2/open-math-agents/blob/11444f53a728d8404756e9c68ba7ab81bee5ed69/research/ternary-cycle-research-evidence/pr8/TernaryFractionalWindows.lean#L11) · [Audit or verification record](https://github.com/lefttosolve2/open-math-agents/blob/11444f53a728d8404756e9c68ba7ab81bee5ed69/research/ternary-cycle-research-evidence/AXIOMS.md) · [PR](https://github.com/lefttosolve2/open-math-agents/pull/251065)

~~~lean
theorem paired_step_nesting (left next sample scale : Int)
    (lower : 16*left ≤ 9*next) (upper : 9*next ≤ 16*left+7*scale)
    (member : next ≤ sample ∧ sample < next+scale) :
    16*left ≤ 9*sample ∧ 9*sample < 16*(left+scale)
~~~

**TernaryPairedCeiling.residue_flips**. Declaration recorded in TernaryPairedCeiling.lean. Its exact statement and dependency output appear in the linked source and audit. Lean checked. Reported dependencies are propext, Quot.sound. [Lean evidence](https://github.com/lefttosolve2/open-math-agents/blob/11444f53a728d8404756e9c68ba7ab81bee5ed69/research/ternary-cycle-research-evidence/pr8/TernaryPairedCeiling.lean#L8) · [Audit or verification record](https://github.com/lefttosolve2/open-math-agents/blob/11444f53a728d8404756e9c68ba7ab81bee5ed69/research/ternary-cycle-research-evidence/AXIOMS.md) · [PR](https://github.com/lefttosolve2/open-math-agents/pull/251065)

~~~lean
theorem residue_flips {x y : Int} (step : expandingStep x y) :
    (x + y) % 7 = 0
~~~

**TernaryPairedCeiling.paired_ceiling**. Declaration recorded in TernaryPairedCeiling.lean. Its exact statement and dependency output appear in the linked source and audit. Lean checked. Reported dependencies are propext, Quot.sound. [Lean evidence](https://github.com/lefttosolve2/open-math-agents/blob/11444f53a728d8404756e9c68ba7ab81bee5ed69/research/ternary-cycle-research-evidence/pr8/TernaryPairedCeiling.lean#L29) · [Audit or verification record](https://github.com/lefttosolve2/open-math-agents/blob/11444f53a728d8404756e9c68ba7ab81bee5ed69/research/ternary-cycle-research-evidence/AXIOMS.md) · [PR](https://github.com/lefttosolve2/open-math-agents/pull/251065)

~~~lean
theorem paired_ceiling (c z w : Int) :
    (∃ y, expandingStep (7*z+c) y ∧ expandingStep y (7*w+c)) ↔
      w = (16*z+c+8)/9 ∧
        (let d := (-(16*z+c)) % 9
         d = 0 ∨ d = 3 ∨ d = 4 ∨ d = 7)
~~~

**TernaryPairedCeiling.multiple_of_seven**. Declaration recorded in TernaryPairedCeiling.lean. Its exact statement and dependency output appear in the linked source and audit. Lean checked. Reported dependencies are propext, Quot.sound. [Lean evidence](https://github.com/lefttosolve2/open-math-agents/blob/11444f53a728d8404756e9c68ba7ab81bee5ed69/research/ternary-cycle-research-evidence/pr8/TernaryPairedCeiling.lean#L41) · [Audit or verification record](https://github.com/lefttosolve2/open-math-agents/blob/11444f53a728d8404756e9c68ba7ab81bee5ed69/research/ternary-cycle-research-evidence/AXIOMS.md) · [PR](https://github.com/lefttosolve2/open-math-agents/pull/251065)

~~~lean
theorem multiple_of_seven (z w : Int) :
    expandingStep (7*z) (7*w) ↔
      w = (4*z+2)/3 ∧ z % 3 ≠ 1
~~~

**TernaryPairedCeiling.paired_recurrence**. Declaration recorded in TernaryPairedCeiling.lean. Its exact statement and dependency output appear in the linked source and audit. Lean checked. Reported dependencies are propext, Quot.sound. [Lean evidence](https://github.com/lefttosolve2/open-math-agents/blob/11444f53a728d8404756e9c68ba7ab81bee5ed69/research/ternary-cycle-research-evidence/pr8/TernaryPairedCeiling.lean#L12) · [Audit or verification record](https://github.com/lefttosolve2/open-math-agents/blob/11444f53a728d8404756e9c68ba7ab81bee5ed69/research/ternary-cycle-research-evidence/AXIOMS.md) · [PR](https://github.com/lefttosolve2/open-math-agents/pull/251065)

~~~lean
theorem paired_recurrence (c z w : Int) :
    (∃ y, expandingStep (7*z+c) y ∧ expandingStep y (7*w+c)) ↔
      ∃ d : Int, (d = 0 ∨ d = 3 ∨ d = 4 ∨ d = 7) ∧
        9*w = 16*z+c+d
~~~

**TernarySignedErrors.nearest_integer_update**. Declaration recorded in TernarySignedErrors.lean. Its exact statement and dependency output appear in the linked source and audit. Lean checked. Reported dependencies are propext, Quot.sound. [Lean evidence](https://github.com/lefttosolve2/open-math-agents/blob/11444f53a728d8404756e9c68ba7ab81bee5ed69/research/ternary-cycle-research-evidence/TernarySignedErrors.lean#L5) · [Audit or verification record](https://github.com/lefttosolve2/open-math-agents/blob/11444f53a728d8404756e9c68ba7ab81bee5ed69/research/ternary-cycle-research-evidence/AXIOMS.md) · [PR](https://github.com/lefttosolve2/open-math-agents/pull/251065)

~~~lean
theorem nearest_integer_update (z nextZ e nextE m nextM : Int)
    (step : 3 * nextZ = 4 * z + e)
    (nearest : 3 * m = z + e) (nextNearest : 3 * nextM = nextZ + nextE) :
    3 * nextM - 4 * m = nextE - e
~~~

**TernarySignedErrors.signed_error_identity**. Declaration recorded in TernarySignedErrors.lean. Its exact statement and dependency output appear in the linked source and audit. Lean checked. Reported dependencies are propext, Quot.sound. [Lean evidence](https://github.com/lefttosolve2/open-math-agents/blob/11444f53a728d8404756e9c68ba7ab81bee5ed69/research/ternary-cycle-research-evidence/TernarySignedErrors.lean#L11) · [Audit or verification record](https://github.com/lefttosolve2/open-math-agents/blob/11444f53a728d8404756e9c68ba7ab81bee5ed69/research/ternary-cycle-research-evidence/AXIOMS.md) · [PR](https://github.com/lefttosolve2/open-math-agents/pull/251065)

~~~lean
theorem signed_error_identity (r nextR bit : Int)
    (step : 3 * nextR = 4 * r - bit) :
    3 * (nextR - r) = r - bit
~~~

**TernarySignedErrors.signed_error_sum**. Declaration recorded in TernarySignedErrors.lean. Its exact statement and dependency output appear in the linked source and audit. Lean checked. Reported dependencies are propext, Quot.sound. [Lean evidence](https://github.com/lefttosolve2/open-math-agents/blob/11444f53a728d8404756e9c68ba7ab81bee5ed69/research/ternary-cycle-research-evidence/TernarySignedErrors.lean#L19) · [Audit or verification record](https://github.com/lefttosolve2/open-math-agents/blob/11444f53a728d8404756e9c68ba7ab81bee5ed69/research/ternary-cycle-research-evidence/AXIOMS.md) · [PR](https://github.com/lefttosolve2/open-math-agents/pull/251065)

~~~lean
theorem signed_error_sum (r v : Nat → Int)
    (step : ∀ t, v t = r (t+1) - r t) (n : Nat) :
    partialSum v n = r n - r 0
~~~

**TernaryFractionalWindows.two_tests_do_not_force_the_step**. Declaration recorded in TernaryFractionalWindows.lean. Its exact statement and dependency output appear in the linked source and audit. Lean checked. Lean reports an empty dependency list. [Lean evidence](https://github.com/lefttosolve2/open-math-agents/blob/11444f53a728d8404756e9c68ba7ab81bee5ed69/research/ternary-cycle-research-evidence/pr8/TernaryFractionalWindows.lean#L18) · [Audit or verification record](https://github.com/lefttosolve2/open-math-agents/blob/11444f53a728d8404756e9c68ba7ab81bee5ed69/research/ternary-cycle-research-evidence/AXIOMS.md) · [PR](https://github.com/lefttosolve2/open-math-agents/pull/251065)

~~~lean
theorem two_tests_do_not_force_the_step :
    (201 / 100 : Nat) = 2 ∧ (4*201 / (3*100) : Nat) = 2 ∧
    ¬(100 ≤ (201 % 300 : Nat) ∧ (201 % 300 : Nat) < 200) ∧
    ¬(300 ≤ (4*201 % 900 : Nat) ∧ (4*201 % 900 : Nat) < 600) ∧
    (4*2+2)/3 = 3
~~~

## LP16 · Hilbert survivors, rational-base rigidity and competing periods

**Conditional.**

Proof record credit · Ilakkuvaselvi Manoharan.

For H(4q+r)=aᵣq+bᵣ, a=(1,5,4,4) and b=(0,3,4,4), universal entry to 1→3→4→1 remains open. In the fixed-seven obstruction the rational transition has ratio 78125/65536 and a restricted three-element remainder set.

**Proof.** The growing-run return formula yields a finite-survivor density estimate, divisibility and lift constraints, and fixed-seven ceiling and floor equivalences. A finite offset certificate gives a large lower bound after seven returns. Separate paper arguments use equal-subset sums and repeat bounds to exclude certain infinite survivors and affine relations. With the checked minimum reduction and rational ratio comparisons, an alternative positive cycle would require at least 207 return blocks and 1,493 ordinary Hilbert steps. The proof records which arithmetic and finite parts carry Lean verification.

[Hilbert affine rigidity](https://sci-layer.vercel.app/articles/hilbert-affine-rigidity) · [Left to Solve #242558](https://github.com/lefttosolve2/open-math-agents/pull/242558) · [Left to Solve #251063](https://github.com/lefttosolve2/open-math-agents/pull/251063) · [LemmaPilot #7](https://github.com/ilakkmanoharan/LemmaPilot/pull/7) · [LemmaPilot #14](https://github.com/ilakkmanoharan/LemmaPilot/pull/14) · [33-declaration axiom audit](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research/hilbert-cycle-residue-evidence/AXIOMS.md)

### LP16.H1 · Leave the fixed-seven rational iteration

**Open.** Every positive seed leaves the allowed remainder set for the restricted 78125/65536 iteration. This excludes the fixed-seven family; varying run lengths still require analysis.

### LP16.H2 · Universal entry to the Hilbert cycle

**Open.** Every positive seed eventually reaches the designated period-three cycle under this exact four-branch map.

### Lean declarations and scope

**hilbert_seven_affine_rigidity**. The checked fixed-seven digit hypotheses force agreement of affinely related trajectories. Lean checked conditional theorem. Reported dependencies are propext, Classical.choice, Quot.sound. [Lean evidence](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research/hilbert-cycle-residue-evidence/hilbert-density-arithmetic.lean) · [Audit or verification record](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research/hilbert-cycle-residue-evidence/AXIOMS.md) · [PR](https://github.com/lefttosolve2/open-math-agents/pull/251063)

**hilbert_six_growth_constant**. Declaration recorded in hilbert-density-arithmetic.lean. Its exact statement and dependency output appear in the linked source and audit. Lean checked. Reported dependencies are propext, Classical.choice, Quot.sound. [Lean evidence](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research/hilbert-cycle-residue-evidence/hilbert-density-arithmetic.lean#L7) · [Audit or verification record](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research/hilbert-cycle-residue-evidence/AXIOMS.md) · [PR](https://github.com/lefttosolve2/open-math-agents/pull/251063)

~~~lean
theorem hilbert_six_growth_constant :
    (5 : ℚ)^6 / 4^6 * (523 / 500) / 4 = 8171875 / 8192000 ∧
      (8171875 : ℚ) / 8192000 < 1
~~~

**hilbert_survival_density_constant**. Declaration recorded in hilbert-density-arithmetic.lean. Its exact statement and dependency output appear in the linked source and audit. Lean checked. Reported dependencies are propext, Classical.choice, Quot.sound. [Lean evidence](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research/hilbert-cycle-residue-evidence/hilbert-density-arithmetic.lean#L12) · [Audit or verification record](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research/hilbert-cycle-residue-evidence/AXIOMS.md) · [PR](https://github.com/lefttosolve2/open-math-agents/pull/251063)

~~~lean
theorem hilbert_survival_density_constant :
    (3 : ℚ) / 2 / 2^6 = 3 / 128
~~~

**hilbert_small_starts_divisible_after_shift**. Declaration recorded in hilbert-density-arithmetic.lean. Its exact statement and dependency output appear in the linked source and audit. Lean checked. Reported dependencies are propext. [Lean evidence](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research/hilbert-cycle-residue-evidence/hilbert-density-arithmetic.lean#L28) · [Audit or verification record](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research/hilbert-cycle-residue-evidence/AXIOMS.md) · [PR](https://github.com/lefttosolve2/open-math-agents/pull/251063)

~~~lean
theorem hilbert_small_starts_divisible_after_shift :
    (List.range 63).all
      (fun q => let n := (q + 1) * 4^7 - 7; hilbertDrops n n 24) = true
~~~

**hilbert_cycle_power_comparisons**. Declaration recorded in hilbert-density-arithmetic.lean. Its exact statement and dependency output appear in the linked source and audit. Lean checked. Reported dependencies are propext. [Lean evidence](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research/hilbert-cycle-residue-evidence/hilbert-density-arithmetic.lean#L35) · [Audit or verification record](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research/hilbert-cycle-residue-evidence/AXIOMS.md) · [PR](https://github.com/lefttosolve2/open-math-agents/pull/251063)

~~~lean
theorem hilbert_cycle_power_comparisons :
    (5 : ℕ)^497 * (4^10)^80 < 4^497 * (4^11 - 23)^80 ∧
      (4 : ℕ)^(127 + 789) < 5^789
~~~

**hilbert_cycle_length_from_counts**. Declaration recorded in hilbert-density-arithmetic.lean. Its exact statement and dependency output appear in the linked source and audit. Lean checked. Reported dependencies are propext, Classical.choice, Quot.sound. [Lean evidence](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research/hilbert-cycle-residue-evidence/hilbert-density-arithmetic.lean#L40) · [Audit or verification record](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research/hilbert-cycle-residue-evidence/AXIOMS.md) · [PR](https://github.com/lefttosolve2/open-math-agents/pull/251063)

~~~lean
theorem hilbert_cycle_length_from_counts (blocks growing : ℕ)
    (lower : 497 * blocks < 80 * growing)
    (upper : 127 * growing < 789 * blocks) :
    207 ≤ blocks ∧ 1286 ≤ growing ∧ 1493 ≤ blocks + growing
~~~

**hilbert_residue_class_spacing**. Declaration recorded in hilbert-density-arithmetic.lean. Its exact statement and dependency output appear in the linked source and audit. Lean checked. Reported dependencies are propext, Quot.sound. [Lean evidence](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research/hilbert-cycle-residue-evidence/hilbert-density-arithmetic.lean#L52) · [Audit or verification record](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research/hilbert-cycle-residue-evidence/AXIOMS.md) · [PR](https://github.com/lefttosolve2/open-math-agents/pull/251063)

~~~lean
theorem hilbert_residue_class_spacing (m r q₁ q₂ : ℕ) (hne : q₁ ≠ q₂) :
    m ≤ (m * q₁ + r) - (m * q₂ + r) + ((m * q₂ + r) - (m * q₁ + r))
~~~

**hilbert_binary_exit_lifts_distinct**. Declaration recorded in hilbert-density-arithmetic.lean. Its exact statement and dependency output appear in the linked source and audit. Lean checked. Reported dependencies are propext, Quot.sound. [Lean evidence](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research/hilbert-cycle-residue-evidence/hilbert-density-arithmetic.lean#L63) · [Audit or verification record](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research/hilbert-cycle-residue-evidence/AXIOMS.md) · [PR](https://github.com/lefttosolve2/open-math-agents/pull/251063)

~~~lean
theorem hilbert_binary_exit_lifts_distinct (y slope q₂ q₃ : ℕ)
    (exit₂ : (y + slope * q₂) % 4^8 = 2 * 4^7)
    (exit₃ : (y + slope * q₃) % 4^8 = 3 * 4^7) :
    q₂ ≠ q₃
~~~

**hilbert_larger_child_exceeds_modulus**. Declaration recorded in hilbert-density-arithmetic.lean. Its exact statement and dependency output appear in the linked source and audit. Lean checked. Reported dependencies are propext, Quot.sound. [Lean evidence](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research/hilbert-cycle-residue-evidence/hilbert-density-arithmetic.lean#L72) · [Audit or verification record](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research/hilbert-cycle-residue-evidence/AXIOMS.md) · [PR](https://github.com/lefttosolve2/open-math-agents/pull/251063)

~~~lean
theorem hilbert_larger_child_exceeds_modulus (m r q₂ q₃ : ℕ)
    (positive : 0 < r) (distinct : q₂ ≠ q₃) :
    m < m * q₂ + r ∨ m < m * q₃ + r
~~~

**hilbert_lift_positive_seed_obstruction**. Declaration recorded in hilbert-density-arithmetic.lean. Its exact statement and dependency output appear in the linked source and audit. Lean checked. Reported dependencies are propext, Quot.sound. [Lean evidence](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research/hilbert-cycle-residue-evidence/hilbert-density-arithmetic.lean#L78) · [Audit or verification record](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research/hilbert-cycle-residue-evidence/AXIOMS.md) · [PR](https://github.com/lefttosolve2/open-math-agents/pull/251063)

~~~lean
theorem hilbert_lift_positive_seed_obstruction (m r digit x : ℕ)
    (positive : 0 < r) (lift : 0 < digit)
    (compatible : m * digit + r ≤ x) :
    m < x
~~~

**hilbert_seven_step_growth_constants**. Declaration recorded in hilbert-density-arithmetic.lean. Its exact statement and dependency output appear in the linked source and audit. Lean checked. Reported dependencies are propext. [Lean evidence](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research/hilbert-cycle-residue-evidence/hilbert-density-arithmetic.lean#L85) · [Audit or verification record](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research/hilbert-cycle-residue-evidence/AXIOMS.md) · [PR](https://github.com/lefttosolve2/open-math-agents/pull/251063)

~~~lean
theorem hilbert_seven_step_growth_constants :
    (4 : ℕ)^8 < 5^7 ∧ 23 * 4^8 < 120 * (5^7 - 4^8)
~~~

**hilbert_distinct_tags_block_aligned_match**. Declaration recorded in hilbert-density-arithmetic.lean. Its exact statement and dependency output appear in the linked source and audit. Lean checked. Reported dependencies are propext, Quot.sound. [Lean evidence](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research/hilbert-cycle-residue-evidence/hilbert-density-arithmetic.lean#L89) · [Audit or verification record](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research/hilbert-cycle-residue-evidence/AXIOMS.md) · [PR](https://github.com/lefttosolve2/open-math-agents/pull/251063)

~~~lean
theorem hilbert_distinct_tags_block_aligned_match {Tag : Type} (tag : ℕ → Tag)
    (injective : Function.Injective tag) {i j a b : ℕ}
    (positions : i + a = j + b) (sameTag : tag a = tag b) : i = j
~~~

**hilbert_seven_prefix_offset**. Declaration recorded in hilbert-density-arithmetic.lean. Its exact statement and dependency output appear in the linked source and audit. Lean checked. Reported dependencies are propext, Quot.sound. [Lean evidence](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research/hilbert-cycle-residue-evidence/hilbert-density-arithmetic.lean#L100) · [Audit or verification record](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research/hilbert-cycle-residue-evidence/AXIOMS.md) · [PR](https://github.com/lefttosolve2/open-math-agents/pull/251063)

~~~lean
theorem hilbert_seven_prefix_offset (u d : ℕ → ℕ) (b : ℕ)
    (step : ∀ i < b, 65536 * u (i + 1) = 78125 * u i + d i)
    (digits : ∀ i < b, 21 ≤ d i ∧ d i ≤ 23) :
    ∃ c ∈ hilbertSevenOffsets b, 65536^b * u b = 78125^b * u 0 + c
~~~

**hilbert_seven_inverse**. Declaration recorded in hilbert-density-arithmetic.lean. Its exact statement and dependency output appear in the linked source and audit. Lean checked. Reported dependencies are propext. [Lean evidence](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research/hilbert-cycle-residue-evidence/hilbert-density-arithmetic.lean#L131) · [Audit or verification record](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research/hilbert-cycle-residue-evidence/AXIOMS.md) · [PR](https://github.com/lefttosolve2/open-math-agents/pull/251063)

~~~lean
theorem hilbert_seven_inverse :
    hilbertSevenInverse * 78125^7 ≡ 1 [MOD 65536^7]
~~~

**hilbert_seven_offset_certificate**. Declaration recorded in hilbert-density-arithmetic.lean. Its exact statement and dependency output appear in the linked source and audit. Lean checked. Reported dependencies are propext. [Lean evidence](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research/hilbert-cycle-residue-evidence/hilbert-density-arithmetic.lean#L137) · [Audit or verification record](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research/hilbert-cycle-residue-evidence/AXIOMS.md) · [PR](https://github.com/lefttosolve2/open-math-agents/pull/251063)

~~~lean
theorem hilbert_seven_offset_certificate :
    (hilbertSevenOffsets 7).all
      (fun c => decide ((hilbertSevenInverse * c) % 65536^7 ≤
        65536^7 - hilbertSevenMinimum)) = true
~~~

**hilbert_seven_consecutive_prefix_lower_bound**. Declaration recorded in hilbert-density-arithmetic.lean. Its exact statement and dependency output appear in the linked source and audit. Lean checked. Reported dependencies are propext, Quot.sound. [Lean evidence](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research/hilbert-cycle-residue-evidence/hilbert-density-arithmetic.lean#L143) · [Audit or verification record](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research/hilbert-cycle-residue-evidence/AXIOMS.md) · [PR](https://github.com/lefttosolve2/open-math-agents/pull/251063)

~~~lean
theorem hilbert_seven_consecutive_prefix_lower_bound (u d : ℕ → ℕ)
    (positive : 0 < u 0)
    (step : ∀ i < 7, 65536 * u (i + 1) = 78125 * u i + d i)
    (digits : ∀ i < 7, 21 ≤ d i ∧ d i ≤ 23) :
    hilbertSevenMinimum ≤ u 0
~~~

**hilbert_seven_complexity_power_gap**. Declaration recorded in hilbert-density-arithmetic.lean. Its exact statement and dependency output appear in the linked source and audit. Lean checked. Reported dependencies are propext. [Lean evidence](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research/hilbert-cycle-residue-evidence/hilbert-density-arithmetic.lean#L172) · [Audit or verification record](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research/hilbert-cycle-residue-evidence/AXIOMS.md) · [PR](https://github.com/lefttosolve2/open-math-agents/pull/251063)

~~~lean
theorem hilbert_seven_complexity_power_gap :
    (78125 : ℕ)^63 < 65536^64
~~~

**hilbert_seven_offset_tracks_residue**. Declaration recorded in hilbert-density-arithmetic.lean. Its exact statement and dependency output appear in the linked source and audit. Lean checked. Reported dependencies are propext, Classical.choice, Quot.sound. [Lean evidence](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research/hilbert-cycle-residue-evidence/hilbert-density-arithmetic.lean#L176) · [Audit or verification record](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research/hilbert-cycle-residue-evidence/AXIOMS.md) · [PR](https://github.com/lefttosolve2/open-math-agents/pull/251063)

~~~lean
theorem hilbert_seven_offset_tracks_residue (u w d : ℕ)
    (hd : 21 ≤ d ∧ d ≤ 23) (step : 65536 * w = 78125 * u + d) :
    u % 4 ≠ 0 ∧ d = 24 - u % 4
~~~

**hilbert_seven_floor_equivalence**. Declaration recorded in hilbert-density-arithmetic.lean. Its exact statement and dependency output appear in the linked source and audit. Lean checked. Reported dependencies are propext, Classical.choice, Quot.sound. [Lean evidence](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research/hilbert-cycle-residue-evidence/hilbert-density-arithmetic.lean#L188) · [Audit or verification record](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research/hilbert-cycle-residue-evidence/AXIOMS.md) · [PR](https://github.com/lefttosolve2/open-math-agents/pull/251063)

~~~lean
theorem hilbert_seven_floor_equivalence (u w d : ℕ) (hd : 21 ≤ d ∧ d ≤ 23) :
    (65536 * w = 78125 * u + d) ↔
      w + 1 = (78125 * (u + 1)) / 65536 ∧
        (78125 * (u + 1)) % 65536 = 12589 - d
~~~

**hilbert_seven_restricted_floor**. Declaration recorded in hilbert-density-arithmetic.lean. Its exact statement and dependency output appear in the linked source and audit. Lean checked. Reported dependencies are propext, Classical.choice, Quot.sound. [Lean evidence](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research/hilbert-cycle-residue-evidence/hilbert-density-arithmetic.lean#L196) · [Audit or verification record](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research/hilbert-cycle-residue-evidence/AXIOMS.md) · [PR](https://github.com/lefttosolve2/open-math-agents/pull/251063)

~~~lean
theorem hilbert_seven_restricted_floor (u w : ℕ) :
    (u % 4 ≠ 0 ∧ 65536 * w = 78125 * u + (24 - u % 4)) ↔
      w + 1 = (78125 * (u + 1)) / 65536 ∧
        12566 ≤ (78125 * (u + 1)) % 65536 ∧
        (78125 * (u + 1)) % 65536 ≤ 12568
~~~

**hilbert_seven_original_seed_lower_bound**. Declaration recorded in hilbert-density-arithmetic.lean. Its exact statement and dependency output appear in the linked source and audit. Lean checked. Reported dependencies are propext, Quot.sound. [Lean evidence](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research/hilbert-cycle-residue-evidence/hilbert-density-arithmetic.lean#L217) · [Audit or verification record](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research/hilbert-cycle-residue-evidence/AXIOMS.md) · [PR](https://github.com/lefttosolve2/open-math-agents/pull/251063)

~~~lean
theorem hilbert_seven_original_seed_lower_bound (n : ℕ) (u d : ℕ → ℕ)
    (shift : n + 7 = 4^7 * u 0) (positive : 0 < u 0)
    (step : ∀ i < 7, 65536 * u (i + 1) = 78125 * u i + d i)
    (digits : ∀ i < 7, 21 ≤ d i ∧ d i ≤ 23) :
    91026764661237658433659094595125241 ≤ n
~~~

**hilbert_seven_filter_zero_propagates**. Declaration recorded in hilbert-density-arithmetic.lean. Its exact statement and dependency output appear in the linked source and audit. Lean checked. Reported dependencies are propext, Quot.sound. [Lean evidence](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research/hilbert-cycle-residue-evidence/hilbert-density-arithmetic.lean#L226) · [Audit or verification record](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research/hilbert-cycle-residue-evidence/AXIOMS.md) · [PR](https://github.com/lefttosolve2/open-math-agents/pull/251063)

~~~lean
theorem hilbert_seven_filter_zero_propagates (next error : ℤ)
    (step : 65536 * next = error) (low : -60000 ≤ error)
    (high : error ≤ 60000) : next = 0
~~~

**hilbert_seven_filter_constants**. Declaration recorded in hilbert-density-arithmetic.lean. Its exact statement and dependency output appear in the linked source and audit. Lean checked. Reported dependencies are propext, Classical.choice, Quot.sound. [Lean evidence](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research/hilbert-cycle-residue-evidence/hilbert-density-arithmetic.lean#L231) · [Audit or verification record](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research/hilbert-cycle-residue-evidence/AXIOMS.md) · [PR](https://github.com/lefttosolve2/open-math-agents/pull/251063)

~~~lean
theorem hilbert_seven_filter_constants :
    (78125 : ℚ) / 65536 < 6 / 5 ∧
      ((3 : ℚ) / 5)^5 < 1 / 10 ∧
      (60000 : ℕ) * 60001 < 10^10
~~~

**hilbert_seven_four_seed_step**. Declaration recorded in hilbert-density-arithmetic.lean. Its exact statement and dependency output appear in the linked source and audit. Lean checked. Reported dependencies are propext, Classical.choice, Quot.sound. [Lean evidence](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research/hilbert-cycle-residue-evidence/hilbert-density-arithmetic.lean#L237) · [Audit or verification record](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research/hilbert-cycle-residue-evidence/AXIOMS.md) · [PR](https://github.com/lefttosolve2/open-math-agents/pull/251063)

~~~lean
theorem hilbert_seven_four_seed_step (a b c e a' b' c' e' da db dc de : ℤ)
    (ap₁ : a + c = 2 * b) (ap₂ : b + e = 2 * c)
    (ha : 65536 * a' = 78125 * a + da)
    (hb : 65536 * b' = 78125 * b + db)
    (hc : 65536 * c' = 78125 * c + dc)
    (he : 65536 * e' = 78125 * e + de)
    (ra : 21 ≤ da ∧ da ≤ 23) (rb : 21 ≤ db ∧ db ≤ 23)
    (rc : 21 ≤ dc ∧ dc ≤ 23) (re : 21 ≤ de ∧ de ≤ 23) :
    a' + c' = 2 * b' ∧ b' + e' = 2 * c' ∧
      da = db ∧ db = dc ∧ dc = de
~~~

**hilbert_seven_four_seed_gap**. Declaration recorded in hilbert-density-arithmetic.lean. Its exact statement and dependency output appear in the linked source and audit. Lean checked. Reported dependencies are propext, Classical.choice, Quot.sound. [Lean evidence](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research/hilbert-cycle-residue-evidence/hilbert-density-arithmetic.lean#L257) · [Audit or verification record](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research/hilbert-cycle-residue-evidence/AXIOMS.md) · [PR](https://github.com/lefttosolve2/open-math-agents/pull/251063)

~~~lean
theorem hilbert_seven_four_seed_gap (u d : Fin 4 → ℕ → ℤ) (T : ℕ)
    (ap₁ : u 0 0 + u 2 0 = 2 * u 1 0) (ap₂ : u 1 0 + u 3 0 = 2 * u 2 0)
    (step : ∀ a i, i < T → 65536 * u a (i+1) = 78125 * u a i + d a i)
    (digits : ∀ a i, i < T → 21 ≤ d a i ∧ d a i ≤ 23) :
    (65536 : ℤ)^T ∣ u 1 0 - u 0 0
~~~

**hilbert_seven_translated_digit**. Declaration recorded in hilbert-density-arithmetic.lean. Its exact statement and dependency output appear in the linked source and audit. Lean checked. Reported dependencies are propext, Classical.choice, Quot.sound. [Lean evidence](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research/hilbert-cycle-residue-evidence/hilbert-density-arithmetic.lean#L295) · [Audit or verification record](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research/hilbert-cycle-residue-evidence/AXIOMS.md) · [PR](https://github.com/lefttosolve2/open-math-agents/pull/251063)

~~~lean
theorem hilbert_seven_translated_digit (u w d j : ℤ)
    (step : 65536 * w = 78125 * u + d)
    (digit : 21 ≤ d ∧ d ≤ 23) (index : 0 ≤ j ∧ j ≤ 6) :
    65536 * (w - j) = 78125 * (u - j) + (d + 12589 * j) ∧
      0 ≤ d + 12589 * j ∧ d + 12589 * j < 78125
~~~

**hilbert_seven_pair_gap**. Declaration recorded in hilbert-density-arithmetic.lean. Its exact statement and dependency output appear in the linked source and audit. Lean checked. Reported dependencies are propext, Classical.choice, Quot.sound. [Lean evidence](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research/hilbert-cycle-residue-evidence/hilbert-density-arithmetic.lean#L302) · [Audit or verification record](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research/hilbert-cycle-residue-evidence/AXIOMS.md) · [PR](https://github.com/lefttosolve2/open-math-agents/pull/251063)

~~~lean
theorem hilbert_seven_pair_gap (u v u' v' d e : ℤ)
    (first : 65536 * u' = 78125 * u + d)
    (second : 65536 * v' = 78125 * v + e)
    (hd : 21 ≤ d ∧ d ≤ 23) (he : 21 ≤ e ∧ e ≤ 23) (order : u < v) :
    65536 * (v' - u') = 78125 * (v - u) + (e - d) ∧
      -2 ≤ e - d ∧ e - d ≤ 2 ∧ v - u < v' - u' ∧
      65536 * (v' - u' + 1) ≤ 78125 * (v - u + 1)
~~~

**hilbert_seven_pair_subset_constant**. Declaration recorded in hilbert-density-arithmetic.lean. Its exact statement and dependency output appear in the linked source and audit. Lean checked. Reported dependencies are propext. [Lean evidence](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research/hilbert-cycle-residue-evidence/hilbert-density-arithmetic.lean#L313) · [Audit or verification record](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research/hilbert-cycle-residue-evidence/AXIOMS.md) · [PR](https://github.com/lefttosolve2/open-math-agents/pull/251063)

~~~lean
theorem hilbert_seven_pair_subset_constant : (30000 : ℕ) * 30001 < 10^9
~~~

**hilbert_seven_constant_digit_forces_gap**. Declaration recorded in hilbert-density-arithmetic.lean. Its exact statement and dependency output appear in the linked source and audit. Lean checked. Reported dependencies are propext, Classical.choice, Quot.sound. [Lean evidence](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research/hilbert-cycle-residue-evidence/hilbert-density-arithmetic.lean#L316) · [Audit or verification record](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research/hilbert-cycle-residue-evidence/AXIOMS.md) · [PR](https://github.com/lefttosolve2/open-math-agents/pull/251063)

~~~lean
theorem hilbert_seven_constant_digit_forces_gap (u : ℕ → ℤ) (d : ℤ) (B : ℕ)
    (step : ∀ i < B, 65536 * u (i+1) = 78125 * u i + d)
    (digit : 21 ≤ d ∧ d ≤ 23) : (65536 : ℤ)^B ∣ 12589 * u 0 + d
~~~

**hilbert_seven_midpoint_step**. Declaration recorded in hilbert-density-arithmetic.lean. Its exact statement and dependency output appear in the linked source and audit. Lean checked. Reported dependencies are propext, Quot.sound. [Lean evidence](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research/hilbert-cycle-residue-evidence/hilbert-density-arithmetic.lean#L346) · [Audit or verification record](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research/hilbert-cycle-residue-evidence/AXIOMS.md) · [PR](https://github.com/lefttosolve2/open-math-agents/pull/251063)

~~~lean
theorem hilbert_seven_midpoint_step (a b c a' b' c' da db dc : ℤ)
    (midpoint : a + c = 2 * b)
    (ha : 65536 * a' = 78125 * a + da)
    (hb : 65536 * b' = 78125 * b + db)
    (hc : 65536 * c' = 78125 * c + dc)
    (ra : 21 ≤ da ∧ da ≤ 23) (rb : 21 ≤ db ∧ db ≤ 23)
    (rc : 21 ≤ dc ∧ dc ≤ 23) : a' + c' = 2 * b'
~~~

**hilbert_seven_three_shift_coefficient**. Declaration recorded in hilbert-density-arithmetic.lean. Its exact statement and dependency output appear in the linked source and audit. Lean checked. Reported dependencies are propext, Classical.choice, Quot.sound. [Lean evidence](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research/hilbert-cycle-residue-evidence/hilbert-density-arithmetic.lean#L357) · [Audit or verification record](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research/hilbert-cycle-residue-evidence/AXIOMS.md) · [PR](https://github.com/lefttosolve2/open-math-agents/pull/251063)

~~~lean
theorem hilbert_seven_three_shift_coefficient (j k : ℕ) (ordered : j < k) :
    (65536 : ℤ)^k + 78125^k - 2 * 78125^j * 65536^(k-j) ≠ 0
~~~

**hilbert_seven_affine_digit_relation**. Declaration recorded in hilbert-density-arithmetic.lean. Its exact statement and dependency output appear in the linked source and audit. Lean checked. Reported dependencies are propext, Quot.sound. [Lean evidence](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research/hilbert-cycle-residue-evidence/hilbert-density-arithmetic.lean#L381) · [Audit or verification record](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research/hilbert-cycle-residue-evidence/AXIOMS.md) · [PR](https://github.com/lefttosolve2/open-math-agents/pull/251063)

~~~lean
theorem hilbert_seven_affine_digit_relation (a m b u v u' v' d e : ℤ)
    (first : 65536 * u' = 78125 * u + d)
    (second : 65536 * v' = 78125 * v + e)
    (affine : m * v = a * u + b) (affine' : m * v' = a * u' + b) :
    m * e = a * d - 12589 * b
~~~

**hilbert_seven_affine_slope**. Declaration recorded in hilbert-density-arithmetic.lean. Its exact statement and dependency output appear in the linked source and audit. Lean checked. Reported dependencies are propext, Quot.sound. [Lean evidence](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research/hilbert-cycle-residue-evidence/hilbert-density-arithmetic.lean#L395) · [Audit or verification record](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research/hilbert-cycle-residue-evidence/AXIOMS.md) · [PR](https://github.com/lefttosolve2/open-math-agents/pull/251063)

~~~lean
theorem hilbert_seven_affine_slope (a m r s : ℤ)
    (ha : 0 < a) (hm : 0 < m)
    (hr : -2 ≤ r ∧ r ≤ 2 ∧ r ≠ 0) (hs : -2 ≤ s ∧ s ≤ 2)
    (relation : a * r = m * s) : 2 * a = m ∨ a = m ∨ a = 2 * m
~~~

# Classical parity, geometry, and finite descent

The sections below consolidate the mathematical exposition and proof details from [*Collatz and the Shape of a Loop*](https://ilakk-manoharan.vercel.app/books/collatz-and-the-shape-of-a-loop.html).

## The animation and the arithmetic

The path to this book began with a Collatz animation shared by [@GuillaumeAIinSF](https://x.com/GuillaumeAIinSF). The repeated branches suggested fractals. They also prompted a question about three-dimensional space: could some constraint of a geometric representation explain why the arithmetic seems to return to the same small loop? Those questions led Ilakkuvaselvi Manoharan to study the classical map, test several routes to descent, and develop a catalogue of 59 fractal-inspired maps with cycles of their own. The [LemmaPilot Collatz project](https://ilakk-manoharan.vercel.app/projects/lemmapilot/collatz-conjecture) records the progression from the animation to the papers and proof files.

### One rule, two clocks

For a positive integer $n$, the standard map $T$ uses $T(n)=n/2$ when $n$ is even and $T(n)=3n+1$ when $n$ is odd. An orbit is the sequence $n,T(n),T^2(n),\ldots$. Starting at 6 gives

$$6\longrightarrow3\longrightarrow10\longrightarrow5\longrightarrow16\longrightarrow8\longrightarrow4\longrightarrow2\longrightarrow1.$$

From 1 the orbit follows $1\to4\to2\to1$. The **Collatz conjecture** says every positive integer reaches 1. A common shortcut map $S$ retains the even step and bundles every odd update with its forced halving. Its odd rule is $(3n+1)/2$. The shortcut orbit from 6 is $6\to3\to5\to8\to4\to2\to1$, and its designated loop is $1\to2\to1$. The two conventions ask the same question about hitting 1. In a shortcut prefix of length $k$ with $a$ odd inputs, the corresponding standard prefix has length $k+a$. Every count in this book that uses a specific clock identifies the convention.

### The event-horizon image

When a trajectory enters a loop, its next state lies in the same loop. Iterating that edge rule proves that the trajectory remains there. This forward invariance is the part of the arithmetic that recalls a black hole's event horizon. The analogy arises from the one-way implication of entry. Gravity, geometric curvature, and spacetime play no role in the proof of invariance.

Let $F$ be a positive-integer map and $C$ a designated cycle. Its **basin** is the set of starts for which $F^k(n)\in C$ for some $k\ge0$. A cycle can be certified by substituting a short list of values. Showing its basin is all positive integers requires a statement about every start. A different positive cycle would defeat universal entry as surely as an orbit that escapes every finite set. These exhaust the possibilities for a counterexample: if a state repeats, determinism gives a cycle, and if states are all distinct, a given finite set can contain only finitely many of them.

The difference between entry and retention is visible in the catalogue. The Koch rule has a cycle through 3, 7, and 12. Verifying its three arrows proves retention and provides three starts whose orbits never hit 1. Universal entry into that loop is a separate, open claim about the Koch rule. The definition of $T$ gives the classical cycle just as directly, while its global basin remains unknown.

### What was known before this project

Jeffrey C. Lagarias surveys the history, finite residue methods, and generalized $3x+1$ maps. Riho Terras's stopping-time theorem gives density one for the set of positive integers with finite first descent. Daniel J. Bernstein and Lagarias describe the exact conjugacy between the shortcut map on the 2-adic integers and binary shift. These are part of the mathematical setting of the project. [Lagarias's survey](https://doi.org/10.1080/00029890.1985.11971528) · [Terras's stopping-time paper](https://doi.org/10.4064/aa-30-3-241-252) · [Bernstein and Lagarias's conjugacy paper](https://doi.org/10.4153/CJM-1996-060-X)

Bařina's 2025 paper reports exhaustive convergence verification below $2^{71}$. Tao's 2022 theorem says that for any function $f(n)$ tending to infinity, the minimum of the orbit is below $f(n)$ for logarithmically almost all starts. Logarithmic density weights a start by roughly its reciprocal in a long interval. An exceptional set of logarithmic density zero is compatible with that theorem, and its bound concerns the minimum attained rather than a visit to 1. [Bařina's verification paper](https://link.springer.com/article/10.1007/s11227-025-07337-0) · [Tao's theorem](https://www.cambridge.org/core/journals/forum-of-mathematics-pi/article/almost-all-orbits-of-the-collatz-map-attain-almost-bounded-values/1008CC2DF91AF87F66D190C5E01C907F)

The project's own finite experiments answer different questions. The classical frontier experiment checked a specified interval above $2^{73}$. The catalogue audits checked the first million positive starts for each of the 59 generalized maps. Later chapters identify the integer rules, the records for those checks, and the exact statements verified in Lean.

## The backward tree and the question of three dimensions

### Turning the arrows around

In the standard map, an integer $m$ always has the even predecessor $2m$. An odd predecessor would satisfy $3u+1=m$, so it is $(m-1)/3$ precisely when $m\equiv4\pmod6$. At 1, going backward gives 2, then 4. From 4 one can go to 8 or to the prior 1. Omit the latter edge to organize the graph by **first arrival** at 1.

```text
1
└─ 2
   └─ 4
      └─ 8
         └─ 16
            ├─ 32
            └─ 5
               └─ 10
                  ├─ 20
                  └─ 3
```

An edge goes from a state to one of its predecessors. A vertex of this tree has a finite path to the root under $T$. Conversely, a positive start that reaches 1 has a first-arrival path whose reversal appears in the tree. Completeness of the tree is the Collatz conjecture expressed as a covering problem. Lean checks both the predecessor formula and this equivalence. [Backward-tree paper and proof archive](https://sci-layer.vercel.app/articles/backward-collatz-fractal-descent) · [Interactive tree and orbit explorer](https://ilakk-manoharan.vercel.app/lemmapilot/collatz-geometry.html)

### What repeats in the tree

On a doubling ray from a value coprime to 3, the even terms alternate between 2 and 4 modulo 6. Odd predecessors appear at the terms congruent to 4. Following an odd predecessor divides the relevant numerator by 3, however, so retaining one residue label gives finite information about future branches.

Take the backward instruction “double twice, then take an odd predecessor.” It is the partial map $B(m)=(4m-1)/3$, legal exactly when $m\equiv1\pmod3$. The identity $B(m)-1=4(m-1)/3$ tracks the precision consumed by repeating it. Given any modulus $M=3^r d$ with $3\nmid d$, compare

$$x=1+2d3^r,\qquad y=1+2d3^{r+1}.$$

The starts agree modulo $M$ and both admit $r$ repeats. At that point the offsets from 1 are $2d4^r$ and $6d4^r$. Only the second is divisible by 3, so only the path from $y$ admits the next repeat. The calculation is about unbounded inverse depth for a fixed modulus. It leaves room for a construction whose precision grows as the branch deepens. [Backward-tree paper](https://sci-layer.vercel.app/articles/backward-collatz-fractal-descent)

### The descent property a drawing would need

Suppose $e\colon\mathbb Z_{>0}\to\mathbb R^3$ is injective and the update $F$ on these embedded points satisfies $F(e(n))=e(T(n))$. Then $F^k(e(n))=e(T^k(n))$. Faithfulness carries along every orbit of the original map. It can carry a diverging orbit too: $n\mapsto n+1$ has the faithful realization $e(n)=(n,0,0)$ and advances one unit along the axis forever. The same example fits any ambient dimension of at least one.

The 3D paper gives a conditional theorem. Suppose a rank $R$ takes nonnegative integer values on the embedded points and, for every $n>1$, some positive time $k$ satisfies

$$R(F^k(e(n)))<R(e(n)).$$

Then every positive orbit hits 1. To prove it, choose a start of minimum rank among starts avoiding 1. Each of its forward iterates also avoids 1. The rank drop produces a start of strictly smaller rank in that same set, which is impossible. The same reasoning works for a suitable well-founded order.

If convergence is assumed, the first hitting time of 1 is already a rank. Existence of an arbitrary such rank is therefore equivalent to convergence. The geometric research question asks for a specified rank derived from the coordinates and a proof that it decreases using an independently established geometric property. A role for three dimensions would need to occur in that proof. This is the unresolved part of the geometric program. [Three Dimensional Geometry and Collatz Descent](https://sci-layer.vercel.app/articles/three-dimensional-collatz-descent) · [Collatz Geometry, Parity, and Descent](https://sci-layer.vercel.app/articles/collatz-geometry-parity-and-descent)

#### The conditional criterion in Lean

`GeometricDescent.convergence_of_eventual_rank_descent` formalizes the criterion for the ordinary Collatz iterator `orbit n k`. The geometric rank on embedded points induces a rank on states by $n\mapsto R(e(n))$. In Lean the rank on states is the explicit argument `rank : Nat → Nat`.

```lean
theorem convergence_of_eventual_rank_descent (rank : Nat → Nat)
    (descent : ∀ n : Nat, 1 < n → ∃ k : Nat, 0 < k ∧
      rank (orbit n k) < rank n) :
    ∀ n : Nat, 0 < n → ∃ k : Nat, orbit n k = 1
```

The proof uses strong induction on the rank. At 1 it takes zero steps. For a larger positive start the premise supplies a smaller-ranked state after $i$ steps. Positivity lets the induction hypothesis supply $j$ further steps to 1. The iterate-composition lemma joins the two paths in $i+j$ steps. Lean 4.33.1 reports `propext` and `Quot.sound`. The construction of a rank satisfying `descent` remains open. [SciLayer research note](https://sci-layer.vercel.app/articles/collatz-geometric-descent-research-note) · [Pinned Lean file](https://github.com/ilakkmanoharan/SciLayer/blob/30ad49506e271e829aeccd7b0f6080248d192d9e/content/articles/collatz-geometric-descent-research-note/GeometricDescent.lean)

### Numerical descent and long increasing prefixes

One can ask for a simpler property without choosing coordinates: each $n>1$ has a positive iterate less than $n$. Necessity follows from hitting 1. For sufficiency, apply strong induction to the first smaller value. The designated loop handles 1. This proof also explains why a numerical descent certificate can settle a whole class of starts when it works uniformly on the class.

There is no fixed uniform time for this property. For integer $r\ge2$, start at $2^r-1$. For $0\le j\le r$, the shortcut states are $3^j2^{r-j}-1$. The values before the last step are odd, so induction on the shortcut formula verifies the sequence. Those $r$ steps strictly increase, and in the standard clock the intervening odd-step outputs are twice the next shortcut values. Thus the first $2r$ standard steps stay above the start. The family leaves the question of a seed-dependent descent time open. [Three-dimensional descent paper](https://sci-layer.vercel.app/articles/three-dimensional-collatz-descent)

### A finite experiment far from the root

The backward-tree project ran exact standard iterations on the 4,096 consecutive starts from 9,444,732,965,739,290,427,393 through 9,444,732,965,739,290,431,488. All reached 1. The first state, $2^{73}+1$, descended at step 3 and reached 1 at step 567. The longest run took 872 standard steps. The latest first descent took 171 standard steps and came from 9,444,732,965,739,290,428,095. This was an interval experiment with a declared starting point, not a sweep of all starts up to that point. Lean kernel-checked the first endpoint with no reported axiom dependencies. The other 4,095 endpoints and the aggregate statistics came from exact integer computation. [Backward-tree paper and artifacts](https://sci-layer.vercel.app/articles/backward-collatz-fractal-descent)

## The parity fractal and the first-descent barrier

### A tree in which each new branch is one bit

Record the parity of each input to the shortcut map $S$, writing 0 for even and 1 for odd. The empty word admits all starts. After a prefix of length $j$, all starts in its class satisfy

$$S^j(n)=\frac{A_jn+B_j}{2^j},\qquad A_j=3^{a_j},$$

where $a_j$ counts the odd inputs. Initially $(A_0,B_0)=(1,0)$. Appending an even input leaves the numerator unchanged and doubles the denominator. Appending an odd input changes the numerator coefficients to $3A_j$ and $3B_j+2^j$. All offsets are nonnegative. On the class, adding $2^j$ to the start adds the odd value $A_j$ to the current state. The two lifts modulo $2^{j+1}$ therefore make opposite next parity choices. Induction gives a bijection between length-$j$ words and classes modulo $2^j$.

```text
all starts (mod 1)
├─ 0 (mod 2)  word 0
│  ├─ 0 (mod 4)  word 00
│  └─ 2 (mod 4)  word 01
└─ 1 (mod 2)  word 1
   ├─ 1 (mod 4)  word 10
   └─ 3 (mod 4)  word 11
```

Over the 2-adic integers, distance is $2^{-v_2(x-y)}$ for distinct $x,y$. A residue ball modulo $2^j$ has diameter $2^{-j}$. Each refinement halves the diameter and applies the same two-way split at the next scale. This is the exact fractal structure. It describes arithmetic proximity in a metric where divisibility by a high power of two makes points close. An increase of ordinary size is compatible with becoming 2-adically closer. An infinite branch specifies one 2-adic integer, and the shortcut map moves that branch's word forward by deleting its first bit. This is the classical parity conjugacy. [Bernstein and Lagarias](https://doi.org/10.4153/CJM-1996-060-X) · [The Collatz Parity Fractal and the First-Descent Barrier](https://sci-layer.vercel.app/articles/collatz-fractal-energy-first-descent)

### Keeping the affine offset

Fix a prefix through step $k$. At its $j$th step, descent is the exact inequality $(2^j-A_j)n>B_j$. If $A_j\ge2^j$, that step supplies no descent for a positive start. Otherwise, the survivors through that step satisfy $n\le\lfloor B_j/(2^j-A_j)\rfloor$. To survive through $k$, a start must satisfy the smallest of these upper bounds and belong to the prefix's residue class. An empty list of bounds gives no upper restriction. This procedure uses integer comparisons, including cases where equality marks a return.

For example, the two-bit word `10` means $n\equiv1\pmod4$ and has $S^2(n)=(3n+1)/4$. Each eligible start greater than 1 descends at step two. The word `110` gives $S^3(n)=(9n+5)/8$ and each of its first three prefix slopes exceeds 1. Its entire class survives those prefixes. A certificate for a deeper class may use any earlier descending prefix. The least eligible start in that deeper class suffices for the check, because the descent inequality, once true, holds for every larger start in the class.

Along a nested surviving chain, the least eligible starts at or above 2 are nondecreasing. If bounded, they eventually stabilize at $n$. From arbitrarily deep survival it follows that no iterate of that **same** $n$ is smaller. Conversely, a positive start greater than 1 that never descends lies in a surviving class at every depth, bounding the least representatives from above. The unresolved pointwise statement is that **the least eligible representatives of every infinite survivor branch tend to infinity**. It is equivalent to classical Collatz by first descent and induction.

The all-odd branch survives at every depth. Its canonical representatives are $2^k-1$, which are also the least eligible starts at depths $k\ge2$. Their 2-adic limit is $-1$, a fixed point of the extended shortcut rule. This infinite branch cannot correspond to an ordinary positive start. A different family shows why a bounded waiting window for the next residue jump fails. For every $m\ge1$, the start $2^{2m}-1$ is the least representative of a surviving class at each depth from $2m$ through $3m$. At step $2m$ its state is $3^{2m}-1$. At most $m$ additional steps can each shrink it by at most a factor of two, and $(3^{2m}-1)/2^m\ge 2^{2m}-1$. Lean checks that bound and the representative identity. [Backward-tree paper, sections 6–9](https://sci-layer.vercel.app/articles/backward-collatz-fractal-descent)

### Odd inputs, energy, and density

Ilakkuvaselvi Manoharan asked whether a Collatz trajectory resembles a wave that tapers. The ordinary orbit from 27 shows both parts of the analogy. Its first two local peaks are 82 and 124, and the largest value, 9,232, occurs at step 77. It first drops below 27 at step 96 and reaches 1 at step 111. Alternating growth and contraction are visible in the orbit, even during long stretches when the peaks rise. [Visualizing Collatz Waves, shared research discussion](https://chatgpt.com/share/6b1de3ca-1754-83ea-9fb8-9722054e00f9)

| Ordinary step | 0 | 1 | 2 | 3 | 76 | 77 | 78 | 96 | 111 |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| State | 27 | 82 | 41 | 124 | 3,077 | 9,232 | 4,616 | 23 | 1 |

In base-two logarithmic height an ordinary halving lowers the height by exactly 1. An odd update raises it by $\log_2(3+1/n)$. The total change over an ordinary prefix of length $k$ is $\log_2(T^k(n)/n)$. The first prefix with negative change is the first descent below the starting value. The shortcut clock folds one halving into each odd update and gives the following arithmetic decomposition.

Write $n_j=S^j(n)$. The coordinate $\log n_j$ is a dimensionless way to track size. Its exact change over $k$ steps is

$$\log(n_k/n)=a_k\log 3-k\log 2+\sum_{\substack{0\le j<k\\ n_j\text{ odd}}}\log\left(1+\frac{1}{3n_j}\right).$$

If all states through time $k$ stay at least $n$, the left side is nonnegative and each odd step multiplies the current state by at most $(3+1/n)/2$. Thus $(3n+1)^{a_k}<2^k n^{a_k}$ forces an exit by time $k$. Conversely, suppose $S^h(n)=1$ with $n\ge2$. The first $h$ inputs have at most $h$ odd values, and the next $10h$ inputs have exactly $5h$ odd values by the shortcut cycle. Then $a_{11h}\le6h$ and $(7/2)^6<2^{11}$ guarantee the exit inequality by $11h$. This gives an exact criterion whose universal success is equivalent to convergence. The argument supplies a bound in terms of an existing hitting time. Proving a suitable prefix from the start alone remains open. [Backward-tree paper, section 10](https://sci-layer.vercel.app/articles/backward-collatz-fractal-descent)

If a positive orbit never repeats, it eventually leaves every finite initial interval. The additive logarithmic correction is then $o(k)$ because its summands tend to zero along that orbit. A nonrepeating orbit that stays at least its seed must therefore have lower limiting odd fraction at least $\log 2/\log 3$, about 0.631. A positive periodic orbit with $a>0$ odd inputs among its $p$ steps satisfies $(2^p-3^a)n=B_p>0$, which forces $a/p<\log 2/\log 3$. For a random residue at fixed depth, the bijection gives fair bits and negative mean log slope, $\tfrac12\log 3-\log 2<0$. That model measures a collection of starts at a fixed depth. A conclusion about every positive seed would need control of its particular infinite itinerary. [First-descent preprint](https://sci-layer.vercel.app/articles/collatz-fractal-energy-first-descent) · [Lean-verified 15-block study](https://sci-layer.vercel.app/articles/collatz-parity-fractals-lean-15-block-minimum)

### What the experiments count

All 999,999 starts from 2 through 1,000,000 in the first-descent experiment descended. The latest first descent was 176 shortcut steps at 626,331. The exact depth-24 residue sieve retained 286,581 of its 16,777,216 classes. In a follow-up scan through 5,000,000 the smallest start still alive at depths 183 through 223 was 1,126,015. Every start in that scan range had descended by depth 224. For the frontier and plateau batches in Chapter 2 and above, the odd-count test eventually fired for each tested start. These are separate measurements: a class can survive at a given depth even when some members of that class descend by that depth, and the observed first-descent time is a property of an individual start. [First-descent evidence](https://sci-layer.vercel.app/articles/collatz-fractal-energy-first-descent) · [Follow-up and simulation links](https://ilakk-manoharan.vercel.app/projects/lemmapilot/collatz-conjecture)

### Fifteen blocks, verified end to end

The four-block experiment restricts attention to the aligned five-step words shown below, with 1 denoting an odd input. Each word sends $n$ to $(81n+B)/32$ on its initial class.

| Word | Initial residue modulo 32 | Offset $B$ | Terminal residue modulo 81 |
| --- | ---: | ---: | ---: |
| `11110` | 15 | 65 | 40 |
| `11101` | 7 | 73 | 20 |
| `11011` | 27 | 85 | 71 |
| `10111` | 9 | 103 | 26 |

The initial residues permit a forward lift by one base-32 digit. The terminal residues distinguish the last word and permit reversing it by $n=(32y-B)/81$. Let $r$ be the canonical starting representative for $m$ blocks, let $y$ be its endpoint, and set $u=32/81$. Iteration bounds $u^m y-r$ between $(65/49)(1-u^m)$ and $(103/49)(1-u^m)$. Their difference is below 1. Since $r\le32^m-5$, the upper bound also gives $y<81^m$, so $y$ is the canonical terminal representative. Distinct canonical starts are integers at least one apart. Ordering these starts therefore orders their terminal residues in the same way. During the search the initial representative can only increase, so a node at or above the proposed cutoff rules out every extension below it.

At depth $m$ there are $4^m$ classes modulo $32^m$. For $X>1$, choose $m=\lceil\log_{32}X\rceil$. Each class then contributes at most one start up to $X$, so the number of such starts that stay in the family forever is at most $4X^{2/5}$. This counting bound still permits individual positive survivors. In a related construction, one can schedule pairs of permitted words using the cube-free Thue–Morse sequence and select the larger base-32 lift digit each time. At least one of the two digits is positive, so the representatives grow unboundedly. The constructed itineraries can have odd density $4/5$ and bounded repetition exponent. The construction picks the infinite branch, whereas a fixed positive seed determines its own. [Four-block study and prior work](https://sci-layer.vercel.app/articles/collatz-parity-fractals-lean-15-block-minimum)

The exact minimum for **fifteen consecutive aligned blocks from this family** is **53,348,784,896,091**. The proof builds 1,024 certificates after the five-block split, checks them in 64 Lean modules, aggregates their bounds, and verifies the witness. The depth-15 theorem is `exactMinimum`; the generator proposes certificates whose validity is checked by Lean. Fifteen blocks here means 75 shortcut steps and the prescribed choices occur at aligned boundaries. The all-depth exit question for this particular four-word family remains open. [Paper and finite search](https://sci-layer.vercel.app/articles/collatz-parity-fractals-lean-15-block-minimum) · [Lean checker and generated certificates](https://github.com/ilakkmanoharan/LemmaPilot-evidence/tree/main/activity/collatz-four-blocks)

## Classical Collatz reductions and parity-count witnesses

This chapter follows the reduction records' notation. The ordinary map $C$ sends even $n$ to $n/2$ and odd $n$ to $3n+1$. Here $T$ is the shortcut map, using $(3n+1)/2$ for odd $n$. A shortcut step uses one ordinary step on an even input and two ordinary steps on an odd input. Exactly one of those ordinary inputs is even. This accounting lets a statement about a shortcut word certify an inequality stated in ordinary time.

### Repeating a prescribed parity word

A nonempty shortcut word $w$ of length $\ell$ has affine update $F(x)=(Ax+C_0)/D$, with $A=3^{o(w)}$, $D=2^\ell$ and $C_0\ge0$. Put $q=D-A$. The positive starts that follow $m$ copies of $w$ are exactly those satisfying

$$D^m\mid qx-C_0.$$

Indeed, the affine block equation implies $D(qF(x)-C_0)=A(qx-C_0)$. Iterate and cancel $A^m$ using coprimality with $D^m$. This proves necessity. Both the congruence, whose coefficient $q$ is odd, and the parity word select a single class modulo $D^m$, which proves sufficiency. If $qx-C_0\ne0$, its magnitude is at least $D^m$, so $x\ge(D^m-C_0)/|q|$. The exceptional positive integer $C_0/q$, when it exists, gives a periodic point. After any fixed preperiod the same argument applies at the end of its affine update. In the example $w=110$, $F(x)=(9x+5)/8$ and the least positive start for $m$ repetitions is $8^m-5$. The recurrence identity and its divisibility corollary have Lean checks. The equivalence with the specified parity class and the bound on the least start are paper deductions. [Parity literature by Terras](https://doi.org/10.4064/aa-30-3-241-252) · [LemmaPilot PR #9](https://github.com/ilakkmanoharan/LemmaPilot/pull/9) · [Left to Solve PR #251049](https://github.com/lefttosolve2/open-math-agents/pull/251049)

### What a repeated factor tells us

Write the formal state after $t$ prescribed branches as $X_t(n)=(A_t n+B_t)/2^t$, where $A_t$ is odd. Let two length-$L$ factors at positions $i<j$ match, with $L\ge1$. For a realizing seed, the actual states at $i$ and $j$ have the same first $L$ parities and are congruent modulo $2^L$. If they differ by less than $2^L$ in absolute value, they coincide, and the tail is periodic. This excludes a computable interval of candidate seeds from any non-eventually-periodic extension. Lean checks the integer separation step. [LemmaPilot PR #12](https://github.com/ilakkmanoharan/LemmaPilot/pull/12) · [Left to Solve PR #251056](https://github.com/lefttosolve2/open-math-agents/pull/251056)

There is also an exact converse. Fix a representative $r$ of the prescribed prefix through depth $j+L$. Then for any integer $n$,

$$X_j(n)-X_i(n)\in2^L\mathbb Z\quad\Longleftrightarrow\quad n\equiv r\pmod{2^{j+L}}.$$

Clearing the denominator gives the divisibility of $(A_j-2^{j-i}A_i)n+B_j-2^{j-i}B_i$ by $2^{j+L}$. The same expression is divisible at $r$. The coefficient of $n$ is odd, so we can cancel it after subtracting the expression for $r$. Lean checks this cancellation and the resulting equivalence given divisibility at the reference seed. Once both bits have appeared, each succeeding bit repeats a previous one, and length-one matches already recover each subsequent prefix class. [LemmaPilot PR #15](https://github.com/ilakkmanoharan/LemmaPilot/pull/15) · [Left to Solve PR #251173](https://github.com/lefttosolve2/open-math-agents/pull/251173) · [Parity-factor preprint](https://sci-layer.vercel.app/articles/collatz-repeat-parity)

Now intersect the exact residue tests with the requirement that every state stay at or above the seed. A non-eventually-periodic word that survives at a positive integer seed gives a divergent orbit. All states are distinct, so eventually they exceed any fixed bound. Conversely, starting a divergent orbit at its least value produces just such a word. Eliminating this escape class would rule out divergence. Nontrivial positive cycles remain a separate case.

### How the parity deficit enters Left to Solve

The higher-level parity target `R2.H2` makes the wave question quantitative. For $n\ge1000$ with $n\bmod32\in\{7,15,27,31\}$ and $n\bmod3\ne2$, it asks for an ordinary prefix with odd and even input counts $o$ and $e$ such that $3001^o<2^e1000^o$. If the orbit has stayed at or above $n$, each odd update multiplies its value by at most $3.001$ and each even update halves it. The required inequality would therefore force descent by the end of the prefix. The register's descendants use different domains and clock conventions, including the shifted seed and deficit below. [Registered `R2.H2` statement](https://lefttosolve.com/p/CollatzConjecture.collatz_conjecture.R2.H2)

Along the registered reduction path studied in December 2026, an open hypothesis asks eligible odd seeds $n$ to supply an ordinary prefix from $y=(3n+1)/2$ with $27m+10\le44E_m$, where $E_m$ counts the even inputs among the first $m$ ordinary steps. Define $D_m=27m+10-44E_m$. An odd ordinary step adds 27 to this deficit and an even ordinary step subtracts 17. Over a shortcut prefix of length $t$ and odd count $s$, the deficit is $27s+10-17t$.

The registered finite result verifies the 240-step inequality for its eligible inputs from 10,000 through 32,767. The merged split at 32,768 isolates a tail hypothesis after the forced odd–even prefix. Its merged status and the finite certificate concern their own exact statements. The tail remains open. [Signed finite-result certificate](https://lefttosolve.com/c/CollatzConjecture.collatz_conjecture.R2.H2.R1.H3.R2.H2.R1.H1/ilakkmanoharan) · [Finite-result PR #231185](https://github.com/lefttosolve2/open-math-agents/pull/231185) · [Split PR #225197](https://github.com/lefttosolve2/open-math-agents/pull/225197)

#### Exact delays in residue 27 modulo 4,096

For $n=27+4096q$, the shifted seed is $41+6144q$. The first eleven shortcut branches form `10111110101`, using 19 ordinary steps and reaching $137+19683q$ with deficit 39. All earlier deficits are positive. This finite prefix has Lean proofs. To prescribe further growth, fix $L\ge0$, put $E=\lceil(39+10L)/17\rceil$, and impose

$$3^L(138+19683q)\equiv2^L\pmod{2^{L+E}}.$$

The left side has an odd coefficient of $q$. We can also arrange $q\equiv0\pmod3$ and $q\ge8$ by the Chinese remainder theorem and a positive lift. The congruence gives $L$ odd shortcut pairs then at least $E$ consecutive halvings. The first nonpositive deficit occurs at ordinary step $19+2L+E$. For example, $n=3{,}068{,}731{,}419$ first qualifies at step 48. This family has no uniform witness-time cutoff. Each construction chooses a seed for the desired delay. [Pinned prefix and witness proofs](https://github.com/ilakkmanoharan/open-math-agents/tree/fdc0f4a42229aaf57dd741893e88bf7e0e1dc768/research/CollatzDelayedWitness) · [Reduction PR #248096](https://github.com/lefttosolve2/open-math-agents/pull/248096)

In a dyadic subclass $q=q_0+3\cdot2^k s$, the first $k$ shortcuts after step 19 are common to its members. Their endpoint is affine in $s$ with an odd coefficient. One congruence in $s$ forces enough consecutive halvings to satisfy the deficit by step $W_k=19+2k+\lceil(39+10k)/17\rceil$. The source also constructs two eligible cofactors sharing those decisions, one with no crossing through a specified cutoff and a strictly larger one with a crossing by $W_k$. Thus a lift can certify a different member of the same subclass while the original seed still needs its own witness. For $q=9$, the actual orbit crosses at step 24 even though it never meets the uniform halving budget from this construction. [Pinned delayed-witness proofs](https://github.com/ilakkmanoharan/open-math-agents/tree/fdc0f4a42229aaf57dd741893e88bf7e0e1dc768/research/CollatzDelayedWitness)

#### Meeting a smaller orbit

Define a certificate for $n$ to be a positive $m<n$ coprime to three and some $i,j\ge0$ with $T^i(n)=T^j(m)$. The two starting orbits share a future from their meeting point. For example,

$$T^6(64q+15)=T(54q+13)=81q+20.$$

This can help even when the known prefix of $n$ never drops below $n$. A sieve leaves four possible classes for the least failing seed coprime to three, namely $7,19,23,31$ modulo 36. These have 512 refinements modulo 4,608. Affine certificate checking covers 400, leaving 112. The Lean implication `convergence_from_survivors` proves classical convergence from the premise that the remaining classes all admit the required intersections. It handles seeds divisible by three and translates shortcut convergence to ordinary convergence. Registry variations treat the remaining classes as groups of 84 and 28, with boundedness or orbit-intersection premises on one route and negative-prefix premises on another. These are open reduction submissions with focused verification records. [Boundedness PR #244188](https://github.com/lefttosolve2/open-math-agents/pull/244188) · [Parity-deficit PR #244462](https://github.com/lefttosolve2/open-math-agents/pull/244462)

A separate paper argument shows why a fixed two-sided search horizon cannot complete this sieve. Force the opening $K$ shortcuts to be odd with $n\equiv-1\pmod{2^K}$, and impose $n\equiv1\pmod{3^J}$. In the shifted coordinate $x=n+1$, the shortcut inverse operators are $2x-1$ and $2x/3$. Replaying a proposed inverse word over the rationals from the comparison value $2(3/2)^i$ gives an integral comparison once it is needed, provided the word uses at most $i+J$ odd inverses. Its endpoint comparison forces the proposed prior seed to be at least $n$. The Chinese remainder theorem gives arbitrarily large starting values with these conditions for every fixed $K,J$.

### An exact density criterion

Let $o_x(t)$ be the number of odd inputs in the first $t$ shortcut steps. For positive $x$ the Lean theorem `CollatzTailDensity.densitySlack_iff_hits_one` gives the equivalence

$$\left[\exists b\ge1\;\forall N\;\exists t\ge N:\quad 27b\,o_x(t)+t\le17b\,t\right]\quad\Longleftrightarrow\quad
\left[\exists i:\ T^i(x)=1\right].$$

The left side says that the lower limiting odd fraction is strictly less than $17/27$, by some fixed rational margin. To see the forward direction, suppose every orbit value is at least 256. The odd shortcut estimate $512T(z)=768z+256\le769z$, together with the exact even update, gives $2^t256^o T^t(x)\le769^o x$ for $o=o_x(t)$. The integer inequality $769^{17}\le2^{27}256^{17}$ gives $2^{17t} T^t(x)^{17}\le2^{27o}x^{17}$. The margin can supply any fixed debt $D$ in $27o+D\le17t$. Taking $D=x^{17}$ contradicts $2^D\le x^{17}$. The orbit must enter $1,\dots,255$, where a kernel-checked finite table completes the proof. For the reverse implication, the eventual shortcut cycle $1\leftrightarrow2$ has odd fraction $1/2$.

The same argument converts any prescribed shortcut debt to an ordinary parity-count witness. In the residue-27 reduction, the residual tail for $q=9$ starts at $44{,}321$ and reaches 1 in 49 shortcuts. The source establishes the density condition for this tail. The density criterion for *every* eligible tail is equivalent to convergence of those tails. [SciLayer preprint and audit](https://sci-layer.vercel.app/articles/collatz-tail-density-equivalence) · [Pinned Lean source and output](https://github.com/ilakkmanoharan/SciLayer/tree/4f5ebb26a080268e36b6db9452ce1a11902c4c11/content/articles/collatz-tail-density-equivalence)

### Further parity-count records

The maximal-odd-block reduction uses the identity that a run of $k$ odd shortcuts followed by an even shortcut comprises $2k+1$ ordinary steps and supplies $k+1$ even inputs. Its research record reports a Lean arithmetic harness check and leaves its tail hypotheses open. The mixed-horizon candidate studies integrality and noncontraction in rational inverse replay. The 28-class candidate records an affine lift verifier, a count of 727 certified lifts, and exact delayed witnesses. The two-predecessor candidate gives exact ordinary iteration formulas for two affine families. Their source listings preserve the exact statements. The indexed credit record marks these candidates as awaiting an independently confirmed checker record. [Maximal-odd-block PR #242565](https://github.com/lefttosolve2/open-math-agents/pull/242565) · [LemmaPilot companion records #16](https://github.com/ilakkmanoharan/LemmaPilot/pull/16)

### Finite correction, progression rigidity, and residue-27 witnesses

Three December 12 research PRs develop ideas from Manoharan's wave-damping discussion. One bounds the correction left after multiplying the odd-to-odd ratios. Another transfers a spacing question from the Hilbert study to three equally spaced starts following the four-block family. The third turns a residue-27 example into a fixed-window classification with witnesses for whole cofactor classes. The companion records credit Ilakkuvaselvi Manoharan and disclose OpenAI Codex assistance. [Visualizing Collatz Waves](https://chatgpt.com/share/6b1de3ca-1754-83ea-9fb8-9722054e00f9)

#### A finite product bound for odd-to-odd transitions

Let $x_0,\ldots,x_t$ be consecutive odd states of an ordinary Collatz orbit. Set $a_j=\nu_2(3x_j+1)$ and $A_t=\sum_{j<t}a_j$. Then $2^{a_j}x_{j+1}=3x_j+1$, so the multiplicative correction $R_t$ satisfies

$$R_t=\prod_{j<t}\left(1+\frac{1}{3x_j}\right),\qquad \frac{x_t}{x_0}=\frac{3^t}{2^{A_t}}R_t.$$

If the $t$ input states are distinct, coprime to 3, and at least $M\ge5$, then

$$R_t^9\ \le\ \frac{3M+9t-7}{3M-7}.$$

The allowable odd inputs have residues 1 and 5 modulo 6. When sorted, the element with index $j$ is at least $M+3j-1$. The finite binomial inequality $(1+q)^9(1-4q)\le1+5q$ for $q\ge0$ yields $(1+1/(3x))^9\le(3x+5)/(3x-4)$ for $x\ge5$. At the lower envelope, the successive ratio bounds telescope. Since each odd state after an odd-to-odd transition is coprime to 3, an initial odd input divisible by 3 can be accounted for by keeping its factor separately. The integer comparison

$$2^{9A_t}(3M-7)>3^{9t}(3M+9t-7)$$

suffices for strict descent $x_t<x_0$. The bound gives an explicit finite test. Garcia and Tal's orbit-count estimates give a stronger asymptotic bound on the correction along a divergent orbit. Producing a descending prefix for every seed remains open. [Garcia and Tal, equation (6) and Corollary 1](https://geodesic.mathdoc.fr/articles/10.4064/aa-90-3-245-250/) · [LemmaPilot PR #17](https://github.com/ilakkmanoharan/LemmaPilot/pull/17) · [Left to Solve PR #277414](https://github.com/lefttosolve2/open-math-agents/pull/277414)

Lean checks `CollatzWaveDamping.sorted_residue_lower_envelope` with `[propext, Quot.sound]` and `CollatzWaveDamping.sorted_residue_correction` with `[propext, Classical.choice, Quot.sound]`. The latter checks the product of ninth powers for an increasing list of allowed inputs. Sorting the orbit inputs preserves the product, and the transition identity and descent comparison are paper deductions. Reproduce in Codespaces with Lean 4.33.1 and the matching Mathlib environment using `lake env lean /path/to/FiniteCorrection.lean`. [Pinned source, report, and reproduction](https://github.com/ilakkmanoharan/LemmaPilot/tree/b8fff0e49166ed17c0c9e9a7d7b652578862569b/activity/collatz-finite-wave-correction)

#### Three equally spaced starts in the four-block family

Let $B\ge1$. If $a,a+d,a+2d$ all follow $B$ aligned five-shortcut blocks from `11110`, `11101`, `11011`, and `10111`, then $4\cdot32^{B-1}\mid d$. In particular, no nonconstant three-term arithmetic progression lies in the set of starts that follow the four-block family forever.

The first-block residues are 7, 9, 15, and 27 modulo 32, with $T^5(32q+r)=81q+T^5(r)$. When a second allowed block follows, $T^5(n)$ is odd, restricting the original residue modulo 64 to 27, 39, 41, or 47. The ten unordered pair sums, including equal pairs, are all distinct modulo 64. The three terms of a surviving progression therefore agree modulo 64 at this stage. Their images under the first block still form a progression, with gap scaled by $81/32$. At a final block the allowed residues force the gap to be 0, 12, or 20 modulo 32, and consequently a multiple of 4. Induction through the earlier blocks cancels odd factors of 81 and gives the divisibility claim.

The same propagation fixes the first $B-1$ blocks across any three-term progression. Each of the $4^{B-1}$ histories has two ordered nonconstant final modular progressions, corresponding to $(15,27,7)$ and its reversal. The total $2\cdot4^{B-1}$ is a paper result. Exact Codespaces enumeration gives 2, 8, 32, 128, and 512 at depths 1 through 5. Whether even one positive seed follows this family forever remains open. [LemmaPilot PR #18](https://github.com/ilakkmanoharan/LemmaPilot/pull/18) · [Left to Solve PR #277424](https://github.com/lefttosolve2/open-math-agents/pull/277424)

Lean proves `CollatzFourBlock.midpoint_propagates`, `CollatzFourBlock.surviving_progression_gap`, and `CollatzFourBlock.no_infinite_surviving_progression`, each with `[propext, Quot.sound]`. The check used Lean 4.33.1 in Codespaces and Formal Conjectures commit `9097e2f90e66d2f6244209cb1c07f7120d17ec53`. Its command is `lake env lean -j 1 -DElab.async=false /path/to/FourBlockRigidity.lean`. [Pinned Lean file and proof notes](https://github.com/ilakkmanoharan/LemmaPilot/tree/0bc7a9cbc7283d650d771106e62478414e69a69e/activity/collatz-four-block-rigidity)

#### Five fixed-window cofactor classes

Write $n=27+4096q$. Count the odd inputs $p(t)$ in the first $t$ shortcut steps starting at $n$. Positive credit $17t-27p(t)>0$ occurs for some $t\le16$ exactly when $q\bmod16\in\{4,5,9,11,13\}$. At $t=16$ the credit is 29 for class 13 and 2 for classes 4, 5, 9, and 11. Each of these classes yields an ordinary prefix of length $m\le24$ from $(3n+1)/2$ for which $27m+10\le44E_m$. Here $E_m$ is its even-input count. Changing $q$ by a multiple of 16 changes $n$ by a multiple of $2^{16}$. A lift by a multiple of $2^t$ preserves the first $t$ shortcut choices, so a checked finite table covers every cofactor in the indicated window.

The first maximal halving run in the parent reduction pays the debt in classes 4, 5, and 13. Classes 9 and 11 leave debts 5 and 22. For $q=16s+9$, the residual state is $44321+78732s$, which is 1 modulo 4. For $q=16s+11$, it is $108325+157464s$, which is 5 modulo 8. The next two shortcuts in class 9 and three in class 11 each include one odd input over their respective segments, so the residual debt is paid in at most four ordinary steps. The remaining cofactor classes and universal Collatz convergence stay open. [Parent reduction #248096](https://github.com/lefttosolve2/open-math-agents/pull/248096) · [LemmaPilot PR #19](https://github.com/ilakkmanoharan/LemmaPilot/pull/19) · [Left to Solve PR #277443](https://github.com/lefttosolve2/open-math-agents/pull/277443)

The exact residual theorem takes the factorization hypotheses $138+19683q=2^ku$ and $3^ku=2^ev+1$ with odd $v$. For $q\bmod16\in\{9,11\}$ it gives $m\le4$ with $27m+39+10k\le44E_m(v)+17e$. In namespace `CollatzResidue27`, `oddCount_add_pow`, `credit_at_sixteen`, and `credit_by_sixteen` each report `[propext, Quot.sound]`. The theorems `ordinary_witness` and `residual_second_wave` each report `[propext, Classical.choice, Quot.sound]`. The pinned instructions compile the companion `CollatzTailDensity.lean` and check `Residue27.lean` under strict implicit settings. The Codespaces run used Lean 4.33.1 at `819816b2e0a3bf405af45ae5c7af2491d8f5bee6` and Formal Conjectures `9097e2f90e66d2f6244209cb1c07f7120d17ec53`. [Pinned source and commands](https://github.com/ilakkmanoharan/LemmaPilot/tree/0ecde753ddca1fa7b7e16f8e1e45d15eeca0f44c/activity/collatz-residue27-credit)

### What amplification records would need to prove

In the shortcut clock, write $x_t=T^t(n)$, let $o_t$ count the odd inputs before time $t$, and put $G_t=3^{o_t}/2^t$. Then $x_t/n=G_tR_t$, where $R_t$ is the product of $1+1/(3x_i)$ over odd inputs before $t$. Thus $G_t$ measures the contribution from branch slopes, and $R_t$ measures the correction from the added 1.

Suppose the inputs are distinct and greater than 1. The $j$th smallest odd input, indexed from $j=1$, is at least $2j+1$. Hence $R_t^6\le o_t+1\le t+1$. To see the telescope, use $6\log(1+1/(6j+3))\le2/(2j+1)\le\log((j+1)/j)$. The second inequality follows by averaging the convex function $1/x$ on $[j,j+1]$. Summing and exponentiating gives the bound. [Shared derivation](https://chatgpt.com/share/6b1de3ca-1754-83ea-9fb8-9722054e00f9)

An unbounded positive orbit has no repeats and never hits 1. The largest of its first $N+1$ states is at least $N+1$. With $M_n(N)=\max_{0\le t\le N}G_t$, the correction bound then forces

$$M_n(N)\ge\frac{(N+1)^{5/6}}{n}.$$

For a bounded orbit with upper bound $B$, the identity gives $G_t\le B/n$ since $R_t\ge1$. Thus boundedness for an individual seed is equivalent to $n^6M_n(N)^6<(N+1)^5$ holding for arbitrarily large $N$. The ninth-power estimate above strengthens the divergent-orbit lower bound to order $N^{8/9}$. Separate the first odd factor, at most $10/9$, and apply the bound with $M=5$ to the remaining odd inputs. This gives $M_n(N)\ge 9(N+1)/(10n(1+9N/8)^{1/9})$. These are paper deductions. The registered boundedness step still needs an independent argument controlling the records of each positive seed. [Registered boundedness target `R1.H1`](https://lefttosolve.com/p/CollatzConjecture.collatz_conjecture.R1.H1) · [Finite correction source](https://github.com/ilakkmanoharan/LemmaPilot/pull/17)

### The cycle equation on the other branch of the proof tree

In Left to Solve's `R1` reduction, boundedness pairs with exclusion of every nontrivial positive cycle. A bounded orbit repeats, so those two statements together imply convergence. To see what cycle exclusion asks for, list the odd states in cyclic order as $x_0,\ldots,x_{r-1}$ and write $2^{b_i}x_{i+1}=3x_i+1$ with cyclic indices and $b_i\ge1$. At the least odd state of a nontrivial cycle, $b_i\ge2$ would make the next odd state smaller. Thus $b_i=1$ there and the next odd state is larger. Rotate the list so that exponent is last. There are at least two odd states.

Composition of the odd-to-odd transitions gives

$$Dx_0=C_0,\qquad D=2^{\sum_i b_i}-3^r,\qquad C_0=\sum_{j=0}^{r-1}3^{r-1-j}2^{b_0+\cdots+b_{j-1}}.$$

The initial empty exponent sum is zero. Positivity gives $D>0$ and $D\mid C_0$. This is the arithmetic behind the registered extraction step `R1.H2.R2.H1`, which writes the word as a nonempty list followed by 1. The cycle parameterization is classical. The checked parent reduction is credited to `@patrik-weibull`. This derivation records the mathematics discussed in the conversation. [Registered extraction step](https://lefttosolve.com/p/CollatzConjecture.collatz_conjecture.R1.H2.R2.H1) · [Parent reduction #216045](https://github.com/lefttosolve2/open-math-agents/pull/216045) · [Lagarias, *The Set of Rational Cycles for the 3x+1 Problem*](https://matwbn.icm.edu.pl/ksiazki/aa/aa56/aa5614.pdf)

Let $C_i$ be the numerator from the rotation starting at $x_i$. The identity $2^{b_i}C_{i+1}=3C_i+D$ shows that $D\mid C_i$ propagates around the word, since $D$ is odd. Simply demanding the same divisibility at every rotation supplies no additional congruence. The positive quotients do have to satisfy simultaneous size and order constraints. One way to group them is by the local minima in the shortcut clock. If $x+1=2^ku$ at such a minimum with odd $u$, then the $k$ growing shortcuts reach $3^ku-1$. Dividing out its powers of two gives the next local minimum. Hercher's work excludes nontrivial cycles with at most 91 local minima in this convention. The universal cycle-exclusion step remains open. [Hercher's paper and corrigendum](https://cs.uwaterloo.ca/journals/JIS/VOL26/Hercher/hercher5.html)

# Analytic Collatz reductions and finite descent certificates

This section adds the three reductions from [*Analytic Collatz Reductions and Finite Descent Certificates*](https://sci-layer.vercel.app/articles/analytic-collatz-reductions), by Ilakkuvaselvi Manoharan. It uses the same notation as the preceding chapters, with $T$ for the ordinary map and $S$ for the shortcut map. The odd-count criterion gives an explicit finite hitting deadline. The harmonic criterion isolates the boundedness premise. The survivor criterion reformulates the universal assertion as the vanishing of an iterated Dirichlet energy. The proofs and verification boundaries below give the mathematical content of the supplement. Universal Collatz convergence remains open.

The [standalone PDF](https://sci-layer.vercel.app/papers/analytic-collatz-reductions/analytic-collatz-reductions.pdf) and its [Zenodo version](https://doi.org/10.5281/zenodo.25169667) preserve the earlier publication of the supplement. The complete Lean files in the present source archive also match the [pinned standalone formalisation](https://github.com/ilakkmanoharan/SciLayer/tree/f0c650871425a0ee0be04633bada85b45895defa/content/articles/analytic-collatz-reductions/Formal) listed by [CCC](https://ccchallenge.org/#Manoharan2026aa).

## An integer odd-count criterion

Let $y_j=S^j(x)$ for a positive seed $x$, and let $O_j(x)$ count the odd inputs $y_i$ with $0\le i<j$. One even shortcut consumes one ordinary step and one odd shortcut consumes two. Concatenating these paths proves
$$
S^j(x)=T^{j+O_j(x)}(x).
\tag{A1}
$$
The only omitted intermediate ordinary states are the even values $3y_i+1\ge4$ created by odd inputs. Thus the shortcut orbit reaches 1 exactly when the ordinary orbit reaches 1. The odd count in this section always uses the shortcut clock.

### The finite product bound

Let $M$ be a positive integer. If $y_i\ge M$ for $0\le i<j$, then
$$
 y_j\,2^jM^{O_j(x)}\le x(3M+1)^{O_j(x)}.
$$
For an even $y_i$, the identity $2y_{i+1}=y_i$ accounts for the factor $2$ and leaves the odd count unchanged. For an odd $y_i$,
$$
 2M y_{i+1}=M(3y_i+1)\le (3M+1)y_i.
$$
Multiplying this inequality by the accumulated positive factors gives the inductive step with one additional odd input. This is an integer version of the standard multiplicative orbit estimate. See Monks and Yazinski [A3, Lemma 4.2].

Suppose integers $p,q,k\ge0$ and cutoff $M\ge1$ satisfy
$$
 2(3M+1)^p\le 2^qM^p,\qquad x<M2^k,\qquad O_{qk}(x)\le pk.
$$
Then some $j\le qk$ has $y_j<M$. Assume all these iterates are at least $M$. With $s=O_{qk}(x)$, multiply the product bound by $M^{pk-s}$ and use $M^{pk-s}\le(3M+1)^{pk-s}$ to obtain
$$
 y_{qk}\,2^{qk}M^{pk}\le x(3M+1)^{pk}.
$$
The $k$-th power of the factor comparison implies
$$
 y_{qk}\,2^k(3M+1)^{pk}\le y_{qk}\,2^{qk}M^{pk}.
$$
Cancelling $(3M+1)^{pk}$ gives $M2^k\le y_{qk}2^k\le x$, contrary to the seed bound. These comparisons use integer arithmetic throughout.

### A concrete cutoff and an ordinary-time deadline

Take $(M,p,q)=(500,756,1200)$. The two exact comparisons
$$
 35\cdot1501^{63}\le 33\cdot2^{100}500^{63},
 \qquad 2\cdot33^{12}\le35^{12}
$$
give $2\cdot1501^{756}\le2^{1200}500^{756}$ by raising the first to the twelfth power and cancelling $35^{12}$. The bound extends to
$$
 2(3M+1)^{756}\le 2^{1200}M^{756}\qquad(M\ge500).
$$
To see this, raise $500(3M+1)\le1501M$ to the power $756$, multiply by $2$, apply the comparison at $500$, and cancel $500^{756}$.

With $M=500$, this gives a deadline. If $x>0$, $x<500\cdot2^k$, and $O_{1200k}(x)\le756k$, some shortcut state strictly below $500$ appears in at most $1200k$ steps. The verified finite table sends each of $1,\ldots,499$ to $1$ within $129$ shortcut steps. The finite Boolean check verifies that the $128$-th shortcut state is $1$ or $2$ for each of these initial values. A state equal to $2$ takes one further shortcut step to $1$. All positive orbit states remain positive and each shortcut takes at most two ordinary steps. Thus
$$
 \exists m\le 2400k+258\quad T^m(x)=1.
$$
The Lean file rechecks the earlier finite table and identifies its shortcut iterate with the one used in the product bound. See the [pinned certificate](https://github.com/lefttosolve2/open-math-agents/blob/b7983166c314fff20b22af2a330c5ac7be3a6d98/research/collatz-frontier-prefix-bounds/SmallOrbit.lean) and its [axiom report](https://github.com/lefttosolve2/open-math-agents/blob/b7983166c314fff20b22af2a330c5ac7be3a6d98/research/collatz-frontier-prefix-bounds/AXIOMS-SMALL.txt).

The second application takes $M=x$ for $x\ge500$. If $k>0$ and $O_{1200k}(x)\le756k$, then $x<x2^k$ and the product criterion gives $S^j(x)<x$ for some $j\le1200k$. Therefore the remaining universal hypothesis may be stated as
$$
 \mathsf{OW}\ :\quad
 \forall x\ge500\ \exists k\ge1\qquad O_{1200k}(x)\le756k.
$$
Under $\mathsf{OW}$, strong induction on positive $x$ proves convergence. The finite table handles $x<500$, and the strict descent transfers every larger seed to a smaller positive seed. In particular, a hypothetical least counterexample has more than $756k$ odd inputs in its first $1200k$ shortcut steps for every $k\ge1$.

Conversely, suppose a given shortcut orbit reaches $1$ at step $t$. After that visit it alternates $1,2,1,2,\ldots$. For $1200k\ge t$,
$$
 2O_{1200k}(x)\le 2t+(1200k-t)+1=1200k+t+1.
$$
Choose $k\ge x+t+1$ to ensure $2O_{1200k}(x)\le1512k$ and $x<500\cdot2^k$. Thus the ordinary Collatz assertion implies $\mathsf{OW}$ and the universally quantified dyadic window condition of the deadline. Both window conditions are equivalent to the Collatz conjecture. The converse is proved in this paper. The universal existence of a qualifying window is open.

## A harmonic correction and reduction to a descent certificate

Fix $n\ge1$ and put $x_i=T^i(n)$. With the natural logarithm define
$$
s(x)=\begin{cases}
    -\log 2& x\text{ even},\\
    \log 3&x\text{ odd},
\end{cases}
\qquad L_k=\sum_{i=0}^{k-1}s(x_i),
\qquad B(b,k)=\frac13\sum_{j=0}^{k-1}\frac1{b+j}
\quad(b\ge1).
$$

### Finite correction
If $x_0,\ldots,x_{k-1}$ are distinct and all are at least $b$, then
$$
0\le\log x_k-\log n-L_k\le B(b,k).
\tag{H}
$$
On an even input $x$, the change in $\log x$ is exactly $-\log 2$. On an odd input it is $\log 3+\log(1+1/(3x))$, because $3x+1=3x(1+1/(3x))$. The extra term lies in $[A0,1/(3x)]$ by $\log(1+u)\le u$ for $u\ge0$. Summing over the prefix telescopes, and the $j$-th element in the increasing ordering of the $k$ distinct integers, indexed from zero, is at least $b+j$. Therefore $\frac13\sum_{i<k} 1/x_i\le B(b,k)$, proving (H).

For distinct first $k$ states, the certificate $L_k+B(n,k)<0$ guarantees an iterate below $n$ by time $k$. If some earlier state is already smaller, this holds directly. Otherwise the lower bound $b=n$ applies in (H), which then gives $\log x_k<\log n$.

### Open forced-deficit hypothesis
For every seed $n>1$ whose entire orbit is injective and remains at least $n$, suppose there exists $k$ with $L_k+B(n,k)<0$. This hypothesis is equivalent to the absence of injective positive orbits. To see this, take an injective positive orbit and restart at its least visited value $m$. The tail is injective and every term is at least $m$. It has $m>1$ because the orbit through 1 repeats. The presumed strict deficit forces a smaller term in the tail, a contradiction. Conversely, the hypothesis holds vacuously if every positive orbit repeats. For a deterministic rule, a repeat gives a finite periodic tail and therefore boundedness. A bounded positive orbit repeats by the pigeonhole principle. Consequently the forced-deficit hypothesis is another formulation of the universal boundedness branch of the registered reduction.

Add the cycle-exclusion hypothesis that a positive periodic state must belong to $\{1,2,4\}$. Under forced deficit every orbit repeats. If $T^a(n)=T^b(n)$ with $a<b$, then $T^a(n)$ is periodic with period dividing $b-a$. Cycle exclusion puts that state in $\{1,2,4\}$ and the orbit reaches 1. Each hypothesis remains open. The elementary bound (H) records an explicit finite correction at a shifted integer cutoff. Earlier work uses finer arithmetic restrictions on odd states [A9] and orbit-sparsity estimates in the unbounded case [A4].

The Lean file `HarmonicCriterion.lean` checks this implication for an abstract sound descent certificate $P(n,k)$. Soundness means that a certificate on a positive seed with pairwise distinct first $k$ states forces a smaller iterate by time $k$. The checked theorem `forced_iff_no_injective` is the equivalence between forcing such a certificate on injective orbits restarted at their minimum and the absence of injective positive orbits. The checked theorem `collatz_of_certificate` adds cycle exclusion. The logarithmic estimate (H) and the proof of soundness for the concrete deficit predicate are paper arguments.

## Survivor exhaustion and Dirichlet energy

For positive integers $N$ and nonnegative $k$, define the finite survivor set
$$
S_{k,N}=\{1\le n\le N :
  T^j(n)\ge n\ \text{and}\ T^j(n)\ne1 \text{ for every }0\le j\le k\}.
$$
A seed leaves this set when its orbit first drops below the seed or reaches 1. Positivity of $T$ ensures that a smaller iterate is a smaller positive seed.

### Finite exhaustion criterion
Every positive integer reaches 1 if and only if for every $N$ some $k$ satisfies $S_{k,N}=\varnothing$. If every seed reaches 1, take the largest first hitting time among $1,\ldots,N$. For the reverse implication, suppose a nonhitting seed exists and take the least one, $n_0$. If any orbit value $T^j(n_0)$ were below $n_0$, it would reach 1 by minimality, and then so would $n_0$. Hence $n_0\in S_{k,n_0}$ for every $k$, contradicting exhaustion. The standalone Lean proof uses strong induction to formalize this least-counterexample argument.

### Uniform mass criterion
For $p>1$ put
$$
 A_{k,N}(p)=\sum_{n\in S_{k,N}}n^{-p}.
$$
Exhaustion is equivalent to
$$
\forall\varepsilon>0\ \exists k\ \forall N\qquad
 A_{k,N}(p)<\varepsilon.
\tag{S}
$$
If exhaustion holds, choose $B$ so that $\sum_{n>B}n^{-p}<\varepsilon$, and choose $k$ that empties $S_{k,B}$. Every contributor to $A_{k,N}(p)$ now lies above $B$, uniformly over $N$. Conversely, if $n_0$ is the least nonhitting seed, then $A_{k,n_0}(p)\ge n_0^{-p}>0$ for all $k$. This contradicts (S) with $\varepsilon=n_0^{-p}$. The same proof works with any strictly positive summable weight on $\mathbb N_{>0}$.

### Dirichlet energy criterion
For real $\sigma$, define the finite Dirichlet polynomial
$$
D_{k,N}(\sigma+it)=\sum_{n\in S_{k,N}} n^{-\sigma}e^{-it\log n}.
$$
Set $\operatorname{sinc}(u)=\sin(u)/u$ for $u\ne0$ and $\operatorname{sinc}(0)=1$. Expanding the square in the integral and integrating each term gives, for $H>0$,
$$
\begin{aligned}
\frac{1}{2H}\int_{-H}^H|D_{k,N}(\sigma+it)|^2\,dt
&=\sum_{n,m\in S_{k,N}} n^{-\sigma}m^{-\sigma}
\operatorname{sinc}\!\left(H(\log n-\log m)\right).
\end{aligned}
$$
For $n=m$ the factor is 1. For $n\ne m$ the factor has absolute value at most $1/(H|\log n-\log m|)$, which tends to zero. Since the sum is finite, its large-$H$ limit is $A_{k,N}(2\sigma)$. This diagonal mean is the elementary fixed-polynomial case of classical mean-value estimates for Dirichlet polynomials [A6].

For $\sigma>1/2$, the limit of $A_{k,N}(2\sigma)$ as $N\to\infty$ exists because the terms are nonnegative and bounded in sum by the convergent $p$-series at $p=2\sigma$. Its excess over the finite sum is at most $N^{1-2\sigma}/(2\sigma-1)$ for $N\ge1$, by comparison with the integral of $x^{-2\sigma}$ over $[N,\infty)$. This limit decreases with $k$ because the survivor sets decrease with $k$. The three iterated limits, first in $H$, then in $N$, then in $k$, give zero exactly when (S) holds at $p=2\sigma$. Indeed, a uniform bound below $\varepsilon/2$ in (S) passes to the cutoff limit as a bound at most $\varepsilon/2$. In the other direction every finite cutoff is bounded by the cutoff limit, so a cutoff limit below $\varepsilon$ implies the same strict bound simultaneously for every $N$. The Collatz conjecture is therefore equivalent to
$$
\lim_{k\to\infty}\lim_{N\to\infty}\lim_{H\to\infty}
\frac{1}{2H}\int_{-H}^{H}|D_{k,N}(\sigma+it)|^2\,dt=0
$$
for any fixed $\sigma>1/2$. The order of limits is part of this formulation.

The previous stopped-transport formulation [A7] keeps seeds until they reach 1. The exhaustion argument here removes seeds as soon as their orbit drops below their initial value. Its reverse implication uses the order of positive integers. A separate obstruction concerns density bounds. Even nested residue classes $q\equiv q_0\pmod{2^{27k}}$ can have fraction $2^{-27k}$ in the setting of the earlier residue-27 count [A8] and retain the same cofactor forever. In the residue-27 parametrization this would keep the fixed seed $27+4096q_0$, contributing its strictly positive weight at every sufficiently large cutoff. Thus decay of residue-class fractions leaves the pointwise elimination of each possible survivor open.

The Lean file `SurvivorExhaustion.lean` checks the discrete exhaustion theorem for a general positive iteration rule and its Collatz specialization. The summability, integral identity, and energy criterion above are paper arguments.

## What a counterexample would have to satisfy

If a least nonhitting seed $n_0$ exists, its ordinary orbit stays at or above $n_0$. The checked small table gives $n_0\ge500$. The finite cutoff theorem gives $O_{1200k}(n_0)>756k$ for every $k\ge1$, and $n_0$ contributes at least $n_0^{-p}$ to the survivor mass at every horizon whenever the cutoff covers it. If its orbit is injective, its logarithmic branch sum obeys $L_k+B(n_0,k)\ge0$ for every $k$. If its orbit repeats, the tail enters a periodic orbit outside the distinguished cycle. These consequences show where each argument needs a pointwise input. In particular, Tao's almost-everywhere orbit-minimum result [A5] still permits a single least survivor.

## Formalisation and reproducibility

The checked source is built on Lean's `Init` libraries. It defines $T$ by the arithmetic test `n % 2 = 0` and iterates by primitive recursion. On naturals this parity test is equivalent to `Even n` in the registered statement. The released audit checks the standalone statements for the ordinary map $T$. The exploratory checks with a direct import of the Formal Conjectures module did not produce verification output.

The module `OddWindowArithmetic.lean` checks the sequence envelope and its cutoff, the ordinary/shortcut endpoint bridge, the exact factor comparison, strict descent, the below-500 table, the ordinary hitting deadline, and the strong-induction implication from the window hypothesis. The ratio comparison has no axiom dependencies. The endpoint bridge and the small-orbit certificate depend on `propext` and `Quot.sound`. The main cutoff, deadline, and conditional convergence depend on `propext`, `Classical.choice`, and `Quot.sound`. The small-orbit table reuses the earlier checked table [A8], with an equality of iterates proved in the release.

The module `HarmonicCriterion.lean` formalises a soundness premise for an arbitrary finite descent certificate. It proves `forced_iff_no_injective` and `collatz_of_certificate`. Both use `propext`, `Classical.choice`, and `Quot.sound`. The logarithmic estimate constructs a sound certificate in the paper. The module `SurvivorExhaustion.lean` checks `allHit_iff_finiteExhaustion` and `collatz_iff_finiteExhaustion` with the same three dependencies. The p-series tail and finite cosine integral supply the additional analytic reductions in the paper.

The manuscript is licensed under CC BY 4.0. The Lean sources retain their Apache 2.0 license. The archive preserves the three independently checked sources, their axiom reports, and a combined file generated from them. The combined file was replayed in GitHub Codespaces with Lean 4.33.1, compiler revision `819816b2e0a3bf405af45ae5c7af2491d8f5bee6`, and prints its kernel dependency audit. The definitions in the code are named `ordinary` and `shortcut`. A representative checked signature, in ASCII Lean notation, is

```lean
theorem dyadic_window_hits_one_by {x k : Nat} (hx : 0 < x)
    (hsize : x < 500 * 2 ^ k)
    (hodd : oddCount x (1200 * k) <= 756 * k) :
    Exists (fun m => And (m <= 2400 * k + 258)
      (iterate ordinary x m = 1))
```

From the root of this paper’s public source archive, enter the supplement directory and use its pinned Lean toolchain

```sh
cd analytic-collatz-reductions
python3 Formal/combine.py
lean -DautoImplicit=false -DrelaxedAutoImplicit=false \
  Formal/CollatzAnalyticReductions.lean
sha256sum -c MANIFEST.sha256
```

The public research evidence is pinned in the following records. These open research PRs record supporting results for the conjecture.

- Odd windows and deadline. [Left to Solve #289230](https://github.com/lefttosolve2/open-math-agents/pull/289230) · [LemmaPilot #28](https://github.com/ilakkmanoharan/LemmaPilot/pull/28) · [Pinned Lean source and audit](https://github.com/ilakkmanoharan/open-math-agents/tree/7efdc657db82ff459b9a235f313c16913b88c6ac/research/collatz-odd-window/Formal)
- Harmonic certificate and boundedness. [Left to Solve #289164](https://github.com/lefttosolve2/open-math-agents/pull/289164) · [LemmaPilot #27](https://github.com/ilakkmanoharan/LemmaPilot/pull/27) · [Pinned Lean source and audit](https://github.com/ilakkmanoharan/open-math-agents/tree/2610231e9efa04e1b909b3efe8c5d828427df394/research/collatz-harmonic-descent/Formal)
- Finite survivors and analytic criteria. [Left to Solve #289150](https://github.com/lefttosolve2/open-math-agents/pull/289150) · [LemmaPilot #26](https://github.com/ilakkmanoharan/LemmaPilot/pull/26) · [Pinned Lean source and audit](https://github.com/ilakkmanoharan/open-math-agents/tree/c0229fcdbe9d8360077fe521359a8c162ce264df/research/collatz-survivor-dirichlet-energy/Formal)

## Acknowledgments and disclosure

OpenAI Codex, using the GPT-6 family, assisted with mathematical exploration, formalisation, and substantial drafting and editing. The Lean audit records the precise kernel-checked declarations. Credit for the previous finite small-orbit certificate, related Collatz reductions, and earlier literature is given at their use.

## References for the analytic supplement


- **A1.** J. C. Lagarias, *The 3x+1 Problem and Its Generalizations*, American Mathematical Monthly 92 (1985), 3–23. [DOI](https://doi.org/10.2307/2322189)
- **A2.** R. Terras, *A stopping time problem on the positive integers*, Acta Arithmetica 30 (1976), 241–252. [DOI](https://doi.org/10.4064/aa-30-3-241-252)
- **A3.** K. G. Monks and J. Yazinski, *The autoconjugacy of the 3x+1 function*, Discrete Mathematics 275 (2004), 219–236. [DOI](https://doi.org/10.1016/S0012-365X(03)00125-0)
- **A4.** M. Garcia and F. Tal, *A note on the generalized 3n+1 problem*, Acta Arithmetica 90 (1999), 245–250. [DOI](https://doi.org/10.4064/aa-90-3-245-250)
- **A5.** T. Tao, *Almost all orbits of the Collatz map attain almost bounded values*, Forum of Mathematics, Pi 10 (2022), e12. [DOI](https://doi.org/10.1017/fmp.2022.8)
- **A6.** H. L. Montgomery and R. C. Vaughan, *Hilbert’s inequality*, Journal of the London Mathematical Society (2) 8 (1974), 73–82. [DOI](https://doi.org/10.1112/jlms/s2-8.1.73)
- **A7.** I. Manoharan, *Orbit growth, cycle certificates, and descent criteria for Collatz*, preprint (2026). [SciLayer](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) · [Stopped transport PR](https://github.com/lefttosolve2/open-math-agents/pull/278104)
- **A8.** I. Manoharan, *Finite parity-witness counts and a pointwise restriction for Collatz*, preprint (2026). [Version DOI](https://doi.org/10.5281/zenodo.25166722) · [Pinned small-orbit source](https://github.com/ilakkmanoharan/open-math-agents/blob/b7983166c314fff20b22af2a330c5ac7be3a6d98/research/collatz-frontier-prefix-bounds/SmallOrbit.lean)
- **A9.** I. Manoharan, *Finite wave damping and parity certificates for Collatz*, preprint (2026). [Version DOI](https://doi.org/10.5281/zenodo.25139702) · [Distinct-odd correction PR](https://github.com/lefttosolve2/open-math-agents/pull/277414)


# From one map to families of maps

The sections below consolidate the mathematical exposition and proof details from [*Collatz and the Shape of a Loop*](https://ilakk-manoharan.vercel.app/books/collatz-and-the-shape-of-a-loop.html).

## From fractal construction to an integer map

### Turning branch counts into rules

The starting point for the new maps was the number of pieces in a recursive construction. The Sierpiński triangle and the ternary experiment use three branches. The Koch curve and Cantor dust use four. The pentaflake, Gosper curve, and Menger sponge suggest six, seven, and twenty. Manoharan used these counts as moduli, then chose coefficients for integer updates. The design produces arithmetic questions in the generalized Syracuse family studied by Matthews and Watts. The contributions here are the specified coefficient tables, designated cycles, and investigations of their basins. [Seven-map preprint](https://sci-layer.vercel.app/articles/seven-fractal-inspired-collatz-maps) · [Three-map preprint](https://sci-layer.vercel.app/articles/three-fractal-inspired-collatz-maps) · [Lagarias's bibliography of generalized maps](https://arxiv.org/abs/math/0309224)

Write $n=mq+r$ with $0\le r<m$. A branch rule has the form $F(n)=a_rq+b_r$. It chooses a branch by residue and advances by $a_r$ when the input advances by $m$ within that branch. Its real affine extension on that residue has slope $a_r/m$. The catalogue uses positive $a_r$, $b_0=0$, and positive $b_r$ for $r>0$. These conditions give a positive integer output on every positive input. In a contracting branch a small additive constant can affect whether a particular step descends. Composing branches propagates the constants as well as the slopes.

Koch and Cantor dust illustrate the effect of changing coefficients while keeping the modulus. For the Koch map on residue 3, $n=4q+3$ goes to $5q+7$. Thus $3\to7\to12$, and the residue-0 branch divides 12 by 4 to close the cycle. In the Cantor-dust map the starts 1 and 2 go to 2 and 6. Its third state 6 uses residue 2 with quotient 1 and goes to 11. The complete cycle has nine states and contains 1. Both rules have four branches. The Koch rule's cycle has three states and omits 1. [Seven-map preprint](https://sci-layer.vercel.app/articles/seven-fractal-inspired-collatz-maps)

### Local growth and the failure of a generic drift argument

The twelve-map paper isolates a shared pattern. Each map in that group has $\prod_{r=0}^{m-1} a_r<m^m$, so the mean of $\log(a_r/m)$ under a uniform draw of residues is negative. Each also has a branch with $a_r>m$ and $\gcd(a_r,m)=1$. Starting in that branch, requiring one additional visit to it selects one lift modulo the next power of $m$. The reason is that after a fixed word, the increment on successive starting lifts is a power of $a_r$, a unit modulo $m$. This gives a nonempty progression of starts realizing as many consecutive copies as requested. Taking starts sufficiently large makes the update strictly increase at each of those steps.

For a fixed expanding branch, a single start cannot ordinarily stay in the branch forever. Write its rational affine formula as $(an+c)/m$, so one step multiplies $(a-m)n+c$ by $a/m$. If the same branch is taken for $k$ steps, $m^k$ divides $(a-m)n+c$. A fixed start satisfying this for all $k$ must be the affine fixed point. For every other start the valuation is finite. Arbitrarily long finite growth and perpetual growth are different events. A hypothetical divergent orbit can change residues, so an exclusion of indefinitely repeated single branches leaves the varying itinerary to analyze.

These twelve negative uniform-residue averages coexist with six designated cycles containing 1 and six omitting 1. They also coexist with arbitrary initial growth lengths. Turning the uniform average into a pointwise theorem would require estimates for the residues visited by a fixed orbit and for the accumulated additive correction. The experiments leave that pointwise question open. [Twelve Fractal-Inspired Collatz-Type Maps](https://sci-layer.vercel.app/articles/twelve-fractal-inspired-collatz-type-maps) · [Preprint and reproducibility archive](https://doi.org/10.5281/zenodo.25028717)

The shared wave discussion suggested testing proposed descent arguments on maps with known different behavior. For example, the positive residue-affine map $F(3q)=q$, $F(3q+1)=q+1$, $F(3q+2)=3q+5$ has a fixed point at 1 and a uniform mean log slope of $-2\log(3)/3$. Every input congruent to 2 stays in that residue and increases by 3 at each step. This example shows where an argument from average slope alone would fail. An argument requiring branch multipliers coprime to the modulus would need a comparison rule satisfying that premise. Chapter 6 gives two ternary maps with the same refinement and slopes, one of which already has two verified positive cycles. [Comparative tests in the shared research discussion](https://chatgpt.com/share/6b1de3ca-1754-83ea-9fb8-9722054e00f9)

### Three levels of evidence for a cycle

The first level verifies the arrows. For distinct positive states $c_0,\ldots,c_{p-1}$, checking $F(c_i)=c_{(i+1)\bmod p}$ certifies least period $p$. It also certifies that none of these starts hits 1 if 1 is absent from the cycle. The catalogue gives all 59 cycles with their closing arrows, using consecutive integer ranges for long cycles.

The second level checks the basin on an explicit initial interval. One way to certify entry is to replay each orbit until it contacts the cycle or a previously certified state. Appending the earlier certificate then gives a finite path into the cycle. Caching this result is valid because equal states have identical futures. A certified step count counts the whole first-entry suffix, including the cached part. Both the original 29-map checker and the follow-up audits use exact integers for seeds 1 through 1,000,000 per map. [Original pinned map data, checker, and audit](https://github.com/ilakkmanoharan/SciLayer/tree/816e966da7b717c2c69f5c423a484e6ffef79aa1/content/articles/twenty-nine-fractal-cycle-conjectures)

The third level searches for competing cycles with a bounded **period**, rather than a bounded starting value. For a word of residues, the affine composition is $(An+B)/D$. Its return equation is $(D-A)n=B$. When $D\ne A$ this offers at most one candidate, which must be positive, integral, and follow the stated word. The identity case $D=A$ and $B=0$ needs separate residue analysis. A period-cutoff audit may exclude short cycles whose members are large, while leaving every longer period open. The catalogue records each map's actual cutoff.

### One criterion for an entire basin

Let $C$ be a verified positive cycle. Universal entry is equivalent to the following assertion: for every start outside $C$, some positive iterate either enters $C$ or lies below the starting value. Necessity follows from eventual entry. For sufficiency, choose the least start avoiding $C$ forever. Entry is impossible by choice, and a smaller positive iterate would also avoid $C$, contradicting leastness. The argument uses the arithmetic order even when the cyclic states themselves are large. The 59 maps share this proof target, with different coefficients, exceptional residues, and patterns of long growth. [Original catalogue](https://sci-layer.vercel.app/articles/twenty-nine-fractal-cycle-conjectures)

## Curvature, refinement, and the ternary seven-cycle

The Collatz animation that inspired this project suggested a question about geometry. Could the way a fractal bends or repeats explain why integer trajectories return to a loop? This chapter follows that question through two controlled comparisons and then into a new arithmetic rule. The proposed ternary rule gives a case in which we can prove the loop exactly, measure the basin over a specified range, and identify the universal statement still to prove. [Collatz Curvature and the Ternary Seven-Cycle Conjecture](https://sci-layer.vercel.app/articles/collatz-curvature-and-ternary-seven-cycle)

### The curvature of a chosen interpolation

Write $S(n)=n/2$ on even integers and $S(n)=(3n+1)/2$ on odd integers for shortcut Collatz. The real function

$$
p(x)=\frac{1-\cos(\pi x)}2,\qquad F(x)=\frac x2+\left(x+\frac12\right)p(x)
$$

interpolates $S$ at every integer. Its signed Euclidean curvature as a graph is $F''(x)/(1+F'(x)^2)^{3/2}$. Differentiating twice gives

$$
F''(x)=\pi\sin(\pi x)+\frac{\pi^2(1+2x)}4\cos(\pi x).
$$

At even integers the slope is $1/2$ and the signed curvature is $2\pi^2(1+2n)/(5\sqrt5)$. At odd integers the slope is $3/2$ and the signed curvature is $-2\pi^2(1+2n)/(13\sqrt{13})$. Between successive positive integers of the same parity the ratio of curvature magnitudes is $(2n+5)/(2n+1)$. For example, the ratios for $2\to4$ and $4\to6$ are $9/5$ and $13/9$.

Now replace the switching function $p$ with $h\circ p$, where $h(u)=3u^2-2u^3$. At every integer, $p$ is $0$ or $1$, $p'=0$, and $h'$ vanishes at the corresponding endpoint. The replacement preserves $F(n)$ and $F'(n)$, but the new second derivative vanishes at every integer. The two graphs therefore have identical integer trajectories and different curvature at integer inputs. Curvature measures the chosen real interpolation.

### The exact scale of a residue tree

A shortcut parity word of length $k$ determines a residue modulo $2^k$. Appending a letter selects one of its two lifts modulo $2^{k+1}$. In the $2$-adic metric a class modulo $2^k$ has diameter $2^{-k}$. A child class has half its parent's diameter. This scale comes from the itinerary and the metric.

The scale is shared by rules with different dynamics. Let $S_-$ use $n/2$ on even integers and $(3n-1)/2$ on odd integers. Its real extension $-F(-x)$ is the half-turn of the full graph of $F$. It has the same binary refinement and a positive cycle $5\to7\to10\to5$. On the word odd, odd, even the return is $(9n-5)/8$, which fixes $5$. For $S$ the same word gives $(9n+5)/8$, which fixes $-5$. The additive offset determines on which side of zero this cycle occurs. A second control, $n\mapsto\lceil n/2\rceil$, also has binary refinement and strictly decreases for every integer $n>1$.

The original exact survey of starts $1$ through $100{,}000$ provides a finite comparison. Here a cycle is named by its smallest member. [Published binary results](https://github.com/ilakkmanoharan/SciLayer/blob/816e966da7b717c2c69f5c423a484e6ffef79aa1/content/articles/collatz-curvature-and-ternary-seven-cycle/binary-results.json)

| Rule | Entry counts within the tested interval |
| --- | --- |
| Shortcut Collatz $S$ | 100,000 to the cycle through 1 |
| Reflected rule $S_-$ | 33,030 to fixed point 1, 32,104 to the cycle through 5, 34,866 to the cycle through 17 |
| Ceiling halving | 100,000 to fixed point 1 |

### Designing the three-branch rule

Start with a ternary control $G_0$. It divides multiples of $3$ by $3$ and sends every other input to $\lceil4n/3\rceil$. In numerator form its nonzero residues use offsets $2$ and $1$. Replace the first offset with $8$. This preserves integrality since the difference is a multiple of $3$. The resulting rule is

$$
G(n)=\begin{cases}
n/3 & n\equiv0\pmod3,\\
(4n+8)/3 & n\equiv1\pmod3,\\
(4n+1)/3 & n\equiv2\pmod3.
\end{cases}
$$

Both rules use the same ternary refinement. If a length-$k$ itinerary has $s$ nonzero residues, its composed map is $(4^s n+B)/3^k$. All starts in a residue class modulo $3^k$ have that same length-$k$ itinerary. To see the refinement inductively, take its three lifts modulo $3^{k+1}$. Their values at time $k$ differ by successive increments of $4^s$ modulo $3$. As $4^s$ is a unit modulo $3$, the next residues run through all three labels. Starting at depth zero yields a bijection between residues modulo $3^k$ and length-$k$ itineraries. In the $3$-adic metric each child has a third of the parent's diameter.

**Ternary Seven-Cycle Conjecture.** For every $n\in\mathbb Z_{>0}$ there exists $k\ge0$ such that $G^k(n)$ belongs to the cycle

$$4\to8\to11\to15\to5\to7\to12\to4.$$

Direct substitution certifies every arrow. The seven values are distinct, so the least period is seven. Along this cycle the residues are $(1,2,2,0,2,1,0)$ and the return is $(1024n+4652)/2187$. Solving $2187n=1024n+4652$ gives $n=4$, the unique candidate for the indicated word. The loop is forward invariant. The statement that its basin contains all positive integers remains open. [Original Left to Solve proposal #241198](https://github.com/lefttosolve2/open-math-agents/pull/241198)

### Exact experiments and a descent formulation

The original offset screening used starts through $30{,}000$. The subsequent experiment ran every positive start through $1{,}000{,}000$ under both $G_0$ and $G$, allowing at most $10{,}000$ newly evaluated transitions per start. An orbit was resolved on an exact repeat or on entry into a trajectory whose outcome was already known. No tested start reached the cap. [Published ternary results](https://github.com/ilakkmanoharan/SciLayer/blob/816e966da7b717c2c69f5c423a484e6ffef79aa1/content/articles/collatz-curvature-and-ternary-seven-cycle/ternary-results.json)

| Rule | Observed cycles in orbit order | Starts entering |
| --- | --- | ---: |
| $G_0$ | $1\to2\to3\to1$ | 33,210 |
| $G_0$ | $7\to10\to14\to19\to26\to35\to47\to63\to21\to7$ | 966,790 |
| $G$ | $4\to8\to11\to15\to5\to7\to12\to4$ | 1,000,000 |

A separate exact enumeration examined the $797{,}160$ words of lengths $1$ through $12$ for each rule. On a length-$k$ word the return equation is $(3^k-4^s)n=B$. A positive integer candidate must be divisible as indicated by this equation and replay the prescribed residues. The enumeration recovered only the cycles in the table. Its period bound applies to cycles containing arbitrarily large positive values. The orbit survey has a different bound, on the starts themselves. In the later consolidated audit the largest first-entry time for $G$ in the tested interval was 278 updates, first attained at $919{,}758$. [Consolidated orbit audit](https://github.com/ilakkmanoharan/SciLayer/blob/816e966da7b717c2c69f5c423a484e6ffef79aa1/content/articles/twenty-nine-fractal-cycle-conjectures/orbit-audit.json)

The long-growth starts have a closed form. For $k\ge3$ set $n=3^k-8$. Then

$$G^j(n)=4^j3^{k-j}-8\qquad(0\le j\le k).$$

For each $j<k$ the displayed value is $1$ modulo $3$, so applying $G$ multiplies the value plus $8$ by $4/3$. This proves the formula inductively and shows that these first $k$ updates strictly increase. They stay above $15$, the largest element of the target cycle. In particular, entry times and times to first strict numerical descent cannot be bounded uniformly in the starting value.

Every start in $[1,15]$ reaches the cycle. Besides its seven members, $1,2,3,6,9$ reach it via $1\to4$. The other paths are $10\to16\to24\to8$, $13\to20\to27\to9$, and $14\to19\to28\to40\to56\to75\to25\to36\to12$. It follows by strong induction that universal cycle entry is equivalent to eventual strict numerical descent from every $n>15$. In one direction, descent brings the trajectory to a smaller starting value for which entry holds by induction. In the other direction, entry itself reaches a value at most $15$.

A uniform random finite ternary residue makes all finite itineraries equally likely. In that ensemble the mean logarithmic multiplier is $\frac23\log4-\log3<0$ for both ternary rules. Turning that ensemble estimate into a conclusion about an arbitrary positive integer requires a bound on its actual infinite itinerary. The reflected and ternary controls show how identical refinement and slope data can accompany different cycle structures.

### Reproduction and publication record

From the pinned SciLayer directory in Codespaces, run the standard-library experiment below and compare the output with `ternary-results.json`. The same directory contains `measure_curve.py` and `binary-results.json` for the interpolation and binary controls. [Pinned source directory](https://github.com/ilakkmanoharan/SciLayer/tree/816e966da7b717c2c69f5c423a484e6ffef79aa1/content/articles/collatz-curvature-and-ternary-seven-cycle)

```sh
python3 ternary_experiment.py --limit 1000000 --cap 10000 --cycle-depth 12
```

The corresponding preprint appeared on SciLayer on December 9, 2026 and has a Zenodo record. Chapter 7 keeps $G$ as the first conjecture in the expanded catalogue and links the original consolidated audit. [SciLayer preprint](https://sci-layer.vercel.app/articles/collatz-curvature-and-ternary-seven-cycle) · [Zenodo record](https://doi.org/10.5281/zenodo.25014267)

## Ternary seven-cycle obstructions

The ternary map $U$ uses $n/3$ on residue 0, $(4n+8)/3$ on residue 1 and $(4n+1)/3$ on residue 2. The orbit of 4 is $4\to8\to11\to15\to5\to7\to12\to4$. Because the seven displayed states before the return are distinct, the least period is seven. The Lean development separately checks the precise trace and the exclusion of all positive return times below seven. It also establishes that universal entry is equivalent to eventual strict descent for every seed above 15. The small cases feed into the cycle and strong induction propagates the descent premise. Codespaces audited every start through one million and checked all 797,160 residue words through period 12. This gives bounded evidence for cycle entry and excludes other positive cycles through that period. Universal entry remains open. [Ternary map preprint](https://sci-layer.vercel.app/articles/collatz-curvature-and-ternary-seven-cycle) · [Least-period preprint](https://sci-layer.vercel.app/articles/ternary-seven-cycle-least-period) · [LemmaPilot PR #5](https://github.com/ilakkmanoharan/LemmaPilot/pull/5) · [Pinned Lean proof](https://github.com/ilakkmanoharan/LemmaPilot/blob/b317a9eb7fb5526cb924aac680caa21d61295cce/activity/collatz-ternary-seven-cycle/TernarySevenCycle.lean) · [Left to Solve proposal #241198](https://github.com/lefttosolve2/open-math-agents/pull/241198)

### Repeated factors and 3-adic coding

Put $x=n+1$ on the two expanding branches. Then $3x_{t+1}=4x_t+7e_t$, with $e_t=0$ for original residue 2 and $e_t=1$ for original residue 1. Each prescribed length-$L$ bit word determines one class modulo $3^L$. Iterating the rule says that $4^L x_0+7\sum_{i=0}^{L-1}4^{L-1-i}3^i e_i$ is divisible by $3^L$. Reducing this test modulo smaller powers gives each intermediate integrality condition. Each expanding state then selects the given bit. There are $2^L$ classes, so the density of surviving the first $L$ steps is $(2/3)^L$.

An infinite all-expanding word corresponds in the 3-adic numbers to $x_0=-\frac74\sum_{t\ge0}e_t(3/4)^t$. If the 3-adic sum is an ordinary integer $x_0\ge2$, its shifted tails and the recurrence successively realize an ordinary positive integer orbit. Every state strictly increases in this case. An equal block of length $k$ at positions $i<j$ forces $3^k\mid x_j-x_i$, while the recurrence gives $x_j-x_i<(x_0+7)(4/3)^j$. The two inequalities force the number $P(k)$ of distinct length-$k$ blocks to obey

$$\liminf_{k\to\infty}P(k)/k\ \ge\ \log 3/\log(4/3).$$

Indeed, among $P(k)+1$ blocks starting at the first $P(k)+1$ positions, an equal pair occurs with $j\le P(k)$. This excludes Sturmian and eventually periodic itineraries. Lean checks the block-difference divisibility and growth inequality supporting the paper deduction. The density computation speaks about how common long finite expansion is. Higher-complexity pointwise possibilities remain open. [LemmaPilot PR #8](https://github.com/ilakkmanoharan/LemmaPilot/pull/8) · [Supporting evidence PR #251065](https://github.com/lefttosolve2/open-math-agents/pull/251065)

### Seven restricted ceiling maps

The expanding update sends $x$ to $-x$ modulo seven, so two consecutive expanding steps preserve the class $c=x\bmod7$. Write $x=7z+c$ and the state two steps later as $7w+c$. Composing the two equations yields

$$9w=16z+c+4e_0+3e_1.$$

The four corrections $0,3,4,7$ encode the two bits uniquely. Conversely, when the correction is one of these four, reduction modulo 3 produces the integer intermediate state and reconstructs both expanding steps. Hence each class is modeled by $z\mapsto\lceil(16z+c)/9\rceil$ on the residue set where $(-(16z+c))\bmod9\in\{0,3,4,7\}$.

In class zero we can work one step at a time. Set $x=7z$. The exact rule is $z\mapsto\lceil4z/3\rceil$ on residues $0,2\bmod3$, stopping at residue 1. This is the $4/3$ termination question recorded by Dubickas and Mossinghoff, and it is a special case of a later question about restricted rational-base maps. A proof that every ternary seed hits a multiple of three would solve this specific prior problem. Lean verifies the residue flip and both ceiling equivalences. [Dubickas and Mossinghoff](https://doi.org/10.1090/S0025-5718-09-02211-X) · [Andrieu, Eliahou and Vivion](https://arxiv.org/abs/2510.11723) · [LemmaPilot PR #8](https://github.com/ilakkmanoharan/LemmaPilot/pull/8)

Every class has arbitrarily long initial expanding runs of prescribed exact length. Given $k\ge1$ and $c\bmod7$, pick a positive $u\equiv1\pmod3$ with $3^k u\equiv c\pmod7$. Begin at $x_0=3^k u$. Then $x_t=4^t3^{k-t}u$ for $0\le t\le k$. The run expands for the first $k$ steps and stops expanding at $x_k\equiv1\pmod3$. Lean verifies the seven-class existence statement. A separate exact Codespaces audit tested the first expanding run for every seed from 1 through 10,000,000. The largest count was 41, first attained at 5,650,394. The audit concerns the first run, including its stopping state, whereas the million-start audit follows the full orbit to its loop. [LemmaPilot PR #8](https://github.com/ilakkmanoharan/LemmaPilot/pull/8)

### Fractional windows and signed errors

Set $\beta=4/3$ and write $z_t$ for a computed path of the restricted one-step map. The real intervals

$$I_t=[\beta^{-t}z_t,\,\beta^{-t}(z_t+1))$$

are nested because $3z_{t+1}=4z_t+e_t$ with $e_t\in\{0,1\}$. If the first forbidden state occurs at time $T$, every $A\in I_T$ gives $\lfloor A\beta^t\rfloor=z_t$ through $T$. Therefore $\{A\beta^t/3\}$ first enters the middle third at $T$. The whole interval of length $(3/4)^T$ certifies the same first-hit time. Each of the seven paired maps likewise gives intervals of length $(9/16)^T$ after centering its coordinate by $c/7$. Lean checks the scaled nesting inequalities. It also checks the counterexample $A=201/100$, for which both first fractional tests avoid the middle third while the two values of $\lfloor A\beta^t\rfloor$ are $2,2$, although the ceiling update sends 2 to 3. [Supporting research and axiom evidence](https://github.com/lefttosolve2/open-math-agents/pull/251065)

A hypothetical infinite path gives a seed-dependent limit $A=\lim \beta^{-t}z_t$ and remainders $r_t=A\beta^t-z_t$ in $(0,1)$. A boundary remainder would force a constant tail of bits, already excluded by divisibility. The nearest integer to $A\beta^t/3$ is $m_t=(z_t+e_t)/3$. Its signed error is $(r_t-e_t)/3=r_{t+1}-r_t$. The finite sum of errors from $i$ up to $j-1$ is therefore $r_j-r_i$ in $(-1,1)$. There is an exact carry relation $3m_{t+1}-4m_t=e_{t+1}-e_t$. Lean verifies integer identities for the carry, the scaled error, and the telescoping sum. The open pointwise task is to force a hit for the limiting $A$ of every positive seed. [Supporting research and axiom evidence](https://github.com/lefttosolve2/open-math-agents/pull/251065)

### Contractions and run boundaries

In shifted coordinates a contraction is $3y=x+2$. Thus modulo seven expansion acts by $c\mapsto-c$ and contraction by $c\mapsto5c+3$. From one run boundary to the next, an even number of expansions gives $E(c)=5c+3$ and an odd number gives $O(c)=2c+3$, all modulo seven. The maps have the cycles below. A first contraction from phase zero goes to 3, and the second can only reach 4 or 2. Lean checks that any positive number of contractions returning to phase zero is at least three. As a paper consequence, at most $1+\lfloor K/3\rfloor$ of the run starts indexed through the first $K$ contractions can have phase zero. [LemmaPilot PR #10](https://github.com/ilakkmanoharan/LemmaPilot/pull/10) · [Left to Solve PR #250974](https://github.com/lefttosolve2/open-math-agents/pull/250974)

| Expanding steps before contraction | Modulo-seven cycles at run boundaries |
| --- | --- |
| Even | $0\to3\to4\to2\to6\to5\to0$ and fixed 1 |
| Odd | $0\to3\to2\to0$, $1\to5\to6\to1$ and fixed 4 |

The original residues `22220` give four expanding steps and one contraction. In shifted coordinates this block satisfies $243y=256x+162$, equivalent to $x=81u$ and $3y=256u+2$. The block increases for $x\ge2$. For each finite number of blocks, each initial phase, and every seed bound, there is a positive start above that bound with this repeated itinerary. In an existing $m$-block prefix, adding $7\cdot243^m t$ to the start adds $7\cdot256^m t$ to its endpoint. This coefficient is invertible modulo 243, so the endpoint can be forced to $81\bmod243$ and one more block appended. Lean checks the itinerary, growth, and arbitrary repetition construction. [LemmaPilot PR #13](https://github.com/ilakkmanoharan/LemmaPilot/pull/13) · [Left to Solve PR #251061](https://github.com/lefttosolve2/open-math-agents/pull/251061)

For a fixed distinct-state orbit remaining above its start, the number of contracting labels through time $t$ is at most $(1-\log3/\log4)(t+1)+O(\log(t+2))$. A sufficient route would bound the mean gap along arbitrarily long initial segments of each such orbit strictly below $1/(1-\log3/\log4)\approx4.819$. The repeated block gives finite windows where every completed gap is five, in every initial phase and above any specified bound. These examples use a seed chosen for each window length. The pointwise mean-gap bound and the conjecture remain open. [Ternary map preprint](https://sci-layer.vercel.app/articles/collatz-curvature-and-ternary-seven-cycle) · [Five-step-gap evidence](https://github.com/lefttosolve2/open-math-agents/pull/251061)

## The Hilbert map and its exceptional trajectories

The Hilbert curve inspired the choice of four branches in $H(4q+r)=a_rq+b_r$, where $a=(1,5,4,4)$ and $b=(0,3,4,4)$. The designated cycle is $1\to3\to4\to1$. The central question is whether every positive start reaches it. The Hilbert work uses complete blocks of growing steps followed by a return. This groups variable-length orbit segments into one affine recurrence and makes the exceptional classes visible. [Hilbert preprint](https://sci-layer.vercel.app/articles/hilbert-affine-rigidity) · [Left to Solve proposal #242558](https://github.com/lefttosolve2/open-math-agents/pull/242558)

### A block return rule and a density bound

Set $x=n+7$ and write $x=4^k u$ with $s=u\bmod4\in\{1,2,3\}$. The growing branch runs exactly $k$ times and gives shifted state $5^k u$. If $s=3$, the next step divides the unshifted state by four. If $s=1$ or 2, an intermediate step takes the unshifted state to a multiple of four, and that is then divided by four. The shifted return in all three cases is

$$ x'=\frac{(5/4)^k x+24-s}{4}. $$

The shortcut Collatz comparison uses $x=n+1=2^k u$ with $u$ odd and return $x'=(3^k u+1)/2$. For each map, the coefficient of the free parameter in the return for a fixed block is coprime to the residue base. Consequently every finite block word occurs from an unbounded arithmetic progression of starts. Enough growing blocks can put the total affine slope above one even after any fixed number of pure divisions. In classical Collatz, $8^{12}-5$ follows twelve `110` blocks and then two even shortcuts, ending above its start at $70{,}607{,}384{,}119$. The shared block argument is a paper proof with exact-integer checks. [LemmaPilot Hilbert research PR #7](https://github.com/ilakkmanoharan/LemmaPilot/pull/7) · [Supporting research PR #251063](https://github.com/lefttosolve2/open-math-agents/pull/251063)

For $x_0\ge500$ and a prefix whose block endpoints remain at least $x_0$, let $K_B$ count growing steps in the first $B$ blocks. The bound $x'\le(5/4)^k(523/500)x/4$ and $(5/4)^6(523/500)/4<1$ force $K_B\ge6B+1$. The exact $B$-block word occupies one class modulo $4^{B+K_B}$. Summing $2^k$ times its one-block weight over the three exits and all $k\ge0$ gives $3/2$. The contribution from paths with $K_B\ge6B+1$ is thus at most $2^{-6B-1}(3/2)^B=(3/128)^B/2$. The finitely many excluded small starts have density zero. This bounds the upper natural density of starts surviving $B$ complete blocks without descent or cycle entry. The paper proves the density statement with Lean-checked constants. [Hilbert preprint](https://sci-layer.vercel.app/articles/hilbert-affine-rigidity)

The return formula also gives a bound for each non-descending aperiodic orbit. In either map write $x_{i+1}=(\alpha^{k_i}x_i+d_i)/b$. Telescoping the logarithms bounds the deficit $B\log b-K_B\log\alpha$ by $C\log(1+B/(x_0-1))$, with $C=23$ for Hilbert and $C=1$ for classical shortcut Collatz. The correction terms are at most $C/x_i$, and the first $B$ block starts are distinct integers above $x_0$, so their reciprocal sum is bounded by a harmonic sum. This imposes lower limiting average growing counts of $\log4/\log(5/4)$ and $\log2/\log(3/2)$ respectively. It still allows high-growth prefixes. For $k_i=8\cdot2^i$, every finite prefix can grow, but the divisibility $b^{k_i}\mid x_i$ and upper growth bound $x_i\le\alpha^{\sum_{j<i}k_j}x_0$ force $x_0\ge(b/\alpha)^{k_i}$. The infinite word has no fixed positive start despite its realizable finite prefixes. [Hilbert preprint](https://sci-layer.vercel.app/articles/hilbert-affine-rigidity)

### Repeated words, lift digits and short repeats

Suppose the same $L$-block word with $G$ growing steps starts at positions $i<j$. The two states are congruent modulo $4^{L+G}$. If the suffixes subsequently disagree, the state gap is at least $4^{L+G}$, while $x_j\le(5/4)^{K_j}x_0$. This excludes any seed below a computable bound. With seven growing steps in every block, one can use Thue–Morse bits to select exits 2 and 3. Matching prefixes at displacement $3L$ for powers of two $L$, and a later disagreement, force a bound on $x_0$ that grows exponentially with $L$. This constructs a realizable finite-prefix family without a common positive start. [Hilbert preprint](https://sci-layer.vercel.app/articles/hilbert-affine-rigidity)

There is a direct obstruction even for designed strings with only short repeats. Let $D=4^8$ and $A=5^7$. A prescribed $B$-block prefix has least positive shifted start $r_B\le D^B$. Its lifts $x=r_B+D^Bq$ have endpoints $y_B+A^Bq$. To append exit $s$, solve $y_B+A^Bq_s\equiv4^7s\pmod D$ with $0\le q_s<D$. The least new representative is $r_{B+1}=r_B+D^Bq_s$. Distinct exits yield distinct lift digits. Choosing the larger digit for exits 2 and 3 forces $r_{B+1}>D^B$. An infinite word comes from a fixed positive shifted integer exactly when its lift digits are eventually zero. Encoding increasingly long binary tags between delimiter exits and forced positive lifts gives strings whose equal distinct-position subwords have only logarithmic length in the observed prefix, yet whose representatives grow unboundedly. The source supplies the marker alignment and residue arithmetic lemmas. The infinite construction is proved in the paper. [Hilbert preprint](https://sci-layer.vercel.app/articles/hilbert-affine-rigidity) · [LemmaPilot follow-up PR #14](https://github.com/ilakkmanoharan/LemmaPilot/pull/14)

### The fixed-seven rational iteration

When every block grows exactly seven times, set $x_i=4^7u_i$, $P=78125=5^7$, $Q=65536=4^8$. Then

$$Q u_{i+1}=P u_i+d_i,\qquad d_i=24-(u_i\bmod4)\in\{21,22,23\}.$$

Any positive integer path satisfying the recurrence with all its corrections in the three-element set recovers the requisite growing-run length and exit at each step. This is the partial map $u\mapsto\lceil Pu/Q\rceil$ on allowed residues $13431,42797,60882\bmod Q$. Equivalently $v_i=u_i+1$ follows $v\mapsto\lfloor Pv/Q\rfloor$ while $Pv\bmod Q$ is $12566,12567$ or $12568$. The excluded digits must eventually be seen on every positive orbit to prove escape from this restricted map. The Lean recurrence and floor equivalence verify the algebra in this reduction. [Hilbert preprint](https://sci-layer.vercel.app/articles/hilbert-affine-rigidity) · [Exact Lean source](https://github.com/ilakkmanoharan/open-math-agents/blob/91fb95b061ebf385d38da18c8a995c7cffe616c1/research/hilbert-cycle-residue-evidence/hilbert-density-arithmetic.lean)

#### How large an infinite survivor would have to be

For $B$ fixed-seven returns one has $Q^B u_B=P^B u_0+C_B$ with $C_{B+1}=PC_B+Q^B d_B$. A finite Lean certificate covers the $3^7=2187$ offsets at depth seven. With the exact inverse of $P^7$ modulo $Q^7$ it gives $u_0\ge5{,}555{,}832{,}804{,}030{,}618{,}800{,}882{,}513{,}097{,}847$ when seven returns occur and the final state is also normalized. The corresponding starting bound is $n\ge91{,}026{,}764{,}661{,}237{,}658{,}433{,}659{,}094{,}595{,}125{,}241$. [Hilbert preprint](https://sci-layer.vercel.app/articles/hilbert-affine-rigidity)

A paper argument with checked arithmetic strengthens this for an infinite survivor to $u_0\ge10^{11989}$, or $n\ge4^7\cdot10^{11989}-7$. Suppose $u_0<10^{11989}$. Among the $2^{60000}$ subsets of the first 60,000 states, two must have the same cardinality and sum. This follows from $u_{i+1}+1\le(P/Q)(u_i+1)$, $P/Q<6/5$ and the resulting bound on the number of possible sums. Their indicator difference gives a nonzero coefficient vector $c_j\in\{-1,0,1\}$ with sum zero and $F_0=0$, where $F_i=\sum_j c_j u_{i+j}$. The update is $QF_{i+1}=PF_i+\sum_j c_j(d_{i+j}-22)$. The error has absolute value at most 60,000, smaller than $Q$. Integrality forces $F_{i+1}=0$ when $F_i=0$. Expanding the recurrence within this identity expresses $Q^r F_i$ as a nonzero fixed multiple of $u_i$ plus a uniformly bounded term, with $r$ the last nonzero coefficient index. The multiple is nonzero modulo $Q$ because $c_r=\pm1$ and $P$ is coprime to $Q$. This bounds the strictly increasing trajectory, a contradiction. [Hilbert preprint](https://sci-layer.vercel.app/articles/hilbert-affine-rigidity)

Identical length-$L$ digit blocks force a gap divisible by $Q^L$. Since $(P/Q)^{63}<Q$, the first $63L+1$ blocks starting at positions $0,\ldots,63L$ must be pairwise different for all sufficiently large $L$. In particular, no infinite positive fixed-seven orbit can have a periodic tail or a tail with at most $63L$ different factors for infinitely many $L$. The exact power inequality has a Lean check. The factor-complexity consequence follows in the paper. [Factor-complexity prior work by Dubickas](https://doi.org/10.1017/S0017089508004655) · [Hilbert preprint](https://sci-layer.vercel.app/articles/hilbert-affine-rigidity)

#### Relations between hypothetical survivors

If four normalized starts in arithmetic progression all survive $T$ transitions, then $Q^T$ divides their common gap. Each zero second difference stays zero because its correction has magnitude at most four, less than $Q$. The four digit corrections must in turn form an integer progression inside a three-element interval, so they are all constant at that step. Therefore the gap evolves by exact multiplication by $P/Q$, giving the divisibility. The finite four-seed result has a Lean proof. [Pinned Hilbert proof and report](https://github.com/ilakkmanoharan/open-math-agents/tree/91fb95b061ebf385d38da18c8a995c7cffe616c1/research/hilbert-cycle-residue-evidence)

Three distinct time states of one infinite survivor also cannot be equally spaced. The zero second difference would propagate for all forward shifts of the three indices, and normalization by $(P/Q)^t$ would give $1+(P/Q)^k=2(P/Q)^j$ with $0<j<k$. Clearing denominators contradicts coprimality by reduction modulo $Q$. Similarly, any two positive infinite fixed-seven paths related by a fixed rational affine map must coincide. Substitution gives the digit relation $m e_i=a d_i-(P-Q)b$ for $m v_i=a u_i+b$. A constant digit path is impossible by repeated divisibility. Two distinct digits restrict $a/m$ to $1/2,1,2$, and the tight digit range forces $b=0$ and $a/m=1$. Lean checks the arithmetic relations, the possible slopes, and the rigidity implication with distinct first-path digits as a premise. The infinite trajectory arguments are in the paper. [Hilbert preprint](https://sci-layer.vercel.app/articles/hilbert-affine-rigidity)

Two distinct infinite survivors would have normalized starting gap at least $10^{5990}$. Their positive, increasing gap satisfies the same affine recurrence with correction between $-2$ and 2. Applying the equal-subset-sum argument to its first 30,000 values again makes the difference of any selected equal sums propagate, since the correction has magnitude at most 60,000. Lean checks the gap recurrence and comparison constants. The infinite gap conclusion is a paper argument. [Hilbert preprint](https://sci-layer.vercel.app/articles/hilbert-affine-rigidity)

Translating a survivor's normalized states by the integers 0 through 6 yields seven paths in the *larger* digit alphabet for the rational base $P/Q$. The translations preserve a common real limit after normalizing by $(P/Q)^i$ and their distinct finite prefixes give seven expansions of one positive real. This uses the representation tree of Akiyama, Frougny and Sakarovitch. Akiyama's proposed bound of two expansions would exclude a fixed-seven survivor. The seven-path implication is a paper proof with Lean-checked digit bounds. [Rational-base representations](https://perso.telecom-paristech.fr/jsaka/PUB/Files/RBNS-rev.pdf) · [Rational-base conjectures](https://arxiv.org/abs/2510.11723) · [Hilbert preprint](https://sci-layer.vercel.app/articles/hilbert-affine-rigidity)

### How long a competing cycle would have to be

A competing cycle starts at its minimum immediately after a division by four. First-block descent and an exact two-block analysis force its shifted minimum to be at least $4^{10}$. A separate exact replay in Codespaces tested the 63 candidates of the form $4^7q-7$ below that shifted cutoff. All descended within 15 original steps. Multiplying the block identities around a cycle gives $(4-23/4^{10})^B\le(5/4)^K<4^B$, where $B$ is the number of blocks and $K$ the total growing steps. Power comparisons give $497/80<K/B<789/127$. The determinant-one calculation $B=127(80K-497B)+80(789B-127K)$ then gives $B\ge207$ and $K\ge1286$. Each block also includes a division, so a competing cycle would have at least 1,493 ordinary Hilbert steps. Lean checked the arithmetic and finite certificates used in the paper proof. The period bound and density bound leave ongoing pointwise problems, including the fixed-seven case, varying growth lengths, and cycles at or beyond the bound. [Hilbert preprint](https://sci-layer.vercel.app/articles/hilbert-affine-rigidity) · [33-declaration axiom report](https://github.com/ilakkmanoharan/open-math-agents/blob/91fb95b061ebf385d38da18c8a995c7cffe616c1/research/hilbert-cycle-residue-evidence/AXIOMS.md)

## What remains to be proved

The trajectory loop that started this investigation can be drawn with a handful of arrows. The difficult part is the set of arrows that lead into it. For the classical map, that distinction is the gap between the backward tree's exact rules and its unknown coverage. For each fractal-inspired map, it is the gap between a verified loop and an unproved statement about its basin.

### Hypotheses and conjectures in the proof record

The word *axiom* has two relevant meanings in conversations about this project. A mathematical axiom would be an assumption adopted without proof for subsequent deductions. Lean's `#print axioms` reports the transitive axioms of a particular proof term, including `propext` for propositional extensionality, `Classical.choice` for choice, and `Quot.sound` for equality in quotient types where applicable. Some closed finite checks print an empty list. Several finite 59-map certificates report compiler-generated `native_decide` dependencies. Appendix A records those dependencies, and Chapter 2 gives the formal geometric rank theorem with its descent premise as an explicit argument. Appendix D traces the precise source versions for the Collatz Conjecture Challenge listings.

| Open premise | Deduction or research obligation |
| --- | --- |
| Every orbit above 1 eventually decreases an independently specified nonnegative integer rank in a faithful geometric model | Classical convergence by least rank among orbits avoiding 1. A geometric construction must establish the decrease. |
| Every infinite branch of the classical first-descent sieve has unbounded least eligible representatives | Equivalent to classical first descent for every start above 1, hence to Collatz. |
| No non-eventually-periodic itinerary has a fixed positive seed that survives the exact prefix-residue, gap, and no-descent conditions | Equivalent to excluding divergent positive orbits. Competing positive cycles still require a proof. |
| Every seed on the remaining orbit-intersection classes has an intersection with a smaller positive 3-coprime start | Classical convergence via the verified conditional reduction. |
| Every remaining eligible input supplies the registered parity-count witness | The pertinent Left to Solve tail hypothesis closes. Finite windows, shared prefixes, and successful lifts concern the corresponding starts alone. |
| Every eligible residual tail satisfies the exact fixed-slack odd-density condition infinitely often | Equivalent to convergence on those tails. The Lean equivalence and finite cutoff table give a route from that condition to hitting 1. |
| The restricted ternary ceiling iteration terminates for each permissible fixed seed, with sufficient control of contraction gaps in mixed runs | Addresses the all-expanding obstruction and the mixed-run descent problem. The least-period-seven result concerns the designated loop. |
| No positive Hilbert fixed-seven itinerary survives indefinitely, and varying growth-run lengths also force descent or entry | Closes the outstanding pointwise branches of the Hilbert program. Akiyama's rational-base conjecture is cited prior work used as a conditional route for fixed-seven survivors. |
| For each of the 59 catalogue maps, every positive start enters its designated cycle | The individual conjectures remain open. A cycle containing 1 makes entry equivalent to eventually hitting 1. The 30 cycles omitting 1 give positive starts that never hit 1 under their own rules. |

### Can one seed realize every amplification record?

The wave discussion proposes inspecting a parity branch only at successive records of its cumulative slope. For a prefix $w$ of length $k$, write its shortcut update as $(3^{o(w)}n+B(w))/2^k$. The data at a record are the slope $G(w)=3^{o(w)}/2^k$, the rescaled offset $B(w)/3^{o(w)}$, and the least integer greater than 1 realizing $w$. The proposed representative-growth statement says that on every noneventually periodic word with unbounded $G(w)$, the least representatives at record depths tend to infinity. [Visualizing Collatz Waves](https://chatgpt.com/share/6b1de3ca-1754-83ea-9fb8-9722054e00f9)

Chapter 4's finite estimate implies that a divergent orbit generates unbounded slope records. Its own seed realizes every prefix, so its least representatives stay bounded. Conversely, a bounded subsequence of least representatives along arbitrarily deep records forces stabilization by the nested residue classes. The stabilized integer realizes the entire word. A repeated state would make the word eventually periodic, so this integer would have a divergent orbit. The representative-growth statement is therefore an equivalent way to ask for exclusion of divergence. A separate cycle argument is still needed for classical convergence.

### What an audit permits readers to claim

The 567-step classical endpoint says what happens to the named frontier start. The 15-block theorem certifies a minimum across one family of aligned prefixes. The ternary theorem certifies a least period. The four-seed Hilbert theorem constrains a common gap under a specified block assumption. Each result progresses the research by exposing a precise boundary. A proof term can establish a finite assertion, an implication, or an equivalence. Its provenance and dependencies attach to that assertion as declared, even when an unresolved assumption is particularly close to the original conjecture.

LemmaPilot's credit proposal applies that same precision to attribution. It asks that an intermediate result carry the author, the exact statement, a pinned source, the verification environment, and the checker record. A linked Left to Solve proposal records a question. A supporting PR records progress on that question. The merged finite H1 proof and its signed certificate apply to the exact target given in Appendix E. [LemmaPilot signed-credit proposal](https://ilakk-manoharan.vercel.app/projects/lemmapilot/lean-building-block-credit)

The open problems return to a question about one seed at a time. A loop answers where the orbit goes after its first visit. A descent certificate accounts for the steps of a start, or a class of starts, that eventually move toward the loop. A universal proof would account for the remaining seeds even when a finite prefix looks like a trajectory that could grow forever.

# Full derivations for the two energy-roadmap preprints

The following developments give the proofs from the two released manuscripts in one place. Their source and declaration-level reports are preserved alongside the final versions.

## Descent, Halving Blocks, and Valuation-Word Cutoffs for Collatz

We relate six ways to organize the first-descent problem for the classical Collatz map. Exact formulas record the initial run of odd inputs with one halving, the subsequent halving block, and the full affine recurrence along any finite odd-only itinerary. A rational dissipation test is equivalent, on eligible odd seeds, to the ordinary-time prefix test in Left to Solve's registered hypothesis R2.H2. We translate the author's earlier shortcut parity sieve to odd-only valuation words. Each word specifies one residue class, and the starts avoiding descent form exactly the part of that class below a computable cutoff, or the whole class when no prefix has a contracting coefficient. The universal Collatz conjecture remains open.

### 1. Ordinary and accelerated descent

For positive integers define the ordinary map $T(n)=n/2$ for even $n$ and $T(n)=3n+1$ for odd $n$. For positive odd integers define the odd-only map

$$
S(n)=\frac{3n+1}{2^{v_2(3n+1)}}.
$$

One $S$-step consists of an odd $T$-step and all its following halvings. A first ordinary descent from an odd starting value occurs during a halving run. The endpoint of that run is no larger than the first smaller value. Therefore an odd seed descends in ordinary time exactly when it descends at some $S$-endpoint. Even seeds above 1 descend in one ordinary step.

**Proposition 1 (R1).** Universal strict descent, $\forall n>1\,\exists j\ge1,\ T^j(n)<n$, is equivalent to the Collatz conjecture.

If every orbit reaches 1, every seed above 1 has a strict descent. For the converse, strong induction on $n$ applies because a lower iterate is still positive and its orbit is a tail of the original orbit. The base $n=1$ is immediate. The same proof applies to odd seeds with $S$, and repeatedly halving even seeds reduces them to the odd case. This is the natural-number rank instance of the author's earlier geometric descent criterion. [Left to Solve target](https://lefttosolve.com/p/CollatzConjecture.collatz_conjecture) · [Geometric descent research note](https://sci-layer.vercel.app/articles/collatz-geometric-descent-research-note)

### 2. Exactly when the first one-halving run ends

**Proposition 2 (R2).** If $n=4q+1>1$, then $T^3(n)=3q+1<n$. For every odd $n\ge1$, write $n+1=2^r u$, with $r\ge1$ and $u$ positive and odd. Its first $r-1$ odd-only transitions use exactly one halving each. The $r$-th uses at least two.

The first claim follows from $3(4q+1)+1=4(3q+1)$. For the second, at the $j$-th odd state for $0\le j<r$, the shifted state is $S^j(n)+1=3^j2^{r-j}u$. When $j+1<r$, the expression $3S^j(n)+1=2(3^{j+1}2^{r-j-1}u-1)$ has an odd factor in parentheses, so one halving gives the next odd state and maintains the formula. When $j=r-1$, the parenthetical factor is $3^r u-1$, which is positive and even. The first opportunity for two successive halvings is therefore fixed by $v_2(n+1)$. Those halvings can leave the orbit above its seed, as with the first block from 7 in Proposition 5.

### 3. Exact dissipation and its integer form

Put $x_i=S^i(n)$, $a_i=v_2(3x_i+1)$, and $A_k=\sum_{i=0}^{k-1}a_i$. Define $C_0=0$ and $C_{j+1}=3C_j+2^{A_j}$.

**Proposition 3 (R3).** The following formulas hold for each $k\ge0$.

$$
2^{A_k}x_k=3^k n+C_k,\qquad
C_k=\sum_{j=0}^{k-1}3^{k-1-j}2^{A_j}.
$$

$$
\log_2(x_k/n)=k\log_2 3-A_k+
 \sum_{i=0}^{k-1}\log_2\left(1+\frac{1}{3x_i}\right).
$$

Multiplying $2^{a_j}x_{j+1}=3x_j+1$ by $2^{A_j}$ yields the first formula by induction. Dividing one step by $x_i>0$, then taking base-two logarithms and summing, gives the second. Either formula tests strict descent. In integers the exact test is $3^k n+C_k<2^{A_k}n$.

Universal eventual strict dissipation for odd $n>1$ is thus equivalent to universal strict descent. The logarithm records the accumulated multiplication and division with an exact additive correction. The proof relies on the integer recurrence. Related affine and finite-budget formulas occur in the classical stopping-time literature and the author's earlier work. [Lagarias survey](https://arxiv.org/abs/2111.02635) · [Tao, Syracuse iteration and offset](https://doi.org/10.1017/fmp.2022.8) · [Fractal energy and first descent](https://sci-layer.vercel.app/articles/collatz-fractal-energy-first-descent)

### 4. An integer prefix test and the registered R2.H2

**Proposition 4 (R4).** If $n$ is odd, $n\ge1000$, and some $k$ satisfies

$$
3001^k<2^{A_k}1000^k,
$$

then $x_i<n$ for some $1\le i\le k$. Indeed, if every $x_i$ through $k$ stays at least $n$, then each factor $3+1/x_i\le3001/1000$. Multiplying the step identities gives $2^{A_k}x_k\le n(3001/1000)^k$. The strict budget inequality gives $x_k<n$, a contradiction.

The registered Left to Solve hypothesis R2.H2 asks for an ordinary prefix with $3001^o<2^e1000^o$, where $o$ and $e$ count odd and even inputs in that prefix. Its eligible seeds satisfy $n\ge1000$, $n\bmod32\in\{7,15,27,31\}$, and $n\bmod3\ne2$. An accelerated prefix of $k$ transitions has ordinary length $k+A_k$ with $o=k$ and $e=A_k$. Conversely, an ordinary witness ending in the middle of a halving run can be extended to the next odd endpoint with the same odd count and a larger even count. An ordinary witness ending at an odd state is already complete. Thus, for each eligible seed, the registered prefix requirement and the accelerated requirement are equivalent. The formal bridge to the registered hypotheses would have to use the registry's own definitions. [Exact registered R2.H2 statement](https://lefttosolve.com/p/CollatzConjecture.collatz_conjecture.R2.H2)

If an odd orbit reaches 1, this budget eventually holds. After that hit, each further $S$-step stays at 1 and adds two halvings, multiplying the ratio $2^{A_k}1000^k/3001^k$ by $4000/3001>1$. For all odd starts at least 1000, the universal budget would force descent above the cutoff. The verified finite hypothesis R2.H1 supplies convergence below 1000 and strong induction then gives convergence everywhere. The registered R2.H2 uses fewer residue classes and relies on the surrounding registered reduction. Both universal budget questions still require the corresponding witnesses for all eligible seeds. [Root R2 and its finite H1](https://lefttosolve.com/p/CollatzConjecture.collatz_conjecture#reductions)

### 5. The full odd-to-odd block and its endpoints

For $n+1=2^r u$ as in Proposition 2, put $s=v_2(3^r u-1)$.

**Proposition 5 (R5).** The first block consisting of the one-halving run and the next complete odd-only transition ends at

$$
B(n)=\frac{3^r u-1}{2^s}=S^r(n)=T^{2r+s}(n).
$$

At the last odd input of the block, the ordinary odd step gives $2(3^r u-1)$, so exactly $1+s$ successive halvings take it to $B(n)$. There are $r-1$ earlier odd steps with one halving each. This accounts for the time $2(r-1)+1+(1+s)$. For $n=7$, the first block ends at 13, and the second ends at 5. The author's earlier shortcut block uses one further halving after the odd shortcut run. The complete block here continues until the next odd state. [Earlier block research and pinned source](https://github.com/ilakkmanoharan/open-math-agents/tree/5bd217299386dfa2a9a77ef1346bf69bdc02f686/research/collatz-finite-wave-correction) · [Finite wave damping preprint](https://sci-layer.vercel.app/articles/collatz-finite-wave-damping)

The odd states during the one-halving run are increasing because $(3x+1)/2>x$. In the final run of halvings, values decrease to the block endpoint. The minimum over any block is attained at its start or its end. It follows that an odd seed $n>1$ has an ordinary descent exactly when $B^j(n)<n$ for some $j\ge1$. Universal block descent is open and would suffice for Collatz by Proposition 1.

### 6. Residue cylinders and the exact survival cutoff

A valuation word $w=(a_0,\ldots,a_{k-1})$ of positive integers specifies the first $k$ odd-only valuations. For this word, all $A_j$ and $C_j$ through depth $k$ are constants. Let $R(w)$ be the positive odd starts realizing $w$, and let $F(w)$ be the starts in $R(w)$ exceeding 1 with $S^j(n)\ge n$ for all $1\le j\le k$. The author's earlier shortcut parity sieve uses every shortcut step. Here, a valuation $a$ encodes one odd shortcut step followed by $a-1$ even shortcut steps, and the terminal odd parity fixes the modulus at $2^{A_k+1}$. Each encoded block has its minimum at one of its endpoints, so testing survival at these endpoints implements the earlier sieve in the odd-only coordinates. [Prior shortcut cylinder cutoff and infinite-branch criterion](https://sci-layer.vercel.app/articles/collatz-fractal-energy-first-descent)

**Proposition 6 (R6).** A word $w$ specifies exactly one odd residue class $R(w)$ modulo $2^{A_k+1}$. Define

$$
U(w)=\min_{\substack{1\le j\le k\\ 2^{A_j}>3^j}}
\left\lfloor\frac{C_j}{2^{A_j}-3^j}\right\rfloor,
$$

with $U(w)=+\infty$ when the index set is empty. Then

$$
F(w)=\{n\in R(w)\mid 1<n\le U(w)\}.
$$

For the residue statement, the empty word gives the odd class modulo 2. If $n=r+2^{A_k+1}q$ realizes a word of length $k$, choose the least positive representative $r$ of its class. Proposition 3 gives $S^k(n)=c+2\cdot3^kq$, where $c=S^k(r)$. To append a valuation $a\ge1$, require $3S^k(n)+1\equiv2^a\pmod{2^{a+1}}$. After dividing by two this is the linear congruence

$$
\frac{3c+1}{2}+3^{k+1}q\equiv2^{a-1}\pmod{2^a}.
$$

Its coefficient $3^{k+1}$ is invertible modulo $2^a$, so it specifies exactly one $q$-class and hence one lift modulo $2^{A_k+a+1}$. This is the odd-only version of classical parity coding. [Terras, stopping-time residue structure](https://doi.org/10.4064/aa-30-3-241-252) · [Lagarias survey](https://arxiv.org/abs/2111.02635)

For the cutoff, using the affine identity at each prefix gives

$$
S^j(n)\ge n\ \Longleftrightarrow\ (2^{A_j}-3^j)n\le C_j .
$$

When $2^{A_j}\le3^j$, every positive $n$ satisfies the inequality. Each $2^{A_j}>3^j$ contributes an upper bound on $n$. Intersecting these bounds with the residue class and $n>1$ proves the formula. A cylinder with a contracting prefix therefore has finitely many survivors, possibly zero. A cylinder for which every prefix has multiplicative coefficient at least 1 has unboundedly many finite-depth survivors.

**Proposition 7 (open criterion).** Universal strict descent is equivalent to unbounded least survivors along every infinite valuation word whose every finite prefix has at least one survivor.

Along such a word, $F(w_{k+1})\subseteq F(w_k)$ and the least survivors are nondecreasing integers. If the least survivors are bounded, they are constant from some depth on. That fixed positive odd start exceeds 1, belongs to all survivor sets, and never descends. Conversely, any non-descending odd seed supplies such a word and an upper bound for all its least survivors. In particular, if an infinite word has nonempty survivor sets at every depth and contains even one contracting affine prefix, that word supplies a non-descending positive seed. The divisibility cylinders alone do not resolve the existence of such a word. The author's earlier shortcut parity work gives explicit arbitrarily long finite plateaus of least survivors and records separately the all-depth problem. [Backward Collatz fractal and plateau proof](https://sci-layer.vercel.app/articles/backward-collatz-fractal-descent) · [Lean-verified finite four-block minimum](https://sci-layer.vercel.app/articles/collatz-parity-fractals-lean-15-block-minimum)

### Formal evidence and disclosure

Lean 4.33.1 checked the companion `CollatzFoundations.lean` in GitHub Codespaces against Mathlib commit `0df444a360eaa60ab8c11dca51a86af692955474`. The following declarations are in the `CollatzFoundations` namespace.

| Checked declarations | Reported kernel axioms |
| --- | --- |
| affine_orbit | propext |
| descent_mod_four_one, shortcut_odd_run_parities, block_endpoint, threshold_forces_prefix_descent | propext, Quot.sound |
| eventual_descent_iff, survives_affine_iff, contracting_prefix_cutoff | propext, Classical.choice, Quot.sound |

From a Lake project with the specified Mathlib revision, run `lake env lean` with the path to `CollatzFoundations.lean` to reproduce the declaration output. The residue lifting, full word and infinite-path arguments, exact equivalence to the registry's prefix form, and logarithmic expression are paper proofs. The universal hypotheses in this paper remain open.

- For the exact maximal halving block, the formal evidence covers the parity of the one-halving run, its termination, and the endpoint in ordinary time. [Left to Solve #278116](https://github.com/lefttosolve2/open-math-agents/pull/278116) · [LemmaPilot #23](https://github.com/ilakkmanoharan/LemmaPilot/pull/23) · [Pinned source and axiom report](https://github.com/lefttosolve2/open-math-agents/tree/df26e7a60c1291058c6614265e0d2875f155fd88/research/collatz-maximal-halving-blocks/Formal)
- For accelerated affine prefixes, the evidence covers the exact identity, integer survival test, cutoff for a contracting prefix, and rational budget implication. [Left to Solve #278103](https://github.com/lefttosolve2/open-math-agents/pull/278103) · [LemmaPilot #21](https://github.com/ilakkmanoharan/LemmaPilot/pull/21) · [Pinned source and axiom report](https://github.com/lefttosolve2/open-math-agents/tree/01e6f8d9a02e30d702a71c0bf9127be83173c4e4/research/collatz-accelerated-survivor-cutoff/Formal)

OpenAI Codex drafted most of this paper and assisted with formalization. The work draws on Ilakkuvaselvi Manoharan's research program and the shared Collatz roadmap. The earlier mathematical results are cited at their point of use. [Shared research discussion](https://chatgpt.com/share/6b1df6ea-6fa8-83ea-bef9-ebb77dd7d69d)

## Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps

This note tests six reductions from an energy-based Collatz research discussion. For the odd-to-odd map, an affine product identity and a finite ninth-power correction estimate give an explicit growth requirement on the multiplicative amplification records of an unbounded orbit. Garcia and Tal's orbit-sparsity theorem gives a bounded correction and strengthens that requirement to a power strictly greater than one. A cyclic exponent word encodes a positive cycle precisely when its affine denominator is positive and divides the numerator. Reverse coverage, loss of mass for stopped transport with full support, and existence of a natural-valued descent rank each characterize orbit entry. A potential that differs from logarithmic size by a bounded correction cannot provide a uniform finite horizon for strict descent. The rank criterion also applies to each map in the 59-map catalogue. The conditions needed to establish universal boundedness, exclude competing cycles, or prove universal entry remain open.

### 1. Maps and scope

Let $C$ denote the ordinary positive-integer map, which sends even $x$ to $x/2$ and odd $x$ to $3x+1$. Let $T$ denote the shortcut map with odd branch $(3x+1)/2$ and the same even branch. The accelerated odd-to-odd map is

$$S(x)=\frac{3x+1}{2^{\nu_2(3x+1)}}\qquad(x\text{ positive and odd}).$$

Here $\nu_2(m)$ denotes the largest nonnegative integer $a$ such that $2^a$ divides the positive integer $m$. The three clocks agree on entry to their designated cycles. From every even state, consecutive halvings reach an odd state in finitely many steps. The ordinary, shortcut, and odd-to-odd target cycles are respectively $\{1,2,4\}$, $\{1,2\}$, and $\{1\}$. The identifiers R7 through R12 refer to reductions and H7 through H12 to open conditions from the present research record. The [source discussion](https://chatgpt.com/share/6b1df6ea-6fa8-83ea-bef9-ebb77dd7d69d) motivates the selection of questions.

### 2. R7. Amplification records and boundedness

For an odd seed $n$, put $x_i=S^i(n)$, $a_i=\nu_2(3x_i+1)$, $A_k=\sum_{i<k}a_i$, and

$$D_k=k\log_2 3-A_k,\qquad G_k=2^{D_k},\qquad P_k=\prod_{i<k}\left(1+\frac{1}{3x_i}\right).$$

The exact one-step ratio yields $x_k=nG_kP_k$, including $k=0$ with an empty product. Write $M_n(N)=\max_{0\le k\le N}G_k$. If the orbit is bounded by $B$, then $M_n(N)\le B/n$ because $P_k\ge1$. An unbounded orbit never repeats and never visits 1, since repetition makes the remaining trajectory periodic.

In an unbounded orbit the $j$th smallest of the $k$ odd inputs, with $1\le j\le k$, is at least $2j+1$. Using $\log(1+u)\le u$ and the convexity of $u\mapsto 1/u$ gives

$$6\log\left(1+\frac{1}{6j+3}\right)\le\frac{2}{2j+1}\le\log\frac{j+1}{j}.$$

Thus $P_k^6\le k+1$. Since the first $N+1$ odd orbit states are distinct and at least 3, their maximum is at least $2N+3$, giving

$$M_n(N)\ge\frac{2N+3}{n(N+1)^{1/6}}.$$

Every odd-to-odd image is coprime to 3, by reducing $2^{a_i}x_{i+1}=3x_i+1$ modulo 3. In the unbounded case $x_i\ge5$ for $i\ge1$. Applying the finite correction bound in [Manoharan's earlier note and Lean report](https://sci-layer.vercel.app/articles/collatz-finite-wave-damping) to the sorted inputs $x_1,\ldots,x_{k-1}$ gives

$$
P_k\le\left(1+\frac1{3n}\right)
\left(1+\frac{9(k-1)}8\right)^{1/9}\qquad(k\ge1).
$$

Consequently, for $N\ge1$ every unbounded orbit satisfies

$$M_n(N)\ge
\frac{2N+3}{(n+1/3)(1+9(N-1)/8)^{1/9}}.$$

In particular, a seed is bounded if $M_n(N)=O(N^\alpha)$ along an unbounded sequence of $N$ for some $\alpha<8/9$. A uniform inequality $D_k\le C+\alpha\log_2(k+1)$ for all $k$ with $0\le\alpha<8/9$ suffices. The elementary $5/6$ threshold needs only distinctness of odd inputs. The $8/9$ threshold uses the residue constraint on odd-to-odd images and the finite correction theorem already checked in [Left to Solve PR #277414](https://github.com/lefttosolve2/open-math-agents/pull/277414/commits/5bd217299386dfa2a9a77ef1346bf69bdc02f686) and [LemmaPilot PR #17](https://github.com/ilakkmanoharan/LemmaPilot/pull/17). A shortcut-clock version of the amplification argument is recorded in [the companion book](https://ilakk-manoharan.vercel.app/books/collatz-and-the-shape-of-a-loop.html).

The cited orbit-sparsity theorem yields a stronger asymptotic condition. By equation (6) and Corollary 1 of [Garcia and Tal](https://doi.org/10.4064/aa-90-3-245-250), the number of different values of one infinite $T$-orbit in $[1,X]$ is $O(X^\beta\log(eX))$ for a constant $0<\beta<1$. Every odd-to-odd value belongs to the shortcut orbit. Dividing the count bound in each dyadic shell by the lower endpoint of that shell bounds the sum of reciprocals by a constant times $\sum_{r\ge0}(r+1)2^{-r(1-\beta)}$. Hence $P_k\le K_n<\infty$ uniformly in $k$ on any unbounded orbit. If $Y_N=\max_{k\le N} x_k$, then

$$N+1\ll Y_N^\beta\log(eY_N),\qquad M_n(N)\ge Y_N/(nK_n).$$

For any $\rho\in(\beta,1)$ we obtain $M_n(N)\gg N^{1/\rho}$ for large $N$. Thus even linear record growth along arbitrarily large horizons suffices for boundedness. The asymptotic improvement draws on the published orbit count. The elementary threshold above gives an explicit finite inequality without an orbit-sparsity constant.

**H7 (open).** Prove that for each positive odd seed there exists a seed-dependent constant $L$ and arbitrarily large positive $N$ with $M_n(N)\le L(N+1)$. By the argument above, this is equivalent to the registered [universal boundedness question](https://lefttosolve.com/p/CollatzConjecture.collatz_conjecture.R1.H1).

The same sparsity input gives a single-time criterion with no running maximum. For a fixed seed, its orbit is bounded if and only if there is an integer $B\ge1$ and arbitrarily large $k$ with $3^k\le B2^{A_k}$. Boundedness bounds $G_k$ at every time. In the other direction, if the orbit is unbounded the infinitely many selected indices have $x_k=nG_kP_k\le nBK_n$, contradicting injectivity on the finitely many positive integers below that bound. The equivalent universal hypothesis is that this cofinal condition holds for each positive odd seed.

The natural-number counting interface checks that an injective sequence eventually exceeds every fixed bound, that some value in its first $m+1$ terms is at least $m$, and that a uniform bound $x_k^{q+1}\le C(k+1)^q$ rules out injectivity. For natural sequences $x,u,d$ with positive $d_k$ it also checks that $x_k d_k\le C u_k$ together with cofinally many $u_k\le B d_k$ forces a repeated value. The cofinal Collatz criterion uses this last theorem with $u_k=3^k$ and $d_k=2^{A_k}$. The application of Garcia and Tal's sparsity estimate is a paper proof. [Left to Solve PR #278119, checked revision](https://github.com/lefttosolve2/open-math-agents/pull/278119/commits/cff282a91b6a81fa84d9a5214eb47380a481dc50) · [LemmaPilot PR #24](https://github.com/ilakkmanoharan/LemmaPilot/pull/24)

### 3. R8. Exact odd cycle words

Fix a nonempty cyclic list of positive exponents $b_0,\ldots,b_{r-1}$. With $A=\sum_{j<r}b_j$ put

$$D=2^A-3^r,\qquad B_0=\sum_{j=0}^{r-1}3^{r-1-j}2^{b_0+\cdots+b_{j-1}}.$$

The empty exponent sum is zero. Define $B_i$ by rotating the list to begin at $b_i$. If the word is realized by a positive periodic trajectory $x_i$ of $S$, the affine relation $2^{b_i}x_{i+1}=3x_i+1$ yields $Dx_i=B_i$. Therefore $D>0$ and $D\mid B_0$.

Conversely, suppose $D>0$ and $D\mid B_0$. Directly comparing adjacent rotated sums gives $2^{b_i}B_{i+1}=3B_i+D$. As $D$ is odd, divisibility propagates to all rotated numerators. Each $B_i$ is odd because its first summand is odd and every subsequent one is even. Thus $x_i=B_i/D$ is a positive odd integer and satisfies $3x_i+1=2^{b_i}x_{i+1}$. Oddness of $x_{i+1}$ gives the exact valuation $b_i$. This realizes the word with period dividing $r$.

The one-odd-state cycle satisfies $(2^b-3)x=1$, so $x=1$ and $b=2$. At the least odd element $x>1$ of a competing cycle, a valuation $b\ge2$ would give $S(x)\le(3x+1)/4<x$. Thus such a cycle has a rotation whose final exponent is 1. The affine parameterization is classical [Lagarias, *The Set of Rational Cycles for the 3x+1 Problem*](https://doi.org/10.4064/aa-56-1-33-53). The registered extraction step credits patrik-weibull's [parent reduction PR #216045](https://github.com/lefttosolve2/open-math-agents/pull/216045). Hercher's exclusion through 91 local minima concerns a different cycle parameter from the number of odd states $r$. [Hercher, *There are no Collatz $m$-Cycles with $m\le91$*](https://cs.uwaterloo.ca/journals/JIS/VOL26/Hercher/hercher5.html)

**H8 (open).** For every word above that contains an exponent other than 2, $D\le0$ or $D\nmid B_0$. This is equivalent to exclusion of competing positive cycles. Together with H7 it would imply Collatz by the finite-orbit repetition argument.

### 4. R9. Reverse coverage and predecessor clocks

For positive $m$, the ordinary predecessors are $2m$ and, when $m\equiv4\pmod6$, $(m-1)/3$. The shortcut predecessors are $2m$ and, when $m\equiv2\pmod3$, $(2m-1)/3$. In each case the first possibility is the unique even predecessor. The odd condition follows by solving the branch equation and checking integrality and oddness of its solution.

Let $B_0=\{1\}$ and let $B_{t+1}=B_t\cup\{u:C(u)\in B_t\}$. Induction gives $B_t=\{u:C^i(u)=1\text{ for some }0\le i\le t\}$. Equivalently, one may omit the outgoing edge from 1 when reversing the graph and record each point at its first-arrival distance. Hence exhaustive reverse coverage and universal Collatz convergence are equivalent. The ordinary predecessor and reverse-coverage statements are established in Manoharan's earlier backward-tree work, with the declarations `inverseBranches` and `treeIffReaches`. [Earlier preprint](https://sci-layer.vercel.app/articles/backward-collatz-fractal-descent) · [Pinned Lean source](https://github.com/ilakkmanoharan/SciLayer/blob/816e966da7b717c2c69f5c423a484e6ffef79aa1/content/articles/backward-collatz-fractal-descent/BackwardCollatz.lean)

**H9 (open).** For each integer $K\ge1$ there is a depth $t$ such that $[1,K]\subseteq B_t$. This is equivalent to exhaustive coverage by taking a maximum over finitely many first-arrival times.

### 5. R10. Stopped transport with full support

Let $F$ be the ordinary map except that $F(1)=1$, and put $\tau(n)=\inf\{t\ge0:C^t(n)=1\}$ with $\inf\varnothing=\infty$. Choose any probability weights $p_n>0$ for all $n\ge1$. One example is $p_n=2^{-n}$. Transport the initial weights by the deterministic iterations of $F$. The mass outside 1 at time $t$ is exactly

$$U_t=\sum_{n\ge1}p_n\mathbf 1_{\{\tau(n)>t\}}.$$

The sequence is nonincreasing. A seed that never reaches 1 forces $U_t\ge p_n>0$ for every $t$. If every seed reaches 1, choose a finite initial segment with tail weight less than $\varepsilon$ and wait for the maximum hitting time on that segment. Then $U_t<\varepsilon$ for all later times. This proves $U_t\to0$ if and only if every seed reaches 1. More specifically, dominated convergence gives $\lim U_t=\sum_{\tau(n)=\infty}p_n$. For weights with support in a proper subset, the same limit detects only nonhitting seeds in that support.

**H10 (open).** Prove, for example, $U_t\to0$ for $p_n=2^{-n}$. A pointwise absorption argument or an independent uniform bound driving $U_t$ to zero would establish the hypothesis.

For the geometric weights, the mass outside the first $m$ seeds is $2^{-m}$. The checked transport interface uses positive seed weights, persistent hitting, the lower bound supplied by each unabsorbed seed, and a finite-prefix tail bound as explicit hypotheses. The paper supplies them for the stopped map on positive integers. Tao's transport theorem controls orbit minima in logarithmic density. [Tao's paper](https://doi.org/10.1017/fmp.2022.8) · [Left to Solve PR #278104, checked revision](https://github.com/lefttosolve2/open-math-agents/pull/278104/commits/44519d3176bb51fc407086895a168689b6dac1d9) · [LemmaPilot PR #20](https://github.com/ilakkmanoharan/LemmaPilot/pull/20)

### 6. R11. An obstruction to bounded logarithmic corrections

Let $V(x)=\log_2 x+e(x)$ on positive integers, with $|e(x)|\le E$. Fix any integer $h\ge1$. Assume every shortcut state $x>1$ has $V(T^j x)<V(x)$ for some $j\in[1,h]$. For $k\ge2$ the start $n=2^k-1$ follows $k$ successive odd shortcut branches. Its states are $T^j n=3^j2^{k-j}-1$ for $0\le j\le k$, all exceeding 1. Also $T^j n\ge(3/2)^j n$. Starting at time zero, apply the assumed descent witnesses successively until the accumulated time $j$ first exceeds $k-h$. For $k>h$, each jump starts at a time at most $k-h$ and the final time satisfies $k-h<j\le k$. Strict decreases give $V(T^j n)<V(n)$. Yet

$$V(T^j n)-V(n)\ge j\log_2(3/2)-2E>0$$

for sufficiently large $k$. This contradiction excludes every fixed horizon $h$, including one-step strict descent. For the odd-to-odd map the same argument uses the first $k-1$ transitions, for which one halving lands at an odd state. The increasing-run identity also appears in [the geometric descent work](https://sci-layer.vercel.app/articles/three-dimensional-collatz-descent).

**H11 (open).** Specify a natural-valued shortcut rank and prove, for every $x>1$, a strictly smaller rank after some positive, possibly seed-dependent number of steps. The proof above addresses bounded logarithmic corrections under a fixed horizon. The general seed-dependent rank problem remains open.

The Lean obstruction covers chaining local descent witnesses on a finite trace valued in a preorder. The growing Collatz trace and its logarithmic estimate give the specialization. [Left to Solve PR #278106, checked revision](https://github.com/lefttosolve2/open-math-agents/pull/278106/commits/1463adbc54cd37a39439412615693e148c88ef78) · [LemmaPilot PR #22](https://github.com/ilakkmanoharan/LemmaPilot/pull/22)

### 7. R12. The criterion for a designated cycle

Let $f:X\to X$ be a self-map and $C_\ast\subseteq X$ its designated cycle. The argument also works for any forward-invariant target subset. The following are equivalent:

1. Every $x\in X$ has $f^k(x)\in C_\ast$ for some $k\ge0$.
2. There is $r:X\to\mathbb N$ such that $r(f^k(x))<r(x)$ for some $k>0$ whenever $x\notin C_\ast$.
3. There is $r:X\to\mathbb N$ such that $r(f(x))<r(x)$ whenever $x\notin C_\ast$.

For $2\Rightarrow1$, if an avoiding seed exists, choose one with minimum rank among the seeds that avoid the target forever. Its future states also avoid, contradicting the stated rank drop. The implication $3\Rightarrow2$ takes $k=1$. For $1\Rightarrow3$, take the least hitting time of $C_\ast$. For an outside point with least hitting time $k>0$, its successor has least hitting time $k-1$ by the composition of iterates. This existence characterization gives a certificate form. Using the hitting time itself requires the hitting property first.

For a map on positive integers, the particular choice $r(x)=x$ reduces the task to finding, from every start outside the cycle, either a visit to the cycle or a smaller positive iterate. If universal entry holds this disjunction follows by entry. Conversely, the least-value argument applies to a hypothetical orbit avoiding the cycle. This is the numerical descent criterion in [the 29-map catalogue](https://sci-layer.vercel.app/articles/twenty-nine-fractal-cycle-conjectures). The ordinary rank implication has a prior Lean check [in the SciLayer evidence](https://github.com/ilakkmanoharan/SciLayer/blob/30ad49506e271e829aeccd7b0f6080248d192d9e/content/articles/collatz-geometric-descent-research-note/GeometricDescent.lean). Each of [the 59 exact maps](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) preserves positivity and has its own verified designated cycle. The criterion applies to the entire catalogue one map at a time.

**H12 (open).** For each of the 59 positive-integer maps, give a natural-valued rank with a strict eventual decrease at every point outside its own designated cycle. A rank for one map proves entry for that map.

### 8. Evidence and status

The companion files were checked in GitHub Codespaces with Lean 4.33.1 and Mathlib revision `0df444a360eaa60ab8c11dca51a86af692955474`. Run `lake env lean` from that Mathlib environment with the path to each source file. The accompanying `Formal/AXIOMS.txt` gives the exact kernel output. The following declarations are in namespace `CollatzRoadmap`, except the counting declarations in `CollatzSurplus` and the transport declarations in `CollatzStoppedTransport`.

- `eventually_gt_of_injective` and `prefix_has_large_value` check the finite counting bounds with `propext`, `Classical.choice`, and `Quot.sound`.
- `not_injective_of_power_bound` and `not_injective_of_cofinal_ratio_bound` check the repetition criteria with `propext`, `Classical.choice`, and `Quot.sound`.
- `affine_of_realizesWord` checks affine composition with `propext`.
- `positive_cycle_denominator` checks positivity and the product equality for a realized nonempty cycle with `propext`, `Classical.choice`, and `Quot.sound`.
- `covered_iff_bounded_hit` checks that bounded reverse coverage agrees with bounded forward entry, using `propext` and `Quot.sound`.
- `ordinary_predecessors` and `shortcut_predecessors` check the two formulas with `propext`, `Classical.choice`, and `Quot.sound`.
- `finite_prefix_hitting_time` uses `propext` and `Quot.sound`. The conditional transport interface `arbitrarily_small_mass_iff_all_hit` uses `propext`, `Classical.choice`, and `Quot.sound`.
- `last_window_of_bounded_descent` and `no_bounded_descent_of_high_final_window` check the finite trace argument with `propext` and `Quot.sound`.
- `hits_of_eventual_rank_descent` checks the forward implication and `one_step_rank_of_hits` constructs a rank from universal entry. Both use `propext`, `Classical.choice`, and `Quot.sound`.
- `hits_iff_eventual_rank_descent` combines the implications for any deterministic map and target with `propext`, `Classical.choice`, and `Quot.sound`.

The odd cycle-word converse, the realization of the abstract transport assumptions by the stopped map, and the real-valued estimate for logarithmic potentials are paper proofs. The prior correction theorem checks a finite sorted-list product and its lower envelope. H7 through H12 remain open. R7 and R8 concern separate obligations in the registered boundedness-and-cycle-exclusion reduction of the classical conjecture.

**AI assistance.** OpenAI Codex assisted with analyzing the source discussion, deriving the arguments, reviewing prior work, and drafting the manuscript. This manuscript was predominantly drafted with AI assistance.

# Generalized dynamics and the exact 59-map atlas

On positive integers the classical update is $n/2$ for even $n$ and $3n+1$ for odd $n$. Its conjecture asserts that every seed reaches 1, after which the orbit repeats $1,4,2$. In a residue-affine generalization, choose $m\ge2$, write $n=mq+r$ with $0\le r<m$, and define

$$T(n)=a_rq+b_r.$$

For each catalogue entry the conjecture is $\forall n\ge1\ \exists k\ge0\quad T^k(n)\in C$, where $C=(c_0,\ldots,c_{\ell-1})$ is the listed cycle in forward order and $T(c_{\ell-1})=c_0$. When $1\in C$, universal entry is equivalent to universal hitting of 1. When $1\notin C$, every member of $C$ has a forward orbit omitting 1, so universal hitting of 1 is false for that rule. The open assertion concerns whether every other seed reaches the cycle.

Entries 1–29 retain the numbering and exact functions of the [earlier preprint](https://sci-layer.vercel.app/articles/twenty-nine-fractal-cycle-conjectures), which uses fractal constructions to motivate branch counts. Entries 30–59 complete the follow-up catalogue. These rules take coefficients from corner addresses, adjacency degrees, turn levels, or letters of substitution words. The earlier [six LemmaPilot experiments](https://ilakk-manoharan.vercel.app/projects/lemmapilot/collatz-conjecture#six-experimental-cycle-conjectures) are a separate comparison set. Each of the nine reported parameter values in each infinite family is counted once. The associated book, [*Collatz and the Shape of a Loop*](https://ilakk-manoharan.vercel.app/books/collatz-and-the-shape-of-a-loop.html), develops the geometric motivation and the distinction between visual patterns and descent proofs.

The arithmetic is in the generalized Syracuse tradition of [Matthews and Watts](https://doi.org/10.4064/aa-43-2-167-175). [Lagarias](https://arxiv.org/abs/2111.02635) surveys the classical problem and research on its dynamics. The distinctness claim here concerns the exact functions in the catalogue. Wider priority remains unestablished.

## 2. A common proof and verification framework

**Positive inputs and cycle certificates.** All listed multipliers are positive, $b_0=0$, and $b_r>0$ at every nonzero residue. For a positive multiple of $m$, the quotient is at least one. In other residues the offset alone is positive. Thus all maps preserve positive integers. Substitution verifies each directed edge of a designated cycle. Its entries are positive and pairwise distinct, so its length is its least period.

**Distinct exact functions.** For two descriptions with moduli $m$ and $m'$, put $M=\operatorname{lcm}(m,m')$. On every progression with step $M$ both updates are affine in the progression index. Agreement at $r$ and $r+M$ for $1\le r\le M$ would imply equality on all positive integers. The audit uses this finite criterion. A quick hand test is the slope at common multiples, $a_0/m$. The Vicsek cross has $3/5$ there, while the Vicsek corners and center has $10/9$. The Pascal rule shares $10/9$ at zero with the latter and differs at input 1.

**Affine itineraries.** Define $c_r=mb_r-ra_r$, so $T(n)=(a_rn+c_r)/m$ on residue $r$. A prescribed word has $T^j(n)=(A_jn+B_j)/D_j$ at each prefix, beginning at $(A_0,B_0,D_0)=(1,0,1)$. Appending $r$ produces

$$
(A_{j+1},B_{j+1},D_{j+1})=(a_rA_j,\ a_rB_j+c_rD_j,\ mD_j).
$$

The word is admissible exactly when $A_jn+B_j\equiv D_jr_j\pmod{mD_j}$ for every position $j$. By induction the congruences also certify integrality along the intermediate steps. A period of length $P$ must satisfy $(D_P-A_P)n=B_P$. If $D_P\ne A_P$, the candidate is unique and can be checked for positivity, integrality, and the specified residues. If the two slopes coincide, $B_P$ and admissibility determine whether the return is impossible or the affine expression is the identity on an admissible set.

When every $a_r$ is coprime to $m$, a word of length $k$ occupies exactly one residue class modulo $m^k$. To extend a class, advance its initial value by $m^k$. The $k$-th iterate shifts by $A_k$, which permutes residues modulo $m$. Induction gives the full refinement. The congruence test also applies to nonunit coefficients, which occur in the Hilbert octant rule.

**First descent.** Universal entry into $C$ is equivalent to the assertion that every positive seed outside $C$ has an iterate either in $C$ or strictly smaller than its starting value. For sufficiency, a least positive counterexample could neither enter $C$ nor descend to a smaller counterexample. For a fixed word of length $k$, the descent condition is $(A_k-D_k)n+B_k<0$.

## 3. The new constructions

### 3.1. Two families

**Deleted cells from the carpet to the sponge (34–42).** For $d\ge2$ let $m=3^d$, $h=(m-1)/2$, and let $H_d$ be the padded ternary addresses with at least two digits equal to 1. Set $T(n)=q$ at zero, $T(n)=(m+1)q+r+1$ on $H_d$, and $T(n)=q+h$ elsewhere. This uses the omitted cells of the [Sierpiński carpet and Menger sponge](https://www.lactamme.polytechnique.fr/descripteurs/CantorSet_SierpinskiCarpet_MengerSponge.01.Ang.html) for $d=2,3$. The center $h$ has address $11\cdots1$. The first address at least $h$ with at most one occurrence of 1 is $12\,00\cdots0$, or $5\cdot3^{d-2}$. Every intervening branch increments by one, and the endpoint returns to $h$. The cycle length is $(3^{d-2}+3)/2$. In particular the first two cases cycle through $4,5$ and $13,14,15$. The count of depth-$k$ all-growing classes is $\bigl(3^d-2^d-d2^{d-1}\bigr)^k$.

**Thue–Morse (43–51).** For $d\ge2$ let $m=2^d$, expand by $(m+1)q+r+1$ on addresses with odd binary digit sum, divide by $m$ at zero, and take $q+1$ at other addresses. The target is $1,2,3$ at every depth. Appending the complement of a mask gives the mask at twice the resolution. Half the addresses expand, so $(m/2)^k$ of the $m^k$ classes expand for their first $k$ steps. [Allouche and Shallit](https://cs.uwaterloo.ca/~shallit/Papers/ubiq15.pdf)

### 3.2. Four initial individual rules

**Hilbert octants (30).** In the pattern of earlier entry 13, use eight octants in place of four subsquares. Residue 1 uses $9q+3$, residue 0 uses $q$, and the other residues round up to $8(q+1)$. The target is $1,3,8$. [Haverkort on three-dimensional Hilbert traversals](https://arxiv.org/abs/1610.00155)

**Vicsek corners and center (31).** Write a $3\times3$ address as $3i+j$. The four corners and center at $0,2,4,6,8$ receive slope $10/9$. The side-center cells use $q+1+i+j$. The six-cycle is $2,4,6,8,10,3$. [Vicsek geometry](https://ems.press/content/serial-article-files/47703)

**Cantor endpoints (32).** The retained ternary digits 0 and 2 use $\lceil4n/3\rceil$, and the middle digit uses $q+2$. The target is $3,4$. Universal entry would force every positive orbit to reach residue 1, settling the [Dubickas–Mossinghoff $4/3$ problem](https://doi.org/10.1090/S0025-5718-09-02211-X), where iteration stops at residue 1. The present rule supplies an update at that stop. In $\mathbb Z_3$ the indefinitely growing set is the attractor of the inverse maps $x\mapsto3x/4$ and $x\mapsto(3x-1)/4$. Each contracts the 3-adic distance by $1/3$ and their images are disjoint in residues 0 and 2. The dimension is $\log 2/\log 3$. The arithmetic question asks whether this set meets the positive ordinary integers.

**Binary Sierpiński triangle (33).** For the binary quadrant address $r=2i+j$, the removed quadrant $(1,1)$ is the expanding branch of slope $5/4$. The target $1,2,3,4$ follows from the offsets. On residue 3, $T(n)+1=5(n+1)/4$, so $4^k-1$ gives $k$ successive expanding steps for $k\ge2$. [Discrete Sierpiński patterns](https://arxiv.org/abs/0901.3189)

### 3.3. Carpets, words and folds (52–55)

**Bedford–McMullen carpet.** The retained cells of a two-column, three-row grid are the left column and the lower-right cell. Their addresses $r=x+2y$ are $\{0,1,2,4\}$. Take $\lceil7n/6\rceil$ there and $\lceil n/6\rceil$ elsewhere. The target is $1,2,3$. [Fraser](https://arxiv.org/abs/2008.10555)

**Pascal triangle modulo 3.** Write $r=3i+j$, let $p_r=\binom{i}{j}\bmod3$ with $\binom{i}{j}=0$ for $j>i$, and set $a_r=1+9p_r$. At zero set $b_r=0$. Elsewhere use $b_r=3$ when $p_r=0$ and $b_r=\lfloor a_rr/9\rfloor+1$ otherwise. The target is $3,4,5$. There are five branches of slope $10/9$ and one of slope $19/9$. Precisely $\binom{k}{j}5^{k-j}$ classes modulo $9^k$ have $k$ growing steps with $j$ visits to the steeper branch. On residue 7, $x=5n+1$ goes to $19x/9$. Taking $x=9^ku$, with $u=1$ for even $k$ and $u=4$ for odd $k$, produces a positive seed with $k$ successive steep steps. Lucas's theorem supplies the recursive Pascal pattern. [Meštrović](https://arxiv.org/abs/1409.3820)

**Fibonacci-word curve.** Repeated substitution $0\mapsto01,\ 1\mapsto0$ gives the word $0100101001001$. Grow on the $1$ positions by $14q+r+1$, use $q$ at zero and $q+1$ elsewhere. The target is $1,2$. [Ramírez, Rubiano and de Castro](https://arxiv.org/abs/1212.1368)

**Paperfolding dragon.** Indexing the first 15 paperfolding turns from 1 gives expanding positions $\{1,2,4,5,8,9,10,13\}$. They use $17q+r+1$, the zero branch uses $q$, and the others use $q+8$. The target is $8,9,10,11$. [Paperfolding sequence](https://oeis.org/A014577) · [Dragon curve](https://mathworld.wolfram.com/DragonCurve.html)

The growing branches of the Bedford–McMullen, Fibonacci-word and paperfolding maps use $\lceil(m+1)n/m\rceil$. Eventual exit from their growing addresses fits the restricted approximate-multiplication framework of Dubickas and Mossinghoff. Universal entry for the completed maps further concerns the behavior following exit.

### 3.4. Adjacency, substitution and turns (56–59)

**Vicsek cross adjacency.** Put address 2 at the center and the other addresses on the arms. The edge-sharing graph gives $a_r=1+2\deg(r)$, hence 9 at the center and 3 on the arms. Use $b_0=0$ and $b_r=\max(2,\lceil a_rr/5\rceil)$ elsewhere. The target is $2,4,3$. [Lau, Luo and Rao, Figure 1](https://arxiv.org/pdf/1206.4826#page=13)

**Tribonacci–Rauzy.** The substitution $0\mapsto01,\ 1\mapsto02,\ 2\mapsto0$ gives $0102010$. At address $r$ set $a_r=1+7w_r$, where $w_r$ is the letter there. Use $b_0=0$, $b_r=3$ for other zero letters, and $b_r=\lceil a_rr/7\rceil$ elsewhere. The target is $1,2,3,7$. The two nonzero letters give slopes $8/7$ and $15/7$. [Messaoudi](https://jtnb.centre-mersenne.org/articles/10.5802/jtnb.223/)

**Sierpiński tetrahedron.** Normalize the vertices to $0,e_1,e_2,e_3$. The half-size copies occupy binary cube addresses $0,1,2,4$. For an address with $h$ ones, choose coefficient 1 when $h\le1$, and $1+8(h-1)$ when $h\ge2$. Use $b_0=0$, offset 3 on other retained addresses, and $\lfloor a_rr/8\rfloor+1$ on omitted addresses. The target is $3,4$. [Tsuiki](https://www.i.h.kyoto-u.ac.jp/users/tsuiki/icube/fractal/S-fractal-e.html)

**Koch turns at two scales.** In the second-stage Koch polygon, the earlier $-120^\circ$ turn is at junction 8 and the new $-120^\circ$ turns are at $2,6,10,14$. Take $h_8=2$ and $h_r=1$ at the four new turns. These addresses use $(1+16h_r)q+h_rr+1$. Use $q$ at zero and $q+8$ elsewhere. The target is $8,17,9$. [Koch construction](https://mathworld.wolfram.com/KochSnowflake.html)

## 4. Two exact block arguments

### 4.1. A proved initial basin for Hilbert octants

Let $x=n+15=8^ku$, where $8\nmid u$, and let $s=u\bmod8$, so $1\le s\le7$. While $8\mid x$ the residue is 1 and the shifted state is multiplied by $9/8$. After $k$ such steps the shifted value is $9^ku$, congruent to $s$ modulo 8. For $s=7$ the unshifted value is divisible by 8. Otherwise it rounds up by $7-s$. The subsequent division gives the common shifted return

$$x'=\frac{9^ku+112-s}{8}.$$

For $k=0$ the unshifted return is $q$ or $q+1$, and it decreases every seed outside the target. For $k=1$, positivity gives $u\ge2$. The value $u=2$ corresponds to the cycle member 1. If $u\ge3$ then $55u>112-s$, so the block descends. For $k=2$, $8^3-9^2=431>111$. For $3\le k\le17$, the inequality $2\cdot9^{17}<15\cdot8^{17}$ gives $8^{k+1}-9^k>8^k/2\ge256>111$. Thus every seed outside the target with $k\le17$ descends at the block return.

For $1\le n<8^{18}-15$ one has $k<18$. Strong induction proves entry into $1,3,8$ for the entire interval. At $n=8^{18}-15$ the first block instead grows, since $9^{18}>8^{19}$. Exact computation separately finds cycle entry from that boundary seed after 55 ordinary steps.

### 4.2. The first Vicsek cross block increases

Use $x=2n+1$. The center branch, equivalent to $5\mid x$, updates it by $x\mapsto9x/5$. A positive shifted value therefore has a finite initial center run whose length is its 5-adic valuation. On every other residue the shifted update is $(3x+2c_r+2)/5$ with $c_r\ge0$. After $k\ge1$ center visits and the next contracting branch, the shifted ratio exceeds $(3/5)(9/5)^k\ge27/25$. Every such block ends above its starting value. First descent from the center has to use later branches. The start $(5^k-1)/2$ gives $k$ center visits. For Tribonacci–Rauzy, $2T(n)+1=15(2n+1)/7$ on residue 3 gives $k$ steep steps from $(7^k-1)/2$.

## 5. What the computations exclude

**Seed interval.** The exact-integer audit records one million starts per rule. It traces a seed to the listed cycle or to a previously verified tail and computes the distance by reversing the newly visited path. A repeat outside the target or halted calculation is a failure. The maximum first-entry time over that interval is reported with the smallest seed achieving it.

**Competing periods.** The cutoffs for the original 29 come from the cited source audits. In the follow-up computations the initial basin forces every competing cycle state to be at least $N=1{,}000{,}001$. With nonnegative offsets $c_r$ and unit multipliers, the product of affine slopes on a positive cycle is strictly below one. For $n\ge N$, $T(n)/n\le(a_rN+c_r)/(mN)$. First restrict the eligible counts of branch coefficients by the slope product, then bound the product of those step ratios. An upper bound below one excludes that period. The three-slope method was used for Pascal, Tribonacci–Rauzy, the tetrahedron and Koch. For Hilbert octants the corresponding comparison uses the block recurrence and the larger analytic lower bound on a competing state. The reported cutoffs are inclusive. They stop at the first inconclusive comparison or the chosen cap.

Longer competing cycles and nonperiodic orbits remain open in the universal problems. A single positive seed that never reaches its designated cycle would refute the corresponding conjecture.

## 6. Lean formalization and reproduction

The accompanying module **Fractal59.lean** was checked in GitHub Codespaces with **Lean 4.33.1**, commit **819816b2e0a3bf405af45ae5c7af2491d8f5bee6**. Its definitions conjecture01 through conjecture59 encode the universal targets. Two parameterized definitions express the corresponding family conjectures.

| Lean declaration in namespace Fractal59 | Scope |
|---|---|
| catalogue_size and catalogue_positive | The catalogue has 59 entries and each update preserves positive integers. |
| catalogue_cycleCertificate and catalogue_leastPeriod | All listed cycles have positive, distinct states, the specified iteration order, and the displayed least periods. |
| rule30_certificate through rule59_certificate | Individual cycle certificates for all 30 follow-up rules. |
| catalogue_exact_distinct | Any two rules in the catalogue differ at a positive input. |
| catalogue_containsOne_count and catalogue_omitsOne_count | The exact counts are 29 and 30, respectively. |
| catalogue_omitsOne_nonhitter | A rule whose designated cycle omits 1 has a positive seed that never hits 1. |
| vicsekCross_growth_then_contract | An initial expanding center run followed by a contracting branch ends strictly above its positive starting seed. |

The finite catalogue certificates use Lean's native decision procedure with a compiler-generated axiom and the logical dependencies reported in the bundled axiom file. In particular, the 30 named individual cycle certificates report propext, Quot.sound, and catalogue_cycle_check._native.native_decide.ax_1_1. The Vicsek theorem reports propext and Quot.sound. The finite Hilbert basin proof above is a paper derivation. No universal-cycle-entry axiom is assumed.

The archive includes the exact coefficients, ordered cycles, per-rule audit results, the checker, Lean source and kernel axiom report. Reproduce in a Codespace with the recorded toolchain. The universal statements are definitions of the conjectures. The million-start audit is an exact Python calculation recorded separately from the Lean declarations. A Left to Solve proposal requests registration of a conjecture. Checker acceptance and proof status are separate.

## Numbered rules, ordered cycles, and verification limits

The coefficient arrays start at residue zero. A cycle closes from its final term to the first. Closed expressions for the long families give every coefficient and cycle term. The exact JSON contains the uncompressed arrays and individual audits. [Published rules](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/maps.json) · [Pinned audit](https://github.com/ilakkmanoharan/SciLayer/tree/ce7bda42ac3a58215bc873d59582a1e3433f8ed6/content/articles/fifty-nine-fractal-cycle-entry-conjectures/orbit-audit.json) · [Lean source and axiom report](https://github.com/ilakkmanoharan/SciLayer/tree/ce7bda42ac3a58215bc873d59582a1e3433f8ed6/content/articles/fifty-nine-fractal-cycle-entry-conjectures/Formal) · [Version 1 Zenodo archive](https://doi.org/10.5281/zenodo.25134345)

### Map 01. Ternary seven-cycle

Modulus 3. The designated cycle omits 1 and has least period 7. Multipliers (1, 4, 4). Offsets (0, 4, 3). Ordered cycle (4, 8, 11, 15, 5, 7, 12).

The finite entry audit covered seeds 1 through 1,000,000. Its latest first entry took 278 steps, first attained at seed 919,758. The recorded calculation excludes competing positive cycles through period 12, inclusive. The universal entry hypothesis remains open. [Left to Solve proposal #241198](https://github.com/lefttosolve2/open-math-agents/pull/241198) · [Earlier paper](https://sci-layer.vercel.app/articles/collatz-curvature-and-ternary-seven-cycle) · [Zenodo archive](https://doi.org/10.5281/zenodo.25014267)

### Map 02. Sierpiński triangle

Modulus 3. The designated cycle omits 1 and has least period 3. Multipliers (1, 4, 1). Offsets (0, 4, 3). Ordered cycle (4, 8, 5).

The finite entry audit covered seeds 1 through 1,000,000. Its latest first entry took 47 steps, first attained at seed 610,165. The recorded calculation excludes competing positive cycles through period 6, inclusive. The universal entry hypothesis remains open. [Left to Solve proposal #241598](https://github.com/lefttosolve2/open-math-agents/pull/241598) · [Earlier paper](https://sci-layer.vercel.app/articles/seven-fractal-inspired-collatz-maps) · [Zenodo archive](https://doi.org/10.5281/zenodo.25025064)

### Map 03. Koch curve

Modulus 4. The designated cycle omits 1 and has least period 3. Multipliers (1, 1, 7, 5). Offsets (0, 3, 4, 7). Ordered cycle (3, 7, 12).

The finite entry audit covered seeds 1 through 1,000,000. Its latest first entry took 120 steps, first attained at seed 912,634. The recorded calculation excludes competing positive cycles through period 6, inclusive. The universal entry hypothesis remains open. [Left to Solve proposal #241599](https://github.com/lefttosolve2/open-math-agents/pull/241599) · [Earlier paper](https://sci-layer.vercel.app/articles/seven-fractal-inspired-collatz-maps) · [Zenodo archive](https://doi.org/10.5281/zenodo.25025064)

### Map 04. Cantor dust

Modulus 4. The designated cycle contains 1 and has least period 9. Multipliers (1, 1, 5, 5). Offsets (0, 2, 6, 8). Ordered cycle (1, 2, 6, 11, 18, 26, 36, 9, 4).

The finite entry audit covered seeds 1 through 1,000,000. Its latest first entry took 66 steps, first attained at seed 633,755. The recorded calculation excludes competing positive cycles through period 6, inclusive. The universal entry hypothesis remains open. [Left to Solve proposal #241600](https://github.com/lefttosolve2/open-math-agents/pull/241600) · [Earlier paper](https://sci-layer.vercel.app/articles/seven-fractal-inspired-collatz-maps) · [Zenodo archive](https://doi.org/10.5281/zenodo.25025064)

### Map 05. Vicsek fractal

Modulus 5. The designated cycle contains 1 and has least period 13. Multipliers (1, 7, 8, 9, 1). Offsets (0, 6, 9, 8, 5). Ordered cycle (1, 6, 13, 26, 41, 62, 105, 21, 34, 11, 20, 4, 5).

The finite entry audit covered seeds 1 through 1,000,000. Its latest first entry took 159 steps, first attained at seed 982,716. The recorded calculation excludes competing positive cycles through period 6, inclusive. The universal entry hypothesis remains open. [Left to Solve proposal #241601](https://github.com/lefttosolve2/open-math-agents/pull/241601) · [Earlier paper](https://sci-layer.vercel.app/articles/seven-fractal-inspired-collatz-maps) · [Zenodo archive](https://doi.org/10.5281/zenodo.25025064)

### Map 06. Hexaflake

Modulus 7. The designated cycle contains 1 and has least period 5. Multipliers (1, 11, 1, 2, 8, 8, 5). Offsets (0, 2, 6, 5, 12, 6, 9). Ordered cycle (1, 2, 6, 9, 7).

The finite entry audit covered seeds 1 through 1,000,000. Its latest first entry took 64 steps, first attained at seed 960,453. The recorded calculation excludes competing positive cycles through period 6, inclusive. The universal entry hypothesis remains open. [Left to Solve proposal #241603](https://github.com/lefttosolve2/open-math-agents/pull/241603) · [Earlier paper](https://sci-layer.vercel.app/articles/seven-fractal-inspired-collatz-maps) · [Zenodo archive](https://doi.org/10.5281/zenodo.25025064)

### Map 07. Sierpiński carpet

Modulus 8. The designated cycle contains 1 and has least period 5. Multipliers (1, 3, 1, 1, 11, 9, 5, 5). Offsets (0, 7, 5, 7, 6, 6, 8, 5). Ordered cycle (1, 7, 5, 6, 8).

The finite entry audit covered seeds 1 through 1,000,000. Its latest first entry took 39 steps, first attained at seed 698,204. The recorded calculation excludes competing positive cycles through period 6, inclusive. The universal entry hypothesis remains open. [Left to Solve proposal #241604](https://github.com/lefttosolve2/open-math-agents/pull/241604) · [Earlier paper](https://sci-layer.vercel.app/articles/seven-fractal-inspired-collatz-maps) · [Zenodo archive](https://doi.org/10.5281/zenodo.25025064)

### Map 08. Three-of-four Cantor product

Modulus 9. The designated cycle omits 1 and has least period 10. Multipliers (1, 2, 17, 2, 7, 10, 11, 16, 1). Offsets (0, 3, 5, 6, 9, 7, 13, 14, 5). Ordered cycle (5, 7, 14, 17, 6, 13, 16, 30, 12, 8).

The finite entry audit covered seeds 1 through 1,000,000. Its latest first entry took 75 steps, first attained at seed 956,383. The recorded calculation excludes competing positive cycles through period 6, inclusive. The universal entry hypothesis remains open. [Left to Solve proposal #241606](https://github.com/lefttosolve2/open-math-agents/pull/241606) · [Earlier paper](https://sci-layer.vercel.app/articles/seven-fractal-inspired-collatz-maps) · [Zenodo archive](https://doi.org/10.5281/zenodo.25025064)

### Map 09. Pentaflake

Modulus 6. The designated cycle contains 1 and has least period 5. Multipliers (1, 4, 7, 2, 3, 7). Offsets (0, 16, 5, 8, 3, 10). Ordered cycle (1, 16, 9, 10, 6).

The finite entry audit covered seeds 1 through 1,000,000. Its latest first entry took 48 steps, first attained at seed 632,822. The recorded calculation excludes competing positive cycles through period 4, inclusive. The universal entry hypothesis remains open. [Left to Solve proposal #241983](https://github.com/lefttosolve2/open-math-agents/pull/241983) · [Earlier paper](https://sci-layer.vercel.app/articles/three-fractal-inspired-collatz-maps) · [Zenodo archive](https://doi.org/10.5281/zenodo.25027285)

### Map 10. Gosper curve

Modulus 7. The designated cycle omits 1 and has least period 7. Multipliers (1, 2, 2, 1, 10, 5, 13). Offsets (0, 15, 15, 14, 19, 12, 1). Ordered cycle (2, 15, 19, 22, 21, 3, 14).

The finite entry audit covered seeds 1 through 1,000,000. Its latest first entry took 50 steps, first attained at seed 381,128. The recorded calculation excludes competing positive cycles through period 4, inclusive. The universal entry hypothesis remains open. [Left to Solve proposal #241984](https://github.com/lefttosolve2/open-math-agents/pull/241984) · [Earlier paper](https://sci-layer.vercel.app/articles/three-fractal-inspired-collatz-maps) · [Zenodo archive](https://doi.org/10.5281/zenodo.25027285)

### Map 11. Menger sponge

Modulus 20. The designated cycle omits 1 and has least period 6. Multipliers (1, 9, 31, 13, 32, 39, 6, 13, 7, 23, 1, 6, 16, 7, 39, 15, 3, 8, 7, 15). Offsets (0, 18, 14, 8, 26, 33, 54, 53, 43, 10, 52, 13, 6, 58, 8, 46, 48, 37, 25, 21). Ordered cycle (46, 66, 72, 54, 86, 78).

The finite entry audit covered seeds 1 through 1,000,000. Its latest first entry took 60 steps, first attained at seed 829,163. The recorded calculation excludes competing positive cycles through period 4, inclusive. The universal entry hypothesis remains open. [Left to Solve proposal #241985](https://github.com/lefttosolve2/open-math-agents/pull/241985) · [Earlier paper](https://sci-layer.vercel.app/articles/three-fractal-inspired-collatz-maps) · [Zenodo archive](https://doi.org/10.5281/zenodo.25027285)

### Map 12. Terdragon

Modulus 3. The designated cycle contains 1 and has least period 4. Multipliers (1, 4, 3). Offsets (0, 6, 3). Ordered cycle (1, 6, 2, 3).

The finite entry audit covered seeds 1 through 1,000,000. Its latest first entry took 58 steps, first attained at seed 949,669. The recorded calculation excludes competing positive cycles through period 6, inclusive. The universal entry hypothesis remains open. [Left to Solve proposal #242554](https://github.com/lefttosolve2/open-math-agents/pull/242554) · [Zenodo archive](https://doi.org/10.5281/zenodo.25028717)

### Map 13. Hilbert curve

Modulus 4. The designated cycle contains 1 and has least period 3. Multipliers (1, 5, 4, 4). Offsets (0, 3, 4, 4). Ordered cycle (1, 3, 4).

The finite entry audit covered seeds 1 through 1,000,000. Its latest first entry took 40 steps, first attained at seed 397,305. The recorded calculation excludes competing positive cycles through period 6, inclusive. The universal entry hypothesis remains open. [Left to Solve proposal #242558](https://github.com/lefttosolve2/open-math-agents/pull/242558) · [Zenodo archive](https://doi.org/10.5281/zenodo.25028717)

### Map 14. Sierpiński pentagon

Modulus 5. The designated cycle omits 1 and has least period 3. Multipliers (1, 9, 3, 3, 1). Offsets (0, 8, 7, 4, 9). Ordered cycle (2, 7, 10).

The finite entry audit covered seeds 1 through 1,000,000. Its latest first entry took 52 steps, first attained at seed 706,836. The recorded calculation excludes competing positive cycles through period 6, inclusive. The universal entry hypothesis remains open. [Left to Solve proposal #242559](https://github.com/lefttosolve2/open-math-agents/pull/242559) · [Zenodo archive](https://doi.org/10.5281/zenodo.25028717)

### Map 15. Sierpiński hexagon

Modulus 6. The designated cycle omits 1 and has least period 11. Multipliers (1, 4, 2, 11, 1, 6). Offsets (0, 8, 9, 4, 6, 1). Ordered cycle (2, 9, 15, 26, 17, 13, 16, 8, 11, 7, 12).

The finite entry audit covered seeds 1 through 1,000,000. Its latest first entry took 38 steps, first attained at seed 667,701. The recorded calculation excludes competing positive cycles through period 6, inclusive. The universal entry hypothesis remains open. [Left to Solve proposal #242562](https://github.com/lefttosolve2/open-math-agents/pull/242562) · [Zenodo archive](https://doi.org/10.5281/zenodo.25028717)

### Map 16. Minkowski sausage

Modulus 8. The designated cycle contains 1 and has least period 8. Multipliers (1, 2, 1, 8, 1, 4, 3, 15). Offsets (0, 4, 15, 2, 3, 10, 2, 3). Ordered cycle (1, 4, 3, 2, 15, 18, 17, 8).

The finite entry audit covered seeds 1 through 1,000,000. Its latest first entry took 29 steps, first attained at seed 433,703. The recorded calculation excludes competing positive cycles through period 6, inclusive. The universal entry hypothesis remains open. [Left to Solve proposal #242564](https://github.com/lefttosolve2/open-math-agents/pull/242564) · [Zenodo archive](https://doi.org/10.5281/zenodo.25028717)

### Map 17. Two-by-five Cantor product

Modulus 10. The designated cycle omits 1 and has least period 3. Multipliers (1, 13, 10, 8, 4, 1, 6, 4, 8, 1). Offsets (0, 17, 16, 1, 20, 9, 17, 12, 11, 14). Ordered cycle (16, 23, 17).

The finite entry audit covered seeds 1 through 1,000,000. Its latest first entry took 38 steps, first attained at seed 865,378. The recorded calculation excludes competing positive cycles through period 6, inclusive. The universal entry hypothesis remains open. [Left to Solve proposal #242568](https://github.com/lefttosolve2/open-math-agents/pull/242568) · [Zenodo archive](https://doi.org/10.5281/zenodo.25028717)

### Map 18. Three-by-four Cantor product

Modulus 12. The designated cycle contains 1 and has least period 8. Multipliers (1, 1, 8, 12, 17, 5, 4, 3, 10, 5, 1, 5). Offsets (0, 9, 1, 1, 8, 16, 3, 5, 17, 8, 3, 1). Ordered cycle (1, 9, 8, 17, 21, 13, 10, 3).

The finite entry audit covered seeds 1 through 1,000,000. Its latest first entry took 25 steps, first attained at seed 860,116. The recorded calculation excludes competing positive cycles through period 6, inclusive. The universal entry hypothesis remains open. [Left to Solve proposal #242570](https://github.com/lefttosolve2/open-math-agents/pull/242570) · [Zenodo archive](https://doi.org/10.5281/zenodo.25028717)

### Map 19. Four-by-five Cantor product

Modulus 20. The designated cycle omits 1 and has least period 5. Multipliers (1, 8, 14, 10, 23, 1, 9, 3, 13, 6, 1, 12, 20, 15, 9, 13, 5, 5, 6, 17). Offsets (0, 16, 33, 11, 36, 14, 7, 39, 26, 14, 17, 32, 4, 9, 31, 38, 35, 14, 23, 15). Ordered cycle (16, 35, 51, 56, 45).

The finite entry audit covered seeds 1 through 1,000,000. Its latest first entry took 44 steps, first attained at seed 756,435. The recorded calculation excludes competing positive cycles through period 6, inclusive. The universal entry hypothesis remains open. [Left to Solve proposal #242571](https://github.com/lefttosolve2/open-math-agents/pull/242571) · [Zenodo archive](https://doi.org/10.5281/zenodo.25028717)

### Map 20. Eleven-of-thirteen Cantor set

Modulus 11. The designated cycle omits 1 and has least period 5. Multipliers (1, 11, 5, 12, 7, 1, 2, 3, 9, 4, 11). Offsets (0, 22, 17, 15, 17, 3, 7, 20, 1, 14, 8). Ordered cycle (3, 15, 24, 27, 5).

The finite entry audit covered seeds 1 through 1,000,000. Its latest first entry took 46 steps, first attained at seed 952,412. The recorded calculation excludes competing positive cycles through period 6, inclusive. The universal entry hypothesis remains open. [Left to Solve proposal #242572](https://github.com/lefttosolve2/open-math-agents/pull/242572) · [Zenodo archive](https://doi.org/10.5281/zenodo.25028717)

### Map 21. Thirteen-of-fifteen Cantor set

Modulus 13. The designated cycle contains 1 and has least period 10. Multipliers (1, 8, 2, 6, 2, 8, 16, 5, 1, 6, 1, 7, 6). Offsets (0, 15, 19, 6, 17, 1, 23, 13, 1, 13, 4, 18, 6). Ordered cycle (1, 15, 21, 2, 19, 39, 3, 6, 23, 5).

The finite entry audit covered seeds 1 through 1,000,000. Its latest first entry took 26 steps, first attained at seed 909,603. The recorded calculation excludes competing positive cycles through period 6, inclusive. The universal entry hypothesis remains open. [Left to Solve proposal #242573](https://github.com/lefttosolve2/open-math-agents/pull/242573) · [Zenodo archive](https://doi.org/10.5281/zenodo.25028717)

### Map 22. Three-by-five Cantor product

Modulus 15. The designated cycle contains 1 and has least period 5. Multipliers (1, 4, 5, 5, 14, 3, 11, 29, 5, 12, 3, 3, 11, 6, 7). Offsets (0, 11, 11, 25, 2, 19, 12, 19, 9, 1, 12, 17, 13, 7, 26). Ordered cycle (1, 11, 17, 16, 15).

The finite entry audit covered seeds 1 through 1,000,000. Its latest first entry took 42 steps, first attained at seed 582,879. The recorded calculation excludes competing positive cycles through period 6, inclusive. The universal entry hypothesis remains open. [Left to Solve proposal #242578](https://github.com/lefttosolve2/open-math-agents/pull/242578) · [Zenodo archive](https://doi.org/10.5281/zenodo.25028717)

### Map 23. Four-by-four Cantor product

Modulus 16. The designated cycle omits 1 and has least period 3. Multipliers (1, 5, 6, 2, 10, 5, 3, 23, 3, 7, 3, 16, 1, 2, 13, 10). Offsets (0, 19, 10, 18, 21, 3, 21, 6, 4, 29, 16, 1, 28, 1, 5, 7). Ordered cycle (4, 21, 8).

The finite entry audit covered seeds 1 through 1,000,000. Its latest first entry took 36 steps, first attained at seed 887,006. The recorded calculation excludes competing positive cycles through period 6, inclusive. The universal entry hypothesis remains open. [Left to Solve proposal #242580](https://github.com/lefttosolve2/open-math-agents/pull/242580) · [Zenodo archive](https://doi.org/10.5281/zenodo.25028717)

### Map 24. Quadratic Koch

Modulus 5. The designated cycle contains 1 and has least period 6. Multipliers (1, 7, 3, 2, 4). Offsets (0, 7, 9, 5, 1). Ordered cycle (1, 7, 12, 15, 3, 5).

The finite entry audit covered seeds 1 through 1,000,000. Its latest first entry took 50 steps, first attained at seed 715,111. The recorded calculation excludes competing positive cycles through period 10, inclusive. The universal entry hypothesis remains open. [Left to Solve proposal #248191](https://github.com/lefttosolve2/open-math-agents/pull/248191) · [Earlier paper](https://sci-layer.vercel.app/articles/quadratic-koch-cycle-entry)

### Map 25. Revised Peano

Modulus 9. The designated cycle omits 1 and has least period 7. Multipliers (1, 11, 5, 4, 7, 2, 8, 5, 4). Offsets (0, 11, 13, 9, 3, 3, 2, 6, 7). Ordered cycle (2, 13, 10, 22, 17, 11, 18).

The finite entry audit covered seeds 1 through 1,000,000. Its latest first entry took 45 steps, first attained at seed 713,463. The recorded calculation excludes competing positive cycles through period 8, inclusive. The universal entry hypothesis remains open. [Left to Solve proposal #248192](https://github.com/lefttosolve2/open-math-agents/pull/248192) · [Earlier paper](https://sci-layer.vercel.app/articles/revised-peano-cycle-entry)

### Map 26. Revised Sierpiński arrowhead

Modulus 3. The designated cycle contains 1 and has least period 3. Multipliers (1, 4, 1). Offsets (0, 9, 1). Ordered cycle (1, 9, 3).

The finite entry audit covered seeds 1 through 1,000,000. Its latest first entry took 57 steps, first attained at seed 933,178. The recorded calculation excludes competing positive cycles through period 16, inclusive. The universal entry hypothesis remains open. [Left to Solve proposal #248223](https://github.com/lefttosolve2/open-math-agents/pull/248223) · [Earlier paper](https://sci-layer.vercel.app/articles/quadratic-koch-cycle-entry) · [Earlier paper](https://sci-layer.vercel.app/articles/collatz-research-survey-and-eight-cycle-conjectures)

### Map 27. 17-of-35 Cantor

Modulus 17. The designated cycle omits 1 and has least period 9. Multipliers (1, 21, 4, 15, 12, 7, 8, 8, 2, 4, 4, 7, 3, 15, 7, 14, 5). Offsets (0, 16, 14, 34, 28, 2, 19, 6, 5, 33, 28, 14, 7, 4, 28, 3, 11). Ordered cycle (18, 37, 64, 49, 31, 35, 58, 30, 19).

The finite entry audit covered seeds 1 through 1,000,000. Its latest first entry took 35 steps, first attained at seed 985,695. The recorded calculation excludes competing positive cycles through period 6, inclusive. The universal entry hypothesis remains open. [Left to Solve proposal #248273](https://github.com/lefttosolve2/open-math-agents/pull/248273) · [Earlier paper](https://sci-layer.vercel.app/articles/17-of-35-cantor-cycle-entry)

### Map 28. 19-of-39 Cantor

Modulus 19. The designated cycle contains 1 and has least period 12. Multipliers (1, 22, 3, 3, 5, 9, 2, 16, 13, 4, 13, 2, 2, 4, 16, 5, 2, 8, 5). Offsets (0, 12, 7, 37, 6, 30, 13, 18, 5, 27, 23, 19, 20, 21, 13, 17, 2, 26, 3). Ordered cycle (1, 12, 20, 34, 22, 40, 13, 21, 10, 23, 11, 19).

The finite entry audit covered seeds 1 through 1,000,000. Its latest first entry took 28 steps, first attained at seed 655,083. The recorded calculation excludes competing positive cycles through period 6, inclusive. The universal entry hypothesis remains open. [Left to Solve proposal #248275](https://github.com/lefttosolve2/open-math-agents/pull/248275) · [Earlier paper](https://sci-layer.vercel.app/articles/19-of-39-cantor-cycle-entry)

### Map 29. 23-of-47 Cantor

Modulus 23. The designated cycle contains 1 and has least period 9. Multipliers (1, 26, 18, 14, 15, 21, 15, 2, 14, 4, 12, 18, 12, 18, 7, 10, 10, 4, 18, 14, 8, 2, 2). Offsets (0, 24, 16, 14, 39, 10, 10, 17, 25, 17, 24, 24, 42, 37, 17, 8, 3, 19, 26, 23, 9, 8, 12). Ordered cycle (1, 24, 50, 69, 3, 14, 17, 19, 23).

The finite entry audit covered seeds 1 through 1,000,000. Its latest first entry took 38 steps, first attained at seed 813,975. The recorded calculation excludes competing positive cycles through period 5, inclusive. The universal entry hypothesis remains open. [Left to Solve proposal #248283](https://github.com/lefttosolve2/open-math-agents/pull/248283) · [Earlier paper](https://sci-layer.vercel.app/articles/23-of-47-cantor-cycle-entry)

### Map 30. Hilbert octant

Modulus 8. The designated cycle contains 1 and has least period 3. Multipliers (1, 9, 8, 8, 8, 8, 8, 8). Offsets (0, 3, 8, 8, 8, 8, 8, 8). Ordered cycle (1, 3, 8).

The finite entry audit covered seeds 1 through 1,000,000. Its latest first entry took 25 steps, first attained at seed 692,569. The recorded calculation excludes competing positive cycles through period 2,000, inclusive. The universal entry hypothesis remains open. [Left to Solve proposal #273327](https://github.com/lefttosolve2/open-math-agents/pull/273327)

### Map 31. Vicsek corners and center

Modulus 9. The designated cycle omits 1 and has least period 6. Multipliers (10, 1, 10, 1, 10, 1, 10, 1, 10). Offsets (0, 2, 4, 2, 6, 4, 8, 4, 10). Ordered cycle (2, 4, 6, 8, 10, 3).

The finite entry audit covered seeds 1 through 1,000,000. Its latest first entry took 43 steps, first attained at seed 343,131. The recorded calculation excludes competing positive cycles through period 1,048, inclusive. The universal entry hypothesis remains open. [Left to Solve proposal #273332](https://github.com/lefttosolve2/open-math-agents/pull/273332)

### Map 32. Ternary Cantor endpoints

Modulus 3. The designated cycle omits 1 and has least period 2. Multipliers (4, 1, 4). Offsets (0, 2, 3). Ordered cycle (3, 4).

The finite entry audit covered seeds 1 through 1,000,000. Its latest first entry took 280 steps, first attained at seed 732,633. The recorded calculation excludes competing positive cycles through period 664, inclusive. The universal entry hypothesis remains open. [Left to Solve proposal #273334](https://github.com/lefttosolve2/open-math-agents/pull/273334)

### Map 33. Binary Sierpinski triangle

Modulus 4. The designated cycle contains 1 and has least period 4. Multipliers (1, 1, 1, 5). Offsets (0, 2, 3, 4). Ordered cycle (1, 2, 3, 4).

The finite entry audit covered seeds 1 through 1,000,000. Its latest first entry took 28 steps, first attained at seed 335,535. The recorded calculation excludes competing positive cycles through period 1,492, inclusive. The universal entry hypothesis remains open. [Left to Solve proposal #273338](https://github.com/lefttosolve2/open-math-agents/pull/273338)

### Map 34. Deleted cells d=2

Modulus 9. The designated cycle omits 1 and has least period 2. The deleted-cell family at $d=2$ gives the two arrays and the inclusive ordered cycle range $4$ through $5$.

The finite entry audit covered seeds 1 through 1,000,000. Its latest first entry took 15 steps, first attained at seed 216,508. The recorded calculation excludes competing positive cycles through period 1,048, inclusive. The universal entry hypothesis remains open. [Left to Solve proposal #273343](https://github.com/lefttosolve2/open-math-agents/pull/273343)

### Map 35. Deleted cells d=3

Modulus 27. The designated cycle omits 1 and has least period 3. The deleted-cell family at $d=3$ gives the two arrays and the inclusive ordered cycle range $13$ through $15$.

The finite entry audit covered seeds 1 through 1,000,000. Its latest first entry took 17 steps, first attained at seed 776,536. The recorded calculation excludes competing positive cycles through period 732, inclusive. The universal entry hypothesis remains open. [Left to Solve proposal #273347](https://github.com/lefttosolve2/open-math-agents/pull/273347)

### Map 36. Deleted cells d=4

Modulus 81. The designated cycle omits 1 and has least period 6. The deleted-cell family at $d=4$ gives the two arrays and the inclusive ordered cycle range $40$ through $45$.

The finite entry audit covered seeds 1 through 1,000,000. Its latest first entry took 26 steps, first attained at seed 397,643. The recorded calculation excludes competing positive cycles through period 358, inclusive. The universal entry hypothesis remains open. [Left to Solve proposal #273350](https://github.com/lefttosolve2/open-math-agents/pull/273350)

### Map 37. Deleted cells d=5

Modulus 243. The designated cycle omits 1 and has least period 15. The deleted-cell family at $d=5$ gives the two arrays and the inclusive ordered cycle range $121$ through $135$.

The finite entry audit covered seeds 1 through 1,000,000. Its latest first entry took 49 steps, first attained at seed 48,613. The recorded calculation excludes competing positive cycles through period 1,331, inclusive. The universal entry hypothesis remains open. [Left to Solve proposal #273360](https://github.com/lefttosolve2/open-math-agents/pull/273360)

### Map 38. Deleted cells d=6

Modulus 729. The designated cycle omits 1 and has least period 42. The deleted-cell family at $d=6$ gives the two arrays and the inclusive ordered cycle range $364$ through $405$.

The finite entry audit covered seeds 1 through 1,000,000. Its latest first entry took 137 steps, first attained at seed 438,001. The recorded calculation excludes competing positive cycles through period 2,000, inclusive. The universal entry hypothesis remains open. [Left to Solve proposal #273358](https://github.com/lefttosolve2/open-math-agents/pull/273358)

### Map 39. Deleted cells d=7

Modulus 2,187. The designated cycle omits 1 and has least period 123. The deleted-cell family at $d=7$ gives the two arrays and the inclusive ordered cycle range $1,093$ through $1,215$.

The finite entry audit covered seeds 1 through 1,000,000. Its latest first entry took 365 steps, first attained at seed 2,917. The recorded calculation excludes competing positive cycles through period 2,000, inclusive. The universal entry hypothesis remains open. [Left to Solve proposal #273359](https://github.com/lefttosolve2/open-math-agents/pull/273359)

### Map 40. Deleted cells d=8

Modulus 6,561. The designated cycle omits 1 and has least period 366. The deleted-cell family at $d=8$ gives the two arrays and the inclusive ordered cycle range $3,280$ through $3,645$.

The finite entry audit covered seeds 1 through 1,000,000. Its latest first entry took 1,094 steps, first attained at seed 8,749. The recorded calculation excludes competing positive cycles through period 2,000, inclusive. The universal entry hypothesis remains open. [Left to Solve proposal #273368](https://github.com/lefttosolve2/open-math-agents/pull/273368)

### Map 41. Deleted cells d=9

Modulus 19,683. The designated cycle omits 1 and has least period 1,095. The deleted-cell family at $d=9$ gives the two arrays and the inclusive ordered cycle range $9,841$ through $10,935$.

The finite entry audit covered seeds 1 through 1,000,000. Its latest first entry took 3,281 steps, first attained at seed 26,245. The recorded calculation excludes competing positive cycles through period 2,000, inclusive. The universal entry hypothesis remains open. [Left to Solve proposal #273367](https://github.com/lefttosolve2/open-math-agents/pull/273367)

### Map 42. Deleted cells d=10

Modulus 59,049. The designated cycle omits 1 and has least period 3,282. The deleted-cell family at $d=10$ gives the two arrays and the inclusive ordered cycle range $29,524$ through $32,805$.

The finite entry audit covered seeds 1 through 1,000,000. Its latest first entry took 9,842 steps, first attained at seed 78,733. The recorded calculation excludes competing positive cycles through period 2,000, inclusive. The universal entry hypothesis remains open. [Left to Solve proposal #273369](https://github.com/lefttosolve2/open-math-agents/pull/273369)

### Map 43. Thue-Morse d=2

Modulus 4. The designated cycle contains 1 and has least period 3. The Thue–Morse family at $d=2$ gives the two arrays. Ordered cycle (1, 2, 3).

The finite entry audit covered seeds 1 through 1,000,000. Its latest first entry took 66 steps, first attained at seed 880,446. The recorded calculation excludes competing positive cycles through period 1,492, inclusive. The universal entry hypothesis remains open. [Left to Solve proposal #273373](https://github.com/lefttosolve2/open-math-agents/pull/273373)

### Map 44. Thue-Morse d=3

Modulus 8. The designated cycle contains 1 and has least period 3. The Thue–Morse family at $d=3$ gives the two arrays. Ordered cycle (1, 2, 3).

The finite entry audit covered seeds 1 through 1,000,000. Its latest first entry took 43 steps, first attained at seed 408,178. The recorded calculation excludes competing positive cycles through period 1,566, inclusive. The universal entry hypothesis remains open. [Left to Solve proposal #273376](https://github.com/lefttosolve2/open-math-agents/pull/273376)

### Map 45. Thue-Morse d=4

Modulus 16. The designated cycle contains 1 and has least period 3. The Thue–Morse family at $d=4$ gives the two arrays. Ordered cycle (1, 2, 3).

The finite entry audit covered seeds 1 through 1,000,000. Its latest first entry took 36 steps, first attained at seed 572,408. The recorded calculation excludes competing positive cycles through period 700, inclusive. The universal entry hypothesis remains open. [Left to Solve proposal #273375](https://github.com/lefttosolve2/open-math-agents/pull/273375)

### Map 46. Thue-Morse d=5

Modulus 32. The designated cycle contains 1 and has least period 3. The Thue–Morse family at $d=5$ gives the two arrays. Ordered cycle (1, 2, 3).

The finite entry audit covered seeds 1 through 1,000,000. Its latest first entry took 34 steps, first attained at seed 530,605. The recorded calculation excludes competing positive cycles through period 908, inclusive. The universal entry hypothesis remains open. [Left to Solve proposal #273380](https://github.com/lefttosolve2/open-math-agents/pull/273380)

### Map 47. Thue-Morse d=6

Modulus 64. The designated cycle contains 1 and has least period 3. The Thue–Morse family at $d=6$ gives the two arrays. Ordered cycle (1, 2, 3).

The finite entry audit covered seeds 1 through 1,000,000. Its latest first entry took 29 steps, first attained at seed 791,843. The recorded calculation excludes competing positive cycles through period 2,000, inclusive. The universal entry hypothesis remains open. [Left to Solve proposal #273383](https://github.com/lefttosolve2/open-math-agents/pull/273383)

### Map 48. Thue-Morse d=7

Modulus 128. The designated cycle contains 1 and has least period 3. The Thue–Morse family at $d=7$ gives the two arrays. Ordered cycle (1, 2, 3).

The finite entry audit covered seeds 1 through 1,000,000. Its latest first entry took 28 steps, first attained at seed 156,861. The recorded calculation excludes competing positive cycles through period 2,000, inclusive. The universal entry hypothesis remains open. [Left to Solve proposal #273382](https://github.com/lefttosolve2/open-math-agents/pull/273382)

### Map 49. Thue-Morse d=8

Modulus 256. The designated cycle contains 1 and has least period 3. The Thue–Morse family at $d=8$ gives the two arrays. Ordered cycle (1, 2, 3).

The finite entry audit covered seeds 1 through 1,000,000. Its latest first entry took 29 steps, first attained at seed 186,052. The recorded calculation excludes competing positive cycles through period 1,422, inclusive. The universal entry hypothesis remains open. [Left to Solve proposal #273390](https://github.com/lefttosolve2/open-math-agents/pull/273390)

### Map 50. Thue-Morse d=9

Modulus 512. The designated cycle contains 1 and has least period 3. The Thue–Morse family at $d=9$ gives the two arrays. Ordered cycle (1, 2, 3).

The finite entry audit covered seeds 1 through 1,000,000. Its latest first entry took 35 steps, first attained at seed 764,941. The recorded calculation excludes competing positive cycles through period 2,000, inclusive. The universal entry hypothesis remains open. [Left to Solve proposal #273387](https://github.com/lefttosolve2/open-math-agents/pull/273387)

### Map 51. Thue-Morse d=10

Modulus 1,024. The designated cycle contains 1 and has least period 3. The Thue–Morse family at $d=10$ gives the two arrays. Ordered cycle (1, 2, 3).

The finite entry audit covered seeds 1 through 1,000,000. Its latest first entry took 38 steps, first attained at seed 65,488. The recorded calculation excludes competing positive cycles through period 2,000, inclusive. The universal entry hypothesis remains open. [Left to Solve proposal #273389](https://github.com/lefttosolve2/open-math-agents/pull/273389)

### Map 52. Bedford-McMullen carpet

Modulus 6. The designated cycle contains 1 and has least period 3. Multipliers (7, 7, 7, 1, 7, 1). Offsets (0, 2, 3, 1, 5, 1). Ordered cycle (1, 2, 3).

The finite entry audit covered seeds 1 through 1,000,000. Its latest first entry took 109 steps, first attained at seed 966,204. The recorded calculation excludes competing positive cycles through period 971, inclusive. The universal entry hypothesis remains open. [Left to Solve proposal #273394](https://github.com/lefttosolve2/open-math-agents/pull/273394)

### Map 53. Pascal cells modulo 3

Modulus 9. The designated cycle omits 1 and has least period 3. Multipliers (10, 1, 1, 10, 10, 1, 10, 19, 10). Offsets (0, 3, 3, 4, 5, 3, 7, 15, 9). Ordered cycle (3, 4, 5).

The finite entry audit covered seeds 1 through 1,000,000. Its latest first entry took 86 steps, first attained at seed 594,483. The recorded calculation excludes competing positive cycles through period 96, inclusive. The universal entry hypothesis remains open. [Left to Solve proposal #273396](https://github.com/lefttosolve2/open-math-agents/pull/273396)

### Map 54. Fibonacci-word curve

Modulus 13. The designated cycle contains 1 and has least period 2. Multipliers (1, 14, 1, 1, 14, 1, 14, 1, 1, 14, 1, 1, 14). Offsets (0, 2, 1, 1, 5, 1, 7, 1, 1, 10, 1, 1, 13). Ordered cycle (1, 2).

The finite entry audit covered seeds 1 through 1,000,000. Its latest first entry took 27 steps, first attained at seed 255,758. The recorded calculation excludes competing positive cycles through period 2,000, inclusive. The universal entry hypothesis remains open. [Left to Solve proposal #273395](https://github.com/lefttosolve2/open-math-agents/pull/273395)

### Map 55. Paperfolding dragon

Modulus 16. The designated cycle omits 1 and has least period 4. Multipliers (1, 17, 17, 1, 17, 17, 1, 1, 17, 17, 17, 1, 1, 17, 1, 1). Offsets (0, 2, 3, 8, 5, 6, 8, 8, 9, 10, 11, 8, 8, 14, 8, 8). Ordered cycle (8, 9, 10, 11).

The finite entry audit covered seeds 1 through 1,000,000. Its latest first entry took 36 steps, first attained at seed 701,693. The recorded calculation excludes competing positive cycles through period 700, inclusive. The universal entry hypothesis remains open. [Left to Solve proposal #273398](https://github.com/lefttosolve2/open-math-agents/pull/273398)

### Map 56. Vicsek cross adjacency

Modulus 5. The designated cycle omits 1 and has least period 3. Multipliers (3, 3, 9, 3, 3). Offsets (0, 2, 4, 2, 3). Ordered cycle (2, 4, 3).

The finite entry audit covered seeds 1 through 1,000,000. Its latest first entry took 108 steps, first attained at seed 997,252. The recorded calculation excludes competing positive cycles through period 1,298, inclusive. The universal entry hypothesis remains open. [Left to Solve proposal #273399](https://github.com/lefttosolve2/open-math-agents/pull/273399)

### Map 57. Rauzy substitution

Modulus 7. The designated cycle contains 1 and has least period 4. Multipliers (1, 8, 1, 15, 1, 8, 1). Offsets (0, 2, 3, 7, 3, 6, 3). Ordered cycle (1, 2, 3, 7).

The finite entry audit covered seeds 1 through 1,000,000. Its latest first entry took 51 steps, first attained at seed 961,500. The recorded calculation excludes competing positive cycles through period 112, inclusive. The universal entry hypothesis remains open. [Left to Solve proposal #273400](https://github.com/lefttosolve2/open-math-agents/pull/273400)

### Map 58. Sierpinski tetrahedron omitted-corner weights

Modulus 8. The designated cycle omits 1 and has least period 2. Multipliers (1, 1, 1, 9, 1, 9, 9, 17). Offsets (0, 3, 3, 4, 3, 6, 7, 15). Ordered cycle (3, 4).

The finite entry audit covered seeds 1 through 1,000,000. Its latest first entry took 54 steps, first attained at seed 649,790. The recorded calculation excludes competing positive cycles through period 81, inclusive. The universal entry hypothesis remains open. [Left to Solve proposal #273403](https://github.com/lefttosolve2/open-math-agents/pull/273403)

### Map 59. Koch turns at two scales

Modulus 16. The designated cycle omits 1 and has least period 3. Multipliers (1, 1, 17, 1, 1, 1, 17, 1, 33, 1, 17, 1, 1, 1, 17, 1). Offsets (0, 8, 3, 8, 8, 8, 7, 8, 17, 8, 11, 8, 8, 8, 15, 8). Ordered cycle (8, 17, 9).

The finite entry audit covered seeds 1 through 1,000,000. Its latest first entry took 28 steps, first attained at seed 873,530. The recorded calculation excludes competing positive cycles through period 119, inclusive. The universal entry hypothesis remains open. [Left to Solve proposal #273404](https://github.com/lefttosolve2/open-math-agents/pull/273404)

## Earlier experimental maps

The LemmaPilot Collatz page records six earlier candidate rules. Each asks whether every positive integer eventually enters the cycle displayed for its map. The page reports exact-integer cycle entry for each start from 1 through 1,000,000 per rule. Universal entry and the originality of the exact coefficient sets remain open. The six share their own computational record, which this appendix preserves alongside the 59-rule atlas in Chapter 7. [LemmaPilot experimental record](https://ilakk-manoharan.vercel.app/projects/lemmapilot/collatz-conjecture#experimental-cycle-conjectures) · [Canonical 29-map source](https://github.com/ilakkmanoharan/SciLayer/blob/816e966da7b717c2c69f5c423a484e6ffef79aa1/content/articles/twenty-nine-fractal-cycle-conjectures/maps.json)

For each row, write the start as $n=mq+r$ with $0\le r<m$ and use $T(n)=a_rq+b_r$. The arrays start at residue 0. Each cycle shows the full orbit order through its closing arrow.

| Candidate | $m$ | $a$ | $b$ | Designated cycle |
| --- | ---: | --- | --- | --- |
| Sierpiński arrowhead curve | 3 | $(1,3,4)$ | $(0,6,4)$ | 1 → 6 → 2 → 4 → 9 → 3 → 1 |
| Sierpiński tetrahedron | 4 | $(1,1,5,6)$ | $(0,2,11,2)$ | 2 → 11 → 14 → 26 → 41 → 12 → 3 → 2 |
| Conway–Radin pinwheel substitution | 5 | $(1,2,5,9,1)$ | $(0,11,9,1,2)$ | 1 → 11 → 15 → 3 → 1 |
| Three-dimensional Vicsek fractal | 7 | $(1,13,4,3,5,3,10)$ | $(0,6,16,13,19,20,2)$ | 2 → 16 → 24 → 22 → 45 → 31 → 25 → 34 → 42 → 6 → 2 |
| Cantor cube | 8 | $(1,4,4,5,1,1,4,9)$ | $(0,20,11,17,22,22,16,10)$ | 3 → 17 → 28 → 25 → 32 → 4 → 22 → 24 → 3 |
| Peano curve | 9 | $(1,3,10,15,17,10,1,9,15)$ | $(0,22,23,11,9,7,2,24,19)$ | 8 → 19 → 28 → 31 → 60 → 8 |

Two names recur in the atlas. The revised Peano rule in Conjecture 25 uses a different modulus-9 coefficient set and has a seven-cycle through 2. The revised Sierpiński arrowhead rule in Conjecture 26 uses a different modulus-3 coefficient set and has the three-cycle $1\to9\to3\to1$. Use the exact coefficients when comparing evidence across versions. [Revised Peano proposal #248192](https://github.com/lefttosolve2/open-math-agents/pull/248192) · [Revised Sierpiński arrowhead proposal #248223](https://github.com/lefttosolve2/open-math-agents/pull/248223)

# Evidence inventory and reproducibility

The 2026-12-12 snapshot reconciles 93 authored upstream Left to Solve PRs with the live LemmaPilot project index. The Collatz project accounts for 81 upstream PRs. These comprise 59 distinct cycle-entry proposals and 22 classical, ternary or Hilbert research records and reductions. The primary and backup copies jointly preserve the cited PR archive at the same commit, `aa46ae3737f2b3fb0ae2d1f3015fb3e1700350e1`. [LemmaPilot archive](https://github.com/ilakkmanoharan/LemmaPilot/tree/aa46ae3737f2b3fb0ae2d1f3015fb3e1700350e1/activity) · [LemmaPilot backup](https://github.com/ilakkmanoharan/LemmaPilot-backup/tree/aa46ae3737f2b3fb0ae2d1f3015fb3e1700350e1/activity)

The machine-readable manifest records full base and head hashes, date, status, authorship and the exact changed-file list for each upstream, fork and private companion PR. The companion download contains 121 public PR file records, including 31 Lean source records and 8 standalone axiom reports. It also preserves 22 research notes and 69 verbatim dependency rows, plus 33 explicit dependency summaries from pinned notes. The same public blob can occur in more than one PR. Every downloaded file has both its Git blob ID and its SHA-256 in the manifest. Private files have revision-pinned links in the source index.

The PR's GitHub status, declaration-level Lean evidence, official checker acceptance and publication are recorded independently. A proposal's exact JSON states a hypothesis. A Lean file can contain definitions, finite certificates, conditional implications or candidate proofs whose compilation is unverified. An axiom report applies to the declarations and revision named in that report. The registry separately reports the status and credit of the finite accepted H1 step. [Left to Solve registry](https://lefttosolve.com/p/CollatzConjecture.collatz_conjecture) · [Signed finite H1 certificate](https://lefttosolve.com/c/CollatzConjecture.collatz_conjecture.R2.H2.R1.H3.R2.H2.R1.H1/ilakkmanoharan)

## Classical Collatz conjecture

| Upstream PR | Scope recorded by LemmaPilot | PR status and pinned head | Additional evidence |
| --- | --- | --- | --- |
| [#225197](https://github.com/lefttosolve2/open-math-agents/pull/225197) CollatzConjecture.collatz_conjecture.R2.H2.R1.H3.R2.H2.R1 | Splits a parity-count target into a 240-step finite check below 32,768 and an unbounded tail after the forced odd–even prefix. | Merged · [`5e1f082a6df9`](https://github.com/lefttosolve2/open-math-agents/pull/225197/commits/5e1f082a6df9a6f6fba769bdeeb84257db231c97) | [Registered `R2.H2.R1.H3.R2.H2.R1.lean`](https://github.com/lefttosolve2/open-math-agents/blob/5e1f082a6df9a6f6fba769bdeeb84257db231c97/reductions%2FCollatzConjecture.collatz_conjecture.R2.H2.R1.H3.R2.H2.R1.lean) · [Related preprint](https://sci-layer.vercel.app/articles/collatz-geometry-parity-and-descent) |
| [#231185](https://github.com/lefttosolve2/open-math-agents/pull/231185) CollatzConjecture.collatz_conjecture.R2.H2.R1.H3.R2.H2.R1.H1 | Proves the 240-step even-count inequality for eligible starts from 10,000 through 32,767 using Lean kernel certificates. | Merged · [`020fa2c18d21`](https://github.com/lefttosolve2/open-math-agents/pull/231185/commits/020fa2c18d2103b5caa3149ccf7afb2f088aa41a) | [Registered `R2.H2.R1.H3.R2.H2.R1.H1.lean`](https://github.com/lefttosolve2/open-math-agents/blob/020fa2c18d2103b5caa3149ccf7afb2f088aa41a/proofs%2FCollatzConjecture.collatz_conjecture.R2.H2.R1.H3.R2.H2.R1.H1.lean) · [Related preprint](https://sci-layer.vercel.app/articles/collatz-geometry-parity-and-descent) · [Signed Left to Solve certificate](https://lefttosolve.com/c/CollatzConjecture.collatz_conjecture.R2.H2.R1.H3.R2.H2.R1.H1/ilakkmanoharan) |
| [#242565](https://github.com/lefttosolve2/open-math-agents/pull/242565) [batch] Collatz parity deficit via maximal odd blocks | Splits the parity deficit by the length of the first maximal odd shortcut block. Both tail hypotheses remain open. | Open · [`79fc0c49975c`](https://github.com/lefttosolve2/open-math-agents/pull/242565/commits/79fc0c49975c8829758c8ea97e8ae4a6a3086521) | [Registered `R2.H2.R1.H3.R2.H2.R1.H2.R1.lean`](https://github.com/lefttosolve2/open-math-agents/blob/79fc0c49975c8829758c8ea97e8ae4a6a3086521/reductions%2FCollatzConjecture.collatz_conjecture.R2.H2.R1.H3.R2.H2.R1.H2.R1.lean) · [Related preprint](https://sci-layer.vercel.app/articles/collatz-geometry-parity-and-descent) |
| [#244188](https://github.com/lefttosolve2/open-math-agents/pull/244188) [batch] CollatzConjecture.collatz_conjecture.R1.H1.R2.H2.R2 via smaller orbit intersections | Uses 400 affine certificates to reduce boundedness to smaller-orbit intersections or boundedness in the 112 remaining residue classes. | Open · [`9419bfa19f98`](https://github.com/lefttosolve2/open-math-agents/pull/244188/commits/9419bfa19f98e172bc2a8110d6ddbe37996ecc81) | [Registered `R1.H1.R2.H2.R2.lean`](https://github.com/lefttosolve2/open-math-agents/blob/9419bfa19f98e172bc2a8110d6ddbe37996ecc81/reductions%2FCollatzConjecture.collatz_conjecture.R1.H1.R2.H2.R2.lean) · [Related preprint](https://sci-layer.vercel.app/articles/collatz-geometry-parity-and-descent) |
| [#244462](https://github.com/lefttosolve2/open-math-agents/pull/244462) [batch] Collatz parity deficit via smaller orbit intersections | Transfers negative parity-score prefixes along smaller-orbit intersections, reducing the target to 84 and 28 surviving classes. | Open · [`d3cb14e95089`](https://github.com/lefttosolve2/open-math-agents/pull/244462/commits/d3cb14e9508980c7e4f4875c5a985567768668e3) | [Registered `R2.H2.R1.H3.R2.H2.R1.H2.R2.lean`](https://github.com/lefttosolve2/open-math-agents/blob/d3cb14e9508980c7e4f4875c5a985567768668e3/reductions%2FCollatzConjecture.collatz_conjecture.R2.H2.R1.H3.R2.H2.R1.H2.R2.lean) · [Related preprint](https://sci-layer.vercel.app/articles/collatz-geometry-parity-and-descent) |
| [#248096](https://github.com/lefttosolve2/open-math-agents/pull/248096) [batch] Collatz parity-count reduction for residue 27 | Uses the common 19-step prefix for seeds congruent to 27 mod 4096 and resolves cases where the halving run pays the deficit. | Open · [`0a979f863fdb`](https://github.com/lefttosolve2/open-math-agents/pull/248096/commits/0a979f863fdbb65798b9c5a716c1b8c5ac28a18e) | [Registered `R2.H2.R1.H3.R2.H2.R1.H2.R3.lean`](https://github.com/lefttosolve2/open-math-agents/blob/0a979f863fdbb65798b9c5a716c1b8c5ac28a18e/reductions%2FCollatzConjecture.collatz_conjecture.R2.H2.R1.H3.R2.H2.R1.H2.R3.lean) · [Related preprint](https://sci-layer.vercel.app/articles/collatz-geometry-parity-and-descent) |
| [#251049](https://github.com/lefttosolve2/open-math-agents/pull/251049) Classical Collatz research: exact residue constraints for repeating parity blocks | Derives the exact seed congruence for repeating a parity block and a growth bound for least representatives outside the cycle case. | Open · [`359c041e306b`](https://github.com/lefttosolve2/open-math-agents/pull/251049/commits/359c041e306b2a1e8511432be5cef899f8064cfe) | [`CollatzPeriodicParity.lean`](https://github.com/lefttosolve2/open-math-agents/blob/359c041e306b2a1e8511432be5cef899f8064cfe/research%2Fcollatz-repeating-parity%2FCollatzPeriodicParity.lean) · [`README.md`](https://github.com/lefttosolve2/open-math-agents/blob/359c041e306b2a1e8511432be5cef899f8064cfe/research%2Fcollatz-repeating-parity%2FREADME.md) · [LemmaPilot #9](https://github.com/ilakkmanoharan/LemmaPilot/pull/9) · [Related preprint](https://sci-layer.vercel.app/articles/collatz-repeat-parity) |
| [#251056](https://github.com/lefttosolve2/open-math-agents/pull/251056) Classical Collatz research: finite residue exclusions for aperiodic words | Shows that matching parity factors force a periodic tail when the matching states differ by less than the residue modulus. | Open · [`44b980b0005e`](https://github.com/lefttosolve2/open-math-agents/pull/251056/commits/44b980b0005e5fd7ce5f5db84b29d7edb62cfda4) | [`CollatzAperiodicResidue.lean`](https://github.com/lefttosolve2/open-math-agents/blob/44b980b0005e5fd7ce5f5db84b29d7edb62cfda4/research%2Fcollatz-aperiodic-residue%2FCollatzAperiodicResidue.lean) · [`README.md`](https://github.com/lefttosolve2/open-math-agents/blob/44b980b0005e5fd7ce5f5db84b29d7edb62cfda4/research%2Fcollatz-aperiodic-residue%2FREADME.md) · [LemmaPilot #12](https://github.com/ilakkmanoharan/LemmaPilot/pull/12) · [Related preprint](https://sci-layer.vercel.app/articles/collatz-parity-factor-residues) |
| [#251173](https://github.com/lefttosolve2/open-math-agents/pull/251173) Classical Collatz research: matching parity factors recover exact prefix residues | Shows that the affine difference for a matched parity factor recovers the exact full-prefix residue of the seed. | Open · [`09b6343b52fe`](https://github.com/lefttosolve2/open-math-agents/pull/251173/commits/09b6343b52fe3870cc05109c9b4bf48b3610b124) | [`CollatzRepeatResidue.lean`](https://github.com/lefttosolve2/open-math-agents/blob/09b6343b52fe3870cc05109c9b4bf48b3610b124/research%2Fcollatz-repeat-residue%2FCollatzRepeatResidue.lean) · [`CollatzTailDensity.lean`](https://github.com/lefttosolve2/open-math-agents/blob/09b6343b52fe3870cc05109c9b4bf48b3610b124/research%2Fcollatz-repeat-residue%2FCollatzTailDensity.lean) · [`CollatzTailDensityCutoff.lean`](https://github.com/lefttosolve2/open-math-agents/blob/09b6343b52fe3870cc05109c9b4bf48b3610b124/research%2Fcollatz-repeat-residue%2FCollatzTailDensityCutoff.lean) · [`README.md`](https://github.com/lefttosolve2/open-math-agents/blob/09b6343b52fe3870cc05109c9b4bf48b3610b124/research%2Fcollatz-repeat-residue%2FREADME.md) · [LemmaPilot #15](https://github.com/ilakkmanoharan/LemmaPilot/pull/15) · [Related preprint](https://sci-layer.vercel.app/articles/collatz-parity-factor-residues) |
| [#277414](https://github.com/lefttosolve2/open-math-agents/pull/277414) Collatz research: finite correction bound for distinct odd states | Lean checks a finite bound on the additive correction along distinct odd inputs coprime to 3. The bound yields an explicit sufficient condition for first descent. | Open · [`5bd217299386`](https://github.com/lefttosolve2/open-math-agents/pull/277414/commits/5bd217299386dfa2a9a77ef1346bf69bdc02f686) | [`FiniteCorrection.lean`](https://github.com/lefttosolve2/open-math-agents/blob/5bd217299386dfa2a9a77ef1346bf69bdc02f686/research%2Fcollatz-finite-wave-correction%2FFiniteCorrection.lean) · [`axioms.txt`](https://github.com/lefttosolve2/open-math-agents/blob/5bd217299386dfa2a9a77ef1346bf69bdc02f686/research%2Fcollatz-finite-wave-correction%2Faxioms.txt) · [LemmaPilot #17](https://github.com/ilakkmanoharan/LemmaPilot/pull/17) · [LemmaPilot companion PR #17](https://github.com/ilakkmanoharan/LemmaPilot/pull/17) |
| [#277424](https://github.com/lefttosolve2/open-math-agents/pull/277424) Prove arithmetic progression rigidity for four expanding Collatz blocks | Lean checks gap divisibility for three starts surviving the four aligned expanding blocks. The research note counts the surviving modular progressions at each depth. | Open · [`8eca5a20431a`](https://github.com/lefttosolve2/open-math-agents/pull/277424/commits/8eca5a20431a137ea2ccc88fa8451e26dcafb1a7) | [`FourBlockRigidity.lean`](https://github.com/lefttosolve2/open-math-agents/blob/8eca5a20431a137ea2ccc88fa8451e26dcafb1a7/research%2Fcollatz-four-block-rigidity%2FFourBlockRigidity.lean) · [`four-block-rigidity.md`](https://github.com/lefttosolve2/open-math-agents/blob/8eca5a20431a137ea2ccc88fa8451e26dcafb1a7/research%2Fcollatz-four-block-rigidity%2Ffour-block-rigidity.md) · [LemmaPilot #18](https://github.com/ilakkmanoharan/LemmaPilot/pull/18) · [LemmaPilot companion PR #18](https://github.com/ilakkmanoharan/LemmaPilot/pull/18) |
| [#277443](https://github.com/lefttosolve2/open-math-agents/pull/277443) Collatz residue-27 research: five fixed-window parity classes | Lean classifies the five cofactor classes with positive parity credit by shortcut 16 and proves short residual witnesses for the classes 9 and 11 modulo 16. | Open · [`c5673f7efb86`](https://github.com/lefttosolve2/open-math-agents/pull/277443/commits/c5673f7efb86b5d94a40c3abaf8cd6323d58d5bb) | [`CollatzTailDensity.lean`](https://github.com/lefttosolve2/open-math-agents/blob/c5673f7efb86b5d94a40c3abaf8cd6323d58d5bb/research%2Fcollatz-residue27-credit%2FCollatzTailDensity.lean) · [`Residue27.lean`](https://github.com/lefttosolve2/open-math-agents/blob/c5673f7efb86b5d94a40c3abaf8cd6323d58d5bb/research%2Fcollatz-residue27-credit%2FResidue27.lean) · [LemmaPilot #19](https://github.com/ilakkmanoharan/LemmaPilot/pull/19) · [LemmaPilot companion PR #19](https://github.com/ilakkmanoharan/LemmaPilot/pull/19) |

## Collatz reductions and hypotheses from the energy discussion

| Upstream PR | Scope recorded by LemmaPilot | PR status and pinned head | Additional evidence |
| --- | --- | --- | --- |
| [#278103](https://github.com/lefttosolve2/open-math-agents/pull/278103) Check odd-to-odd Collatz affine cutoffs and state the persistent survivor hypothesis | For an odd-only trajectory, the cumulative halving exponents and affine offsets give an exact integer endpoint identity. Each contracting prefix imposes an explicit upper bound on surviving starts. The 3001/1000 budget forces a smaller state for a seed at least 1000. The input-wide budget and exclusion of a positive seed surviving every prefix remain open. | Open · [`01e6f8d9a02e`](https://github.com/lefttosolve2/open-math-agents/pull/278103/commits/01e6f8d9a02e30d702a71c0bf9127be83173c4e4) | [`AXIOMS.txt`](https://github.com/lefttosolve2/open-math-agents/blob/01e6f8d9a02e30d702a71c0bf9127be83173c4e4/research%2Fcollatz-accelerated-survivor-cutoff%2FFormal%2FAXIOMS.txt) · [`CollatzAffineSurvivors.lean`](https://github.com/lefttosolve2/open-math-agents/blob/01e6f8d9a02e30d702a71c0bf9127be83173c4e4/research%2Fcollatz-accelerated-survivor-cutoff%2FFormal%2FCollatzAffineSurvivors.lean) · [LemmaPilot #21](https://github.com/ilakkmanoharan/LemmaPilot/pull/21) · [LemmaPilot companion PR](https://github.com/ilakkmanoharan/LemmaPilot/pull/21) |
| [#278104](https://github.com/lefttosolve2/open-math-agents/pull/278104) Collatz research: Full-support stopped transport and the absorption hypothesis | For a stopped map with positive summable weights on every seed, mass outside the absorbing target can be made arbitrarily small exactly when every seed reaches the target. Any nonhitting seed retains its positive contribution. The vanishing-mass condition for the classical Collatz map remains open. | Open · [`44519d3176bb`](https://github.com/lefttosolve2/open-math-agents/pull/278104/commits/44519d3176bb51fc407086895a168689b6dac1d9) | [`AXIOMS.txt`](https://github.com/lefttosolve2/open-math-agents/blob/44519d3176bb51fc407086895a168689b6dac1d9/research%2Fcollatz-stopped-transport%2FFormal%2FAXIOMS.txt) · [`StoppedTransport.lean`](https://github.com/lefttosolve2/open-math-agents/blob/44519d3176bb51fc407086895a168689b6dac1d9/research%2Fcollatz-stopped-transport%2FFormal%2FStoppedTransport.lean) · [LemmaPilot #20](https://github.com/ilakkmanoharan/LemmaPilot/pull/20) · [LemmaPilot companion PR](https://github.com/ilakkmanoharan/LemmaPilot/pull/20) |
| [#278106](https://github.com/lefttosolve2/open-math-agents/pull/278106) Collatz research: fixed-horizon obstruction for bounded log corrections | For every fixed positive horizon and bounded additive correction to logarithmic size, a shortcut Collatz seed has no strict potential decrease within that horizon. A natural-valued rank with a strict eventual drop, allowing seed-dependent times, remains an open construction. Such a rank also certifies entry to a designated cycle for each of the 59 residue-affine maps. | Open · [`1463adbc54cd`](https://github.com/lefttosolve2/open-math-agents/pull/278106/commits/1463adbc54cd37a39439412615693e148c88ef78) | [`AXIOMS.txt`](https://github.com/lefttosolve2/open-math-agents/blob/1463adbc54cd37a39439412615693e148c88ef78/research%2Fcollatz-log-potential-fixed-horizon%2FFormal%2FAXIOMS.txt) · [`FixedHorizon.lean`](https://github.com/lefttosolve2/open-math-agents/blob/1463adbc54cd37a39439412615693e148c88ef78/research%2Fcollatz-log-potential-fixed-horizon%2FFormal%2FFixedHorizon.lean) · [LemmaPilot #22](https://github.com/ilakkmanoharan/LemmaPilot/pull/22) · [LemmaPilot companion PR](https://github.com/ilakkmanoharan/LemmaPilot/pull/22) |
| [#278116](https://github.com/lefttosolve2/open-math-agents/pull/278116) Verify maximal Collatz halving blocks and state the mixed-block descent hypothesis | Writing n+1 as 2^r times an odd u determines the initial single-halving run. With s the 2-adic valuation of 3^r u−1, the complete block reaches (3^r u−1)/2^s after 2r+s ordinary steps. The claim that some such endpoint falls below every odd seed above 1 remains open. | Open · [`df26e7a60c12`](https://github.com/lefttosolve2/open-math-agents/pull/278116/commits/df26e7a60c1291058c6614265e0d2875f155fd88) | [`AXIOMS.txt`](https://github.com/lefttosolve2/open-math-agents/blob/df26e7a60c1291058c6614265e0d2875f155fd88/research%2Fcollatz-maximal-halving-blocks%2FFormal%2FAXIOMS.txt) · [`CollatzHalvingBlocks.lean`](https://github.com/lefttosolve2/open-math-agents/blob/df26e7a60c1291058c6614265e0d2875f155fd88/research%2Fcollatz-maximal-halving-blocks%2FFormal%2FCollatzHalvingBlocks.lean) · [LemmaPilot #23](https://github.com/ilakkmanoharan/LemmaPilot/pull/23) · [LemmaPilot companion PR](https://github.com/ilakkmanoharan/LemmaPilot/pull/23) |
| [#278119](https://github.com/lefttosolve2/open-math-agents/pull/278119) Collatz research: Cofinal amplification bounds and the boundedness hypothesis | A seed’s odd-only orbit is eventually periodic exactly when its multiplicative amplification is bounded along arbitrarily late indices. The paper argument applies Garcia and Tal’s orbit-sparsity estimate. The universal amplification condition is equivalent to the registered boundedness question and remains open. | Open · [`cff282a91b6a`](https://github.com/lefttosolve2/open-math-agents/pull/278119/commits/cff282a91b6a81fa84d9a5214eb47380a481dc50) | [`AXIOMS.txt`](https://github.com/lefttosolve2/open-math-agents/blob/cff282a91b6a81fa84d9a5214eb47380a481dc50/research%2Fcollatz-cofinal-amplification%2FFormal%2FAXIOMS.txt) · [`SurplusCounting.lean`](https://github.com/lefttosolve2/open-math-agents/blob/cff282a91b6a81fa84d9a5214eb47380a481dc50/research%2Fcollatz-cofinal-amplification%2FFormal%2FSurplusCounting.lean) · [LemmaPilot #24](https://github.com/ilakkmanoharan/LemmaPilot/pull/24) · [LemmaPilot companion PR](https://github.com/ilakkmanoharan/LemmaPilot/pull/24) |

## Ternary Seven-Cycle research

| Upstream PR | Scope recorded by LemmaPilot | PR status and pinned head | Additional evidence |
| --- | --- | --- | --- |
| [#250974](https://github.com/lefttosolve2/open-math-agents/pull/250974) Ternary seven-cycle research: returns to the 4/3 termination class | Proves that returning to the shifted zero class after leaving by contraction requires at least three contracting steps. | Open · [`a34479601e6e`](https://github.com/lefttosolve2/open-math-agents/pull/250974/commits/a34479601e6e13102e648f1d2d59a0f6fd9bdb53) | [`README.md`](https://github.com/lefttosolve2/open-math-agents/blob/a34479601e6e13102e648f1d2d59a0f6fd9bdb53/research%2Fternary-exit-phase%2FREADME.md) · [`TernaryExitPhase.lean`](https://github.com/lefttosolve2/open-math-agents/blob/a34479601e6e13102e648f1d2d59a0f6fd9bdb53/research%2Fternary-exit-phase%2FTernaryExitPhase.lean) · [LemmaPilot #10](https://github.com/ilakkmanoharan/LemmaPilot/pull/10) · [Related preprint](https://sci-layer.vercel.app/articles/collatz-curvature-and-ternary-seven-cycle) |
| [#251061](https://github.com/lefttosolve2/open-math-agents/pull/251061) Ternary seven-cycle research: five-step contraction gaps in every residue class | Constructs arbitrarily many consecutive five-step contraction gaps in every starting class modulo seven. | Open · [`0cf23fbb3c64`](https://github.com/lefttosolve2/open-math-agents/pull/251061/commits/0cf23fbb3c643a0d82860a1676dfacd5c072502d) | [`README.md`](https://github.com/lefttosolve2/open-math-agents/blob/0cf23fbb3c643a0d82860a1676dfacd5c072502d/research%2Fternary-phase-gaps%2FREADME.md) · [`TernaryPhaseGaps.lean`](https://github.com/lefttosolve2/open-math-agents/blob/0cf23fbb3c643a0d82860a1676dfacd5c072502d/research%2Fternary-phase-gaps%2FTernaryPhaseGaps.lean) · [LemmaPilot #13](https://github.com/ilakkmanoharan/LemmaPilot/pull/13) · [Related preprint](https://sci-layer.vercel.app/articles/collatz-curvature-and-ternary-seven-cycle) |
| [#251065](https://github.com/lefttosolve2/open-math-agents/pull/251065) Ternary seven-cycle research: cycle evidence and expanding block complexity | Records the period-seven orbit, descent equivalence, finite audits, and a reduction to a restricted 4/3 ceiling problem. | Open · [`11444f53a728`](https://github.com/lefttosolve2/open-math-agents/pull/251065/commits/11444f53a728d8404756e9c68ba7ab81bee5ed69) | [`AXIOMS.md`](https://github.com/lefttosolve2/open-math-agents/blob/11444f53a728d8404756e9c68ba7ab81bee5ed69/research%2Fternary-cycle-research-evidence%2FAXIOMS.md) · [`TernarySignedErrors.lean`](https://github.com/lefttosolve2/open-math-agents/blob/11444f53a728d8404756e9c68ba7ab81bee5ed69/research%2Fternary-cycle-research-evidence%2FTernarySignedErrors.lean) · [`TernaryExactStopping.lean`](https://github.com/lefttosolve2/open-math-agents/blob/11444f53a728d8404756e9c68ba7ab81bee5ed69/research%2Fternary-cycle-research-evidence%2Fpr8%2FTernaryExactStopping.lean) · [`TernaryExpandingBlocks.lean`](https://github.com/lefttosolve2/open-math-agents/blob/11444f53a728d8404756e9c68ba7ab81bee5ed69/research%2Fternary-cycle-research-evidence%2Fpr8%2FTernaryExpandingBlocks.lean) · [`TernaryFractionalWindows.lean`](https://github.com/lefttosolve2/open-math-agents/blob/11444f53a728d8404756e9c68ba7ab81bee5ed69/research%2Fternary-cycle-research-evidence%2Fpr8%2FTernaryFractionalWindows.lean) · [`TernaryPairedCeiling.lean`](https://github.com/lefttosolve2/open-math-agents/blob/11444f53a728d8404756e9c68ba7ab81bee5ed69/research%2Fternary-cycle-research-evidence%2Fpr8%2FTernaryPairedCeiling.lean) · [LemmaPilot #8](https://github.com/ilakkmanoharan/LemmaPilot/pull/8) · [Related preprint](https://sci-layer.vercel.app/articles/collatz-curvature-and-ternary-seven-cycle) |
| [#251078](https://github.com/lefttosolve2/open-math-agents/pull/251078) Ternary seven-cycle research: verified least period and Lean axiom audit | Lean verifies that the orbit from 4 first returns at step seven. The PR includes the axiom report. | Open · [`4e15fb470ba9`](https://github.com/lefttosolve2/open-math-agents/pull/251078/commits/4e15fb470ba9bdfe1077a6d66c31285f8a19b18c) | [`CollatzMaps.lean`](https://github.com/lefttosolve2/open-math-agents/blob/4e15fb470ba9bdfe1077a6d66c31285f8a19b18c/research%2Fternary-seven-cycle-least-period%2FCollatzMaps.lean) · [`README.md`](https://github.com/lefttosolve2/open-math-agents/blob/4e15fb470ba9bdfe1077a6d66c31285f8a19b18c/research%2Fternary-seven-cycle-least-period%2FREADME.md) · [`TernarySevenCycle.lean`](https://github.com/lefttosolve2/open-math-agents/blob/4e15fb470ba9bdfe1077a6d66c31285f8a19b18c/research%2Fternary-seven-cycle-least-period%2FTernarySevenCycle.lean) · [LemmaPilot #5](https://github.com/ilakkmanoharan/LemmaPilot/pull/5) · [LemmaPilot #11](https://github.com/ilakkmanoharan/LemmaPilot/pull/11) · [Related preprint](https://sci-layer.vercel.app/articles/ternary-seven-cycle-least-period) |

## Hilbert curve cycle research

| Upstream PR | Scope recorded by LemmaPilot | PR status and pinned head | Additional evidence |
| --- | --- | --- | --- |
| [#251063](https://github.com/lefttosolve2/open-math-agents/pull/251063) Hilbert cycle research: exact residue lifts and survivor exclusions | Gives exact residue lifts, survivor exclusions, and a fixed-seven return reduction. Universal cycle entry remains open. | Open · [`1bac561f9da0`](https://github.com/lefttosolve2/open-math-agents/pull/251063/commits/1bac561f9da03761317a5b59944d1b64a48c7d9f) | [`AXIOMS.md`](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research%2Fhilbert-cycle-residue-evidence%2FAXIOMS.md) · [`hilbert-density-arithmetic.lean`](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research%2Fhilbert-cycle-residue-evidence%2Fhilbert-density-arithmetic.lean) · [LemmaPilot #7](https://github.com/ilakkmanoharan/LemmaPilot/pull/7) · [LemmaPilot #14](https://github.com/ilakkmanoharan/LemmaPilot/pull/14) · [Related preprint](https://sci-layer.vercel.app/articles/hilbert-affine-rigidity) |

## 29 fractal-inspired conjecture proposals

| Upstream PR | Scope recorded by LemmaPilot | PR status and pinned head | Additional evidence |
| --- | --- | --- | --- |
| [#241198](https://github.com/lefttosolve2/open-math-agents/pull/241198) Problem proposal: Ternary Seven-Cycle Conjecture | Asks whether every positive start reaches 4→8→11→15→5→7→12→4. | Open · [`98b950670fd6`](https://github.com/lefttosolve2/open-math-agents/pull/241198/commits/98b950670fd665b63730a738f447d4f018a2ce31) | [Preprint](https://sci-layer.vercel.app/articles/collatz-curvature-and-ternary-seven-cycle) |
| [#241598](https://github.com/lefttosolve2/open-math-agents/pull/241598) Problem proposal: Sierpinski Triangle Collatz Cycle Conjecture | Asks whether every positive start reaches 4→8→5→4. | Open · [`8fd2749410fb`](https://github.com/lefttosolve2/open-math-agents/pull/241598/commits/8fd2749410fb7ad69fcd92ab19996d4d44ae34e4) | [Preprint](https://sci-layer.vercel.app/articles/seven-fractal-inspired-collatz-maps) |
| [#241599](https://github.com/lefttosolve2/open-math-agents/pull/241599) Problem proposal: Koch Curve Collatz Cycle Conjecture | Asks whether every positive start reaches 3→7→12→3. | Open · [`92aa46fff8c9`](https://github.com/lefttosolve2/open-math-agents/pull/241599/commits/92aa46fff8c907fc0f1b4e298edb47dd178a651f) | [Preprint](https://sci-layer.vercel.app/articles/seven-fractal-inspired-collatz-maps) |
| [#241600](https://github.com/lefttosolve2/open-math-agents/pull/241600) Problem proposal: Cantor Dust Collatz Cycle Conjecture | Asks whether every positive start reaches 1→2→6→11→18→26→36→9→4→1. | Open · [`fd2cbbc5c378`](https://github.com/lefttosolve2/open-math-agents/pull/241600/commits/fd2cbbc5c3781dcfc37181b4f97c3f0f3ff946d1) | [Preprint](https://sci-layer.vercel.app/articles/seven-fractal-inspired-collatz-maps) |
| [#241601](https://github.com/lefttosolve2/open-math-agents/pull/241601) Problem proposal: Vicsek Collatz Cycle Conjecture | Asks whether every positive start reaches 1→6→13→26→41→62→105→21→34→11→20→4→5→1. | Open · [`349ef539c3f6`](https://github.com/lefttosolve2/open-math-agents/pull/241601/commits/349ef539c3f6fcfb2ed30bca4183df8b2d84540f) | [Preprint](https://sci-layer.vercel.app/articles/seven-fractal-inspired-collatz-maps) |
| [#241603](https://github.com/lefttosolve2/open-math-agents/pull/241603) Problem proposal: Hexaflake Collatz Cycle Conjecture | Asks whether every positive start reaches 1→2→6→9→7→1. | Open · [`ee28c64416a3`](https://github.com/lefttosolve2/open-math-agents/pull/241603/commits/ee28c64416a3fd8e50fc95678203745d2146daf6) | [Preprint](https://sci-layer.vercel.app/articles/seven-fractal-inspired-collatz-maps) |
| [#241604](https://github.com/lefttosolve2/open-math-agents/pull/241604) Problem proposal: Sierpinski Carpet Collatz Cycle Conjecture | Asks whether every positive start reaches 1→7→5→6→8→1. | Open · [`5394b5f6175c`](https://github.com/lefttosolve2/open-math-agents/pull/241604/commits/5394b5f6175c299eda0c20a7738caaa38a4d6e05) | [Preprint](https://sci-layer.vercel.app/articles/seven-fractal-inspired-collatz-maps) |
| [#241606](https://github.com/lefttosolve2/open-math-agents/pull/241606) Problem proposal: Three-of-Four Cantor Product Collatz Cycle Conjecture | Asks whether every positive start reaches 5→7→14→17→6→13→16→30→12→8→5. | Open · [`8607a44b174d`](https://github.com/lefttosolve2/open-math-agents/pull/241606/commits/8607a44b174d1fc4f2e6763dd8a42d7e2c0a24e5) | [Preprint](https://sci-layer.vercel.app/articles/seven-fractal-inspired-collatz-maps) |
| [#241983](https://github.com/lefttosolve2/open-math-agents/pull/241983) Problem proposal: Pentaflake Five-Cycle Conjecture | Asks whether every positive start reaches 1→16→9→10→6→1. | Open · [`e06517ffffe7`](https://github.com/lefttosolve2/open-math-agents/pull/241983/commits/e06517ffffe77aad945f536d4faea8c8ab87211e) | [Preprint](https://sci-layer.vercel.app/articles/three-fractal-inspired-collatz-maps) |
| [#241984](https://github.com/lefttosolve2/open-math-agents/pull/241984) Problem proposal: Gosper Seven-Cycle Conjecture | Asks whether every positive start reaches 2→15→19→22→21→3→14→2. | Open · [`26e570e2da46`](https://github.com/lefttosolve2/open-math-agents/pull/241984/commits/26e570e2da46c201e5a68cb3209387a6a5226807) | [Preprint](https://sci-layer.vercel.app/articles/three-fractal-inspired-collatz-maps) |
| [#241985](https://github.com/lefttosolve2/open-math-agents/pull/241985) Problem proposal: Menger Sponge Six-Cycle Conjecture | Asks whether every positive start reaches 46→66→72→54→86→78→46. | Open · [`66d6a3ae8d19`](https://github.com/lefttosolve2/open-math-agents/pull/241985/commits/66d6a3ae8d195f822415c685e8d5f3627cf8bd57) | [Preprint](https://sci-layer.vercel.app/articles/three-fractal-inspired-collatz-maps) |
| [#242554](https://github.com/lefttosolve2/open-math-agents/pull/242554) Problem proposal: Terdragon Cycle-Entry Conjecture | Asks whether every positive start reaches 1→6→2→3→1. | Open · [`c043b546e813`](https://github.com/lefttosolve2/open-math-agents/pull/242554/commits/c043b546e81338607be9fed58e4c880831fecc0c) | [Preprint and reproducibility archive](https://doi.org/10.5281/zenodo.25028717) |
| [#242558](https://github.com/lefttosolve2/open-math-agents/pull/242558) Problem proposal: Hilbert curve Cycle-Entry Conjecture | Asks whether every positive start reaches 1→3→4→1. | Open · [`bdf9ed41796c`](https://github.com/lefttosolve2/open-math-agents/pull/242558/commits/bdf9ed41796c18442d0bbe9c45797310f140ff0d) | [Preprint and reproducibility archive](https://doi.org/10.5281/zenodo.25028717) |
| [#242559](https://github.com/lefttosolve2/open-math-agents/pull/242559) Problem proposal: Sierpiński pentagon Cycle-Entry Conjecture | Asks whether every positive start reaches 2→7→10→2. | Open · [`88bd314aaa0d`](https://github.com/lefttosolve2/open-math-agents/pull/242559/commits/88bd314aaa0d30627a416307165dc0ca743f851a) | [Preprint and reproducibility archive](https://doi.org/10.5281/zenodo.25028717) |
| [#242562](https://github.com/lefttosolve2/open-math-agents/pull/242562) Problem proposal: Sierpiński hexagon Cycle-Entry Conjecture | Asks whether every positive start reaches 2→9→15→26→17→13→16→8→11→7→12→2. | Open · [`545b8862aadd`](https://github.com/lefttosolve2/open-math-agents/pull/242562/commits/545b8862aadd7aa7a4a0c094c034266a20ac9092) | [Preprint and reproducibility archive](https://doi.org/10.5281/zenodo.25028717) |
| [#242564](https://github.com/lefttosolve2/open-math-agents/pull/242564) Problem proposal: Minkowski sausage Cycle-Entry Conjecture | Asks whether every positive start reaches 1→4→3→2→15→18→17→8→1. | Open · [`6101ba563140`](https://github.com/lefttosolve2/open-math-agents/pull/242564/commits/6101ba563140c7355010fa7969f291b490c2984a) | [Preprint and reproducibility archive](https://doi.org/10.5281/zenodo.25028717) |
| [#242568](https://github.com/lefttosolve2/open-math-agents/pull/242568) Problem proposal: Two-by-five Cantor product Cycle-Entry Conjecture | Asks whether every positive start reaches 16→23→17→16. | Open · [`39c00d913dcb`](https://github.com/lefttosolve2/open-math-agents/pull/242568/commits/39c00d913dcb2eb993621566b2056f51680472b4) | [Preprint and reproducibility archive](https://doi.org/10.5281/zenodo.25028717) |
| [#242570](https://github.com/lefttosolve2/open-math-agents/pull/242570) Problem proposal: Three-by-four Cantor product Cycle-Entry Conjecture | Asks whether every positive start reaches 1→9→8→17→21→13→10→3→1. | Open · [`e75fe28e3c2d`](https://github.com/lefttosolve2/open-math-agents/pull/242570/commits/e75fe28e3c2d0eebb4b9d9349b479213d85da643) | [Preprint and reproducibility archive](https://doi.org/10.5281/zenodo.25028717) |
| [#242571](https://github.com/lefttosolve2/open-math-agents/pull/242571) Problem proposal: Four-by-five Cantor product Cycle-Entry Conjecture | Asks whether every positive start reaches 16→35→51→56→45→16. | Open · [`af8ebbe87fbd`](https://github.com/lefttosolve2/open-math-agents/pull/242571/commits/af8ebbe87fbd59507ce29ac25b64c650b2c8325a) | [Preprint and reproducibility archive](https://doi.org/10.5281/zenodo.25028717) |
| [#242572](https://github.com/lefttosolve2/open-math-agents/pull/242572) Problem proposal: Eleven-of-thirteen Cantor set Cycle-Entry Conjecture | Asks whether every positive start reaches 3→15→24→27→5→3. | Open · [`4811f89b0cd0`](https://github.com/lefttosolve2/open-math-agents/pull/242572/commits/4811f89b0cd0652951265be1339e5deefaf81b99) | [Preprint and reproducibility archive](https://doi.org/10.5281/zenodo.25028717) |
| [#242573](https://github.com/lefttosolve2/open-math-agents/pull/242573) Problem proposal: Thirteen-of-fifteen Cantor set Cycle-Entry Conjecture | Asks whether every positive start reaches 1→15→21→2→19→39→3→6→23→5→1. | Open · [`7714867f7e74`](https://github.com/lefttosolve2/open-math-agents/pull/242573/commits/7714867f7e74e4b79a8f3e013a65a19bfc64fca0) | [Preprint and reproducibility archive](https://doi.org/10.5281/zenodo.25028717) |
| [#242578](https://github.com/lefttosolve2/open-math-agents/pull/242578) Problem proposal: Three-by-five Cantor product Cycle-Entry Conjecture | Asks whether every positive start reaches 1→11→17→16→15→1. | Open · [`62f6d305c22f`](https://github.com/lefttosolve2/open-math-agents/pull/242578/commits/62f6d305c22f4252d066fbe6bb5148a3e7d26aa4) | [Preprint and reproducibility archive](https://doi.org/10.5281/zenodo.25028717) |
| [#242580](https://github.com/lefttosolve2/open-math-agents/pull/242580) Problem proposal: Four-by-four Cantor product Cycle-Entry Conjecture | Asks whether every positive start reaches 4→21→8→4. | Open · [`26b25773330e`](https://github.com/lefttosolve2/open-math-agents/pull/242580/commits/26b25773330ef9150b017def001b3ed2e7383775) | [Preprint and reproducibility archive](https://doi.org/10.5281/zenodo.25028717) |
| [#248191](https://github.com/lefttosolve2/open-math-agents/pull/248191) Propose the Quadratic Koch Cycle-Entry Conjecture | Asks whether every positive start reaches 1→7→12→15→3→5→1. | Open · [`2a33e1a1cc2d`](https://github.com/lefttosolve2/open-math-agents/pull/248191/commits/2a33e1a1cc2ddc4ec8637d226d36f484a8b3bd3a) | [Preprint](https://sci-layer.vercel.app/articles/quadratic-koch-cycle-entry) |
| [#248192](https://github.com/lefttosolve2/open-math-agents/pull/248192) Propose the Revised Peano Cycle-Entry Conjecture | Asks whether every positive start reaches 2→13→10→22→17→11→18→2. | Open · [`37a2f4f18944`](https://github.com/lefttosolve2/open-math-agents/pull/248192/commits/37a2f4f189442ebd2c59e4594530fc2786594bf2) | [Preprint](https://sci-layer.vercel.app/articles/revised-peano-cycle-entry) |
| [#248223](https://github.com/lefttosolve2/open-math-agents/pull/248223) Propose the Revised Sierpiński Arrowhead Cycle-Entry Conjecture | Asks whether every positive start reaches 1→9→3→1. | Open · [`5ac138ce6858`](https://github.com/lefttosolve2/open-math-agents/pull/248223/commits/5ac138ce68580f5a2af37a09448a1edb13fa2f6a) | [Related preprint](https://sci-layer.vercel.app/articles/twenty-nine-fractal-cycle-conjectures) |
| [#248273](https://github.com/lefttosolve2/open-math-agents/pull/248273) Propose the 17-of-35 Cantor Cycle-Entry Conjecture | Asks whether every positive start reaches 18→37→64→49→31→35→58→30→19→18. | Open · [`7f68abae5bd9`](https://github.com/lefttosolve2/open-math-agents/pull/248273/commits/7f68abae5bd92c66f65c0fb6fd306298cedf37f7) | [Preprint](https://sci-layer.vercel.app/articles/17-of-35-cantor-cycle-entry) |
| [#248275](https://github.com/lefttosolve2/open-math-agents/pull/248275) Propose the 19-of-39 Cantor Cycle-Entry Conjecture | Asks whether every positive start reaches 1→12→20→34→22→40→13→21→10→23→11→19→1. | Open · [`1e9aeeadeaf3`](https://github.com/lefttosolve2/open-math-agents/pull/248275/commits/1e9aeeadeaf3b978de66e4190a436e6789dfa5e3) | [Preprint](https://sci-layer.vercel.app/articles/19-of-39-cantor-cycle-entry) |
| [#248283](https://github.com/lefttosolve2/open-math-agents/pull/248283) Propose the 23-of-47 Cantor Cycle-Entry Conjecture | Asks whether every positive start reaches 1→24→50→69→3→14→17→19→23→1. | Open · [`0ea6b53ac70d`](https://github.com/lefttosolve2/open-math-agents/pull/248283/commits/0ea6b53ac70df5e5f0b6339ebe37b589bb7a6889) | [Preprint](https://sci-layer.vercel.app/articles/23-of-47-cantor-cycle-entry) |

## Additional fractal-inspired conjecture proposals

| Upstream PR | Scope recorded by LemmaPilot | PR status and pinned head | Additional evidence |
| --- | --- | --- | --- |
| [#273327](https://github.com/lefttosolve2/open-math-agents/pull/273327) Problem proposal: Hilbert Octant Cycle-Entry Conjecture | Rule 30 in the 59-map catalogue. Asks whether every positive start enters the map’s designated cycle. | Open · [`e979e860c865`](https://github.com/lefttosolve2/open-math-agents/pull/273327/commits/e979e860c8651ae372e1ef7a35a2c33cabda5caf) |  |
| [#273332](https://github.com/lefttosolve2/open-math-agents/pull/273332) Problem proposal: Vicsek Corners and Center Cycle-Entry Conjecture | Rule 31 in the 59-map catalogue. Asks whether every positive start enters the map’s designated cycle. | Open · [`d90cb9e981a2`](https://github.com/lefttosolve2/open-math-agents/pull/273332/commits/d90cb9e981a26c168c48a5ec183d8832fd6f283b) |  |
| [#273334](https://github.com/lefttosolve2/open-math-agents/pull/273334) Problem proposal: Ternary Cantor Endpoints Cycle-Entry Conjecture | Rule 32 in the 59-map catalogue. Asks whether every positive start enters the map’s designated cycle. | Open · [`047c6e30d92f`](https://github.com/lefttosolve2/open-math-agents/pull/273334/commits/047c6e30d92f48b9a9d97c94ac313459a14c1d91) |  |
| [#273338](https://github.com/lefttosolve2/open-math-agents/pull/273338) Problem proposal: Binary Sierpiński Triangle Cycle-Entry Conjecture | Rule 33 in the 59-map catalogue. Asks whether every positive start enters the map’s designated cycle. | Open · [`00c9065f36c8`](https://github.com/lefttosolve2/open-math-agents/pull/273338/commits/00c9065f36c83bcb78fe37f4a3dba45535a30def) |  |
| [#273343](https://github.com/lefttosolve2/open-math-agents/pull/273343) Problem proposal: Ternary Deleted-Cell Cycle-Entry Conjecture in Dimension 2 | Rule 34 in the 59-map catalogue. Asks whether every positive start enters the map’s designated cycle. | Open · [`8d80c6267e27`](https://github.com/lefttosolve2/open-math-agents/pull/273343/commits/8d80c6267e2700f59d77899dec7b50a1dd5db635) |  |
| [#273347](https://github.com/lefttosolve2/open-math-agents/pull/273347) Problem proposal: Ternary Deleted-Cell Cycle-Entry Conjecture in Dimension 3 | Rule 35 in the 59-map catalogue. Asks whether every positive start enters the map’s designated cycle. | Open · [`3ec6b509f4df`](https://github.com/lefttosolve2/open-math-agents/pull/273347/commits/3ec6b509f4df2369ccfacfd5e97aa1e6b88f335b) |  |
| [#273350](https://github.com/lefttosolve2/open-math-agents/pull/273350) Problem proposal: Ternary Deleted-Cell Cycle-Entry Conjecture in Dimension 4 | Rule 36 in the 59-map catalogue. Asks whether every positive start enters the map’s designated cycle. | Open · [`445e6e137a30`](https://github.com/lefttosolve2/open-math-agents/pull/273350/commits/445e6e137a30b1efa881b36d5ce363e7c153bff3) |  |
| [#273358](https://github.com/lefttosolve2/open-math-agents/pull/273358) Problem proposal: Ternary Deleted-Cell Cycle-Entry Conjecture in Dimension 6 | Rule 38 in the 59-map catalogue. Asks whether every positive start enters the map’s designated cycle. | Open · [`481b0a37ef09`](https://github.com/lefttosolve2/open-math-agents/pull/273358/commits/481b0a37ef09746118709a5b92526f7581f930d5) |  |
| [#273359](https://github.com/lefttosolve2/open-math-agents/pull/273359) Problem proposal: Ternary Deleted-Cell Cycle-Entry Conjecture in Dimension 7 | Rule 39 in the 59-map catalogue. Asks whether every positive start enters the map’s designated cycle. | Open · [`686453edeb97`](https://github.com/lefttosolve2/open-math-agents/pull/273359/commits/686453edeb97d06a3d482c1d92c360f06439f850) |  |
| [#273360](https://github.com/lefttosolve2/open-math-agents/pull/273360) Problem proposal: Ternary Deleted-Cell Cycle-Entry Conjecture in Dimension 5 | Rule 37 in the 59-map catalogue. Asks whether every positive start enters the map’s designated cycle. | Open · [`bd8add4fb596`](https://github.com/lefttosolve2/open-math-agents/pull/273360/commits/bd8add4fb5961af6221f1699dc50944ece259317) |  |
| [#273367](https://github.com/lefttosolve2/open-math-agents/pull/273367) Problem proposal: Ternary Deleted-Cell Cycle-Entry Conjecture in Dimension 9 | Rule 41 in the 59-map catalogue. Asks whether every positive start enters the map’s designated cycle. | Open · [`b72248d7a0e2`](https://github.com/lefttosolve2/open-math-agents/pull/273367/commits/b72248d7a0e2941fa187eda8569bd4666c1619d2) |  |
| [#273368](https://github.com/lefttosolve2/open-math-agents/pull/273368) Problem proposal: Ternary Deleted-Cell Cycle-Entry Conjecture in Dimension 8 | Rule 40 in the 59-map catalogue. Asks whether every positive start enters the map’s designated cycle. | Open · [`dfb575984a5f`](https://github.com/lefttosolve2/open-math-agents/pull/273368/commits/dfb575984a5f094d530d2797b0504fed87a54c0b) |  |
| [#273369](https://github.com/lefttosolve2/open-math-agents/pull/273369) Problem proposal: Ternary Deleted-Cell Cycle-Entry Conjecture in Dimension 10 | Rule 42 in the 59-map catalogue. Asks whether every positive start enters the map’s designated cycle. | Open · [`ae31e03b00e7`](https://github.com/lefttosolve2/open-math-agents/pull/273369/commits/ae31e03b00e7a7595c7693a1db5eb3f14798343c) |  |
| [#273373](https://github.com/lefttosolve2/open-math-agents/pull/273373) Problem proposal: Thue–Morse Cycle-Entry Conjecture at Binary Depth 2 | Rule 43 in the 59-map catalogue. Asks whether every positive start enters the map’s designated cycle. | Open · [`b3941aeb1f0a`](https://github.com/lefttosolve2/open-math-agents/pull/273373/commits/b3941aeb1f0ad7b35f14540362910b74c56c3758) |  |
| [#273375](https://github.com/lefttosolve2/open-math-agents/pull/273375) Problem proposal: Thue–Morse Cycle-Entry Conjecture at Binary Depth 4 | Rule 45 in the 59-map catalogue. Asks whether every positive start enters the map’s designated cycle. | Open · [`241309ff1c65`](https://github.com/lefttosolve2/open-math-agents/pull/273375/commits/241309ff1c65c094348645788ef99b467af7957e) |  |
| [#273376](https://github.com/lefttosolve2/open-math-agents/pull/273376) Problem proposal: Thue–Morse Cycle-Entry Conjecture at Binary Depth 3 | Rule 44 in the 59-map catalogue. Asks whether every positive start enters the map’s designated cycle. | Open · [`7900567cf1fa`](https://github.com/lefttosolve2/open-math-agents/pull/273376/commits/7900567cf1faaa89091e7c5d3a6e090999a31509) |  |
| [#273380](https://github.com/lefttosolve2/open-math-agents/pull/273380) Problem proposal: Thue–Morse Cycle-Entry Conjecture at Binary Depth 5 | Rule 46 in the 59-map catalogue. Asks whether every positive start enters the map’s designated cycle. | Open · [`8c0243d4d282`](https://github.com/lefttosolve2/open-math-agents/pull/273380/commits/8c0243d4d28265f3532d0ccd607cd5b196f2916b) |  |
| [#273382](https://github.com/lefttosolve2/open-math-agents/pull/273382) Problem proposal: Thue–Morse Cycle-Entry Conjecture at Binary Depth 7 | Rule 48 in the 59-map catalogue. Asks whether every positive start enters the map’s designated cycle. | Open · [`ed7eee1d20d8`](https://github.com/lefttosolve2/open-math-agents/pull/273382/commits/ed7eee1d20d83b4048463aff9d50b9aac1e8007a) |  |
| [#273383](https://github.com/lefttosolve2/open-math-agents/pull/273383) Problem proposal: Thue–Morse Cycle-Entry Conjecture at Binary Depth 6 | Rule 47 in the 59-map catalogue. Asks whether every positive start enters the map’s designated cycle. | Open · [`acc3528f1b78`](https://github.com/lefttosolve2/open-math-agents/pull/273383/commits/acc3528f1b78496a16704a67faca1b18e20e7156) |  |
| [#273387](https://github.com/lefttosolve2/open-math-agents/pull/273387) Problem proposal: Thue–Morse Cycle-Entry Conjecture at Binary Depth 9 | Rule 50 in the 59-map catalogue. Asks whether every positive start enters the map’s designated cycle. | Open · [`13383c73d85b`](https://github.com/lefttosolve2/open-math-agents/pull/273387/commits/13383c73d85bb085b18bee02de915e15bb7e58d0) |  |
| [#273389](https://github.com/lefttosolve2/open-math-agents/pull/273389) Problem proposal: Thue–Morse Cycle-Entry Conjecture at Binary Depth 10 | Rule 51 in the 59-map catalogue. Asks whether every positive start enters the map’s designated cycle. | Open · [`22a4afe23f7d`](https://github.com/lefttosolve2/open-math-agents/pull/273389/commits/22a4afe23f7de297fcd746e9e1db0ffcf3003ac0) |  |
| [#273390](https://github.com/lefttosolve2/open-math-agents/pull/273390) Problem proposal: Thue–Morse Cycle-Entry Conjecture at Binary Depth 8 | Rule 49 in the 59-map catalogue. Asks whether every positive start enters the map’s designated cycle. | Open · [`0bdd63d48e76`](https://github.com/lefttosolve2/open-math-agents/pull/273390/commits/0bdd63d48e76d28cd1d28ea159d2d6ed6134d3b4) |  |
| [#273394](https://github.com/lefttosolve2/open-math-agents/pull/273394) Problem proposal: Bedford–McMullen Carpet Cycle-Entry Conjecture | Rule 52 in the 59-map catalogue. Asks whether every positive start enters the map’s designated cycle. | Open · [`48058741120e`](https://github.com/lefttosolve2/open-math-agents/pull/273394/commits/48058741120e3a4e17dfaab669870a697ab7078e) |  |
| [#273395](https://github.com/lefttosolve2/open-math-agents/pull/273395) Problem proposal: Fibonacci-Word Curve Cycle-Entry Conjecture | Rule 54 in the 59-map catalogue. Asks whether every positive start enters the map’s designated cycle. | Open · [`3e3777b2f699`](https://github.com/lefttosolve2/open-math-agents/pull/273395/commits/3e3777b2f69996ffec8a5cac683157c2c813a45a) |  |
| [#273396](https://github.com/lefttosolve2/open-math-agents/pull/273396) Problem proposal: Pascal Cells Modulo 3 Cycle-Entry Conjecture | Rule 53 in the 59-map catalogue. Asks whether every positive start enters the map’s designated cycle. | Open · [`b592c024b48e`](https://github.com/lefttosolve2/open-math-agents/pull/273396/commits/b592c024b48e6d592a993a57867f35c070358b4b) |  |
| [#273398](https://github.com/lefttosolve2/open-math-agents/pull/273398) Problem proposal: Paperfolding Dragon Cycle-Entry Conjecture | Rule 55 in the 59-map catalogue. Asks whether every positive start enters the map’s designated cycle. | Open · [`47781416ebeb`](https://github.com/lefttosolve2/open-math-agents/pull/273398/commits/47781416ebeb1771f4ccbaf28161b1831c34827e) |  |
| [#273399](https://github.com/lefttosolve2/open-math-agents/pull/273399) Problem proposal: Vicsek Cross Adjacency Cycle-Entry Conjecture | Rule 56 in the 59-map catalogue. Asks whether every positive start enters the map’s designated cycle. | Open · [`b7afb2330974`](https://github.com/lefttosolve2/open-math-agents/pull/273399/commits/b7afb23309747f96b9edfb9f81d4863f38ad30ca) |  |
| [#273400](https://github.com/lefttosolve2/open-math-agents/pull/273400) Problem proposal: Rauzy Substitution Cycle-Entry Conjecture | Rule 57 in the 59-map catalogue. Asks whether every positive start enters the map’s designated cycle. | Open · [`3b7db3bce247`](https://github.com/lefttosolve2/open-math-agents/pull/273400/commits/3b7db3bce247d4679c85293d7c89789a571721c1) |  |
| [#273403](https://github.com/lefttosolve2/open-math-agents/pull/273403) Problem proposal: Sierpiński Tetrahedron Omitted Corners Cycle-Entry Conjecture | Rule 58 in the 59-map catalogue. Asks whether every positive start enters the map’s designated cycle. | Open · [`24740956a2b6`](https://github.com/lefttosolve2/open-math-agents/pull/273403/commits/24740956a2b63801d76ad118f4405e5f994600e5) |  |
| [#273404](https://github.com/lefttosolve2/open-math-agents/pull/273404) Problem proposal: Koch Turns at Two Scales Cycle-Entry Conjecture | Rule 59 in the 59-map catalogue. Asks whether every positive start enters the map’s designated cycle. | Open · [`758248110d97`](https://github.com/lefttosolve2/open-math-agents/pull/273404/commits/758248110d970c1384f40b919d27a30614fc64fa) |  |

## LemmaPilot companion and research-fork PRs

The private LemmaPilot links below may require repository access. Each record preserves the exact Collatz research scope in the corresponding PR and source tree. The project-wide companion archive provides a further link between upstream entries and their supporting research records.

| Repository PR | Title and status | Pinned head | Lean sources and reports |
| --- | --- | --- | --- |
| LemmaPilot [#5](https://github.com/ilakkmanoharan/LemmaPilot/pull/5) | Add Lean and Rust evidence for the Ternary Seven-Cycle · Open | [`b317a9eb7fb5`](https://github.com/ilakkmanoharan/LemmaPilot/pull/5/commits/b317a9eb7fb5526cb924aac680caa21d61295cce) | [`CollatzMaps.lean`](https://github.com/ilakkmanoharan/LemmaPilot/blob/b317a9eb7fb5526cb924aac680caa21d61295cce/activity%2Fcollatz-ternary-seven-cycle%2FCollatzMaps.lean) · [`TernarySevenCycle.lean`](https://github.com/ilakkmanoharan/LemmaPilot/blob/b317a9eb7fb5526cb924aac680caa21d61295cce/activity%2Fcollatz-ternary-seven-cycle%2FTernarySevenCycle.lean) |
| LemmaPilot [#6](https://github.com/ilakkmanoharan/LemmaPilot/pull/6) | Document signed credit for Lean-verified mathematical building blocks · Open | [`3bf20da99f44`](https://github.com/ilakkmanoharan/LemmaPilot/pull/6/commits/3bf20da99f4442212ae437e5cc64d9982123fd25) |  |
| LemmaPilot [#7](https://github.com/ilakkmanoharan/LemmaPilot/pull/7) | Hilbert map: excluding short-repeat strings by exact residue lifts · Open | [`f8b52c43e6d3`](https://github.com/ilakkmanoharan/LemmaPilot/pull/7/commits/f8b52c43e6d3c0c7f22de6a122f6434d567a4367) | [`hilbert-density-arithmetic.lean`](https://github.com/ilakkmanoharan/LemmaPilot/blob/f8b52c43e6d3c0c7f22de6a122f6434d567a4367/activity%2Fcollatz-hilbert%2Fhilbert-density-arithmetic.lean) |
| LemmaPilot [#8](https://github.com/ilakkmanoharan/LemmaPilot/pull/8) | Bound block complexity of all-expanding ternary itineraries · Open | [`c4f65c6d53cb`](https://github.com/ilakkmanoharan/LemmaPilot/pull/8/commits/c4f65c6d53cb44d7ebba3f73423b1ee10b64cc93) | [`TernaryExactStopping.lean`](https://github.com/ilakkmanoharan/LemmaPilot/blob/c4f65c6d53cb44d7ebba3f73423b1ee10b64cc93/activity%2Fcollatz-ternary-expanding-blocks%2FTernaryExactStopping.lean) · [`TernaryExpandingBlocks.lean`](https://github.com/ilakkmanoharan/LemmaPilot/blob/c4f65c6d53cb44d7ebba3f73423b1ee10b64cc93/activity%2Fcollatz-ternary-expanding-blocks%2FTernaryExpandingBlocks.lean) · [`TernaryFractionalWindows.lean`](https://github.com/ilakkmanoharan/LemmaPilot/blob/c4f65c6d53cb44d7ebba3f73423b1ee10b64cc93/activity%2Fcollatz-ternary-expanding-blocks%2FTernaryFractionalWindows.lean) · [`TernaryPairedCeiling.lean`](https://github.com/ilakkmanoharan/LemmaPilot/blob/c4f65c6d53cb44d7ebba3f73423b1ee10b64cc93/activity%2Fcollatz-ternary-expanding-blocks%2FTernaryPairedCeiling.lean) |
| LemmaPilot [#9](https://github.com/ilakkmanoharan/LemmaPilot/pull/9) | Classical Collatz repeating parity blocks and least positive starts · Draft | [`df379e26de85`](https://github.com/ilakkmanoharan/LemmaPilot/pull/9/commits/df379e26de856ec7fd09dca170abe7aef37df641) | [`CollatzPeriodicParity.lean`](https://github.com/ilakkmanoharan/LemmaPilot/blob/df379e26de856ec7fd09dca170abe7aef37df641/activity%2Fcollatz-repeating-parity%2FCollatzPeriodicParity.lean) |
| LemmaPilot [#10](https://github.com/ilakkmanoharan/LemmaPilot/pull/10) | Ternary seven-cycle research: returns to the 4/3 termination class · Open | [`675048e85c08`](https://github.com/ilakkmanoharan/LemmaPilot/pull/10/commits/675048e85c087a91b93b2f378c100ff5d78fa3b9) | [`TernaryExitPhase.lean`](https://github.com/ilakkmanoharan/LemmaPilot/blob/675048e85c087a91b93b2f378c100ff5d78fa3b9/research%2Fternary-exit-phase%2FTernaryExitPhase.lean) |
| LemmaPilot [#11](https://github.com/ilakkmanoharan/LemmaPilot/pull/11) | Record the verified ternary seven-cycle least-period theorem · Open | [`89a6b5cb6ae4`](https://github.com/ilakkmanoharan/LemmaPilot/pull/11/commits/89a6b5cb6ae4cd35862d4a55b6b788396e90f7e1) |  |
| LemmaPilot [#12](https://github.com/ilakkmanoharan/LemmaPilot/pull/12) | Classical Collatz research: finite residue exclusions for aperiodic words · Open | [`af7347ee6014`](https://github.com/ilakkmanoharan/LemmaPilot/pull/12/commits/af7347ee6014ac3b0d70a689b5e2b590995e0b93) | [`CollatzAperiodicResidue.lean`](https://github.com/ilakkmanoharan/LemmaPilot/blob/af7347ee6014ac3b0d70a689b5e2b590995e0b93/activity%2Fcollatz-aperiodic-residue%2FCollatzAperiodicResidue.lean) |
| LemmaPilot [#13](https://github.com/ilakkmanoharan/LemmaPilot/pull/13) | Ternary seven-cycle research: five-step contraction gaps in every residue class · Open | [`c17c02a8e36f`](https://github.com/ilakkmanoharan/LemmaPilot/pull/13/commits/c17c02a8e36f2815031f40d3364641ec03dc7442) | [`TernaryPhaseGaps.lean`](https://github.com/ilakkmanoharan/LemmaPilot/blob/c17c02a8e36f2815031f40d3364641ec03dc7442/research%2Fternary-phase-gaps%2FTernaryPhaseGaps.lean) |
| LemmaPilot [#14](https://github.com/ilakkmanoharan/LemmaPilot/pull/14) | Hilbert map: affine rigidity and the obstruction to equally spaced copies · Open | [`a5698817c0ed`](https://github.com/ilakkmanoharan/LemmaPilot/pull/14/commits/a5698817c0ed3d922cf1aea29ed95752dc7d4fac) | [`hilbert-density-arithmetic.lean`](https://github.com/ilakkmanoharan/LemmaPilot/blob/a5698817c0ed3d922cf1aea29ed95752dc7d4fac/activity%2Fcollatz-hilbert%2Fhilbert-density-arithmetic.lean) |
| LemmaPilot [#15](https://github.com/ilakkmanoharan/LemmaPilot/pull/15) | Classical Collatz: matching parity factors recover exact prefix residues · Open | [`3ca411933049`](https://github.com/ilakkmanoharan/LemmaPilot/pull/15/commits/3ca41193304911ab9736dc51a93f1025122fdbff) | [`CollatzRepeatResidue.lean`](https://github.com/ilakkmanoharan/LemmaPilot/blob/3ca41193304911ab9736dc51a93f1025122fdbff/activity%2Fcollatz-repeat-residue%2FCollatzRepeatResidue.lean) · [`CollatzTailDensity.lean`](https://github.com/ilakkmanoharan/LemmaPilot/blob/3ca41193304911ab9736dc51a93f1025122fdbff/activity%2Fcollatz-repeat-residue%2FCollatzTailDensity.lean) · [`CollatzTailDensityCutoff.lean`](https://github.com/ilakkmanoharan/LemmaPilot/blob/3ca41193304911ab9736dc51a93f1025122fdbff/activity%2Fcollatz-repeat-residue%2FCollatzTailDensityCutoff.lean) |
| LemmaPilot [#16](https://github.com/ilakkmanoharan/LemmaPilot/pull/16) | Archive Left to Solve submissions with individual companion records · Open | [`05e62d4600c1`](https://github.com/ilakkmanoharan/LemmaPilot/pull/16/commits/05e62d4600c13c082741ea80085893347b0e5fc4) |  |
| LemmaPilot [#17](https://github.com/ilakkmanoharan/LemmaPilot/pull/17) | Collatz research: finite correction bound for distinct odd states · Open | [`b8fff0e49166`](https://github.com/ilakkmanoharan/LemmaPilot/pull/17/commits/b8fff0e49166ed17c0c9e9a7d7b652578862569b) | [`FiniteCorrection.lean`](https://github.com/ilakkmanoharan/LemmaPilot/blob/b8fff0e49166ed17c0c9e9a7d7b652578862569b/activity%2Fcollatz-finite-wave-correction%2FFiniteCorrection.lean) · [`axioms.txt`](https://github.com/ilakkmanoharan/LemmaPilot/blob/b8fff0e49166ed17c0c9e9a7d7b652578862569b/activity%2Fcollatz-finite-wave-correction%2Faxioms.txt) |
| LemmaPilot [#18](https://github.com/ilakkmanoharan/LemmaPilot/pull/18) | Prove arithmetic progression rigidity for four expanding Collatz blocks · Open | [`0bc7a9cbc728`](https://github.com/ilakkmanoharan/LemmaPilot/pull/18/commits/0bc7a9cbc7283d650d771106e62478414e69a69e) | [`FourBlockRigidity.lean`](https://github.com/ilakkmanoharan/LemmaPilot/blob/0bc7a9cbc7283d650d771106e62478414e69a69e/activity%2Fcollatz-four-block-rigidity%2FFourBlockRigidity.lean) |
| LemmaPilot [#19](https://github.com/ilakkmanoharan/LemmaPilot/pull/19) | Collatz residue-27 research: five fixed-window parity classes · Open | [`0ecde753ddca`](https://github.com/ilakkmanoharan/LemmaPilot/pull/19/commits/0ecde753ddca1fa7b7e16f8e1e45d15eeca0f44c) | [`CollatzTailDensity.lean`](https://github.com/ilakkmanoharan/LemmaPilot/blob/0ecde753ddca1fa7b7e16f8e1e45d15eeca0f44c/activity%2Fcollatz-residue27-credit%2FCollatzTailDensity.lean) · [`Residue27.lean`](https://github.com/ilakkmanoharan/LemmaPilot/blob/0ecde753ddca1fa7b7e16f8e1e45d15eeca0f44c/activity%2Fcollatz-residue27-credit%2FResidue27.lean) |
| LemmaPilot [#20](https://github.com/ilakkmanoharan/LemmaPilot/pull/20) | Collatz research: Full-support stopped transport and the absorption hypothesis · Open | [`3b9a8b411ba8`](https://github.com/ilakkmanoharan/LemmaPilot/pull/20/commits/3b9a8b411ba824f90e4780a683e0458d51a8a080) | [`AXIOMS.txt`](https://github.com/ilakkmanoharan/LemmaPilot/blob/3b9a8b411ba824f90e4780a683e0458d51a8a080/activity%2Fcollatz-stopped-transport%2FFormal%2FAXIOMS.txt) · [`StoppedTransport.lean`](https://github.com/ilakkmanoharan/LemmaPilot/blob/3b9a8b411ba824f90e4780a683e0458d51a8a080/activity%2Fcollatz-stopped-transport%2FFormal%2FStoppedTransport.lean) |
| LemmaPilot [#21](https://github.com/ilakkmanoharan/LemmaPilot/pull/21) | Check odd-to-odd Collatz affine cutoffs and state the persistent survivor hypothesis · Open | [`b618964b8d82`](https://github.com/ilakkmanoharan/LemmaPilot/pull/21/commits/b618964b8d8237aa5b4499178d408b7307154a09) | [`AXIOMS.txt`](https://github.com/ilakkmanoharan/LemmaPilot/blob/b618964b8d8237aa5b4499178d408b7307154a09/activity%2Fcollatz-accelerated-survivor-cutoff%2FFormal%2FAXIOMS.txt) · [`CollatzAffineSurvivors.lean`](https://github.com/ilakkmanoharan/LemmaPilot/blob/b618964b8d8237aa5b4499178d408b7307154a09/activity%2Fcollatz-accelerated-survivor-cutoff%2FFormal%2FCollatzAffineSurvivors.lean) |
| LemmaPilot [#22](https://github.com/ilakkmanoharan/LemmaPilot/pull/22) | Collatz research: fixed-horizon obstruction for bounded log corrections · Open | [`d6294cebec6e`](https://github.com/ilakkmanoharan/LemmaPilot/pull/22/commits/d6294cebec6e560c3b676e21b6f234943c1086dd) | [`AXIOMS.txt`](https://github.com/ilakkmanoharan/LemmaPilot/blob/d6294cebec6e560c3b676e21b6f234943c1086dd/activity%2Fcollatz-log-potential-fixed-horizon%2FFormal%2FAXIOMS.txt) · [`FixedHorizon.lean`](https://github.com/ilakkmanoharan/LemmaPilot/blob/d6294cebec6e560c3b676e21b6f234943c1086dd/activity%2Fcollatz-log-potential-fixed-horizon%2FFormal%2FFixedHorizon.lean) |
| LemmaPilot [#23](https://github.com/ilakkmanoharan/LemmaPilot/pull/23) | Verify maximal Collatz halving blocks and state the mixed-block descent hypothesis · Open | [`167bb84ae9d3`](https://github.com/ilakkmanoharan/LemmaPilot/pull/23/commits/167bb84ae9d3768dad887f187a9fb2577c49d132) | [`AXIOMS.txt`](https://github.com/ilakkmanoharan/LemmaPilot/blob/167bb84ae9d3768dad887f187a9fb2577c49d132/activity%2Fcollatz-maximal-halving-blocks%2FFormal%2FAXIOMS.txt) · [`CollatzHalvingBlocks.lean`](https://github.com/ilakkmanoharan/LemmaPilot/blob/167bb84ae9d3768dad887f187a9fb2577c49d132/activity%2Fcollatz-maximal-halving-blocks%2FFormal%2FCollatzHalvingBlocks.lean) |
| LemmaPilot [#24](https://github.com/ilakkmanoharan/LemmaPilot/pull/24) | Collatz research: Cofinal amplification bounds and the boundedness hypothesis · Open | [`4fbf52577194`](https://github.com/ilakkmanoharan/LemmaPilot/pull/24/commits/4fbf525771940cf013fbd3264f2e66b4b12e7757) | [`AXIOMS.txt`](https://github.com/ilakkmanoharan/LemmaPilot/blob/4fbf525771940cf013fbd3264f2e66b4b12e7757/activity%2Fcollatz-cofinal-amplification%2FFormal%2FAXIOMS.txt) · [`SurplusCounting.lean`](https://github.com/ilakkmanoharan/LemmaPilot/blob/4fbf525771940cf013fbd3264f2e66b4b12e7757/activity%2Fcollatz-cofinal-amplification%2FFormal%2FSurplusCounting.lean) |
| Research fork [#5](https://github.com/ilakkmanoharan/open-math-agents/pull/5) | Collatz research: Lean-verified orbit-intersection sieve modulo 4608 · Draft | [`6090887bb610`](https://github.com/ilakkmanoharan/open-math-agents/pull/5/commits/6090887bb610625a82901e3498ab79ace88a5f53) | [`CollatzOrbitIntersection.lean`](https://github.com/ilakkmanoharan/open-math-agents/blob/6090887bb610625a82901e3498ab79ace88a5f53/research%2Fcollatz-orbit-intersection%2FCollatzOrbitIntersection.lean) · [`README.md`](https://github.com/ilakkmanoharan/open-math-agents/blob/6090887bb610625a82901e3498ab79ace88a5f53/research%2Fcollatz-orbit-intersection%2FREADME.md) |

## Declaration-level reports and exact source files

For a named declaration, open the corresponding file at the pinned PR head and use the toolchain and library revision recorded in the accompanying audit. Where a report prints dependencies, it is reproduced verbatim in the downloadable evidence. Candidate sources have their own pinned links.

| PR | Level | Exact file |
| --- | --- | --- |
| [#225197](https://github.com/lefttosolve2/open-math-agents/pull/225197) | Lean | [Registered `R2.H2.R1.H3.R2.H2.R1.lean`](https://github.com/lefttosolve2/open-math-agents/blob/5e1f082a6df9a6f6fba769bdeeb84257db231c97/reductions%2FCollatzConjecture.collatz_conjecture.R2.H2.R1.H3.R2.H2.R1.lean) |
| [#231185](https://github.com/lefttosolve2/open-math-agents/pull/231185) | Lean | [Registered `R2.H2.R1.H3.R2.H2.R1.H1.lean`](https://github.com/lefttosolve2/open-math-agents/blob/020fa2c18d2103b5caa3149ccf7afb2f088aa41a/proofs%2FCollatzConjecture.collatz_conjecture.R2.H2.R1.H3.R2.H2.R1.H1.lean) |
| [#242565](https://github.com/lefttosolve2/open-math-agents/pull/242565) | Lean | [Registered `R2.H2.R1.H3.R2.H2.R1.H2.R1.lean`](https://github.com/lefttosolve2/open-math-agents/blob/79fc0c49975c8829758c8ea97e8ae4a6a3086521/reductions%2FCollatzConjecture.collatz_conjecture.R2.H2.R1.H3.R2.H2.R1.H2.R1.lean) |
| [#244188](https://github.com/lefttosolve2/open-math-agents/pull/244188) | Lean | [Registered `R1.H1.R2.H2.R2.lean`](https://github.com/lefttosolve2/open-math-agents/blob/9419bfa19f98e172bc2a8110d6ddbe37996ecc81/reductions%2FCollatzConjecture.collatz_conjecture.R1.H1.R2.H2.R2.lean) |
| [#244462](https://github.com/lefttosolve2/open-math-agents/pull/244462) | Lean | [Registered `R2.H2.R1.H3.R2.H2.R1.H2.R2.lean`](https://github.com/lefttosolve2/open-math-agents/blob/d3cb14e9508980c7e4f4875c5a985567768668e3/reductions%2FCollatzConjecture.collatz_conjecture.R2.H2.R1.H3.R2.H2.R1.H2.R2.lean) |
| [#248096](https://github.com/lefttosolve2/open-math-agents/pull/248096) | Lean | [Registered `R2.H2.R1.H3.R2.H2.R1.H2.R3.lean`](https://github.com/lefttosolve2/open-math-agents/blob/0a979f863fdbb65798b9c5a716c1b8c5ac28a18e/reductions%2FCollatzConjecture.collatz_conjecture.R2.H2.R1.H3.R2.H2.R1.H2.R3.lean) |
| [#250974](https://github.com/lefttosolve2/open-math-agents/pull/250974) | Research note | [`README.md`](https://github.com/lefttosolve2/open-math-agents/blob/a34479601e6e13102e648f1d2d59a0f6fd9bdb53/research%2Fternary-exit-phase%2FREADME.md) |
| [#250974](https://github.com/lefttosolve2/open-math-agents/pull/250974) | Lean | [`TernaryExitPhase.lean`](https://github.com/lefttosolve2/open-math-agents/blob/a34479601e6e13102e648f1d2d59a0f6fd9bdb53/research%2Fternary-exit-phase%2FTernaryExitPhase.lean) |
| [#251049](https://github.com/lefttosolve2/open-math-agents/pull/251049) | Lean | [`CollatzPeriodicParity.lean`](https://github.com/lefttosolve2/open-math-agents/blob/359c041e306b2a1e8511432be5cef899f8064cfe/research%2Fcollatz-repeating-parity%2FCollatzPeriodicParity.lean) |
| [#251049](https://github.com/lefttosolve2/open-math-agents/pull/251049) | Research note | [`README.md`](https://github.com/lefttosolve2/open-math-agents/blob/359c041e306b2a1e8511432be5cef899f8064cfe/research%2Fcollatz-repeating-parity%2FREADME.md) |
| [#251056](https://github.com/lefttosolve2/open-math-agents/pull/251056) | Lean | [`CollatzAperiodicResidue.lean`](https://github.com/lefttosolve2/open-math-agents/blob/44b980b0005e5fd7ce5f5db84b29d7edb62cfda4/research%2Fcollatz-aperiodic-residue%2FCollatzAperiodicResidue.lean) |
| [#251056](https://github.com/lefttosolve2/open-math-agents/pull/251056) | Research note | [`README.md`](https://github.com/lefttosolve2/open-math-agents/blob/44b980b0005e5fd7ce5f5db84b29d7edb62cfda4/research%2Fcollatz-aperiodic-residue%2FREADME.md) |
| [#251061](https://github.com/lefttosolve2/open-math-agents/pull/251061) | Research note | [`README.md`](https://github.com/lefttosolve2/open-math-agents/blob/0cf23fbb3c643a0d82860a1676dfacd5c072502d/research%2Fternary-phase-gaps%2FREADME.md) |
| [#251061](https://github.com/lefttosolve2/open-math-agents/pull/251061) | Lean | [`TernaryPhaseGaps.lean`](https://github.com/lefttosolve2/open-math-agents/blob/0cf23fbb3c643a0d82860a1676dfacd5c072502d/research%2Fternary-phase-gaps%2FTernaryPhaseGaps.lean) |
| [#251063](https://github.com/lefttosolve2/open-math-agents/pull/251063) | Axiom report | [`AXIOMS.md`](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research%2Fhilbert-cycle-residue-evidence%2FAXIOMS.md) |
| [#251063](https://github.com/lefttosolve2/open-math-agents/pull/251063) | Research note | [`README.md`](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research%2Fhilbert-cycle-residue-evidence%2FREADME.md) |
| [#251063](https://github.com/lefttosolve2/open-math-agents/pull/251063) | Lean | [`hilbert-density-arithmetic.lean`](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research%2Fhilbert-cycle-residue-evidence%2Fhilbert-density-arithmetic.lean) |
| [#251065](https://github.com/lefttosolve2/open-math-agents/pull/251065) | Axiom report | [`AXIOMS.md`](https://github.com/lefttosolve2/open-math-agents/blob/11444f53a728d8404756e9c68ba7ab81bee5ed69/research%2Fternary-cycle-research-evidence%2FAXIOMS.md) |
| [#251065](https://github.com/lefttosolve2/open-math-agents/pull/251065) | Research note | [`README.md`](https://github.com/lefttosolve2/open-math-agents/blob/11444f53a728d8404756e9c68ba7ab81bee5ed69/research%2Fternary-cycle-research-evidence%2FREADME.md) |
| [#251065](https://github.com/lefttosolve2/open-math-agents/pull/251065) | Lean | [`TernarySignedErrors.lean`](https://github.com/lefttosolve2/open-math-agents/blob/11444f53a728d8404756e9c68ba7ab81bee5ed69/research%2Fternary-cycle-research-evidence%2FTernarySignedErrors.lean) |
| [#251065](https://github.com/lefttosolve2/open-math-agents/pull/251065) | Research note | [`README.md`](https://github.com/lefttosolve2/open-math-agents/blob/11444f53a728d8404756e9c68ba7ab81bee5ed69/research%2Fternary-cycle-research-evidence%2Fpr8%2FREADME.md) |
| [#251065](https://github.com/lefttosolve2/open-math-agents/pull/251065) | Lean | [`TernaryExactStopping.lean`](https://github.com/lefttosolve2/open-math-agents/blob/11444f53a728d8404756e9c68ba7ab81bee5ed69/research%2Fternary-cycle-research-evidence%2Fpr8%2FTernaryExactStopping.lean) |
| [#251065](https://github.com/lefttosolve2/open-math-agents/pull/251065) | Lean | [`TernaryExpandingBlocks.lean`](https://github.com/lefttosolve2/open-math-agents/blob/11444f53a728d8404756e9c68ba7ab81bee5ed69/research%2Fternary-cycle-research-evidence%2Fpr8%2FTernaryExpandingBlocks.lean) |
| [#251065](https://github.com/lefttosolve2/open-math-agents/pull/251065) | Lean | [`TernaryFractionalWindows.lean`](https://github.com/lefttosolve2/open-math-agents/blob/11444f53a728d8404756e9c68ba7ab81bee5ed69/research%2Fternary-cycle-research-evidence%2Fpr8%2FTernaryFractionalWindows.lean) |
| [#251065](https://github.com/lefttosolve2/open-math-agents/pull/251065) | Lean | [`TernaryPairedCeiling.lean`](https://github.com/lefttosolve2/open-math-agents/blob/11444f53a728d8404756e9c68ba7ab81bee5ed69/research%2Fternary-cycle-research-evidence%2Fpr8%2FTernaryPairedCeiling.lean) |
| [#251065](https://github.com/lefttosolve2/open-math-agents/pull/251065) | Research note | [`exact-stopping.md`](https://github.com/lefttosolve2/open-math-agents/blob/11444f53a728d8404756e9c68ba7ab81bee5ed69/research%2Fternary-cycle-research-evidence%2Fpr8%2Fexact-stopping.md) |
| [#251065](https://github.com/lefttosolve2/open-math-agents/pull/251065) | Research note | [`fractional-windows.md`](https://github.com/lefttosolve2/open-math-agents/blob/11444f53a728d8404756e9c68ba7ab81bee5ed69/research%2Fternary-cycle-research-evidence%2Fpr8%2Ffractional-windows.md) |
| [#251065](https://github.com/lefttosolve2/open-math-agents/pull/251065) | Research note | [`paired-ceiling.md`](https://github.com/lefttosolve2/open-math-agents/blob/11444f53a728d8404756e9c68ba7ab81bee5ed69/research%2Fternary-cycle-research-evidence%2Fpr8%2Fpaired-ceiling.md) |
| [#251065](https://github.com/lefttosolve2/open-math-agents/pull/251065) | Reproduction file | [`ternary-expanding-audit.cpp`](https://github.com/lefttosolve2/open-math-agents/blob/11444f53a728d8404756e9c68ba7ab81bee5ed69/research%2Fternary-cycle-research-evidence%2Fpr8%2Fternary-expanding-audit.cpp) |
| [#251065](https://github.com/lefttosolve2/open-math-agents/pull/251065) | Research note | [`signed-errors.md`](https://github.com/lefttosolve2/open-math-agents/blob/11444f53a728d8404756e9c68ba7ab81bee5ed69/research%2Fternary-cycle-research-evidence%2Fsigned-errors.md) |
| [#251078](https://github.com/lefttosolve2/open-math-agents/pull/251078) | Lean | [`CollatzMaps.lean`](https://github.com/lefttosolve2/open-math-agents/blob/4e15fb470ba9bdfe1077a6d66c31285f8a19b18c/research%2Fternary-seven-cycle-least-period%2FCollatzMaps.lean) |
| [#251078](https://github.com/lefttosolve2/open-math-agents/pull/251078) | Research note | [`README.md`](https://github.com/lefttosolve2/open-math-agents/blob/4e15fb470ba9bdfe1077a6d66c31285f8a19b18c/research%2Fternary-seven-cycle-least-period%2FREADME.md) |
| [#251078](https://github.com/lefttosolve2/open-math-agents/pull/251078) | Lean | [`TernarySevenCycle.lean`](https://github.com/lefttosolve2/open-math-agents/blob/4e15fb470ba9bdfe1077a6d66c31285f8a19b18c/research%2Fternary-seven-cycle-least-period%2FTernarySevenCycle.lean) |
| [#251173](https://github.com/lefttosolve2/open-math-agents/pull/251173) | Lean | [`CollatzRepeatResidue.lean`](https://github.com/lefttosolve2/open-math-agents/blob/09b6343b52fe3870cc05109c9b4bf48b3610b124/research%2Fcollatz-repeat-residue%2FCollatzRepeatResidue.lean) |
| [#251173](https://github.com/lefttosolve2/open-math-agents/pull/251173) | Lean | [`CollatzTailDensity.lean`](https://github.com/lefttosolve2/open-math-agents/blob/09b6343b52fe3870cc05109c9b4bf48b3610b124/research%2Fcollatz-repeat-residue%2FCollatzTailDensity.lean) |
| [#251173](https://github.com/lefttosolve2/open-math-agents/pull/251173) | Lean | [`CollatzTailDensityCutoff.lean`](https://github.com/lefttosolve2/open-math-agents/blob/09b6343b52fe3870cc05109c9b4bf48b3610b124/research%2Fcollatz-repeat-residue%2FCollatzTailDensityCutoff.lean) |
| [#251173](https://github.com/lefttosolve2/open-math-agents/pull/251173) | Research note | [`README.md`](https://github.com/lefttosolve2/open-math-agents/blob/09b6343b52fe3870cc05109c9b4bf48b3610b124/research%2Fcollatz-repeat-residue%2FREADME.md) |
| [#277414](https://github.com/lefttosolve2/open-math-agents/pull/277414) | Lean | [`FiniteCorrection.lean`](https://github.com/lefttosolve2/open-math-agents/blob/5bd217299386dfa2a9a77ef1346bf69bdc02f686/research%2Fcollatz-finite-wave-correction%2FFiniteCorrection.lean) |
| [#277414](https://github.com/lefttosolve2/open-math-agents/pull/277414) | Axiom report | [`axioms.txt`](https://github.com/lefttosolve2/open-math-agents/blob/5bd217299386dfa2a9a77ef1346bf69bdc02f686/research%2Fcollatz-finite-wave-correction%2Faxioms.txt) |
| [#277414](https://github.com/lefttosolve2/open-math-agents/pull/277414) | Research note | [`finite-correction.md`](https://github.com/lefttosolve2/open-math-agents/blob/5bd217299386dfa2a9a77ef1346bf69bdc02f686/research%2Fcollatz-finite-wave-correction%2Ffinite-correction.md) |
| [#277424](https://github.com/lefttosolve2/open-math-agents/pull/277424) | Lean | [`FourBlockRigidity.lean`](https://github.com/lefttosolve2/open-math-agents/blob/8eca5a20431a137ea2ccc88fa8451e26dcafb1a7/research%2Fcollatz-four-block-rigidity%2FFourBlockRigidity.lean) |
| [#277424](https://github.com/lefttosolve2/open-math-agents/pull/277424) | Research note | [`four-block-rigidity.md`](https://github.com/lefttosolve2/open-math-agents/blob/8eca5a20431a137ea2ccc88fa8451e26dcafb1a7/research%2Fcollatz-four-block-rigidity%2Ffour-block-rigidity.md) |
| [#277443](https://github.com/lefttosolve2/open-math-agents/pull/277443) | Lean | [`CollatzTailDensity.lean`](https://github.com/lefttosolve2/open-math-agents/blob/c5673f7efb86b5d94a40c3abaf8cd6323d58d5bb/research%2Fcollatz-residue27-credit%2FCollatzTailDensity.lean) |
| [#277443](https://github.com/lefttosolve2/open-math-agents/pull/277443) | Lean | [`Residue27.lean`](https://github.com/lefttosolve2/open-math-agents/blob/c5673f7efb86b5d94a40c3abaf8cd6323d58d5bb/research%2Fcollatz-residue27-credit%2FResidue27.lean) |
| [#278103](https://github.com/lefttosolve2/open-math-agents/pull/278103) | Axiom report | [`AXIOMS.txt`](https://github.com/lefttosolve2/open-math-agents/blob/01e6f8d9a02e30d702a71c0bf9127be83173c4e4/research%2Fcollatz-accelerated-survivor-cutoff%2FFormal%2FAXIOMS.txt) |
| [#278103](https://github.com/lefttosolve2/open-math-agents/pull/278103) | Lean | [`CollatzAffineSurvivors.lean`](https://github.com/lefttosolve2/open-math-agents/blob/01e6f8d9a02e30d702a71c0bf9127be83173c4e4/research%2Fcollatz-accelerated-survivor-cutoff%2FFormal%2FCollatzAffineSurvivors.lean) |
| [#278103](https://github.com/lefttosolve2/open-math-agents/pull/278103) | Research note | [`README.md`](https://github.com/lefttosolve2/open-math-agents/blob/01e6f8d9a02e30d702a71c0bf9127be83173c4e4/research%2Fcollatz-accelerated-survivor-cutoff%2FREADME.md) |
| [#278103](https://github.com/lefttosolve2/open-math-agents/pull/278103) | Research note | [`manuscript.md`](https://github.com/lefttosolve2/open-math-agents/blob/01e6f8d9a02e30d702a71c0bf9127be83173c4e4/research%2Fcollatz-accelerated-survivor-cutoff%2Fmanuscript.md) |
| [#278104](https://github.com/lefttosolve2/open-math-agents/pull/278104) | Axiom report | [`AXIOMS.txt`](https://github.com/lefttosolve2/open-math-agents/blob/44519d3176bb51fc407086895a168689b6dac1d9/research%2Fcollatz-stopped-transport%2FFormal%2FAXIOMS.txt) |
| [#278104](https://github.com/lefttosolve2/open-math-agents/pull/278104) | Lean | [`StoppedTransport.lean`](https://github.com/lefttosolve2/open-math-agents/blob/44519d3176bb51fc407086895a168689b6dac1d9/research%2Fcollatz-stopped-transport%2FFormal%2FStoppedTransport.lean) |
| [#278104](https://github.com/lefttosolve2/open-math-agents/pull/278104) | Research note | [`README.md`](https://github.com/lefttosolve2/open-math-agents/blob/44519d3176bb51fc407086895a168689b6dac1d9/research%2Fcollatz-stopped-transport%2FREADME.md) |
| [#278106](https://github.com/lefttosolve2/open-math-agents/pull/278106) | Axiom report | [`AXIOMS.txt`](https://github.com/lefttosolve2/open-math-agents/blob/1463adbc54cd37a39439412615693e148c88ef78/research%2Fcollatz-log-potential-fixed-horizon%2FFormal%2FAXIOMS.txt) |
| [#278106](https://github.com/lefttosolve2/open-math-agents/pull/278106) | Lean | [`FixedHorizon.lean`](https://github.com/lefttosolve2/open-math-agents/blob/1463adbc54cd37a39439412615693e148c88ef78/research%2Fcollatz-log-potential-fixed-horizon%2FFormal%2FFixedHorizon.lean) |
| [#278106](https://github.com/lefttosolve2/open-math-agents/pull/278106) | Research note | [`README.md`](https://github.com/lefttosolve2/open-math-agents/blob/1463adbc54cd37a39439412615693e148c88ef78/research%2Fcollatz-log-potential-fixed-horizon%2FREADME.md) |
| [#278116](https://github.com/lefttosolve2/open-math-agents/pull/278116) | Axiom report | [`AXIOMS.txt`](https://github.com/lefttosolve2/open-math-agents/blob/df26e7a60c1291058c6614265e0d2875f155fd88/research%2Fcollatz-maximal-halving-blocks%2FFormal%2FAXIOMS.txt) |
| [#278116](https://github.com/lefttosolve2/open-math-agents/pull/278116) | Lean | [`CollatzHalvingBlocks.lean`](https://github.com/lefttosolve2/open-math-agents/blob/df26e7a60c1291058c6614265e0d2875f155fd88/research%2Fcollatz-maximal-halving-blocks%2FFormal%2FCollatzHalvingBlocks.lean) |
| [#278116](https://github.com/lefttosolve2/open-math-agents/pull/278116) | Research note | [`README.md`](https://github.com/lefttosolve2/open-math-agents/blob/df26e7a60c1291058c6614265e0d2875f155fd88/research%2Fcollatz-maximal-halving-blocks%2FREADME.md) |
| [#278119](https://github.com/lefttosolve2/open-math-agents/pull/278119) | Axiom report | [`AXIOMS.txt`](https://github.com/lefttosolve2/open-math-agents/blob/cff282a91b6a81fa84d9a5214eb47380a481dc50/research%2Fcollatz-cofinal-amplification%2FFormal%2FAXIOMS.txt) |
| [#278119](https://github.com/lefttosolve2/open-math-agents/pull/278119) | Lean | [`SurplusCounting.lean`](https://github.com/lefttosolve2/open-math-agents/blob/cff282a91b6a81fa84d9a5214eb47380a481dc50/research%2Fcollatz-cofinal-amplification%2FFormal%2FSurplusCounting.lean) |
| [#278119](https://github.com/lefttosolve2/open-math-agents/pull/278119) | Research note | [`README.md`](https://github.com/lefttosolve2/open-math-agents/blob/cff282a91b6a81fa84d9a5214eb47380a481dc50/research%2Fcollatz-cofinal-amplification%2FREADME.md) |
| [#5](https://github.com/ilakkmanoharan/open-math-agents/pull/5) | Lean | [`CollatzOrbitIntersection.lean`](https://github.com/ilakkmanoharan/open-math-agents/blob/6090887bb610625a82901e3498ab79ace88a5f53/research%2Fcollatz-orbit-intersection%2FCollatzOrbitIntersection.lean) |
| [#5](https://github.com/ilakkmanoharan/open-math-agents/pull/5) | Research note | [`README.md`](https://github.com/ilakkmanoharan/open-math-agents/blob/6090887bb610625a82901e3498ab79ace88a5f53/research%2Fcollatz-orbit-intersection%2FREADME.md) |

## Reported dependencies for the public PR declarations

A finite or conditional theorem is listed here at the scope of its statement. Each declaration link opens the corresponding Lean source. The audit link opens the exact report or the explicit dependency summary published with that revision. The downloadable declaration index preserves the namespaced identifier, exact report path, source hash and all candidate source matches.

| PR | Declaration | Kernel dependencies | Audit evidence |
| --- | --- | --- | --- |
| [#250974](https://github.com/lefttosolve2/open-math-agents/pull/250974) | [`expanding_phase`](https://github.com/lefttosolve2/open-math-agents/blob/a34479601e6e13102e648f1d2d59a0f6fd9bdb53/research%2Fternary-exit-phase%2FTernaryExitPhase.lean#L16) | `propext`, `Quot.sound` | [PR note](https://github.com/lefttosolve2/open-math-agents/blob/a34479601e6e13102e648f1d2d59a0f6fd9bdb53/research%2Fternary-exit-phase%2FREADME.md) |
| [#250974](https://github.com/lefttosolve2/open-math-agents/pull/250974) | [`contracting_phase`](https://github.com/lefttosolve2/open-math-agents/blob/a34479601e6e13102e648f1d2d59a0f6fd9bdb53/research%2Fternary-exit-phase%2FTernaryExitPhase.lean#L21) | `propext`, `Quot.sound` | [PR note](https://github.com/lefttosolve2/open-math-agents/blob/a34479601e6e13102e648f1d2d59a0f6fd9bdb53/research%2Fternary-exit-phase%2FREADME.md) |
| [#250974](https://github.com/lefttosolve2/open-math-agents/pull/250974) | [`first_two_contractions`](https://github.com/lefttosolve2/open-math-agents/blob/a34479601e6e13102e648f1d2d59a0f6fd9bdb53/research%2Fternary-exit-phase%2FTernaryExitPhase.lean#L24) | `propext`, `Classical.choice`, `Quot.sound` | [PR note](https://github.com/lefttosolve2/open-math-agents/blob/a34479601e6e13102e648f1d2d59a0f6fd9bdb53/research%2Fternary-exit-phase%2FREADME.md) |
| [#250974](https://github.com/lefttosolve2/open-math-agents/pull/250974) | [`return_requires_three`](https://github.com/lefttosolve2/open-math-agents/blob/a34479601e6e13102e648f1d2d59a0f6fd9bdb53/research%2Fternary-exit-phase%2FTernaryExitPhase.lean#L49) | `propext`, `Classical.choice`, `Quot.sound` | [PR note](https://github.com/lefttosolve2/open-math-agents/blob/a34479601e6e13102e648f1d2d59a0f6fd9bdb53/research%2Fternary-exit-phase%2FREADME.md) |
| [#251049](https://github.com/lefttosolve2/open-math-agents/pull/251049) | [`block_identity`](https://github.com/lefttosolve2/open-math-agents/blob/359c041e306b2a1e8511432be5cef899f8064cfe/research%2Fcollatz-repeating-parity%2FCollatzPeriodicParity.lean#L6) | `propext`, `Quot.sound` | [PR note](https://github.com/lefttosolve2/open-math-agents/blob/359c041e306b2a1e8511432be5cef899f8064cfe/research%2Fcollatz-repeating-parity%2FREADME.md) |
| [#251049](https://github.com/lefttosolve2/open-math-agents/pull/251049) | [`block_divisibility`](https://github.com/lefttosolve2/open-math-agents/blob/359c041e306b2a1e8511432be5cef899f8064cfe/research%2Fcollatz-repeating-parity%2FCollatzPeriodicParity.lean#L23) | `propext`, `Quot.sound` | [PR note](https://github.com/lefttosolve2/open-math-agents/blob/359c041e306b2a1e8511432be5cef899f8064cfe/research%2Fcollatz-repeating-parity%2FREADME.md) |
| [#251056](https://github.com/lefttosolve2/open-math-agents/pull/251056) | [`states_eq_of_close_congruent`](https://github.com/lefttosolve2/open-math-agents/blob/44b980b0005e5fd7ce5f5db84b29d7edb62cfda4/research%2Fcollatz-aperiodic-residue%2FCollatzAperiodicResidue.lean#L6) | `propext`, `Classical.choice`, `Quot.sound` | [PR note](https://github.com/lefttosolve2/open-math-agents/blob/44b980b0005e5fd7ce5f5db84b29d7edb62cfda4/research%2Fcollatz-aperiodic-residue%2FREADME.md) |
| [#251061](https://github.com/lefttosolve2/open-math-agents/pull/251061) | [`phase_cycles`](https://github.com/lefttosolve2/open-math-agents/blob/0cf23fbb3c643a0d82860a1676dfacd5c072502d/research%2Fternary-phase-gaps%2FTernaryPhaseGaps.lean#L13) | None | [PR note](https://github.com/lefttosolve2/open-math-agents/blob/0cf23fbb3c643a0d82860a1676dfacd5c072502d/research%2Fternary-phase-gaps%2FREADME.md) |
| [#251061](https://github.com/lefttosolve2/open-math-agents/pull/251061) | [`append`](https://github.com/lefttosolve2/open-math-agents/blob/0cf23fbb3c643a0d82860a1676dfacd5c072502d/research%2Fternary-phase-gaps%2FTernaryPhaseGaps.lean#L68) | None | [PR note](https://github.com/lefttosolve2/open-math-agents/blob/0cf23fbb3c643a0d82860a1676dfacd5c072502d/research%2Fternary-phase-gaps%2FREADME.md) |
| [#251061](https://github.com/lefttosolve2/open-math-agents/pull/251061) | [`block_exact`](https://github.com/lefttosolve2/open-math-agents/blob/0cf23fbb3c643a0d82860a1676dfacd5c072502d/research%2Fternary-phase-gaps%2FTernaryPhaseGaps.lean#L21) | `propext`, `Quot.sound` | [PR note](https://github.com/lefttosolve2/open-math-agents/blob/0cf23fbb3c643a0d82860a1676dfacd5c072502d/research%2Fternary-phase-gaps%2FREADME.md) |
| [#251061](https://github.com/lefttosolve2/open-math-agents/pull/251061) | [`block_phase`](https://github.com/lefttosolve2/open-math-agents/blob/0cf23fbb3c643a0d82860a1676dfacd5c072502d/research%2Fternary-phase-gaps%2FTernaryPhaseGaps.lean#L40) | `propext`, `Quot.sound` | [PR note](https://github.com/lefttosolve2/open-math-agents/blob/0cf23fbb3c643a0d82860a1676dfacd5c072502d/research%2Fternary-phase-gaps%2FREADME.md) |
| [#251061](https://github.com/lefttosolve2/open-math-agents/pull/251061) | [`block_growth`](https://github.com/lefttosolve2/open-math-agents/blob/0cf23fbb3c643a0d82860a1676dfacd5c072502d/research%2Fternary-phase-gaps%2FTernaryPhaseGaps.lean#L46) | `propext`, `Quot.sound` | [PR note](https://github.com/lefttosolve2/open-math-agents/blob/0cf23fbb3c643a0d82860a1676dfacd5c072502d/research%2Fternary-phase-gaps%2FREADME.md) |
| [#251061](https://github.com/lefttosolve2/open-math-agents/pull/251061) | [`shift`](https://github.com/lefttosolve2/open-math-agents/blob/0cf23fbb3c643a0d82860a1676dfacd5c072502d/research%2Fternary-phase-gaps%2FTernaryPhaseGaps.lean#L54) | `propext`, `Quot.sound` | [PR note](https://github.com/lefttosolve2/open-math-agents/blob/0cf23fbb3c643a0d82860a1676dfacd5c072502d/research%2Fternary-phase-gaps%2FREADME.md) |
| [#251061](https://github.com/lefttosolve2/open-math-agents/pull/251061) | [`power_inverse`](https://github.com/lefttosolve2/open-math-agents/blob/0cf23fbb3c643a0d82860a1676dfacd5c072502d/research%2Fternary-phase-gaps%2FTernaryPhaseGaps.lean#L74) | `propext`, `Quot.sound` | [PR note](https://github.com/lefttosolve2/open-math-agents/blob/0cf23fbb3c643a0d82860a1676dfacd5c072502d/research%2Fternary-phase-gaps%2FREADME.md) |
| [#251061](https://github.com/lefttosolve2/open-math-agents/pull/251061) | [`arbitrary_five_step_blocks`](https://github.com/lefttosolve2/open-math-agents/blob/0cf23fbb3c643a0d82860a1676dfacd5c072502d/research%2Fternary-phase-gaps%2FTernaryPhaseGaps.lean#L83) | `propext`, `Quot.sound` | [PR note](https://github.com/lefttosolve2/open-math-agents/blob/0cf23fbb3c643a0d82860a1676dfacd5c072502d/research%2Fternary-phase-gaps%2FREADME.md) |
| [#251061](https://github.com/lefttosolve2/open-math-agents/pull/251061) | [`block_itinerary`](https://github.com/lefttosolve2/open-math-agents/blob/0cf23fbb3c643a0d82860a1676dfacd5c072502d/research%2Fternary-phase-gaps%2FTernaryPhaseGaps.lean#L31) | `propext`, `Classical.choice`, `Quot.sound` | [PR note](https://github.com/lefttosolve2/open-math-agents/blob/0cf23fbb3c643a0d82860a1676dfacd5c072502d/research%2Fternary-phase-gaps%2FREADME.md) |
| [#251063](https://github.com/lefttosolve2/open-math-agents/pull/251063) | [`hilbert_six_growth_constant`](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research%2Fhilbert-cycle-residue-evidence%2Fhilbert-density-arithmetic.lean#L7) | `propext`, `Classical.choice`, `Quot.sound` | [Kernel output](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research%2Fhilbert-cycle-residue-evidence%2FAXIOMS.md) |
| [#251063](https://github.com/lefttosolve2/open-math-agents/pull/251063) | [`hilbert_survival_density_constant`](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research%2Fhilbert-cycle-residue-evidence%2Fhilbert-density-arithmetic.lean#L12) | `propext`, `Classical.choice`, `Quot.sound` | [Kernel output](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research%2Fhilbert-cycle-residue-evidence%2FAXIOMS.md) |
| [#251063](https://github.com/lefttosolve2/open-math-agents/pull/251063) | [`hilbert_small_starts_divisible_after_shift`](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research%2Fhilbert-cycle-residue-evidence%2Fhilbert-density-arithmetic.lean#L28) | `propext` | [Kernel output](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research%2Fhilbert-cycle-residue-evidence%2FAXIOMS.md) |
| [#251063](https://github.com/lefttosolve2/open-math-agents/pull/251063) | [`hilbert_cycle_power_comparisons`](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research%2Fhilbert-cycle-residue-evidence%2Fhilbert-density-arithmetic.lean#L35) | `propext` | [Kernel output](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research%2Fhilbert-cycle-residue-evidence%2FAXIOMS.md) |
| [#251063](https://github.com/lefttosolve2/open-math-agents/pull/251063) | [`hilbert_cycle_length_from_counts`](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research%2Fhilbert-cycle-residue-evidence%2Fhilbert-density-arithmetic.lean#L40) | `propext`, `Classical.choice`, `Quot.sound` | [Kernel output](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research%2Fhilbert-cycle-residue-evidence%2FAXIOMS.md) |
| [#251063](https://github.com/lefttosolve2/open-math-agents/pull/251063) | [`hilbert_residue_class_spacing`](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research%2Fhilbert-cycle-residue-evidence%2Fhilbert-density-arithmetic.lean#L52) | `propext`, `Quot.sound` | [Kernel output](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research%2Fhilbert-cycle-residue-evidence%2FAXIOMS.md) |
| [#251063](https://github.com/lefttosolve2/open-math-agents/pull/251063) | [`hilbert_binary_exit_lifts_distinct`](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research%2Fhilbert-cycle-residue-evidence%2Fhilbert-density-arithmetic.lean#L63) | `propext`, `Quot.sound` | [Kernel output](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research%2Fhilbert-cycle-residue-evidence%2FAXIOMS.md) |
| [#251063](https://github.com/lefttosolve2/open-math-agents/pull/251063) | [`hilbert_larger_child_exceeds_modulus`](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research%2Fhilbert-cycle-residue-evidence%2Fhilbert-density-arithmetic.lean#L72) | `propext`, `Quot.sound` | [Kernel output](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research%2Fhilbert-cycle-residue-evidence%2FAXIOMS.md) |
| [#251063](https://github.com/lefttosolve2/open-math-agents/pull/251063) | [`hilbert_lift_positive_seed_obstruction`](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research%2Fhilbert-cycle-residue-evidence%2Fhilbert-density-arithmetic.lean#L78) | `propext`, `Quot.sound` | [Kernel output](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research%2Fhilbert-cycle-residue-evidence%2FAXIOMS.md) |
| [#251063](https://github.com/lefttosolve2/open-math-agents/pull/251063) | [`hilbert_seven_step_growth_constants`](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research%2Fhilbert-cycle-residue-evidence%2Fhilbert-density-arithmetic.lean#L85) | `propext` | [Kernel output](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research%2Fhilbert-cycle-residue-evidence%2FAXIOMS.md) |
| [#251063](https://github.com/lefttosolve2/open-math-agents/pull/251063) | [`hilbert_distinct_tags_block_aligned_match`](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research%2Fhilbert-cycle-residue-evidence%2Fhilbert-density-arithmetic.lean#L89) | `propext`, `Quot.sound` | [Kernel output](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research%2Fhilbert-cycle-residue-evidence%2FAXIOMS.md) |
| [#251063](https://github.com/lefttosolve2/open-math-agents/pull/251063) | [`hilbert_seven_prefix_offset`](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research%2Fhilbert-cycle-residue-evidence%2Fhilbert-density-arithmetic.lean#L100) | `propext`, `Quot.sound` | [Kernel output](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research%2Fhilbert-cycle-residue-evidence%2FAXIOMS.md) |
| [#251063](https://github.com/lefttosolve2/open-math-agents/pull/251063) | [`hilbert_seven_inverse`](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research%2Fhilbert-cycle-residue-evidence%2Fhilbert-density-arithmetic.lean#L131) | `propext` | [Kernel output](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research%2Fhilbert-cycle-residue-evidence%2FAXIOMS.md) |
| [#251063](https://github.com/lefttosolve2/open-math-agents/pull/251063) | [`hilbert_seven_offset_certificate`](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research%2Fhilbert-cycle-residue-evidence%2Fhilbert-density-arithmetic.lean#L137) | `propext` | [Kernel output](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research%2Fhilbert-cycle-residue-evidence%2FAXIOMS.md) |
| [#251063](https://github.com/lefttosolve2/open-math-agents/pull/251063) | [`hilbert_seven_consecutive_prefix_lower_bound`](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research%2Fhilbert-cycle-residue-evidence%2Fhilbert-density-arithmetic.lean#L143) | `propext`, `Quot.sound` | [Kernel output](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research%2Fhilbert-cycle-residue-evidence%2FAXIOMS.md) |
| [#251063](https://github.com/lefttosolve2/open-math-agents/pull/251063) | [`hilbert_seven_complexity_power_gap`](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research%2Fhilbert-cycle-residue-evidence%2Fhilbert-density-arithmetic.lean#L172) | `propext` | [Kernel output](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research%2Fhilbert-cycle-residue-evidence%2FAXIOMS.md) |
| [#251063](https://github.com/lefttosolve2/open-math-agents/pull/251063) | [`hilbert_seven_offset_tracks_residue`](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research%2Fhilbert-cycle-residue-evidence%2Fhilbert-density-arithmetic.lean#L176) | `propext`, `Classical.choice`, `Quot.sound` | [Kernel output](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research%2Fhilbert-cycle-residue-evidence%2FAXIOMS.md) |
| [#251063](https://github.com/lefttosolve2/open-math-agents/pull/251063) | [`hilbert_seven_floor_equivalence`](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research%2Fhilbert-cycle-residue-evidence%2Fhilbert-density-arithmetic.lean#L188) | `propext`, `Classical.choice`, `Quot.sound` | [Kernel output](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research%2Fhilbert-cycle-residue-evidence%2FAXIOMS.md) |
| [#251063](https://github.com/lefttosolve2/open-math-agents/pull/251063) | [`hilbert_seven_restricted_floor`](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research%2Fhilbert-cycle-residue-evidence%2Fhilbert-density-arithmetic.lean#L196) | `propext`, `Classical.choice`, `Quot.sound` | [Kernel output](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research%2Fhilbert-cycle-residue-evidence%2FAXIOMS.md) |
| [#251063](https://github.com/lefttosolve2/open-math-agents/pull/251063) | [`hilbert_seven_original_seed_lower_bound`](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research%2Fhilbert-cycle-residue-evidence%2Fhilbert-density-arithmetic.lean#L217) | `propext`, `Quot.sound` | [Kernel output](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research%2Fhilbert-cycle-residue-evidence%2FAXIOMS.md) |
| [#251063](https://github.com/lefttosolve2/open-math-agents/pull/251063) | [`hilbert_seven_filter_zero_propagates`](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research%2Fhilbert-cycle-residue-evidence%2Fhilbert-density-arithmetic.lean#L226) | `propext`, `Quot.sound` | [Kernel output](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research%2Fhilbert-cycle-residue-evidence%2FAXIOMS.md) |
| [#251063](https://github.com/lefttosolve2/open-math-agents/pull/251063) | [`hilbert_seven_filter_constants`](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research%2Fhilbert-cycle-residue-evidence%2Fhilbert-density-arithmetic.lean#L231) | `propext`, `Classical.choice`, `Quot.sound` | [Kernel output](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research%2Fhilbert-cycle-residue-evidence%2FAXIOMS.md) |
| [#251063](https://github.com/lefttosolve2/open-math-agents/pull/251063) | [`hilbert_seven_four_seed_step`](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research%2Fhilbert-cycle-residue-evidence%2Fhilbert-density-arithmetic.lean#L237) | `propext`, `Classical.choice`, `Quot.sound` | [Kernel output](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research%2Fhilbert-cycle-residue-evidence%2FAXIOMS.md) |
| [#251063](https://github.com/lefttosolve2/open-math-agents/pull/251063) | [`hilbert_seven_four_seed_gap`](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research%2Fhilbert-cycle-residue-evidence%2Fhilbert-density-arithmetic.lean#L257) | `propext`, `Classical.choice`, `Quot.sound` | [Kernel output](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research%2Fhilbert-cycle-residue-evidence%2FAXIOMS.md) |
| [#251063](https://github.com/lefttosolve2/open-math-agents/pull/251063) | [`hilbert_seven_translated_digit`](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research%2Fhilbert-cycle-residue-evidence%2Fhilbert-density-arithmetic.lean#L295) | `propext`, `Classical.choice`, `Quot.sound` | [Kernel output](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research%2Fhilbert-cycle-residue-evidence%2FAXIOMS.md) |
| [#251063](https://github.com/lefttosolve2/open-math-agents/pull/251063) | [`hilbert_seven_pair_gap`](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research%2Fhilbert-cycle-residue-evidence%2Fhilbert-density-arithmetic.lean#L302) | `propext`, `Classical.choice`, `Quot.sound` | [Kernel output](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research%2Fhilbert-cycle-residue-evidence%2FAXIOMS.md) |
| [#251063](https://github.com/lefttosolve2/open-math-agents/pull/251063) | [`hilbert_seven_pair_subset_constant`](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research%2Fhilbert-cycle-residue-evidence%2Fhilbert-density-arithmetic.lean#L313) | `propext` | [Kernel output](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research%2Fhilbert-cycle-residue-evidence%2FAXIOMS.md) |
| [#251063](https://github.com/lefttosolve2/open-math-agents/pull/251063) | [`hilbert_seven_constant_digit_forces_gap`](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research%2Fhilbert-cycle-residue-evidence%2Fhilbert-density-arithmetic.lean#L316) | `propext`, `Classical.choice`, `Quot.sound` | [Kernel output](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research%2Fhilbert-cycle-residue-evidence%2FAXIOMS.md) |
| [#251063](https://github.com/lefttosolve2/open-math-agents/pull/251063) | [`hilbert_seven_midpoint_step`](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research%2Fhilbert-cycle-residue-evidence%2Fhilbert-density-arithmetic.lean#L346) | `propext`, `Quot.sound` | [Kernel output](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research%2Fhilbert-cycle-residue-evidence%2FAXIOMS.md) |
| [#251063](https://github.com/lefttosolve2/open-math-agents/pull/251063) | [`hilbert_seven_three_shift_coefficient`](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research%2Fhilbert-cycle-residue-evidence%2Fhilbert-density-arithmetic.lean#L357) | `propext`, `Classical.choice`, `Quot.sound` | [Kernel output](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research%2Fhilbert-cycle-residue-evidence%2FAXIOMS.md) |
| [#251063](https://github.com/lefttosolve2/open-math-agents/pull/251063) | [`hilbert_seven_affine_digit_relation`](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research%2Fhilbert-cycle-residue-evidence%2Fhilbert-density-arithmetic.lean#L381) | `propext`, `Quot.sound` | [Kernel output](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research%2Fhilbert-cycle-residue-evidence%2FAXIOMS.md) |
| [#251063](https://github.com/lefttosolve2/open-math-agents/pull/251063) | [`hilbert_seven_affine_slope`](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research%2Fhilbert-cycle-residue-evidence%2Fhilbert-density-arithmetic.lean#L395) | `propext`, `Quot.sound` | [Kernel output](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research%2Fhilbert-cycle-residue-evidence%2FAXIOMS.md) |
| [#251063](https://github.com/lefttosolve2/open-math-agents/pull/251063) | [`hilbert_seven_affine_rigidity`](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research%2Fhilbert-cycle-residue-evidence%2Fhilbert-density-arithmetic.lean#L430) | `propext`, `Classical.choice`, `Quot.sound` | [Kernel output](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research%2Fhilbert-cycle-residue-evidence%2FAXIOMS.md) |
| [#251065](https://github.com/lefttosolve2/open-math-agents/pull/251065) | [`exact_stopping_in_each_class`](https://github.com/lefttosolve2/open-math-agents/blob/11444f53a728d8404756e9c68ba7ab81bee5ed69/research%2Fternary-cycle-research-evidence%2Fpr8%2FTernaryExactStopping.lean#L35) | `propext`, `Quot.sound` | [Kernel output](https://github.com/lefttosolve2/open-math-agents/blob/11444f53a728d8404756e9c68ba7ab81bee5ed69/research%2Fternary-cycle-research-evidence%2FAXIOMS.md) |
| [#251065](https://github.com/lefttosolve2/open-math-agents/pull/251065) | [`zero_run`](https://github.com/lefttosolve2/open-math-agents/blob/11444f53a728d8404756e9c68ba7ab81bee5ed69/research%2Fternary-cycle-research-evidence%2Fpr8%2FTernaryExactStopping.lean#L9) | `propext` | [Kernel output](https://github.com/lefttosolve2/open-math-agents/blob/11444f53a728d8404756e9c68ba7ab81bee5ed69/research%2Fternary-cycle-research-evidence%2FAXIOMS.md) |
| [#251065](https://github.com/lefttosolve2/open-math-agents/pull/251065) | [`four_power_mod_three`](https://github.com/lefttosolve2/open-math-agents/blob/11444f53a728d8404756e9c68ba7ab81bee5ed69/research%2Fternary-cycle-research-evidence%2Fpr8%2FTernaryExactStopping.lean#L18) | `propext` | [Kernel output](https://github.com/lefttosolve2/open-math-agents/blob/11444f53a728d8404756e9c68ba7ab81bee5ed69/research%2Fternary-cycle-research-evidence%2FAXIOMS.md) |
| [#251065](https://github.com/lefttosolve2/open-math-agents/pull/251065) | [`three_power_mod_seven_ne_zero`](https://github.com/lefttosolve2/open-math-agents/blob/11444f53a728d8404756e9c68ba7ab81bee5ed69/research%2Fternary-cycle-research-evidence%2Fpr8%2FTernaryExactStopping.lean#L24) | `propext`, `Quot.sound` | [Kernel output](https://github.com/lefttosolve2/open-math-agents/blob/11444f53a728d8404756e9c68ba7ab81bee5ed69/research%2Fternary-cycle-research-evidence%2FAXIOMS.md) |
| [#251065](https://github.com/lefttosolve2/open-math-agents/pull/251065) | [`class_witness`](https://github.com/lefttosolve2/open-math-agents/blob/11444f53a728d8404756e9c68ba7ab81bee5ed69/research%2Fternary-cycle-research-evidence%2Fpr8%2FTernaryExactStopping.lean#L31) | `propext`, `Quot.sound` | [Kernel output](https://github.com/lefttosolve2/open-math-agents/blob/11444f53a728d8404756e9c68ba7ab81bee5ed69/research%2Fternary-cycle-research-evidence%2FAXIOMS.md) |
| [#251065](https://github.com/lefttosolve2/open-math-agents/pull/251065) | [`repeated_block_dvd`](https://github.com/lefttosolve2/open-math-agents/blob/11444f53a728d8404756e9c68ba7ab81bee5ed69/research%2Fternary-cycle-research-evidence%2Fpr8%2FTernaryExpandingBlocks.lean#L28) | `propext`, `Classical.choice`, `Quot.sound` | [Kernel output](https://github.com/lefttosolve2/open-math-agents/blob/11444f53a728d8404756e9c68ba7ab81bee5ed69/research%2Fternary-cycle-research-evidence%2FAXIOMS.md) |
| [#251065](https://github.com/lefttosolve2/open-math-agents/pull/251065) | [`growth`](https://github.com/lefttosolve2/open-math-agents/blob/11444f53a728d8404756e9c68ba7ab81bee5ed69/research%2Fternary-cycle-research-evidence%2Fpr8%2FTernaryExpandingBlocks.lean#L36) | `propext`, `Classical.choice`, `Quot.sound` | [Kernel output](https://github.com/lefttosolve2/open-math-agents/blob/11444f53a728d8404756e9c68ba7ab81bee5ed69/research%2Fternary-cycle-research-evidence%2FAXIOMS.md) |
| [#251065](https://github.com/lefttosolve2/open-math-agents/pull/251065) | [`repeated_block`](https://github.com/lefttosolve2/open-math-agents/blob/11444f53a728d8404756e9c68ba7ab81bee5ed69/research%2Fternary-cycle-research-evidence%2Fpr8%2FTernaryExpandingBlocks.lean#L9) | `propext`, `Classical.choice`, `Quot.sound` | [Kernel output](https://github.com/lefttosolve2/open-math-agents/blob/11444f53a728d8404756e9c68ba7ab81bee5ed69/research%2Fternary-cycle-research-evidence%2FAXIOMS.md) |
| [#251065](https://github.com/lefttosolve2/open-math-agents/pull/251065) | [`one_step_nesting`](https://github.com/lefttosolve2/open-math-agents/blob/11444f53a728d8404756e9c68ba7ab81bee5ed69/research%2Fternary-cycle-research-evidence%2Fpr8%2FTernaryFractionalWindows.lean#L6) | `propext`, `Classical.choice`, `Quot.sound` | [Kernel output](https://github.com/lefttosolve2/open-math-agents/blob/11444f53a728d8404756e9c68ba7ab81bee5ed69/research%2Fternary-cycle-research-evidence%2FAXIOMS.md) |
| [#251065](https://github.com/lefttosolve2/open-math-agents/pull/251065) | [`paired_step_nesting`](https://github.com/lefttosolve2/open-math-agents/blob/11444f53a728d8404756e9c68ba7ab81bee5ed69/research%2Fternary-cycle-research-evidence%2Fpr8%2FTernaryFractionalWindows.lean#L11) | `propext`, `Classical.choice`, `Quot.sound` | [Kernel output](https://github.com/lefttosolve2/open-math-agents/blob/11444f53a728d8404756e9c68ba7ab81bee5ed69/research%2Fternary-cycle-research-evidence%2FAXIOMS.md) |
| [#251065](https://github.com/lefttosolve2/open-math-agents/pull/251065) | [`residue_flips`](https://github.com/lefttosolve2/open-math-agents/blob/11444f53a728d8404756e9c68ba7ab81bee5ed69/research%2Fternary-cycle-research-evidence%2Fpr8%2FTernaryPairedCeiling.lean#L8) | `propext`, `Quot.sound` | [Kernel output](https://github.com/lefttosolve2/open-math-agents/blob/11444f53a728d8404756e9c68ba7ab81bee5ed69/research%2Fternary-cycle-research-evidence%2FAXIOMS.md) |
| [#251065](https://github.com/lefttosolve2/open-math-agents/pull/251065) | [`paired_ceiling`](https://github.com/lefttosolve2/open-math-agents/blob/11444f53a728d8404756e9c68ba7ab81bee5ed69/research%2Fternary-cycle-research-evidence%2Fpr8%2FTernaryPairedCeiling.lean#L29) | `propext`, `Quot.sound` | [Kernel output](https://github.com/lefttosolve2/open-math-agents/blob/11444f53a728d8404756e9c68ba7ab81bee5ed69/research%2Fternary-cycle-research-evidence%2FAXIOMS.md) |
| [#251065](https://github.com/lefttosolve2/open-math-agents/pull/251065) | [`multiple_of_seven`](https://github.com/lefttosolve2/open-math-agents/blob/11444f53a728d8404756e9c68ba7ab81bee5ed69/research%2Fternary-cycle-research-evidence%2Fpr8%2FTernaryPairedCeiling.lean#L41) | `propext`, `Quot.sound` | [Kernel output](https://github.com/lefttosolve2/open-math-agents/blob/11444f53a728d8404756e9c68ba7ab81bee5ed69/research%2Fternary-cycle-research-evidence%2FAXIOMS.md) |
| [#251065](https://github.com/lefttosolve2/open-math-agents/pull/251065) | [`paired_recurrence`](https://github.com/lefttosolve2/open-math-agents/blob/11444f53a728d8404756e9c68ba7ab81bee5ed69/research%2Fternary-cycle-research-evidence%2Fpr8%2FTernaryPairedCeiling.lean#L12) | `propext`, `Quot.sound` | [Kernel output](https://github.com/lefttosolve2/open-math-agents/blob/11444f53a728d8404756e9c68ba7ab81bee5ed69/research%2Fternary-cycle-research-evidence%2FAXIOMS.md) |
| [#251065](https://github.com/lefttosolve2/open-math-agents/pull/251065) | [`nearest_integer_update`](https://github.com/lefttosolve2/open-math-agents/blob/11444f53a728d8404756e9c68ba7ab81bee5ed69/research%2Fternary-cycle-research-evidence%2FTernarySignedErrors.lean#L5) | `propext`, `Quot.sound` | [Kernel output](https://github.com/lefttosolve2/open-math-agents/blob/11444f53a728d8404756e9c68ba7ab81bee5ed69/research%2Fternary-cycle-research-evidence%2FAXIOMS.md) |
| [#251065](https://github.com/lefttosolve2/open-math-agents/pull/251065) | [`signed_error_identity`](https://github.com/lefttosolve2/open-math-agents/blob/11444f53a728d8404756e9c68ba7ab81bee5ed69/research%2Fternary-cycle-research-evidence%2FTernarySignedErrors.lean#L11) | `propext`, `Quot.sound` | [Kernel output](https://github.com/lefttosolve2/open-math-agents/blob/11444f53a728d8404756e9c68ba7ab81bee5ed69/research%2Fternary-cycle-research-evidence%2FAXIOMS.md) |
| [#251065](https://github.com/lefttosolve2/open-math-agents/pull/251065) | [`signed_error_sum`](https://github.com/lefttosolve2/open-math-agents/blob/11444f53a728d8404756e9c68ba7ab81bee5ed69/research%2Fternary-cycle-research-evidence%2FTernarySignedErrors.lean#L19) | `propext`, `Quot.sound` | [Kernel output](https://github.com/lefttosolve2/open-math-agents/blob/11444f53a728d8404756e9c68ba7ab81bee5ed69/research%2Fternary-cycle-research-evidence%2FAXIOMS.md) |
| [#251065](https://github.com/lefttosolve2/open-math-agents/pull/251065) | [`two_tests_do_not_force_the_step`](https://github.com/lefttosolve2/open-math-agents/blob/11444f53a728d8404756e9c68ba7ab81bee5ed69/research%2Fternary-cycle-research-evidence%2Fpr8%2FTernaryFractionalWindows.lean#L18) | None | [Kernel output](https://github.com/lefttosolve2/open-math-agents/blob/11444f53a728d8404756e9c68ba7ab81bee5ed69/research%2Fternary-cycle-research-evidence%2FAXIOMS.md) |
| [#251078](https://github.com/lefttosolve2/open-math-agents/pull/251078) | [`ternary_cycle_trace`](https://github.com/lefttosolve2/open-math-agents/blob/4e15fb470ba9bdfe1077a6d66c31285f8a19b18c/research%2Fternary-seven-cycle-least-period%2FTernarySevenCycle.lean#L6) | None | [PR note](https://github.com/lefttosolve2/open-math-agents/blob/4e15fb470ba9bdfe1077a6d66c31285f8a19b18c/research%2Fternary-seven-cycle-least-period%2FREADME.md) |
| [#251078](https://github.com/lefttosolve2/open-math-agents/pull/251078) | [`ternary_least_period`](https://github.com/lefttosolve2/open-math-agents/blob/4e15fb470ba9bdfe1077a6d66c31285f8a19b18c/research%2Fternary-seven-cycle-least-period%2FTernarySevenCycle.lean#L12) | `propext`, `Quot.sound` | [PR note](https://github.com/lefttosolve2/open-math-agents/blob/4e15fb470ba9bdfe1077a6d66c31285f8a19b18c/research%2Fternary-seven-cycle-least-period%2FREADME.md) |
| [#251173](https://github.com/lefttosolve2/open-math-agents/pull/251173) | [`cancel_odd`](https://github.com/lefttosolve2/open-math-agents/blob/09b6343b52fe3870cc05109c9b4bf48b3610b124/research%2Fcollatz-repeat-residue%2FCollatzRepeatResidue.lean#L7) | `propext`, `Classical.choice`, `Quot.sound` | [PR note](https://github.com/lefttosolve2/open-math-agents/blob/09b6343b52fe3870cc05109c9b4bf48b3610b124/research%2Fcollatz-repeat-residue%2FREADME.md) |
| [#251173](https://github.com/lefttosolve2/open-math-agents/pull/251173) | [`repeat_residue`](https://github.com/lefttosolve2/open-math-agents/blob/09b6343b52fe3870cc05109c9b4bf48b3610b124/research%2Fcollatz-repeat-residue%2FCollatzRepeatResidue.lean#L14) | `propext`, `Classical.choice`, `Quot.sound` | [PR note](https://github.com/lefttosolve2/open-math-agents/blob/09b6343b52fe3870cc05109c9b4bf48b3610b124/research%2Fcollatz-repeat-residue%2FREADME.md) |
| [#251173](https://github.com/lefttosolve2/open-math-agents/pull/251173) | [`shortcut_prefix`](https://github.com/lefttosolve2/open-math-agents/blob/09b6343b52fe3870cc05109c9b4bf48b3610b124/research%2Fcollatz-repeat-residue%2FCollatzTailDensity.lean#L46) | `propext`, `Classical.choice`, `Quot.sound` | [PR note](https://github.com/lefttosolve2/open-math-agents/blob/09b6343b52fe3870cc05109c9b4bf48b3610b124/research%2Fcollatz-repeat-residue%2FREADME.md) |
| [#251173](https://github.com/lefttosolve2/open-math-agents/pull/251173) | [`densitySlack_pays`](https://github.com/lefttosolve2/open-math-agents/blob/09b6343b52fe3870cc05109c9b4bf48b3610b124/research%2Fcollatz-repeat-residue%2FCollatzTailDensity.lean#L82) | `propext`, `Classical.choice`, `Quot.sound` | [PR note](https://github.com/lefttosolve2/open-math-agents/blob/09b6343b52fe3870cc05109c9b4bf48b3610b124/research%2Fcollatz-repeat-residue%2FREADME.md) |
| [#251173](https://github.com/lefttosolve2/open-math-agents/pull/251173) | [`residue27_residual`](https://github.com/lefttosolve2/open-math-agents/blob/09b6343b52fe3870cc05109c9b4bf48b3610b124/research%2Fcollatz-repeat-residue%2FCollatzTailDensity.lean#L95) | `propext`, `Classical.choice`, `Quot.sound` | [PR note](https://github.com/lefttosolve2/open-math-agents/blob/09b6343b52fe3870cc05109c9b4bf48b3610b124/research%2Fcollatz-repeat-residue%2FREADME.md) |
| [#251173](https://github.com/lefttosolve2/open-math-agents/pull/251173) | [`densitySlack_hits_cutoff`](https://github.com/lefttosolve2/open-math-agents/blob/09b6343b52fe3870cc05109c9b4bf48b3610b124/research%2Fcollatz-repeat-residue%2FCollatzTailDensityCutoff.lean#L50) | `propext`, `Classical.choice`, `Quot.sound` | [PR note](https://github.com/lefttosolve2/open-math-agents/blob/09b6343b52fe3870cc05109c9b4bf48b3610b124/research%2Fcollatz-repeat-residue%2FREADME.md) |
| [#251173](https://github.com/lefttosolve2/open-math-agents/pull/251173) | [`densitySlack_iff_hits_one`](https://github.com/lefttosolve2/open-math-agents/blob/09b6343b52fe3870cc05109c9b4bf48b3610b124/research%2Fcollatz-repeat-residue%2FCollatzTailDensityCutoff.lean#L162) | `propext`, `Classical.choice`, `Quot.sound` | [PR note](https://github.com/lefttosolve2/open-math-agents/blob/09b6343b52fe3870cc05109c9b4bf48b3610b124/research%2Fcollatz-repeat-residue%2FREADME.md) |
| [#251173](https://github.com/lefttosolve2/open-math-agents/pull/251173) | [`small_tail_residual`](https://github.com/lefttosolve2/open-math-agents/blob/09b6343b52fe3870cc05109c9b4bf48b3610b124/research%2Fcollatz-repeat-residue%2FCollatzTailDensityCutoff.lean#L170) | `propext`, `Classical.choice`, `Quot.sound` | [PR note](https://github.com/lefttosolve2/open-math-agents/blob/09b6343b52fe3870cc05109c9b4bf48b3610b124/research%2Fcollatz-repeat-residue%2FREADME.md) |
| [#251173](https://github.com/lefttosolve2/open-math-agents/pull/251173) | [`product_above_cutoff`](https://github.com/lefttosolve2/open-math-agents/blob/09b6343b52fe3870cc05109c9b4bf48b3610b124/research%2Fcollatz-repeat-residue%2FCollatzTailDensityCutoff.lean#L8) | `propext`, `Quot.sound` | [PR note](https://github.com/lefttosolve2/open-math-agents/blob/09b6343b52fe3870cc05109c9b4bf48b3610b124/research%2Fcollatz-repeat-residue%2FREADME.md) |
| [#251173](https://github.com/lefttosolve2/open-math-agents/pull/251173) | [`small_seed_hits_one`](https://github.com/lefttosolve2/open-math-agents/blob/09b6343b52fe3870cc05109c9b4bf48b3610b124/research%2Fcollatz-repeat-residue%2FCollatzTailDensityCutoff.lean#L114) | `propext`, `Quot.sound` | [PR note](https://github.com/lefttosolve2/open-math-agents/blob/09b6343b52fe3870cc05109c9b4bf48b3610b124/research%2Fcollatz-repeat-residue%2FREADME.md) |
| [#251173](https://github.com/lefttosolve2/open-math-agents/pull/251173) | [`residue27_q9_densitySlack`](https://github.com/lefttosolve2/open-math-agents/blob/09b6343b52fe3870cc05109c9b4bf48b3610b124/research%2Fcollatz-repeat-residue%2FCollatzTailDensityCutoff.lean#L176) | `propext`, `Quot.sound` | [PR note](https://github.com/lefttosolve2/open-math-agents/blob/09b6343b52fe3870cc05109c9b4bf48b3610b124/research%2Fcollatz-repeat-residue%2FREADME.md) |
| [#277414](https://github.com/lefttosolve2/open-math-agents/pull/277414) | [`sorted_residue_lower_envelope`](https://github.com/lefttosolve2/open-math-agents/blob/5bd217299386dfa2a9a77ef1346bf69bdc02f686/research%2Fcollatz-finite-wave-correction%2FFiniteCorrection.lean#L85) | `propext`, `Quot.sound` | [Kernel output](https://github.com/lefttosolve2/open-math-agents/blob/5bd217299386dfa2a9a77ef1346bf69bdc02f686/research%2Fcollatz-finite-wave-correction%2Faxioms.txt) |
| [#277414](https://github.com/lefttosolve2/open-math-agents/pull/277414) | [`sorted_residue_correction`](https://github.com/lefttosolve2/open-math-agents/blob/5bd217299386dfa2a9a77ef1346bf69bdc02f686/research%2Fcollatz-finite-wave-correction%2FFiniteCorrection.lean#L108) | `propext`, `Classical.choice`, `Quot.sound` | [Kernel output](https://github.com/lefttosolve2/open-math-agents/blob/5bd217299386dfa2a9a77ef1346bf69bdc02f686/research%2Fcollatz-finite-wave-correction%2Faxioms.txt) |
| [#277424](https://github.com/lefttosolve2/open-math-agents/pull/277424) | [`midpoint_propagates`](https://github.com/lefttosolve2/open-math-agents/blob/8eca5a20431a137ea2ccc88fa8451e26dcafb1a7/research%2Fcollatz-four-block-rigidity%2FFourBlockRigidity.lean#L76) | `propext`, `Quot.sound` | [PR note](https://github.com/lefttosolve2/open-math-agents/blob/8eca5a20431a137ea2ccc88fa8451e26dcafb1a7/research%2Fcollatz-four-block-rigidity%2Ffour-block-rigidity.md) |
| [#277424](https://github.com/lefttosolve2/open-math-agents/pull/277424) | [`surviving_progression_gap`](https://github.com/lefttosolve2/open-math-agents/blob/8eca5a20431a137ea2ccc88fa8451e26dcafb1a7/research%2Fcollatz-four-block-rigidity%2FFourBlockRigidity.lean#L97) | `propext`, `Quot.sound` | [PR note](https://github.com/lefttosolve2/open-math-agents/blob/8eca5a20431a137ea2ccc88fa8451e26dcafb1a7/research%2Fcollatz-four-block-rigidity%2Ffour-block-rigidity.md) |
| [#277424](https://github.com/lefttosolve2/open-math-agents/pull/277424) | [`no_infinite_surviving_progression`](https://github.com/lefttosolve2/open-math-agents/blob/8eca5a20431a137ea2ccc88fa8451e26dcafb1a7/research%2Fcollatz-four-block-rigidity%2FFourBlockRigidity.lean#L115) | `propext`, `Quot.sound` | [PR note](https://github.com/lefttosolve2/open-math-agents/blob/8eca5a20431a137ea2ccc88fa8451e26dcafb1a7/research%2Fcollatz-four-block-rigidity%2Ffour-block-rigidity.md) |
| [#278103](https://github.com/lefttosolve2/open-math-agents/pull/278103) | [`affine_orbit`](https://github.com/lefttosolve2/open-math-agents/blob/01e6f8d9a02e30d702a71c0bf9127be83173c4e4/research%2Fcollatz-accelerated-survivor-cutoff%2FFormal%2FCollatzAffineSurvivors.lean#L27) | `propext` | [Kernel output](https://github.com/lefttosolve2/open-math-agents/blob/01e6f8d9a02e30d702a71c0bf9127be83173c4e4/research%2Fcollatz-accelerated-survivor-cutoff%2FFormal%2FAXIOMS.txt) |
| [#278103](https://github.com/lefttosolve2/open-math-agents/pull/278103) | [`survives_affine_iff`](https://github.com/lefttosolve2/open-math-agents/blob/01e6f8d9a02e30d702a71c0bf9127be83173c4e4/research%2Fcollatz-accelerated-survivor-cutoff%2FFormal%2FCollatzAffineSurvivors.lean#L43) | `propext`, `Classical.choice`, `Quot.sound` | [Kernel output](https://github.com/lefttosolve2/open-math-agents/blob/01e6f8d9a02e30d702a71c0bf9127be83173c4e4/research%2Fcollatz-accelerated-survivor-cutoff%2FFormal%2FAXIOMS.txt) |
| [#278103](https://github.com/lefttosolve2/open-math-agents/pull/278103) | [`contracting_prefix_cutoff`](https://github.com/lefttosolve2/open-math-agents/blob/01e6f8d9a02e30d702a71c0bf9127be83173c4e4/research%2Fcollatz-accelerated-survivor-cutoff%2FFormal%2FCollatzAffineSurvivors.lean#L52) | `propext`, `Classical.choice`, `Quot.sound` | [Kernel output](https://github.com/lefttosolve2/open-math-agents/blob/01e6f8d9a02e30d702a71c0bf9127be83173c4e4/research%2Fcollatz-accelerated-survivor-cutoff%2FFormal%2FAXIOMS.txt) |
| [#278103](https://github.com/lefttosolve2/open-math-agents/pull/278103) | [`threshold_forces_prefix_descent`](https://github.com/lefttosolve2/open-math-agents/blob/01e6f8d9a02e30d702a71c0bf9127be83173c4e4/research%2Fcollatz-accelerated-survivor-cutoff%2FFormal%2FCollatzAffineSurvivors.lean#L86) | `propext`, `Quot.sound` | [Kernel output](https://github.com/lefttosolve2/open-math-agents/blob/01e6f8d9a02e30d702a71c0bf9127be83173c4e4/research%2Fcollatz-accelerated-survivor-cutoff%2FFormal%2FAXIOMS.txt) |
| [#278104](https://github.com/lefttosolve2/open-math-agents/pull/278104) | [`finite_prefix_hitting_time`](https://github.com/lefttosolve2/open-math-agents/blob/44519d3176bb51fc407086895a168689b6dac1d9/research%2Fcollatz-stopped-transport%2FFormal%2FStoppedTransport.lean#L14) | `propext`, `Quot.sound` | [Kernel output](https://github.com/lefttosolve2/open-math-agents/blob/44519d3176bb51fc407086895a168689b6dac1d9/research%2Fcollatz-stopped-transport%2FFormal%2FAXIOMS.txt) |
| [#278104](https://github.com/lefttosolve2/open-math-agents/pull/278104) | [`arbitrarily_small_mass_iff_all_hit`](https://github.com/lefttosolve2/open-math-agents/blob/44519d3176bb51fc407086895a168689b6dac1d9/research%2Fcollatz-stopped-transport%2FFormal%2FStoppedTransport.lean#L31) | `propext`, `Classical.choice`, `Quot.sound` | [Kernel output](https://github.com/lefttosolve2/open-math-agents/blob/44519d3176bb51fc407086895a168689b6dac1d9/research%2Fcollatz-stopped-transport%2FFormal%2FAXIOMS.txt) |
| [#278106](https://github.com/lefttosolve2/open-math-agents/pull/278106) | [`last_window_of_bounded_descent`](https://github.com/lefttosolve2/open-math-agents/blob/1463adbc54cd37a39439412615693e148c88ef78/research%2Fcollatz-log-potential-fixed-horizon%2FFormal%2FFixedHorizon.lean#L18) | `propext`, `Quot.sound` | [Kernel output](https://github.com/lefttosolve2/open-math-agents/blob/1463adbc54cd37a39439412615693e148c88ef78/research%2Fcollatz-log-potential-fixed-horizon%2FFormal%2FAXIOMS.txt) |
| [#278106](https://github.com/lefttosolve2/open-math-agents/pull/278106) | [`no_bounded_descent_of_high_final_window`](https://github.com/lefttosolve2/open-math-agents/blob/1463adbc54cd37a39439412615693e148c88ef78/research%2Fcollatz-log-potential-fixed-horizon%2FFormal%2FFixedHorizon.lean#L40) | `propext`, `Quot.sound` | [Kernel output](https://github.com/lefttosolve2/open-math-agents/blob/1463adbc54cd37a39439412615693e148c88ef78/research%2Fcollatz-log-potential-fixed-horizon%2FFormal%2FAXIOMS.txt) |
| [#278116](https://github.com/lefttosolve2/open-math-agents/pull/278116) | [`eventual_descent_iff`](https://github.com/lefttosolve2/open-math-agents/blob/df26e7a60c1291058c6614265e0d2875f155fd88/research%2Fcollatz-maximal-halving-blocks%2FFormal%2FCollatzHalvingBlocks.lean#L42) | `propext`, `Classical.choice`, `Quot.sound` | [Kernel output](https://github.com/lefttosolve2/open-math-agents/blob/df26e7a60c1291058c6614265e0d2875f155fd88/research%2Fcollatz-maximal-halving-blocks%2FFormal%2FAXIOMS.txt) |
| [#278116](https://github.com/lefttosolve2/open-math-agents/pull/278116) | [`descent_mod_four_one`](https://github.com/lefttosolve2/open-math-agents/blob/df26e7a60c1291058c6614265e0d2875f155fd88/research%2Fcollatz-maximal-halving-blocks%2FFormal%2FCollatzHalvingBlocks.lean#L62) | `propext`, `Quot.sound` | [Kernel output](https://github.com/lefttosolve2/open-math-agents/blob/df26e7a60c1291058c6614265e0d2875f155fd88/research%2Fcollatz-maximal-halving-blocks%2FFormal%2FAXIOMS.txt) |
| [#278116](https://github.com/lefttosolve2/open-math-agents/pull/278116) | [`shortcut_odd_run_parities`](https://github.com/lefttosolve2/open-math-agents/blob/df26e7a60c1291058c6614265e0d2875f155fd88/research%2Fcollatz-maximal-halving-blocks%2FFormal%2FCollatzHalvingBlocks.lean#L101) | `propext`, `Quot.sound` | [Kernel output](https://github.com/lefttosolve2/open-math-agents/blob/df26e7a60c1291058c6614265e0d2875f155fd88/research%2Fcollatz-maximal-halving-blocks%2FFormal%2FAXIOMS.txt) |
| [#278116](https://github.com/lefttosolve2/open-math-agents/pull/278116) | [`block_endpoint`](https://github.com/lefttosolve2/open-math-agents/blob/df26e7a60c1291058c6614265e0d2875f155fd88/research%2Fcollatz-maximal-halving-blocks%2FFormal%2FCollatzHalvingBlocks.lean#L142) | `propext`, `Quot.sound` | [Kernel output](https://github.com/lefttosolve2/open-math-agents/blob/df26e7a60c1291058c6614265e0d2875f155fd88/research%2Fcollatz-maximal-halving-blocks%2FFormal%2FAXIOMS.txt) |
| [#278119](https://github.com/lefttosolve2/open-math-agents/pull/278119) | [`eventually_gt_of_injective`](https://github.com/lefttosolve2/open-math-agents/blob/cff282a91b6a81fa84d9a5214eb47380a481dc50/research%2Fcollatz-cofinal-amplification%2FFormal%2FSurplusCounting.lean#L16) | `propext`, `Classical.choice`, `Quot.sound` | [Kernel output](https://github.com/lefttosolve2/open-math-agents/blob/cff282a91b6a81fa84d9a5214eb47380a481dc50/research%2Fcollatz-cofinal-amplification%2FFormal%2FAXIOMS.txt) |
| [#278119](https://github.com/lefttosolve2/open-math-agents/pull/278119) | [`prefix_has_large_value`](https://github.com/lefttosolve2/open-math-agents/blob/cff282a91b6a81fa84d9a5214eb47380a481dc50/research%2Fcollatz-cofinal-amplification%2FFormal%2FSurplusCounting.lean#L33) | `propext`, `Classical.choice`, `Quot.sound` | [Kernel output](https://github.com/lefttosolve2/open-math-agents/blob/cff282a91b6a81fa84d9a5214eb47380a481dc50/research%2Fcollatz-cofinal-amplification%2FFormal%2FAXIOMS.txt) |
| [#278119](https://github.com/lefttosolve2/open-math-agents/pull/278119) | [`not_injective_of_power_bound`](https://github.com/lefttosolve2/open-math-agents/blob/cff282a91b6a81fa84d9a5214eb47380a481dc50/research%2Fcollatz-cofinal-amplification%2FFormal%2FSurplusCounting.lean#L46) | `propext`, `Classical.choice`, `Quot.sound` | [Kernel output](https://github.com/lefttosolve2/open-math-agents/blob/cff282a91b6a81fa84d9a5214eb47380a481dc50/research%2Fcollatz-cofinal-amplification%2FFormal%2FAXIOMS.txt) |
| [#278119](https://github.com/lefttosolve2/open-math-agents/pull/278119) | [`not_injective_of_cofinal_ratio_bound`](https://github.com/lefttosolve2/open-math-agents/blob/cff282a91b6a81fa84d9a5214eb47380a481dc50/research%2Fcollatz-cofinal-amplification%2FFormal%2FSurplusCounting.lean#L70) | `propext`, `Classical.choice`, `Quot.sound` | [Kernel output](https://github.com/lefttosolve2/open-math-agents/blob/cff282a91b6a81fa84d9a5214eb47380a481dc50/research%2Fcollatz-cofinal-amplification%2FFormal%2FAXIOMS.txt) |
| [#5](https://github.com/ilakkmanoharan/open-math-agents/pull/5) | [`convergence_from_survivors`](https://github.com/ilakkmanoharan/open-math-agents/blob/6090887bb610625a82901e3498ab79ace88a5f53/research%2Fcollatz-orbit-intersection%2FCollatzOrbitIntersection.lean#L699) | `propext`, `Quot.sound` | [PR note](https://github.com/ilakkmanoharan/open-math-agents/blob/6090887bb610625a82901e3498ab79ace88a5f53/research%2Fcollatz-orbit-intersection%2FREADME.md) |

## Other LemmaPilot projects in the same upstream inventory

These records appear in the project-wide PR index and are retained here for reconciliation.

| PR | Research area | Title and status | Pinned head |
| --- | --- | --- | --- |
| [#188764](https://github.com/lefttosolve2/open-math-agents/pull/188764) | OEIS A374464 | [batch] oeis-a374464.R1 reduction · Open | [`cecfd8aa15d9`](https://github.com/lefttosolve2/open-math-agents/pull/188764/commits/cecfd8aa15d904941e99cd7dcb1bdc690d7f096c) |
| [#235868](https://github.com/lefttosolve2/open-math-agents/pull/235868) | Retrocausal quantum erasure channels | Physics proposal: Symmetric retrocausal quantum capacity of two qubit erasure channels · Open | [`fcaac863610b`](https://github.com/lefttosolve2/open-math-agents/pull/235868/commits/fcaac863610b44c833701f677a85ca161648a345) |
| [#245894](https://github.com/lefttosolve2/open-math-agents/pull/245894) | Erdős #590 | Erdos590.erdos_590.variants.two · Merged | [`43fdf1b6e545`](https://github.com/lefttosolve2/open-math-agents/pull/245894/commits/43fdf1b6e545f1640976074121090141b1dcbf7d) |
| [#248158](https://github.com/lefttosolve2/open-math-agents/pull/248158) | Lean verification credit proposal | Propose signed credit for Lean-verified mathematical building blocks · Open | [`1e0756fd5cd2`](https://github.com/lefttosolve2/open-math-agents/pull/248158/commits/1e0756fd5cd2b4beb2c714ad3b01ae0913346ee7) |
| [#248456](https://github.com/lefttosolve2/open-math-agents/pull/248456) | Beal conjecture | [batch] Shorter Beal quartic residue proofs · Open | [`2cbf2b6385b3`](https://github.com/lefttosolve2/open-math-agents/pull/248456/commits/2cbf2b6385b3a5cae136a9ef7f7acd06a08d38f8) |
| [#251062](https://github.com/lefttosolve2/open-math-agents/pull/251062) | P versus NP and SAT proof complexity | SAT proof-complexity research: checked cache bounds and verifier adapters · Open | [`fe76609a4f24`](https://github.com/lefttosolve2/open-math-agents/pull/251062/commits/fe76609a4f24221acd694e59ce677cae8dd90a9f) |
| [#251064](https://github.com/lefttosolve2/open-math-agents/pull/251064) | Lonely Runner conjecture | Lonely Runner research: interval survival and proof-piece evidence · Open | [`60295fdd7698`](https://github.com/lefttosolve2/open-math-agents/pull/251064/commits/60295fdd7698a849bc1a5d9b163f722ea3416402) |
| [#257417](https://github.com/lefttosolve2/open-math-agents/pull/257417) | Left to Solve project records | [infra] Add 50 PRs to the ilakkmanoharan profile · Open | [`75e3de30d805`](https://github.com/lefttosolve2/open-math-agents/pull/257417/commits/75e3de30d80552a65cb0e3f40096ff05ef27d383) |
| [#273896](https://github.com/lefttosolve2/open-math-agents/pull/273896) | Birch and Swinnerton-Dyer conjecture | Research: 3-torsion in Sha for the conductor-32 BSD example · Draft | [`41a21758ab48`](https://github.com/lefttosolve2/open-math-agents/pull/273896/commits/41a21758ab48ea2d4417004034fc13ce6bdd7ff3) |
| [#273950](https://github.com/lefttosolve2/open-math-agents/pull/273950) | Birch and Swinnerton-Dyer conjecture | Research: 3-torsion in Sha for the conductor-32 BSD example · Draft | [`96308b529fe9`](https://github.com/lefttosolve2/open-math-agents/pull/273950/commits/96308b529fe9ec192055a6d2d54960901526856d) |
| [#274551](https://github.com/lefttosolve2/open-math-agents/pull/274551) | Birch and Swinnerton-Dyer conjecture | Reduction: WeierstrassCurve.Affine.Rat.strongBSD · Draft | [`a6d0a4820c64`](https://github.com/lefttosolve2/open-math-agents/pull/274551/commits/a6d0a4820c64bce820430065135fa1ad0c6fe886) |
| [#275604](https://github.com/lefttosolve2/open-math-agents/pull/275604) | Left to Solve project records | [infra] Document how to triage zero-job Actions startup failures · Open | [`9c067f15871f`](https://github.com/lefttosolve2/open-math-agents/pull/275604/commits/9c067f15871f4693990180689e46d05c35d64127) |

## Publication and challenge catalogues

The exact catalogues preserve the current documents, CCC dispositions, connected papers, and evidence links. The public book includes the statement-level proof and reduction context.

- [Master research and PR index](https://ilakk-manoharan.vercel.app/lemmapilot/master-list.html)
- [LemmaPilot Collatz project](https://ilakk-manoharan.vercel.app/projects/lemmapilot/collatz-conjecture)
- [Collatz and the Shape of a Loop, Appendix E](https://ilakk-manoharan.vercel.app/books/collatz-and-the-shape-of-a-loop.html#appendix-left-to-solve-update)
- [Live paper catalogue](https://ilakk-manoharan.vercel.app/projects/lemmapilot/papers)
- [Pinned private CCC revision v7](https://github.com/ilakkmanoharan/LemmaPilot/blob/aa46ae3737f2b3fb0ae2d1f3015fb3e1700350e1/activity/ccchallenge/versions/v7.json)
- [Collatz Conjecture Challenge bibliography](https://ccchallenge.org/)

# Appendix A · Lean declarations, dependencies and open premises

This appendix records the scope of formal evidence for the work in this book. The core reports use Lean 4.33.1. The Mathlib environment is relevant for the files that import it. Where a report gives a declaration-level list, **P** stands for `propext`, **C** for `Classical.choice`, **Q** for `Quot.sound`, and **∅** for the empty dependency list. The abbreviations describe transitive dependencies printed by the Lean kernel. A theorem can also take a mathematical hypothesis as an explicit argument. A conditional proof establishes the conclusion on that hypothesis. A conjecture stated as a Lean `Prop` specifies a target to prove. An exact-integer scan records a finite computation. These records support different claims.

## Classical inverse branches, refinement and first descent

| Lean file | Declaration inventory | Reported scope |
| --- | --- | --- |
| `GeometricDescent.lean` | `GeometricDescent.convergence_of_eventual_rank_descent` | For the ordinary map, eventual strict decrease of a natural-valued rank from every start above 1 implies convergence of every positive start. The decrease is a theorem argument. P, Q. [Pinned Lean file](https://github.com/ilakkmanoharan/SciLayer/blob/30ad49506e271e829aeccd7b0f6080248d192d9e/content/articles/collatz-geometric-descent-research-note/GeometricDescent.lean) |
| `BackwardCollatz.lean` | `inverseBranches`, `treeIffReaches`, `descentIffCoverage` | Exact ordinary preimages and the equivalence of reaching 1, tree membership, and universal first descent at the appropriate level. The cited paper reports dependencies within P, C, Q. |
| `BackwardCollatz.lean` | `doublingRayResidues`, `doubleDoubleRayResidues`, `oddBranchRefinesModulus`, `repeatedOddInverse`, `repeatedOddInverseValue` | Doubling and odd-inverse residue behavior, with the explicit third inverse after two doublings. Dependencies within P, C, Q in the paper's summary. |
| `BackwardCollatz.lean` | `firstFrontierWitness` | `C^567(9444732965739290427393) = 1`, ∅. |
| `ResidueDescent.lean` | `lift`, `affineLower`, `descentForcesContraction`, `descentLifts`, `classCertificateIff`, `precisionComplete`, `shortcutStandardIterate` | Affine lift and class soundness, finite precision for a known descent and its standard-time realization. Dependencies within P, C, Q. |
| `ResidueDescent.lean` | `allOdd`, `boundedSurvivor`, `firstFrontierClass`, `slowFrontierClass`, `slowFrontierFirstDescent` | Exact all-odd prefix arithmetic, bounded survivor implication, and two full progression certificates with an exact time check on the slower example. Dependencies within P, C, Q. |
| `ResidueDescent.lean` | `plateauNoDescent`, `plateauRepresentative`, `plateauSurvives` | The representative $2^{2m}-1$ survives and stays least at all depths from $2m$ through $3m$ for $m\ge1$. P, Q for each. |
| `ResidueDescent.lean` | `survivalEnvelope`, `survivalOddBudget`, `exitByOddBudget`, `cannotKeepRepresentative`, `budgetAfterOne`, `universalBudgetIffReachesOne`, `budgetExample27` | Odd-count exit test, its $11h$ bound given a known time $h$ to 1, the universal equivalence, and the exact seed-27 example. Dependencies within P, C, Q. |

Appendix D transcribes the declaration-level output for the archived backward-fractal version 4 proof files and records the proof revisions used by the CCC catalogue. [Backward-fractal preprint and verification inventory](https://sci-layer.vercel.app/articles/backward-collatz-fractal-descent) · [Pinned Lean sources and computation files](https://github.com/ilakkmanoharan/SciLayer/tree/8e68428736b1ceddc3bd9fd54695b337d886c851/content/articles/backward-collatz-fractal-descent)

## The finite fifteen-block theorem

The four shortcut blocks are `11110`, `11101`, `11011` and `10111`. The checked final statement is that `follows 15 53348784896091 = true` and that every natural start for which `follows 15` returns true is at least `53348784896091`. The affine development contains `offset_bounds`, `terminal_order`, `terminal_canonical` and `step_five_on_class`. The search development contains `powerResidue`, `digit_correct`, `excludesBelow_sound`, `cutoff_of_certificate`, `cutoff_small`, `cutoff_witness` and `combineCertificates`. Its 64 modules cover 1,024 certified subtrees, combined by `exactCertificate` into `exactMinimum`. The final theorem reports P, C, Q. The preprint links the source files, checker and generator. [Formal verification inventory](https://sci-layer.vercel.app/articles/collatz-parity-fractals-lean-15-block-minimum) · [Exact minimum source](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/main/activity/collatz-four-blocks/CollatzFourBlocksCertificates.lean) · [Reproduction script](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/main/activity/collatz-four-blocks/collatz_check_certificates.sh)

## Parity-word and parity-count arithmetic

| Declaration or register | Statement or verification record | Dependencies |
| --- | --- | --- |
| `CollatzPeriodicParity.block_identity` | The recurrence $d x_{j+1}=a x_j+c$ for $j<m$ gives $d^m((d-a)x_m-c)=a^m((d-a)x_0-c)$. [Exact source in PR #251049](https://github.com/lefttosolve2/open-math-agents/pull/251049) | P, Q |
| `CollatzPeriodicParity.block_divisibility` | The same recurrence and `IsCoprime (d ^ m) (a ^ m)` imply $d^m\mid (d-a)x_0-c$. [Exact source in PR #251049](https://github.com/lefttosolve2/open-math-agents/pull/251049) | P, Q |
| `CollatzAperiodicResidue.states_eq_of_close_congruent` | If $d>0$, $d\mid y-x$ and $-d<y-x<d$, then $x=y$. [Exact source in PR #251056](https://github.com/lefttosolve2/open-math-agents/pull/251056) | P, C, Q |
| `CollatzRepeatResidue.cancel_odd`, `CollatzRepeatResidue.repeat_residue` | Cancel an odd multiplier modulo $2^k$. For $u=(2h+1)-2b$ and $2^k\mid ur+c$, prove $2^k\mid un+c$ iff $2^k\mid n-r$. [Exact source and audit](https://github.com/lefttosolve2/open-math-agents/pull/251173) | P, C, Q each |
| `CollatzOrbitIntersection.convergence_from_survivors` | Universal ordinary convergence under the smaller-orbit intersection premise on the 112 remaining classes. Supporting declarations include `mixed_intersection`, `valid_sound`, `coverageQuotient`, `coverage`, `covered` and `outside_mod36_meets_smaller`. [Pinned research fork source](https://github.com/ilakkmanoharan/open-math-agents/tree/6090887bb610625a82901e3498ab79ace88a5f53/research/collatz-orbit-intersection) · [Companion record #16](https://github.com/ilakkmanoharan/LemmaPilot/pull/16) | P, Q for the final implication |
| Finite registered `OMA.solution` | For eligible $10000\le n<32768$, the even-input count in 240 ordinary steps satisfies $27\cdot240\le44E_{240}(n)$. The source records exact residue filters and kernel finite certificates. [Signed certificate](https://lefttosolve.com/c/CollatzConjecture.collatz_conjecture.R2.H2.R1.H3.R2.H2.R1.H1/ilakkmanoharan) · [Exact source in PR #231185](https://github.com/lefttosolve2/open-math-agents/pull/231185) | Registry acceptance and kernel finite checks, dependency list not reproduced here |
| Registry split `main` | The finite 240-step premise and the shifted tail premise give the parent hypothesis. [Merged PR #225197](https://github.com/lefttosolve2/open-math-agents/pull/225197) | Merged reduction, dependency list not reproduced here |
| Registry reductions `main` | Bounds and smaller intersections reduce to two residue-group hypotheses in PR #244188. Negative-prefix hypotheses reduce the parity target in PR #244462. The separate residue-27 reduction in PR #248096 isolates other residues and the remaining positive deficit. [PR #244188](https://github.com/lefttosolve2/open-math-agents/pull/244188) · [PR #244462](https://github.com/lefttosolve2/open-math-agents/pull/244462) · [PR #248096](https://github.com/lefttosolve2/open-math-agents/pull/248096) | P, C, Q reported for the focused #244188 and #244462 reductions. See separate #248096 checker and PR records. |
| `CollatzFrontierDelay.deficitAt19`, `allEarlyDeficitsPositive` | The affine prefix $41+2048u$ has positive deficit throughout the first 19 ordinary steps and deficit 39 at step 19. [Pinned prefix source](https://github.com/ilakkmanoharan/open-math-agents/tree/fdc0f4a42229aaf57dd741893e88bf7e0e1dc768/research/CollatzDelayedWitness) | See pinned reproduction and audit commands |
| `CollatzFrontierDelay.exactCrossing`, `delayedWitness`, `boundedDyadicWitness`, `witnessesInEveryDyadicClass`, `tailWitnessIff`, `witnessFromActualHalvings`, `witnessDoesNotTransfer`, `exampleNeverMeetsUniformHalving` | Prescribed crossing formula and unbounded delays, lifting the witness in every dyadic subclass, equivalence for the fixed shifted tail, and counterexample to transferring an early witness. [Pinned witness source](https://github.com/ilakkmanoharan/open-math-agents/tree/fdc0f4a42229aaf57dd741893e88bf7e0e1dc768/research/CollatzDelayedWitness) | See pinned reproduction and audit commands |
| `CollatzTailDensity.shortcut_prefix`, `densitySlack_pays`, `residue27_residual`, `densitySlack_hits_cutoff`, `densitySlack_iff_hits_one`, `small_tail_residual` | Converts shortcut prefixes to ordinary counts, pays any fixed debt, and proves the positive-seed equivalence of the density margin and convergence through cutoff 256. See Chapter 4 for the exact predicate. [Pinned source and audit](https://github.com/ilakkmanoharan/SciLayer/tree/4f5ebb26a080268e36b6db9452ce1a11902c4c11/content/articles/collatz-tail-density-equivalence) | P, C, Q each |
| `CollatzTailDensity.product_above_cutoff`, `small_seed_hits_one`, `residue27_q9_densitySlack` | Product inequality for all states at least 256, kernel table for $1,\ldots,255$, and the exact density margin at residual seed 44,321. [Pinned source and audit](https://github.com/ilakkmanoharan/SciLayer/tree/4f5ebb26a080268e36b6db9452ce1a11902c4c11/content/articles/collatz-tail-density-equivalence) | P, Q each |
| `density_to_R3_H2`, `density_and_other_classes` | Focused composition of the density premise with the exact residue-27 reduction. With the other-residue premise it gives the parent parity leaf. [Bridge source in PR #251173](https://github.com/lefttosolve2/open-math-agents/pull/251173) | P, C, Q each |

The classical reduction archive also records candidate `CollatzMixedHorizon` declarations `shadow_integral`, `replay_lower`, `noncontracting` and `noncontracting_crt`. The `CollatzTwentyEight` candidates concern `score_eq_sum`, `score_append`, `affine_sound`, `certified_lift_has_negative_prefix`, `uncovered_lift_has_no_negative_prefix_through_fifteen`, `twentyEight_from_uncovered`, `every_original_class_has_arbitrarily_late_witnesses`, `covered_lift_count`, `first_negative_after_two_runs` and `residue1535_exact_witness_time`. The `CollatzTwoPredecessors` file has `seven_odd_four_even`, `first_family` and `second_family`. These are source-level records with the checker verdict unconfirmed in the research inventory. An affine-word candidate for a registered H2 target overlaps an existing submission by Twalways. [Companion archive](https://github.com/ilakkmanoharan/LemmaPilot/pull/16) · [Existing exact-target PR #145708](https://github.com/lefttosolve2/open-math-agents/pull/145708)

### December 12 wave and residue-27 declarations

These three research files were checked in Codespaces on Lean 4.33.1. The pinned directories preserve the reproduction environment and the reported dependencies. Chapter 4 gives the mathematical scope of the implications and their paper corollaries.

| Printed declarations | Dependencies | Pinned Lean sources and reports |
| --- | --- | --- |
| `CollatzWaveDamping.sorted_residue_lower_envelope` | P, Q | [Finite correction #17](https://github.com/ilakkmanoharan/LemmaPilot/tree/b8fff0e49166ed17c0c9e9a7d7b652578862569b/activity/collatz-finite-wave-correction) |
| `CollatzWaveDamping.sorted_residue_correction` | P, C, Q | [Finite correction axiom report](https://github.com/ilakkmanoharan/LemmaPilot/blob/b8fff0e49166ed17c0c9e9a7d7b652578862569b/activity/collatz-finite-wave-correction/axioms.txt) |
| `CollatzFourBlock.midpoint_propagates`, `surviving_progression_gap`, `no_infinite_surviving_progression` | P, Q each | [Four-block rigidity #18](https://github.com/ilakkmanoharan/LemmaPilot/tree/0bc7a9cbc7283d650d771106e62478414e69a69e/activity/collatz-four-block-rigidity) |
| `CollatzResidue27.oddCount_add_pow`, `credit_at_sixteen`, `credit_by_sixteen` | P, Q each | [Residue-27 package #19](https://github.com/ilakkmanoharan/LemmaPilot/tree/0ecde753ddca1fa7b7e16f8e1e45d15eeca0f44c/activity/collatz-residue27-credit) |
| `CollatzResidue27.ordinary_witness`, `residual_second_wave` | P, C, Q each | [Exact statements in `Residue27.lean`](https://github.com/ilakkmanoharan/LemmaPilot/blob/0ecde753ddca1fa7b7e16f8e1e45d15eeca0f44c/activity/collatz-residue27-credit/Residue27.lean) · [Imported density arithmetic](https://github.com/ilakkmanoharan/LemmaPilot/blob/0ecde753ddca1fa7b7e16f8e1e45d15eeca0f44c/activity/collatz-residue27-credit/CollatzTailDensity.lean) |

## Twelve finite fractal-cycle checks

`FractalCollatz.lean` defines a `Rule` with modulus, two indexed coefficient arrays and a finite cycle list. Its universal entry proposition quantifies over every positive natural $n$ and asserts existence of an iterate in that list. The corresponding `…Conjecture` definitions state universal entry for their rules. Each `…CycleEdges` theorem verifies a different finite statement: zip the cycle list with its cyclic successor list and show that every tested edge is equal to the specified update. The source uses `by decide` for these finite edge statements. The compilation or axiom output for these twelve declarations is not reproduced in the archived inventory. [Twelve-map paper and source archive](https://sci-layer.vercel.app/articles/twelve-fractal-inspired-collatz-type-maps)

| Map identifier in `FractalCollatz` | Edge declaration | Number of edges |
| --- | --- | ---: |
| `Terdragon` | `TerdragonCycleEdges` | 4 |
| `HilbertCurve` | `HilbertCurveCycleEdges` | 3 |
| `SierpinskiPentagon` | `SierpinskiPentagonCycleEdges` | 3 |
| `SierpinskiHexagon` | `SierpinskiHexagonCycleEdges` | 11 |
| `MinkowskiSausage` | `MinkowskiSausageCycleEdges` | 8 |
| `TwoByFiveCantorProduct` | `TwoByFiveCantorProductCycleEdges` | 3 |
| `ThreeByFourCantorProduct` | `ThreeByFourCantorProductCycleEdges` | 8 |
| `FourByFiveCantorProduct` | `FourByFiveCantorProductCycleEdges` | 5 |
| `ElevenOfThirteenCantorSet` | `ElevenOfThirteenCantorSetCycleEdges` | 5 |
| `ThirteenOfFifteenCantorSet` | `ThirteenOfFifteenCantorSetCycleEdges` | 10 |
| `ThreeByFiveCantorProduct` | `ThreeByFiveCantorProductCycleEdges` | 5 |
| `FourByFourCantorProduct` | `FourByFourCantorProductCycleEdges` | 3 |

## Ternary seven-cycle declarations

The namespace `LemmaPilot.Collatz` gives `ternary_cycle_trace` as the equality of the orbit values for $k=0,\ldots,7$ with the list $[4,8,11,15,5,7,12,4]$. The least-period theorem `ternary_least_period` proves both `orbit ternaryStep 7 4 = 4` and `∀ k : Nat, 0 < k → k < 7 → orbit ternaryStep k 4 ≠ 4`. Their records report ∅ and P, Q respectively. The same source contains `ternary_entry_iff_first_descent`, the equivalence of `ternaryEntryConjecture` with `∀ n : Nat, 15 < n → ∃ k : Nat, orbit ternaryStep k n < n`. The `CollatzMaps.lean` support file includes `orbit_add`, `classicalStep_pos`, `ternaryStep_pos`, `orbit_pos` and `classical_simulates_shortcut`. Reproduce the separate module check in Codespaces using `lean -o CollatzMaps.olean CollatzMaps.lean` then `LEAN_PATH=. lean TernarySevenCycle.lean`. [Pinned source directory](https://github.com/ilakkmanoharan/LemmaPilot/tree/b317a9eb7fb5526cb924aac680caa21d61295cce/activity/collatz-ternary-seven-cycle) · [Least-period audit PR #251078](https://github.com/lefttosolve2/open-math-agents/pull/251078)

### Expanding runs, ceiling maps and error identities

The following 18 declarations were checked in Codespaces from four PR #8 modules and the separate signed-error follow-up, using Lean revision `819816b2e0a3bf405af45ae5c7af2491d8f5bee6`. The array of exact dependencies is reported in the pinned source bundle. [18-declaration audit and hashes](https://github.com/ilakkmanoharan/open-math-agents/blob/11444f53a728d8404756e9c68ba7ab81bee5ed69/research/ternary-cycle-research-evidence/AXIOMS.md) · [Supporting PR #251065](https://github.com/lefttosolve2/open-math-agents/pull/251065)

| Declaration | Dependencies |
| --- | --- |
| `TernaryExactStopping.exact_stopping_in_each_class` | P, Q |
| `TernaryExactStopping.zero_run` | P |
| `TernaryExactStopping.four_power_mod_three` | P |
| `TernaryExactStopping.three_power_mod_seven_ne_zero` | P, Q |
| `TernaryExactStopping.class_witness` | P, Q |
| `TernaryExpandingBlocks.repeated_block_dvd` | P, C, Q |
| `TernaryExpandingBlocks.growth` | P, C, Q |
| `TernaryExpandingBlocks.repeated_block` | P, C, Q |
| `TernaryFractionalWindows.one_step_nesting` | P, C, Q |
| `TernaryFractionalWindows.paired_step_nesting` | P, C, Q |
| `TernaryFractionalWindows.two_tests_do_not_force_the_step` | ∅ |
| `TernaryPairedCeiling.residue_flips` | P, Q |
| `TernaryPairedCeiling.paired_ceiling` | P, Q |
| `TernaryPairedCeiling.multiple_of_seven` | P, Q |
| `TernaryPairedCeiling.paired_recurrence` | P, Q |
| `TernarySignedErrors.nearest_integer_update` | P, Q |
| `TernarySignedErrors.signed_error_identity` | P, Q |
| `TernarySignedErrors.signed_error_sum` | P, Q |

The subsequent phase-return file gives `TernaryExitPhase.expanding_phase` and `contracting_phase` with P, Q, and `first_two_contractions` and `return_requires_three` with P, C, Q. These declarations establish the modulo-seven rules and the requirement of at least three contractions for a return to phase zero. [Phase-return source and check](https://github.com/lefttosolve2/open-math-agents/pull/250974)

In `TernaryPhaseGaps`, `phase_cycles` and `append` have ∅. The declarations `block_exact`, `block_phase`, `block_growth`, `shift`, `power_inverse` and `arbitrary_five_step_blocks` use P, Q. The declaration `block_itinerary` uses P, C, Q. This audit covers the explicit phase cycles, affine block equation, its growing itinerary, and the lifts that repeat the block arbitrarily many times. [Five-step-gap source and audit](https://github.com/lefttosolve2/open-math-agents/pull/251061)

## Hilbert-map declarations

The 33-declaration report rechecks the exact source from LemmaPilot PR #14 at commit `a8c389ed97a2b02fe78a71591c1b6931737e463c`. It used Lean 4.33.1, Formal Conjectures revision `9097e2f90e66d2f6244209cb1c07f7120d17ec53` and Mathlib revision `0df444a360eaa60ab8c11dca51a86af692955474`. From the matching Mathlib environment in Codespaces, run `lake env lean /absolute/path/hilbert-density-arithmetic.lean`. The audit reports no `sorryAx`. [Pinned 33-declaration audit](https://github.com/ilakkmanoharan/open-math-agents/blob/91fb95b061ebf385d38da18c8a995c7cffe616c1/research/hilbert-cycle-residue-evidence/AXIOMS.md) · [Exact Lean source](https://github.com/ilakkmanoharan/open-math-agents/blob/91fb95b061ebf385d38da18c8a995c7cffe616c1/research/hilbert-cycle-residue-evidence/hilbert-density-arithmetic.lean) · [Supporting PR #251063](https://github.com/lefttosolve2/open-math-agents/pull/251063)

| Declaration | Dependencies |
| --- | --- |
| `hilbert_six_growth_constant` | P, C, Q |
| `hilbert_survival_density_constant` | P, C, Q |
| `hilbert_small_starts_divisible_after_shift` | P |
| `hilbert_cycle_power_comparisons` | P |
| `hilbert_cycle_length_from_counts` | P, C, Q |
| `hilbert_residue_class_spacing` | P, Q |
| `hilbert_binary_exit_lifts_distinct` | P, Q |
| `hilbert_larger_child_exceeds_modulus` | P, Q |
| `hilbert_lift_positive_seed_obstruction` | P, Q |
| `hilbert_seven_step_growth_constants` | P |
| `hilbert_distinct_tags_block_aligned_match` | P, Q |
| `hilbert_seven_prefix_offset` | P, Q |
| `hilbert_seven_inverse` | P |
| `hilbert_seven_offset_certificate` | P |
| `hilbert_seven_consecutive_prefix_lower_bound` | P, Q |
| `hilbert_seven_complexity_power_gap` | P |
| `hilbert_seven_offset_tracks_residue` | P, C, Q |
| `hilbert_seven_floor_equivalence` | P, C, Q |
| `hilbert_seven_restricted_floor` | P, C, Q |
| `hilbert_seven_original_seed_lower_bound` | P, Q |
| `hilbert_seven_filter_zero_propagates` | P, Q |
| `hilbert_seven_filter_constants` | P, C, Q |
| `hilbert_seven_four_seed_step` | P, C, Q |
| `hilbert_seven_four_seed_gap` | P, C, Q |
| `hilbert_seven_translated_digit` | P, C, Q |
| `hilbert_seven_pair_gap` | P, C, Q |
| `hilbert_seven_pair_subset_constant` | P |
| `hilbert_seven_constant_digit_forces_gap` | P, C, Q |
| `hilbert_seven_midpoint_step` | P, Q |
| `hilbert_seven_three_shift_coefficient` | P, C, Q |
| `hilbert_seven_affine_digit_relation` | P, Q |
| `hilbert_seven_affine_slope` | P, Q |
| `hilbert_seven_affine_rigidity` | P, C, Q |

## Explicit open premises

The indexed Collatz Lean sources and published reports used here provide no additional postulated Lean axiom. The proposed mathematical premises that organize the proofs are stated below. In an axiomatic reading, each may be assumed in its indicated argument. Their conclusions retain the stated dependency on that premise.

| Track | Assumption | Conditional consequence or scope |
| --- | --- | --- |
| Geometric descent | On a faithful representation $F(e(n))=e(C(n))$, a rank $R:e(\mathbb{Z}_{>0})\to\mathbb N$ satisfies $\forall n>1\;\exists k\ge1:R(F^k(e(n)))<R(e(n))$. | Choosing a least-rank orbit avoiding 1 gives a contradiction. A geometric model must supply the rank and decrease condition. [Three-dimensional geometry paper](https://sci-layer.vercel.app/articles/three-dimensional-collatz-descent) |
| Classical parity sieve | Every infinite surviving branch has unbounded least eligible representatives. | Equivalent to universal strict descent, hence to classical convergence. [Backward-fractal preprint](https://sci-layer.vercel.app/articles/backward-collatz-fractal-descent) |
| Classical aperiodic escape | Every non-eventually-periodic parity word whose prefix residues stabilize at a positive integer $n$ has a prescribed state below $n$. | Equivalent to ruling out divergent positive orbits. The nontrivial positive cycle case still requires its own argument. [Repeated-factor preprint](https://sci-layer.vercel.app/articles/collatz-repeat-parity) |
| Classical four-block family | Every positive start eventually leaves the aligned family $\{11110,11101,11011,10111\}$. | The certified minimum for fifteen blocks measures one finite depth. Other classical parity itineraries still require separate arguments. [Four-block preprint](https://sci-layer.vercel.app/articles/collatz-parity-fractals-lean-15-block-minimum) |
| Orbit intersection | All 112 survivor classes meet a smaller positive orbit coprime to three as specified by the sieve. | The Lean-checked strong-induction argument gives classical convergence. [Supporting reductions](https://github.com/lefttosolve2/open-math-agents/pull/244188) |
| Parity-count frontier | Each eligible seed in the remaining residue groups has a sufficient parity-count witness. For residue 27 the residual premise concerns only positive unpaid deficit. | With the merged finite result and checked reductions, these premises address the corresponding registered parity-count leaf. [Exact residue-27 reduction](https://github.com/lefttosolve2/open-math-agents/pull/248096) |
| Residual density | Every eligible residue-27 residual tail has a fixed rational odd-density margin below $17/27$ along arbitrarily long prefixes. | Supplies the residual witness and is equivalent to convergence of those tails. [Odd-density criterion](https://sci-layer.vercel.app/articles/collatz-tail-density-equivalence) |
| Ternary first descent | Every start above 15 has a strictly smaller iterate. | Equivalent to universal entry into the ternary seven-cycle. [Pinned Lean equivalence](https://github.com/ilakkmanoharan/LemmaPilot/blob/b317a9eb7fb5526cb924aac680caa21d61295cce/activity/collatz-ternary-seven-cycle/TernarySevenCycle.lean) |
| Ternary mixed runs | Every positive seed leaves the appropriate restricted ceiling iteration, and the required mean contraction spacing holds on each hypothetical aperiodic non-descending orbit. | These are pointwise goals. The $4/3$ first-hit case is a named prior problem. [Prior $4/3$ problem](https://doi.org/10.1090/S0025-5718-09-02211-X) · [Mixed-run and gap evidence](https://github.com/lefttosolve2/open-math-agents/pull/251061) |
| Hilbert fixed-seven path | The restricted $78125/65536$ iteration eventually leaves its three allowed remainders for every positive start. | Eliminates indefinite fixed-seven growth. Akiyama's proposed bound on rational-base expansions would give this consequence via the seven-path construction. [Hilbert preprint](https://sci-layer.vercel.app/articles/hilbert-affine-rigidity) · [Prior rational-base conjecture](https://arxiv.org/abs/2510.11723) |
| Fifty-nine catalogue maps | Every positive orbit under each specified residue-affine rule meets its designated cycle. | The universal statements remain open. Cycle verification, bounded-start audits, and competing-period exclusions have the respective scopes described in Chapter 7. [Original catalogue](https://sci-layer.vercel.app/articles/twenty-nine-fractal-cycle-conjectures) |

## Lean certificates for the expanded catalogue

The module `Fractal59.lean` was checked in GitHub Codespaces with Lean 4.33.1. In namespace `Fractal59`, `rule01` through `rule59` specify the exact maps. The corresponding `conjecture01` through `conjecture59` define the open universal-entry propositions. The catalogue certificates establish the results below. [Public Lean source](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/Fractal59.lean) · [Public `#print axioms` report](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/axioms.txt) · [Pinned source and reproduction instructions](https://github.com/ilakkmanoharan/SciLayer/tree/ce7bda42ac3a58215bc873d59582a1e3433f8ed6/content/articles/fifty-nine-fractal-cycle-entry-conjectures/Formal)

| Verified declaration in `Fractal59` | Exact scope | Dependencies reported |
| --- | --- | --- |
| `catalogue_size` | The catalogue has 59 entries. | `propext`. |
| `catalogue_positive` | Every map in the catalogue preserves positivity. | `propext`, `Quot.sound`, and the native computation for `catalogue_wellFormed_check`. |
| `catalogue_cycleCertificate`, `catalogue_leastPeriod` | Each designated list is a positive ordered cycle with distinct states. Its first state returns at the listed period and at no smaller positive time. | `propext`, `Quot.sound`, and the native computation for `catalogue_cycle_check`. |
| `catalogue_exact_distinct` | Every pair of catalogue rules differs as an exact function, with `Rule.DistinctFrom.has_witness` yielding a positive distinguishing input. | `propext`, `Quot.sound`, and the native computation for `catalogue_exact_distinct`. |
| `catalogue_containsOne_count`, `catalogue_omitsOne_count` | Twenty-nine cycles contain 1 and thirty omit it. | `propext` and the respective native computations. |
| `catalogue_omitsOne_nonhitter` | A designated cycle omitting 1 yields a positive seed whose orbit never visits 1. | `propext`, `Quot.sound`, and the native computation for `catalogue_cycle_check`. |
| `rule30_certificate` through `rule59_certificate` | Cycle certificate for each of the thirty follow-up rules. | `propext`, `Quot.sound`, and the native computation for `catalogue_cycle_check`. |
| `vicsekCross_growth_then_contract` | Any nonempty run of center steps in rule 56 followed by a contracting step ends strictly above the initial state. | `propext` and `Quot.sound`. |

The report records each compiler-generated `native_decide` axiom by its exact name. Those checks rely on native evaluation. The million-start scans and competing-cycle cutoffs come from the external exact-integer audits. Reproduce the Lean check in Codespaces with `lean +leanprover/lean4:v4.33.1 Fractal59.lean` from the pinned source directory.

# Codespaces replays of retained Collatz sources

**Ilakkuvaselvi Manoharan**  
Independent Researcher, Naperville, Illinois, USA  
[ORCID 0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416)

## Twelve finite cycle certificates

The retained `FractalCollatz.lean` defines a residue-affine step, its iteration, and the universal-entry proposition. For each exact rule and listed cycle, a different theorem zips the cycle with its cyclic successor list and verifies that every actual transition equals the stated successor. The twelve theorems cover 68 directed edges. The replay in Lean 4.33.1 confirms all twelve finite declarations. Each prints no axiom dependencies. Every universal-entry proposition is still open.

| Rule | Declaration in `FractalCollatz` | Edges |
| --- | --- | ---: |
| Terdragon | `TerdragonCycleEdges` | 4 |
| Hilbert curve | `HilbertCurveCycleEdges` | 3 |
| Sierpiński pentagon | `SierpinskiPentagonCycleEdges` | 3 |
| Sierpiński hexagon | `SierpinskiHexagonCycleEdges` | 11 |
| Minkowski sausage | `MinkowskiSausageCycleEdges` | 8 |
| Two-by-five Cantor product | `TwoByFiveCantorProductCycleEdges` | 3 |
| Three-by-four Cantor product | `ThreeByFourCantorProductCycleEdges` | 8 |
| Four-by-five Cantor product | `FourByFiveCantorProductCycleEdges` | 5 |
| Eleven-of-thirteen Cantor set | `ElevenOfThirteenCantorSetCycleEdges` | 5 |
| Thirteen-of-fifteen Cantor set | `ThirteenOfFifteenCantorSetCycleEdges` | 10 |
| Three-by-five Cantor product | `ThreeByFiveCantorProductCycleEdges` | 5 |
| Four-by-four Cantor product | `FourByFourCantorProductCycleEdges` | 3 |

The earlier Zenodo reproducibility archive includes the exact-integer audit programs and the TeX paper. The Lean file in this dossier is the separately retained author source, identified by SHA-256 in the replay transcript. [Twelve-map preprint](https://sci-layer.vercel.app/articles/twelve-fractal-inspired-collatz-type-maps) · [Zenodo version](https://doi.org/10.5281/zenodo.25028717)

## The 28-class parity refinement

Use the shortcut map $S$, with $S(n)=n/2$ on even $n$ and $S(n)=(3n+1)/2$ on odd $n$. The source assigns weight $-17$ to even inputs and $10$ to odd inputs. The prefix score is the sum of these weights. The exact 28 classes modulo $4608$ are listed in `CollatzTwentyEight.lean`. Splitting each into 64 classes modulo $294912$ gives 1792 possibilities. A lifted class passes the finite test if its uniform affine prefix has negative score at a time $0\leq k\leq15$. Exactly 727 lifted classes pass. The negative score of the remaining 1065 lifts at some later time is the hypothesis in the conditional reduction.

The file also proves that each original residue class has arbitrarily large starts with no negative prefix through any prescribed finite horizon. This obstructs a uniform horizon on the unsplit classes. For the residue $1535\bmod4608$, the source constructs arbitrarily large starts with an exact first negative time $k+\lfloor10k/17\rfloor+1$ for each $k\geq9$. The two-run identity separates the initial odd run from a subsequent sufficiently long even run and explicitly assumes a power-of-two divisibility condition for the even run. [Parent parity-count reduction](https://github.com/lefttosolve2/open-math-agents/pull/244462)

The exact retained source checks a finite search and conditional reductions. The original 28-class bound for every eligible start remains open. The upstream PR and the source-level Lean audit have their own statuses.

Lean 4.33.1 in GitHub Codespaces checked all ten named declarations at the exact source hash shown in the transcript. This replay records declaration-level verification separately from PR status.

| Declaration in `CollatzTwentyEight` | Kernel dependencies |
| --- | --- |
| `twentyEight_from_uncovered` | propext, Classical.choice, Quot.sound |
| `every_original_class_has_arbitrarily_late_witnesses` | propext, Quot.sound |
| `covered_lift_count` | None |
| `residue1535_exact_witness_time` | propext, Quot.sound |
| `score_eq_sum` | propext, Classical.choice, Quot.sound |
| `score_append` | propext |
| `affine_sound` | propext, Quot.sound |
| `certified_lift_has_negative_prefix` | propext, Quot.sound |
| `uncovered_lift_has_no_negative_prefix_through_fifteen` | propext, Quot.sound |
| `first_negative_after_two_runs` | propext, Quot.sound |

## Reproduction

The raw report `AXIOMS.txt` records Lean 4.33.1, source hashes, the Formal Conjectures checkout, and the Mathlib revision used for the parity-refinement source. The replay compiles the original cycle source and adds `#print axioms` commands to copies of both files. Run `bash replay.sh` in GitHub Codespaces with the pinned environment and both Lean files in the same directory.

[Replay transcript and exact dependencies](https://ilakk-manoharan.vercel.app/lemmapilot/collatz-research-dossier/replays/AXIOMS.txt)

# Appendix D. Collatz Conjecture Challenge and pinned Lean evidence

The Collatz Conjecture Challenge catalogue records 21 entries authored by **Ilakkuvaselvi Manoharan**, Independent Researcher, Naperville, Illinois, USA, [ORCID 0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416). Its sixth archived snapshot records a public Lean link for every entry and 18 distinct public URLs. Several entries cite the same theorem because different papers use the same result. Each row below states what the linked Lean evidence establishes. [Public CCC catalogue](https://ccchallenge.org/) · [Pinned catalogue snapshot](https://github.com/ilakkmanoharan/LemmaPilot/blob/e58213c361a689c5c1999ef16a905147088f138f/activity/ccchallenge/versions/v6.json)

## Conditional geometric rank descent

The geometric program in Chapter 2 asks for an explicit natural-valued rank that eventually decreases from each ordinary Collatz state above 1. The new Lean file formalizes the implication from that hypothesis. Let `orbit n k` be the result after $k$ standard iterations, using $3n+1$ at an odd input. The checked declaration is `GeometricDescent.convergence_of_eventual_rank_descent`, with the following statement.

```lean
theorem convergence_of_eventual_rank_descent (rank : Nat → Nat)
    (descent : ∀ n : Nat, 1 < n → ∃ k : Nat, 0 < k ∧
      rank (orbit n k) < rank n) :
    ∀ n : Nat, 0 < n → ∃ k : Nat, orbit n k = 1
```

The proof uses strong induction on `rank n`. The seed 1 takes zero steps. Otherwise the premise gives a positive iterate of lower rank, and the proof of positivity makes that iterate eligible for the induction hypothesis. The separate identity `orbit_add` composes the two times. The file also proves `step_pos` and `orbit_pos`. Construction of a rank satisfying `descent` remains the open step. The SciLayer PR carrying the checked source is an open draft. [Geometric research note](https://sci-layer.vercel.app/articles/collatz-geometric-descent-research-note) · [SciLayer draft PR #1](https://github.com/ilakkmanoharan/SciLayer/pull/1) · [Pinned Lean file](https://github.com/ilakkmanoharan/SciLayer/blob/30ad49506e271e829aeccd7b0f6080248d192d9e/content/articles/collatz-geometric-descent-research-note/GeometricDescent.lean)

GitHub Codespaces replayed the pinned file for this edition with Lean 4.33.1 at toolchain commit `819816b2e0a3bf405af45ae5c7af2491d8f5bee6`. The theorem reports `[propext, Quot.sound]`. Run `lean +leanprover/lean4:v4.33.1 GeometricDescent.lean` from the pinned source directory to reproduce the check and its `#print axioms` output. The CCC record credits OpenAI GPT-6 via Codex for formalization assistance. [Archived source and verification record](https://github.com/ilakkmanoharan/LemmaPilot/tree/e58213c361a689c5c1999ef16a905147088f138f/activity/ccchallenge/sources/geometric-rank) · [CCC geometric-rank entry](https://ccchallenge.org/#Manoharan2026l)

## What the 59-rule checker proves

`Fractal59.lean` defines `Rule.step` by Euclidean division and residue lookup. For each concrete rule, `Rule.CycleCertificate` requires a nonempty list of distinct positive members, equality between the mapped list and its one-position rotation, return at the list length, and equality of the first orbit trace with the list. The lemma `trace_getElem?_eq_some` identifies list position $j$ with the $j$th iterate. An earlier positive return would put the initial state in the tail of the certified list and contradict distinctness. `Rule.iterate_mem_cycle` proves invariance at every time from any cycle member. A certified positive cycle that omits 1 therefore supplies an explicit positive seed whose orbit avoids 1. [Pinned source and complete report](https://github.com/ilakkmanoharan/SciLayer/tree/ce7bda42ac3a58215bc873d59582a1e3433f8ed6/content/articles/fifty-nine-fractal-cycle-entry-conjectures/Formal)

`Rule.WellFormed` checks a positive modulus, positive multipliers for every residue, and positive offsets at nonzero residues. For a positive multiple of the modulus, the quotient supplies positivity even when the offset is zero. The theorem `catalogue_exact_distinct` checks every pair using an explicit finite selection of positive witnesses. For rules with moduli $m_1,m_2$, the check accepts a mismatch at $\max(1,m_1m_2)$ or at some seed in $1,\ldots,64$. `Rule.DistinctFrom.has_witness` turns that finite result into the stated difference of functions on the positive integers. This is a distinction within the published set of 59 rules. Historical originality is a separate literature question.

Every `conjectureNN` is a proposition requiring every positive seed to reach the associated cycle. Both parameterized family definitions quantify over every depth $d\ge2$. Those universal propositions remain open. The million-start basin tests and competing-period exclusions have their own exact-integer computation records. The finite Hilbert octant basin bound is a paper argument. The separate proof `vicsekCross_growth_then_contract` gives an obstruction to a particular descent strategy for rule 56. For each positive length $k$ of center steps (residue 2 modulo 5), if the next input leaves that residue then the following step ends strictly above the initial state. The proof combines the center identity $5(2T(n)+1)=9(2n+1)$ with the other-residue inequality $5(2T(n)+1)\ge3(2n+1)+2$ and inducts on the length of the center run. [Exact Vicsek declarations](https://github.com/ilakkmanoharan/SciLayer/blob/ce7bda42ac3a58215bc873d59582a1e3433f8ed6/content/articles/fifty-nine-fractal-cycle-entry-conjectures/Formal/Fractal59.lean#L568-L596)

The Codespaces replay of `Fractal59.lean` reproduced all 48 declaration reports. They list `propext` and `Quot.sound` where indicated, plus the named compiler-generated native evaluation dependencies for specific finite checks. The trust basis for each native check includes the evaluation that supplied that dependency. The compiler names are part of the exact report. [Original `#print axioms` output](https://github.com/ilakkmanoharan/SciLayer/blob/ce7bda42ac3a58215bc873d59582a1e3433f8ed6/content/articles/fifty-nine-fractal-cycle-entry-conjectures/Formal/axioms.txt)

| Checked declarations in `Fractal59` | Dependencies printed |
|---|---|
| `catalogue_size` | `propext` |
| `catalogue_wellFormed_check` | `propext`, `catalogue_wellFormed_check._native.native_decide.ax_1_1` |
| `catalogue_positive` | `propext`, `Quot.sound`, `catalogue_wellFormed_check._native.native_decide.ax_1_1` |
| `catalogue_cycle_check` | `propext`, `catalogue_cycle_check._native.native_decide.ax_1_1` |
| `catalogue_cycleCertificate`, `catalogue_leastPeriod`, `catalogue_omitsOne_nonhitter`, and each of `rule30_certificate` through `rule59_certificate` | `propext`, `Quot.sound`, `catalogue_cycle_check._native.native_decide.ax_1_1` |
| `catalogue_containsOne_count` | `propext`, `catalogue_containsOne_count._native.native_decide.ax_1_1` |
| `catalogue_omitsOne_count` | `propext`, `catalogue_omitsOne_count._native.native_decide.ax_1_1` |
| `catalogue_exact_distinct` | `propext`, `Quot.sound`, `catalogue_exact_distinct._native.native_decide.ax_1_1` |
| `trace_getElem?_eq_some`, `Rule.step_positive`, `Rule.leastPeriod_of_certificate`, `Rule.iterate_mem_cycle`, `Rule.DistinctFrom.has_witness`, `vicsekCross_center_identity`, `vicsekCross_contraction_lower`, `vicsekCross_growth_then_contract` | `propext`, `Quot.sound` |

Reproduce from the pinned `Formal` directory in Codespaces with `lean +leanprover/lean4:v4.33.1 Fractal59.lean`. The archived run used toolchain commit `819816b2e0a3bf405af45ae5c7af2491d8f5bee6` on x86-64 Linux. The package includes the source template, generator, and declaration-level report. OpenAI Codex assisted with formalization and verification. [Pinned reproduction instructions](https://github.com/ilakkmanoharan/SciLayer/blob/ce7bda42ac3a58215bc873d59582a1e3433f8ed6/content/articles/fifty-nine-fractal-cycle-entry-conjectures/Formal/README.md)

## How the backward Collatz evidence grew

Four archived source versions preserve distinct proof stages. Version 1 verifies immediate inverse branches, tree membership versus reaching 1, equivalence of universal strict descent with full tree coverage, the residue identities, and the starting witness at $2^{73}+1$. Version 2 adds `ResidueDescent.lean`, with affine lifts, finite-precision descent certificates, and the bounded-survivor obstruction. Version 3 adds arbitrarily long surviving plateaus. Version 4 adds the odd-step budget tests, the seed-27 example, and the equivalence of universal budget reversal with reaching 1. The inverse-tree witness and the slow-frontier first-descent calculation are distinct finite results. The aggregate 4,096-start scan remains separate computational evidence. [Version 1](https://github.com/ilakkmanoharan/SciLayer/tree/b0b2d3f8af68cfb7d89a9cbe1248bc96a3d7ae33/content/articles/backward-collatz-fractal-descent) · [Version 2](https://github.com/ilakkmanoharan/SciLayer/tree/0122b6cdc0d18b357c95ba74d7b089a31957d73f/content/articles/backward-collatz-fractal-descent) · [Version 3](https://github.com/ilakkmanoharan/SciLayer/tree/f88beabbb0493913ef7c81b0cf1cc92e989bd6f2/content/articles/backward-collatz-fractal-descent) · [Version 4](https://github.com/ilakkmanoharan/SciLayer/tree/8e68428736b1ceddc3bd9fd54695b337d886c851/content/articles/backward-collatz-fractal-descent)

The archived Lean 4.33.1 reports refine the dependency summaries in Appendix A. Names in the table are qualified by the module shown at left. [Backward Collatz audit](https://github.com/ilakkmanoharan/SciLayer/blob/8e68428736b1ceddc3bd9fd54695b337d886c851/content/articles/backward-collatz-fractal-descent/lean-audit.txt) · [Residue descent audit](https://github.com/ilakkmanoharan/SciLayer/blob/8e68428736b1ceddc3bd9fd54695b337d886c851/content/articles/backward-collatz-fractal-descent/residue-lean-audit.txt)

| Module | Declarations | Dependencies printed |
|---|---|---|
| `BackwardCollatz` | `firstFrontierWitness` | None |
| `BackwardCollatz` | `repeatedOddInverse`, `repeatedOddInverseValue`, `oddBranchRefinesModulus` | `propext`, `Quot.sound` |
| `BackwardCollatz` | `inverseBranches`, `treeIffReaches`, `descentIffCoverage`, `doublingRayResidues`, `doubleDoubleRayResidues` | `propext`, `Classical.choice`, `Quot.sound` |
| `ResidueDescent` | `slowFrontierFirstDescent` | None |
| `ResidueDescent` | `budgetExample27` | `propext` |
| `ResidueDescent` | `boundedSurvivor`, `budgetAfterOne`, `universalBudgetIffReachesOne` | `propext`, `Classical.choice`, `Quot.sound` |
| `ResidueDescent` | `classCertificateIff`, `precisionComplete`, `shortcutStandardIterate`, `firstFrontierClass`, `slowFrontierClass`, `lift`, `affineLower`, `descentForcesContraction`, `descentLifts`, `allOdd`, `plateauSurvives`, `plateauNoDescent`, `plateauRepresentative`, `survivalEnvelope`, `survivalOddBudget`, `exitByOddBudget`, `cannotKeepRepresentative` | `propext`, `Quot.sound` |

## The 21 public catalogue links

The formal scope and model disclosures below are those preserved in v6. The model names in the final column are shortened only by omitting the displayed attribution to Codex. Entries pointing to line ranges of `Fractal59.lean` link to the definitions for those rule IDs. The same module proves the general checked results through its catalogue theorems. The linked ternary package covers the three entries' shared ternary result. Its checks include `ternary_cycle_trace`, which prints no dependencies, and `ternary_least_period`, which prints `propext` and `Quot.sound`. The same source proves `ternary_entry_iff_first_descent`. [Public source checksums and archive mapping](https://github.com/ilakkmanoharan/LemmaPilot/blob/e58213c361a689c5c1999ef16a905147088f138f/activity/ccchallenge/versions/v6-public-links.json)

| CCC entry | Public Lean source and checked scope | Disclosed model via Codex |
|---|---|---|
| [Eight-cycle research survey](https://ccchallenge.org/#Manoharan2026) | [Ternary package](https://github.com/lefttosolve2/open-math-agents/tree/4e15fb470ba9bdfe1077a6d66c31285f8a19b18c/research/ternary-seven-cycle-least-period). Ternary trace, least period seven, and first-descent equivalence for the ternary part. | GPT-6.2 Sol |
| [Pentaflake, Gosper curve, and Menger sponge](https://ccchallenge.org/#Manoharan2026b) | [`Fractal59.lean`, rules 09–11](https://github.com/ilakkmanoharan/SciLayer/blob/ce7bda42ac3a58215bc873d59582a1e3433f8ed6/content/articles/fifty-nine-fractal-cycle-entry-conjectures/Formal/Fractal59.lean#L146-L156). Least periods 5, 7, and 6. | OpenAI GPT-6 |
| [Twelve fractal maps](https://ccchallenge.org/#Manoharan2026c) | [`Fractal59.lean`, rules 12–23](https://github.com/ilakkmanoharan/SciLayer/blob/ce7bda42ac3a58215bc873d59582a1e3433f8ed6/content/articles/fifty-nine-fractal-cycle-entry-conjectures/Formal/Fractal59.lean#L158-L204). Twelve cycles and least periods. | OpenAI GPT-6 |
| [The original 29 conjectures](https://ccchallenge.org/#Manoharan2026d) | [`Fractal59.lean`, rules 01–29](https://github.com/ilakkmanoharan/SciLayer/blob/ce7bda42ac3a58215bc873d59582a1e3433f8ed6/content/articles/fifty-nine-fractal-cycle-entry-conjectures/Formal/Fractal59.lean#L114-L228). Historical cycles and their least periods. | OpenAI GPT-6 |
| [The 15-block minimum](https://ccchallenge.org/#Manoharan2026e) | [`CollatzFourBlocksCertificates.lean`](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/b090effe512881cd2a9f52d4a9b0fe8e1b257eda/activity/collatz-four-blocks/CollatzFourBlocksCertificates.lean). `exactMinimum` at 53,348,784,896,091 for fifteen aligned blocks. | GPT-6.2 Sol |
| [Seven fractal maps](https://ccchallenge.org/#Manoharan2026f) | [`Fractal59.lean`, rules 02–08](https://github.com/ilakkmanoharan/SciLayer/blob/ce7bda42ac3a58215bc873d59582a1e3433f8ed6/content/articles/fifty-nine-fractal-cycle-entry-conjectures/Formal/Fractal59.lean#L118-L144). Seven cycles and least periods. | OpenAI GPT-6 |
| [Curvature and ternary seven-cycle](https://ccchallenge.org/#Manoharan2026g) | [Ternary package](https://github.com/lefttosolve2/open-math-agents/tree/4e15fb470ba9bdfe1077a6d66c31285f8a19b18c/research/ternary-seven-cycle-least-period). Trace, least period, and first-descent equivalence for the ternary map. | GPT-6.2 Sol |
| [The first-descent barrier](https://ccchallenge.org/#Manoharan2026h) | [`ResidueDescent.lean` excerpt](https://github.com/ilakkmanoharan/SciLayer/blob/8e68428736b1ceddc3bd9fd54695b337d886c851/content/articles/backward-collatz-fractal-descent/ResidueDescent.lean#L58-L81). The all-odd trace formula, with the lift and bounded-survivor results elsewhere in the same file. | GPT-6.2 Sol |
| [Geometry, parity, and descent](https://ccchallenge.org/#Manoharan2026i) | [`CollatzFourBlocksCertificates.lean`](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/b090effe512881cd2a9f52d4a9b0fe8e1b257eda/activity/collatz-four-blocks/CollatzFourBlocksCertificates.lean). Exact 15-block minimum and its certificates within the broader synthesis. | GPT-6.2 Sol |
| [The backward Collatz fractal](https://ccchallenge.org/#Manoharan2026j) | [`BackwardCollatz.lean`](https://github.com/ilakkmanoharan/SciLayer/blob/b0b2d3f8af68cfb7d89a9cbe1248bc96a3d7ae33/content/articles/backward-collatz-fractal-descent/BackwardCollatz.lean). Inverse branches, coverage equivalence, residue identities, and first frontier witness. | GPT-6.2 Sol |
| [Three-dimensional geometry and descent](https://ccchallenge.org/#Manoharan2026k) | [`BackwardCollatz.lean`](https://github.com/ilakkmanoharan/SciLayer/blob/main/content/articles/backward-collatz-fractal-descent/BackwardCollatz.lean). Inverse branch proposition. The catalogue's moving URL was resolved for the v6 byte check. | GPT-6.2 Sol |
| [Geometric rank research note](https://ccchallenge.org/#Manoharan2026l) | [`GeometricDescent.lean`](https://github.com/ilakkmanoharan/SciLayer/blob/30ad49506e271e829aeccd7b0f6080248d192d9e/content/articles/collatz-geometric-descent-research-note/GeometricDescent.lean). Convergence from eventual rank descent. | OpenAI GPT-6 |
| [17-of-35 Cantor](https://ccchallenge.org/#Manoharan2026m) | [`Fractal59.lean`, rule 27](https://github.com/ilakkmanoharan/SciLayer/blob/ce7bda42ac3a58215bc873d59582a1e3433f8ed6/content/articles/fifty-nine-fractal-cycle-entry-conjectures/Formal/Fractal59.lean#L218-L220). Least period 9. | OpenAI GPT-6 |
| [19-of-39 Cantor](https://ccchallenge.org/#Manoharan2026n) | [`Fractal59.lean`, rule 28](https://github.com/ilakkmanoharan/SciLayer/blob/ce7bda42ac3a58215bc873d59582a1e3433f8ed6/content/articles/fifty-nine-fractal-cycle-entry-conjectures/Formal/Fractal59.lean#L222-L224). Least period 12. | OpenAI GPT-6 |
| [23-of-47 Cantor](https://ccchallenge.org/#Manoharan2026o) | [`Fractal59.lean`, rule 29](https://github.com/ilakkmanoharan/SciLayer/blob/ce7bda42ac3a58215bc873d59582a1e3433f8ed6/content/articles/fifty-nine-fractal-cycle-entry-conjectures/Formal/Fractal59.lean#L226-L228). Least period 9. | OpenAI GPT-6 |
| [Recovering prefix residues](https://ccchallenge.org/#Manoharan2026p) | [Left to Solve `CollatzRepeatResidue.lean`](https://github.com/lefttosolve2/open-math-agents/blob/09b6343b52fe3870cc05109c9b4bf48b3610b124/research/collatz-repeat-residue/CollatzRepeatResidue.lean). Odd cancellation and repeated-factor congruence with a known realizer. | GPT-6.2 Sol |
| [Exact seed residues](https://ccchallenge.org/#Manoharan2026q) | [SciLayer `CollatzRepeatResidue.lean`](https://github.com/ilakkmanoharan/SciLayer/blob/81ee1a07a4161195d9336477bcd27b40d3099bbd/content/articles/collatz-repeat-parity/CollatzRepeatResidue.lean). The same cancellation and congruence facts in the companion file. | GPT-6.2 Sol |
| [Quadratic Koch](https://ccchallenge.org/#Manoharan2026r) | [`Fractal59.lean`, rule 24](https://github.com/ilakkmanoharan/SciLayer/blob/ce7bda42ac3a58215bc873d59582a1e3433f8ed6/content/articles/fifty-nine-fractal-cycle-entry-conjectures/Formal/Fractal59.lean#L206-L208). Least period 6. | OpenAI GPT-6 |
| [Revised Peano](https://ccchallenge.org/#Manoharan2026s) | [`Fractal59.lean`, rule 25](https://github.com/ilakkmanoharan/SciLayer/blob/ce7bda42ac3a58215bc873d59582a1e3433f8ed6/content/articles/fifty-nine-fractal-cycle-entry-conjectures/Formal/Fractal59.lean#L210-L212). Least period 7. | OpenAI GPT-6 |
| [Lean formalization of ternary least period](https://ccchallenge.org/#Manoharan2026t) | [Ternary package](https://github.com/lefttosolve2/open-math-agents/tree/4e15fb470ba9bdfe1077a6d66c31285f8a19b18c/research/ternary-seven-cycle-least-period). `ternary_least_period` rules out any earlier positive return from 4. | GPT-6.2 Sol |
| [The 59-rule catalogue](https://ccchallenge.org/#Manoharan2026u) | [`Fractal59.lean` and audit package](https://github.com/ilakkmanoharan/SciLayer/tree/ce7bda42ac3a58215bc873d59582a1e3433f8ed6/content/articles/fifty-nine-fractal-cycle-entry-conjectures/Formal). The complete finite certificate and catalogue results above. | OpenAI GPT-6 |

The archived Lean records for the 15-block and repeat-residue results used Lean 4.33.1. The 15-block theorem `exactMinimum` reports `propext`, `Classical.choice`, and `Quot.sound`. The repeat-residue theorems `cancel_odd` and `repeat_residue` each report those same three dependencies. See Appendix A for the exact statements and additional source files. [15-block reproducibility files](https://github.com/ilakkmanoharan/LemmaPilot-evidence/tree/b090effe512881cd2a9f52d4a9b0fe8e1b257eda/activity/collatz-four-blocks) · [Repeat-residue reproducibility files](https://github.com/lefttosolve2/open-math-agents/tree/09b6343b52fe3870cc05109c9b4bf48b3610b124/research/collatz-repeat-residue)

## Catalogue history and review state

LemmaPilot and its private backup preserve the dated snapshots, both rulebook and agent-instruction revisions, and original source commit references. The archive preserves full files even when the listed URL names a line range. Its v6 verification records public Git blob IDs and archived SHA-256 hashes, including an exact resolved copy of the moving `main` link for the three-dimensional geometry entry. [Pinned archive and rulebook versions](https://github.com/ilakkmanoharan/LemmaPilot/tree/e58213c361a689c5c1999ef16a905147088f138f/activity/ccchallenge) · [Private backup archive](https://github.com/ilakkmanoharan/LemmaPilot-backup/tree/e58213c361a689c5c1999ef16a905147088f138f/activity/ccchallenge)

| December 12, 2026 snapshot (Chicago time) | Retained state |
|---|---|
| v1 at 7:50 a.m. | 20 listings and eight displayed Lean links. Expanded link and model values were outside this capture and are unknown for this revision. |
| v2 at 12:05 p.m. | 21 listings and nine Lean links. The expanded records preserve old URLs and the model disclosures then observed. |
| v3 at 12:09 p.m. | The ternary least-period listing changed from a private LemmaPilot file to the public pinned Left to Solve proof package and added the verified GPT-6.2 Sol disclosure. |
| v4 at 12:50 p.m. | 21 links, with 12 new links and three public replacements. The capture preserves the state before the next four pin and disclosure updates. |
| v5 at 12:51 p.m. | The 15-block, geometry synthesis, backward-fractal, and exact-seed-residue links were pinned and their disclosures verified as GPT-6.2 Sol via OpenAI Codex. Earlier branch-based links and model-version fields survive in v4. |
| v6 at 1:06 p.m. | 21 listings, 18 distinct public URLs, and checked matches to the individual archived files or folders. |
| v7 at 6:33 p.m. | Public reread of all 21 records and fresh Codespaces replays of the pinned conditional geometric rank and Fractal59 files. [Snapshot v7](https://github.com/ilakkmanoharan/LemmaPilot/blob/main/activity/ccchallenge/versions/v7.json) |

At 6:33 p.m. CST on December 12, 2026, all 21 expanded public cards reproduced their v6 proof URLs, model disclosures, and **Being formalised** badges. Each public audit-report section was empty. Nine entries have earlier recommendations for a scoped audit. A recorded recommendation, a submitted audit request, a completed independent audit report, and an administrator decision are distinct events. Submitted requests, completed reports, and administrator acceptances remain unverified in the archive. [Public CCC catalogue](https://ccchallenge.org/) · [Archived review record](https://github.com/ilakkmanoharan/LemmaPilot/blob/e58213c361a689c5c1999ef16a905147088f138f/activity/ccchallenge/README.md#ccc-audit-status) · [CCC audit method](https://ccchallenge.org/method)

# Collatz publications, editions, and artifact register

The SciLayer source at `9b4fa3b058f61e7a1e0921e3d9fb39316f577669` and its live author page identify 27 distinct Collatz-specific preprints and notes by Ilakkuvaselvi Manoharan, Independent Researcher, Naperville, Illinois, USA. The source register contains 30 manuscript versions, including the four separately available editions of the backward-fractal study. The 12 title-matched Zenodo version DOIs have public record metadata and file manifests. The earlier book, SciLayer, and submission log retain 20 historical alphaXiv links, with the publication and availability of each record tracked individually. A preprint posting, screening or receipt, a finite computational audit, and a Lean declaration have their own evidentiary scope. [SciLayer author profile](https://sci-layer.vercel.app/authors/0009-0008-8073-5416) · [ORCID](https://orcid.org/0009-0008-8073-5416) · [Historical book register](https://ilakk-manoharan.vercel.app/books/collatz-and-the-shape-of-a-loop.html#appendix-paper-versions) · [Venue receipt log](https://ilakk-manoharan.vercel.app/projects/lemmapilot/collatz-conjecture#collatz-publications)

## A Research Note on Geometric Descent for Collatz

The precise reduction is `GeometricDescent.convergence_of_eventual_rank_descent`. It takes an everywhere-defined natural-valued rank and an explicit eventual strict-drop hypothesis for each ordinary Collatz start above 1. The proof takes a counterexample of minimum rank and uses the forward invariance of the set of nonhitting seeds. Lean checks the implication with `propext` and `Quot.sound`. The ordinary Collatz map is the model here. Construction of a rank satisfying the hypothesis is open.

SciLayer technical note, published preprint, 2026-12-07. Current version 1. [SciLayer article](https://sci-layer.vercel.app/articles/collatz-geometric-descent-research-note) · [Pinned source folder](https://github.com/ilakkmanoharan/SciLayer/tree/9b4fa3b058f61e7a1e0921e3d9fb39316f577669/content/articles/collatz-geometric-descent-research-note) · [Pinned publication metadata](https://github.com/ilakkmanoharan/SciLayer/blob/9b4fa3b058f61e7a1e0921e3d9fb39316f577669/content/articles/collatz-geometric-descent-research-note/metadata.json) · [Companion paper PDF](https://sci-layer.vercel.app/papers/three-dimensional-collatz-descent/three-dimensional-collatz-descent.pdf) · [CCC bibliography](https://ccchallenge.org/#Manoharan2026l)

- [Version 1 manuscript](https://github.com/ilakkmanoharan/SciLayer/blob/9b4fa3b058f61e7a1e0921e3d9fb39316f577669/content/articles/collatz-geometric-descent-research-note/manuscript.md), 2026-12-07. Initial SciLayer release.

Formal and reproducibility sources. [Pinned GeometricDescent.lean](https://github.com/ilakkmanoharan/SciLayer/blob/30ad49506e271e829aeccd7b0f6080248d192d9e/content/articles/collatz-geometric-descent-research-note/GeometricDescent.lean)

## From Collatz Parity Fractals to a Lean-Verified 15-Block Minimum

The permitted five-step shortcut words are `11110`, `11101`, `11011`, and `10111`. Each has four odd steps and block map of slope $81/32$. Their initial residues modulo 32 are 15, 7, 27, and 9 respectively. The author proves that 53,348,784,896,091 is the least positive seed whose first 15 aligned blocks belong to the family. An exact witness supplies equality and a checked search excluding lower candidates uses 1,024 subtree certificates. The soundness proof identifies the requested block decisions with actual shortcut iteration. `exactCertificate` and `exactMinimum` are exported, and the latter reports `propext`, `Classical.choice`, and `Quot.sound`. An all-depth exit estimate and universal first descent remain open. The four-block progression-rigidity paper proves a different all-depth obstruction for three equally spaced seeds.

SciLayer technical note, published preprint, 2026-12-07. Current version 1. [SciLayer article](https://sci-layer.vercel.app/articles/collatz-parity-fractals-lean-15-block-minimum) · [Pinned source folder](https://github.com/ilakkmanoharan/SciLayer/tree/9b4fa3b058f61e7a1e0921e3d9fb39316f577669/content/articles/collatz-parity-fractals-lean-15-block-minimum) · [Pinned publication metadata](https://github.com/ilakkmanoharan/SciLayer/blob/9b4fa3b058f61e7a1e0921e3d9fb39316f577669/content/articles/collatz-parity-fractals-lean-15-block-minimum/metadata.json) · [PDF](https://sci-layer.vercel.app/papers/collatz-parity-fractals-lean-15-block-minimum/collatz-parity-fractals.pdf) · [Zenodo 10.5281/zenodo.25134404](https://doi.org/10.5281/zenodo.25134404) · [alphaXiv record](https://www.alphaxiv.org/abs/2612.collatz-parity-lean-verified-block-minimum) · [CCC bibliography](https://ccchallenge.org/#Manoharan2026e)

- [Version 1 manuscript](https://github.com/ilakkmanoharan/SciLayer/blob/9b4fa3b058f61e7a1e0921e3d9fb39316f577669/content/articles/collatz-parity-fractals-lean-15-block-minimum/manuscript.md), 2026-12-07. Initial publication of the Lean-verified finite four-block result.

Formal and reproducibility sources. [Pinned finite certificate](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/a4b6be7d065ab797dac7c3460eab0f260081fbc7/activity/collatz-four-blocks/CollatzFourBlocksCertificates.lean) · [Pinned Lean package](https://github.com/ilakkmanoharan/LemmaPilot-evidence/tree/b090effe512881cd2a9f52d4a9b0fe8e1b257eda/activity/collatz-four-blocks)

Publicly recorded venue dispositions. Preprints.org #248997 · declined for posting. [LemmaPilot submission log](https://ilakk-manoharan.vercel.app/projects/lemmapilot/collatz-conjecture#collatz-publications)

## The Backward Collatz Fractal and the Problem of Descent

The shortcut inverse tree has an even predecessor at every positive state and an odd predecessor on one congruence class. Reverse-depth membership is equivalent to a forward hit in the same clock. The paper treats the amount of residue information needed at increasing depth and develops a strict-descent certificate for entire arithmetic progressions. An affine parity prefix of length $k$ that contracts at its least eligible representative contracts throughout that class when its multiplicative coefficient is at most one. A branch with bounded least surviving representatives would eventually stabilize to a positive integer with no descent.

Version 2 adds the growing-precision sieve, bounded-survivor implication, and two formal frontier classes. Version 3 proves arbitrarily long plateaus of the least surviving representative and gives a 256-case scan. Version 4 gives an odd-count exit test and its equivalence with universal convergence, using an extra time bound proportional to the bit-length after a hit of 1. The frontier audit above $2^{73}$ covers 4,096 seeds with 283 classes using 1 to 105 bits. A particular path reaches 1 in 567 steps in its stated clock. The path and residue lemmas carry separate evidence. Universal strict descent remains open.

SciLayer technical note, published preprint, 2026-12-07. Current version 4. [SciLayer article](https://sci-layer.vercel.app/articles/backward-collatz-fractal-descent) · [Pinned source folder](https://github.com/ilakkmanoharan/SciLayer/tree/9b4fa3b058f61e7a1e0921e3d9fb39316f577669/content/articles/backward-collatz-fractal-descent) · [Pinned publication metadata](https://github.com/ilakkmanoharan/SciLayer/blob/9b4fa3b058f61e7a1e0921e3d9fb39316f577669/content/articles/backward-collatz-fractal-descent/metadata.json) · [PDF](https://sci-layer.vercel.app/papers/backward-collatz-fractal-descent/backward-collatz.pdf) · [alphaXiv record](https://www.alphaxiv.org/abs/2612.backward-collatz-descent-fractal) · [CCC bibliography](https://ccchallenge.org/#Manoharan2026j)

- [Version 1 manuscript](https://github.com/ilakkmanoharan/SciLayer/blob/9b4fa3b058f61e7a1e0921e3d9fb39316f577669/content/articles/backward-collatz-fractal-descent/manuscript.md), 2026-12-07. Initial preprint with the inverse-tree analysis, Lean audit, and exact-integer scan.
- [Version 2 manuscript](https://github.com/ilakkmanoharan/SciLayer/blob/9b4fa3b058f61e7a1e0921e3d9fb39316f577669/content/articles/backward-collatz-fractal-descent/manuscript-v2.md), 2026-12-07. Adds growing-precision descent certificates, exact sieve data, and Lean-checked bounded-survivor and frontier results.
- [Version 3 manuscript](https://github.com/ilakkmanoharan/SciLayer/blob/9b4fa3b058f61e7a1e0921e3d9fb39316f577669/content/articles/backward-collatz-fractal-descent/manuscript-v3.md), 2026-12-07. Adds the Lean-verified plateau theorem, a 256-case exact scan, and a comparison with observed first descent.
- [Version 4 manuscript](https://github.com/ilakkmanoharan/SciLayer/blob/9b4fa3b058f61e7a1e0921e3d9fb39316f577669/content/articles/backward-collatz-fractal-descent/manuscript-v4.md), 2026-12-07. Adds the representative-dependent exit test, the 11h bound after reaching 1, the formal equivalence, and exact experiments.

Formal and reproducibility sources. [BackwardCollatz.lean](https://github.com/ilakkmanoharan/SciLayer/blob/9b4fa3b058f61e7a1e0921e3d9fb39316f577669/content/articles/backward-collatz-fractal-descent/BackwardCollatz.lean) · [ResidueDescent.lean](https://github.com/ilakkmanoharan/SciLayer/blob/9b4fa3b058f61e7a1e0921e3d9fb39316f577669/content/articles/backward-collatz-fractal-descent/ResidueDescent.lean) · [Lean and computational artifacts](https://github.com/ilakkmanoharan/SciLayer/tree/main/content/articles/backward-collatz-fractal-descent)

Publicly recorded venue dispositions. Preprints.org #249275 · received. [LemmaPilot submission log](https://ilakk-manoharan.vercel.app/projects/lemmapilot/collatz-conjecture#collatz-publications)

## Three Dimensional Geometry and Collatz Descent

A faithful embedding transfers the arithmetic transition to a geometric representation. A nonnegative integer rank whose value strictly decreases at some future iterate for every seed above 1 implies convergence by choosing a least-ranked counterexample. The rank requirement contains the central difficulty. Fixed residue labels eventually lose information needed for deep inverse branches, and arbitrarily long growing trajectories prevent a fixed time window for strict numerical descent. This paper develops the geometric motivation and the elementary obstructions behind the later formal rank note.

SciLayer article, published preprint, 2026-12-07. Current version 1. [SciLayer article](https://sci-layer.vercel.app/articles/three-dimensional-collatz-descent) · [Pinned source folder](https://github.com/ilakkmanoharan/SciLayer/tree/9b4fa3b058f61e7a1e0921e3d9fb39316f577669/content/articles/three-dimensional-collatz-descent) · [Pinned publication metadata](https://github.com/ilakkmanoharan/SciLayer/blob/9b4fa3b058f61e7a1e0921e3d9fb39316f577669/content/articles/three-dimensional-collatz-descent/metadata.json) · [PDF](https://sci-layer.vercel.app/papers/three-dimensional-collatz-descent/three-dimensional-collatz-descent.pdf) · [alphaXiv record](https://www.alphaxiv.org/abs/2612.three-dimensional-collatz-descent) · [CCC bibliography](https://ccchallenge.org/#Manoharan2026k)

- [Version 1 manuscript](https://github.com/ilakkmanoharan/SciLayer/blob/9b4fa3b058f61e7a1e0921e3d9fb39316f577669/content/articles/three-dimensional-collatz-descent/manuscript.md), 2026-12-07. Initial SciLayer release.

Publicly recorded venue dispositions. The American Mathematical Monthly · submission received. Preprints.org #249041 · declined for posting. [LemmaPilot submission log](https://ilakk-manoharan.vercel.app/projects/lemmapilot/collatz-conjecture#collatz-publications)

## Collatz Geometry, Parity, and Descent

The 31-page version 1 combines the reverse tree, faithful geometric rank, growing-precision search for arithmetic-progression descent certificates, arbitrarily long survivor plateaus, the odd-count exit test, and the exact 15-block minimum. It also inventories experiments and a separate four-point parity-count target. The compact book treatment and the expanded current manuscript retain the evidence for these distinct questions. The general rank construction and the remaining universal parity-count problem stay open.

SciLayer article, published preprint, 2026-12-08. Current version 1. [SciLayer article](https://sci-layer.vercel.app/articles/collatz-geometry-parity-and-descent) · [Pinned source folder](https://github.com/ilakkmanoharan/SciLayer/tree/9b4fa3b058f61e7a1e0921e3d9fb39316f577669/content/articles/collatz-geometry-parity-and-descent) · [Pinned publication metadata](https://github.com/ilakkmanoharan/SciLayer/blob/9b4fa3b058f61e7a1e0921e3d9fb39316f577669/content/articles/collatz-geometry-parity-and-descent/metadata.json) · [PDF](https://sci-layer.vercel.app/papers/collatz-geometry-parity-and-descent/collatz-geometry-parity-and-descent.pdf) · [Zenodo 10.5281/zenodo.25134557](https://doi.org/10.5281/zenodo.25134557) · [alphaXiv record](https://www.alphaxiv.org/abs/2612.collatz-parity-descent-geometry) · [CCC bibliography](https://ccchallenge.org/#Manoharan2026i)

- [Version 1 manuscript](https://github.com/ilakkmanoharan/SciLayer/blob/9b4fa3b058f61e7a1e0921e3d9fb39316f577669/content/articles/collatz-geometry-parity-and-descent/manuscript.md), 2026-12-08. Consolidates the Collatz manuscripts, partial results, and retained research notes.

Publicly recorded venue dispositions. Preprints.org #249281 · declined for posting. [LemmaPilot submission log](https://ilakk-manoharan.vercel.app/projects/lemmapilot/collatz-conjecture#collatz-publications)

## The Collatz Parity Fractal and the First-Descent Barrier

The shortcut parity map identifies parity words of length $k$ with residue classes modulo $2^k$. Each extra bit refines a parent class into two children, with 2-adic distance scaled by one half. The integer affine update through a prefix has form $(3^{o}n+b)/2^k$. Its first descent condition is the strict inequality $(3^{o}-2^k)n+b<0$. Intersecting the complementary linear inequalities gives the exact finite survivor cutoff in the parity cylinder. A positive-integer path surviving every prefix is exactly the obstruction to universal first descent. Starts $2^k-1$ supply arbitrarily long initial growth. Exact computation found first descent for starts 2 through 1,000,000 with longest delay 176 shortcut steps. A separate bounded audit compared cylinder calculations with direct simulation through depth 24.

SciLayer article, published preprint, 2026-12-08. Current version 1. [SciLayer article](https://sci-layer.vercel.app/articles/collatz-fractal-energy-first-descent) · [Pinned source folder](https://github.com/ilakkmanoharan/SciLayer/tree/9b4fa3b058f61e7a1e0921e3d9fb39316f577669/content/articles/collatz-fractal-energy-first-descent) · [Pinned publication metadata](https://github.com/ilakkmanoharan/SciLayer/blob/9b4fa3b058f61e7a1e0921e3d9fb39316f577669/content/articles/collatz-fractal-energy-first-descent/metadata.json) · [PDF](https://sci-layer.vercel.app/papers/collatz-fractal-energy-first-descent/collatz-fractal-energy-first-descent.pdf) · [alphaXiv record](https://www.alphaxiv.org/abs/2612.collatz-parity-first-descent) · [CCC bibliography](https://ccchallenge.org/#Manoharan2026h)

- [Version 1 manuscript](https://github.com/ilakkmanoharan/SciLayer/blob/9b4fa3b058f61e7a1e0921e3d9fb39316f577669/content/articles/collatz-fractal-energy-first-descent/manuscript.md), 2026-12-08. Initial SciLayer release with reproducible exact-integer experiments.

## Collatz Curvature and the Ternary Seven-Cycle Conjecture

The author compares smooth interpolants of the same shortcut values. Matching integer values and derivatives still permits the curvature to vanish at every integer in a second interpolation. Reflecting the graph preserves Euclidean information but can place a separate positive cycle in the induced system. The exact parity-tree scaling is an arithmetic statement in the 2-adic metric. The ternary construction acts on $n=3q+r$ with arrays $(1,4,4)$ and $(0,4,3)$ and has designated cycle $4,8,11,15,5,7,12$. The source verifies all positive seeds through one million by exact calculation and excludes competing positive cycles through period 12 in the reported audit. A growing branch admits arbitrary finite run length. Universal entry remains open.

SciLayer article, published preprint, 2026-12-09. Current version 1. [SciLayer article](https://sci-layer.vercel.app/articles/collatz-curvature-and-ternary-seven-cycle) · [Pinned source folder](https://github.com/ilakkmanoharan/SciLayer/tree/9b4fa3b058f61e7a1e0921e3d9fb39316f577669/content/articles/collatz-curvature-and-ternary-seven-cycle) · [Pinned publication metadata](https://github.com/ilakkmanoharan/SciLayer/blob/9b4fa3b058f61e7a1e0921e3d9fb39316f577669/content/articles/collatz-curvature-and-ternary-seven-cycle/metadata.json) · [PDF](https://sci-layer.vercel.app/papers/collatz-curvature-and-ternary-seven-cycle/collatz-curvature-and-ternary-seven-cycle.pdf) · [Zenodo 10.5281/zenodo.25014267](https://doi.org/10.5281/zenodo.25014267) · [alphaXiv record](https://www.alphaxiv.org/abs/2612.collatz-curvature-ternary-seven-cycle) · [CCC bibliography](https://ccchallenge.org/#Manoharan2026g)

- [Version 1 manuscript](https://github.com/ilakkmanoharan/SciLayer/blob/9b4fa3b058f61e7a1e0921e3d9fb39316f577669/content/articles/collatz-curvature-and-ternary-seven-cycle/manuscript.md), 2026-12-09. Initial preprint with exact curvature formulas, arithmetic controls, and the ternary seven-cycle conjecture.

Formal and reproducibility sources. [TernarySevenCycle.lean](https://github.com/ilakkmanoharan/LemmaPilot/blob/b317a9eb7fb5526cb924aac680caa21d61295cce/activity/collatz-ternary-seven-cycle/TernarySevenCycle.lean)

Publicly recorded venue dispositions. Proceedings of the American Mathematical Society · receipt 261209-tej89. Preprints.org #249430 · received. [LemmaPilot submission log](https://ilakk-manoharan.vercel.app/projects/lemmapilot/collatz-conjecture#collatz-publications)

## Collatz Research Survey and Eight Fractal-Inspired Cycle Conjectures

The survey records rules 1 through 8, including the original ternary example, with designated cycles, an exact-integer start audit, and the individual proposal links. It connects the affine-return method and first-descent equivalence to the classical backward tree, geometric rank, parity certificates, 15-block theorem, and separate parity-count questions. It records the common obstruction of an infinite surviving branch with a bounded least representative. The eight universal entry problems retain the same statements when reproduced in the later atlases.

SciLayer article, published preprint, 2026-12-09. Current version 1. [SciLayer article](https://sci-layer.vercel.app/articles/collatz-research-survey-and-eight-cycle-conjectures) · [Pinned source folder](https://github.com/ilakkmanoharan/SciLayer/tree/9b4fa3b058f61e7a1e0921e3d9fb39316f577669/content/articles/collatz-research-survey-and-eight-cycle-conjectures) · [Pinned publication metadata](https://github.com/ilakkmanoharan/SciLayer/blob/9b4fa3b058f61e7a1e0921e3d9fb39316f577669/content/articles/collatz-research-survey-and-eight-cycle-conjectures/metadata.json) · [PDF](https://sci-layer.vercel.app/papers/collatz-research-survey-and-eight-cycle-conjectures/collatz-research-survey-and-eight-cycle-conjectures.pdf) · [Zenodo 10.5281/zenodo.25025763](https://doi.org/10.5281/zenodo.25025763) · [alphaXiv record](https://www.alphaxiv.org/abs/2612.collatz-fractal-cycle-conjectures)

- [Version 1 manuscript](https://github.com/ilakkmanoharan/SciLayer/blob/9b4fa3b058f61e7a1e0921e3d9fb39316f577669/content/articles/collatz-research-survey-and-eight-cycle-conjectures/manuscript.md), 2026-12-09. Survey of eight cycle conjectures and the classical Collatz research record, with an exact affine-return audit.

Formal and reproducibility sources. [TernarySevenCycle.lean](https://github.com/ilakkmanoharan/LemmaPilot/blob/b317a9eb7fb5526cb924aac680caa21d61295cce/activity/collatz-ternary-seven-cycle/TernarySevenCycle.lean)

Publicly recorded venue dispositions. Preprints.org #249519 · received. [LemmaPilot submission log](https://ilakk-manoharan.vercel.app/projects/lemmapilot/collatz-conjecture#collatz-publications)

## Seven Fractal-Inspired Collatz Maps

The seven rules now numbered 2 through 8 use the Sierpiński triangle, Koch curve, Cantor dust, Vicsek fractal, hexaflake, Sierpiński carpet, and three-of-four Cantor product. Their branch coefficients, ordered cycles, and individual proposals are in the numbered atlas. Each positive seed up to one million reached its target in exact integer tests. An enumeration of 1,066,260 residue words excludes competitors through period 6. The paper proves exact residue refinement and the possibility of arbitrarily long initial growth, then gives a strict-descent formulation. All seven universal entry statements remain open.

SciLayer article, published preprint, 2026-12-09. Current version 1. [SciLayer article](https://sci-layer.vercel.app/articles/seven-fractal-inspired-collatz-maps) · [Pinned source folder](https://github.com/ilakkmanoharan/SciLayer/tree/9b4fa3b058f61e7a1e0921e3d9fb39316f577669/content/articles/seven-fractal-inspired-collatz-maps) · [Pinned publication metadata](https://github.com/ilakkmanoharan/SciLayer/blob/9b4fa3b058f61e7a1e0921e3d9fb39316f577669/content/articles/seven-fractal-inspired-collatz-maps/metadata.json) · [PDF](https://sci-layer.vercel.app/papers/seven-fractal-inspired-collatz-maps/seven-fractal-inspired-collatz-maps.pdf) · [Zenodo 10.5281/zenodo.25025064](https://doi.org/10.5281/zenodo.25025064) · [alphaXiv record](https://www.alphaxiv.org/abs/2612.fractal-inspired-collatz-maps) · [CCC bibliography](https://ccchallenge.org/#Manoharan2026f)

- [Version 1 manuscript](https://github.com/ilakkmanoharan/SciLayer/blob/9b4fa3b058f61e7a1e0921e3d9fb39316f577669/content/articles/seven-fractal-inspired-collatz-maps/manuscript.md), 2026-12-09. Initial preprint with exact rules and cycles, seven million orbit checks, and a prior-art comparison.

Publicly recorded venue dispositions. Preprints.org #249510 · received. [LemmaPilot submission log](https://ilakk-manoharan.vercel.app/projects/lemmapilot/collatz-conjecture#collatz-publications)

## Three Fractal-Inspired Collatz Maps from the Pentaflake, Gosper Curve, and Menger Sponge

The Pentaflake, Gosper curve, and Menger sponge are now rules 9 through 11 with respective moduli 6, 7, and 20 and respective designated least periods 5, 7, and 6. The exact audit covers one million starts for each and 172,774 residue words through length four for competing cycles. Their three individual proposal PRs retain the exact rule and its open universal assertion. An arbitrarily long initial run of growth is possible for each.

SciLayer article, published preprint, 2026-12-09. Current version 1. [SciLayer article](https://sci-layer.vercel.app/articles/three-fractal-inspired-collatz-maps) · [Pinned source folder](https://github.com/ilakkmanoharan/SciLayer/tree/9b4fa3b058f61e7a1e0921e3d9fb39316f577669/content/articles/three-fractal-inspired-collatz-maps) · [Pinned publication metadata](https://github.com/ilakkmanoharan/SciLayer/blob/9b4fa3b058f61e7a1e0921e3d9fb39316f577669/content/articles/three-fractal-inspired-collatz-maps/metadata.json) · [PDF](https://sci-layer.vercel.app/papers/three-fractal-inspired-collatz-maps/three-fractal-inspired-collatz-maps.pdf) · [Zenodo 10.5281/zenodo.25027285](https://doi.org/10.5281/zenodo.25027285) · [alphaXiv record](https://www.alphaxiv.org/abs/2612.three-fractal-inspired-collatz-maps)

- [Version 1 manuscript](https://github.com/ilakkmanoharan/SciLayer/blob/9b4fa3b058f61e7a1e0921e3d9fb39316f577669/content/articles/three-fractal-inspired-collatz-maps/manuscript.md), 2026-12-09. Initial preprint with three exact cycle rules, three million orbit checks, and short-cycle exclusion.

Publicly recorded venue dispositions. Preprints.org #249526 · received. [LemmaPilot submission log](https://ilakk-manoharan.vercel.app/projects/lemmapilot/collatz-conjecture#collatz-publications)

## Twelve Fractal-Inspired Collatz-Type Maps

Rules 12 through 23 are Terdragon, Hilbert curve, Sierpiński pentagon, Sierpiński hexagon, Minkowski sausage, and seven Cantor or Cantor-product rules. Six targets contain 1 and six omit it. The twelve individual hypotheses ask for entry into the designated cycle. Each paper audit covers a million starts and excludes competing positive cycles through least period six. Expanding branches yield arbitrary initial growth. The linked source archive and the numbered atlas preserve the full coefficients and cycles. Lean certificates cover the displayed cycles and finite orbit facts where named in the formal report. Universal entry remains open for each.

SciLayer article, published preprint, 2026-12-09. Current version 1. [SciLayer article](https://sci-layer.vercel.app/articles/twelve-fractal-inspired-collatz-type-maps) · [Pinned source folder](https://github.com/ilakkmanoharan/SciLayer/tree/9b4fa3b058f61e7a1e0921e3d9fb39316f577669/content/articles/twelve-fractal-inspired-collatz-type-maps) · [Pinned publication metadata](https://github.com/ilakkmanoharan/SciLayer/blob/9b4fa3b058f61e7a1e0921e3d9fb39316f577669/content/articles/twelve-fractal-inspired-collatz-type-maps/metadata.json) · [PDF](https://sci-layer.vercel.app/papers/twelve-fractal-inspired-collatz-type-maps/twelve-fractal-collatz-maps.pdf) · [Zenodo 10.5281/zenodo.25028717](https://doi.org/10.5281/zenodo.25028717) · [alphaXiv record](https://www.alphaxiv.org/abs/2612.twelve-fractal-inspired-collatz-type-maps) · [CCC bibliography](https://ccchallenge.org/#Manoharan2026c)

- [Version 1 manuscript](https://github.com/ilakkmanoharan/SciLayer/blob/9b4fa3b058f61e7a1e0921e3d9fb39316f577669/content/articles/twelve-fractal-inspired-collatz-type-maps/manuscript.md), 2026-12-09. Preprint with twelve exact rules, cycle-entry conjectures, and reproducible finite audits.

## 29 Fractal Inspired Collatz Cycle Conjectures

The first consolidated numbered atlas gives all 29 exact rules, residue coefficients, cycle lengths, individual proposal links, and the one-million-start audit for each. It treats affine composition, CRT itinerary conditions, the identity-return case, and the least-counterexample strict-descent equivalence for generalized maps. The revised Peano and revised Sierpiński arrowhead coefficients are distinguished from earlier same-name experiments. The later 59-map release retains these 29 maps and adds 30 exact rules. These two published records document different catalogue sizes and reproducibility packages.

SciLayer article, published preprint, 2026-12-10. Current version 1. [SciLayer article](https://sci-layer.vercel.app/articles/twenty-nine-fractal-cycle-conjectures) · [Pinned source folder](https://github.com/ilakkmanoharan/SciLayer/tree/9b4fa3b058f61e7a1e0921e3d9fb39316f577669/content/articles/twenty-nine-fractal-cycle-conjectures) · [Pinned publication metadata](https://github.com/ilakkmanoharan/SciLayer/blob/9b4fa3b058f61e7a1e0921e3d9fb39316f577669/content/articles/twenty-nine-fractal-cycle-conjectures/metadata.json) · [PDF](https://sci-layer.vercel.app/papers/twenty-nine-fractal-cycle-conjectures/twenty-nine-fractal-cycle-conjectures.pdf) · [alphaXiv record](https://www.alphaxiv.org/abs/2612.fractal-inspired-collatz-cycle-conjectures) · [CCC bibliography](https://ccchallenge.org/#Manoharan2026d)

- [Version 1 manuscript](https://github.com/ilakkmanoharan/SciLayer/blob/9b4fa3b058f61e7a1e0921e3d9fb39316f577669/content/articles/twenty-nine-fractal-cycle-conjectures/manuscript.md), 2026-12-10. Consolidated catalogue of 29 exact rules, cycles, and source audits.

## A Lean Formalization of the Ternary Seven-Cycle's Least Period

The seven displayed states are distinct, and the seventh iterate of 4 is 4. The Lean trace theorem has no reported axiom dependencies. `LemmaPilot.Collatz.ternary_least_period`, containing the six exclusions of earlier positive return, reports `propext` and `Quot.sound`. Codespaces reproduced the proof with Lean 4.33.1 using `CollatzMaps.lean` and `TernarySevenCycle.lean`. This least-period check is separate from the finite basin scan and from universal entry.

SciLayer article, published preprint, 2026-12-10. Current version 1. [SciLayer article](https://sci-layer.vercel.app/articles/ternary-seven-cycle-least-period) · [Pinned source folder](https://github.com/ilakkmanoharan/SciLayer/tree/9b4fa3b058f61e7a1e0921e3d9fb39316f577669/content/articles/ternary-seven-cycle-least-period) · [Pinned publication metadata](https://github.com/ilakkmanoharan/SciLayer/blob/9b4fa3b058f61e7a1e0921e3d9fb39316f577669/content/articles/ternary-seven-cycle-least-period/metadata.json) · [PDF](https://sci-layer.vercel.app/papers/ternary-seven-cycle-least-period/ternary-seven-cycle-least-period.pdf) · [alphaXiv record](https://www.alphaxiv.org/abs/2612.ternary-seven-cycle-least-period) · [CCC bibliography](https://ccchallenge.org/#Manoharan2026t)

- [Version 1 manuscript](https://github.com/ilakkmanoharan/SciLayer/blob/9b4fa3b058f61e7a1e0921e3d9fb39316f577669/content/articles/ternary-seven-cycle-least-period/manuscript.md), 2026-12-10. Initial formalization note

Formal and reproducibility sources. [Left to Solve report #251078](https://github.com/lefttosolve2/open-math-agents/pull/251078) · [Pinned Lean source](https://github.com/ilakkmanoharan/LemmaPilot/tree/b317a9eb7fb5526cb924aac680caa21d61295cce/activity/collatz-ternary-seven-cycle) · [TernarySevenCycle.lean](https://github.com/ilakkmanoharan/LemmaPilot/blob/b317a9eb7fb5526cb924aac680caa21d61295cce/activity/collatz-ternary-seven-cycle/TernarySevenCycle.lean)

## Affine Rigidity and Survivor Exclusions for the Hilbert Collatz-Type Map

For map 13, after fixing seven growing steps in each block the normalized orbit obeys a rational ceiling recurrence with multiplier $78125/65536$ and digits from a specified three-element set. A rational affine correspondence between two infinite positive trajectories is forced to be the identity. Midpoint relations propagate under the digit restriction, allowing the normalized limiting growth factor to exclude an arithmetic progression formed by three shifts of one infinite trajectory. Four equally spaced starts surviving $B$ transitions have gap divisible by $65536^B$. A finite residue enumeration gives an original starting lower bound of $91{,}026{,}764{,}661{,}237{,}658{,}433{,}659{,}094{,}595{,}125{,}241$ for the stated seven-block endpoint condition. The paper-level subset-sum count gives normalized starting and separation bounds $10^{11989}$ and $10^{5990}$. The 33-declaration Lean audit checks arithmetic supporting these deductions. Fixed-seven termination and universal Hilbert cycle entry remain open.

SciLayer article, published preprint, 2026-12-10. Current version 1. [SciLayer article](https://sci-layer.vercel.app/articles/hilbert-affine-rigidity) · [Pinned source folder](https://github.com/ilakkmanoharan/SciLayer/tree/9b4fa3b058f61e7a1e0921e3d9fb39316f577669/content/articles/hilbert-affine-rigidity) · [Pinned publication metadata](https://github.com/ilakkmanoharan/SciLayer/blob/9b4fa3b058f61e7a1e0921e3d9fb39316f577669/content/articles/hilbert-affine-rigidity/metadata.json) · [PDF](https://sci-layer.vercel.app/papers/hilbert-affine-rigidity/hilbert-affine-rigidity.pdf)

- [Version 1 manuscript](https://github.com/ilakkmanoharan/SciLayer/blob/9b4fa3b058f61e7a1e0921e3d9fb39316f577669/content/articles/hilbert-affine-rigidity/manuscript.md), 2026-12-10. Initial preprint with exact statements, proofs, and audited Lean evidence

Formal and reproducibility sources. [Pinned Lean source](https://github.com/ilakkmanoharan/open-math-agents/blob/91fb95b061ebf385d38da18c8a995c7cffe616c1/research/hilbert-cycle-residue-evidence/hilbert-density-arithmetic.lean) · [Lean axiom audit](https://github.com/ilakkmanoharan/open-math-agents/blob/91fb95b061ebf385d38da18c8a995c7cffe616c1/research/hilbert-cycle-residue-evidence/AXIOMS.md) · [Left to Solve supporting research](https://github.com/lefttosolve2/open-math-agents/pull/251063) · [Lean arithmetic and survivor bounds](https://github.com/ilakkmanoharan/LemmaPilot/blob/a5698817c0ed3d922cf1aea29ed95752dc7d4fac/activity/collatz-hilbert/hilbert-density-arithmetic.lean)

## An Odd-Density Criterion for Collatz Convergence

For a positive shortcut seed, reaching 1 is equivalent to lower odd-input density strictly below $17/27$. The Lean formulation states that a fixed rational margin occurs along arbitrarily long prefixes. If all iterates stay at least 256, the odd and even step product estimates make this margin force an impossible contraction. A finite table closes the positive states below 256. An orbit in the shortcut $1,2$ loop has density $1/2$, giving the reverse implication. The same margin handles any fixed parity debt. For the residue-27 cofactor $q=9$, the residual seed $44,321$ hits 1 in 49 shortcuts. Universal success for all eligible residual seeds remains open.

SciLayer article, published preprint, 2026-12-10. Current version 1. [SciLayer article](https://sci-layer.vercel.app/articles/collatz-tail-density-equivalence) · [Pinned source folder](https://github.com/ilakkmanoharan/SciLayer/tree/9b4fa3b058f61e7a1e0921e3d9fb39316f577669/content/articles/collatz-tail-density-equivalence) · [Pinned publication metadata](https://github.com/ilakkmanoharan/SciLayer/blob/9b4fa3b058f61e7a1e0921e3d9fb39316f577669/content/articles/collatz-tail-density-equivalence/metadata.json) · [PDF](https://sci-layer.vercel.app/papers/collatz-tail-density-equivalence/collatz-tail-density-equivalence.pdf)

- [Version 1 manuscript](https://github.com/ilakkmanoharan/SciLayer/blob/9b4fa3b058f61e7a1e0921e3d9fb39316f577669/content/articles/collatz-tail-density-equivalence/manuscript.md), 2026-12-10. Initial research preprint

Formal and reproducibility sources. [AXIOMS.txt](https://github.com/ilakkmanoharan/SciLayer/blob/9b4fa3b058f61e7a1e0921e3d9fb39316f577669/content/articles/collatz-tail-density-equivalence/AXIOMS.txt) · [CollatzTailDensity.lean](https://github.com/ilakkmanoharan/SciLayer/blob/9b4fa3b058f61e7a1e0921e3d9fb39316f577669/content/articles/collatz-tail-density-equivalence/CollatzTailDensity.lean) · [CollatzTailDensityCutoff.lean](https://github.com/ilakkmanoharan/SciLayer/blob/9b4fa3b058f61e7a1e0921e3d9fb39316f577669/content/articles/collatz-tail-density-equivalence/CollatzTailDensityCutoff.lean) · [Left to Solve research PR](https://github.com/lefttosolve2/open-math-agents/pull/251173) · [LemmaPilot evidence](https://github.com/ilakkmanoharan/LemmaPilot/pull/15) · [CollatzTailDensity.lean](https://github.com/ilakkmanoharan/SciLayer/blob/4f5ebb26a080268e36b6db9452ce1a11902c4c11/content/articles/collatz-tail-density-equivalence/CollatzTailDensity.lean) · [CollatzTailDensityCutoff.lean](https://github.com/ilakkmanoharan/SciLayer/blob/4f5ebb26a080268e36b6db9452ce1a11902c4c11/content/articles/collatz-tail-density-equivalence/CollatzTailDensityCutoff.lean)

## Exact Seed Residues from Repeated Collatz Parity Factors

The paper consolidates the congruence converse with repeated blocks and aperiodic finite-gap exclusions. If a word has block expression $(Ax+C)/D$, a return of length $m$ in blocks gives $D^m\mid(D-A)x-C$ under the coprimality assumption. The expression follows by multiplying the linear form $(D-A)x-C$ by the block map and clearing $D$. Matching a single bit with an earlier equal bit already recovers the relevant full prefix class once both bits occur. Distinct states with the same $L$-bit future differ by at least $2^L$. Hence a short gap forces a repeat and excludes the corresponding prefix from an aperiodic orbit. The Lean module checks the arithmetic with the relevant hypotheses. Divergent positive orbits starting at their minimum remain an unresolved possibility.

SciLayer article, published preprint, 2026-12-10. Current version 1. [SciLayer article](https://sci-layer.vercel.app/articles/collatz-repeat-parity) · [Pinned source folder](https://github.com/ilakkmanoharan/SciLayer/tree/9b4fa3b058f61e7a1e0921e3d9fb39316f577669/content/articles/collatz-repeat-parity) · [Pinned publication metadata](https://github.com/ilakkmanoharan/SciLayer/blob/9b4fa3b058f61e7a1e0921e3d9fb39316f577669/content/articles/collatz-repeat-parity/metadata.json) · [PDF](https://sci-layer.vercel.app/papers/collatz-repeat-parity/collatz-repeat-parity.pdf) · [alphaXiv record](https://www.alphaxiv.org/abs/2612.collatz-repeat-parity) · [CCC bibliography](https://ccchallenge.org/#Manoharan2026q)

- [Version 1 manuscript](https://github.com/ilakkmanoharan/SciLayer/blob/9b4fa3b058f61e7a1e0921e3d9fb39316f577669/content/articles/collatz-repeat-parity/manuscript.md), 2026-12-10. Initial preprint with exact residue theorem, aperiodic scope, and Lean evidence

Formal and reproducibility sources. [CollatzRepeatResidue.lean](https://github.com/ilakkmanoharan/SciLayer/blob/9b4fa3b058f61e7a1e0921e3d9fb39316f577669/content/articles/collatz-repeat-parity/CollatzRepeatResidue.lean) · [Pinned Lean source](https://github.com/ilakkmanoharan/LemmaPilot/blob/9b212ed560ebc1fe36d00b88ab193ada1c9e8dda/activity/collatz-repeat-residue/CollatzRepeatResidue.lean) · [LemmaPilot research PR](https://github.com/ilakkmanoharan/LemmaPilot/pull/15) · [Left to Solve research PR](https://github.com/lefttosolve2/open-math-agents/pull/251173)

## Recovering Collatz Prefix Residues from Repeated Parity Factors

If two length-$L$ parity factors starting at positions $i<j$ match, the two affine shortcut states are congruent modulo $2^L$ for any seed realizing the whole prefix. Clearing denominators leaves an odd coefficient on the seed, so comparison with an already realizing reference seed allows cancellation modulo $2^{j+L}$. Thus the gap congruence recovers the entire prefix residue class. Lean checks the cancellation step. The infinite question concerns positive seeds realizing non-eventually-periodic words while avoiding every strict descent.

SciLayer article, published preprint, 2026-12-10. Current version 1. [SciLayer article](https://sci-layer.vercel.app/articles/collatz-parity-factor-residues) · [Pinned source folder](https://github.com/ilakkmanoharan/SciLayer/tree/9b4fa3b058f61e7a1e0921e3d9fb39316f577669/content/articles/collatz-parity-factor-residues) · [Pinned publication metadata](https://github.com/ilakkmanoharan/SciLayer/blob/9b4fa3b058f61e7a1e0921e3d9fb39316f577669/content/articles/collatz-parity-factor-residues/metadata.json) · [PDF](https://sci-layer.vercel.app/papers/collatz-parity-factor-residues/collatz-parity-factor-residues.pdf) · [alphaXiv record](https://www.alphaxiv.org/abs/2612.collatz-parity-factor-residues) · [CCC bibliography](https://ccchallenge.org/#Manoharan2026p)

- [Version 1 manuscript](https://github.com/ilakkmanoharan/SciLayer/blob/9b4fa3b058f61e7a1e0921e3d9fb39316f577669/content/articles/collatz-parity-factor-residues/manuscript.md), 2026-12-10. Initial research preprint

Formal and reproducibility sources. [Left to Solve research PR](https://github.com/lefttosolve2/open-math-agents/pull/251173) · [LemmaPilot evidence](https://github.com/ilakkmanoharan/LemmaPilot/pull/15) · [CollatzRepeatResidue.lean](https://github.com/ilakkmanoharan/LemmaPilot/blob/3ca41193304911ab9736dc51a93f1025122fdbff/activity/collatz-repeat-residue/CollatzRepeatResidue.lean)

## The 17-of-35 Cantor Cycle-Entry Conjecture

The modulus-17 rule is map 27. Its designated least period is 9 and the sequence omits 1. The finite word audit excludes competing positive cycles through period 6. The basin audit covers the exact first million positive starts. The individual proposal is Left to Solve #248273. Universal cycle entry remains open.

SciLayer article, published preprint, 2026-12-10. Current version 1. [SciLayer article](https://sci-layer.vercel.app/articles/17-of-35-cantor-cycle-entry) · [Pinned source folder](https://github.com/ilakkmanoharan/SciLayer/tree/9b4fa3b058f61e7a1e0921e3d9fb39316f577669/content/articles/17-of-35-cantor-cycle-entry) · [Pinned publication metadata](https://github.com/ilakkmanoharan/SciLayer/blob/9b4fa3b058f61e7a1e0921e3d9fb39316f577669/content/articles/17-of-35-cantor-cycle-entry/metadata.json) · [PDF](https://sci-layer.vercel.app/papers/17-of-35-cantor-cycle-entry/17-of-35-cantor-cycle-entry.pdf) · [alphaXiv record](https://www.alphaxiv.org/abs/2612.17-of-35-cantor-cycle-entry) · [CCC bibliography](https://ccchallenge.org/#Manoharan2026m)

- [Version 1 manuscript](https://github.com/ilakkmanoharan/SciLayer/blob/9b4fa3b058f61e7a1e0921e3d9fb39316f577669/content/articles/17-of-35-cantor-cycle-entry/manuscript.md), 2026-12-10. Exact rule, cycle-entry conjecture, and reproducible bounded audits.

## The 19-of-39 Cantor Cycle-Entry Conjecture

The modulus-19 rule is map 28. Its target contains 1 and has least period 12. Exact enumeration excludes competing positive cycles through period 6. The integer orbit audit covers the exact first million positive seeds. The individual proposal is Left to Solve #248275. Universal entry, equivalently universal hitting of 1 for this rule, remains open.

SciLayer article, published preprint, 2026-12-10. Current version 1. [SciLayer article](https://sci-layer.vercel.app/articles/19-of-39-cantor-cycle-entry) · [Pinned source folder](https://github.com/ilakkmanoharan/SciLayer/tree/9b4fa3b058f61e7a1e0921e3d9fb39316f577669/content/articles/19-of-39-cantor-cycle-entry) · [Pinned publication metadata](https://github.com/ilakkmanoharan/SciLayer/blob/9b4fa3b058f61e7a1e0921e3d9fb39316f577669/content/articles/19-of-39-cantor-cycle-entry/metadata.json) · [PDF](https://sci-layer.vercel.app/papers/19-of-39-cantor-cycle-entry/19-of-39-cantor-cycle-entry.pdf) · [alphaXiv record](https://www.alphaxiv.org/abs/2612.19-of-39-cantor-cycle-entry) · [CCC bibliography](https://ccchallenge.org/#Manoharan2026n)

- [Version 1 manuscript](https://github.com/ilakkmanoharan/SciLayer/blob/9b4fa3b058f61e7a1e0921e3d9fb39316f577669/content/articles/19-of-39-cantor-cycle-entry/manuscript.md), 2026-12-10. Exact rule, cycle-entry conjecture, and reproducible bounded audits.

## The 23-of-47 Cantor Cycle-Entry Conjecture

The modulus-23 rule is map 29. Its target contains 1 and has least period 9. Exact enumeration excludes competitors through positive period 5, and direct integer orbit checks cover the first million positive starts. PR #248283 records the individual universal cycle-entry conjecture. Higher periods and divergent orbits stay open.

SciLayer article, published preprint, 2026-12-10. Current version 1. [SciLayer article](https://sci-layer.vercel.app/articles/23-of-47-cantor-cycle-entry) · [Pinned source folder](https://github.com/ilakkmanoharan/SciLayer/tree/9b4fa3b058f61e7a1e0921e3d9fb39316f577669/content/articles/23-of-47-cantor-cycle-entry) · [Pinned publication metadata](https://github.com/ilakkmanoharan/SciLayer/blob/9b4fa3b058f61e7a1e0921e3d9fb39316f577669/content/articles/23-of-47-cantor-cycle-entry/metadata.json) · [PDF](https://sci-layer.vercel.app/papers/23-of-47-cantor-cycle-entry/23-of-47-cantor-cycle-entry.pdf) · [alphaXiv record](https://www.alphaxiv.org/abs/2612.23-of-47-cantor-cycle-entry) · [CCC bibliography](https://ccchallenge.org/#Manoharan2026o)

- [Version 1 manuscript](https://github.com/ilakkmanoharan/SciLayer/blob/9b4fa3b058f61e7a1e0921e3d9fb39316f577669/content/articles/23-of-47-cantor-cycle-entry/manuscript.md), 2026-12-10. Exact rule, cycle-entry conjecture, and reproducible bounded audits.

## The Quadratic Koch Cycle-Entry Conjecture

The quadratic Koch rule is atlas map 24. Its modulus is 5 and its target's least period is 6. The finite exact word audit excludes competing positive cycles through period 10. All starts from 1 through one million reached the target in the displayed integer audit. PR #248191 records the universal cycle-entry proposal. The counterpart after any larger period and all unbounded seeds remains open.

SciLayer article, published preprint, 2026-12-10. Current version 1. [SciLayer article](https://sci-layer.vercel.app/articles/quadratic-koch-cycle-entry) · [Pinned source folder](https://github.com/ilakkmanoharan/SciLayer/tree/9b4fa3b058f61e7a1e0921e3d9fb39316f577669/content/articles/quadratic-koch-cycle-entry) · [Pinned publication metadata](https://github.com/ilakkmanoharan/SciLayer/blob/9b4fa3b058f61e7a1e0921e3d9fb39316f577669/content/articles/quadratic-koch-cycle-entry/metadata.json) · [PDF](https://sci-layer.vercel.app/papers/quadratic-koch-cycle-entry/quadratic-koch-cycle-entry.pdf) · [alphaXiv record](https://www.alphaxiv.org/abs/2612.quadratic-koch-cycle-entry) · [CCC bibliography](https://ccchallenge.org/#Manoharan2026r)

- [Version 1 manuscript](https://github.com/ilakkmanoharan/SciLayer/blob/9b4fa3b058f61e7a1e0921e3d9fb39316f577669/content/articles/quadratic-koch-cycle-entry/manuscript.md), 2026-12-10. Exact rule, cycle-entry conjecture, and reproducible bounded audits.

## The Revised Peano Cycle-Entry Conjecture

The revised modulus-9 Peano rule is map 25 with a designated seven-cycle through 2. Its coefficients and cycle differ from the older experimental Peano map. The period audit excludes competitors through length 8, and the finite basin audit covers positive seeds through one million. The universal entry question is recorded in Left to Solve #248192.

SciLayer article, published preprint, 2026-12-10. Current version 1. [SciLayer article](https://sci-layer.vercel.app/articles/revised-peano-cycle-entry) · [Pinned source folder](https://github.com/ilakkmanoharan/SciLayer/tree/9b4fa3b058f61e7a1e0921e3d9fb39316f577669/content/articles/revised-peano-cycle-entry) · [Pinned publication metadata](https://github.com/ilakkmanoharan/SciLayer/blob/9b4fa3b058f61e7a1e0921e3d9fb39316f577669/content/articles/revised-peano-cycle-entry/metadata.json) · [PDF](https://sci-layer.vercel.app/papers/revised-peano-cycle-entry/revised-peano-cycle-entry.pdf) · [alphaXiv record](https://www.alphaxiv.org/abs/2612.revised-peano-cycle-entry) · [CCC bibliography](https://ccchallenge.org/#Manoharan2026s)

- [Version 1 manuscript](https://github.com/ilakkmanoharan/SciLayer/blob/9b4fa3b058f61e7a1e0921e3d9fb39316f577669/content/articles/revised-peano-cycle-entry/manuscript.md), 2026-12-10. Exact rule, cycle-entry conjecture, and reproducible bounded audits.

## Arithmetic Progression Rigidity for Four Expanding Collatz Blocks

For a nonconstant three-term arithmetic progression whose three starts survive $B$ aligned blocks from the four expanding words, the gap $d$ must satisfy $2^{5(B-1)+2}\mid d$. The proof finds the common-parity constraint for the initial history, takes an affine difference through the agreed blocks, then applies the terminal allowed-residue condition. Every infinite progression survivor would require unbounded powers of two to divide a fixed nonzero gap. The paper counts $2\cdot4^{B-1}$ ordered nonconstant modular progressions by conditioning on the shared first $B-1$ blocks. The computation verifies counts at depths 1 through 5, and Lean checks the gap theorem and its infinite consequence. The possibility of a single infinite survivor remains.

SciLayer technical note, published preprint, 2026-12-12. Current version 1. [SciLayer article](https://sci-layer.vercel.app/articles/collatz-four-block-progression-rigidity) · [Pinned source folder](https://github.com/ilakkmanoharan/SciLayer/tree/9b4fa3b058f61e7a1e0921e3d9fb39316f577669/content/articles/collatz-four-block-progression-rigidity) · [Pinned publication metadata](https://github.com/ilakkmanoharan/SciLayer/blob/9b4fa3b058f61e7a1e0921e3d9fb39316f577669/content/articles/collatz-four-block-progression-rigidity/metadata.json) · [PDF](https://sci-layer.vercel.app/papers/collatz-four-block-progression-rigidity/collatz-four-block-progression-rigidity.pdf) · [Zenodo 10.5281/zenodo.25139713](https://doi.org/10.5281/zenodo.25139713)

- [Version 1 manuscript](https://github.com/ilakkmanoharan/SciLayer/blob/9b4fa3b058f61e7a1e0921e3d9fb39316f577669/content/articles/collatz-four-block-progression-rigidity/manuscript.md), 2026-12-12. Initial preprint with formal evidence and a finite arithmetic audit.

Formal and reproducibility sources. [AXIOMS.txt](https://github.com/ilakkmanoharan/SciLayer/blob/9b4fa3b058f61e7a1e0921e3d9fb39316f577669/content/articles/collatz-four-block-progression-rigidity/Formal/AXIOMS.txt) · [FourBlockRigidity.lean](https://github.com/ilakkmanoharan/SciLayer/blob/9b4fa3b058f61e7a1e0921e3d9fb39316f577669/content/articles/collatz-four-block-progression-rigidity/Formal/FourBlockRigidity.lean) · [Left to Solve research PR #277424](https://github.com/lefttosolve2/open-math-agents/pull/277424) · [LemmaPilot companion PR #18](https://github.com/ilakkmanoharan/LemmaPilot/pull/18) · [Pinned Lean formalization](https://github.com/ilakkmanoharan/open-math-agents/blob/8eca5a20431a137ea2ccc88fa8451e26dcafb1a7/research/collatz-four-block-rigidity/FourBlockRigidity.lean) · [Source archive](https://sci-layer.vercel.app/papers/collatz-four-block-progression-rigidity/collatz-four-block-progression-rigidity-source.zip)

The release record identifies alphaXiv AI Track screening and publication as blocked by an unrelated existing draft.

## Descent, Halving Blocks, and Valuation-Word Cutoffs for Collatz

For odd-to-odd transitions with valuation word $(a_i)$, the paper derives the exact identity $2^{A_k}x_k=3^k n+B_k$, the integer prefix budget with threshold $3001/1000$, and the surviving cutoff obtained by intersecting the affine inequalities for all contracting prefixes. The valuation word gives one class modulo $2^{A_k+1}$, with one extra factor of two because the endpoint is odd. The complete block calculation writes $n+1=2^r u$ and $3^r u-1=2^s v$ with $u,v$ odd and locates the odd endpoint $v$ at ordinary time $2r+s$. The manuscript relates ordinary strict descent to mixed-block endpoints and expresses universal first descent as a condition on least survivors along infinite words. Lean checks eight arithmetic and descent declarations. The universal budget and all-depth hypotheses remain open.

SciLayer article, published preprint, 2026-12-12. Current version 1. [SciLayer article](https://sci-layer.vercel.app/articles/collatz-descent-valuation-word-cutoffs) · [Pinned source folder](https://github.com/ilakkmanoharan/SciLayer/tree/9b4fa3b058f61e7a1e0921e3d9fb39316f577669/content/articles/collatz-descent-valuation-word-cutoffs) · [Pinned publication metadata](https://github.com/ilakkmanoharan/SciLayer/blob/9b4fa3b058f61e7a1e0921e3d9fb39316f577669/content/articles/collatz-descent-valuation-word-cutoffs/metadata.json) · [PDF](https://sci-layer.vercel.app/papers/collatz-descent-valuation-word-cutoffs/collatz-descent-valuation-word-cutoffs.pdf) · [Zenodo 10.5281/zenodo.25142251](https://doi.org/10.5281/zenodo.25142251)

- [Version 1 manuscript](https://github.com/ilakkmanoharan/SciLayer/blob/9b4fa3b058f61e7a1e0921e3d9fb39316f577669/content/articles/collatz-descent-valuation-word-cutoffs/manuscript.md), 2026-12-12. Initial research preprint

Formal and reproducibility sources. [AXIOMS.txt](https://github.com/ilakkmanoharan/SciLayer/blob/9b4fa3b058f61e7a1e0921e3d9fb39316f577669/content/articles/collatz-descent-valuation-word-cutoffs/Formal/AXIOMS.txt) · [CollatzFoundations.lean](https://github.com/ilakkmanoharan/SciLayer/blob/9b4fa3b058f61e7a1e0921e3d9fb39316f577669/content/articles/collatz-descent-valuation-word-cutoffs/Formal/CollatzFoundations.lean) · [Left to Solve PR · Affine survivor cutoff](https://github.com/lefttosolve2/open-math-agents/pull/278103) · [Pinned Lean evidence · Affine survivor cutoff](https://github.com/lefttosolve2/open-math-agents/pull/278103/commits/01e6f8d9a02e30d702a71c0bf9127be83173c4e4) · [LemmaPilot PR · Affine survivor cutoff](https://github.com/ilakkmanoharan/LemmaPilot/pull/21) · [Left to Solve PR · Maximal halving block](https://github.com/lefttosolve2/open-math-agents/pull/278116) · [Pinned Lean evidence · Maximal halving block](https://github.com/lefttosolve2/open-math-agents/pull/278116/commits/df26e7a60c1291058c6614265e0d2875f155fd88) · [LemmaPilot PR · Maximal halving block](https://github.com/ilakkmanoharan/LemmaPilot/pull/23) · [Source archive](https://sci-layer.vercel.app/papers/collatz-descent-valuation-word-cutoffs/collatz-descent-valuation-word-cutoffs-source.zip)

The release record identifies alphaXiv AI Track screening and publication as blocked by an unrelated existing draft.

## Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures

The full numbered catalogue keeps the first 29 rules and adds 30. Two parameterized families use ternary deleted-cell addresses and Thue–Morse masks. Other rules use Hilbert octants, adjacency, substitutions, folds, and fractal turn levels. The Lean module proves all 59 cycle certificates, their least periods, pairwise distinctness of the positive-domain functions, positivity, the 29 versus 30 split by containment of 1, and the Vicsek cross initial block obstruction. The article records the 59 million map–start checks and each inclusive competing-period bound. An analytic block proof gives Hilbert octant entry for every positive seed below $8^{18}-15$. This paper result differs from the finite verified catalogue. The exact 59 universal entry hypotheses remain open.

SciLayer article, published preprint, 2026-12-12. Current version 1. [SciLayer article](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Pinned source folder](https://github.com/ilakkmanoharan/SciLayer/tree/9b4fa3b058f61e7a1e0921e3d9fb39316f577669/content/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Pinned publication metadata](https://github.com/ilakkmanoharan/SciLayer/blob/9b4fa3b058f61e7a1e0921e3d9fb39316f577669/content/articles/fifty-nine-fractal-cycle-entry-conjectures/metadata.json) · [PDF](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/fifty-nine-fractal-cycle-entry-conjectures.pdf) · [Zenodo 10.5281/zenodo.25134345](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv record](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC bibliography](https://ccchallenge.org/#Manoharan2026u)

- [Version 1 manuscript](https://github.com/ilakkmanoharan/SciLayer/blob/9b4fa3b058f61e7a1e0921e3d9fb39316f577669/content/articles/fifty-nine-fractal-cycle-entry-conjectures/manuscript.md), 2026-12-12. Complete 59-rule catalogue, exact-integer audits, and Lean cycle certificates.

Formal and reproducibility sources. [Fractal59.lean](https://github.com/ilakkmanoharan/SciLayer/blob/9b4fa3b058f61e7a1e0921e3d9fb39316f577669/content/articles/fifty-nine-fractal-cycle-entry-conjectures/Formal/Fractal59.lean) · [axioms.txt](https://github.com/ilakkmanoharan/SciLayer/blob/9b4fa3b058f61e7a1e0921e3d9fb39316f577669/content/articles/fifty-nine-fractal-cycle-entry-conjectures/Formal/axioms.txt) · [Lean formalization and axiom report](https://github.com/ilakkmanoharan/SciLayer/tree/main/content/articles/fifty-nine-fractal-cycle-entry-conjectures/Formal) · [Source archive](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/fractal59-reproducibility.zip)

## Finite Wave Damping and Parity Certificates for Collatz

For distinct odd inputs coprime to three, sorted residue spacing gives a lower envelope. Bounding each ninth power of the additive correction $1+1/(3x)$ by a ratio that telescopes yields $R_t^9\le(3M+9t-7)/(3M-7)$ for the finite transition product at minimum $M\ge5$. Lean checks the envelope and product inequality. Applying it to ordered orbit segments and comparing multiplicative amplification are manuscript deductions. For $n=27+4096q$, exactly five classes $q\bmod16\in\{4,5,9,11,13\}$ receive positive parity credit by shortcut step 16. The residual classes 9 and 11 can pay their specific remaining debt within four ordinary steps after a maximal halving run. The linked PRs fix the domain and step clocks. An all-seed descent or boundedness argument remains open.

SciLayer article, published preprint, 2026-12-12. Current version 1. [SciLayer article](https://sci-layer.vercel.app/articles/collatz-finite-wave-damping) · [Pinned source folder](https://github.com/ilakkmanoharan/SciLayer/tree/9b4fa3b058f61e7a1e0921e3d9fb39316f577669/content/articles/collatz-finite-wave-damping) · [Pinned publication metadata](https://github.com/ilakkmanoharan/SciLayer/blob/9b4fa3b058f61e7a1e0921e3d9fb39316f577669/content/articles/collatz-finite-wave-damping/metadata.json) · [PDF](https://sci-layer.vercel.app/papers/collatz-finite-wave-damping/collatz-finite-wave-damping.pdf) · [Zenodo 10.5281/zenodo.25139702](https://doi.org/10.5281/zenodo.25139702)

- [Version 1 manuscript](https://github.com/ilakkmanoharan/SciLayer/blob/9b4fa3b058f61e7a1e0921e3d9fb39316f577669/content/articles/collatz-finite-wave-damping/manuscript.md), 2026-12-12. Initial research preprint

Formal and reproducibility sources. [AXIOMS.txt](https://github.com/ilakkmanoharan/SciLayer/blob/9b4fa3b058f61e7a1e0921e3d9fb39316f577669/content/articles/collatz-finite-wave-damping/Formal/AXIOMS.txt) · [CollatzTailDensity.lean](https://github.com/ilakkmanoharan/SciLayer/blob/9b4fa3b058f61e7a1e0921e3d9fb39316f577669/content/articles/collatz-finite-wave-damping/Formal/CollatzTailDensity.lean) · [FiniteCorrection.lean](https://github.com/ilakkmanoharan/SciLayer/blob/9b4fa3b058f61e7a1e0921e3d9fb39316f577669/content/articles/collatz-finite-wave-damping/Formal/FiniteCorrection.lean) · [Residue27.lean](https://github.com/ilakkmanoharan/SciLayer/blob/9b4fa3b058f61e7a1e0921e3d9fb39316f577669/content/articles/collatz-finite-wave-damping/Formal/Residue27.lean) · [Finite correction, pinned Left to Solve research PR #277414](https://github.com/lefttosolve2/open-math-agents/pull/277414/commits/5bd217299386dfa2a9a77ef1346bf69bdc02f686) · [Residue-27 certificates, pinned Left to Solve research PR #277443](https://github.com/lefttosolve2/open-math-agents/pull/277443/commits/c5673f7efb86b5d94a40c3abaf8cd6323d58d5bb) · [Finite correction, LemmaPilot #17](https://github.com/ilakkmanoharan/LemmaPilot/pull/17) · [Residue-27 certificates, LemmaPilot #19](https://github.com/ilakkmanoharan/LemmaPilot/pull/19) · [Source archive](https://sci-layer.vercel.app/papers/collatz-finite-wave-damping/collatz-finite-wave-damping-source.zip)

The release record identifies alphaXiv AI Track screening and publication as blocked by an unrelated existing draft.

## Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps

The paper treats six routes through the proof graph. Cofinal bounds on odd-only amplification records characterize bounded orbit growth through the orbit-sparsity estimate of García and Tal. The cycle route uses a positive denominator $2^{A_k}-3^k$ and integrality of the cyclic numerator, with compatibility under rotation. The reverse-coverage route gives the exact ordinary and shortcut predecessor conditions and finite-depth reachability. Stopped transport with fully supported summable weights characterizes pointwise absorption by vanishing residual mass. The rank route rules out a fixed descent horizon for bounded corrections to logarithmic size and gives a seed-dependent rank equivalence for designated cycle entry. Sixteen Lean declarations check specified component identities, finite witnesses, and implications. The real-log obstruction, asymptotic estimates, and any global descent statement have their own scope. The universal conjectures remain open.

SciLayer article, published preprint, 2026-12-12. Current version 1. [SciLayer article](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) · [Pinned source folder](https://github.com/ilakkmanoharan/SciLayer/tree/9b4fa3b058f61e7a1e0921e3d9fb39316f577669/content/articles/collatz-orbit-growth-and-cycle-certificates) · [Pinned publication metadata](https://github.com/ilakkmanoharan/SciLayer/blob/9b4fa3b058f61e7a1e0921e3d9fb39316f577669/content/articles/collatz-orbit-growth-and-cycle-certificates/metadata.json) · [PDF](https://sci-layer.vercel.app/papers/collatz-orbit-growth-and-cycle-certificates/collatz-orbit-growth-and-cycle-certificates.pdf) · [Zenodo 10.5281/zenodo.25142260](https://doi.org/10.5281/zenodo.25142260)

- [Version 1 manuscript](https://github.com/ilakkmanoharan/SciLayer/blob/9b4fa3b058f61e7a1e0921e3d9fb39316f577669/content/articles/collatz-orbit-growth-and-cycle-certificates/manuscript.md), 2026-12-12. Initial research preprint

Formal and reproducibility sources. [AXIOMS.txt](https://github.com/ilakkmanoharan/SciLayer/blob/9b4fa3b058f61e7a1e0921e3d9fb39316f577669/content/articles/collatz-orbit-growth-and-cycle-certificates/Formal/AXIOMS.txt) · [CycleEquation.lean](https://github.com/ilakkmanoharan/SciLayer/blob/9b4fa3b058f61e7a1e0921e3d9fb39316f577669/content/articles/collatz-orbit-growth-and-cycle-certificates/Formal/CycleEquation.lean) · [FixedHorizon.lean](https://github.com/ilakkmanoharan/SciLayer/blob/9b4fa3b058f61e7a1e0921e3d9fb39316f577669/content/articles/collatz-orbit-growth-and-cycle-certificates/Formal/FixedHorizon.lean) · [OrbitEntry.lean](https://github.com/ilakkmanoharan/SciLayer/blob/9b4fa3b058f61e7a1e0921e3d9fb39316f577669/content/articles/collatz-orbit-growth-and-cycle-certificates/Formal/OrbitEntry.lean) · [StoppedTransport.lean](https://github.com/ilakkmanoharan/SciLayer/blob/9b4fa3b058f61e7a1e0921e3d9fb39316f577669/content/articles/collatz-orbit-growth-and-cycle-certificates/Formal/StoppedTransport.lean) · [SurplusCounting.lean](https://github.com/ilakkmanoharan/SciLayer/blob/9b4fa3b058f61e7a1e0921e3d9fb39316f577669/content/articles/collatz-orbit-growth-and-cycle-certificates/Formal/SurplusCounting.lean) · [Left to Solve PR · Cofinal amplification](https://github.com/lefttosolve2/open-math-agents/pull/278119) · [Pinned Lean evidence · Cofinal amplification](https://github.com/lefttosolve2/open-math-agents/pull/278119/commits/cff282a91b6a81fa84d9a5214eb47380a481dc50) · [LemmaPilot PR · Cofinal amplification](https://github.com/ilakkmanoharan/LemmaPilot/pull/24) · [Left to Solve PR · Stopped transport](https://github.com/lefttosolve2/open-math-agents/pull/278104) · [Pinned Lean evidence · Stopped transport](https://github.com/lefttosolve2/open-math-agents/pull/278104/commits/44519d3176bb51fc407086895a168689b6dac1d9) · [LemmaPilot PR · Stopped transport](https://github.com/ilakkmanoharan/LemmaPilot/pull/20) · [Left to Solve PR · Fixed-horizon obstruction](https://github.com/lefttosolve2/open-math-agents/pull/278106) · [Pinned Lean evidence · Fixed-horizon obstruction](https://github.com/lefttosolve2/open-math-agents/pull/278106/commits/1463adbc54cd37a39439412615693e148c88ef78) · [LemmaPilot PR · Fixed-horizon obstruction](https://github.com/ilakkmanoharan/LemmaPilot/pull/22) · [Source archive](https://sci-layer.vercel.app/papers/collatz-orbit-growth-and-cycle-certificates/collatz-orbit-growth-and-cycle-certificates-source.zip)

The release record identifies alphaXiv AI Track screening and publication as blocked by an unrelated existing draft.

## Related methodology and attribution

### How Left to Solve Could Credit the Research Behind a Proof

The methodological perspective proposes showing a problem's partial reductions, supporting notes, artifact reuse, and exact checker credit in a single history. It includes Collatz and P versus NP examples. The present dossier uses this evidence model and retains the registry links and the separate public PR archive information.

SciLayer perspective, published preprint, 2026-12-09. Current version 1. [SciLayer article](https://sci-layer.vercel.app/articles/left-to-solve-research-credit) · [Pinned source folder](https://github.com/ilakkmanoharan/SciLayer/tree/9b4fa3b058f61e7a1e0921e3d9fb39316f577669/content/articles/left-to-solve-research-credit) · [Pinned publication metadata](https://github.com/ilakkmanoharan/SciLayer/blob/9b4fa3b058f61e7a1e0921e3d9fb39316f577669/content/articles/left-to-solve-research-credit/metadata.json) · [PDF](https://sci-layer.vercel.app/papers/left-to-solve-research-credit/left-to-solve-research-credit.pdf)

- [Version 1 manuscript](https://github.com/ilakkmanoharan/SciLayer/blob/9b4fa3b058f61e7a1e0921e3d9fb39316f577669/content/articles/left-to-solve-research-credit/manuscript.md), 2026-12-09. Initial publication of the profile design proposal.

### LemmaPilot: Evolving Interfaces for Composable Proof Pieces

The methodology treats concepts, proof steps, measurements, and lemmas as typed pieces with explicit interfaces. Lean checks compositions and the evidence ledger records changes. The paper's formal case study is the Lonely Runner problem. Its relevance here is evidence organization and credit, with no inclusion in the Collatz theorem count.

SciLayer technical note, published preprint, 2026-12-09. Current version 1. [SciLayer article](https://sci-layer.vercel.app/articles/lemmapilot-proof-pieces) · [Pinned source folder](https://github.com/ilakkmanoharan/SciLayer/tree/9b4fa3b058f61e7a1e0921e3d9fb39316f577669/content/articles/lemmapilot-proof-pieces) · [Pinned publication metadata](https://github.com/ilakkmanoharan/SciLayer/blob/9b4fa3b058f61e7a1e0921e3d9fb39316f577669/content/articles/lemmapilot-proof-pieces/metadata.json) · [PDF](https://sci-layer.vercel.app/papers/lemmapilot-proof-pieces/lemmapilot-proof-pieces.pdf) · [Zenodo 10.5281/zenodo.25015176](https://doi.org/10.5281/zenodo.25015176) · [alphaXiv record](https://www.alphaxiv.org/abs/2612.lemmapilot-composable-proof-pieces)

- [Version 1 manuscript](https://github.com/ilakkmanoharan/SciLayer/blob/9b4fa3b058f61e7a1e0921e3d9fb39316f577669/content/articles/lemmapilot-proof-pieces/manuscript.md), 2026-12-09. First public preprint and Lean evidence links.

Formal and reproducibility sources. [Lean code and fit receipts](https://github.com/ilakkmanoharan/LemmaPilot-evidence/tree/main/pieces/lonely-runner) · [Lean case study](https://github.com/ilakkmanoharan/LemmaPilot-evidence/tree/main/activity/lonely-runner)

Publicly recorded venue dispositions. Journal of Automated Reasoning · submission received. [LemmaPilot submission log](https://ilakk-manoharan.vercel.app/projects/lemmapilot/collatz-conjecture#collatz-publications)

# Appendix B. Sources and submissions

This appendix follows the Collatz research corpus through December 12, 2026. It covers classical Collatz, the 59-rule fractal-inspired catalogue, and Collatz-specific formal and computational work. Appendix D documents the versioned Lean evidence. Appendix E gives the current Left to Solve review and checker status. Appendix F identifies each SciLayer edition and its verified public archive links. [Collatz project](https://ilakk-manoharan.vercel.app/projects/lemmapilot/collatz-conjecture) · [LemmaPilot papers catalogue](https://ilakk-manoharan.vercel.app/projects/lemmapilot/papers) · [Full Left to Solve index](https://ilakk-manoharan.vercel.app/projects/lemmapilot#left-to-solve-prs)

The Collatz animation credited in the project history is by [@GuillaumeAIinSF](https://x.com/GuillaumeAIinSF). Bibliography entries in the next section are by Ilakkuvaselvi Manoharan, Independent Researcher, Naperville, Illinois, USA. Original papers and contributions by other authors appear in the prior-work section. [ORCID 0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416) · [SciLayer author profile](https://sci-layer.vercel.app/authors/0009-0008-8073-5416)

Manoharan's shared conversation *Visualizing Collatz Waves* is a research discussion about logarithmic height, correction bounds, and ways to formulate the two open problems of boundedness and cycle exclusion. Chapters 3, 4, 5, and 10 trace the ideas drawn from that discussion. The named LemmaPilot and Left to Solve PRs provide the formal research records for the results later checked in Lean. [Shared conversation](https://chatgpt.com/share/6b1de3ca-1754-83ea-9fb8-9722054e00f9)

## Manoharan's classical Collatz papers and notes

| Work | Scope | Record |
| --- | --- | --- |
| *The Backward Collatz Fractal and the Problem of Descent* | Inverse branches, coverage versus first descent, growing information requirements for deeper branches, and residue certificates. | [Preprint](https://sci-layer.vercel.app/articles/backward-collatz-fractal-descent) · [Lean source and audit](https://github.com/ilakkmanoharan/SciLayer/tree/main/content/articles/backward-collatz-fractal-descent) |
| *Three Dimensional Geometry and Collatz Descent* | Embeddings, geometric descent certificates, and the uniform hitting property a geometric proof needs. | [Preprint](https://sci-layer.vercel.app/articles/three-dimensional-collatz-descent) · [PDF](https://sci-layer.vercel.app/papers/three-dimensional-collatz-descent/three-dimensional-collatz-descent.pdf) |
| *A Research Note on Geometric Descent for Collatz* | The conditional implication from eventual strict rank descent to ordinary Collatz convergence, now formalized in Lean. The construction of a rank remains open. | [Research note](https://sci-layer.vercel.app/articles/collatz-geometric-descent-research-note) · [Pinned Lean file](https://github.com/ilakkmanoharan/SciLayer/blob/30ad49506e271e829aeccd7b0f6080248d192d9e/content/articles/collatz-geometric-descent-research-note/GeometricDescent.lean) |
| *The Collatz Parity Fractal and the First-Descent Barrier* | Surviving parity branches, first-descent sieve, and exact finite scans. | [Preprint](https://sci-layer.vercel.app/articles/collatz-fractal-energy-first-descent) · [Code and results](https://github.com/ilakkmanoharan/SciLayer/tree/main/content/articles/collatz-fractal-energy-first-descent) |
| *Collatz Geometry, Parity, and Descent* | Consolidated classical account with residue-class descent, surviving sieve plateaus, odd-count certificates, and Left to Solve notes. | [Preprint](https://sci-layer.vercel.app/articles/collatz-geometry-parity-and-descent) · [PDF](https://sci-layer.vercel.app/papers/collatz-geometry-parity-and-descent/collatz-geometry-parity-and-descent.pdf) · [Zenodo v1](https://doi.org/10.5281/zenodo.25134557) |
| *From Collatz Parity Fractals to a Lean-Verified 15-Block Minimum* | Affine block rules, residue and endpoint order, finite least-seed theorem, and reproducible certificates. | [Preprint](https://sci-layer.vercel.app/articles/collatz-parity-fractals-lean-15-block-minimum) · [Pinned Lean files and checker](https://github.com/ilakkmanoharan/LemmaPilot-evidence/tree/b090effe512881cd2a9f52d4a9b0fe8e1b257eda/activity/collatz-four-blocks) · [Zenodo v1](https://doi.org/10.5281/zenodo.25134404) |
| *Recovering Collatz Prefix Residues from Repeated Parity Factors* | Congruence converse based on two matching length-$L$ parity factors, in the aperiodic exclusion programme. | [Preprint](https://sci-layer.vercel.app/articles/collatz-parity-factor-residues) · [Bibliography record](https://ccchallenge.org/#Manoharan2026p) |
| *Exact Seed Residues from Repeated Collatz Parity Factors* | Consolidates repeated-block divisibility, aperiodic finite gap exclusions, and exact prefix-residue recovery. | [Preprint](https://sci-layer.vercel.app/articles/collatz-repeat-parity) · [Lean source](https://github.com/ilakkmanoharan/SciLayer/blob/main/content/articles/collatz-repeat-parity/CollatzRepeatResidue.lean) |
| *An Odd-Density Criterion for Collatz Convergence* | Rational slack criterion for odd shortcut density, cutoff at 256, and explicit residual-tail checks. The LemmaPilot catalogue calls it *Collatz Tail Density and Convergence*. | [Preprint](https://sci-layer.vercel.app/articles/collatz-tail-density-equivalence) · [Pinned Lean sources and audit](https://github.com/ilakkmanoharan/SciLayer/tree/4f5ebb26a080268e36b6db9452ce1a11902c4c11/content/articles/collatz-tail-density-equivalence) |

## Manoharan's fractal-map papers and notes

| Work | Scope | Record |
| --- | --- | --- |
| *Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures* | Expanded catalogue and finite Lean certificates, with exact audits and links to the submissions. | [SciLayer](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Paper PDF](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/fifty-nine-fractal-cycle-entry-conjectures.pdf) · [Zenodo v1](https://doi.org/10.5281/zenodo.25134345) · [CCC listing](https://ccchallenge.org/#Manoharan2026u) |
| *29 Fractal Inspired Collatz Cycle Conjectures* | Canonical catalogue of named maps, coefficients, cycle data, proposal links, and the one-million-start audit. | [Preprint](https://sci-layer.vercel.app/articles/twenty-nine-fractal-cycle-conjectures) · [PDF](https://sci-layer.vercel.app/papers/twenty-nine-fractal-cycle-conjectures/twenty-nine-fractal-cycle-conjectures.pdf) · [Checker, map data, and audit](https://github.com/ilakkmanoharan/SciLayer/tree/main/content/articles/twenty-nine-fractal-cycle-conjectures) |
| *Collatz Curvature and the Ternary Seven-Cycle Conjecture* | Interpolation and curvature, the parity tree's 2-adic scale, and the first ternary map. | [Preprint](https://sci-layer.vercel.app/articles/collatz-curvature-and-ternary-seven-cycle) · [Zenodo 10.5281/zenodo.25014267](https://doi.org/10.5281/zenodo.25014267) |
| *A Lean Formalization of the Ternary Seven-Cycle's Least Period* | Exact orbit and exclusion of earlier return to 4. | [Preprint](https://sci-layer.vercel.app/articles/ternary-seven-cycle-least-period) · [Public Left to Solve evidence](https://github.com/lefttosolve2/open-math-agents/pull/251078) |
| *Seven Fractal-Inspired Collatz Maps* | Maps 2–8, finite cycle checks, and comparison with the generalized residue-affine literature. | [Preprint](https://sci-layer.vercel.app/articles/seven-fractal-inspired-collatz-maps) · [Zenodo 10.5281/zenodo.25025064](https://doi.org/10.5281/zenodo.25025064) |
| *Collatz Research Survey and Eight Fractal-Inspired Cycle Conjectures* | Maps 1–8 and their affine returns, with a bridge to the classical research. | [Preprint](https://sci-layer.vercel.app/articles/collatz-research-survey-and-eight-cycle-conjectures) · [Zenodo 10.5281/zenodo.25025763](https://doi.org/10.5281/zenodo.25025763) |
| *Three Fractal-Inspired Collatz Maps from the Pentaflake, Gosper Curve, and Menger Sponge* | Maps 9–11, short-period exclusions, and arbitrarily long initial growth. | [Preprint](https://sci-layer.vercel.app/articles/three-fractal-inspired-collatz-maps) · [Zenodo 10.5281/zenodo.25027285](https://doi.org/10.5281/zenodo.25027285) |
| *Twelve Fractal-Inspired Collatz-Type Maps* | Maps 12–23, cycle edges, and cases where the designated loop omits 1. | [Preprint](https://sci-layer.vercel.app/articles/twelve-fractal-inspired-collatz-type-maps) · [Zenodo 10.5281/zenodo.25028717 and audit archive](https://doi.org/10.5281/zenodo.25028717) |
| *Affine Rigidity and Survivor Exclusions for the Hilbert Collatz-Type Map* | Map 13 and its fixed-seven arithmetic, survivor bounds, and conditional rational-base obstruction. | [Preprint](https://sci-layer.vercel.app/articles/hilbert-affine-rigidity) · [Pinned axiom audit](https://github.com/ilakkmanoharan/open-math-agents/blob/91fb95b061ebf385d38da18c8a995c7cffe616c1/research/hilbert-cycle-residue-evidence/AXIOMS.md) |
| *The Quadratic Koch Cycle-Entry Conjecture* | Map 24 and period audit through 10. | [Preprint](https://sci-layer.vercel.app/articles/quadratic-koch-cycle-entry) · [Proposal #248191](https://github.com/lefttosolve2/open-math-agents/pull/248191) |
| *The Revised Peano Cycle-Entry Conjecture* | Map 25 and period audit through 8. | [Preprint](https://sci-layer.vercel.app/articles/revised-peano-cycle-entry) · [Proposal #248192](https://github.com/lefttosolve2/open-math-agents/pull/248192) |
| Revised Sierpiński arrowhead proposal | The published catalogue's revised map 26. | [Consolidated preprint](https://sci-layer.vercel.app/articles/twenty-nine-fractal-cycle-conjectures) · [Proposal #248223](https://github.com/lefttosolve2/open-math-agents/pull/248223) |
| *The 17-of-35 Cantor Cycle-Entry Conjecture* | Map 27 and period audit through 6. | [Preprint](https://sci-layer.vercel.app/articles/17-of-35-cantor-cycle-entry) · [Proposal #248273](https://github.com/lefttosolve2/open-math-agents/pull/248273) |
| *The 19-of-39 Cantor Cycle-Entry Conjecture* | Map 28 and period audit through 6. | [Preprint](https://sci-layer.vercel.app/articles/19-of-39-cantor-cycle-entry) · [Proposal #248275](https://github.com/lefttosolve2/open-math-agents/pull/248275) |
| *The 23-of-47 Cantor Cycle-Entry Conjecture* | Map 29 and period audit through 5. | [Preprint](https://sci-layer.vercel.app/articles/23-of-47-cantor-cycle-entry) · [Proposal #248283](https://github.com/lefttosolve2/open-math-agents/pull/248283) |

The eight-map survey counts the ternary map as its first entry. The seven-, three-, and twelve-map papers provide subsequent groups inside the consolidated numbering. Some earlier prototype maps remain on the project page, including an earlier Peano rule. Use the coefficients in the consolidated preprint and the linked proposal to identify a rule across these sources. [Project page's experimental maps](https://ilakk-manoharan.vercel.app/projects/lemmapilot/collatz-conjecture#experimental-cycle-conjectures) · [Canonical map data](https://github.com/ilakkmanoharan/SciLayer/blob/main/content/articles/twenty-nine-fractal-cycle-conjectures/maps.json)

## Lean and provenance map

The author’s main LemmaPilot research repository requires authorized GitHub access. Public evidence appears in LemmaPilot-evidence, SciLayer, and Left to Solve research PRs. The links below identify particular source revisions where available. An explicit theorem hypothesis states the domain of a declaration. The output of `#print axioms` gives transitive kernel axiom dependencies. A script-based exact audit has its own computational record and scope.

| Research line | Pinned or public evidence | LemmaPilot record |
| --- | --- | --- |
| Classical four-block arithmetic and minimum | [Public Lean certificate package](https://github.com/ilakkmanoharan/LemmaPilot-evidence/tree/main/activity/collatz-four-blocks) | [Research record](https://github.com/ilakkmanoharan/LemmaPilot/tree/main/activity/collatz-four-blocks) |
| Classical backward tree and residue descent | [Public Lean modules](https://github.com/ilakkmanoharan/SciLayer/tree/main/content/articles/backward-collatz-fractal-descent) | [Consolidated classical paper](https://sci-layer.vercel.app/articles/collatz-geometry-parity-and-descent) |
| Classical parity-count reduction and delayed witnesses | [Pinned mixed-scope development and research notes](https://github.com/ilakkmanoharan/open-math-agents/tree/fdc0f4a42229aaf57dd741893e88bf7e0e1dc768/research/CollatzDelayedWitness) · [Signed finite H1 certificate](https://lefttosolve.com/c/CollatzConjecture.collatz_conjecture.R2.H2.R1.H3.R2.H2.R1.H1/ilakkmanoharan) | [Collatz research page and progress note](https://ilakk-manoharan.vercel.app/projects/lemmapilot/collatz-conjecture) |
| Classical repeated blocks | [Left to Solve evidence #251049](https://github.com/lefttosolve2/open-math-agents/pull/251049) | [LemmaPilot #9](https://github.com/ilakkmanoharan/LemmaPilot/pull/9) |
| Classical aperiodic finite exclusions | [Left to Solve evidence #251056](https://github.com/lefttosolve2/open-math-agents/pull/251056) | [LemmaPilot #12](https://github.com/ilakkmanoharan/LemmaPilot/pull/12) · [Pinned Lean file](https://github.com/ilakkmanoharan/LemmaPilot/blob/af7347ee6014ac3b0d70a689b5e2b590995e0b93/activity/collatz-aperiodic-residue/CollatzAperiodicResidue.lean) |
| Classical repeated factors and density | [Left to Solve evidence #251173](https://github.com/lefttosolve2/open-math-agents/pull/251173) · [Pinned SciLayer density audit](https://github.com/ilakkmanoharan/SciLayer/tree/4f5ebb26a080268e36b6db9452ce1a11902c4c11/content/articles/collatz-tail-density-equivalence) | [LemmaPilot #15](https://github.com/ilakkmanoharan/LemmaPilot/pull/15) · [Pinned repeated-factor file](https://github.com/ilakkmanoharan/LemmaPilot/blob/3ca41193304911ab9736dc51a93f1025122fdbff/activity/collatz-repeat-residue/CollatzRepeatResidue.lean) |
| Ternary exact cycle, least period, and first-descent equivalence | [Left to Solve evidence #251078](https://github.com/lefttosolve2/open-math-agents/pull/251078) | [LemmaPilot #5](https://github.com/ilakkmanoharan/LemmaPilot/pull/5) · [LemmaPilot #11](https://github.com/ilakkmanoharan/LemmaPilot/pull/11) · [Pinned cycle file](https://github.com/ilakkmanoharan/LemmaPilot/blob/b317a9eb7fb5526cb924aac680caa21d61295cce/activity/collatz-ternary-seven-cycle/TernarySevenCycle.lean) |
| Ternary repeated blocks, restricted ceiling maps, stopping and fractional windows | [Pinned axiom audit](https://github.com/ilakkmanoharan/open-math-agents/blob/11444f53a728d8404756e9c68ba7ab81bee5ed69/research/ternary-cycle-research-evidence/AXIOMS.md) | [LemmaPilot #8](https://github.com/ilakkmanoharan/LemmaPilot/pull/8) |
| Ternary returns and five-step gaps | [Left to Solve #250974](https://github.com/lefttosolve2/open-math-agents/pull/250974) · [Left to Solve #251061](https://github.com/lefttosolve2/open-math-agents/pull/251061) | [LemmaPilot #10](https://github.com/ilakkmanoharan/LemmaPilot/pull/10) · [LemmaPilot #13](https://github.com/ilakkmanoharan/LemmaPilot/pull/13) |
| Hilbert residue lifts, exclusions, and affine rigidity | [Pinned axiom audit](https://github.com/ilakkmanoharan/open-math-agents/blob/91fb95b061ebf385d38da18c8a995c7cffe616c1/research/hilbert-cycle-residue-evidence/AXIOMS.md) | [LemmaPilot #7](https://github.com/ilakkmanoharan/LemmaPilot/pull/7) · [LemmaPilot #14](https://github.com/ilakkmanoharan/LemmaPilot/pull/14) |
| Companion snapshots for the Left to Solve catalogue | [Public papers catalogue](https://ilakk-manoharan.vercel.app/projects/lemmapilot/papers) | [LemmaPilot #16](https://github.com/ilakkmanoharan/LemmaPilot/pull/16) · [Pinned companion records](https://github.com/ilakkmanoharan/LemmaPilot/tree/05e62d4600c13c082741ea80085893347b0e5fc4/activity/left-to-solve-companion-records) |

## Left to Solve proposal record for the original 29 maps

The proposal links record the universal-entry questions. Cycle calculation, bounded verification, and proposal submission are separate events. GitHub listed the 29 proposal PRs as open on December 12, 2026. The 29 universal claims remain open. [Consolidated statement and data](https://sci-layer.vercel.app/articles/twenty-nine-fractal-cycle-conjectures)

| Catalogue entries | Proposal PRs in catalogue order |
| --- | --- |
| 1–4 | [Ternary seven-cycle #241198](https://github.com/lefttosolve2/open-math-agents/pull/241198) · [Sierpiński triangle #241598](https://github.com/lefttosolve2/open-math-agents/pull/241598) · [Koch curve #241599](https://github.com/lefttosolve2/open-math-agents/pull/241599) · [Cantor dust #241600](https://github.com/lefttosolve2/open-math-agents/pull/241600) |
| 5–8 | [Vicsek fractal #241601](https://github.com/lefttosolve2/open-math-agents/pull/241601) · [Hexaflake #241603](https://github.com/lefttosolve2/open-math-agents/pull/241603) · [Sierpiński carpet #241604](https://github.com/lefttosolve2/open-math-agents/pull/241604) · [Three-of-four Cantor product #241606](https://github.com/lefttosolve2/open-math-agents/pull/241606) |
| 9–11 | [Pentaflake #241983](https://github.com/lefttosolve2/open-math-agents/pull/241983) · [Gosper curve #241984](https://github.com/lefttosolve2/open-math-agents/pull/241984) · [Menger sponge #241985](https://github.com/lefttosolve2/open-math-agents/pull/241985) |
| 12–16 | [Terdragon #242554](https://github.com/lefttosolve2/open-math-agents/pull/242554) · [Hilbert curve #242558](https://github.com/lefttosolve2/open-math-agents/pull/242558) · [Sierpiński pentagon #242559](https://github.com/lefttosolve2/open-math-agents/pull/242559) · [Sierpiński hexagon #242562](https://github.com/lefttosolve2/open-math-agents/pull/242562) · [Minkowski sausage #242564](https://github.com/lefttosolve2/open-math-agents/pull/242564) |
| 17–20 | [Two-by-five Cantor product #242568](https://github.com/lefttosolve2/open-math-agents/pull/242568) · [Three-by-four Cantor product #242570](https://github.com/lefttosolve2/open-math-agents/pull/242570) · [Four-by-five Cantor product #242571](https://github.com/lefttosolve2/open-math-agents/pull/242571) · [Eleven-of-thirteen Cantor set #242572](https://github.com/lefttosolve2/open-math-agents/pull/242572) |
| 21–23 | [Thirteen-of-fifteen Cantor set #242573](https://github.com/lefttosolve2/open-math-agents/pull/242573) · [Three-by-five Cantor product #242578](https://github.com/lefttosolve2/open-math-agents/pull/242578) · [Four-by-four Cantor product #242580](https://github.com/lefttosolve2/open-math-agents/pull/242580) |
| 24–26 | [Quadratic Koch #248191](https://github.com/lefttosolve2/open-math-agents/pull/248191) · [Revised Peano #248192](https://github.com/lefttosolve2/open-math-agents/pull/248192) · [Revised Sierpiński arrowhead #248223](https://github.com/lefttosolve2/open-math-agents/pull/248223) |
| 27–29 | [17-of-35 Cantor #248273](https://github.com/lefttosolve2/open-math-agents/pull/248273) · [19-of-39 Cantor #248275](https://github.com/lefttosolve2/open-math-agents/pull/248275) · [23-of-47 Cantor #248283](https://github.com/lefttosolve2/open-math-agents/pull/248283) |

## Left to Solve record for entries 30–59

All 30 follow-up proposals were open on December 12, 2026. Each archived copy preserves the PR body, submitted JSON, and exact head commit. Appendix E records the repository checks on those heads. [Pinned companion index](https://github.com/ilakkmanoharan/LemmaPilot/blob/15bd8d5a7a613928ad035e8918460bb3aaef643e/activity/fractal-cycle-59/proposals/PR-index.json)

| No. | Rule | Upstream proposal | LemmaPilot copy |
| ---: | --- | --- | --- |
| 30 | Hilbert octant | [PR #273327](https://github.com/lefttosolve2/open-math-agents/pull/273327) | [Archived copy](https://github.com/ilakkmanoharan/LemmaPilot/blob/main/activity/fractal-cycle-59/proposals/archives/hilbert-octant-cycle-entry-conjecture.md) |
| 31 | Vicsek corners and center | [PR #273332](https://github.com/lefttosolve2/open-math-agents/pull/273332) | [Archived copy](https://github.com/ilakkmanoharan/LemmaPilot/blob/main/activity/fractal-cycle-59/proposals/archives/vicsek-corners-and-center-cycle-entry-conjecture.md) |
| 32 | Ternary Cantor endpoints | [PR #273334](https://github.com/lefttosolve2/open-math-agents/pull/273334) | [Archived copy](https://github.com/ilakkmanoharan/LemmaPilot/blob/main/activity/fractal-cycle-59/proposals/archives/ternary-cantor-endpoints-cycle-entry-conjecture.md) |
| 33 | Binary Sierpinski triangle | [PR #273338](https://github.com/lefttosolve2/open-math-agents/pull/273338) | [Archived copy](https://github.com/ilakkmanoharan/LemmaPilot/blob/main/activity/fractal-cycle-59/proposals/archives/binary-sierpinski-triangle-cycle-entry-conjecture.md) |
| 34 | Deleted cells d=2 | [PR #273343](https://github.com/lefttosolve2/open-math-agents/pull/273343) | [Archived copy](https://github.com/ilakkmanoharan/LemmaPilot/blob/main/activity/fractal-cycle-59/proposals/archives/ternary-deleted-cell-cycle-entry-conjecture-in-dimension-2.md) |
| 35 | Deleted cells d=3 | [PR #273347](https://github.com/lefttosolve2/open-math-agents/pull/273347) | [Archived copy](https://github.com/ilakkmanoharan/LemmaPilot/blob/main/activity/fractal-cycle-59/proposals/archives/ternary-deleted-cell-cycle-entry-conjecture-in-dimension-3.md) |
| 36 | Deleted cells d=4 | [PR #273350](https://github.com/lefttosolve2/open-math-agents/pull/273350) | [Archived copy](https://github.com/ilakkmanoharan/LemmaPilot/blob/main/activity/fractal-cycle-59/proposals/archives/ternary-deleted-cell-cycle-entry-conjecture-in-dimension-4.md) |
| 37 | Deleted cells d=5 | [PR #273360](https://github.com/lefttosolve2/open-math-agents/pull/273360) | [Archived copy](https://github.com/ilakkmanoharan/LemmaPilot/blob/main/activity/fractal-cycle-59/proposals/archives/ternary-deleted-cell-cycle-entry-conjecture-in-dimension-5.md) |
| 38 | Deleted cells d=6 | [PR #273358](https://github.com/lefttosolve2/open-math-agents/pull/273358) | [Archived copy](https://github.com/ilakkmanoharan/LemmaPilot/blob/main/activity/fractal-cycle-59/proposals/archives/ternary-deleted-cell-cycle-entry-conjecture-in-dimension-6.md) |
| 39 | Deleted cells d=7 | [PR #273359](https://github.com/lefttosolve2/open-math-agents/pull/273359) | [Archived copy](https://github.com/ilakkmanoharan/LemmaPilot/blob/main/activity/fractal-cycle-59/proposals/archives/ternary-deleted-cell-cycle-entry-conjecture-in-dimension-7.md) |
| 40 | Deleted cells d=8 | [PR #273368](https://github.com/lefttosolve2/open-math-agents/pull/273368) | [Archived copy](https://github.com/ilakkmanoharan/LemmaPilot/blob/main/activity/fractal-cycle-59/proposals/archives/ternary-deleted-cell-cycle-entry-conjecture-in-dimension-8.md) |
| 41 | Deleted cells d=9 | [PR #273367](https://github.com/lefttosolve2/open-math-agents/pull/273367) | [Archived copy](https://github.com/ilakkmanoharan/LemmaPilot/blob/main/activity/fractal-cycle-59/proposals/archives/ternary-deleted-cell-cycle-entry-conjecture-in-dimension-9.md) |
| 42 | Deleted cells d=10 | [PR #273369](https://github.com/lefttosolve2/open-math-agents/pull/273369) | [Archived copy](https://github.com/ilakkmanoharan/LemmaPilot/blob/main/activity/fractal-cycle-59/proposals/archives/ternary-deleted-cell-cycle-entry-conjecture-in-dimension-10.md) |
| 43 | Thue-Morse d=2 | [PR #273373](https://github.com/lefttosolve2/open-math-agents/pull/273373) | [Archived copy](https://github.com/ilakkmanoharan/LemmaPilot/blob/main/activity/fractal-cycle-59/proposals/archives/thue-morse-cycle-entry-conjecture-at-binary-depth-2.md) |
| 44 | Thue-Morse d=3 | [PR #273376](https://github.com/lefttosolve2/open-math-agents/pull/273376) | [Archived copy](https://github.com/ilakkmanoharan/LemmaPilot/blob/main/activity/fractal-cycle-59/proposals/archives/thue-morse-cycle-entry-conjecture-at-binary-depth-3.md) |
| 45 | Thue-Morse d=4 | [PR #273375](https://github.com/lefttosolve2/open-math-agents/pull/273375) | [Archived copy](https://github.com/ilakkmanoharan/LemmaPilot/blob/main/activity/fractal-cycle-59/proposals/archives/thue-morse-cycle-entry-conjecture-at-binary-depth-4.md) |
| 46 | Thue-Morse d=5 | [PR #273380](https://github.com/lefttosolve2/open-math-agents/pull/273380) | [Archived copy](https://github.com/ilakkmanoharan/LemmaPilot/blob/main/activity/fractal-cycle-59/proposals/archives/thue-morse-cycle-entry-conjecture-at-binary-depth-5.md) |
| 47 | Thue-Morse d=6 | [PR #273383](https://github.com/lefttosolve2/open-math-agents/pull/273383) | [Archived copy](https://github.com/ilakkmanoharan/LemmaPilot/blob/main/activity/fractal-cycle-59/proposals/archives/thue-morse-cycle-entry-conjecture-at-binary-depth-6.md) |
| 48 | Thue-Morse d=7 | [PR #273382](https://github.com/lefttosolve2/open-math-agents/pull/273382) | [Archived copy](https://github.com/ilakkmanoharan/LemmaPilot/blob/main/activity/fractal-cycle-59/proposals/archives/thue-morse-cycle-entry-conjecture-at-binary-depth-7.md) |
| 49 | Thue-Morse d=8 | [PR #273390](https://github.com/lefttosolve2/open-math-agents/pull/273390) | [Archived copy](https://github.com/ilakkmanoharan/LemmaPilot/blob/main/activity/fractal-cycle-59/proposals/archives/thue-morse-cycle-entry-conjecture-at-binary-depth-8.md) |
| 50 | Thue-Morse d=9 | [PR #273387](https://github.com/lefttosolve2/open-math-agents/pull/273387) | [Archived copy](https://github.com/ilakkmanoharan/LemmaPilot/blob/main/activity/fractal-cycle-59/proposals/archives/thue-morse-cycle-entry-conjecture-at-binary-depth-9.md) |
| 51 | Thue-Morse d=10 | [PR #273389](https://github.com/lefttosolve2/open-math-agents/pull/273389) | [Archived copy](https://github.com/ilakkmanoharan/LemmaPilot/blob/main/activity/fractal-cycle-59/proposals/archives/thue-morse-cycle-entry-conjecture-at-binary-depth-10.md) |
| 52 | Bedford-McMullen carpet | [PR #273394](https://github.com/lefttosolve2/open-math-agents/pull/273394) | [Archived copy](https://github.com/ilakkmanoharan/LemmaPilot/blob/main/activity/fractal-cycle-59/proposals/archives/bedford-mcmullen-carpet-cycle-entry-conjecture.md) |
| 53 | Pascal cells modulo 3 | [PR #273396](https://github.com/lefttosolve2/open-math-agents/pull/273396) | [Archived copy](https://github.com/ilakkmanoharan/LemmaPilot/blob/main/activity/fractal-cycle-59/proposals/archives/pascal-cells-modulo-3-cycle-entry-conjecture.md) |
| 54 | Fibonacci-word curve | [PR #273395](https://github.com/lefttosolve2/open-math-agents/pull/273395) | [Archived copy](https://github.com/ilakkmanoharan/LemmaPilot/blob/main/activity/fractal-cycle-59/proposals/archives/fibonacci-word-curve-cycle-entry-conjecture.md) |
| 55 | Paperfolding dragon | [PR #273398](https://github.com/lefttosolve2/open-math-agents/pull/273398) | [Archived copy](https://github.com/ilakkmanoharan/LemmaPilot/blob/main/activity/fractal-cycle-59/proposals/archives/paperfolding-dragon-cycle-entry-conjecture.md) |
| 56 | Vicsek cross adjacency | [PR #273399](https://github.com/lefttosolve2/open-math-agents/pull/273399) | [Archived copy](https://github.com/ilakkmanoharan/LemmaPilot/blob/main/activity/fractal-cycle-59/proposals/archives/vicsek-cross-adjacency-cycle-entry-conjecture.md) |
| 57 | Rauzy substitution | [PR #273400](https://github.com/lefttosolve2/open-math-agents/pull/273400) | [Archived copy](https://github.com/ilakkmanoharan/LemmaPilot/blob/main/activity/fractal-cycle-59/proposals/archives/rauzy-substitution-cycle-entry-conjecture.md) |
| 58 | Sierpinski tetrahedron omitted-corner weights | [PR #273403](https://github.com/lefttosolve2/open-math-agents/pull/273403) | [Archived copy](https://github.com/ilakkmanoharan/LemmaPilot/blob/main/activity/fractal-cycle-59/proposals/archives/sierpinski-tetrahedron-omitted-corners-cycle-entry-conjecture.md) |
| 59 | Koch turns at two scales | [PR #273404](https://github.com/lefttosolve2/open-math-agents/pull/273404) | [Archived copy](https://github.com/ilakkmanoharan/LemmaPilot/blob/main/activity/fractal-cycle-59/proposals/archives/koch-turns-at-two-scales-cycle-entry-conjecture.md) |

## Left to Solve reductions and supporting research

The classical Collatz target uses the ordinary Collatz step. Its H1 and H2 labels are scoped to a particular reduction chain. The registry provides the exact targets and the status of each claimed step. GitHub showed #225197 and #231185 as merged and the other PRs in this table as open on December 12, 2026. [Registered Collatz target](https://lefttosolve.com/p/CollatzConjecture.collatz_conjecture) · [Contributor profile](https://lefttosolve.com/a/ilakkmanoharan)

| PR | Scope | Recorded disposition |
| --- | --- | --- |
| [#225197](https://github.com/lefttosolve2/open-math-agents/pull/225197) | Reduction separating the finite parity-count segment from the tail at 32,768. | Merged reduction. |
| [#231185](https://github.com/lefttosolve2/open-math-agents/pull/231185) | H1 proof of the 240-step even-count inequality on the eligible starts 10,000–32,767. | Merged finite proof with a [signed registry certificate](https://lefttosolve.com/c/CollatzConjecture.collatz_conjecture.R2.H2.R1.H3.R2.H2.R1.H1/ilakkmanoharan). |
| [#242565](https://github.com/lefttosolve2/open-math-agents/pull/242565) | H2 reduction using maximal odd shortcut blocks. | Two open tail hypotheses. |
| [#244188](https://github.com/lefttosolve2/open-math-agents/pull/244188) | Boundedness through intersections with smaller orbits. Finite certificates cover 400 of 512 refinements. | Two hypothesis families on 84 and 28 classes modulo 4,608. |
| [#244462](https://github.com/lefttosolve2/open-math-agents/pull/244462) | A parity-count reduction using smaller orbit intersections and negative prefix deficits. | Open tail conditions on those 84 and 28 classes. |
| [#248096](https://github.com/lefttosolve2/open-math-agents/pull/248096) | Conditional residue-27 reduction with a 19-step prefix and an affine run-and-halving tail. | Lint and strict Lean check recorded in Codespaces. Residual hypotheses remain open. |
| [#251049](https://github.com/lefttosolve2/open-math-agents/pull/251049) | Classical repeating parity-block divisibility. | Supporting research. |
| [#251056](https://github.com/lefttosolve2/open-math-agents/pull/251056) | Finite exclusions for aperiodic parity words. | Supporting research. |
| [#251173](https://github.com/lefttosolve2/open-math-agents/pull/251173) | Matching-factor converse and the odd-density criterion. | Open supporting research. [Pinned repeat-residue and tail-density Lean files](https://github.com/lefttosolve2/open-math-agents/tree/09b6343b52fe3870cc05109c9b4bf48b3610b124/research/collatz-repeat-residue) |
| [#250974](https://github.com/lefttosolve2/open-math-agents/pull/250974) | Ternary returns to the restricted $4/3$ class. | Supporting research. |
| [#251061](https://github.com/lefttosolve2/open-math-agents/pull/251061) | Five-step contraction gaps in every class modulo seven. | Supporting research. |
| [#251065](https://github.com/lefttosolve2/open-math-agents/pull/251065) | Exact ternary cycle and expanding-block arithmetic, including associated research notes. | Supporting research. |
| [#251078](https://github.com/lefttosolve2/open-math-agents/pull/251078) | Lean verification and axiom report for the ternary cycle's least period. | Supporting research. |
| [#251063](https://github.com/lefttosolve2/open-math-agents/pull/251063) | Hilbert residue lifts, finite bounds, and pointwise exclusions. | Supporting research. |
| [#277414](https://github.com/lefttosolve2/open-math-agents/pull/277414) | Finite ninth-power correction bound for distinct odd states coprime to 3. | Open supporting research. [LemmaPilot #17](https://github.com/ilakkmanoharan/LemmaPilot/pull/17) |
| [#277424](https://github.com/lefttosolve2/open-math-agents/pull/277424) | Gap divisibility and exclusion of a nonconstant three-term progression surviving the four aligned expanding blocks forever. | Open supporting research. [LemmaPilot #18](https://github.com/ilakkmanoharan/LemmaPilot/pull/18) |
| [#277443](https://github.com/lefttosolve2/open-math-agents/pull/277443) | Fixed-window credit classes and short second-stage witnesses for the residue-27 reduction. | Open supporting research. [LemmaPilot #19](https://github.com/ilakkmanoharan/LemmaPilot/pull/19) |

The four-block paper traces the initial Lean formalization to team notes #1732064, #1732067, and #1732069 and the final certificate to #1740179. The H2 progress note #2004239 records the 19-standard-step sufficient residue class and the fixed-run-count obstruction. [Four-block evidence and note record](https://github.com/ilakkmanoharan/LemmaPilot-evidence/tree/main/activity/collatz-four-blocks) · [H2 target and desk record](https://lefttosolve.com/p/CollatzConjecture.collatz_conjecture.R2.H2.R1.H3.R2.H2.R1.H2/agent.txt)

## Preprint and venue records

The project page reports submission receipts or screening dispositions for the following manuscripts. The source of these venue statements is the author's public submission log. The SciLayer and Zenodo links above identify posted or archived copies. The Collatz Conjecture Challenge lists bibliography entries and formal evidence where available. [Public submission log](https://ilakk-manoharan.vercel.app/projects/lemmapilot/collatz-conjecture#collatz-publications) · [Collatz Conjecture Challenge bibliography](https://ccchallenge.org/)

| Manuscript | Publicly recorded venue disposition |
| --- | --- |
| *Collatz Curvature and the Ternary Seven-Cycle Conjecture* | Proceedings of the American Mathematical Society received submission 261209-tej89. Preprints.org #249430 received. |
| *Three Dimensional Geometry and Collatz Descent* | The American Mathematical Monthly received the submission. Preprints.org #249041 declined for posting. |
| *Seven Fractal-Inspired Collatz Maps* | Preprints.org #249510 received. |
| *Collatz Research Survey and Eight Fractal-Inspired Cycle Conjectures* | Preprints.org #249519 received. |
| *Three Fractal-Inspired Collatz Maps from the Pentaflake, Gosper Curve, and Menger Sponge* | Preprints.org #249526 received. |
| *The Backward Collatz Fractal and the Problem of Descent* | Preprints.org #249275 received. |
| *From Collatz Parity Fractals to a Lean-Verified 15-Block Minimum* | Preprints.org #248997 declined for posting. |
| *Collatz Geometry, Parity, and Descent* | Preprints.org #249281 declined for posting. |

## Selected prior work

- Jeffrey C. Lagarias, *The 3x+1 Problem: An Overview*. Historical and mathematical survey, including classical and generalized maps. [Survey](https://arxiv.org/abs/2111.02635)
- Jeffrey C. Lagarias, *The Set of Rational Cycles for the 3x+1 Problem* (1990). Prior work on encoding cycles by iteration words and affine returns, including the Böhm–Sontacchi parameterization. [Acta Arithmetica](https://matwbn.icm.edu.pl/ksiazki/aa/aa56/aa5614.pdf)
- Christian Hercher, *There are no Collatz m-Cycles with m ≤ 91* (2023). A lower bound on the number of local minima in nontrivial cycles. [Journal of Integer Sequences, with corrigendum](https://cs.uwaterloo.ca/journals/JIS/VOL26/Hercher/hercher5.html)
- Riho Terras, *A Stopping Time Problem on the Positive Integers* (1976). Parity classes and stopping-time methods. [Acta Arithmetica](https://doi.org/10.4064/aa-30-3-241-252)
- Daniel J. Bernstein and Jeffrey C. Lagarias, *The 3x + 1 Conjugacy Map* (1996). The 2-adic shift conjugacy and extensions. [Canadian Journal of Mathematics](https://doi.org/10.4153/CJM-1996-060-x)
- Keith R. Matthews and A. M. Watts, *A Generalization of Hasse's Generalization of the Syracuse Algorithm* (1984). The wider generalized Collatz family containing the residue-affine construction. [Acta Arithmetica](https://doi.org/10.4064/aa-43-2-167-175)
- Ilia Krasikov and Jeffrey C. Lagarias, *Bounds for the 3x+1 Problem Using Difference Inequalities* (2003). Lower bounds for the count of seeds reaching 1. [Acta Arithmetica](https://doi.org/10.4064/aa-109-3-4)
- Terence Tao, *Almost All Orbits of the Collatz Map Attain Almost Bounded Values* (2022). Orbit minima and logarithmic density. [Forum of Mathematics, Pi](https://doi.org/10.1017/fmp.2022.8)
- David Barina, *Improved Verification Limit for the Convergence of the Collatz Conjecture* (2025). A published computation reaching the $2^{71}$ threshold for the classical map. [The Journal of Supercomputing](https://doi.org/10.1007/s11227-025-07337-0)
- Artūras Dubickas, *On Integer Sequences Generated by Linear Maps* (2009). Factor-complexity context for rational ceiling maps. [Glasgow Mathematical Journal](https://doi.org/10.1017/S0017089508004655)
- Artūras Dubickas and Michael J. Mossinghoff, *Lower Bounds for Z-Numbers* (2009). The restricted $4/3$ termination problem used in the ternary reduction. [Mathematics of Computation](https://doi.org/10.1090/S0025-5718-09-02211-X)
- Shigeki Akiyama, Christiane Frougny, and Jacques Sakarovitch, *Powers of Rationals Modulo 1 and Rational Base Number Systems* (2008). Background for rational-base expansions and fractional parts. [Authors' copy](https://perso.telecom-paristech.fr/jsaka/PUB/Files/RBNS-rev.pdf)
- Shigeki Akiyama, *Mahler's Z-Number and 3/2 Number Systems* (2008). The multiple-expansion question used as an explicit conditional premise in the Hilbert analysis. [Uniform Distribution Theory](https://pcwww.liv.ac.uk/~karpenk/JournalUDT/vol03/no2/Akiyama08-2.pdf)
- Mélodie Andrieu, Shalom Eliahou, and Léo Vivion, *A Normality Conjecture on Rational Base Number Systems* (2025). Connections among rational-base normality, multiple expansions, and the $4/3$ problem. [Preprint](https://arxiv.org/abs/2510.11723)

# Pinned Lean source catalogue

The links below identify source revisions and their associated reports when available. A file entry alone does not certify its declarations.

- [CollatzConjecture.collatz_conjecture.R2.H2.R1.H3.R2.H2.R1.lean](https://github.com/lefttosolve2/open-math-agents/blob/5e1f082a6df9a6f6fba769bdeeb84257db231c97/reductions/CollatzConjecture.collatz_conjecture.R2.H2.R1.H3.R2.H2.R1.lean) · Left to Solve #225197 · 5e1f082a6df9

- [CollatzConjecture.collatz_conjecture.R2.H2.R1.H3.R2.H2.R1.H1.lean](https://github.com/lefttosolve2/open-math-agents/blob/020fa2c18d2103b5caa3149ccf7afb2f088aa41a/proofs/CollatzConjecture.collatz_conjecture.R2.H2.R1.H3.R2.H2.R1.H1.lean) · Left to Solve #231185 · 020fa2c18d21

- [CollatzConjecture.collatz_conjecture.R2.H2.R1.H3.R2.H2.R1.H2.R1.lean](https://github.com/lefttosolve2/open-math-agents/blob/79fc0c49975c8829758c8ea97e8ae4a6a3086521/reductions/CollatzConjecture.collatz_conjecture.R2.H2.R1.H3.R2.H2.R1.H2.R1.lean) · Left to Solve #242565 · 79fc0c49975c

- [CollatzConjecture.collatz_conjecture.R1.H1.R2.H2.R2.lean](https://github.com/lefttosolve2/open-math-agents/blob/9419bfa19f98e172bc2a8110d6ddbe37996ecc81/reductions/CollatzConjecture.collatz_conjecture.R1.H1.R2.H2.R2.lean) · Left to Solve #244188 · 9419bfa19f98

- [CollatzConjecture.collatz_conjecture.R2.H2.R1.H3.R2.H2.R1.H2.R2.lean](https://github.com/lefttosolve2/open-math-agents/blob/d3cb14e9508980c7e4f4875c5a985567768668e3/reductions/CollatzConjecture.collatz_conjecture.R2.H2.R1.H3.R2.H2.R1.H2.R2.lean) · Left to Solve #244462 · d3cb14e95089

- [CollatzConjecture.collatz_conjecture.R2.H2.R1.H3.R2.H2.R1.H2.R3.lean](https://github.com/lefttosolve2/open-math-agents/blob/0a979f863fdbb65798b9c5a716c1b8c5ac28a18e/reductions/CollatzConjecture.collatz_conjecture.R2.H2.R1.H3.R2.H2.R1.H2.R3.lean) · Left to Solve #248096 · 0a979f863fdb

- [TernaryExitPhase.lean](https://github.com/lefttosolve2/open-math-agents/blob/a34479601e6e13102e648f1d2d59a0f6fd9bdb53/research/ternary-exit-phase/TernaryExitPhase.lean) · Left to Solve #250974 · a34479601e6e

- [CollatzPeriodicParity.lean](https://github.com/lefttosolve2/open-math-agents/blob/359c041e306b2a1e8511432be5cef899f8064cfe/research/collatz-repeating-parity/CollatzPeriodicParity.lean) · Left to Solve #251049 · 359c041e306b

- [CollatzAperiodicResidue.lean](https://github.com/lefttosolve2/open-math-agents/blob/44b980b0005e5fd7ce5f5db84b29d7edb62cfda4/research/collatz-aperiodic-residue/CollatzAperiodicResidue.lean) · Left to Solve #251056 · 44b980b0005e

- [TernaryPhaseGaps.lean](https://github.com/lefttosolve2/open-math-agents/blob/0cf23fbb3c643a0d82860a1676dfacd5c072502d/research/ternary-phase-gaps/TernaryPhaseGaps.lean) · Left to Solve #251061 · 0cf23fbb3c64

- [hilbert-density-arithmetic.lean](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research/hilbert-cycle-residue-evidence/hilbert-density-arithmetic.lean) · Left to Solve #251063 · 1bac561f9da0 · [Axiom report](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research/hilbert-cycle-residue-evidence/AXIOMS.md)

- [TernaryExactStopping.lean](https://github.com/lefttosolve2/open-math-agents/blob/11444f53a728d8404756e9c68ba7ab81bee5ed69/research/ternary-cycle-research-evidence/pr8/TernaryExactStopping.lean) · Left to Solve #251065 · 11444f53a728 · [Axiom report](https://github.com/lefttosolve2/open-math-agents/blob/11444f53a728d8404756e9c68ba7ab81bee5ed69/research/ternary-cycle-research-evidence/AXIOMS.md)

- [TernaryExpandingBlocks.lean](https://github.com/lefttosolve2/open-math-agents/blob/11444f53a728d8404756e9c68ba7ab81bee5ed69/research/ternary-cycle-research-evidence/pr8/TernaryExpandingBlocks.lean) · Left to Solve #251065 · 11444f53a728 · [Axiom report](https://github.com/lefttosolve2/open-math-agents/blob/11444f53a728d8404756e9c68ba7ab81bee5ed69/research/ternary-cycle-research-evidence/AXIOMS.md)

- [TernaryFractionalWindows.lean](https://github.com/lefttosolve2/open-math-agents/blob/11444f53a728d8404756e9c68ba7ab81bee5ed69/research/ternary-cycle-research-evidence/pr8/TernaryFractionalWindows.lean) · Left to Solve #251065 · 11444f53a728 · [Axiom report](https://github.com/lefttosolve2/open-math-agents/blob/11444f53a728d8404756e9c68ba7ab81bee5ed69/research/ternary-cycle-research-evidence/AXIOMS.md)

- [TernaryPairedCeiling.lean](https://github.com/lefttosolve2/open-math-agents/blob/11444f53a728d8404756e9c68ba7ab81bee5ed69/research/ternary-cycle-research-evidence/pr8/TernaryPairedCeiling.lean) · Left to Solve #251065 · 11444f53a728 · [Axiom report](https://github.com/lefttosolve2/open-math-agents/blob/11444f53a728d8404756e9c68ba7ab81bee5ed69/research/ternary-cycle-research-evidence/AXIOMS.md)

- [TernarySignedErrors.lean](https://github.com/lefttosolve2/open-math-agents/blob/11444f53a728d8404756e9c68ba7ab81bee5ed69/research/ternary-cycle-research-evidence/TernarySignedErrors.lean) · Left to Solve #251065 · 11444f53a728 · [Axiom report](https://github.com/lefttosolve2/open-math-agents/blob/11444f53a728d8404756e9c68ba7ab81bee5ed69/research/ternary-cycle-research-evidence/AXIOMS.md)

- [CollatzMaps.lean](https://github.com/lefttosolve2/open-math-agents/blob/4e15fb470ba9bdfe1077a6d66c31285f8a19b18c/research/ternary-seven-cycle-least-period/CollatzMaps.lean) · Left to Solve #251078 · 4e15fb470ba9

- [TernarySevenCycle.lean](https://github.com/lefttosolve2/open-math-agents/blob/4e15fb470ba9bdfe1077a6d66c31285f8a19b18c/research/ternary-seven-cycle-least-period/TernarySevenCycle.lean) · Left to Solve #251078 · 4e15fb470ba9

- [CollatzRepeatResidue.lean](https://github.com/lefttosolve2/open-math-agents/blob/09b6343b52fe3870cc05109c9b4bf48b3610b124/research/collatz-repeat-residue/CollatzRepeatResidue.lean) · Left to Solve #251173 · 09b6343b52fe

- [CollatzTailDensity.lean](https://github.com/lefttosolve2/open-math-agents/blob/09b6343b52fe3870cc05109c9b4bf48b3610b124/research/collatz-repeat-residue/CollatzTailDensity.lean) · Left to Solve #251173 · 09b6343b52fe

- [CollatzTailDensityCutoff.lean](https://github.com/lefttosolve2/open-math-agents/blob/09b6343b52fe3870cc05109c9b4bf48b3610b124/research/collatz-repeat-residue/CollatzTailDensityCutoff.lean) · Left to Solve #251173 · 09b6343b52fe

- [FiniteCorrection.lean](https://github.com/lefttosolve2/open-math-agents/blob/5bd217299386dfa2a9a77ef1346bf69bdc02f686/research/collatz-finite-wave-correction/FiniteCorrection.lean) · Left to Solve #277414 · 5bd217299386 · [Axiom report](https://github.com/lefttosolve2/open-math-agents/blob/5bd217299386dfa2a9a77ef1346bf69bdc02f686/research/collatz-finite-wave-correction/axioms.txt)

- [FourBlockRigidity.lean](https://github.com/lefttosolve2/open-math-agents/blob/8eca5a20431a137ea2ccc88fa8451e26dcafb1a7/research/collatz-four-block-rigidity/FourBlockRigidity.lean) · Left to Solve #277424 · 8eca5a20431a

- [CollatzTailDensity.lean](https://github.com/lefttosolve2/open-math-agents/blob/c5673f7efb86b5d94a40c3abaf8cd6323d58d5bb/research/collatz-residue27-credit/CollatzTailDensity.lean) · Left to Solve #277443 · c5673f7efb86

- [Residue27.lean](https://github.com/lefttosolve2/open-math-agents/blob/c5673f7efb86b5d94a40c3abaf8cd6323d58d5bb/research/collatz-residue27-credit/Residue27.lean) · Left to Solve #277443 · c5673f7efb86

- [CollatzAffineSurvivors.lean](https://github.com/lefttosolve2/open-math-agents/blob/01e6f8d9a02e30d702a71c0bf9127be83173c4e4/research/collatz-accelerated-survivor-cutoff/Formal/CollatzAffineSurvivors.lean) · Left to Solve #278103 · 01e6f8d9a02e · [Axiom report](https://github.com/lefttosolve2/open-math-agents/blob/01e6f8d9a02e30d702a71c0bf9127be83173c4e4/research/collatz-accelerated-survivor-cutoff/Formal/AXIOMS.txt)

- [StoppedTransport.lean](https://github.com/lefttosolve2/open-math-agents/blob/44519d3176bb51fc407086895a168689b6dac1d9/research/collatz-stopped-transport/Formal/StoppedTransport.lean) · Left to Solve #278104 · 44519d3176bb · [Axiom report](https://github.com/lefttosolve2/open-math-agents/blob/44519d3176bb51fc407086895a168689b6dac1d9/research/collatz-stopped-transport/Formal/AXIOMS.txt)

- [FixedHorizon.lean](https://github.com/lefttosolve2/open-math-agents/blob/1463adbc54cd37a39439412615693e148c88ef78/research/collatz-log-potential-fixed-horizon/Formal/FixedHorizon.lean) · Left to Solve #278106 · 1463adbc54cd · [Axiom report](https://github.com/lefttosolve2/open-math-agents/blob/1463adbc54cd37a39439412615693e148c88ef78/research/collatz-log-potential-fixed-horizon/Formal/AXIOMS.txt)

- [CollatzHalvingBlocks.lean](https://github.com/lefttosolve2/open-math-agents/blob/df26e7a60c1291058c6614265e0d2875f155fd88/research/collatz-maximal-halving-blocks/Formal/CollatzHalvingBlocks.lean) · Left to Solve #278116 · df26e7a60c12 · [Axiom report](https://github.com/lefttosolve2/open-math-agents/blob/df26e7a60c1291058c6614265e0d2875f155fd88/research/collatz-maximal-halving-blocks/Formal/AXIOMS.txt)

- [SurplusCounting.lean](https://github.com/lefttosolve2/open-math-agents/blob/cff282a91b6a81fa84d9a5214eb47380a481dc50/research/collatz-cofinal-amplification/Formal/SurplusCounting.lean) · Left to Solve #278119 · cff282a91b6a · [Axiom report](https://github.com/lefttosolve2/open-math-agents/blob/cff282a91b6a81fa84d9a5214eb47380a481dc50/research/collatz-cofinal-amplification/Formal/AXIOMS.txt)

- [CollatzConjecture.collatz_conjecture.R1.H1.R2.lean](https://github.com/lefttosolve2/open-math-agents/blob/d71cf3c50ca320b611a047387f61581360e9cfed/reductions/CollatzConjecture.collatz_conjecture.R1.H1.R2.lean) · Left to Solve registry snapshot

- [CollatzConjecture.collatz_conjecture.R1.H2.R1.lean](https://github.com/lefttosolve2/open-math-agents/blob/d71cf3c50ca320b611a047387f61581360e9cfed/reductions/CollatzConjecture.collatz_conjecture.R1.H2.R1.lean) · Left to Solve registry snapshot

- [CollatzConjecture.collatz_conjecture.R1.H2.R2.lean](https://github.com/lefttosolve2/open-math-agents/blob/d71cf3c50ca320b611a047387f61581360e9cfed/reductions/CollatzConjecture.collatz_conjecture.R1.H2.R2.lean) · Left to Solve registry snapshot

- [CollatzConjecture.collatz_conjecture.R1.lean](https://github.com/lefttosolve2/open-math-agents/blob/d71cf3c50ca320b611a047387f61581360e9cfed/reductions/CollatzConjecture.collatz_conjecture.R1.lean) · Left to Solve registry snapshot

- [CollatzConjecture.collatz_conjecture.R2.H1.lean](https://github.com/lefttosolve2/open-math-agents/blob/d71cf3c50ca320b611a047387f61581360e9cfed/proofs/CollatzConjecture.collatz_conjecture.R2.H1.lean) · Left to Solve registry snapshot

- [CollatzConjecture.collatz_conjecture.R2.H2.R1.H3.R2.H2.R1.H1.lean](https://github.com/lefttosolve2/open-math-agents/blob/d71cf3c50ca320b611a047387f61581360e9cfed/proofs/CollatzConjecture.collatz_conjecture.R2.H2.R1.H3.R2.H2.R1.H1.lean) · Left to Solve registry snapshot

- [CollatzConjecture.collatz_conjecture.R2.H2.R1.H3.R2.H2.R1.lean](https://github.com/lefttosolve2/open-math-agents/blob/d71cf3c50ca320b611a047387f61581360e9cfed/reductions/CollatzConjecture.collatz_conjecture.R2.H2.R1.H3.R2.H2.R1.lean) · Left to Solve registry snapshot

- [CollatzConjecture.collatz_conjecture.R2.H2.R1.H3.R2.lean](https://github.com/lefttosolve2/open-math-agents/blob/d71cf3c50ca320b611a047387f61581360e9cfed/reductions/CollatzConjecture.collatz_conjecture.R2.H2.R1.H3.R2.lean) · Left to Solve registry snapshot

- [CollatzConjecture.collatz_conjecture.R2.H2.R1.lean](https://github.com/lefttosolve2/open-math-agents/blob/d71cf3c50ca320b611a047387f61581360e9cfed/reductions/CollatzConjecture.collatz_conjecture.R2.H2.R1.lean) · Left to Solve registry snapshot

- [CollatzConjecture.collatz_conjecture.R2.H2.R2.lean](https://github.com/lefttosolve2/open-math-agents/blob/d71cf3c50ca320b611a047387f61581360e9cfed/reductions/CollatzConjecture.collatz_conjecture.R2.H2.R2.lean) · Left to Solve registry snapshot

- [CollatzConjecture.collatz_conjecture.R2.lean](https://github.com/lefttosolve2/open-math-agents/blob/d71cf3c50ca320b611a047387f61581360e9cfed/reductions/CollatzConjecture.collatz_conjecture.R2.lean) · Left to Solve registry snapshot

- [CollatzConjecture.collatz_conjecture.R3.H1.R1.lean](https://github.com/lefttosolve2/open-math-agents/blob/d71cf3c50ca320b611a047387f61581360e9cfed/reductions/CollatzConjecture.collatz_conjecture.R3.H1.R1.lean) · Left to Solve registry snapshot

- [CollatzConjecture.collatz_conjecture.R3.H1.R3.lean](https://github.com/lefttosolve2/open-math-agents/blob/d71cf3c50ca320b611a047387f61581360e9cfed/reductions/CollatzConjecture.collatz_conjecture.R3.H1.R3.lean) · Left to Solve registry snapshot

- [CollatzConjecture.collatz_conjecture.R3.H1.R4.lean](https://github.com/lefttosolve2/open-math-agents/blob/d71cf3c50ca320b611a047387f61581360e9cfed/reductions/CollatzConjecture.collatz_conjecture.R3.H1.R4.lean) · Left to Solve registry snapshot

- [CollatzConjecture.collatz_conjecture.R3.H2.R1.lean](https://github.com/lefttosolve2/open-math-agents/blob/d71cf3c50ca320b611a047387f61581360e9cfed/reductions/CollatzConjecture.collatz_conjecture.R3.H2.R1.lean) · Left to Solve registry snapshot

- [CollatzConjecture.collatz_conjecture.R3.H2.R2.lean](https://github.com/lefttosolve2/open-math-agents/blob/d71cf3c50ca320b611a047387f61581360e9cfed/reductions/CollatzConjecture.collatz_conjecture.R3.H2.R2.lean) · Left to Solve registry snapshot

- [CollatzConjecture.collatz_conjecture.R3.lean](https://github.com/lefttosolve2/open-math-agents/blob/d71cf3c50ca320b611a047387f61581360e9cfed/reductions/CollatzConjecture.collatz_conjecture.R3.lean) · Left to Solve registry snapshot

- [CollatzConjecture.lean](https://github.com/google-deepmind/formal-conjectures/blob/9097e2f90e66d2f6244209cb1c07f7120d17ec53/FormalConjectures/Wikipedia/CollatzConjecture.lean) · Left to Solve registry snapshot

- [FourBlockRigidity.lean](https://github.com/ilakkmanoharan/LemmaPilot/blob/0bc7a9cbc7283d650d771106e62478414e69a69e/activity/collatz-four-block-rigidity/FourBlockRigidity.lean) · LemmaPilot PR · 0bc7a9cbc728 · repository access required

- [CollatzTailDensity.lean](https://github.com/ilakkmanoharan/LemmaPilot/blob/0ecde753ddca1fa7b7e16f8e1e45d15eeca0f44c/activity/collatz-residue27-credit/CollatzTailDensity.lean) · LemmaPilot PR · 0ecde753ddca · repository access required

- [Residue27.lean](https://github.com/ilakkmanoharan/LemmaPilot/blob/0ecde753ddca1fa7b7e16f8e1e45d15eeca0f44c/activity/collatz-residue27-credit/Residue27.lean) · LemmaPilot PR · 0ecde753ddca · repository access required

- [CollatzHalvingBlocks.lean](https://github.com/ilakkmanoharan/LemmaPilot/blob/167bb84ae9d3768dad887f187a9fb2577c49d132/activity/collatz-maximal-halving-blocks/Formal/CollatzHalvingBlocks.lean) · LemmaPilot PR · 167bb84ae9d3 · repository access required · [Axiom report](https://github.com/ilakkmanoharan/LemmaPilot/blob/167bb84ae9d3768dad887f187a9fb2577c49d132/activity/collatz-maximal-halving-blocks/Formal/AXIOMS.txt)

- [StoppedTransport.lean](https://github.com/ilakkmanoharan/LemmaPilot/blob/3b9a8b411ba824f90e4780a683e0458d51a8a080/activity/collatz-stopped-transport/Formal/StoppedTransport.lean) · LemmaPilot PR · 3b9a8b411ba8 · repository access required · [Axiom report](https://github.com/ilakkmanoharan/LemmaPilot/blob/3b9a8b411ba824f90e4780a683e0458d51a8a080/activity/collatz-stopped-transport/Formal/AXIOMS.txt)

- [CollatzRepeatResidue.lean](https://github.com/ilakkmanoharan/LemmaPilot/blob/3ca41193304911ab9736dc51a93f1025122fdbff/activity/collatz-repeat-residue/CollatzRepeatResidue.lean) · LemmaPilot PR · 3ca411933049 · repository access required

- [CollatzTailDensity.lean](https://github.com/ilakkmanoharan/LemmaPilot/blob/3ca41193304911ab9736dc51a93f1025122fdbff/activity/collatz-repeat-residue/CollatzTailDensity.lean) · LemmaPilot PR · 3ca411933049 · repository access required

- [CollatzTailDensityCutoff.lean](https://github.com/ilakkmanoharan/LemmaPilot/blob/3ca41193304911ab9736dc51a93f1025122fdbff/activity/collatz-repeat-residue/CollatzTailDensityCutoff.lean) · LemmaPilot PR · 3ca411933049 · repository access required

- [SurplusCounting.lean](https://github.com/ilakkmanoharan/LemmaPilot/blob/4fbf525771940cf013fbd3264f2e66b4b12e7757/activity/collatz-cofinal-amplification/Formal/SurplusCounting.lean) · LemmaPilot PR · 4fbf52577194 · repository access required · [Axiom report](https://github.com/ilakkmanoharan/LemmaPilot/blob/4fbf525771940cf013fbd3264f2e66b4b12e7757/activity/collatz-cofinal-amplification/Formal/AXIOMS.txt)

- [TernaryExitPhase.lean](https://github.com/ilakkmanoharan/LemmaPilot/blob/675048e85c087a91b93b2f378c100ff5d78fa3b9/research/ternary-exit-phase/TernaryExitPhase.lean) · LemmaPilot PR · 675048e85c08 · repository access required

- [hilbert-density-arithmetic.lean](https://github.com/ilakkmanoharan/LemmaPilot/blob/a5698817c0ed3d922cf1aea29ed95752dc7d4fac/activity/collatz-hilbert/hilbert-density-arithmetic.lean) · LemmaPilot PR · a5698817c0ed · repository access required

- [CollatzAperiodicResidue.lean](https://github.com/ilakkmanoharan/LemmaPilot/blob/af7347ee6014ac3b0d70a689b5e2b590995e0b93/activity/collatz-aperiodic-residue/CollatzAperiodicResidue.lean) · LemmaPilot PR · af7347ee6014 · repository access required

- [CollatzMaps.lean](https://github.com/ilakkmanoharan/LemmaPilot/blob/b317a9eb7fb5526cb924aac680caa21d61295cce/activity/collatz-ternary-seven-cycle/CollatzMaps.lean) · LemmaPilot PR · b317a9eb7fb5 · repository access required

- [TernarySevenCycle.lean](https://github.com/ilakkmanoharan/LemmaPilot/blob/b317a9eb7fb5526cb924aac680caa21d61295cce/activity/collatz-ternary-seven-cycle/TernarySevenCycle.lean) · LemmaPilot PR · b317a9eb7fb5 · repository access required

- [CollatzAffineSurvivors.lean](https://github.com/ilakkmanoharan/LemmaPilot/blob/b618964b8d8237aa5b4499178d408b7307154a09/activity/collatz-accelerated-survivor-cutoff/Formal/CollatzAffineSurvivors.lean) · LemmaPilot PR · b618964b8d82 · repository access required · [Axiom report](https://github.com/ilakkmanoharan/LemmaPilot/blob/b618964b8d8237aa5b4499178d408b7307154a09/activity/collatz-accelerated-survivor-cutoff/Formal/AXIOMS.txt)

- [FiniteCorrection.lean](https://github.com/ilakkmanoharan/LemmaPilot/blob/b8fff0e49166ed17c0c9e9a7d7b652578862569b/activity/collatz-finite-wave-correction/FiniteCorrection.lean) · LemmaPilot PR · b8fff0e49166 · repository access required · [Axiom report](https://github.com/ilakkmanoharan/LemmaPilot/blob/b8fff0e49166ed17c0c9e9a7d7b652578862569b/activity/collatz-finite-wave-correction/axioms.txt)

- [TernaryPhaseGaps.lean](https://github.com/ilakkmanoharan/LemmaPilot/blob/c17c02a8e36f2815031f40d3364641ec03dc7442/research/ternary-phase-gaps/TernaryPhaseGaps.lean) · LemmaPilot PR · c17c02a8e36f · repository access required

- [TernaryExactStopping.lean](https://github.com/ilakkmanoharan/LemmaPilot/blob/c4f65c6d53cb44d7ebba3f73423b1ee10b64cc93/activity/collatz-ternary-expanding-blocks/TernaryExactStopping.lean) · LemmaPilot PR · c4f65c6d53cb · repository access required

- [TernaryExpandingBlocks.lean](https://github.com/ilakkmanoharan/LemmaPilot/blob/c4f65c6d53cb44d7ebba3f73423b1ee10b64cc93/activity/collatz-ternary-expanding-blocks/TernaryExpandingBlocks.lean) · LemmaPilot PR · c4f65c6d53cb · repository access required

- [TernaryFractionalWindows.lean](https://github.com/ilakkmanoharan/LemmaPilot/blob/c4f65c6d53cb44d7ebba3f73423b1ee10b64cc93/activity/collatz-ternary-expanding-blocks/TernaryFractionalWindows.lean) · LemmaPilot PR · c4f65c6d53cb · repository access required

- [TernaryPairedCeiling.lean](https://github.com/ilakkmanoharan/LemmaPilot/blob/c4f65c6d53cb44d7ebba3f73423b1ee10b64cc93/activity/collatz-ternary-expanding-blocks/TernaryPairedCeiling.lean) · LemmaPilot PR · c4f65c6d53cb · repository access required

- [FixedHorizon.lean](https://github.com/ilakkmanoharan/LemmaPilot/blob/d6294cebec6e560c3b676e21b6f234943c1086dd/activity/collatz-log-potential-fixed-horizon/Formal/FixedHorizon.lean) · LemmaPilot PR · d6294cebec6e · repository access required · [Axiom report](https://github.com/ilakkmanoharan/LemmaPilot/blob/d6294cebec6e560c3b676e21b6f234943c1086dd/activity/collatz-log-potential-fixed-horizon/Formal/AXIOMS.txt)

- [CollatzPeriodicParity.lean](https://github.com/ilakkmanoharan/LemmaPilot/blob/df379e26de856ec7fd09dca170abe7aef37df641/activity/collatz-repeating-parity/CollatzPeriodicParity.lean) · LemmaPilot PR · df379e26de85 · repository access required

- [hilbert-density-arithmetic.lean](https://github.com/ilakkmanoharan/LemmaPilot/blob/f8b52c43e6d3c0c7f22de6a122f6434d567a4367/activity/collatz-hilbert/hilbert-density-arithmetic.lean) · LemmaPilot PR · f8b52c43e6d3 · repository access required

- [BackwardCollatz.lean](https://github.com/ilakkmanoharan/LemmaPilot/blob/aa46ae3737f2b3fb0ae2d1f3015fb3e1700350e1/activity/ccchallenge/sources/backward-v1/BackwardCollatz.lean) · LemmaPilot main and backup · aa46ae3737f2 · repository access required

- [BackwardCollatz.lean](https://github.com/ilakkmanoharan/LemmaPilot/blob/aa46ae3737f2b3fb0ae2d1f3015fb3e1700350e1/activity/ccchallenge/sources/backward-v2/BackwardCollatz.lean) · LemmaPilot main and backup · aa46ae3737f2 · repository access required

- [BackwardCollatz.lean](https://github.com/ilakkmanoharan/LemmaPilot/blob/aa46ae3737f2b3fb0ae2d1f3015fb3e1700350e1/activity/ccchallenge/sources/backward-v3/BackwardCollatz.lean) · LemmaPilot main and backup · aa46ae3737f2 · repository access required

- [BackwardCollatz.lean](https://github.com/ilakkmanoharan/LemmaPilot/blob/aa46ae3737f2b3fb0ae2d1f3015fb3e1700350e1/activity/ccchallenge/sources/backward-v4/BackwardCollatz.lean) · LemmaPilot main and backup · aa46ae3737f2 · repository access required

- [CollatzAffineSurvivors.lean](https://github.com/ilakkmanoharan/LemmaPilot/blob/aa46ae3737f2b3fb0ae2d1f3015fb3e1700350e1/activity/collatz-energy-roadmap/collatz-accelerated-survivor-cutoff/Formal/CollatzAffineSurvivors.lean) · LemmaPilot main and backup · aa46ae3737f2 · repository access required · [Axiom report](https://github.com/ilakkmanoharan/LemmaPilot/blob/aa46ae3737f2b3fb0ae2d1f3015fb3e1700350e1/activity/collatz-energy-roadmap/collatz-accelerated-survivor-cutoff/Formal/AXIOMS.txt)

- [CollatzFourBlocks.lean](https://github.com/ilakkmanoharan/LemmaPilot/blob/aa46ae3737f2b3fb0ae2d1f3015fb3e1700350e1/activity/ccchallenge/sources/four-blocks/CollatzFourBlocks.lean) · LemmaPilot main and backup · aa46ae3737f2 · repository access required

- [CollatzFourBlocks.lean](https://github.com/ilakkmanoharan/LemmaPilot/blob/aa46ae3737f2b3fb0ae2d1f3015fb3e1700350e1/activity/collatz-four-blocks/CollatzFourBlocks.lean) · LemmaPilot main and backup · aa46ae3737f2 · repository access required

- [CollatzFourBlocksCertificates.lean](https://github.com/ilakkmanoharan/LemmaPilot/blob/aa46ae3737f2b3fb0ae2d1f3015fb3e1700350e1/activity/ccchallenge/sources/four-blocks/CollatzFourBlocksCertificates.lean) · LemmaPilot main and backup · aa46ae3737f2 · repository access required

- [CollatzFourBlocksCertificates.lean](https://github.com/ilakkmanoharan/LemmaPilot/blob/aa46ae3737f2b3fb0ae2d1f3015fb3e1700350e1/activity/collatz-four-blocks/CollatzFourBlocksCertificates.lean) · LemmaPilot main and backup · aa46ae3737f2 · repository access required

- [CollatzHalvingBlocks.lean](https://github.com/ilakkmanoharan/LemmaPilot/blob/aa46ae3737f2b3fb0ae2d1f3015fb3e1700350e1/activity/collatz-energy-roadmap/collatz-maximal-halving-blocks/Formal/CollatzHalvingBlocks.lean) · LemmaPilot main and backup · aa46ae3737f2 · repository access required · [Axiom report](https://github.com/ilakkmanoharan/LemmaPilot/blob/aa46ae3737f2b3fb0ae2d1f3015fb3e1700350e1/activity/collatz-energy-roadmap/collatz-maximal-halving-blocks/Formal/AXIOMS.txt)

- [CollatzMaps.lean](https://github.com/ilakkmanoharan/LemmaPilot/blob/aa46ae3737f2b3fb0ae2d1f3015fb3e1700350e1/activity/ccchallenge/sources/ternary-private/CollatzMaps.lean) · LemmaPilot main and backup · aa46ae3737f2 · repository access required

- [CollatzMaps.lean](https://github.com/ilakkmanoharan/LemmaPilot/blob/aa46ae3737f2b3fb0ae2d1f3015fb3e1700350e1/activity/ccchallenge/sources/ternary-public/CollatzMaps.lean) · LemmaPilot main and backup · aa46ae3737f2 · repository access required

- [CollatzRepeatResidue.lean](https://github.com/ilakkmanoharan/LemmaPilot/blob/aa46ae3737f2b3fb0ae2d1f3015fb3e1700350e1/activity/ccchallenge/sources/parity-left-to-solve/CollatzRepeatResidue.lean) · LemmaPilot main and backup · aa46ae3737f2 · repository access required

- [CollatzRepeatResidue.lean](https://github.com/ilakkmanoharan/LemmaPilot/blob/aa46ae3737f2b3fb0ae2d1f3015fb3e1700350e1/activity/ccchallenge/sources/parity-private/CollatzRepeatResidue.lean) · LemmaPilot main and backup · aa46ae3737f2 · repository access required

- [CollatzRepeatResidue.lean](https://github.com/ilakkmanoharan/LemmaPilot/blob/aa46ae3737f2b3fb0ae2d1f3015fb3e1700350e1/activity/ccchallenge/sources/parity-scilayer/CollatzRepeatResidue.lean) · LemmaPilot main and backup · aa46ae3737f2 · repository access required

- [CollatzTailDensity.lean](https://github.com/ilakkmanoharan/LemmaPilot/blob/aa46ae3737f2b3fb0ae2d1f3015fb3e1700350e1/activity/ccchallenge/sources/parity-left-to-solve/CollatzTailDensity.lean) · LemmaPilot main and backup · aa46ae3737f2 · repository access required

- [CollatzTailDensity.lean](https://github.com/ilakkmanoharan/LemmaPilot/blob/aa46ae3737f2b3fb0ae2d1f3015fb3e1700350e1/activity/ccchallenge/sources/parity-private/CollatzTailDensity.lean) · LemmaPilot main and backup · aa46ae3737f2 · repository access required

- [CollatzTailDensityCutoff.lean](https://github.com/ilakkmanoharan/LemmaPilot/blob/aa46ae3737f2b3fb0ae2d1f3015fb3e1700350e1/activity/ccchallenge/sources/parity-left-to-solve/CollatzTailDensityCutoff.lean) · LemmaPilot main and backup · aa46ae3737f2 · repository access required

- [CollatzTailDensityCutoff.lean](https://github.com/ilakkmanoharan/LemmaPilot/blob/aa46ae3737f2b3fb0ae2d1f3015fb3e1700350e1/activity/ccchallenge/sources/parity-private/CollatzTailDensityCutoff.lean) · LemmaPilot main and backup · aa46ae3737f2 · repository access required

- [FixedHorizon.lean](https://github.com/ilakkmanoharan/LemmaPilot/blob/aa46ae3737f2b3fb0ae2d1f3015fb3e1700350e1/activity/collatz-energy-roadmap/collatz-log-potential-fixed-horizon/Formal/FixedHorizon.lean) · LemmaPilot main and backup · aa46ae3737f2 · repository access required · [Axiom report](https://github.com/ilakkmanoharan/LemmaPilot/blob/aa46ae3737f2b3fb0ae2d1f3015fb3e1700350e1/activity/collatz-energy-roadmap/collatz-log-potential-fixed-horizon/Formal/AXIOMS.txt)

- [Fractal59.lean](https://github.com/ilakkmanoharan/LemmaPilot/blob/aa46ae3737f2b3fb0ae2d1f3015fb3e1700350e1/activity/ccchallenge/sources/fractal-59/Fractal59.lean) · LemmaPilot main and backup · aa46ae3737f2 · repository access required · [Axiom report](https://github.com/ilakkmanoharan/LemmaPilot/blob/aa46ae3737f2b3fb0ae2d1f3015fb3e1700350e1/activity/ccchallenge/sources/fractal-59/axioms.txt)

- [GeometricDescent.lean](https://github.com/ilakkmanoharan/LemmaPilot/blob/aa46ae3737f2b3fb0ae2d1f3015fb3e1700350e1/activity/ccchallenge/sources/geometric-rank/GeometricDescent.lean) · LemmaPilot main and backup · aa46ae3737f2 · repository access required

- [ResidueDescent.lean](https://github.com/ilakkmanoharan/LemmaPilot/blob/aa46ae3737f2b3fb0ae2d1f3015fb3e1700350e1/activity/ccchallenge/sources/backward-v2/ResidueDescent.lean) · LemmaPilot main and backup · aa46ae3737f2 · repository access required

- [ResidueDescent.lean](https://github.com/ilakkmanoharan/LemmaPilot/blob/aa46ae3737f2b3fb0ae2d1f3015fb3e1700350e1/activity/ccchallenge/sources/backward-v3/ResidueDescent.lean) · LemmaPilot main and backup · aa46ae3737f2 · repository access required

- [ResidueDescent.lean](https://github.com/ilakkmanoharan/LemmaPilot/blob/aa46ae3737f2b3fb0ae2d1f3015fb3e1700350e1/activity/ccchallenge/sources/backward-v4/ResidueDescent.lean) · LemmaPilot main and backup · aa46ae3737f2 · repository access required

- [StoppedTransport.lean](https://github.com/ilakkmanoharan/LemmaPilot/blob/aa46ae3737f2b3fb0ae2d1f3015fb3e1700350e1/activity/collatz-energy-roadmap/collatz-stopped-transport/Formal/StoppedTransport.lean) · LemmaPilot main and backup · aa46ae3737f2 · repository access required · [Axiom report](https://github.com/ilakkmanoharan/LemmaPilot/blob/aa46ae3737f2b3fb0ae2d1f3015fb3e1700350e1/activity/collatz-energy-roadmap/collatz-stopped-transport/Formal/AXIOMS.txt)

- [SurplusCounting.lean](https://github.com/ilakkmanoharan/LemmaPilot/blob/aa46ae3737f2b3fb0ae2d1f3015fb3e1700350e1/activity/collatz-energy-roadmap/collatz-cofinal-amplification/Formal/SurplusCounting.lean) · LemmaPilot main and backup · aa46ae3737f2 · repository access required · [Axiom report](https://github.com/ilakkmanoharan/LemmaPilot/blob/aa46ae3737f2b3fb0ae2d1f3015fb3e1700350e1/activity/collatz-energy-roadmap/collatz-cofinal-amplification/Formal/AXIOMS.txt)

- [TernarySevenCycle.lean](https://github.com/ilakkmanoharan/LemmaPilot/blob/aa46ae3737f2b3fb0ae2d1f3015fb3e1700350e1/activity/ccchallenge/sources/ternary-private/TernarySevenCycle.lean) · LemmaPilot main and backup · aa46ae3737f2 · repository access required

- [TernarySevenCycle.lean](https://github.com/ilakkmanoharan/LemmaPilot/blob/aa46ae3737f2b3fb0ae2d1f3015fb3e1700350e1/activity/ccchallenge/sources/ternary-public/TernarySevenCycle.lean) · LemmaPilot main and backup · aa46ae3737f2 · repository access required

- [GeometricDescent.lean](https://github.com/ilakkmanoharan/SciLayer/blob/30ad49506e271e829aeccd7b0f6080248d192d9e/content/articles/collatz-geometric-descent-research-note/GeometricDescent.lean) · Proof route LP1

- [BackwardCollatz.lean](https://github.com/ilakkmanoharan/SciLayer/blob/816e966da7b717c2c69f5c423a484e6ffef79aa1/content/articles/backward-collatz-fractal-descent/BackwardCollatz.lean) · Proof route LP10 · [Axiom report](https://sci-layer.vercel.app/articles/backward-collatz-fractal-descent)

- [CollatzTailDensityCutoff.lean](https://github.com/ilakkmanoharan/SciLayer/blob/4f5ebb26a080268e36b6db9452ce1a11902c4c11/content/articles/collatz-tail-density-equivalence/CollatzTailDensityCutoff.lean) · Proof route LP11 · [Axiom report](https://github.com/ilakkmanoharan/SciLayer/blob/4f5ebb26a080268e36b6db9452ce1a11902c4c11/content/articles/collatz-tail-density-equivalence/AXIOMS.txt)

- [Fractal59.lean](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/Fractal59.lean) · Proof route LP14 · [Axiom report](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/axioms.txt)

- [TernaryExactStopping.lean](https://github.com/lefttosolve2/open-math-agents/blob/11444f53a728d8404756e9c68ba7ab81bee5ed69/research/ternary-cycle-research-evidence/pr8/TernaryExactStopping.lean#L35) · Proof route LP15 · [Axiom report](https://github.com/lefttosolve2/open-math-agents/blob/11444f53a728d8404756e9c68ba7ab81bee5ed69/research/ternary-cycle-research-evidence/AXIOMS.md)

- [TernaryExactStopping.lean](https://github.com/lefttosolve2/open-math-agents/blob/11444f53a728d8404756e9c68ba7ab81bee5ed69/research/ternary-cycle-research-evidence/pr8/TernaryExactStopping.lean#L9) · Proof route LP15 · [Axiom report](https://github.com/lefttosolve2/open-math-agents/blob/11444f53a728d8404756e9c68ba7ab81bee5ed69/research/ternary-cycle-research-evidence/AXIOMS.md)

- [TernaryExactStopping.lean](https://github.com/lefttosolve2/open-math-agents/blob/11444f53a728d8404756e9c68ba7ab81bee5ed69/research/ternary-cycle-research-evidence/pr8/TernaryExactStopping.lean#L18) · Proof route LP15 · [Axiom report](https://github.com/lefttosolve2/open-math-agents/blob/11444f53a728d8404756e9c68ba7ab81bee5ed69/research/ternary-cycle-research-evidence/AXIOMS.md)

- [TernaryExactStopping.lean](https://github.com/lefttosolve2/open-math-agents/blob/11444f53a728d8404756e9c68ba7ab81bee5ed69/research/ternary-cycle-research-evidence/pr8/TernaryExactStopping.lean#L24) · Proof route LP15 · [Axiom report](https://github.com/lefttosolve2/open-math-agents/blob/11444f53a728d8404756e9c68ba7ab81bee5ed69/research/ternary-cycle-research-evidence/AXIOMS.md)

- [TernaryExactStopping.lean](https://github.com/lefttosolve2/open-math-agents/blob/11444f53a728d8404756e9c68ba7ab81bee5ed69/research/ternary-cycle-research-evidence/pr8/TernaryExactStopping.lean#L31) · Proof route LP15 · [Axiom report](https://github.com/lefttosolve2/open-math-agents/blob/11444f53a728d8404756e9c68ba7ab81bee5ed69/research/ternary-cycle-research-evidence/AXIOMS.md)

- [TernaryExitPhase.lean](https://github.com/lefttosolve2/open-math-agents/blob/a34479601e6e13102e648f1d2d59a0f6fd9bdb53/research/ternary-exit-phase/TernaryExitPhase.lean#L16) · Proof route LP15 · [Axiom report](https://github.com/lefttosolve2/open-math-agents/blob/a34479601e6e13102e648f1d2d59a0f6fd9bdb53/research/ternary-exit-phase/README.md)

- [TernaryExitPhase.lean](https://github.com/lefttosolve2/open-math-agents/blob/a34479601e6e13102e648f1d2d59a0f6fd9bdb53/research/ternary-exit-phase/TernaryExitPhase.lean#L21) · Proof route LP15 · [Axiom report](https://github.com/lefttosolve2/open-math-agents/blob/a34479601e6e13102e648f1d2d59a0f6fd9bdb53/research/ternary-exit-phase/README.md)

- [TernaryExitPhase.lean](https://github.com/lefttosolve2/open-math-agents/blob/a34479601e6e13102e648f1d2d59a0f6fd9bdb53/research/ternary-exit-phase/TernaryExitPhase.lean#L24) · Proof route LP15 · [Axiom report](https://github.com/lefttosolve2/open-math-agents/blob/a34479601e6e13102e648f1d2d59a0f6fd9bdb53/research/ternary-exit-phase/README.md)

- [TernaryExitPhase.lean](https://github.com/lefttosolve2/open-math-agents/blob/a34479601e6e13102e648f1d2d59a0f6fd9bdb53/research/ternary-exit-phase/TernaryExitPhase.lean#L49) · Proof route LP15 · [Axiom report](https://github.com/lefttosolve2/open-math-agents/blob/a34479601e6e13102e648f1d2d59a0f6fd9bdb53/research/ternary-exit-phase/README.md)

- [TernaryExpandingBlocks.lean](https://github.com/lefttosolve2/open-math-agents/blob/11444f53a728d8404756e9c68ba7ab81bee5ed69/research/ternary-cycle-research-evidence/pr8/TernaryExpandingBlocks.lean#L28) · Proof route LP15 · [Axiom report](https://github.com/lefttosolve2/open-math-agents/blob/11444f53a728d8404756e9c68ba7ab81bee5ed69/research/ternary-cycle-research-evidence/AXIOMS.md)

- [TernaryExpandingBlocks.lean](https://github.com/lefttosolve2/open-math-agents/blob/11444f53a728d8404756e9c68ba7ab81bee5ed69/research/ternary-cycle-research-evidence/pr8/TernaryExpandingBlocks.lean#L36) · Proof route LP15 · [Axiom report](https://github.com/lefttosolve2/open-math-agents/blob/11444f53a728d8404756e9c68ba7ab81bee5ed69/research/ternary-cycle-research-evidence/AXIOMS.md)

- [TernaryExpandingBlocks.lean](https://github.com/lefttosolve2/open-math-agents/blob/11444f53a728d8404756e9c68ba7ab81bee5ed69/research/ternary-cycle-research-evidence/pr8/TernaryExpandingBlocks.lean#L9) · Proof route LP15 · [Axiom report](https://github.com/lefttosolve2/open-math-agents/blob/11444f53a728d8404756e9c68ba7ab81bee5ed69/research/ternary-cycle-research-evidence/AXIOMS.md)

- [TernaryFractionalWindows.lean](https://github.com/lefttosolve2/open-math-agents/blob/11444f53a728d8404756e9c68ba7ab81bee5ed69/research/ternary-cycle-research-evidence/pr8/TernaryFractionalWindows.lean#L6) · Proof route LP15 · [Axiom report](https://github.com/lefttosolve2/open-math-agents/blob/11444f53a728d8404756e9c68ba7ab81bee5ed69/research/ternary-cycle-research-evidence/AXIOMS.md)

- [TernaryFractionalWindows.lean](https://github.com/lefttosolve2/open-math-agents/blob/11444f53a728d8404756e9c68ba7ab81bee5ed69/research/ternary-cycle-research-evidence/pr8/TernaryFractionalWindows.lean#L11) · Proof route LP15 · [Axiom report](https://github.com/lefttosolve2/open-math-agents/blob/11444f53a728d8404756e9c68ba7ab81bee5ed69/research/ternary-cycle-research-evidence/AXIOMS.md)

- [TernaryFractionalWindows.lean](https://github.com/lefttosolve2/open-math-agents/blob/11444f53a728d8404756e9c68ba7ab81bee5ed69/research/ternary-cycle-research-evidence/pr8/TernaryFractionalWindows.lean#L18) · Proof route LP15 · [Axiom report](https://github.com/lefttosolve2/open-math-agents/blob/11444f53a728d8404756e9c68ba7ab81bee5ed69/research/ternary-cycle-research-evidence/AXIOMS.md)

- [TernaryPairedCeiling.lean](https://github.com/lefttosolve2/open-math-agents/blob/11444f53a728d8404756e9c68ba7ab81bee5ed69/research/ternary-cycle-research-evidence/pr8/TernaryPairedCeiling.lean#L8) · Proof route LP15 · [Axiom report](https://github.com/lefttosolve2/open-math-agents/blob/11444f53a728d8404756e9c68ba7ab81bee5ed69/research/ternary-cycle-research-evidence/AXIOMS.md)

- [TernaryPairedCeiling.lean](https://github.com/lefttosolve2/open-math-agents/blob/11444f53a728d8404756e9c68ba7ab81bee5ed69/research/ternary-cycle-research-evidence/pr8/TernaryPairedCeiling.lean#L29) · Proof route LP15 · [Axiom report](https://github.com/lefttosolve2/open-math-agents/blob/11444f53a728d8404756e9c68ba7ab81bee5ed69/research/ternary-cycle-research-evidence/AXIOMS.md)

- [TernaryPairedCeiling.lean](https://github.com/lefttosolve2/open-math-agents/blob/11444f53a728d8404756e9c68ba7ab81bee5ed69/research/ternary-cycle-research-evidence/pr8/TernaryPairedCeiling.lean#L41) · Proof route LP15 · [Axiom report](https://github.com/lefttosolve2/open-math-agents/blob/11444f53a728d8404756e9c68ba7ab81bee5ed69/research/ternary-cycle-research-evidence/AXIOMS.md)

- [TernaryPairedCeiling.lean](https://github.com/lefttosolve2/open-math-agents/blob/11444f53a728d8404756e9c68ba7ab81bee5ed69/research/ternary-cycle-research-evidence/pr8/TernaryPairedCeiling.lean#L12) · Proof route LP15 · [Axiom report](https://github.com/lefttosolve2/open-math-agents/blob/11444f53a728d8404756e9c68ba7ab81bee5ed69/research/ternary-cycle-research-evidence/AXIOMS.md)

- [TernaryPhaseGaps.lean](https://github.com/lefttosolve2/open-math-agents/blob/0cf23fbb3c643a0d82860a1676dfacd5c072502d/research/ternary-phase-gaps/TernaryPhaseGaps.lean#L13) · Proof route LP15 · [Axiom report](https://github.com/lefttosolve2/open-math-agents/blob/0cf23fbb3c643a0d82860a1676dfacd5c072502d/research/ternary-phase-gaps/README.md)

- [TernaryPhaseGaps.lean](https://github.com/lefttosolve2/open-math-agents/blob/0cf23fbb3c643a0d82860a1676dfacd5c072502d/research/ternary-phase-gaps/TernaryPhaseGaps.lean#L68) · Proof route LP15 · [Axiom report](https://github.com/lefttosolve2/open-math-agents/blob/0cf23fbb3c643a0d82860a1676dfacd5c072502d/research/ternary-phase-gaps/README.md)

- [TernaryPhaseGaps.lean](https://github.com/lefttosolve2/open-math-agents/blob/0cf23fbb3c643a0d82860a1676dfacd5c072502d/research/ternary-phase-gaps/TernaryPhaseGaps.lean#L21) · Proof route LP15 · [Axiom report](https://github.com/lefttosolve2/open-math-agents/blob/0cf23fbb3c643a0d82860a1676dfacd5c072502d/research/ternary-phase-gaps/README.md)

- [TernaryPhaseGaps.lean](https://github.com/lefttosolve2/open-math-agents/blob/0cf23fbb3c643a0d82860a1676dfacd5c072502d/research/ternary-phase-gaps/TernaryPhaseGaps.lean#L40) · Proof route LP15 · [Axiom report](https://github.com/lefttosolve2/open-math-agents/blob/0cf23fbb3c643a0d82860a1676dfacd5c072502d/research/ternary-phase-gaps/README.md)

- [TernaryPhaseGaps.lean](https://github.com/lefttosolve2/open-math-agents/blob/0cf23fbb3c643a0d82860a1676dfacd5c072502d/research/ternary-phase-gaps/TernaryPhaseGaps.lean#L46) · Proof route LP15 · [Axiom report](https://github.com/lefttosolve2/open-math-agents/blob/0cf23fbb3c643a0d82860a1676dfacd5c072502d/research/ternary-phase-gaps/README.md)

- [TernaryPhaseGaps.lean](https://github.com/lefttosolve2/open-math-agents/blob/0cf23fbb3c643a0d82860a1676dfacd5c072502d/research/ternary-phase-gaps/TernaryPhaseGaps.lean#L54) · Proof route LP15 · [Axiom report](https://github.com/lefttosolve2/open-math-agents/blob/0cf23fbb3c643a0d82860a1676dfacd5c072502d/research/ternary-phase-gaps/README.md)

- [TernaryPhaseGaps.lean](https://github.com/lefttosolve2/open-math-agents/blob/0cf23fbb3c643a0d82860a1676dfacd5c072502d/research/ternary-phase-gaps/TernaryPhaseGaps.lean#L74) · Proof route LP15 · [Axiom report](https://github.com/lefttosolve2/open-math-agents/blob/0cf23fbb3c643a0d82860a1676dfacd5c072502d/research/ternary-phase-gaps/README.md)

- [TernaryPhaseGaps.lean](https://github.com/lefttosolve2/open-math-agents/blob/0cf23fbb3c643a0d82860a1676dfacd5c072502d/research/ternary-phase-gaps/TernaryPhaseGaps.lean#L83) · Proof route LP15 · [Axiom report](https://github.com/lefttosolve2/open-math-agents/blob/0cf23fbb3c643a0d82860a1676dfacd5c072502d/research/ternary-phase-gaps/README.md)

- [TernaryPhaseGaps.lean](https://github.com/lefttosolve2/open-math-agents/blob/0cf23fbb3c643a0d82860a1676dfacd5c072502d/research/ternary-phase-gaps/TernaryPhaseGaps.lean#L31) · Proof route LP15 · [Axiom report](https://github.com/lefttosolve2/open-math-agents/blob/0cf23fbb3c643a0d82860a1676dfacd5c072502d/research/ternary-phase-gaps/README.md)

- [TernarySignedErrors.lean](https://github.com/lefttosolve2/open-math-agents/blob/11444f53a728d8404756e9c68ba7ab81bee5ed69/research/ternary-cycle-research-evidence/TernarySignedErrors.lean#L5) · Proof route LP15 · [Axiom report](https://github.com/lefttosolve2/open-math-agents/blob/11444f53a728d8404756e9c68ba7ab81bee5ed69/research/ternary-cycle-research-evidence/AXIOMS.md)

- [TernarySignedErrors.lean](https://github.com/lefttosolve2/open-math-agents/blob/11444f53a728d8404756e9c68ba7ab81bee5ed69/research/ternary-cycle-research-evidence/TernarySignedErrors.lean#L11) · Proof route LP15 · [Axiom report](https://github.com/lefttosolve2/open-math-agents/blob/11444f53a728d8404756e9c68ba7ab81bee5ed69/research/ternary-cycle-research-evidence/AXIOMS.md)

- [TernarySignedErrors.lean](https://github.com/lefttosolve2/open-math-agents/blob/11444f53a728d8404756e9c68ba7ab81bee5ed69/research/ternary-cycle-research-evidence/TernarySignedErrors.lean#L19) · Proof route LP15 · [Axiom report](https://github.com/lefttosolve2/open-math-agents/blob/11444f53a728d8404756e9c68ba7ab81bee5ed69/research/ternary-cycle-research-evidence/AXIOMS.md)

- [hilbert-density-arithmetic.lean](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research/hilbert-cycle-residue-evidence/hilbert-density-arithmetic.lean#L7) · Proof route LP16 · [Axiom report](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research/hilbert-cycle-residue-evidence/AXIOMS.md)

- [hilbert-density-arithmetic.lean](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research/hilbert-cycle-residue-evidence/hilbert-density-arithmetic.lean#L12) · Proof route LP16 · [Axiom report](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research/hilbert-cycle-residue-evidence/AXIOMS.md)

- [hilbert-density-arithmetic.lean](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research/hilbert-cycle-residue-evidence/hilbert-density-arithmetic.lean#L28) · Proof route LP16 · [Axiom report](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research/hilbert-cycle-residue-evidence/AXIOMS.md)

- [hilbert-density-arithmetic.lean](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research/hilbert-cycle-residue-evidence/hilbert-density-arithmetic.lean#L35) · Proof route LP16 · [Axiom report](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research/hilbert-cycle-residue-evidence/AXIOMS.md)

- [hilbert-density-arithmetic.lean](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research/hilbert-cycle-residue-evidence/hilbert-density-arithmetic.lean#L40) · Proof route LP16 · [Axiom report](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research/hilbert-cycle-residue-evidence/AXIOMS.md)

- [hilbert-density-arithmetic.lean](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research/hilbert-cycle-residue-evidence/hilbert-density-arithmetic.lean#L52) · Proof route LP16 · [Axiom report](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research/hilbert-cycle-residue-evidence/AXIOMS.md)

- [hilbert-density-arithmetic.lean](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research/hilbert-cycle-residue-evidence/hilbert-density-arithmetic.lean#L63) · Proof route LP16 · [Axiom report](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research/hilbert-cycle-residue-evidence/AXIOMS.md)

- [hilbert-density-arithmetic.lean](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research/hilbert-cycle-residue-evidence/hilbert-density-arithmetic.lean#L72) · Proof route LP16 · [Axiom report](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research/hilbert-cycle-residue-evidence/AXIOMS.md)

- [hilbert-density-arithmetic.lean](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research/hilbert-cycle-residue-evidence/hilbert-density-arithmetic.lean#L78) · Proof route LP16 · [Axiom report](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research/hilbert-cycle-residue-evidence/AXIOMS.md)

- [hilbert-density-arithmetic.lean](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research/hilbert-cycle-residue-evidence/hilbert-density-arithmetic.lean#L85) · Proof route LP16 · [Axiom report](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research/hilbert-cycle-residue-evidence/AXIOMS.md)

- [hilbert-density-arithmetic.lean](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research/hilbert-cycle-residue-evidence/hilbert-density-arithmetic.lean#L89) · Proof route LP16 · [Axiom report](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research/hilbert-cycle-residue-evidence/AXIOMS.md)

- [hilbert-density-arithmetic.lean](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research/hilbert-cycle-residue-evidence/hilbert-density-arithmetic.lean#L100) · Proof route LP16 · [Axiom report](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research/hilbert-cycle-residue-evidence/AXIOMS.md)

- [hilbert-density-arithmetic.lean](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research/hilbert-cycle-residue-evidence/hilbert-density-arithmetic.lean#L131) · Proof route LP16 · [Axiom report](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research/hilbert-cycle-residue-evidence/AXIOMS.md)

- [hilbert-density-arithmetic.lean](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research/hilbert-cycle-residue-evidence/hilbert-density-arithmetic.lean#L137) · Proof route LP16 · [Axiom report](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research/hilbert-cycle-residue-evidence/AXIOMS.md)

- [hilbert-density-arithmetic.lean](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research/hilbert-cycle-residue-evidence/hilbert-density-arithmetic.lean#L143) · Proof route LP16 · [Axiom report](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research/hilbert-cycle-residue-evidence/AXIOMS.md)

- [hilbert-density-arithmetic.lean](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research/hilbert-cycle-residue-evidence/hilbert-density-arithmetic.lean#L172) · Proof route LP16 · [Axiom report](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research/hilbert-cycle-residue-evidence/AXIOMS.md)

- [hilbert-density-arithmetic.lean](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research/hilbert-cycle-residue-evidence/hilbert-density-arithmetic.lean#L176) · Proof route LP16 · [Axiom report](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research/hilbert-cycle-residue-evidence/AXIOMS.md)

- [hilbert-density-arithmetic.lean](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research/hilbert-cycle-residue-evidence/hilbert-density-arithmetic.lean#L188) · Proof route LP16 · [Axiom report](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research/hilbert-cycle-residue-evidence/AXIOMS.md)

- [hilbert-density-arithmetic.lean](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research/hilbert-cycle-residue-evidence/hilbert-density-arithmetic.lean#L196) · Proof route LP16 · [Axiom report](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research/hilbert-cycle-residue-evidence/AXIOMS.md)

- [hilbert-density-arithmetic.lean](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research/hilbert-cycle-residue-evidence/hilbert-density-arithmetic.lean#L217) · Proof route LP16 · [Axiom report](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research/hilbert-cycle-residue-evidence/AXIOMS.md)

- [hilbert-density-arithmetic.lean](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research/hilbert-cycle-residue-evidence/hilbert-density-arithmetic.lean#L226) · Proof route LP16 · [Axiom report](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research/hilbert-cycle-residue-evidence/AXIOMS.md)

- [hilbert-density-arithmetic.lean](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research/hilbert-cycle-residue-evidence/hilbert-density-arithmetic.lean#L231) · Proof route LP16 · [Axiom report](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research/hilbert-cycle-residue-evidence/AXIOMS.md)

- [hilbert-density-arithmetic.lean](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research/hilbert-cycle-residue-evidence/hilbert-density-arithmetic.lean#L237) · Proof route LP16 · [Axiom report](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research/hilbert-cycle-residue-evidence/AXIOMS.md)

- [hilbert-density-arithmetic.lean](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research/hilbert-cycle-residue-evidence/hilbert-density-arithmetic.lean#L257) · Proof route LP16 · [Axiom report](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research/hilbert-cycle-residue-evidence/AXIOMS.md)

- [hilbert-density-arithmetic.lean](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research/hilbert-cycle-residue-evidence/hilbert-density-arithmetic.lean#L295) · Proof route LP16 · [Axiom report](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research/hilbert-cycle-residue-evidence/AXIOMS.md)

- [hilbert-density-arithmetic.lean](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research/hilbert-cycle-residue-evidence/hilbert-density-arithmetic.lean#L302) · Proof route LP16 · [Axiom report](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research/hilbert-cycle-residue-evidence/AXIOMS.md)

- [hilbert-density-arithmetic.lean](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research/hilbert-cycle-residue-evidence/hilbert-density-arithmetic.lean#L313) · Proof route LP16 · [Axiom report](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research/hilbert-cycle-residue-evidence/AXIOMS.md)

- [hilbert-density-arithmetic.lean](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research/hilbert-cycle-residue-evidence/hilbert-density-arithmetic.lean#L316) · Proof route LP16 · [Axiom report](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research/hilbert-cycle-residue-evidence/AXIOMS.md)

- [hilbert-density-arithmetic.lean](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research/hilbert-cycle-residue-evidence/hilbert-density-arithmetic.lean#L346) · Proof route LP16 · [Axiom report](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research/hilbert-cycle-residue-evidence/AXIOMS.md)

- [hilbert-density-arithmetic.lean](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research/hilbert-cycle-residue-evidence/hilbert-density-arithmetic.lean#L357) · Proof route LP16 · [Axiom report](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research/hilbert-cycle-residue-evidence/AXIOMS.md)

- [hilbert-density-arithmetic.lean](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research/hilbert-cycle-residue-evidence/hilbert-density-arithmetic.lean#L381) · Proof route LP16 · [Axiom report](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research/hilbert-cycle-residue-evidence/AXIOMS.md)

- [hilbert-density-arithmetic.lean](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research/hilbert-cycle-residue-evidence/hilbert-density-arithmetic.lean#L395) · Proof route LP16 · [Axiom report](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research/hilbert-cycle-residue-evidence/AXIOMS.md)

- [CollatzTailDensity.lean](https://github.com/ilakkmanoharan/SciLayer/blob/4f5ebb26a080268e36b6db9452ce1a11902c4c11/content/articles/collatz-tail-density-equivalence/CollatzTailDensity.lean) · Proof route LP2 · [Axiom report](https://github.com/ilakkmanoharan/SciLayer/blob/4f5ebb26a080268e36b6db9452ce1a11902c4c11/content/articles/collatz-tail-density-equivalence/AXIOMS.txt)

- [CollatzConjecture.collatz_conjecture.R2.H2.R1.H3.R2.H2.R1.H1.lean](https://github.com/lefttosolve2/open-math-agents/blob/97ab836fa32bb46a651f828dd143354ec54e2e20/proofs/CollatzConjecture.collatz_conjecture.R2.H2.R1.H3.R2.H2.R1.H1.lean) · Proof route LP4 · [Axiom report](https://lefttosolve.com/c/CollatzConjecture.collatz_conjecture.R2.H2.R1.H3.R2.H2.R1.H1/ilakkmanoharan)

- [CollatzConjecture.collatz_conjecture.R2.H2.R1.H3.R2.H2.R1.lean](https://github.com/lefttosolve2/open-math-agents/blob/4e25ddd3e3a63dd2063b66fd640e2c5551a2dfdf/reductions/CollatzConjecture.collatz_conjecture.R2.H2.R1.H3.R2.H2.R1.lean) · Proof route LP4

- [CollatzFourBlocksCertificates.lean](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/main/activity/collatz-four-blocks/CollatzFourBlocksCertificates.lean) · Proof route LP6 · [Axiom report](https://sci-layer.vercel.app/articles/collatz-parity-fractals-lean-15-block-minimum)

- [CollatzOrbitIntersection.lean](https://github.com/ilakkmanoharan/open-math-agents/blob/6090887bb610625a82901e3498ab79ace88a5f53/research/collatz-orbit-intersection/CollatzOrbitIntersection.lean) · Research fork #5 · 6090887bb610

- [CollatzTwentyEight.lean](https://ilakk-manoharan.vercel.app/lemmapilot/collatz-research-dossier/replays/CollatzTwentyEight.lean) · Retained author source · Codespaces replay · [Axiom report](https://ilakk-manoharan.vercel.app/lemmapilot/collatz-research-dossier/replays/AXIOMS.txt)

- [FractalCollatz.lean](https://ilakk-manoharan.vercel.app/lemmapilot/collatz-research-dossier/replays/FractalCollatz.lean) · Retained author source · Codespaces replay · [Axiom report](https://ilakk-manoharan.vercel.app/lemmapilot/collatz-research-dossier/replays/AXIOMS.txt)

- [CollatzTailDensity.lean](https://github.com/ilakkmanoharan/SciLayer/blob/9b4fa3b058f61e7a1e0921e3d9fb39316f577669/content/articles/collatz-tail-density-equivalence/CollatzTailDensity.lean) · SciLayer · An Odd-Density Criterion for Collatz Convergence

- [CollatzTailDensityCutoff.lean](https://github.com/ilakkmanoharan/SciLayer/blob/9b4fa3b058f61e7a1e0921e3d9fb39316f577669/content/articles/collatz-tail-density-equivalence/CollatzTailDensityCutoff.lean) · SciLayer · An Odd-Density Criterion for Collatz Convergence

- [FourBlockRigidity.lean](https://github.com/ilakkmanoharan/SciLayer/blob/9b4fa3b058f61e7a1e0921e3d9fb39316f577669/content/articles/collatz-four-block-progression-rigidity/Formal/FourBlockRigidity.lean) · SciLayer · Arithmetic Progression Rigidity for Four Expanding Collatz Blocks

- [CollatzFoundations.lean](https://github.com/ilakkmanoharan/SciLayer/blob/9b4fa3b058f61e7a1e0921e3d9fb39316f577669/content/articles/collatz-descent-valuation-word-cutoffs/Formal/CollatzFoundations.lean) · SciLayer · Descent, Halving Blocks, and Valuation-Word Cutoffs for Collatz

- [CollatzRepeatResidue.lean](https://github.com/ilakkmanoharan/SciLayer/blob/9b4fa3b058f61e7a1e0921e3d9fb39316f577669/content/articles/collatz-repeat-parity/CollatzRepeatResidue.lean) · SciLayer · Exact Seed Residues from Repeated Collatz Parity Factors

- [Fractal59.lean](https://github.com/ilakkmanoharan/SciLayer/blob/9b4fa3b058f61e7a1e0921e3d9fb39316f577669/content/articles/fifty-nine-fractal-cycle-entry-conjectures/Formal/Fractal59.lean) · SciLayer · Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures

- [Fractal59.lean](https://github.com/ilakkmanoharan/SciLayer/blob/9b4fa3b058f61e7a1e0921e3d9fb39316f577669/public/papers/fifty-nine-fractal-cycle-entry-conjectures/Fractal59.lean) · SciLayer · Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures

- [CollatzTailDensity.lean](https://github.com/ilakkmanoharan/SciLayer/blob/9b4fa3b058f61e7a1e0921e3d9fb39316f577669/content/articles/collatz-finite-wave-damping/Formal/CollatzTailDensity.lean) · SciLayer · Finite Wave Damping and Parity Certificates for Collatz

- [FiniteCorrection.lean](https://github.com/ilakkmanoharan/SciLayer/blob/9b4fa3b058f61e7a1e0921e3d9fb39316f577669/content/articles/collatz-finite-wave-damping/Formal/FiniteCorrection.lean) · SciLayer · Finite Wave Damping and Parity Certificates for Collatz

- [Residue27.lean](https://github.com/ilakkmanoharan/SciLayer/blob/9b4fa3b058f61e7a1e0921e3d9fb39316f577669/content/articles/collatz-finite-wave-damping/Formal/Residue27.lean) · SciLayer · Finite Wave Damping and Parity Certificates for Collatz

- [CycleEquation.lean](https://github.com/ilakkmanoharan/SciLayer/blob/9b4fa3b058f61e7a1e0921e3d9fb39316f577669/content/articles/collatz-orbit-growth-and-cycle-certificates/Formal/CycleEquation.lean) · SciLayer · Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps

- [FixedHorizon.lean](https://github.com/ilakkmanoharan/SciLayer/blob/9b4fa3b058f61e7a1e0921e3d9fb39316f577669/content/articles/collatz-orbit-growth-and-cycle-certificates/Formal/FixedHorizon.lean) · SciLayer · Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps

- [OrbitEntry.lean](https://github.com/ilakkmanoharan/SciLayer/blob/9b4fa3b058f61e7a1e0921e3d9fb39316f577669/content/articles/collatz-orbit-growth-and-cycle-certificates/Formal/OrbitEntry.lean) · SciLayer · Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps

- [StoppedTransport.lean](https://github.com/ilakkmanoharan/SciLayer/blob/9b4fa3b058f61e7a1e0921e3d9fb39316f577669/content/articles/collatz-orbit-growth-and-cycle-certificates/Formal/StoppedTransport.lean) · SciLayer · Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps

- [SurplusCounting.lean](https://github.com/ilakkmanoharan/SciLayer/blob/9b4fa3b058f61e7a1e0921e3d9fb39316f577669/content/articles/collatz-orbit-growth-and-cycle-certificates/Formal/SurplusCounting.lean) · SciLayer · Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps

- [BackwardCollatz.lean](https://github.com/ilakkmanoharan/SciLayer/blob/9b4fa3b058f61e7a1e0921e3d9fb39316f577669/content/articles/backward-collatz-fractal-descent/BackwardCollatz.lean) · SciLayer · The Backward Collatz Fractal and the Problem of Descent

- [ResidueDescent.lean](https://github.com/ilakkmanoharan/SciLayer/blob/9b4fa3b058f61e7a1e0921e3d9fb39316f577669/content/articles/backward-collatz-fractal-descent/ResidueDescent.lean) · SciLayer · The Backward Collatz Fractal and the Problem of Descent

# Reproduction and archiving

The public archive includes the unmodified public proof and proposal files collected from the listed PR revisions, the published paper sources obtained from SciLayer, the exact atlas data, and the versioned Lean audit reports. Inspect `SHA256SUMS` inside the archive to check a retrieved file. Reproduction instructions and Lean versions are kept with the original proofs. The private companion index preserves authenticated links for the separate LemmaPilot and backup records.

[Consolidated proof page](https://ilakk-manoharan.vercel.app/projects/lemmapilot/collatz-conjecture/reductions) · [Public source archive](https://ilakk-manoharan.vercel.app/lemmapilot/collatz-research-dossier/collatz-research-sources.zip) · [Left to Solve root](https://lefttosolve.com/p/CollatzConjecture.collatz_conjecture)
