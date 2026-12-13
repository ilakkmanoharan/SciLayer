# Descent, Halving Blocks, and Valuation-Word Cutoffs for Collatz

**Ilakkuvaselvi Manoharan**  
Independent Researcher, Naperville, Illinois, USA  
[ORCID 0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416)  
December 12, 2026

## Abstract

We relate six ways to organize the first-descent problem for the classical Collatz map. Exact formulas record the initial run of odd inputs with one halving, the subsequent halving block, and the full affine recurrence along any finite odd-only itinerary. A rational dissipation test is equivalent, on eligible odd seeds, to the ordinary-time prefix test in Left to Solve's registered hypothesis R2.H2. We translate the author's earlier shortcut parity sieve to odd-only valuation words. Each word specifies one residue class, and the starts avoiding descent form exactly the part of that class below a computable cutoff, or the whole class when no prefix has a contracting coefficient. The universal Collatz conjecture remains open.

## 1. Ordinary and accelerated descent

For positive integers define the ordinary map $T(n)=n/2$ for even $n$ and $T(n)=3n+1$ for odd $n$. For positive odd integers define the odd-only map

$$
S(n)=\frac{3n+1}{2^{v_2(3n+1)}}.
$$

One $S$-step consists of an odd $T$-step and all its following halvings. A first ordinary descent from an odd starting value occurs during a halving run. The endpoint of that run is no larger than the first smaller value. Therefore an odd seed descends in ordinary time exactly when it descends at some $S$-endpoint. Even seeds above 1 descend in one ordinary step.

**Proposition 1 (R1).** Universal strict descent, $\forall n>1\,\exists j\ge1,\ T^j(n)<n$, is equivalent to the Collatz conjecture.

If every orbit reaches 1, every seed above 1 has a strict descent. For the converse, strong induction on $n$ applies because a lower iterate is still positive and its orbit is a tail of the original orbit. The base $n=1$ is immediate. The same proof applies to odd seeds with $S$, and repeatedly halving even seeds reduces them to the odd case. This is the natural-number rank instance of the author's earlier geometric descent criterion. [Left to Solve target](https://lefttosolve.com/p/CollatzConjecture.collatz_conjecture) · [Geometric descent research note](https://sci-layer.vercel.app/articles/collatz-geometric-descent-research-note)

## 2. Exactly when the first one-halving run ends

**Proposition 2 (R2).** If $n=4q+1>1$, then $T^3(n)=3q+1<n$. For every odd $n\ge1$, write $n+1=2^r u$, with $r\ge1$ and $u$ positive and odd. Its first $r-1$ odd-only transitions use exactly one halving each. The $r$-th uses at least two.

The first claim follows from $3(4q+1)+1=4(3q+1)$. For the second, at the $j$-th odd state for $0\le j<r$, the shifted state is $S^j(n)+1=3^j2^{r-j}u$. When $j+1<r$, the expression $3S^j(n)+1=2(3^{j+1}2^{r-j-1}u-1)$ has an odd factor in parentheses, so one halving gives the next odd state and maintains the formula. When $j=r-1$, the parenthetical factor is $3^r u-1$, which is positive and even. The first opportunity for two successive halvings is therefore fixed by $v_2(n+1)$. Those halvings can leave the orbit above its seed, as with the first block from 7 in Proposition 5.

## 3. Exact dissipation and its integer form

Put $x_i=S^i(n)$, $a_i=v_2(3x_i+1)$, and $A_k=\sum_{i=0}^{k-1}a_i$. Define $C_0=0$ and $C_{j+1}=3C_j+2^{A_j}$.

**Proposition 3 (R3).** The following formulas hold for each $k\ge0$.

$$
2^{A_k}x_k=3^k n+C_k,\qquad
C_k=\sum_{j=0}^{k-1}3^{k-1-j}2^{A_j}.
$$

$$
\log_2(x_k/n)=k\log_2 3-A_k+
 \sum_{i=0}^{k-1}\log_2\left(1+\frac{1}{3x_i}\right).
$$

Multiplying $2^{a_j}x_{j+1}=3x_j+1$ by $2^{A_j}$ yields the first formula by induction. Dividing one step by $x_i>0$, then taking base-two logarithms and summing, gives the second. Either formula tests strict descent. In integers the exact test is $3^k n+C_k<2^{A_k}n$.

Universal eventual strict dissipation for odd $n>1$ is thus equivalent to universal strict descent. The logarithm records the accumulated multiplication and division with an exact additive correction. The proof relies on the integer recurrence. Related affine and finite-budget formulas occur in the classical stopping-time literature and the author's earlier work. [Lagarias survey](https://arxiv.org/abs/2111.02635) · [Tao, Syracuse iteration and offset](https://doi.org/10.1017/fmp.2022.8) · [Fractal energy and first descent](https://sci-layer.vercel.app/articles/collatz-fractal-energy-first-descent)

## 4. An integer prefix test and the registered R2.H2

