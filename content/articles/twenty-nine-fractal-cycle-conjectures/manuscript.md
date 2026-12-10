# 29 Fractal Inspired Collatz Cycle Conjectures

Ilakkuvaselvi Manoharan
Independent Researcher, Naperville, Illinois, USA

[ORCID 0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416)

Research preprint · December 10, 2026

## Abstract

This paper consolidates 29 conjectures for residue-affine maps on the positive integers. Each conjecture asks whether every positive orbit enters a specified cycle. We give the complete rules and ordered cycles, link the original proposals, and describe separate checks for cycle existence, bounded-start orbit entry, and exclusion of competing short cycles. The first-descent formulation isolates the remaining arithmetic question. All 29 universal claims remain open.

## 1  Scope and conventions

The catalogue combines the eight conjectures in the earlier survey, three maps inspired by the pentaflake, Gosper curve and Menger sponge, twelve further maps, the Quadratic Koch and two revised maps, and three additional Cantor constructions. The eight-map survey reprises the ternary and seven-map publications. We count each exact rule once.

For each entry write n = mq + r with 0 ≤ r < m, and set T(n) = a[r]q + b[r]. Arrays start at residue zero. Earlier numerator-form offsets c[r] in T(n) = (a[r]n + c[r])/m are converted using b[r] = (a[r]r + c[r])/m. In the catalogue the last member of each ordered cycle maps back to its first member.

For each numbered entry i, Conjecture i states that for every integer n ≥ 1 there is an integer k ≥ 0 such that Tᵏ(n) belongs to the displayed cycle C. Once one cycle member is reached, every other member is reached. If 1 belongs to C, this is equivalent to universal hitting of 1. If 1 is absent, the cycle itself supplies counterexamples to hitting 1.

The displayed cycles have least periods from 3 to 13. Of the 29 cycles, 15 contain 1 and 14 omit it. The fractal labels describe the motivation for the residue counts. The precise dynamics depend on the coefficients.

## 2  Arithmetic checks and proof obligations

### Positivity and cycle certificates

In all catalogue entries, a[r] is positive, b[0] = 0 and b[r] is positive when r > 0. When r = 0, a positive seed has q ≥ 1. This proves that every map preserves the positive integers. For each cycle, substitute each listed element into its own residue branch and check the next element, including the closing edge. Distinct cycle elements give the stated least period.

### Affine return and finite period exclusion

Let c[r] = mb[r] − ra[r]. For a specified length-k residue word, the branch composition has the form (An + B)/D with D = mᵏ. Starting at (A, B, D) = (1, 0, 1), appending r replaces it by (a[r]A, a[r]B + c[r]D, mD). A periodic point for that word satisfies (D − A)n = B.

If D ≠ A, test the unique candidate for positivity and integrality, then replay every branch to enforce the specified residues and the return. If D = A and B ≠ 0 there is no candidate. When D = A and B = 0, the affine return is the identity and the residue constraints require separate analysis. This case must be considered because some catalogue multipliers share factors with m. Scanning all words up to depth L covers every positive cycle of least period at most L, irrespective of the sizes of its entries.

### Finite evidence and universal entry

The period cutoff in each entry is the cutoff reported for its source audit. Within that range the sources exclude positive cycles other than the designated cycle, if its period is within the range. The source reports also record cycle entry for starts 1 through 1,000,000 for each rule. The accompanying exact-integer checker independently replays the designated cycles and can repeat this finite orbit-entry test. Finite starting ranges and finite period cutoffs leave longer cycles and nonperiodic orbits open.

### A first descent criterion

Universal entry into C is equivalent to the following condition. For every n outside C, some iterate belongs to C or is strictly smaller than n. Necessity follows from entry. For sufficiency, take the least positive seed whose orbit avoids C. The criterion gives a smaller positive seed on the same orbit, whose forward orbit also avoids C, a contradiction.

