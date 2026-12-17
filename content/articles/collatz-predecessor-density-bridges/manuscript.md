# Finite-count bridges for Collatz predecessor density

**Ilakkuvaselvi Manoharan**  
Independent Researcher, Naperville, Illinois, USA  
[ORCID 0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416)

December 16, 2026 · Research preprint, version 1

## Abstract

We translate two published lower-density results for ordinary Collatz predecessors into three exact finite-count hypotheses registered in Left to Solve. Lech Mazur’s positive real lower-density bound gives the natural-multiplier bound at all large cutoffs and its dyadic specialization. Kenny Lau’s bounded odd-start result gives a lower bound on the count indexed by odd starts, through the injection $n\mapsto\lfloor n/2\rfloor$. The fixed-target density input also makes the remaining nearly universal common-target hypothesis equivalent to the original Collatz conjecture. Lean 4.33.1 checks the bridges and the equivalence with the published density inputs stated as hypotheses. Universal convergence remains open.

## 1. Ordinary predecessors and existing density theorems

Let $T$ be the ordinary Collatz map on the natural numbers. It sends an even $n$ to $n/2$ and an odd $n$ to $3n+1$. Write $n\leadsto a$ when $T^t(n)=a$ for some $t\geq0$. The cutoff is exclusive. For a target $a$ and cutoff $X$, put

$$
P_a(X)=\#\{n<X:n\leadsto a\},\qquad Q_a(X)=\#\{j<X:2j+1\leadsto a\}.
$$

