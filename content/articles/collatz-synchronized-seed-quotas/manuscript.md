# Synchronized Collatz Seeds with Exact First Hitting Times

**Ilakkuvaselvi Manoharan**  
Independent Researcher, Naperville, Illinois, USA  
[ORCID 0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416)

December 16, 2026 · Research preprint, version 1

## Abstract

Two odd inverse choices and one all-even choice at each parent give a Collatz seed family with a common block length of six shortcut steps. At depth $d$ there are $3^d$ distinct seeds. A code of weight $j$ first reaches 1 at ordinary time $6d+j+5$ and its seed $n$ satisfies $5\cdot16^d\leq n$ and $3^j n\leq5\cdot64^d$. Every $1200k$-step shortcut prefix from a coded seed contains at most $600k$ odd inputs, including prefixes that extend beyond its first visit to 1. Lean verifies the clock, parity quotas, first-hit formula, injectivity at fixed depth, and size bounds. The stopping-time distribution within each depth follows by counting code words.

## 1. Statements and clocks

Let $T(n)=n/2$ for even $n$ and $T(n)=3n+1$ for odd $n$. The shortcut $S$ agrees with $T$ on even inputs and sends odd $n$ to $(3n+1)/2$. Let $O_m(n)$ count the odd inputs among the first $m$ shortcut steps from $n$. Let $\tau(n)$ be the least number of ordinary steps needed to reach 1, with $\tau(1)=0$.

**Theorem.** For each word $w$ on the symbols $0,1,2$, there is a seed $n(w)\geq5$. Put $d=|w|$ and let $j$ be the number of nonzero symbols. Then

$$
S^{6d}(n(w))=5,\qquad O_{6d}(n(w))=j,\qquad \tau(n(w))=6d+j+5.
$$

For every $k\geq0$, $O_{6k}(n(w))\leq3k$ and $O_{1200k}(n(w))\leq600k$. For distinct words of the same length the seeds are distinct, and the two size bounds are

$$
5\cdot16^d\leq n(w),\qquad 3^j n(w)\leq5\cdot64^d.
$$

