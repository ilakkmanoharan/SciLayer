# The Collatz Parity Fractal and the First-Descent Barrier

**Ilakkuvaselvi Manoharan**\
Independent Researcher, Naperville, Illinois, USA\
[ORCID 0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416) · [Corresponding author](mailto:ilakkmanoharan@gmail.com)\
December 8, 2026 · Research preprint

## Abstract

The even–odd itineraries of the shortcut Collatz map form an exact binary tree with a scale factor of one-half in the 2-adic metric. We study whether this self-similarity can force every integer greater than one to fall below its initial value. Taking the logarithm of the current iterate gives a discrete energy model whose first crossing of the initial energy is decided by integer arithmetic. On each parity cylinder, every descent condition reduces to an explicit inequality in the starting integer. We derive an exact threshold for the survivors in each cylinder and formulate universal descent as the absence of a positive-integer branch in a tree pruned by these thresholds. A family of arbitrarily long increasing trajectories isolates the obstruction to uniform finite-depth arguments. In exact simulation, all 999,999 starts from 2 through 1,000,000 descended, with a maximum delay of 176 shortcut steps. A separate cylinder scan agreed with direct simulation on a fixed audit interval at every depth through 24. Universal first descent remains open.

## 1. First descent and a discrete energy model

Use the shortcut map $T$ given by $T(n)=n/2$ for even $n$ and $T(n)=(3n+1)/2$ for odd $n$. The odd update combines the ordinary $3n+1$ step with the even halving that follows. The shortcut cycle is $1\to2\to1$. Given an initial value $n>1$, write $n_j=T^j(n)$ and let $\tau(n)$ be the least $j\ge 1$ for which $n_j<n$, with value $\infty$ if there is no such $j$.

**Proposition 1.** Every positive integer reaches 1 if and only if every $n>1$ has finite $\tau(n)$.

**Proof.** Reaching 1 supplies a strict descent for every $n>1$. Conversely, strong induction applies to the first smaller iterate, which is a positive integer and hence reaches 1 by the induction hypothesis. $\square$

Define the dimensionless energy $E_j=\log n_j$ using natural logarithms. An even step gives $E_{j+1}-E_j=-\log 2$. An odd step gives
$$
E_{j+1}-E_j=\log(3/2)+\log\left(1+\frac{1}{3n_j}\right).
$$
The second term is the exact correction from the additive 1. If $s_j$ is the odd-step count among the first $j$ steps, summation gives
$$
E_j-E_0=s_j\log 3-j\log 2+
\sum_{0\le i<j,\ n_i\text{ odd}}\log\left(1+\frac{1}{3n_i}\right).
$$
This is a discrete dynamical model. The energy is a diagnostic coordinate and has no physical units. A simulation can plot it while deciding every crossing by the exact comparison $n_j<n$.

## 2. The binary fractal

Write E or O according to the parity of each input to $T$. A word of length $k$ labels the first $k$ shortcut steps. At depth two the residue classes $0,1,2,3$ modulo 4 give EE, OE, EO and OO, respectively.

**Proposition 2.** Every length-$k$ parity word labels exactly one residue class modulo $2^k$. Its two extensions are the two lifts of this class modulo $2^{k+1}$.

**Proof.** Start with the unique class modulo 1. On a class with fixed first $k$ steps, increasing the starting value by $2^k$ changes the $k$th iterate by $3^{s_k}$. Indeed, the fixed branches are affine with slopes $1/2$ and $3/2$. This difference is odd, so the two lifts have opposite next parity. Induction gives the result. $\square$

In the completion $\mathbb Z_2$, the distance between distinct integers $x,y$ is $2^{-v_2(x-y)}$, where $v_2$ counts factors of 2. A residue class modulo $2^k$ is a ball of diameter $2^{-k}$. Its two children have half this diameter. Every infinite parity sequence specifies a nested chain of balls and hence one 2-adic integer. Applying $T$ discards the first parity label. This gives the binary shift description of Bernstein and Lagarias [1]. The analogy with the middle-third Cantor set is the repeated binary split. The one-half scale here is specific to the 2-adic distance. It describes congruence, whereas energy depends on ordinary size.

The forward parity tree encodes itineraries of starting values. A backward Collatz tree rooted at 1 encodes values whose orbits reach 1. The geometric obstruction from long initial growth also appears in the companion preprint [4]. A third representation comes from extending $T$ to an analytic map on the complex plane and studying its Julia set [2]. That construction has exact agreement at integer inputs, and its complex-plane geometry depends on the chosen extension. The parity tree is the representation used below because each finite branch can be checked by integer congruences and inequalities.

## 3. Exact survival thresholds on parity cylinders

