# Seven Fractal-Inspired Collatz Maps

**Ilakkuvaselvi Manoharan**\
Independent Researcher, Naperville, Illinois, USA\
[ORCID 0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416) · [Corresponding author](mailto:ilakkmanoharan@gmail.com)\
December 9, 2026 · Research preprint

## Abstract

We specify seven positive-integer maps inspired by the branch counts of self-similar fractals. Each map belongs to the relatively prime generalized Collatz family. For each rule we exhibit an exact cycle and conjecture that every positive starting integer eventually enters it. All seven million tested orbits, one million per rule, reached their respective cycles. An exhaustive check of 1,066,260 residue words rules out any other positive cycle of period at most six. We prove exact residue refinement and arbitrarily long initial growth for each rule and give a first-descent formulation of the universal-entry conjectures. A literature search found antecedents for the family and methods and no exact match for the seven coefficient sets in the sources examined.

## 1. Rules and conjectures

For a positive integer $n$, set $r=n\bmod m$ and define
$$
T(n)=\frac{a_r n+b_r}{m}.
$$
Read each row of coefficients in order of residues $0,1,\ldots,m-1$. Each numerator is divisible by $m$ because $a_r r+b_r\equiv0\pmod m$. The least positive integer in each residue class maps to a positive integer, and all multipliers are positive. Thus each rule maps the positive integers to themselves.

| Inspiration | Modulus | Multipliers | Offsets | Exact cycle in orbit order |
| --- | ---: | --- | --- | --- |
| Sierpiński triangle | 3 | 1, 4, 1 | 0, 8, 7 | 4, 8, 5 |
| Koch curve | 4 | 1, 1, 7, 5 | 0, 11, 2, 13 | 3, 7, 12 |
| Cantor dust | 4 | 1, 1, 5, 5 | 0, 7, 14, 17 | 1, 2, 6, 11, 18, 26, 36, 9, 4 |
| Vicsek fractal | 5 | 1, 7, 8, 9, 1 | 0, 23, 29, 13, 21 | 1, 6, 13, 26, 41, 62, 105, 21, 34, 11, 20, 4, 5 |
| Hexaflake | 7 | 1, 11, 1, 2, 8, 8, 5 | 0, 3, 40, 29, 52, 2, 33 | 1, 2, 6, 9, 7 |
| Sierpiński carpet | 8 | 1, 3, 1, 1, 11, 9, 5, 5 | 0, 53, 38, 53, 4, 3, 34, 5 | 1, 7, 5, 6, 8 |
| Three-of-four Cantor product | 9 | 1, 2, 17, 2, 7, 10, 11, 16, 1 | 0, 25, 11, 48, 53, 13, 51, 14, 37 | 5, 7, 14, 17, 6, 13, 16, 30, 12, 8 |

**Seven universal-entry conjectures.** For each row, every positive starting integer eventually visits the first value of its listed cycle. Since the cycle is exact, visiting any member is equivalent. The last listed value maps back to the first. The minimum values $3,4,5$ or $1$ in the table are cycle representatives for their respective maps. A finite cycle calculation establishes existence and exact period because its listed entries are distinct.

The labels refer to the number of retained copies. The Sierpinski triangle has three, the Koch generator and middle-third Cantor dust have four each, the Vicsek construction has five, the hexaflake has seven, and the Sierpinski carpet has eight. For the last row, retain intervals with base-four digits $0,1,3$ at each stage and take the Cartesian square of the resulting set. It has nine copies at scale $1/4$. The geometric scale and the arithmetic scale can differ. For example, the carpet has geometric scale $1/3$ and its arithmetic tree has scale $1/8$. Our choice of affine coefficients is independent of the geometric placement of the copies.

## 2. Exact refinement and the first-descent problem

For a prescribed word $r_0,\ldots,r_{k-1}$, update $(A,B,D)$ from $(1,0,1)$ by
$$
(A,B,D)\longmapsto(a_r A,\ a_r B+b_rD,\ mD).
$$
The resulting expression is $(An+B)/m^k$ along that word. If two starts in the same class differ by $m^k$, their values at time $k$ differ by $A$. Every listed $a_r$ is coprime to $m$, so $A$ is a unit modulo $m$. The $m$ lifts of the class modulo $m^{k+1}$ therefore give $m$ different next labels. Starting at depth zero, this proves that every word of length $k$ specifies exactly one residue class modulo $m^k$.

For distinct integers define $d_m(x,y)=m^{-v_m(x-y)}$, where $v_m(z)$ is the largest $k$ with $m^k$ dividing $z$. Set $d_m(x,x)=0$. This is an ultrametric even for composite $m$, because divisibility by $m^k$ is preserved under addition. Every child class has exactly $1/m$ of the diameter of its parent. The two modulus-four maps have identical refinement scales and different exact periods, three and nine.

Each row has at least one expanding branch $a_r>m$, with $b_r\ge0$. Repeating that label for any prescribed number of steps defines a residue class with arbitrarily large positive representatives. On those initial steps the state grows strictly. Choosing the start above the cycle maximum yields arbitrarily long delays before both first descent and cycle entry.