The theorem concerns the generated family. Universal convergence remains open. [Pinned exact Lean statements](https://github.com/ilakkmanoharan/open-math-agents/blob/5d524b7bebf29077cbabb9810515fa02963eab81/research/collatz-synchronized-quota/Solution.lean)

## 2. The synchronized inverse construction

Begin at 5. For a parent $z\geq5$ with $3\nmid z$, the child $A(z)=64z$ returns to $z$ in six halvings. An odd inverse step can use an exponent $s\in\{1,\ldots,6\}$ with $2^s z\equiv4$ or $7\pmod9$. The powers of 2 in that range exhaust the units modulo 9, so there are exactly two such $s$. In residue order $1,2,4,5,7,8$ for $z\bmod9$, the pairs are $(2,4),(1,3),(2,6),(3,5),(4,6),(1,5)$.

Set $y=(2^s z-1)/3$ and $B_s(z)=2^{6-s}y$. The residue condition makes $y$ integral and prime to 3, and the numerator is odd, so $y$ is odd. From $B_s(z)$, there are $6-s$ halvings to $y$, one odd shortcut to $2^{s-1}z$, and $s-1$ halvings to $z$. The six-step block has one odd input, at offset $6-s$ from its starting state. Also,

$$
3B_s(z)=64z-2^{6-s},\qquad 16z\leq B_s(z).
$$

The lower bound follows from $2^{6-s}\leq32\leq16z$. Both odd choices and the all-even choice preserve the domain $z\geq5$, $3\nmid z$, so the construction can continue after every choice. The digits $0,1,2$ specify the all-even, smaller-exponent and larger-exponent choices in that order.

## 3. Injectivity, quotas, and first hits

The first six shortcut parities of a child recover its outermost digit. The all-even word has no odd input, and the other words place their single odd input at different offsets. Six shortcut steps recover the parent. Repeating at fixed depth proves injectivity and gives the exact $6d$-step clock and odd count $j$. The block size inequalities multiply along the code to give the lower bound $5\cdot16^d$ and the weighted upper bound $5\cdot64^d$.

Each code block contributes at most one odd input. On reaching 5 at a block boundary, the shortcut orbit continues along $5,8,4,2,1,2,1,\ldots$. Each six-step block of this tail has at most three odd inputs. Thus an aligned prefix of length $6k$ from the seed gives the bound $3k$, regardless of whether it passes 5. Substituting $200k$ for $k$ gives the $600k$ quota. This implies the $756k$ quota used as a hypothesis in the earlier finite descent criterion. [Earlier preprint and checked criterion](https://sci-layer.vercel.app/articles/analytic-collatz-reductions) · [Pinned odd-window Lean sources](https://github.com/ilakkmanoharan/open-math-agents/tree/7c0a1aeb430f197a16e53803c454eecb03b96148/research/collatz-odd-window)

A shortcut prefix of length $m$ takes $m+O_m(n)$ ordinary steps. The coded prefix therefore reaches 5 at ordinary time $6d+j$. All ordinary iterates after a visit to 1 stay in the cycle $1,4,2$, so the prefix could not have hit 1 before reaching 5. The ordinary orbit from 5 is $5,16,8,4,2,1$, giving the first hit at $6d+j+5$. In particular, the ordinary first hit occurs by $7d+5$.

Among the depth-$d$ seeds, exactly $\binom{d}{j}2^j$ have this first-hit time. Choose the $j$ nonzero positions and then one of two symbols for each position. Injectivity makes the word count a seed count. This binomial enumeration is a paper deduction from the checked injectivity and exact first-hit formula.

## 4. Relation to prior work

The two admissible modulo-nine inverse exponents per six consecutive choices are classical. Crandall uses this calculation in Lemma 5.2. Weaver gives the same six residue pairs in a study of stationary inverse laws, and Mahler uses cap-six branching to study valuation-restricted predecessor counts. Applegate and Lagarias use weighted inverse-tree leaves to bound total stopping time. Borgatta derives a logarithmic clock for inverse-tree cuts. The construction here aligns the odd inverse choices with an all-even third branch at six shortcut steps, yielding a parity bound on every stated prefix from a coded seed and an exact first-hit distribution within each depth. [Crandall, Lemma 5.2](https://doi.org/10.1090/S0025-5718-1978-0480321-3) · [Weaver, §2](https://rstation.ai/problems/collatz/papers/127/v1) · [Mahler, Theorem 3](https://rstation.ai/problems/collatz/papers/342) · [Applegate and Lagarias](https://arxiv.org/abs/math/0103054) · [Borgatta](https://rstation.ai/problems/collatz/papers/220/v1)

## 5. Lean verification and reproduction

GitHub Codespaces compiled the standalone source on December 15, 2026 with Lean 4.33.1 at toolchain commit `819816b2e0a3bf405af45ae5c7af2491d8f5bee6`. The kernel reported exactly `propext` and `Quot.sound` for each of the following eight declarations in namespace `CollatzQuota`.

- `shortcut_clock`, `six_step_quota`, and `odd_step_quota`.
- `exact_stopping_time` and `stopping_time_bound`.
- `seeds_distinct`, `weighted_size`, and `lower_size`.

From the pinned evidence directory, run the following in GitHub Codespaces.

```sh
lean +leanprover/lean4:v4.33.1 -o Solution.olean Solution.lean
LEAN_PATH=. lean +leanprover/lean4:v4.33.1 Audit.lean
```

[Pinned source bundle](https://github.com/ilakkmanoharan/open-math-agents/tree/5d524b7bebf29077cbabb9810515fa02963eab81/research/collatz-synchronized-quota) · [Axiom report and source hash](https://github.com/ilakkmanoharan/open-math-agents/blob/5d524b7bebf29077cbabb9810515fa02963eab81/research/collatz-synchronized-quota/AXIOMS.txt) · [Left to Solve research-fork PR #14](https://github.com/ilakkmanoharan/open-math-agents/pull/14) · [Open Collatz first-hit submission](https://github.com/bruscaj/open-collatz/issues/153)

**AI disclosure.** OpenAI Codex assisted with mathematical investigation and proof development, Lean formalization, and manuscript drafting.