Fix a length-$k$ parity word and let $r_k$ be its canonical residue in $[0,2^k)$. Every integer in the cylinder has the same first $k$ affine updates. Set $a_0=1$, $b_0=0$, and let $e_j$ be 1 for the odd update at index $j$ and 0 for the even update. Direct substitution gives
$$
T^j(n)=\frac{a_j n+b_j}{2^j},\qquad
a_{j+1}=3^{e_j}a_j,\qquad b_{j+1}=3^{e_j}b_j+e_j2^j.
$$
Thus $a_j=3^{s_j}$ and $b_j\ge 0$. When $a_j\ge 2^j$, no positive starting value in this cylinder descends at step $j$. When $a_j<2^j$, strict descent is equivalent to
$$
(2^j-a_j)n>b_j.
$$
Equality means that the iterate has returned to its starting value and is counted as survival through that step. In particular, the exact set surviving all $k$ steps is the arithmetic progression $n\equiv r_k\pmod{2^k}$ truncated by $2\le n\le U_k$, where
$$
U_k=\min_{1\le j\le k,\ a_j<2^j}
\left\lfloor\frac{b_j}{2^j-a_j}\right\rfloor
$$
and an empty minimum is $\infty$. The smallest representative at least 2 is $r_k$ if $r_k\ge2$ and $r_k+2^k$ otherwise for $k\ge1$. A cylinder has a surviving positive integer greater than 1 exactly when this representative is at most $U_k$. This supplies an exact pruning rule, including cylinders where some representatives descend and smaller representatives survive.

**Example.** The word OEO is the class $1$ modulo 8. Its second iterate is $(3n+1)/4$. The strict inequality holds for every $n>1$, so the entire cylinder is already discharged at depth two. Its 2-adic label includes 1, where equality holds at step two. By contrast, the word OOE has $a_3=9>8$ and all three slopes exceed 1. Its entire cylinder survives at least three steps.

**Large-representative limit.** For a fixed word, all sufficiently large representatives survive through depth $k$ exactly when $3^{s_j}>2^j$ for every $1\le j\le k$. Equality between these powers is impossible for positive depth. This is the same as a barrier test on the walk $s_j\log 3-j\log 2$ with increments $\log(3/2)$ and $-\log 2$. The exact affine test recovers the additive correction for small representatives. Uniformly selecting a residue makes the first $k$ labels independent fair bits by Proposition 2. This gives mean slope increment $\tfrac12\log 3-\log 2<0$. For each fixed $k$, as the cutoff on starting values tends to infinity, the surviving fraction tends to the fraction of words whose slope walk stays above zero through $k$. The finite thresholds contribute only finitely many additional survivors at fixed depth. As $k$ tends to infinity this fraction tends to zero by the strong law for fair bits. This order of limits yields the classical density-one first-descent conclusion of Terras [5] and leaves open the existence of exceptional positive integers. Tao’s stronger theorem gives a bound on orbit minima for logarithmically almost all starts [3].

**Necessary odd-step frequency for a fixed start.** If the orbit survives through step $j$, then each preceding $n_i$ is at least $n$. The energy identity gives
$$
0\le E_j-E_0\le s_j\log(3+1/n)-j\log 2.
$$
Thus any orbit without first descent must have $s_j/j\ge\log 2/\log(3+1/n)$ at every positive depth $j$. Finding a single prefix below this frequency forces descent by that depth. This bound retains the dependence on the starting value that is lost in the fair-bit model. A proof still needs a reason that the itinerary of every fixed positive integer has such a prefix, or another bound exploiting its affine correction more tightly.

## 4. Which infinite branches could obstruct descent?

Let the surviving tree consist of words whose cylinder contains an integer $n>1$ surviving every step in that word. A word’s prefix also has that witness, so the tree is closed under taking prefixes. Along a branch, the canonical residues are compatible under reduction and are nondecreasing as ordinary integers, because a child adds either zero or $2^k$.

**Proposition 3.** Universal first descent holds if and only if the canonical residues tend to infinity along every infinite surviving branch.

**Proof.** A counterexample $n>1$ determines an infinite surviving branch whose residues become $n$ once $2^k>n$. Conversely, suppose an infinite surviving branch has bounded residues. They eventually stabilize at some integer $r\ge0$. For $r\ge2$, at every sufficiently large depth $r$ is the smallest eligible representative. If a witness exists, the threshold test therefore keeps $r$ itself. It survives every step. The stabilized values 0 and 1 cannot occur. The class of 0 is eliminated by the first even step, and the class of 1 modulo 4 is eliminated by the second-step test $(3n+1)/4<n$ for all $n>1$. $\square$

**An infinite surviving branch exists.** The all-odd word of length $k$ has residue $2^k-1$. For $n=2^k-1$ and $0\le j\le k$ one has $T^j(n)=3^j2^{k-j}-1$. The first $k$ updates strictly increase when $k\ge2$. The witnesses increase with depth and their compatible 2-adic limit is $-1$, a fixed point of the extended shortcut map. Consequently, arbitrarily deep survival and even a nested infinite chain of surviving cylinders are compatible with universal descent on positive integers.

