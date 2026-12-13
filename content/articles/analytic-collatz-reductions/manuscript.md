# Analytic Collatz Reductions and Finite Descent Certificates

**Ilakkuvaselvi Manoharan**  
Independent Researcher, Naperville, Illinois, USA  
[ORCID 0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416)  
December 13, 2026 · Preprint, version 1

## Abstract

We give two reformulations and a decomposition of the ordinary Collatz conjecture. An integer product estimate converts a low odd-step count in a finite shortcut window into strict descent or an explicit deadline for visiting 1. A seed-dependent harmonic bound controls the logarithmic correction along distinct orbit segments and yields a sufficient certificate for descent. Finite survivor exhaustion characterizes convergence and gives an equivalent criterion using weighted Dirichlet energy. Lean 4.33.1 checks the finite odd-count criteria, the small-orbit table and deadline, the abstract descent-certificate reduction, and finite survivor exhaustion. The logarithmic and Dirichlet estimates are proved in the text. The universal hypotheses and the Collatz conjecture remain open.

## The ordinary map and the registered question

For a positive integer $n$, let $C(n)=n/2$ when $n$ is even and $C(n)=3n+1$ when $n$ is odd. The registered claim $\mathcal C$ is
$$
  \forall n\in\mathbb N_{>0}\ \exists m\in\mathbb N,\qquad C^m(n)=1.
