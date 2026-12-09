# Collatz Curvature and the Ternary Seven-Cycle Conjecture

**Ilakkuvaselvi Manoharan**\
Independent Researcher, Naperville, Illinois, USA\
[ORCID 0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416) · [Corresponding author](mailto:ilakkmanoharan@gmail.com)\
December 9, 2026 · Research preprint

## Abstract

Can the geometry of a fractal explain why an integer map repeatedly returns to one loop? We measure the Euclidean curvature of a smooth graph interpolating the shortcut Collatz map and give a second interpolation with identical integer values and slopes whose curvature is zero at every integer. The parity tree has a separate, exact scale factor of $1/2$ in the 2-adic metric. Integer simulations and explicit control maps distinguish these measurements from convergence. Reflection preserves the geometry of the full interpolated graph and the parity scaling, while placing an exact period-three cycle in the positive integers of the reflected rule. We then use a three-way refinement at scale $1/3$ to design a ternary map and propose the **Ternary Seven-Cycle Conjecture**. Every tested start from 1 through 1,000,000 reached the seven-cycle $4,8,11,15,5,7,12$. Exact enumeration of all residue words through length 12 found no other positive cycle in that period range. We prove the cycle, the scaling law, and arbitrarily long initial growth. Universal convergence remains open for both the classical Collatz map and the proposed ternary map.

## 1. The question and the experiment

The classical Collatz map halves an even integer and sends an odd integer $n$ to $3n+1$. Every odd update is followed by a halving. Combining those two steps yields the shortcut rule
$$
T(n)=
\begin{cases}
n/2,&n\equiv0\pmod2,\\
(3n+1)/2,&n\equiv1\pmod2.
\end{cases}
$$
Under the shortcut convention, reaching 1 leads to the cycle $1\to2\to1$. The question is whether that happens from every positive integer [1, 2].

The motivating idea is to measure how a fractal bends, identify a scaling ratio, and test whether the same mechanism predicts which starting values enter a common loop. We follow the experimental principle of comparing executable models against shared observations, as in the AutoSim work [3]. The observations here are exact integer updates. The simulator uses discrete time and arbitrary-precision integers, and records exact repeats. The continuous curves represent competing models of what happens between observations. No physical force law is assumed, and the published AutoSim software was not run.

The comparisons use three distinct measurements. Euclidean curvature describes a chosen smooth graph. A fractal scaling ratio describes how a specified construction changes size at one level. An orbit test records entries into exact cycles. A convergence explanation must survive controls that change one of these features while preserving others.

## 2. Measuring an exact smooth Collatz interpolation

Set $p(x)=(1-\cos(\pi x))/2$. The real function
$$
F(x)=x/2+(x+1/2)p(x)
=\frac{1+4x-(1+2x)\cos(\pi x)}4
$$
agrees with $T$ at every integer [4]. The cosine changes smoothly between the two parity choices. Its alternating weight switches the graph between the affine rules, creating bends between neighboring integer inputs.

