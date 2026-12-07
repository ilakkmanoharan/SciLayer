# The Backward Collatz Fractal and the Problem of Descent

**Ilakkuvaselvi Manoharan**
Independent Researcher, Naperville, Illinois, USA
[ORCID 0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416)
December 7, 2026 · Version 4

## Abstract

We explore whether the geometry of a recursively drawn backward Collatz tree can explain why each positive integer greater than one eventually descends. The inverse rule has exact modular repetition, and an accelerated inverse word gives an explicit obstruction to recognizing arbitrary-depth branch legality from a fixed power-of-three residue. A separate elementary construction rules out a uniform bound on time to first descent. An exact-integer experiment found convergence for 4,096 consecutive starts above 2^73, with longest time to one 872 and latest first descent 171 standard steps. Lean 4.33.1 verifies the inverse rule, coverage–descent equivalence, several residue identities, and one exact orbit endpoint. A growing-precision sieve certifies whole arithmetic progressions at variable lengths. Lean verifies its class rule and shows that a bounded surviving chain would yield a positive integer with no descent. A Lean-verified family of arbitrarily long plateaus rules out a fixed window for growth of least representatives. A representative-dependent odd-step inequality certifies exit by a given depth, and Lean shows that universal success of the test is equivalent to convergence. Universal descent remains open.

## 1. The geometric idea

The motivating idea is that the repeated branches of a fractal might expose a simple infinite pattern beneath the irregular trajectories of the Collatz map. The original question also asked whether the multiplier three and the three spatial dimensions we experience could be related. The arithmetic permits the same embedding on a line, a plane, or a higher-dimensional grid. A physical interpretation would require an independently specified dynamical model that derives the parity rule from spatial geometry and yields a testable prediction. Here geometry enters through the arrangement of inverse branches and through congruences that govern their recurrence.

For the standard map T, use T(n) = n/2 for even n and T(n) = 3n+1 for odd n. A backward search starts at 1. The exact preimages of m are 2m and, when m ≡ 4 (mod 6), (m−1)/3. To see this, write an odd predecessor as 2j+1, which gives m = 6j+4. Conversely, any positive m of that form gives the odd predecessor 2j+1. Remove the reverse edge from 4 to 1 to draw the first-arrival tree. Each retained edge reverses a genuine forward step. Every forward orbit that hits 1 has a unique initial segment ending at its first visit; reversing that segment gives its path from the root. The radial display uses radius to encode depth and angle to allocate space to descendants.

## 2. Repetition and the limits of finite residue information

On a doubling ray m, 2m, 4m, 8m, …, the even vertices alternate between residues 2 and 4 modulo 6 when 3 does not divide m. Multiples of 3 have no odd predecessor anywhere on the ray. There is also an exact local scaling relation. For m ≡ 4 (mod 6), replace m by m + 6·3^k r. The translated node still admits an odd predecessor, and that predecessor differs by 2·3^k r. Thus a division by three consumes one factor of three in the known congruence. The doubled predecessor simply doubles the difference.

Consider repeating an inverse word consisting of two doublings and one odd-predecessor step. Its action is B(m) = (4m−1)/3, legal exactly when m ≡ 1 (mod 3). Also B(m)−1 = 4(m−1)/3. For any r ≥ 0, take x = 1 + 2·3^r and y = 1 + 2·3^(r+1). They agree modulo 2·3^r. Both can execute B r times in succession before their eligibility first differs. For x, the resulting value is 1 + 2·4^r, divisible by 3, so another B is illegal. For y it is 1 + 6·4^r, so another B is legal. These checks follow by substituting into the affine identity at each step. This example concerns candidate roots in the inverse dynamics and does not assume their membership in the tree of 1.

The example extends to any fixed modulus M. Choose a positive even c coprime to 3 such that M divides c·3^r, where r is the exponent of 3 in M. Use x = 1+c·3^r and y = 1+c·3^(r+1). After r repetitions, B^r(x)−1 is coprime to 3 and B^r(y)−1 is divisible by 3. Therefore the legality of arbitrarily deep inverse words cannot be inferred solely from a fixed residue label on the starting vertex. This leaves open representations that retain growing precision or additional arithmetic state.

## 3. From geometry to a proof obligation

Let D assert that each n > 1 has a standard iterate strictly below n. If D holds, strong induction gives convergence: smaller positive values reach 1, and T preserves positivity. Conversely, reaching 1 gives strict descent for any n > 1. Thus D is equivalent to full coverage by the backward tree. A proof could construct a well-founded rank whose decrease forces eventual descent, or prove that the backward tree contains all positive starts. A rank that decreases along the edges of the already constructed tree would only rank values already known to reach 1.