$$
The zeroth iterate is the identity. The distinguished cycle is $1,4,2$ under $C$. The target is the statement of `CollatzConjecture.collatz_conjecture` in Formal Conjectures. The source is pinned below. [Registered Left to Solve problem](https://lefttosolve.com/p/CollatzConjecture.collatz_conjecture) · [Pinned Formal Conjectures source](https://github.com/google-deepmind/formal-conjectures/blob/9097e2f90e66d2f6244209cb1c07f7120d17ec53/FormalConjectures/Wikipedia/CollatzConjecture.lean#L53)

We also use the shortcut map $T(n)=n/2$ for even $n$ and $T(n)=(3n+1)/2$ for odd $n$. Let $x_i=T^i(x)$ and $O_j(x)=\#\{0\le i<j:x_i\text{ is odd}\}$. An even shortcut consumes one ordinary step and an odd shortcut consumes two. Concatenating these ordinary paths proves
$$
          T^j(x)=C^{j+O_j(x)}(x). \tag{1}
$$
Every ordinary time is a shortcut boundary or the one intermediate time in an odd shortcut. The intermediate value $3x_i+1$ is at least 4 on a positive orbit, so visiting 1 for $C$ and for $T$ are equivalent. The shortcut cycle has states 1 and 2.

The standard strong-induction reduction replaces $\mathcal C$ with the assertion that every $n>1$ has a positive ordinary iterate strictly below $n$. A descent reduces the starting value and positivity ensures the smaller value remains in the domain. In the other direction a visit to 1 supplies such an iterate. The distinction between descent and total stopping time is standard in the literature on the problem [1, 2]. The three sections below examine different ways to obtain the pointwise statement.

## An integer odd-count criterion

Write $y_j=T^j(x)$ for the shortcut orbit of the positive seed $x$. All odd counts in this section use the shortcut clock in (1).

### The finite product bound

Let $M$ be a positive integer. If $y_i\ge M$ for $0\le i<j$, then
$$
 y_j\,2^jM^{O_j(x)}\le x(3M+1)^{O_j(x)}.
$$
For an even $y_i$, the identity $2y_{i+1}=y_i$ accounts for the factor $2$ and leaves the odd count unchanged. For an odd $y_i$,
$$
 2M y_{i+1}=M(3y_i+1)\le (3M+1)y_i.
$$
Multiplying this inequality by the accumulated positive factors gives the inductive step with one additional odd input. This is an integer version of the standard multiplicative orbit estimate. See Monks and Yazinski [3, Lemma 4.2].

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
 \exists m\le 2400k+258\quad C^m(x)=1.
$$
The Lean file rechecks the earlier finite table and identifies its shortcut iterate with the one used in the product bound. See the [pinned certificate](https://github.com/lefttosolve2/open-math-agents/blob/b7983166c314fff20b22af2a330c5ac7be3a6d98/research/collatz-frontier-prefix-bounds/SmallOrbit.lean) and its [axiom report](https://github.com/lefttosolve2/open-math-agents/blob/b7983166c314fff20b22af2a330c5ac7be3a6d98/research/collatz-frontier-prefix-bounds/AXIOMS-SMALL.txt).

The second application takes $M=x$ for $x\ge500$. If $k>0$ and $O_{1200k}(x)\le756k$, then $x<x2^k$ and the product criterion gives $T^j(x)<x$ for some $j\le1200k$. Therefore the remaining universal hypothesis may be stated as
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

Fix $n\ge1$ and put $x_i=C^i(n)$. With the natural logarithm define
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
On an even input $x$, the change in $\log x$ is exactly $-\log 2$. On an odd input it is $\log 3+\log(1+1/(3x))$, because $3x+1=3x(1+1/(3x))$. The extra term lies in $[0,1/(3x)]$ by $\log(1+u)\le u$ for $u\ge0$. Summing over the prefix telescopes, and the $j$-th element in the increasing ordering of the $k$ distinct integers, indexed from zero, is at least $b+j$. Therefore $\frac13\sum_{i<k} 1/x_i\le B(b,k)$, proving (H).

For distinct first $k$ states, the certificate $L_k+B(n,k)<0$ guarantees an iterate below $n$ by time $k$. If some earlier state is already smaller, this holds directly. Otherwise the lower bound $b=n$ applies in (H), which then gives $\log x_k<\log n$.

### Open forced-deficit hypothesis
For every seed $n>1$ whose entire orbit is injective and remains at least $n$, suppose there exists $k$ with $L_k+B(n,k)<0$. This hypothesis is equivalent to the absence of injective positive orbits. To see this, take an injective positive orbit and restart at its least visited value $m$. The tail is injective and every term is at least $m$. It has $m>1$ because the orbit through 1 repeats. The presumed strict deficit forces a smaller term in the tail, a contradiction. Conversely, the hypothesis holds vacuously if every positive orbit repeats. For a deterministic rule, a repeat gives a finite periodic tail and therefore boundedness. A bounded positive orbit repeats by the pigeonhole principle. Consequently the forced-deficit hypothesis is another formulation of the universal boundedness branch of the registered reduction.

Add the cycle-exclusion hypothesis that a positive periodic state must belong to $\{1,2,4\}$. Under forced deficit every orbit repeats. If $C^a(n)=C^b(n)$ with $a<b$, then $C^a(n)$ is periodic with period dividing $b-a$. Cycle exclusion puts that state in $\{1,2,4\}$ and the orbit reaches 1. Each hypothesis remains open. The elementary bound (H) records an explicit finite correction at a shifted integer cutoff. Earlier work uses finer arithmetic restrictions on odd states [9] and orbit-sparsity estimates in the unbounded case [4].

The Lean file `HarmonicCriterion.lean` checks this implication for an abstract sound descent certificate $P(n,k)$. Soundness means that a certificate on a positive seed with pairwise distinct first $k$ states forces a smaller iterate by time $k$. The checked theorem `forced_iff_no_injective` is the equivalence between forcing such a certificate on injective orbits restarted at their minimum and the absence of injective positive orbits. The checked theorem `collatz_of_certificate` adds cycle exclusion. The logarithmic estimate (H) and the proof of soundness for the concrete deficit predicate are paper arguments.

## Survivor exhaustion and Dirichlet energy

For positive integers $N$ and nonnegative $k$, define the finite survivor set
$$
S_{k,N}=\{1\le n\le N :
  C^j(n)\ge n\ \text{and}\ C^j(n)\ne1 \text{ for every }0\le j\le k\}.
$$
A seed leaves this set when its orbit first drops below the seed or reaches 1. Positivity of $C$ ensures that a smaller iterate is a smaller positive seed.

### Finite exhaustion criterion
Every positive integer reaches 1 if and only if for every $N$ some $k$ satisfies $S_{k,N}=\varnothing$. If every seed reaches 1, take the largest first hitting time among $1,\ldots,N$. For the reverse implication, suppose a nonhitting seed exists and take the least one, $n_0$. If any orbit value $C^j(n_0)$ were below $n_0$, it would reach 1 by minimality, and then so would $n_0$. Hence $n_0\in S_{k,n_0}$ for every $k$, contradicting exhaustion. The standalone Lean proof uses strong induction to formalize this least-counterexample argument.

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
For $n=m$ the factor is 1. For $n\ne m$ the factor has absolute value at most $1/(H|\log n-\log m|)$, which tends to zero. Since the sum is finite, its large-$H$ limit is $A_{k,N}(2\sigma)$. This diagonal mean is the elementary fixed-polynomial case of classical mean-value estimates for Dirichlet polynomials [6].

For $\sigma>1/2$, the limit of $A_{k,N}(2\sigma)$ as $N\to\infty$ exists because the terms are nonnegative and bounded in sum by the convergent $p$-series at $p=2\sigma$. Its excess over the finite sum is at most $N^{1-2\sigma}/(2\sigma-1)$ for $N\ge1$, by comparison with the integral of $x^{-2\sigma}$ over $[N,\infty)$. This limit decreases with $k$ because the survivor sets decrease with $k$. The three iterated limits, first in $H$, then in $N$, then in $k$, give zero exactly when (S) holds at $p=2\sigma$. Indeed, a uniform bound below $\varepsilon/2$ in (S) passes to the cutoff limit as a bound at most $\varepsilon/2$. In the other direction every finite cutoff is bounded by the cutoff limit, so a cutoff limit below $\varepsilon$ implies the same strict bound simultaneously for every $N$. The Collatz conjecture is therefore equivalent to
$$
\lim_{k\to\infty}\lim_{N\to\infty}\lim_{H\to\infty}
\frac{1}{2H}\int_{-H}^{H}|D_{k,N}(\sigma+it)|^2\,dt=0
$$
for any fixed $\sigma>1/2$. The order of limits is part of this formulation.

The previous stopped-transport formulation [7] keeps seeds until they reach 1. The exhaustion argument here removes seeds as soon as their orbit drops below their initial value. Its reverse implication uses the order of positive integers. A separate obstruction concerns density bounds. Even nested residue classes $q\equiv q_0\pmod{2^{27k}}$ can have fraction $2^{-27k}$ in the setting of the earlier residue-27 count [8] and retain the same cofactor forever. In the residue-27 parametrization this would keep the fixed seed $27+4096q_0$, contributing its strictly positive weight at every sufficiently large cutoff. Thus decay of residue-class fractions leaves the pointwise elimination of each possible survivor open.

The Lean file `SurvivorExhaustion.lean` checks the discrete exhaustion theorem for a general positive iteration rule and its Collatz specialization. The summability, integral identity, and energy criterion above are paper arguments.

## What a counterexample would have to satisfy

If a least nonhitting seed $n_0$ exists, its ordinary orbit stays at or above $n_0$. The checked small table gives $n_0\ge500$. The finite cutoff theorem gives $O_{1200k}(n_0)>756k$ for every $k\ge1$, and $n_0$ contributes at least $n_0^{-p}$ to the survivor mass at every horizon whenever the cutoff covers it. If its orbit is injective, its logarithmic branch sum obeys $L_k+B(n_0,k)\ge0$ for every $k$. If its orbit repeats, the tail enters a periodic orbit outside the distinguished cycle. These consequences show where each argument needs a pointwise input. In particular, Tao's almost-everywhere orbit-minimum result [5] still permits a single least survivor.

## Formalisation and reproducibility

The checked source is built on Lean's `Init` libraries. It defines $C$ by the arithmetic test `n % 2 = 0` and iterates by primitive recursion. On naturals this parity test is equivalent to `Even n` in the registered statement. The released audit checks the standalone statements. The exploratory checks with a direct import of the Formal Conjectures module did not produce verification output.

The module `OddWindowArithmetic.lean` checks the sequence envelope and its cutoff, the ordinary/shortcut endpoint bridge, the exact factor comparison, strict descent, the below-500 table, the ordinary hitting deadline, and the strong-induction implication from the window hypothesis. The ratio comparison has no axiom dependencies. The endpoint bridge and the small-orbit certificate depend on `propext` and `Quot.sound`. The main cutoff, deadline, and conditional convergence depend on `propext`, `Classical.choice`, and `Quot.sound`. The small-orbit table reuses the earlier checked table [8], with an equality of iterates proved in the release.

The module `HarmonicCriterion.lean` formalises a soundness premise for an arbitrary finite descent certificate. It proves `forced_iff_no_injective` and `collatz_of_certificate`. Both use `propext`, `Classical.choice`, and `Quot.sound`. The logarithmic estimate constructs a sound certificate in the paper. The module `SurvivorExhaustion.lean` checks `allHit_iff_finiteExhaustion` and `collatz_iff_finiteExhaustion` with the same three dependencies. The p-series tail and finite cosine integral supply the additional analytic reductions in the paper.

The manuscript is licensed under CC BY 4.0. The Lean sources retain their Apache 2.0 license. The archive preserves the three independently checked sources, their axiom reports, and a combined file generated from them. The combined file was replayed in GitHub Codespaces with Lean 4.33.1, compiler revision `819816b2e0a3bf405af45ae5c7af2491d8f5bee6`, and prints its kernel dependency audit. A representative checked signature, in ASCII Lean notation, is

```lean
theorem dyadic_window_hits_one_by {x k : Nat} (hx : 0 < x)
    (hsize : x < 500 * 2 ^ k)
    (hodd : oddCount x (1200 * k) <= 756 * k) :
    Exists (fun m => And (m <= 2400 * k + 258)
      (iterate ordinary x m = 1))
```

From the unpacked archive with the supplied `lean-toolchain` run

```sh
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

## References

1. J. C. Lagarias, *The 3x+1 Problem and Its Generalizations*, American Mathematical Monthly 92 (1985), 3–23. [DOI](https://doi.org/10.2307/2322189)
2. R. Terras, *A stopping time problem on the positive integers*, Acta Arithmetica 30 (1976), 241–252. [DOI](https://doi.org/10.4064/aa-30-3-241-252)
3. K. G. Monks and J. Yazinski, *The autoconjugacy of the 3x+1 function*, Discrete Mathematics 275 (2004), 219–236. [DOI](https://doi.org/10.1016/S0012-365X(03)00125-0)
4. M. Garcia and F. Tal, *A note on the generalized 3n+1 problem*, Acta Arithmetica 90 (1999), 245–250. [DOI](https://doi.org/10.4064/aa-90-3-245-250)
5. T. Tao, *Almost all orbits of the Collatz map attain almost bounded values*, Forum of Mathematics, Pi 10 (2022), e12. [DOI](https://doi.org/10.1017/fmp.2022.8)
6. H. L. Montgomery and R. C. Vaughan, *Hilbert’s inequality*, Journal of the London Mathematical Society (2) 8 (1974), 73–82. [DOI](https://doi.org/10.1112/jlms/s2-8.1.73)
7. I. Manoharan, *Orbit growth, cycle certificates, and descent criteria for Collatz*, preprint (2026). [SciLayer](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) · [Stopped transport PR](https://github.com/lefttosolve2/open-math-agents/pull/278104)
8. I. Manoharan, *Finite parity-witness counts and a pointwise restriction for Collatz*, preprint (2026). [Version DOI](https://doi.org/10.5281/zenodo.25166722) · [Pinned small-orbit source](https://github.com/ilakkmanoharan/open-math-agents/blob/b7983166c314fff20b22af2a330c5ac7be3a6d98/research/collatz-frontier-prefix-bounds/SmallOrbit.lean)
9. I. Manoharan, *Finite wave damping and parity certificates for Collatz*, preprint (2026). [Version DOI](https://doi.org/10.5281/zenodo.25139702) · [Distinct-odd correction PR](https://github.com/lefttosolve2/open-math-agents/pull/277414)
