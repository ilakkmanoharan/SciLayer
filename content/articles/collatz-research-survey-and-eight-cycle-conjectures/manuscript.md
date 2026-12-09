# Collatz Research Survey and Eight Fractal-Inspired Cycle Conjectures

**Ilakkuvaselvi Manoharan**\
Independent Researcher, Naperville, Illinois, USA\
[ORCID 0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416) · [Corresponding author](mailto:ilakkmanoharan@gmail.com)\
December 9, 2026 · Research survey and preprint

## Abstract

This survey records eight fractal-inspired integer cycle conjectures, their exact arithmetic rules, the observed cycles, and the eight Left to Solve proposals. It then synthesizes the author's Collatz work on continuous curvature, backward-tree geometry, finite parity certificates, a Lean-verified fifteen-block minimum, first-descent obstructions, and related parity-count problems. Each generalized rule sent all starts from 1 through 1,000,000 to its designated cycle in exact integer experiments. We give a common affine-return calculation for the eight cycles and a first-descent criterion for each conjecture. For classical Collatz, a surviving parity branch with bounded least eligible starts would supply a positive integer that never descends. Finite certificates, statistical drift, and geometric self-similarity leave that possibility unresolved.

**Keywords.** Collatz conjecture, generalized Collatz maps, parity trees, integer dynamics, Lean, first descent.

## 1. The eight cycle conjectures

For each row and positive integer $n$, let $r=n\bmod m$ be its residue in $0,\ldots,m-1$. Set $G(n)=(a_r n+b_r)/m$. Coefficients are always ordered starting at residue zero. Each numerator is divisible by $m$, each multiplier is positive, and the least positive member of each class maps to a positive integer. Thus all the rules act on the positive integers.

**Conjectures.** For each row, every positive integer eventually enters the displayed cycle under that row's rule. The last entry in a listed cycle maps back to the first. Each cycle is exact by direct substitution. The universal-entry claims are open in the cited work. The proposal numbers link to public review records.

| Map | Modulus | Multipliers | Offsets |
| --- | ---: | --- | --- |
| Ternary seven-cycle | 3 | 1, 4, 4 | 0, 8, 1 |
| Sierpiński triangle | 3 | 1, 4, 1 | 0, 8, 7 |
| Koch curve | 4 | 1, 1, 7, 5 | 0, 11, 2, 13 |
| Cantor dust | 4 | 1, 1, 5, 5 | 0, 7, 14, 17 |
| Vicsek fractal | 5 | 1, 7, 8, 9, 1 | 0, 23, 29, 13, 21 |
| Hexaflake | 7 | 1, 11, 1, 2, 8, 8, 5 | 0, 3, 40, 29, 52, 2, 33 |
| Sierpiński carpet | 8 | 1, 3, 1, 1, 11, 9, 5, 5 | 0, 53, 38, 53, 4, 3, 34, 5 |
| Three-of-four Cantor product | 9 | 1, 2, 17, 2, 7, 10, 11, 16, 1 | 0, 25, 11, 48, 53, 13, 51, 14, 37 |