For a fixed admissible word, strict descent at its end is the exact inequality (A − D)n + B < 0. The return equation and the descent inequality therefore use the same arithmetic data. Even a full short-period census leaves open the possibility of an orbit that never returns and never reaches the designated cycle.

## 3  Itinerary classes and a worked example

### Testing which starts realize a word

Let (Aⱼ, Bⱼ, Dⱼ) be the affine data for the first j letters of a proposed residue word, with Dⱼ = mʲ. A positive start n realizes the word precisely when each position j satisfies Aⱼn + Bⱼ ≡ Dⱼrⱼ (mod mDⱼ). Indeed, the j-th congruence says that the proposed j-th state is integral and has the specified residue. Induction then identifies each proposed state with the actual orbit. Every one of these linear congruences has an empty solution set or one residue class modulo a divisor of mDⱼ. Their intersection is therefore empty or a single residue class, which can be computed with the generalized Chinese remainder theorem.

If every branch multiplier is coprime to m, each admissible length-k class modulo mᵏ has m lifts modulo mᵏ⁺¹. Its next iterate on successive lifts differs by Aₖ, which is a unit modulo m. Hence every possible next residue appears exactly once among the lifts. This gives an exact arithmetic refinement tree for the relatively prime subfamily. With a nonunit multiplier, the successive next residues can repeat and some may never occur. The congruence test still applies.

### Hilbert curve example

For the Hilbert map (Conjecture 13), let x = n + 7 and write x = 4ᵏu with 4 not dividing u. Put s = u mod 4. Each step while x is divisible by 4 replaces x by 5x/4, so the first k such steps give y = 5ᵏu. Then y ≡ s (mod 4). If s = 3, the corresponding n is divisible by 4 and the next step divides n by 4. If s = 1 or 2, the corresponding n has residue 2 or 3. The next step sends n to y − 4 − s, which is divisible by 4, and the following step divides it by 4. Both cases give the same shifted block return x′ = (5ᵏu + 24 − s)/4.

The return rule folds each initial run of slope 5/4 and its next division into a single exact calculation. If every orbit outside the designated cycle eventually obtains a smaller state under these block returns or enters the cycle en route, the first-descent criterion proves Conjecture 13. A uniform bound on the number of growing steps within a block is impossible: the positive starts n = 4ᵏ − 7 realize exactly k initial growing steps for all k ≥ 2.

## 4  Ternary and early fractal rules

### 01  Ternary seven-cycle

- m = 3
- a = (1, 4, 4)
- b = (0, 4, 3)
- Cycle in orbit order (period 7): 4 → 8 → 11 → 15 → 5 → 7 → 12