Proposition 3 identifies a proof target for the fractal approach. One must prove that every surviving branch eventually needs a larger residue, and repeat this indefinitely. A potential route is to show that, from any surviving node, the continuation that keeps its representative eventually loses eligibility. Such a statement needs a new estimate controlling accumulated odd steps and the affine correction for fixed positive representatives. With no additional bound, following the constant-representative continuation is the original first-descent problem in parity coordinates.

## 5. Computational protocol

The experiment has two parts. Direct trajectories start at each integer in a finite interval and stop upon the first exact descent or at a declared step cap. It records the largest observed finite first-descent time and the number of capped trajectories. A separate cylinder scan builds exact affine states and lifts each residue by either zero or the current modulus. At each depth it counts the surviving residue classes and the number of surviving starting integers in a fixed verification interval. Independent direct iteration checks the cylinder count at every selected depth. An all-odd stress family illustrates the distinction between a long finite delay and a positive-integer counterexample.

## 6. Results

**Direct trajectories.** All 999,999 starts in the inclusive interval 2 through 1,000,000 descended within the 10,000-step cap. The longest time was 176 shortcut steps at 626,331, whose first lower value was 597,017. Its peak before descent was 3,611,141,594, with a logarithmic energy gain of approximately 8.660 above the starting level. The cap is an experimental parameter. The experiment only certifies starts in the tested interval.

![Figure 1. Logarithmic energy above the starting level for 626,331. The first crossing below zero is at shortcut step 176.](/papers/collatz-fractal-energy-first-descent/energy-trace.png)

**Cylinder scan.** At each depth from 1 through 24, the count of starts still at or above their initial value through that depth matched the direct first-descent count over the audit interval 2 through 100,000. The table shows selected depths. The class fraction describes all residue classes, and the last column counts individual integers in the audit interval.

| Depth | Surviving classes / all classes | Class fraction | Surviving audit starts |
| ---: | ---: | ---: | ---: |
| 4 | 3 / 16 | 18.750% | 18,750 |
| 8 | 19 / 256 | 7.422% | 7,421 |
| 12 | 226 / 4,096 | 5.518% | 5,519 |
| 16 | 2,114 / 65,536 | 3.226% | 3,230 |
| 20 | 27,328 / 1,048,576 | 2.606% | 2,569 |
| 24 | 286,581 / 16,777,216 | 1.708% | 1,681 |

At these depths every retained class had an infinite upper threshold. The code still propagates finite bounds because the general test in Section 3 does. Depth 24 leaves 286,581 surviving classes, despite their small share of the full tree. A declining share does not show that no single positive integer survives at every depth.

**All-odd stress family.** The exact trajectory confirmed $T^k(2^k-1)=3^k-1$ and strict growth throughout the first $k$ updates at each selected exponent. The measured first descents occurred as follows.

| Initial odd-run length $k$ | First descent of $2^k-1$ |
| ---: | ---: |
| 8 | 13 |
| 16 | 48 |
| 32 | 110 |
| 64 | 202 |
| 128 | 468 |
| 256 | 950 |

**Reproduction.** Run `python3 simulate.py > results.json` with Python 3. The script uses standard-library arithmetic and writes the interval, cap, first-descent histogram, cylinder counts and stress cases as JSON. The direct experiment determines the order of every crossing using integers. Floating-point logarithms enter only the energy summaries and the figure.

## 7. Conclusion

The one-half scaling law gives a complete description of finite parity cylinders. Combining it with the logarithmic energy barrier gives an exact arithmetic pruning rule and a branch criterion for a proof. The needed global statement concerns ordinary integer representatives, and the all-odd branch illustrates why geometric self-similarity alone leaves that statement open.

## References

1. D. J. Bernstein and J. C. Lagarias, “The 3x + 1 Conjugacy Map,” *Canadian Journal of Mathematics* 48 (1996), 1154–1169. [Publisher](https://www.cambridge.org/core/journals/canadian-journal-of-mathematics/article/3x-1-conjugacy-map/6975BB4A8C46CF6842217043AAF9EC13).
2. S. Letherman, D. Schleicher, and R. Wood, “The 3n+1-Problem and Holomorphic Dynamics,” *Experimental Mathematics* 8 (1999), 241–251. [Publisher](https://doi.org/10.1080/10586458.1999.10504402).
3. T. Tao, “Almost all orbits of the Collatz map attain almost bounded values,” *Forum of Mathematics, Pi* 10 (2022), e12. [Publisher](https://www.cambridge.org/core/journals/forum-of-mathematics-pi/article/almost-all-orbits-of-the-collatz-map-attain-almost-bounded-values/1008CC2DF91AF87F66D190C5E01C907F).
4. I. Manoharan, “Three Dimensional Geometry and Collatz Descent,” SciLayer preprint (2026). [Preprint](https://sci-layer.vercel.app/articles/three-dimensional-collatz-descent).
5. R. Terras, “A stopping time problem on the positive integers,” *Acta Arithmetica* 30 (1976), 241–252. [Publisher](https://doi.org/10.4064/aa-30-3-241-252).
