# Affine Rigidity and Survivor Exclusions for the Hilbert Collatz-Type Map

**Ilakkuvaselvi Manoharan**  
Independent Researcher, Naperville, Illinois, USA  
[ORCID 0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416)

## Abstract

We study the Hilbert fractal-inspired residue-affine map and isolate orbits with seven growing steps per block. Their normalized return is a rational ceiling iteration restricted to three correction digits. A fixed rational affine map between two positive infinite trajectories must be the identity. Three time shifts of the same survivor cannot form an arithmetic progression, and four normalized starts in arithmetic progression that survive B transitions must have a common gap divisible by 65536^B. Subset-sum arguments give lower bounds on the seed of a hypothetical survivor and on the distance between two distinct survivors. Lean verifies the arithmetic supporting these results, as distinct from the paper-level deductions. Existence of a single fixed-seven survivor and universal entry into the designated Hilbert cycle remain open.

## 1. The map and the fixed-seven return

For n = 4q + r, the four branches in residue order are q, 5q + 3, 4q + 4, and 4q + 4. The designated cycle is 1 → 3 → 4 → 1. Write x = n + 7 = 4^k u with 4 not dividing u, and s = u mod 4. One block consists of k growing steps followed by one or two exit steps. Its shifted endpoint is (5^k u + 24 − s)/4. The growing portion multiplies x by 5/4 at each step. At its end, either the unshifted value is divisible by four, or one increasing exit step makes it divisible by four.

For consecutive blocks with k = 7, put P = 78125, Q = 65536, and x_i = 4^7 u_i. The recurrence is

```text
Q u_(i+1) = P u_i + d_i,     d_i = 24 − (u_i mod 4) ∈ {21,22,23}.
```

Conversely, an integer trajectory with this recurrence and these three possible digits has the required residue modulo four at every block. Thus it realizes the fixed-seven itinerary. In particular u_(i+1) = ceil(P u_i / Q) on the allowed inputs. With v_i = u_i + 1, it is equivalent to the floor iteration with (P v_i mod Q) in {12566,12567,12568}. The digit restriction places this map in the restricted rational-iteration setting discussed by [Dubickas and Mossinghoff](https://doi.org/10.1090/S0025-5718-09-02211-X) and [Andrieu, Eliahou, and Vivion](https://arxiv.org/abs/2510.11723).

## 2. Affine rigidity

Suppose two positive infinite normalized trajectories u and v satisfy m v_i = a u_i + b for all i, with a, m, b integers and m positive. Both trajectories strictly increase, so a is positive. Let d_i and e_i denote their digits. Substitution into the two recurrences gives

```text
m e_i = a d_i − (P − Q)b.
```

A positive infinite trajectory cannot have a constant digit d. If it did, z_i = (P − Q)u_i + d would be positive and satisfy Q z_(i+1) = P z_i. Then Q^B would divide z_0 for every B, by coprimality. Taking two distinct digits of u, the affine relation restricts a/m to 1/2, 1, or 2.

Write a/m = p/q in lowest terms. Integrality of the states makes the intercept c = qv_i − pu_i an integer, and the corrections satisfy q e_i = p d_i − (P − Q)c. The three possible slopes give |p d_i − q e_i| ≤ 25 < P − Q. Hence c = 0, and the digit range forces p = q = 1. The fixed affine map is the identity.

## 3. Arithmetic progressions

If three aligned trajectories have zero second difference at a transition, the next second difference multiplied by Q has absolute value at most 4. Thus the second difference stays zero. For four equally spaced starts, both adjacent second differences stay zero and all four correction digits must agree, since a nonconstant four-term integer progression cannot lie in {21,22,23}. Their common gap obeys the homogeneous return. If they survive B transitions, Q^B divides the starting gap. Four distinct equally spaced starts therefore cannot all survive forever.

Three distinct states of a single infinite survivor also cannot be equally spaced. Suppose u_a + u_(a+k) = 2u_(a+j) with 0 < j < k. Midpoint propagation makes the same relation hold at each later time. Writing λ = P/Q, the sequence u_i/λ^i converges to a positive limit by summing the bounded corrections. Dividing by the common growth factor gives 1 + λ^k = 2λ^j. Clearing denominators would force Q to divide P^k, which is impossible.

The constant-digit obstruction also has a direct four-start interpretation. If z is the homogeneous trajectory from Section 2, then u_i + j z_i for j = 0, 1, 2, 3 would all have correction d and start in a progression with positive gap z_0.

## 4. Seed and separation bounds

A finite certificate enumerates 2187 possible offset entries through seven normalized transitions, checks the modular inverse of P^7 modulo Q^7, and gives an original starting bound of 91026764661237658433659094595125241. It applies when seven seven-growth blocks are completed and the endpoint is divisible by 4^7.

For the stronger paper argument, consider equal-cardinality subsets of a finite window of an infinite survivor. If two have equal sums, their difference gives an integer relation F_0 = 0 with balanced coefficients in {−1,0,1}. The filtered recurrence has a bounded correction. For a window of 60000 states its absolute value is at most 60000, so the vanishing of F_i forces the vanishing of F_(i+1). The composed return expresses Q^r F_i as W u_i plus a bounded term, with W nonzero modulo Q because the leading coefficient of the relation is ±1. Indefinite vanishing would bound the strictly increasing orbit. Consequently all equal-cardinality subset sums are distinct.

The growth bound u_(i+1) + 1 ≤ (P/Q)(u_i + 1), with P/Q < 6/5, makes the number of possible cardinality-and-sum pairs smaller than the number of subsets when u_0 < 10^11989. Thus an infinite survivor has u_0 ≥ 10^11989. For two survivors the positive gap satisfies the same growth estimate and a recurrence with correction between −2 and 2. Repeating the argument with 30000 states keeps the filtered correction at most 60000 and gives normalized separation at least 10^5990. These two exponential conclusions use a paper-level counting deduction.

## 5. Formal evidence and remaining questions

Lean 4.33.1 in GitHub Codespaces checked the exact branch identities, finite-prefix certificate, four-start gap theorem, and the arithmetic underlying affine rigidity, midpoint exclusion, and pair separation. The 33 reported declaration dependencies are subsets of propext, Classical.choice, and Quot.sound. The package includes a pinned source, the per-declaration report, and reproduction instructions. There are no added axioms.

- [Pinned Lean source](https://github.com/ilakkmanoharan/open-math-agents/blob/91fb95b061ebf385d38da18c8a995c7cffe616c1/research/hilbert-cycle-residue-evidence/hilbert-density-arithmetic.lean)
- [Axiom report](https://github.com/ilakkmanoharan/open-math-agents/blob/91fb95b061ebf385d38da18c8a995c7cffe616c1/research/hilbert-cycle-residue-evidence/AXIOMS.md)
- [Left to Solve supporting research](https://github.com/lefttosolve2/open-math-agents/pull/251063) · [Hilbert cycle-entry proposal](https://github.com/lefttosolve2/open-math-agents/pull/242558)

These results exclude specific configurations of survivors. An individual infinite fixed-seven trajectory, varying-growth itineraries, and universal cycle entry remain open. For rational-base coding and multiplicity context, see [Akiyama, Frougny, and Sakarovitch](https://perso.telecom-paristech.fr/jsaka/PUB/Files/RBNS-rev.pdf) and [Bernstein and Lagarias](https://www.cambridge.org/core/journals/canadian-journal-of-mathematics/article/3x-1-conjugacy-map/6975BB4A8C46CF6842217043AAF9EC13).

OpenAI Codex assisted with mathematical exploration, Lean proof development, and drafting. The linked Lean artifacts give the scope of the kernel checks.