[Left to Solve proposal #241198](https://github.com/lefttosolve2/open-math-agents/pull/241198)  ·  Source period cutoff 12  ·  Latest entry 278 steps from 919,758

### 02  Sierpiński triangle

- m = 3
- a = (1, 4, 1)
- b = (0, 4, 3)
- Cycle in orbit order (period 3): 4 → 8 → 5

[Left to Solve proposal #241598](https://github.com/lefttosolve2/open-math-agents/pull/241598)  ·  Source period cutoff 6  ·  Latest entry 47 steps from 610,165

### 03  Koch curve

- m = 4
- a = (1, 1, 7, 5)
- b = (0, 3, 4, 7)
- Cycle in orbit order (period 3): 3 → 7 → 12

[Left to Solve proposal #241599](https://github.com/lefttosolve2/open-math-agents/pull/241599)  ·  Source period cutoff 6  ·  Latest entry 120 steps from 912,634

### 04  Cantor dust

- m = 4
- a = (1, 1, 5, 5)
- b = (0, 2, 6, 8)
- Cycle in orbit order (period 9): 1 → 2 → 6 → 11 → 18 → 26 → 36 → 9 → 4

[Left to Solve proposal #241600](https://github.com/lefttosolve2/open-math-agents/pull/241600)  ·  Source period cutoff 6  ·  Latest entry 66 steps from 633,755

### 05  Vicsek fractal

- m = 5
- a = (1, 7, 8, 9, 1)
- b = (0, 6, 9, 8, 5)
- Cycle in orbit order (period 13): 1 → 6 → 13 → 26 → 41 → 62 → 105 → 21 → 34 → 11 → 20 → 4 → 5

[Left to Solve proposal #241601](https://github.com/lefttosolve2/open-math-agents/pull/241601)  ·  Source period cutoff 6  ·  Latest entry 159 steps from 982,716

### 06  Hexaflake

- m = 7
- a = (1, 11, 1, 2, 8, 8, 5)
- b = (0, 2, 6, 5, 12, 6, 9)
- Cycle in orbit order (period 5): 1 → 2 → 6 → 9 → 7

[Left to Solve proposal #241603](https://github.com/lefttosolve2/open-math-agents/pull/241603)  ·  Source period cutoff 6  ·  Latest entry 64 steps from 960,453

## 5  Carpet and product rules and three further maps

### 07  Sierpiński carpet

- m = 8
- a = (1, 3, 1, 1, 11, 9, 5, 5)
- b = (0, 7, 5, 7, 6, 6, 8, 5)
- Cycle in orbit order (period 5): 1 → 7 → 5 → 6 → 8

[Left to Solve proposal #241604](https://github.com/lefttosolve2/open-math-agents/pull/241604)  ·  Source period cutoff 6  ·  Latest entry 39 steps from 698,204

### 08  Three-of-four Cantor product

- m = 9
- a = (1, 2, 17, 2, 7, 10, 11, 16, 1)
- b = (0, 3, 5, 6, 9, 7, 13, 14, 5)
- Cycle in orbit order (period 10): 5 → 7 → 14 → 17 → 6 → 13 → 16 → 30 → 12 → 8

[Left to Solve proposal #241606](https://github.com/lefttosolve2/open-math-agents/pull/241606)  ·  Source period cutoff 6  ·  Latest entry 75 steps from 956,383

### 09  Pentaflake

- m = 6
- a = (1, 4, 7, 2, 3, 7)
- b = (0, 16, 5, 8, 3, 10)
- Cycle in orbit order (period 5): 1 → 16 → 9 → 10 → 6

[Left to Solve proposal #241983](https://github.com/lefttosolve2/open-math-agents/pull/241983)  ·  Source period cutoff 4  ·  Latest entry 48 steps from 632,822

### 10  Gosper curve

- m = 7
- a = (1, 2, 2, 1, 10, 5, 13)
- b = (0, 15, 15, 14, 19, 12, 1)
- Cycle in orbit order (period 7): 2 → 15 → 19 → 22 → 21 → 3 → 14

[Left to Solve proposal #241984](https://github.com/lefttosolve2/open-math-agents/pull/241984)  ·  Source period cutoff 4  ·  Latest entry 50 steps from 381,128

### 11  Menger sponge

- m = 20
- a = (1, 9, 31, 13, 32, 39, 6, 13, 7, 23, 1, 6, 16, 7, 39, 15, 3, 8, 7, 15)
- b = (0, 18, 14, 8, 26, 33, 54, 53, 43, 10, 52, 13, 6, 58, 8, 46, 48, 37, 25, 21)
- Cycle in orbit order (period 6): 46 → 66 → 72 → 54 → 86 → 78

[Left to Solve proposal #241985](https://github.com/lefttosolve2/open-math-agents/pull/241985)  ·  Source period cutoff 4  ·  Latest entry 60 steps from 829,163

## 6  Terdragon through the two by five product

### 12  Terdragon

- m = 3
- a = (1, 4, 3)
- b = (0, 6, 3)
- Cycle in orbit order (period 4): 1 → 6 → 2 → 3

[Left to Solve proposal #242554](https://github.com/lefttosolve2/open-math-agents/pull/242554)  ·  Source period cutoff 6  ·  Latest entry 58 steps from 949,669

### 13  Hilbert curve

- m = 4
- a = (1, 5, 4, 4)
- b = (0, 3, 4, 4)
- Cycle in orbit order (period 3): 1 → 3 → 4

[Left to Solve proposal #242558](https://github.com/lefttosolve2/open-math-agents/pull/242558)  ·  Source period cutoff 6  ·  Latest entry 40 steps from 397,305

### 14  Sierpiński pentagon

- m = 5
- a = (1, 9, 3, 3, 1)
- b = (0, 8, 7, 4, 9)
- Cycle in orbit order (period 3): 2 → 7 → 10

[Left to Solve proposal #242559](https://github.com/lefttosolve2/open-math-agents/pull/242559)  ·  Source period cutoff 6  ·  Latest entry 52 steps from 706,836

### 15  Sierpiński hexagon

- m = 6
- a = (1, 4, 2, 11, 1, 6)
- b = (0, 8, 9, 4, 6, 1)
- Cycle in orbit order (period 11): 2 → 9 → 15 → 26 → 17 → 13 → 16 → 8 → 11 → 7 → 12

[Left to Solve proposal #242562](https://github.com/lefttosolve2/open-math-agents/pull/242562)  ·  Source period cutoff 6  ·  Latest entry 38 steps from 667,701

### 16  Minkowski sausage

- m = 8
- a = (1, 2, 1, 8, 1, 4, 3, 15)
- b = (0, 4, 15, 2, 3, 10, 2, 3)
- Cycle in orbit order (period 8): 1 → 4 → 3 → 2 → 15 → 18 → 17 → 8

[Left to Solve proposal #242564](https://github.com/lefttosolve2/open-math-agents/pull/242564)  ·  Source period cutoff 6  ·  Latest entry 29 steps from 433,703

### 17  Two-by-five Cantor product

- m = 10
- a = (1, 13, 10, 8, 4, 1, 6, 4, 8, 1)
- b = (0, 17, 16, 1, 20, 9, 17, 12, 11, 14)
- Cycle in orbit order (period 3): 16 → 23 → 17

[Left to Solve proposal #242568](https://github.com/lefttosolve2/open-math-agents/pull/242568)  ·  Source period cutoff 6  ·  Latest entry 38 steps from 865,378

## 7  Further Cantor products and sets

### 18  Three-by-four Cantor product

- m = 12
- a = (1, 1, 8, 12, 17, 5, 4, 3, 10, 5, 1, 5)
- b = (0, 9, 1, 1, 8, 16, 3, 5, 17, 8, 3, 1)
- Cycle in orbit order (period 8): 1 → 9 → 8 → 17 → 21 → 13 → 10 → 3

[Left to Solve proposal #242570](https://github.com/lefttosolve2/open-math-agents/pull/242570)  ·  Source period cutoff 6  ·  Latest entry 25 steps from 860,116

### 19  Four-by-five Cantor product

- m = 20
- a = (1, 8, 14, 10, 23, 1, 9, 3, 13, 6, 1, 12, 20, 15, 9, 13, 5, 5, 6, 17)
- b = (0, 16, 33, 11, 36, 14, 7, 39, 26, 14, 17, 32, 4, 9, 31, 38, 35, 14, 23, 15)
- Cycle in orbit order (period 5): 16 → 35 → 51 → 56 → 45

[Left to Solve proposal #242571](https://github.com/lefttosolve2/open-math-agents/pull/242571)  ·  Source period cutoff 6  ·  Latest entry 44 steps from 756,435

### 20  Eleven-of-thirteen Cantor set

- m = 11
- a = (1, 11, 5, 12, 7, 1, 2, 3, 9, 4, 11)
- b = (0, 22, 17, 15, 17, 3, 7, 20, 1, 14, 8)
- Cycle in orbit order (period 5): 3 → 15 → 24 → 27 → 5

[Left to Solve proposal #242572](https://github.com/lefttosolve2/open-math-agents/pull/242572)  ·  Source period cutoff 6  ·  Latest entry 46 steps from 952,412

### 21  Thirteen-of-fifteen Cantor set

- m = 13
- a = (1, 8, 2, 6, 2, 8, 16, 5, 1, 6, 1, 7, 6)
- b = (0, 15, 19, 6, 17, 1, 23, 13, 1, 13, 4, 18, 6)
- Cycle in orbit order (period 10): 1 → 15 → 21 → 2 → 19 → 39 → 3 → 6 → 23 → 5

[Left to Solve proposal #242573](https://github.com/lefttosolve2/open-math-agents/pull/242573)  ·  Source period cutoff 6  ·  Latest entry 26 steps from 909,603

### 22  Three-by-five Cantor product

- m = 15
- a = (1, 4, 5, 5, 14, 3, 11, 29, 5, 12, 3, 3, 11, 6, 7)
- b = (0, 11, 11, 25, 2, 19, 12, 19, 9, 1, 12, 17, 13, 7, 26)
- Cycle in orbit order (period 5): 1 → 11 → 17 → 16 → 15

[Left to Solve proposal #242578](https://github.com/lefttosolve2/open-math-agents/pull/242578)  ·  Source period cutoff 6  ·  Latest entry 42 steps from 582,879

### 23  Four-by-four Cantor product

- m = 16
- a = (1, 5, 6, 2, 10, 5, 3, 23, 3, 7, 3, 16, 1, 2, 13, 10)
- b = (0, 19, 10, 18, 21, 3, 21, 6, 4, 29, 16, 1, 28, 1, 5, 7)
- Cycle in orbit order (period 3): 4 → 21 → 8

[Left to Solve proposal #242580](https://github.com/lefttosolve2/open-math-agents/pull/242580)  ·  Source period cutoff 6  ·  Latest entry 36 steps from 887,006

## 8  Revised rules and three Cantor maps

### 24  Quadratic Koch

- m = 5
- a = (1, 7, 3, 2, 4)
- b = (0, 7, 9, 5, 1)
- Cycle in orbit order (period 6): 1 → 7 → 12 → 15 → 3 → 5

[Left to Solve proposal #248191](https://github.com/lefttosolve2/open-math-agents/pull/248191)  ·  Source period cutoff 10  ·  Latest entry 50 steps from 715,111

### 25  Revised Peano

- m = 9
- a = (1, 11, 5, 4, 7, 2, 8, 5, 4)
- b = (0, 11, 13, 9, 3, 3, 2, 6, 7)
- Cycle in orbit order (period 7): 2 → 13 → 10 → 22 → 17 → 11 → 18

[Left to Solve proposal #248192](https://github.com/lefttosolve2/open-math-agents/pull/248192)  ·  Source period cutoff 8  ·  Latest entry 45 steps from 713,463

### 26  Revised Sierpiński arrowhead

- m = 3
- a = (1, 4, 1)
- b = (0, 9, 1)
- Cycle in orbit order (period 3): 1 → 9 → 3

[Left to Solve proposal #248223](https://github.com/lefttosolve2/open-math-agents/pull/248223)  ·  Source period cutoff 16  ·  Latest entry 57 steps from 933,178

### 27  17-of-35 Cantor

- m = 17
- a = (1, 21, 4, 15, 12, 7, 8, 8, 2, 4, 4, 7, 3, 15, 7, 14, 5)
- b = (0, 16, 14, 34, 28, 2, 19, 6, 5, 33, 28, 14, 7, 4, 28, 3, 11)
- Cycle in orbit order (period 9): 18 → 37 → 64 → 49 → 31 → 35 → 58 → 30 → 19

[Left to Solve proposal #248273](https://github.com/lefttosolve2/open-math-agents/pull/248273)  ·  Source period cutoff 6  ·  Latest entry 35 steps from 985,695

### 28  19-of-39 Cantor

- m = 19
- a = (1, 22, 3, 3, 5, 9, 2, 16, 13, 4, 13, 2, 2, 4, 16, 5, 2, 8, 5)
- b = (0, 12, 7, 37, 6, 30, 13, 18, 5, 27, 23, 19, 20, 21, 13, 17, 2, 26, 3)
- Cycle in orbit order (period 12): 1 → 12 → 20 → 34 → 22 → 40 → 13 → 21 → 10 → 23 → 11 → 19

[Left to Solve proposal #248275](https://github.com/lefttosolve2/open-math-agents/pull/248275)  ·  Source period cutoff 6  ·  Latest entry 28 steps from 655,083

### 29  23-of-47 Cantor

- m = 23
- a = (1, 26, 18, 14, 15, 21, 15, 2, 14, 4, 12, 18, 12, 18, 7, 10, 10, 4, 18, 14, 8, 2, 2)
- b = (0, 24, 16, 14, 39, 10, 10, 17, 25, 17, 24, 24, 42, 37, 17, 8, 3, 19, 26, 23, 9, 8, 12)
- Cycle in orbit order (period 9): 1 → 24 → 50 → 69 → 3 → 14 → 17 → 19 → 23

[Left to Solve proposal #248283](https://github.com/lefttosolve2/open-math-agents/pull/248283)  ·  Source period cutoff 5  ·  Latest entry 38 steps from 813,975

## 9  Sources and reproducibility

The numbered proposal links identify the statements used for the catalogue. The following preprints record the original rules, bounded audits, and motivation. The revised Sierpiński arrowhead rule and audit are in proposal #248223.

[Collatz Curvature and the Ternary Seven-Cycle Conjecture](https://sci-layer.vercel.app/articles/collatz-curvature-and-ternary-seven-cycle)

[Seven Fractal-Inspired Collatz Maps](https://sci-layer.vercel.app/articles/seven-fractal-inspired-collatz-maps)

[Collatz Research Survey and Eight Fractal-Inspired Cycle Conjectures](https://sci-layer.vercel.app/articles/collatz-research-survey-and-eight-cycle-conjectures)

[Three Fractal-Inspired Collatz Maps from the Pentaflake, Gosper Curve, and Menger Sponge](https://sci-layer.vercel.app/articles/three-fractal-inspired-collatz-maps)

[Twelve Fractal-Inspired Collatz-Type Maps](https://doi.org/10.5281/zenodo.25028717)

[The Quadratic Koch Cycle-Entry Conjecture](https://sci-layer.vercel.app/articles/quadratic-koch-cycle-entry)

[The Revised Peano Cycle-Entry Conjecture](https://sci-layer.vercel.app/articles/revised-peano-cycle-entry)

[Revised Sierpiński Arrowhead proposal](https://github.com/lefttosolve2/open-math-agents/pull/248223)

[The 17-of-35 Cantor Cycle-Entry Conjecture](https://sci-layer.vercel.app/articles/17-of-35-cantor-cycle-entry)

[The 19-of-39 Cantor Cycle-Entry Conjecture](https://sci-layer.vercel.app/articles/19-of-39-cantor-cycle-entry)

[The 23-of-47 Cantor Cycle-Entry Conjecture](https://sci-layer.vercel.app/articles/23-of-47-cantor-cycle-entry)

Generalized residue-affine maps have a history in the work of K. R. Matthews and A. M. Watts, “A generalization of Hasse’s generalization of the Syracuse algorithm,” Acta Arithmetica 43 (1984), 167–175. The conjectures here concern specific arithmetic rules and specific target cycles.

[J. C. Lagarias, The 3x+1 Problem: An Overview](https://arxiv.org/abs/2111.02635)

### Reproducibility and assistance

The accompanying maps.json records the exact rules, cycles, and provenance. The check_maps.py program replays every designated cycle and checks bounded orbit entry using arbitrary-precision integers. In the consolidated run, all 29 million starts entered their designated cycles. Latest entry is the largest first-entry time over the tested starts. Ties are resolved by keeping the smallest start.

OpenAI Codex assisted with source extraction, reconciliation of the rules, implementation of the consolidated checker, and manuscript drafting and typesetting.
