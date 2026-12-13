# Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps

**Ilakkuvaselvi Manoharan**  
Independent Researcher, Naperville, Illinois, USA  
[ORCID 0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416)

December 12, 2026 · Research preprint, version 1

## Abstract

This note tests six reductions from an energy-based Collatz research discussion. For the odd-to-odd map, an affine product identity and a finite ninth-power correction estimate give an explicit growth requirement on the multiplicative amplification records of an unbounded orbit. Garcia and Tal's orbit-sparsity theorem gives a bounded correction and strengthens that requirement to a power strictly greater than one. A cyclic exponent word encodes a positive cycle precisely when its affine denominator is positive and divides the numerator. Reverse coverage, loss of mass for stopped transport with full support, and existence of a natural-valued descent rank each characterize orbit entry. A potential that differs from logarithmic size by a bounded correction cannot provide a uniform finite horizon for strict descent. The rank criterion also applies to each map in the 59-map catalogue. The conditions needed to establish universal boundedness, exclude competing cycles, or prove universal entry remain open.

## 1. Maps and scope

Let $C$ denote the ordinary positive-integer map, which sends even $x$ to $x/2$ and odd $x$ to $3x+1$. Let $T$ denote the shortcut map with odd branch $(3x+1)/2$ and the same even branch. The accelerated odd-to-odd map is

$$S(x)=\frac{3x+1}{2^{\nu_2(3x+1)}}\qquad(x\text{ positive and odd}).$$