| Map | Modulus | Cycle in orbit order | Proposal |
| --- | ---: | --- | --- |
| Ternary seven-cycle | 3 | 4, 8, 11, 15, 5, 7, 12 | [PR 241198](https://github.com/lefttosolve2/open-math-agents/pull/241198) |
| Sierpiński triangle | 3 | 4, 8, 5 | [PR 241598](https://github.com/lefttosolve2/open-math-agents/pull/241598) |
| Koch curve | 4 | 3, 7, 12 | [PR 241599](https://github.com/lefttosolve2/open-math-agents/pull/241599) |
| Cantor dust | 4 | 1, 2, 6, 11, 18, 26, 36, 9, 4 | [PR 241600](https://github.com/lefttosolve2/open-math-agents/pull/241600) |
| Vicsek fractal | 5 | 1, 6, 13, 26, 41, 62, 105, 21, 34, 11, 20, 4, 5 | [PR 241601](https://github.com/lefttosolve2/open-math-agents/pull/241601) |
| Hexaflake | 7 | 1, 2, 6, 9, 7 | [PR 241603](https://github.com/lefttosolve2/open-math-agents/pull/241603) |
| Sierpiński carpet | 8 | 1, 7, 5, 6, 8 | [PR 241604](https://github.com/lefttosolve2/open-math-agents/pull/241604) |
| Three-of-four Cantor product | 9 | 5, 7, 14, 17, 6, 13, 16, 30, 12, 8 | [PR 241606](https://github.com/lefttosolve2/open-math-agents/pull/241606) |

The first row is the older Ternary Seven-Cycle Conjecture [1]. The remaining seven were introduced together in [2]. In particular, the two modulus-three rules have different coefficient vectors and different cycles. Similarly, the Koch and Cantor-dust rows have the same modulus but cycles of different lengths. The names describe geometric inspiration for branch counts. The relatively prime residue-affine framework is classical [12,13]. The integer maps are defined by the arithmetic table.

Finite experiments reached the designated cycle for each start through 1,000,000 on each rule, giving eight million map-start pairs across the two papers. The original ternary paper exhaustively checked residue words through length 12 for its proposed rule and a comparison map. The later seven-map experiment checked 1,066,260 words through length six across its seven rules. Neither check found a competing positive cycle in its stated range for the eight proposed rules. A separate cycle can have greater period, and a positive trajectory can remain unbounded.

## 2. A common calculation for the eight maps

For an itinerary of length $k$, start with $(A,B,D)=(1,0,1)$. For each residue $r$ update
$$
(A,B,D)\longmapsto (a_r A, a_r B+b_rD,mD).
$$
Along that itinerary the composite is $(An+B)/D$, with $D=m^k$. The known cycle of least period $k$ through $n_0$ consequently satisfies $(m^k-A)n_0=B$. The following table records the return numerator parameters. The word is the sequence of residues of the listed cycle in Section 1. Distinct values in each cycle establish its least period.

| Map | Period | $A$ | $B$ | $D$ |
| --- | ---: | ---: | ---: | ---: |
| Ternary seven-cycle | 7 | 1024 | 4652 | 2187 |
| Sierpiński triangle | 3 | 4 | 92 | 27 |
| Koch curve | 3 | 25 | 117 | 64 |
| Cantor dust | 9 | 3125 | 259019 | 262144 |
| Vicsek fractal | 13 | 8470728 | 1212232397 | 1220703125 |
| Hexaflake | 5 | 55 | 16752 | 16807 |
| Sierpiński carpet | 5 | 675 | 32093 | 32768 |
| Three-of-four Cantor product | 10 | 7884800 | 17394498005 | 3486784401 |

The affine formula also gives an exhaustive finite cycle test. For any prescribed word, $A$ is coprime to $m$, so $A\ne m^k$. Solve the linear equation for $n$, reject nonpositive and nonintegral candidates, and check the actual word by iteration. Every positive cycle of period at most $L$ is tested by enumeration of all words of lengths 1 through $L$. Rotating a word or repeating a shorter valid word can return a cycle already found.

If starts differ by $m^k$ on a common length-$k$ itinerary, their values at time $k$ differ by $A$. Its invertibility modulo $m$ implies that the $m$ lifts of a residue class yield all $m$ next labels. Thus every word corresponds to exactly one class modulo $m^k$. In the distance in which divisibility of a difference by a further power of $m$ reduces distance by $1/m$, every child class has diameter $1/m$ times that of its parent. This also holds for composite $m$. The geometric contraction ratios of the source fractals generally differ from these arithmetic ratios.

Each map has an expanding residue branch, with $a_r>m$ and $b_r\ge0$. Repeating that label for $k$ steps gives a class with arbitrarily large positive representatives, so initial growth can persist for any prescribed finite number of steps. For sufficiently large representatives these prefixes also avoid the designated cycle. The resulting delays rule out a universal time cutoff for first descent.

For each row let $M$ be the maximum of its cycle. Every positive start through $M$ enters the cycle by the finite orbit checks. Universal entry is therefore equivalent to the statement that every $n>M$ has a later iterate below $n$. One direction uses the fact that the cycle lies below $n$. For the other, strong induction applies to the first smaller positive iterate. This identifies a proof target shared with classical Collatz.

## 3. Classical Collatz and the geometry tests

The standard map applies $n/2$ on even inputs and $3n+1$ on odd inputs. The shortcut map $T$ combines an odd update with its compulsory halving, using $(3n+1)/2$ on odd inputs. The standard cycle through 1 is $1,4,2$, and the shortcut cycle is $1,2$. Throughout this survey, a step count specifies the convention.

**Curvature and parity**

A smooth interpolation of the shortcut graph is
$$
F(x)=\frac{1+4x-(1+2x)\cos(\pi x)}4.
$$
Its signed curvature is $F''/(1+(F')^2)^{3/2}$. At even integers it equals $2\pi^2(1+2n)/(5\sqrt5)$, and at odd integers it equals $-2\pi^2(1+2n)/(13\sqrt{13})$. For the same parity at consecutive points $n$ and $n+2$, the ratio of absolute curvatures is $(2n+5)/(2n+1)$. Composing the cosine mixing weight with the cubic smoothstep preserves the integer values and slopes while setting curvature to zero at the integers. The curvature data therefore depend on the interpolation [1].

In the binary parity tree, the scale $1/2$ follows from congruence refinement [11]. This is the arithmetic scale that persists when different smooth curves are chosen. The reflected shortcut rule $(3n-1)/2$ on odd inputs has the same refinement and a congruent whole real graph under a half-turn, while its positive dynamics include $5,7,10$. The two systems therefore show why an arithmetic proof must retain the affine offsets and the positive domain.

**Backward geometry and ranks**

The standard backward graph above a value $v$ always includes the doubled predecessor $2v$. Its odd predecessor $(v-1)/3$ exists when $v\equiv4\pmod 6$. The backward tree rooted at 1, with the cycle return edge removed, displays first arrivals at 1. For a fixed representative, residue tests explain local branching. The backward paper shows why no fixed residue modulus supplies all future legality decisions for inverse words. For example, the composed inverse step $(4v-1)/3$ consumes a ternary digit at each repetition [4].

A faithful three-dimensional representation can organize these paths. The separate rank criterion is exact: if each positive starting state above 1 reaches an integer-ranked state of smaller rank after finitely many steps, every orbit reaches 1. Otherwise a counterexample with least rank would later give a smaller-ranked counterexample. The three-dimensional paper and research note locate the missing step in constructing and proving decay of a rank independently of universal convergence [5,6].

## 4. First descent and growing-precision certificates

For a shortcut parity word of length $k$ with $a$ odd inputs,
$$
T^k(n)=\frac{3^a n+B}{2^k},\qquad B\ge0,
$$
on the uniquely determined residue class. If $2^k\le3^a$ the word cannot witness strict descent. For $2^k>3^a$ it witnesses descent exactly when $(2^k-3^a)n>B$. Hence if the least start above 1 in a cylinder descends at that step, the entire cylinder descends at the same step. To retain only starts surviving through depth $k$, apply the complementary inequalities at every prefix. The surviving starts in a given cylinder are an initial segment of its positive eligible starts, or the entire class. Empty classes are discarded [3,4].

Along a nested infinite chain of surviving sets, their least members form a nondecreasing integer sequence. If it is bounded it stabilizes at a positive integer above 1, which belongs to every surviving set and never descends. Conversely a non-descending positive start bounds the minima along its branch. Strong induction then gives the precise proof target: all infinite surviving chains must have unbounded least eligible starts. The all-odd branch survives forever with unbounded minima and a 2-adic limit of $-1$. Arbitrarily long finite plateaus of the least start also occur. The backward-fractal work includes Lean checks of plateau families and an odd-count exit test [4].

The exit test uses
$$
(3n+1)^a < 2^k n^a.
$$
If no descent has occurred before the end of the prefix, every odd-step input is at least $n$, so each odd-step multiplier is at most $(3+1/n)/2$. Multiplying these bounds with the even factors gives $T^k(n)/n\le(3+1/n)^a/2^k$, a contradiction when the inequality holds. Conversely, the cited Lean result bounds eventual success of this test for an orbit known to reach 1. For start 27 the first descent is at 59 shortcut steps, while the test first fires at 65 [4].

The exact finite surveys answer different questions. In the first-descent energy experiment all starts from 2 through 1,000,000 strictly descended, with latest first descent at shortcut step 176 for 626,331. The parity-cylinder computation was separately audited through depth 24 [3]. The backward paper examined 4,096 consecutive starts above $2^{73}$, all of which reached 1. Its longest orbit took 872 standard steps. A Lean check separately certifies the first start's 567-step trajectory to 1. The subsequent growing-precision sieve covered all frontier inputs with 283 certificates, with precision from 1 to 105 bits [4]. The benchmark interval and max-delay results are finite records.

## 5. Parity blocks and related Left to Solve work

The parity-block study isolates four five-step patterns: 11110, 11101, 11011, and 10111, with 1 denoting an odd shortcut input. Each has multiplier $81/32$. The input residue modulo 32 and endpoint modulo 81 restrict aligned block histories. Every finite word in these four blocks has a positive representative, while the count of small starting values that could follow the family indefinitely is bounded by $4X^{2/5}$ up to $X$ in the analysis of [7]. The finite exact question asks for the smallest start whose first fifteen aligned blocks are in the family. Lean verified
$$
53{,}348{,}784{,}896{,}091.
$$
The verification combines a witness and 1,024 subtree certificates that exclude smaller starts. The theorem concerns the stated block family and horizon. It leaves the all-depth escape question open.

Other branch work investigates odd-step density, divisibility obstructions for repeated expanding blocks, distinct parity windows, and additive corrections in the affine iterates. In a nonrepeating positive orbit the one-sided analysis described in the LemmaPilot notes forces a maximum cumulative multiplier of at least order $K^{8/9}$ by depth $K$, with an input-dependent constant. This is a necessary condition explored in the research notes, alongside short matching windows and suffix residues. It does not rule out all fast aperiodic branches [8,9].

Nearby Left to Solve reductions include parity-count constraints starting at a shifted input $(3n+1)/2$. The public research record distinguishes the conditional input-dependent estimates, exact progression certificates, and finite scans from the universal H2 claim. It reports a 19-standard-step witness on one eligible progression and an exact scan covering 37,365 eligible values below $2^{20}$ in the stated interval. Repeating the shortcut block 110 shows why a fixed number of runs cannot certify every eligible input. The previous survey also records a separate four-point parity-count target, including a 39-step progression and a first-witness example at 446 standard steps [8,9]. Finite H1 submissions and research notes are tied to their particular parent statements. Their scope depends on those statements, and public authorship and acceptance are determined by the upstream entries.

## 6. What the research record establishes

For the eight generalized maps, the exact cycles and residue-tree refinements are proved by arithmetic, and the positive basin claims remain open. For classical Collatz, the curvature controls and inverse-residue examples eliminate specific ways of inferring descent from geometry alone. The forward sieve states a sharp arithmetic obstruction: an infinite chain whose least eligible starts cease increasing. Lean certificates verify particular finite and conditional results. The unresolved work is to exclude every such obstruction to descent, including possible nontrivial cycles and nonperiodic positive orbits. Tao’s almost-bounded-value theorem [14] concerns almost all classical orbits in logarithmic density, while these targets concern every fixed start.

## Data, code, and verification

The companion script reconstructs all eight cycles, lists the affine return data, and checks that every cycle uses the stated branches and returns to its first entry. The experiment scripts and results are archived with the two earlier preprints. The checked Lean statement drafts for the seven newer proposals are archived in LemmaPilot [10]. The statement files contain an intentional placeholder for each open universal claim, together with a checked finite cycle example. The older Collatz verification packages are linked from [4], [7], [8], and [9]. Dates and review states are best read from the linked public records.

OpenAI Codex assisted with source cross-checking, implementing and running the affine-return audit, drafting, and typesetting.

## References

1. I. Manoharan, *Collatz Curvature and the Ternary Seven-Cycle Conjecture* (2026). [SciLayer](https://sci-layer.vercel.app/articles/collatz-curvature-and-ternary-seven-cycle) · [Zenodo DOI](https://doi.org/10.5281/zenodo.25014267).
2. I. Manoharan, *Seven Fractal-Inspired Collatz Maps* (2026). [SciLayer](https://sci-layer.vercel.app/articles/seven-fractal-inspired-collatz-maps) · [Zenodo DOI](https://doi.org/10.5281/zenodo.25025064).
3. I. Manoharan, *The Collatz Parity Fractal and the First-Descent Barrier* (2026). [SciLayer](https://sci-layer.vercel.app/articles/collatz-fractal-energy-first-descent).
4. I. Manoharan, *The Backward Collatz Fractal and the Problem of Descent*, version 4 (2026). [SciLayer](https://sci-layer.vercel.app/articles/backward-collatz-fractal-descent).
5. I. Manoharan, *Three Dimensional Geometry and Collatz Descent* (2026). [SciLayer](https://sci-layer.vercel.app/articles/three-dimensional-collatz-descent).
6. I. Manoharan, *A Research Note on Geometric Descent for Collatz* (2026). [SciLayer](https://sci-layer.vercel.app/articles/collatz-geometric-descent-research-note).
7. I. Manoharan, *From Collatz Parity Fractals to a Lean-Verified 15-Block Minimum* (2026). [SciLayer](https://sci-layer.vercel.app/articles/collatz-parity-fractals-lean-15-block-minimum).
8. I. Manoharan, *Collatz Geometry, Parity, and Descent* (2026). [SciLayer](https://sci-layer.vercel.app/articles/collatz-geometry-parity-and-descent).
9. I. Manoharan, *Collatz conjecture research record*. [LemmaPilot](https://ilakk-manoharan.vercel.app/projects/lemmapilot/collatz-conjecture).
10. I. Manoharan, *Seven checked Lean statement drafts*. [LemmaPilot archive](https://github.com/ilakkmanoharan/LemmaPilot/blob/main/activity/seven-fractal-inspired-collatz-maps/checked-statements.zip).
11. D. J. Bernstein and J. C. Lagarias, *The 3x + 1 conjugacy map*, Canadian Journal of Mathematics 48 (1996), 1154–1169. [DOI](https://doi.org/10.4153/CJM-1996-060-x).
12. K. R. Matthews and A. M. Watts, *A generalization of Hasse's generalization of the Syracuse algorithm*, Acta Arithmetica 43 (1984), 167–175.
13. J. C. Lagarias, *The 3x+1 Problem: An Overview*. [arXiv:2111.02635](https://arxiv.org/abs/2111.02635).
14. T. Tao, *Almost all orbits of the Collatz map attain almost bounded values*, Forum of Mathematics, Pi 10 (2022), e12. [DOI](https://doi.org/10.1017/fmp.2022.8).