No single finite step horizon suffices for all starts. Take n = 2^r−1 with r ≥ 2. For the shortcut map, the odd branch sends x to (3x+1)/2. Its first r shortcut updates on this start are odd-branch updates, with values 3^j·2^(r−j)−1 at shortcut time j for 0 ≤ j ≤ r. The formula follows by induction, and the values at j < r are odd. They strictly increase. Each shortcut update corresponds to two standard steps, and the intermediate standard value is twice the new shortcut value. Thus the first 2r standard steps stay at or above the start. This rules out a proof based on a universal fixed inspection window. It leaves open variable-length descent certificates.

## 4. Experiment beyond published and reported searches

Bařina published verification below 2^71. Göransson subsequently reported a one-pass path-record search through 1.5·2^72 and a continuing search toward 2^73. We chose 2^73+1 as a reproducible starting point beyond those stated ranges. This choice makes no priority claim about computations by others.

We evaluated the standard map with exact integers over the inclusive interval 9,444,732,965,739,290,427,393 to 9,444,732,965,739,290,431,488. For each start, the program recorded the first lower value's step, the number of steps to 1, and the exact peak. The cap was 10,000 standard steps per start. All 4,096 runs reached 1 within the cap. The initial value reached 1 after 567 steps and first descended at step 3.

The longest run took 872 steps from 9,444,732,965,739,290,427,719, with first descent at 34. The latest first descent took 171 steps from 9,444,732,965,739,290,428,095, which reached 1 at step 616. The highest peak, 6,624,737,266,949,237,012,397,064, came from 9,444,732,965,739,290,429,211. This run descended at step 99 and reached 1 at step 616. These observations certify the stated interval by computation. The same results give a path to the root for each tested value, even when its path is much deeper than the drawing.

## 5. What Lean verifies

Lean 4.33.1, using Mathlib, checked these declarations in BackwardCollatz.lean.

- inverseBranches proves the exact characterization of all immediate inverse branches.
- treeIffReaches proves that membership in the inductively generated inverse tree is equivalent to some forward iterate reaching 1.
- descentIffCoverage proves universal strict descent equivalent to complete positive-integer coverage.
- doublingRayResidues, doubleDoubleRayResidues, and oddBranchRefinesModulus prove the local congruence identities used in the tree analysis.
- repeatedOddInverse and repeatedOddInverseValue verify the legal application and affine update of the two-doubling inverse word on m = 1+3a.
- firstFrontierWitness kernel-checks the exact endpoint T^567(9444732965739290427393) = 1, with no axioms in the audit. The other listed results use at most propext, Classical.choice, and Quot.sound.

The arbitrary-depth fixed-modulus obstruction and the increasing-prefix family are established by the elementary arguments above. The other 4,095 endpoints and scan statistics are produced by the exact-integer Python program. The earlier Lean result establishing 53,348,784,896,091 as the minimum start for fifteen aligned blocks concerns the shortcut parity tree, a distinct finite result from the first-arrival inverse tree here.

## 6. Growing precision and variable-length certificates

Use the shortcut map S, taking n/2 when n is even and (3n+1)/2 when n is odd. Each shortcut update is one or two standard updates. This section starts from the parity-class and stopping-time framework of Terras (1976). It uses the least eligible member of a residue class to test actual descent, keeping the affine offset in the test.

Fix k shortcut steps. On a residue class modulo 2^k, write S^k(x) = (Ax+C)/2^k, where A = 3^a, a is the number of odd updates, and C ≥ 0. Appending an even step keeps A and C and doubles the denominator. Appending an odd step takes A to 3A and C to 3C+2^k. The lift formula S^k(x+2^k t) = S^k(x)+At follows by induction, since the current update sees the same parity when its input changes by an even amount.

For a contracting prefix A < 2^k, strict descent at x is equivalent to x ≥ floor(C/(2^k−A))+1. When A ≥ 2^k, no positive x descends at that prefix. Take the least member b > 1 of a finer class modulo 2^(k+e). If b passes the test, then every member b+2^(k+e)t descends at step k. Conversely, a certificate for the whole class must hold at b. This is exact even when b is 2^d or 2^d+1 rather than 0 or 1. In particular, no extra assumptions about coefficient stopping time are needed.