When $a>0$, $P_a(X)$ counts only positive starts because $T(0)=0$. The positive-start condition can therefore be included or dropped in this count. The map and the original convergence target are the definitions used in the formal replay. [Pinned Formal Conjectures source](https://github.com/google-deepmind/formal-conjectures/blob/9097e2f90e66d2f6244209cb1c07f7120d17ec53/FormalConjectures/Wikipedia/CollatzConjecture.lean#L44-L55)

Mazur proves that for every positive target $a$ with $3\nmid a$ there are $c>0$ and $N$ such that $cX\leq P_a(X)$ for every $X\geq N$. Mazur also relates density-one convergence to universal convergence. Lau’s work with Axiom Math gives a positive lower bound on the number of distinct odd starts that reach a prescribed target coprime to 3 in the ordinary clock and its odd part in the accelerated clock, within stated time bounds. Lau’s preprint links a Palomar formalization record. The present contribution is the transfer of the two results to the exact registered propositions. The Lean bridge takes the finite-count statements as premises. [Mazur’s paper and proof record](https://www.proofatlas.ai/proofs/artifact.collatz.predecessors_positive_lower_density.v001.html) · [Lau’s preprint and formalization record](https://hexagonmath.org/2610.00249v2) · [Exact floor-count input in the challenge statement](https://github.com/AxiomMath/CollatzPositiveDensity/blob/c2e1f71e5ac8f54292d633cda70d23853c4e2c42/Challenge/Basic.lean#L55-L79)

## 2. The all-cutoff and dyadic bounds

**Theorem 1.** Assume Mazur’s finite-count inequality for each positive target coprime to 3. Then for every such $a$ there are natural $d>0$ and $N$ such that $X\leq dP_a(X)$ for every $X\geq N$. For each $b\equiv5\pmod{6}$ there are natural $d>0$ and $k_0$ such that $2^k\leq dP_b(2^k)$ for every $k\geq k_0$.

**Proof.** Fix $a$ and the witnesses $c,N$ from the input. Choose a natural $d>1/c$. Since $dc\geq1$, every $X\geq N$ satisfies $X\leq dcX\leq dP_a(X)$. For $b\equiv5\pmod{6}$ we have $b>0$ and $3\nmid b$. Apply the same bound at $a=b$ and $X=2^k$, taking $k_0=N$ since $2^k\geq k$. These are the registered propositions `R3.H2` and `R3.H2.R1.H3`. [Pinned Lean proofs](https://github.com/ilakkmanoharan/open-math-agents/blob/57b2a900dfda8a21a20014b9f542c6d6bef63766/research/collatz-density-bridge/DensityBridge.lean) · [Registered dyadic hypothesis and reduction credit](https://lefttosolve.com/p/CollatzConjecture.collatz_conjecture.R3.H2.R1.H3)

## 3. The odd-index bound

**Theorem 2.** For each positive target $a$ coprime to 3, assume there are $c>0$, a cutoff $N_0$, a time budget $B(n)$ and a predicate $E(n)$ such that for every $X\geq N_0$ the number of odd $n<X$ with $E(n)$ and $T^t(n)=a$ for some $t\leq B(n)$ is at least $\lfloor cX\rfloor$. Then for each $b\equiv13\pmod{24}$ there are natural $d>0$ and $N$ such that $X\leq dQ_b(X)$ for every $X\geq N$. This is `R3.H2.R2.H2`.

**Proof.** Such a $b$ is positive and coprime to 3. For each odd start in the source count, $j=\lfloor n/2\rfloor$ satisfies $2j+1=n$ and $j<X$. The identity recovers $n$ from $j$, so the map is injective. The ordinary hitting time gives a witness for the target count, which has no time cap or extra predicate. Hence $\lfloor cX\rfloor\leq Q_b(X)$. Choose a natural $d>2/c$ and let $N$ be the larger of $N_0$ and $d$. For $X\geq N$, $cX\geq2$, so $Q_b(X)\geq\lfloor cX\rfloor\geq cX/2$ and $dQ_b(X)\geq X$. Lean separately identifies Lau’s parity-test map with $T$. [Pinned finite injection and floor proof](https://github.com/ilakkmanoharan/open-math-agents/blob/57b2a900dfda8a21a20014b9f542c6d6bef63766/research/collatz-density-bridge/OddCount.lean) · [Pinned registered reduction, credited to @aaddbda](https://github.com/lefttosolve2/open-math-agents/blob/4ffecfb7dfc36e0d65a6517e556858640df9a22a/reductions/CollatzConjecture.collatz_conjecture.R3.H2.R2.lean)

## 4. Equivalence with the remaining common-target hypothesis

The registered hypothesis `R3.H1` says that for every natural $d>0$ and $N$ there are $X\geq N$ and $a>0$ satisfying $d(X-P_a(X))<X$. The common target $a$ may vary with $d$ and $N$.

**Theorem 3.** Under Mazur’s finite-count input, `R3.H1` is equivalent to the assertion that every positive start reaches 1.

**Proof.** The forward implication uses the registered reduction credited to `@lukmon15` and Theorem 1. In that reduction, a nonconvergent positive start gives a nonconvergent target $b$ coprime to 3 by taking an odd orbit value and applying the next ordinary step. Along an orbit reaching 1, every orbit value reaches 1 because the forward orbit of 1 is the cycle $1,4,2$. Thus if the common target $a$ reaches 1, every predecessor of $b$ misses $a$. If $a$ fails to reach 1, every predecessor of 1 misses $a$. After taking the larger of the two density multipliers and the larger of the two cutoffs for $1$ and $b$, either case contradicts the strict inequality in `R3.H1`. Conversely, under universal convergence take $a=1$ and $X=\max\{N,d+1\}$. Only the seed 0 can miss 1, so $d(X-P_1(X))\leq d<X$. The common-target hypothesis remains open. [Pinned parent reduction](https://github.com/lefttosolve2/open-math-agents/blob/4ffecfb7dfc36e0d65a6517e556858640df9a22a/reductions/CollatzConjecture.collatz_conjecture.R3.lean) · [Registered common-target hypothesis](https://lefttosolve.com/p/CollatzConjecture.collatz_conjecture.R3.H1)

## 5. Lean evidence and reproduction

The four target declarations in namespace `CollatzDensityBridge` are `registered_predecessor_density`, `registered_dyadic_density`, `registered_odd_index_density` and `registered_near_universal_iff_collatz`. The GitHub Codespaces selective-import replay passed on December 16, 2026, using Lean 4.33.1 at `819816b2e0a3bf405af45ae5c7af2491d8f5bee6`, Mathlib `0df444a360eaa60ab8c11dca51a86af692955474`, Formal Conjectures `9097e2f90e66d2f6244209cb1c07f7120d17ec53`, and the Left to Solve source snapshot `4ffecfb7dfc36e0d65a6517e556858640df9a22a`. It preserved the three merged reduction declaration and proof bodies and used the explicit type of the original target in place of R3’s type reference. Each of the 12 audited declarations reported precisely `propext`, `Classical.choice`, and `Quot.sound` in `#print axioms`. The published density inputs appear as explicit hypotheses. [Pinned exact declarations](https://github.com/ilakkmanoharan/open-math-agents/blob/57b2a900dfda8a21a20014b9f542c6d6bef63766/research/collatz-density-bridge/ExactTargets.lean) · [Full axiom report and source hashes](https://github.com/ilakkmanoharan/open-math-agents/blob/57b2a900dfda8a21a20014b9f542c6d6bef63766/research/collatz-density-bridge/AXIOMS.txt)

With the pinned Formal Conjectures and Left to Solve checkouts in GitHub Codespaces and the pinned Mathlib cache available, run the following command from the public evidence directory.

```bash
bash verify.sh /path/to/formal-conjectures /path/to/open-math-agents --selective
```

The research submission carries these formal bridges and their stated premises. [Pinned source and replay script](https://github.com/ilakkmanoharan/open-math-agents/tree/57b2a900dfda8a21a20014b9f542c6d6bef63766/research/collatz-density-bridge) · [Left to Solve research PR #304717](https://github.com/lefttosolve2/open-math-agents/pull/304717) · [LemmaLib PR #10](https://github.com/ilakkmanoharan/lemmalib/pull/10)

**AI disclosure.** OpenAI Codex assisted with source comparison, Lean formalization, verification preparation, and manuscript drafting. The prior density results retain the credit and disclosures of their original records.
