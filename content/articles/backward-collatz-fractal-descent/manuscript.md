# The Backward Collatz Fractal and the Problem of Descent

**Ilakkuvaselvi Manoharan**
Independent Researcher, Naperville, Illinois, USA
[ORCID 0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416)
December 7, 2026

## Abstract

We explore whether the geometry of a recursively drawn backward Collatz tree can explain why each positive integer greater than one eventually descends. The inverse rule has exact modular repetition, and an accelerated inverse word gives an explicit obstruction to recognizing arbitrary-depth branch legality from a fixed power-of-three residue. A separate elementary construction rules out a uniform bound on time to first descent. An exact-integer experiment found convergence for 4,096 consecutive starts above 2^73, with longest time to one 872 and latest first descent 171 standard steps. Lean 4.33.1 verifies the inverse rule, coverage–descent equivalence, several residue identities, and one exact orbit endpoint. Universal descent remains open.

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

## References and artifacts

1. David Bařina (2025). [Improved verification limit for the convergence of the Collatz conjecture](https://doi.org/10.1007/s11227-025-07337-0).
2. Robert Göransson (2026). [Collatz path records #98 and #99](https://collatz.talonsystems.no/).
3. Ilakkuvaselvi Manoharan (2026). [From Collatz Parity Fractals to a Lean-Verified 15-Block Minimum](https://sci-layer.vercel.app/articles/collatz-parity-fractals-lean-15-block-minimum).
4. [Interactive simulation and project write-up](https://ilakk-manoharan.vercel.app/projects/lemmapilot/collatz-conjecture).
5. [LeftToSolve problem brief](https://lefttosolve.com/p/CollatzConjecture.collatz_conjecture/agent.txt).