Every actual descent admits a class certificate at some finite precision. To see this, retain the descent time k and increase precision until the modulus exceeds the start n, at which point n is the least eligible representative of its class. Conversely, a certificate implies descent for every eligible member, including n. This constructs variable-length certificates whenever descent occurs and isolates the missing global proposition.

## 7. The sieve and its surviving branches

At precision d, the sieve splits each surviving class into its two children. It tests whether the least member greater than 1 descends by some shortcut step k ≤ d. A successful prefix certifies the entire class, so both it and all future refinements can be dropped. The implementation carries the best threshold of any contracting prefix seen so far, because an earlier descent remains a certificate even if the orbit later climbs.

The least eligible representatives along a nested branch are nondecreasing. Suppose an infinite surviving branch has bounded representatives. They then stabilize at some n > 1. For any fixed k, a depth after stabilization and at least k still has no descent through k, so n never descends. Conversely, a positive start greater than 1 that never descends belongs to a surviving class at every depth, and the least eligible representatives in these classes are bounded by that start. Universal descent is therefore equivalent to excluding bounded infinite surviving branches. Declining proportions of surviving classes give information about density, but the boundedness test still applies to individual branches.

The all-odd branch illustrates the distinction. At depth d ≥ 2 its representative is 2^d−1. For k ≤ d its value is 3^k·2^(d−k)−1, so no prefix descends. Its representatives tend to infinity. Thus pruning all infinite branches is impossible, and this specific branch cannot yield a positive integer that never descends.

## 8. Exact experiment and Lean audit for the refinement

All 4,096 starts in Section 4 received certificates using between 1 and 105 parity bits. None required extra refinement beyond its first descending prefix. There were 283 distinct certified classes in this batch. For the first start, the class is n congruent to 1 modulo 4 with n > 1. Its least eligible value is 5, and S^2(5)=4. For the slowest shortcut descent, 9,444,732,965,739,290,428,095 first drops at shortcut step 105, corresponding to the standard descent at step 171 in Section 4. The 105-step certificate applies to the entire class 9,444,732,965,739,290,428,095 + 2^105 t for t ≥ 0.

At precision 4, 3 of 16 classes survive. At precisions 8, 12, 16, 20, and 24 the counts are 19, 226, 2,114, 27,328, and 286,581 respectively. At precision 24 this is about 1.708% of the 16,777,216 classes. The smallest unresolved start is 27 at depths 8 through 24. Its representative does eventually descend, at shortcut step 59, which illustrates why comparing a branch across finitely many depths leaves the bounded infinite case open. Direct enumeration of all least eligible representatives independently reproduced the sieve counts and minima at depths 1 through 15.

Lean 4.33.1 checks lift, affineLower, descentForcesContraction, descentLifts, classCertificateIff, and precisionComplete in ResidueDescent.lean. It checks shortcutStandardIterate, which translates a shortcut certificate to standard Collatz steps. The declarations allOdd and boundedSurvivor certify the all-odd arithmetic and the bounded-survivor implication. The declarations firstFrontierClass and slowFrontierClass certify the two full progressions above. The declaration slowFrontierFirstDescent kernel-checks all 105 earlier shortcut times for the slowest starting value. The dependency audit uses only propext, Classical.choice, and Quot.sound among these declarations. The Python sieve and browser arithmetic supply the aggregate counts.

## 9. Arbitrarily long plateaus of least representatives

One possible way to prove unboundedness would be a fixed inspection window W such that a surviving branch must increase its least representative within W further refinements. This would make the representative increase indefinitely along every infinite surviving branch. The following family rules out that fixed-window argument, even when the representative is already smaller than the current modulus.

For every m ≥ 1, set n = 2^(2m)−1. At every depth d with 2m ≤ d ≤ 3m, n is the least eligible representative of its class modulo 2^d, and the class survives. For the first 2m shortcut steps the explicit odd-prefix formula in Section 3 shows values at least n, ending at 3^(2m)−1. For the next j steps, where j ≤ m, the inequality 2S(x) ≥ x gives a value at least (3^(2m)−1)/2^j. The bound 2^m(2^(2m)−1) ≤ 3^(2m)−1 follows from 8^m ≤ 9^m and 2^m ≥ 1. Hence these additional steps also stay at or above n. Because n is smaller than 2^d, adding the next modulus digit leaves the class representative unchanged along this finite path. There are m consecutive refinements without an increase.

Lean 4.33.1 checks plateauSurvives, combining the no-descent bound plateauNoDescent and the canonical representative identity plateauRepresentative. The audit lists only propext and Quot.sound for all three. This proves an obstruction to a uniform jump window. A bound that grows with the representative could still imply unboundedness if it forced every surviving branch to move on.