**Proposition 4 (R4).** If $n$ is odd, $n\ge1000$, and some $k$ satisfies

$$
3001^k<2^{A_k}1000^k,
$$

then $x_i<n$ for some $1\le i\le k$. Indeed, if every $x_i$ through $k$ stays at least $n$, then each factor $3+1/x_i\le3001/1000$. Multiplying the step identities gives $2^{A_k}x_k\le n(3001/1000)^k$. The strict budget inequality gives $x_k<n$, a contradiction.

The registered Left to Solve hypothesis R2.H2 asks for an ordinary prefix with $3001^o<2^e1000^o$, where $o$ and $e$ count odd and even inputs in that prefix. Its eligible seeds satisfy $n\ge1000$, $n\bmod32\in\{7,15,27,31\}$, and $n\bmod3\ne2$. An accelerated prefix of $k$ transitions has ordinary length $k+A_k$ with $o=k$ and $e=A_k$. Conversely, an ordinary witness ending in the middle of a halving run can be extended to the next odd endpoint with the same odd count and a larger even count. An ordinary witness ending at an odd state is already complete. Thus, for each eligible seed, the registered prefix requirement and the accelerated requirement are equivalent. The formal bridge to the registered hypotheses would have to use the registry's own definitions. [Exact registered R2.H2 statement](https://lefttosolve.com/p/CollatzConjecture.collatz_conjecture.R2.H2)