For a given row let $M$ be its largest cycle value. The computation below verifies entry for every start through $M$. The universal-entry conjecture is therefore equivalent to the assertion that every $n>M$ has an iterate strictly below $n$. Entry implies descent because all cycle points are at most $M$. Conversely, every smaller start enters by strong induction. A possible counterexample has either an unbounded orbit or an orbit eventually periodic on another cycle, since a bounded integer orbit repeats.

## 3. Exact computation

The experiment uses direct independent iteration for each start from 1 through 1,000,000. Entry time is the first index at which the iterate lies in the listed cycle, with time zero allowed. The cap is 1,000 transitions per start. No start reached the cap without entering. Maximum-entry and peak witnesses use the smallest start in case of ties. Peak values include the initial and entry states.

| Inspiration | Latest entry | Witness | Peak value | Witness | Words |
| --- | ---: | ---: | ---: | ---: | ---: |
| Sierpiński triangle | 47 | 610,165 | 20,971,512 | 885,727 | 1,092 |
| Koch curve | 120 | 912,634 | 3,001,562,260 | 664,095 | 5,460 |
| Cantor dust | 66 | 633,755 | 34,631,233 | 974,767 | 5,460 |
| Vicsek fractal | 159 | 982,716 | 15,136,643,850,474 | 787,122 | 19,530 |
| Hexaflake | 64 | 960,453 | 46,516,120 | 500,179 | 137,256 |
| Sierpiński carpet | 39 | 698,204 | 9,075,160 | 798,164 | 299,592 |
| Three-of-four Cantor product | 75 | 956,383 | 3,815,197,509 | 739,490 | 597,870 |

The cycle check takes a separate route. For every word of length $k\le6$ it computes the affine return $(An+B)/m^k$. A candidate periodic point is the unique solution of $(m^k-A)n=B$, because $A$ is coprime to $m$ and cannot equal $m^k$. The algorithm tests whether the solution is a positive integer and independently checks its actual itinerary and return. This excludes additional cycles in the period range for every positive starting size. The length-three and length-five cycles in the table are found by this scan. Cycles of periods nine, ten, and thirteen are checked by direct substitution. A longer competing cycle or a divergent orbit remains possible.

## 4. Prior work and scope of the search

Matthews and Watts introduced the general residue-dependent affine framework [1]. Their relatively prime class contains all seven examples. Lagarias surveys related classes and conjectures [2,3]. Matthews-Watts eventual-periodicity questions concern whether orbits eventually cycle. The questions here specify the particular cycle and require every positive orbit to enter it.

We searched for distinctive pairs of branch numerators, residue formulas, and ordered subsequences of the seven cycles. We checked Lagarias's annotated bibliography, the scope of a published Collatz-type cycle database [4], and related ternary and uniform-expanding-branch families. The database describes accelerated $3n+r$ and $5n+r$ systems. It does not cover all coefficient arrays used here. The search found no publication stating the exact seven maps or their universal-entry claims. This is a bounded prior-art check. It leaves open aliases, unindexed work, and equivalences outside the comparisons described here.

For instance, an affine change of coordinates $x\mapsto ux+v$ with $u$ a unit modulo $m$ preserves the multiset of branch multipliers at fixed $m$. None has the multiplier multiset of the same-modulus family $(1,c,\ldots,c)$ with $c>1$. The original ternary seven-cycle map in [5] has multipliers $(1,4,4)$, while the ternary row here has $(1,4,1)$. This check excludes that simple affine identification. It does not classify all conjugacies.

For every listed map the exact product $\prod_{r=0}^{m-1}a_r$ is below $m^m$. Thus the uniform-residue mean of the logarithms of the branch slopes is negative. This average over finite residue classes is consistent with frequent descent. It gives no per-orbit upper bound on the frequency or duration of growth. The individual first-descent conjectures remain the proof targets.

## Reproducibility and AI assistance

The companion Python script uses the standard library and writes the full run as JSON. It records the exact coefficients, cycles, entry and peak witnesses, word counts, and multiplier products. The initial candidate search selected rules with a shared observed cycle on a smaller interval, so the reported maps are selected examples and do not estimate the frequency of universal entry across the family. OpenAI Codex assisted with implementing and checking the experiments, literature search, drafting, and typesetting.

## References

1. K. R. Matthews and A. M. Watts, *A generalization of Hasse's generalization of the Syracuse algorithm*, Acta Arithmetica 43 (1984), 167–175. See also [Matthews and Watts, Some Borel measures associated with the generalized Collatz mapping](https://doi.org/10.4064/cm-63-2-191-202).
2. J. C. Lagarias, *The 3x+1 Problem: An Overview*. [arXiv:2111.02635](https://arxiv.org/abs/2111.02635).
3. J. C. Lagarias, *The 3x+1 problem: An annotated bibliography (1963–1999)*. [arXiv:math/0309224](https://arxiv.org/abs/math/0309224).
4. *Collatz type cycles database*. [Zenodo record 19005058](https://zenodo.org/records/19005058).
5. I. Manoharan, *Collatz Curvature and the Ternary Seven-Cycle Conjecture* (2026). [Zenodo DOI](https://doi.org/10.5281/zenodo.25014267).