We checked m = 1 through 256 with exact integers in plateau_scan.py. For m = 64, the proven plateau runs from depth 128 through 192; the first shortcut descent occurs at step 468. For m = 256, the plateau runs from 512 through 768 and the first descent occurs at 1,994. The maximum first descent in the batch is 2,004 at m = 254. All 256 examples eventually descend. The interactive explorer displays the guaranteed interval alongside the first observed descent. These computations concern the displayed family. Every infinite surviving branch having unbounded least representatives remains equivalent to universal descent.

## 10. A representative-dependent exit test

Let a(k) count odd inputs among the first k shortcut steps from n > 1. For background on the odd-input proportion in Collatz stopping-time estimates, see Applegate and Lagarias (2003). If there has been no descent below n, every odd update at x satisfies (3x+1)/2 ≤ (3+1/n)x/2, since x ≥ n. Every even update is x/2. Multiplying these bounds gives S^k(n) ≤ n(3+1/n)^a(k)/2^k. Survival through depth k also gives S^k(n) ≥ n, so it implies

2^k n^a(k) ≤ (3n+1)^a(k).

A strict reversal of this integer inequality therefore certifies an exit by k. Once certified, every class at depth at least k with least representative n fails the survival test. This is a sufficient condition on the observed odd count alone, and each application can be checked without deciding whether anything happens after that prefix. In real-valued terms, an infinite survivor must have odd proportion at least log(2)/log(3+1/n) at every nonempty prefix.

There is a converse in terms of time to 1. If n ≥ 2 and S^h(n)=1, then the inequality is strictly reversed by the prefix of length 11h. In the first h steps there are at most h odd inputs; the next 10h steps run through 5h copies of the shortcut cycle 1 to 2 to 1, adding exactly 5h odd inputs. Thus a(11h) ≤ 6h. The ratio 3+1/n is at most 7/2, and (7/2)^6 < 2^11. Raising to h gives (3+1/n)^a(11h) < 2^(11h). Consequently the claim that the test eventually succeeds for every representative is equivalent to universal convergence: one direction follows from this bound, and the other from strict descent and strong induction. The bound 11h relies on having reached 1 in h shortcut steps. Finding a finite bound from n alone, without such an orbit hypothesis, remains open.

### Exact tests and formal audit

We tested the first strict reversal against the actual first descent, using integer powers. It triggered on every start in each of three batches. On the 4,096 frontier starts it always triggered at first descent, with latest time 105. On the 256 plateau examples it matched 255 first descents; at n=63 it triggered at step 56 and first descent was at step 54. On the 9,999 integers from 2 through 10,000 it matched 9,995 times; the remaining bounds lagged by 1, 2, 5, or 6 steps. The largest lag occurred at n=27, which descends at shortcut step 59 and triggers the test at step 65 with 40 odd inputs.

Lean checks the multiplicative envelope, the survival inequality, the exit test, persistence of rejection, the 11h bound, and the universal equivalence in ResidueDescent.lean. The named declarations are survivalEnvelope, survivalOddBudget, exitByOddBudget, cannotKeepRepresentative, budgetAfterOne, and universalBudgetIffReachesOne. The budgetExample27 declaration checks the strict inequality at step 65 and that the first descent is at 59. The new declarations use at most propext, Classical.choice, and Quot.sound. The aggregate statistics come from exact Python and browser computations, with the code and results included in the archive.

## References and artifacts

1. David Bařina (2025). [Improved verification limit for the convergence of the Collatz conjecture](https://doi.org/10.1007/s11227-025-07337-0).
2. Robert Göransson (2026). [Collatz path records #98 and #99](https://collatz.talonsystems.no/).
3. Ilakkuvaselvi Manoharan (2026). [From Collatz Parity Fractals to a Lean-Verified 15-Block Minimum](https://sci-layer.vercel.app/articles/collatz-parity-fractals-lean-15-block-minimum).
4. [Interactive simulation and project write-up](https://ilakk-manoharan.vercel.app/projects/lemmapilot/collatz-conjecture).
5. [LeftToSolve problem brief](https://lefttosolve.com/p/CollatzConjecture.collatz_conjecture/agent.txt).
6. Riho Terras (1976). [A stopping time problem on the positive integers](https://doi.org/10.4064/aa-30-3-241-252).
7. David Applegate and Jeffrey C. Lagarias (2003). [Lower bounds for the total stopping time of 3x+1 iterates](https://doi.org/10.1090/S0025-5718-02-01425-4).