The signed curvature in the usual Euclidean coordinates is
$$
\kappa_F(x)=\frac{F''(x)}{(1+F'(x)^2)^{3/2}},\qquad
F''(x)=\pi\sin(\pi x)+\frac{\pi^2(1+2x)}4\cos(\pi x).
$$
The slopes at the even and odd inputs are $1/2$ and $3/2$. Thus the exact signed curvature at an integer $n$ is
$$
\kappa_F(n)=
\begin{cases}
\dfrac{2\pi^2(1+2n)}{5\sqrt5},&n\text{ even},\\[4pt]
-\dfrac{2\pi^2(1+2n)}{13\sqrt{13}},&n\text{ odd}.
\end{cases}
$$
For positive integers of the same parity, the ratio $|\kappa_F(n+2)|/|\kappa_F(n)|$ equals $(2n+5)/(2n+1)$. It is $9/5$ from 2 to 4 and $13/9$ from 4 to 6. Even within this one interpolation, curvature has a varying ratio.

To test whether curvature determines the integer dynamics, replace $p(x)$ by $h(p(x))$, where $h(u)=3u^2-2u^3$. At the integers, $h(p(n))=p(n)$, $p'(n)=0$, and $h'$ vanishes at both endpoints 0 and 1. Consequently the new graph preserves the function values and first derivatives at every integer and has second derivative zero there. Both graphs generate precisely the same integer orbits, despite their different curvature.

![Figure 1. Two smooth models agree at all integer inputs while giving different curvature. The right panel shows exact discrete trajectories from 5 under three arithmetic rules.](/papers/collatz-curvature-and-ternary-seven-cycle/curve-and-orbits.png)

## 3. Which fractal ratios are intrinsic?

A finite parity word of length $k$ selects one residue class modulo $2^k$. Each new parity label splits that class into the two lifts modulo $2^{k+1}$. In the 2-adic distance, divisibility of a difference by an additional power of 2 halves the distance. Each child class therefore has exactly half the parent diameter. This is the relevant exact scale of the Collatz parity tree [1].

For a geometric curve such as Koch's, bending has a different source. The substitution rotates the middle segments by fixed angles and repeats this operation at smaller lengths. The length scale, the total length growth, and the turn angles describe different aspects of the construction. A static fractal can also be paired with several different dynamical rules [5].

| Pattern | Exact refinement | What happens under a chosen iteration |
| --- | --- | --- |
| Middle-third Cantor set | Two retained pieces, each at scale $1/3$ | Applying the left contraction repeatedly tends to 0. Applying the right contraction repeatedly tends to 1. |
| Koch curve | Four pieces at scale $1/3$. Polygonal length grows by $4/3$. | Replacing all segments builds a limiting curve. The construction itself tracks curves. |
| Sierpiński triangle | Three pieces, each at scale $1/2$ | Repeating a single corner contraction tends to that corner. Each choice gives a different target. |
| Binary Collatz parity tree | Two children at 2-adic scale $1/2$ | The shortcut map's uniform entry into the $1,2$ cycle remains conjectural. |
| Ternary residue tree | Three children at 3-adic scale $1/3$ | Ceiling division by 3 reaches fixed point 1. The expanding ternary maps studied below have other cycles. |

For each integer $a>0$, translating floor division gives an exact uniform-target example on $n\ge a$: apply $a+\lfloor(n-a)/3\rfloor$. Above $a$ the value decreases strictly, and at $a$ it is fixed. The ternary refinement persists within that domain. The proof uses the arithmetic ordering of the integer iterates.

## 4. Binary controls and the sign of a cycle

The reflected rule $T_-$ uses $n/2$ on evens and $(3n-1)/2$ on odds. The real extension $F_-(x)=-F(-x)$ is a half-turn of the entire graph of $F$. Their full graphs are Euclidean-congruent, and their residue trees have the same scaling. The rotation swaps the positive and negative sides of the graph. The positive integer orbits reveal the effect.

Under $T_-$, $5\to7\to10\to5$. The word odd–odd–even yields the affine return map $(9n-5)/8$, with fixed point 5. Under $T$, the same parity word gives $(9n+5)/8$, with fixed point $-5$. Thus the additive term determines the side of zero on which this particular cycle occurs. Curvature and refinement ratios leave this signed arithmetic information unspecified.

Exact simulation of every start from 1 through 100,000 gave:

| Integer update rule | Eventual cycle counts in the tested interval |
| --- | --- |
| Shortcut $3n+1$ | 100,000 entered $1\to2\to1$ |
| Reflected $3n-1$ | 33,030 entered fixed point 1, 32,104 entered the cycle through 5, and 34,866 entered the cycle through 17 |
| Ceiling halving $\lceil n/2\rceil$ | 100,000 entered fixed point 1 |

The reflected period-11 cycle through 17 is $17,25,37,55,82,41,61,91,136,68,34$. The ceiling-halving control has the same binary refinement, and strict decrease for $n>1$ proves its observed result for all positive starts. For classical Collatz the corresponding universal strict-descent claim remains open.

## 5. Designing a ternary rule and stating a conjecture

A natural change is to use three residue classes and three-way refinement. As a comparison, define $G_0(n)=n/3$ for multiples of 3 and $G_0(n)=\lceil4n/3\rceil$ otherwise. The two nonzero branches use numerators $4n+2$ and $4n+1$ respectively. This is related to existing work on ternary rules with the same nonzero updates and compressed powers of 3 [6]. Our simulations retain each division as one step.

To design a different loop, keep those three slopes and replace the additive offset 2 by 8 on the residue-1 branch. The difference 6 preserves integrality. Define
$$
G(n)=
\begin{cases}
n/3,&n\equiv0\pmod3,\\
(4n+8)/3,&n\equiv1\pmod3,\\
(4n+1)/3,&n\equiv2\pmod3.
\end{cases}
$$

**Ternary Seven-Cycle Conjecture.** Every positive integer eventually enters
$$
4\to8\to11\to15\to5\to7\to12\to4
$$
under $G$. This is a proposed conjecture in this paper. The period-seven orbit is an exact calculation.

Both ternary maps have the same three-way residue tree. On a prescribed residue word of length $k$ with $s$ nonzero labels, the iterate has the form $(4^s n+B)/3^k$. For any two starts separated by $3^k$, their values after this word differ by $4^s$. The three lifts modulo $3^{k+1}$ therefore give distinct next residues, because $4^s$ is invertible modulo 3. Beginning at depth zero, induction gives a bijection between length-$k$ words and residues modulo $3^k$. Each child class has $1/3$ the parent diameter in the 3-adic metric.

For the seven-cycle, the residue word is $1,2,2,0,2,1,0$. Its return map is $(1024n+4652)/2187$. At $n=4$ it equals 4 and the other six iterates give the distinct values in the stated loop.

![Figure 2. Ternary residue refinement applies to all three ternary controls, while the arrows on the right give the exact seven-cycle of G. The widths in the tree are a diagram of cylinder refinement.](/papers/collatz-curvature-and-ternary-seven-cycle/ternary-tree-cycle.png)

## 6. Number-theoretic and computational tests

**Orbit survey.** We screened a small set of offsets on starts through 30,000, then extended the two comparison rules to 1,000,000. The tested starts above 30,000 were outside the initial screening range. The program resolves a trajectory by an exact repeat or by entry into a previously resolved trajectory. The cap was 10,000 newly evaluated transitions per start. No run in the reported intervals reached the cap.

| Map | Starts | Observed cycles and counts |
| --- | ---: | --- |
| $G_0$ | 1,000,000 | 33,210 entered the cycle through 1. 966,790 entered the cycle through 7. |
| $G$ | 1,000,000 | 1,000,000 entered the seven-cycle through 4. |

For $G_0$, the cycles are $1,2,3$ and $7,10,14,19,26,35,47,63,21$. Their existence and the seven-cycle are finite arithmetic facts. The basin counts describe the sampled intervals.

**Short-cycle enumeration.** For each word of length $k$ through 12, the code forms its exact affine numerator. A start returning to itself must satisfy $(3^k-4^s)n=B$. A positive solution is possible only when $3^k>4^s$ for words with a nonzero label. The all-zero word has only the fixed-point solution 0. The code tests divisibility, positivity, and whether the proposed point actually follows the word, then removes repeated copies of shorter cycles. Over the $797{,}160$ words of lengths 1 through 12, the two maps returned only the cycles listed above. The search concerns **all positive cycles in this period range**, regardless of starting size.

**Unbounded entry delays.** On residue 1 the new map satisfies $G(n)+8=4(n+8)/3$. For any integer $k\ge3$, take $n=3^k-8$. Its successive values for $0\le j\le k$ are
$$
G^j(n)=4^j3^{k-j}-8.
$$
For $j<k$ each input is 1 modulo 3, which proves the identity by induction. The iterates increase, and the starting value already exceeds 15. These starts avoid the seven-cycle for arbitrarily many steps. Hence the conjecture asserts a common eventual destination with a starting-value-dependent entry time.

**An exact proof target.** Every $n$ from 1 through 15 enters the seven-cycle by direct substitution. Therefore the ternary conjecture is equivalent to proving that every $n>15$ has a later iterate strictly below $n$. The implication from the conjecture follows because every point of the cycle is at most 15. The reverse implication follows by strong induction on the starting value. The long-growth family shows why a universal fixed-length inspection cannot prove that statement.

## 7. Implications for a geometry-based proof

A uniform random choice of a finite residue gives all finite words equal weight. Under that ensemble, the mean log multiplier is $\tfrac12\log(3/2)+\tfrac12\log(1/2)<0$ for binary Collatz and $\tfrac23\log4-\log3<0$ for both expanding ternary rules. This gives a plausible statistical route to descent and holds equally for ternary maps with one or more observed basins. Establishing a bound for every fixed integer requires additional arithmetic control of its actual itinerary.

The experiments locate what the geometric explanation would have to capture. Exact scaling determines how residue classes branch. Signed affine offsets determine whether some candidate periodic paths land on positive integers. The unresolved step is to control those arithmetic effects uniformly, including arbitrary long expanding segments. The seven-cycle conjecture offers a separate positive-integer target for testing any proposed explanation.

## Reproducibility

The companion files `measure_curve.py` and `ternary_experiment.py` reproduce the binary survey, the curvature figure, the ternary survey, and the short-cycle enumeration. The ternary script uses only the Python standard library. The binary plot uses NumPy and Matplotlib. The JSON files preserve the observed cycle counts.

## References

1. D. J. Bernstein and J. C. Lagarias, “The 3x + 1 Conjugacy Map,” *Canadian Journal of Mathematics* 48 (1996), 1154–1169. [DOI](https://doi.org/10.4153/CJM-1996-060-x).
2. T. Tao, “Almost all orbits of the Collatz map attain almost bounded values,” *Forum of Mathematics, Pi* 10 (2022), e12. [DOI](https://doi.org/10.1017/fmp.2022.8).
3. D. G. Wilson, R. T. Lange, A. Kulandhaivelu, and S. Druga, “Programmatic Discovery of Physical Dynamics,” arXiv (2026). [Preprint](https://arxiv.org/abs/2612.11280).
4. M. Chamberland, “A continuous extension of the 3x+1 problem to the real line,” *Dynamics of Continuous, Discrete and Impulsive Systems* 2 (1996), 495–509. [Author's publication list](https://chamberland.sites.grinnell.edu/publications/).
5. J. E. Hutchinson, “Fractals and Self Similarity,” *Indiana University Mathematics Journal* 30 (1981), 713–747. [DOI](https://doi.org/10.1512/iumj.1981.30.30055).
6. F. Banazadeh, “A Ternary (4k+1(2))/3 Collatz-Type Map with Two Attracting Cycles,” preprint (2026). [Author's manuscript](https://www.academia.edu/181657395/A_Ternary_4k_1_2_3_Collatz_Type_Map_with_Two_Attracting_Cycles_Theoretical_Analysis_and_Exhaustive_Computational_Verification_up_to_10_9).