Here $\nu_2(m)$ denotes the largest nonnegative integer $a$ such that $2^a$ divides the positive integer $m$. The three clocks agree on entry to their designated cycles. From every even state, consecutive halvings reach an odd state in finitely many steps. The ordinary, shortcut, and odd-to-odd target cycles are respectively $\{1,2,4\}$, $\{1,2\}$, and $\{1\}$. The identifiers R7 through R12 refer to reductions and H7 through H12 to open conditions from the present research record. The [source discussion](https://chatgpt.com/share/6b1df6ea-6fa8-83ea-bef9-ebb77dd7d69d) motivates the selection of questions.

## 2. R7. Amplification records and boundedness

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

## 3. R8. Exact odd cycle words

Fix a nonempty cyclic list of positive exponents $b_0,\ldots,b_{r-1}$. With $A=\sum_{j<r}b_j$ put

$$D=2^A-3^r,\qquad B_0=\sum_{j=0}^{r-1}3^{r-1-j}2^{b_0+\cdots+b_{j-1}}.$$

The empty exponent sum is zero. Define $B_i$ by rotating the list to begin at $b_i$. If the word is realized by a positive periodic trajectory $x_i$ of $S$, the affine relation $2^{b_i}x_{i+1}=3x_i+1$ yields $Dx_i=B_i$. Therefore $D>0$ and $D\mid B_0$.

Conversely, suppose $D>0$ and $D\mid B_0$. Directly comparing adjacent rotated sums gives $2^{b_i}B_{i+1}=3B_i+D$. As $D$ is odd, divisibility propagates to all rotated numerators. Each $B_i$ is odd because its first summand is odd and every subsequent one is even. Thus $x_i=B_i/D$ is a positive odd integer and satisfies $3x_i+1=2^{b_i}x_{i+1}$. Oddness of $x_{i+1}$ gives the exact valuation $b_i$. This realizes the word with period dividing $r$.

The one-odd-state cycle satisfies $(2^b-3)x=1$, so $x=1$ and $b=2$. At the least odd element $x>1$ of a competing cycle, a valuation $b\ge2$ would give $S(x)\le(3x+1)/4<x$. Thus such a cycle has a rotation whose final exponent is 1. The affine parameterization is classical [Lagarias, *The Set of Rational Cycles for the 3x+1 Problem*](https://doi.org/10.4064/aa-56-1-33-53). The registered extraction step credits patrik-weibull's [parent reduction PR #216045](https://github.com/lefttosolve2/open-math-agents/pull/216045). Hercher's exclusion through 91 local minima concerns a different cycle parameter from the number of odd states $r$. [Hercher, *There are no Collatz $m$-Cycles with $m\le91$*](https://cs.uwaterloo.ca/journals/JIS/VOL26/Hercher/hercher5.html)

**H8 (open).** For every word above that contains an exponent other than 2, $D\le0$ or $D\nmid B_0$. This is equivalent to exclusion of competing positive cycles. Together with H7 it would imply Collatz by the finite-orbit repetition argument.

## 4. R9. Reverse coverage and predecessor clocks

For positive $m$, the ordinary predecessors are $2m$ and, when $m\equiv4\pmod6$, $(m-1)/3$. The shortcut predecessors are $2m$ and, when $m\equiv2\pmod3$, $(2m-1)/3$. In each case the first possibility is the unique even predecessor. The odd condition follows by solving the branch equation and checking integrality and oddness of its solution.

Let $B_0=\{1\}$ and let $B_{t+1}=B_t\cup\{u:C(u)\in B_t\}$. Induction gives $B_t=\{u:C^i(u)=1\text{ for some }0\le i\le t\}$. Equivalently, one may omit the outgoing edge from 1 when reversing the graph and record each point at its first-arrival distance. Hence exhaustive reverse coverage and universal Collatz convergence are equivalent. The ordinary predecessor and reverse-coverage statements are established in Manoharan's earlier backward-tree work, with the declarations `inverseBranches` and `treeIffReaches`. [Earlier preprint](https://sci-layer.vercel.app/articles/backward-collatz-fractal-descent) · [Pinned Lean source](https://github.com/ilakkmanoharan/SciLayer/blob/816e966da7b717c2c69f5c423a484e6ffef79aa1/content/articles/backward-collatz-fractal-descent/BackwardCollatz.lean)

**H9 (open).** For each integer $K\ge1$ there is a depth $t$ such that $[1,K]\subseteq B_t$. This is equivalent to exhaustive coverage by taking a maximum over finitely many first-arrival times.

## 5. R10. Stopped transport with full support

Let $F$ be the ordinary map except that $F(1)=1$, and put $\tau(n)=\inf\{t\ge0:C^t(n)=1\}$ with $\inf\varnothing=\infty$. Choose any probability weights $p_n>0$ for all $n\ge1$. One example is $p_n=2^{-n}$. Transport the initial weights by the deterministic iterations of $F$. The mass outside 1 at time $t$ is exactly

$$U_t=\sum_{n\ge1}p_n\mathbf 1_{\{\tau(n)>t\}}.$$

The sequence is nonincreasing. A seed that never reaches 1 forces $U_t\ge p_n>0$ for every $t$. If every seed reaches 1, choose a finite initial segment with tail weight less than $\varepsilon$ and wait for the maximum hitting time on that segment. Then $U_t<\varepsilon$ for all later times. This proves $U_t\to0$ if and only if every seed reaches 1. More specifically, dominated convergence gives $\lim U_t=\sum_{\tau(n)=\infty}p_n$. For weights with support in a proper subset, the same limit detects only nonhitting seeds in that support.

**H10 (open).** Prove, for example, $U_t\to0$ for $p_n=2^{-n}$. A pointwise absorption argument or an independent uniform bound driving $U_t$ to zero would establish the hypothesis.

For the geometric weights, the mass outside the first $m$ seeds is $2^{-m}$. The checked transport interface uses positive seed weights, persistent hitting, the lower bound supplied by each unabsorbed seed, and a finite-prefix tail bound as explicit hypotheses. The paper supplies them for the stopped map on positive integers. Tao's transport theorem controls orbit minima in logarithmic density. [Tao's paper](https://doi.org/10.1017/fmp.2022.8) · [Left to Solve PR #278104, checked revision](https://github.com/lefttosolve2/open-math-agents/pull/278104/commits/44519d3176bb51fc407086895a168689b6dac1d9) · [LemmaPilot PR #20](https://github.com/ilakkmanoharan/LemmaPilot/pull/20)

## 6. R11. An obstruction to bounded logarithmic corrections

Let $V(x)=\log_2 x+e(x)$ on positive integers, with $|e(x)|\le E$. Fix any integer $h\ge1$. Assume every shortcut state $x>1$ has $V(T^j x)<V(x)$ for some $j\in[1,h]$. For $k\ge2$ the start $n=2^k-1$ follows $k$ successive odd shortcut branches. Its states are $T^j n=3^j2^{k-j}-1$ for $0\le j\le k$, all exceeding 1. Also $T^j n\ge(3/2)^j n$. Starting at time zero, apply the assumed descent witnesses successively until the accumulated time $j$ first exceeds $k-h$. For $k>h$, each jump starts at a time at most $k-h$ and the final time satisfies $k-h<j\le k$. Strict decreases give $V(T^j n)<V(n)$. Yet

$$V(T^j n)-V(n)\ge j\log_2(3/2)-2E>0$$

for sufficiently large $k$. This contradiction excludes every fixed horizon $h$, including one-step strict descent. For the odd-to-odd map the same argument uses the first $k-1$ transitions, for which one halving lands at an odd state. The increasing-run identity also appears in [the geometric descent work](https://sci-layer.vercel.app/articles/three-dimensional-collatz-descent).

**H11 (open).** Specify a natural-valued shortcut rank and prove, for every $x>1$, a strictly smaller rank after some positive, possibly seed-dependent number of steps. The proof above addresses bounded logarithmic corrections under a fixed horizon. The general seed-dependent rank problem remains open.

The Lean obstruction covers chaining local descent witnesses on a finite trace valued in a preorder. The growing Collatz trace and its logarithmic estimate give the specialization. [Left to Solve PR #278106, checked revision](https://github.com/lefttosolve2/open-math-agents/pull/278106/commits/1463adbc54cd37a39439412615693e148c88ef78) · [LemmaPilot PR #22](https://github.com/ilakkmanoharan/LemmaPilot/pull/22)

## 7. R12. The criterion for a designated cycle

Let $f:X\to X$ be a self-map and $C_\ast\subseteq X$ its designated cycle. The argument also works for any forward-invariant target subset. The following are equivalent:

1. Every $x\in X$ has $f^k(x)\in C_\ast$ for some $k\ge0$.
2. There is $r:X\to\mathbb N$ such that $r(f^k(x))<r(x)$ for some $k>0$ whenever $x\notin C_\ast$.
3. There is $r:X\to\mathbb N$ such that $r(f(x))<r(x)$ whenever $x\notin C_\ast$.

For $2\Rightarrow1$, if an avoiding seed exists, choose one with minimum rank among the seeds that avoid the target forever. Its future states also avoid, contradicting the stated rank drop. The implication $3\Rightarrow2$ takes $k=1$. For $1\Rightarrow3$, take the least hitting time of $C_\ast$. For an outside point with least hitting time $k>0$, its successor has least hitting time $k-1$ by the composition of iterates. This existence characterization gives a certificate form. Using the hitting time itself requires the hitting property first.

For a map on positive integers, the particular choice $r(x)=x$ reduces the task to finding, from every start outside the cycle, either a visit to the cycle or a smaller positive iterate. If universal entry holds this disjunction follows by entry. Conversely, the least-value argument applies to a hypothetical orbit avoiding the cycle. This is the numerical descent criterion in [the 29-map catalogue](https://sci-layer.vercel.app/articles/twenty-nine-fractal-cycle-conjectures). The ordinary rank implication has a prior Lean check [in the SciLayer evidence](https://github.com/ilakkmanoharan/SciLayer/blob/30ad49506e271e829aeccd7b0f6080248d192d9e/content/articles/collatz-geometric-descent-research-note/GeometricDescent.lean). Each of [the 59 exact maps](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) preserves positivity and has its own verified designated cycle. The criterion applies to the entire catalogue one map at a time.

**H12 (open).** For each of the 59 positive-integer maps, give a natural-valued rank with a strict eventual decrease at every point outside its own designated cycle. A rank for one map proves entry for that map.

## 8. Evidence and status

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