If an odd orbit reaches 1, this budget eventually holds. After that hit, each further $S$-step stays at 1 and adds two halvings, multiplying the ratio $2^{A_k}1000^k/3001^k$ by $4000/3001>1$. For all odd starts at least 1000, the universal budget would force descent above the cutoff. The verified finite hypothesis R2.H1 supplies convergence below 1000 and strong induction then gives convergence everywhere. The registered R2.H2 uses fewer residue classes and relies on the surrounding registered reduction. Both universal budget questions still require the corresponding witnesses for all eligible seeds. [Root R2 and its finite H1](https://lefttosolve.com/p/CollatzConjecture.collatz_conjecture#reductions)

## 5. The full odd-to-odd block and its endpoints

For $n+1=2^r u$ as in Proposition 2, put $s=v_2(3^r u-1)$.

**Proposition 5 (R5).** The first block consisting of the one-halving run and the next complete odd-only transition ends at

$$
B(n)=\frac{3^r u-1}{2^s}=S^r(n)=T^{2r+s}(n).
$$

At the last odd input of the block, the ordinary odd step gives $2(3^r u-1)$, so exactly $1+s$ successive halvings take it to $B(n)$. There are $r-1$ earlier odd steps with one halving each. This accounts for the time $2(r-1)+1+(1+s)$. For $n=7$, the first block ends at 13, and the second ends at 5. The author's earlier shortcut block uses one further halving after the odd shortcut run. The complete block here continues until the next odd state. [Earlier block research and pinned source](https://github.com/ilakkmanoharan/open-math-agents/tree/5bd217299386dfa2a9a77ef1346bf69bdc02f686/research/collatz-finite-wave-correction) · [Finite wave damping preprint](https://sci-layer.vercel.app/articles/collatz-finite-wave-damping)

The odd states during the one-halving run are increasing because $(3x+1)/2>x$. In the final run of halvings, values decrease to the block endpoint. The minimum over any block is attained at its start or its end. It follows that an odd seed $n>1$ has an ordinary descent exactly when $B^j(n)<n$ for some $j\ge1$. Universal block descent is open and would suffice for Collatz by Proposition 1.

## 6. Residue cylinders and the exact survival cutoff

A valuation word $w=(a_0,\ldots,a_{k-1})$ of positive integers specifies the first $k$ odd-only valuations. For this word, all $A_j$ and $C_j$ through depth $k$ are constants. Let $R(w)$ be the positive odd starts realizing $w$, and let $F(w)$ be the starts in $R(w)$ exceeding 1 with $S^j(n)\ge n$ for all $1\le j\le k$. The author's earlier shortcut parity sieve uses every shortcut step. Here, a valuation $a$ encodes one odd shortcut step followed by $a-1$ even shortcut steps, and the terminal odd parity fixes the modulus at $2^{A_k+1}$. Each encoded block has its minimum at one of its endpoints, so testing survival at these endpoints implements the earlier sieve in the odd-only coordinates. [Prior shortcut cylinder cutoff and infinite-branch criterion](https://sci-layer.vercel.app/articles/collatz-fractal-energy-first-descent)

**Proposition 6 (R6).** A word $w$ specifies exactly one odd residue class $R(w)$ modulo $2^{A_k+1}$. Define

$$
U(w)=\min_{\substack{1\le j\le k\\ 2^{A_j}>3^j}}
\left\lfloor\frac{C_j}{2^{A_j}-3^j}\right\rfloor,
$$

with $U(w)=+\infty$ when the index set is empty. Then

$$
F(w)=\{n\in R(w)\mid 1<n\le U(w)\}.
$$

For the residue statement, the empty word gives the odd class modulo 2. If $n=r+2^{A_k+1}q$ realizes a word of length $k$, choose the least positive representative $r$ of its class. Proposition 3 gives $S^k(n)=c+2\cdot3^kq$, where $c=S^k(r)$. To append a valuation $a\ge1$, require $3S^k(n)+1\equiv2^a\pmod{2^{a+1}}$. After dividing by two this is the linear congruence

$$
\frac{3c+1}{2}+3^{k+1}q\equiv2^{a-1}\pmod{2^a}.
$$

Its coefficient $3^{k+1}$ is invertible modulo $2^a$, so it specifies exactly one $q$-class and hence one lift modulo $2^{A_k+a+1}$. This is the odd-only version of classical parity coding. [Terras, stopping-time residue structure](https://doi.org/10.4064/aa-30-3-241-252) · [Lagarias survey](https://arxiv.org/abs/2111.02635)

For the cutoff, using the affine identity at each prefix gives

$$
S^j(n)\ge n\ \Longleftrightarrow\ (2^{A_j}-3^j)n\le C_j .
$$

When $2^{A_j}\le3^j$, every positive $n$ satisfies the inequality. Each $2^{A_j}>3^j$ contributes an upper bound on $n$. Intersecting these bounds with the residue class and $n>1$ proves the formula. A cylinder with a contracting prefix therefore has finitely many survivors, possibly zero. A cylinder for which every prefix has multiplicative coefficient at least 1 has unboundedly many finite-depth survivors.

**Proposition 7 (open criterion).** Universal strict descent is equivalent to unbounded least survivors along every infinite valuation word whose every finite prefix has at least one survivor.

Along such a word, $F(w_{k+1})\subseteq F(w_k)$ and the least survivors are nondecreasing integers. If the least survivors are bounded, they are constant from some depth on. That fixed positive odd start exceeds 1, belongs to all survivor sets, and never descends. Conversely, any non-descending odd seed supplies such a word and an upper bound for all its least survivors. In particular, if an infinite word has nonempty survivor sets at every depth and contains even one contracting affine prefix, that word supplies a non-descending positive seed. The divisibility cylinders alone do not resolve the existence of such a word. The author's earlier shortcut parity work gives explicit arbitrarily long finite plateaus of least survivors and records separately the all-depth problem. [Backward Collatz fractal and plateau proof](https://sci-layer.vercel.app/articles/backward-collatz-fractal-descent) · [Lean-verified finite four-block minimum](https://sci-layer.vercel.app/articles/collatz-parity-fractals-lean-15-block-minimum)

## Formal evidence and disclosure

Lean 4.33.1 checked the companion `CollatzFoundations.lean` in GitHub Codespaces against Mathlib commit `0df444a360eaa60ab8c11dca51a86af692955474`. The following declarations are in the `CollatzFoundations` namespace.

| Checked declarations | Reported kernel axioms |
| --- | --- |
| affine_orbit | propext |
| descent_mod_four_one, shortcut_odd_run_parities, block_endpoint, threshold_forces_prefix_descent | propext, Quot.sound |
| eventual_descent_iff, survives_affine_iff, contracting_prefix_cutoff | propext, Classical.choice, Quot.sound |

From a Lake project with the specified Mathlib revision, run `lake env lean` with the path to `CollatzFoundations.lean` to reproduce the declaration output. The residue lifting, full word and infinite-path arguments, exact equivalence to the registry's prefix form, and logarithmic expression are paper proofs. The universal hypotheses in this paper remain open.

- For the exact maximal halving block, the formal evidence covers the parity of the one-halving run, its termination, and the endpoint in ordinary time. [Left to Solve #278116](https://github.com/lefttosolve2/open-math-agents/pull/278116) · [LemmaPilot #23](https://github.com/ilakkmanoharan/LemmaPilot/pull/23) · [Pinned source and axiom report](https://github.com/lefttosolve2/open-math-agents/tree/df26e7a60c1291058c6614265e0d2875f155fd88/research/collatz-maximal-halving-blocks/Formal)
- For accelerated affine prefixes, the evidence covers the exact identity, integer survival test, cutoff for a contracting prefix, and rational budget implication. [Left to Solve #278103](https://github.com/lefttosolve2/open-math-agents/pull/278103) · [LemmaPilot #21](https://github.com/ilakkmanoharan/LemmaPilot/pull/21) · [Pinned source and axiom report](https://github.com/lefttosolve2/open-math-agents/tree/01e6f8d9a02e30d702a71c0bf9127be83173c4e4/research/collatz-accelerated-survivor-cutoff/Formal)

OpenAI Codex drafted most of this paper and assisted with formalization. The work draws on Ilakkuvaselvi Manoharan's research program and the shared Collatz roadmap. The earlier mathematical results are cited at their point of use. [Shared research discussion](https://chatgpt.com/share/6b1df6ea-6fa8-83ea-bef9-ebb77dd7d69d)
