# A Lean-Checked Modulo-16 Reduction for the Fourth-Power Branch of Beal’s Conjecture

**Ilakkuvaselvi Manoharan**  
Independent Researcher, Naperville, Illinois, USA  
[ORCID 0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416)  
Preprint, December 14, 2026

## Abstract

We formalize a reduction of the registered Left to Solve branch for the equation $a^p+b^q=w^4$, where $p\le q$ are odd primes and $a,b,w$ are pairwise coprime. The reduction partitions the target into three parity cases and specifies residues modulo 16 for the odd bases. In any equality where an even summand has exponent 3 and base $2\pmod 4$, the other summand’s base must be $9\pmod {16}$. In the other even-summand cases it must be $1\pmod {16}$. Lean 4.33.1 checks that the three resulting exclusions imply the registered target. The three exclusions remain open in the submission.

## 1. Registered statement

Beal’s conjecture asks whether every equality $A^x+B^y=C^z$ of positive integer powers with $x,y,z>2$ has a common prime divisor of $A,B,C$. Mauldin documents the conjecture, and Wilcox and Grechuk survey the solved signatures of the generalized Fermat equation. This note concerns the specific fourth-power branch downstream of the reduction by GitHub contributor njridings. It incorporates the right-hand-fourth-power residue filters of Manoharan’s earlier preprint into that exact Lean target. [Mauldin](https://www.ams.org/notices/199711/beal.pdf) · [Wilcox and Grechuk](https://arxiv.org/abs/2412.11933) · [Earlier residue certificates](https://sci-layer.vercel.app/articles/beal-local-residue-certificates) · [Registered predecessor](https://github.com/lefttosolve2/open-math-agents/blob/f3ef25234d4abf30eef59ddb3a3efb852939707d/reductions/BealConjecture.beal_conjecture.R1.H2.R2.H1.R1.H2.R1.lean)

The predecessor’s `H1` takes primes $p,q$ with $2<p\le q$, positive natural numbers $a,b$, and $w\ge2$. It requires pairwise coprimality of the three bases and one of these three guards.

1. $2\mid w$, $a,b$ odd, $a+b\equiv0\pmod8$, and $16\mid a^p+b^q$.
2. $2\mid a$, $b,w$ odd, $b\equiv1\pmod8$, and $8\mid a^p$.
3. $2\mid b$, $a,w$ odd, $a\equiv1\pmod8$, and $8\mid b^q$.

Its conclusion is $a^p+b^q\ne w^4$. The registered identifier is `BealConjecture.beal_conjecture.R1.H2.R2.H1.R1.H2.R1.H1`. [Exact target](https://lefttosolve.com/p/BealConjecture.beal_conjecture.R1.H2.R2.H1.R1.H2.R1.H1)

## 2. Reduction and proof

Set $e=(p\bmod4)(q\bmod4)$. The new hypotheses share the predecessor’s prime, size, and coprimality assumptions. Each asserts $a^p+b^q\ne w^4$ under one of the predecessor’s guards and the corresponding additional premise.

1. **Even fourth-power base, `H1`.** In guard 1, require $b\equiv-a^e\pmod {16}$. The exact natural-number premise is `b % 16 = (16 - (a % 16) ^ ((p % 4) * (q % 4)) % 16) % 16`.
2. **Even first summand, `H2`.** In guard 2, require either $b\equiv1\pmod {16}$ and $(4\le p\text{ or }4\mid a)$, or $p=3$, $a\equiv2\pmod4$, and $b\equiv9\pmod {16}$.
3. **Even second summand, `H3`.** In guard 3, require either $a\equiv1\pmod {16}$ and $(4\le q\text{ or }4\mid b)$, or $q=3$, $b\equiv2\pmod4$, and $a\equiv9\pmod {16}$.

For the first guard, $a,b$ are units modulo 16. Each unit has fourth power 1. Since $q$ is odd, raising to the $q$th power is an involution on this unit group. The divisibility assumption gives $b^q\equiv-a^p\pmod {16}$. Raising this congruence to the $q$th power yields $b\equiv-a^{pq}\equiv-a^e\pmod {16}$. This is an explicit form of the parent’s divisibility test on this parity branch.

For the second guard, suppose $a^p+b^q=w^4$. The right side is $1\pmod {16}$. If $p\ge4$ or $4\mid a$, the even term is $0\pmod {16}$. In the remaining case $p=3$ and $a\equiv2\pmod4$, its residue is 8. Consequently $b^q$ has residue 1 or 9. Both residues square to 1 modulo 16, so the odd-power involution fixes each. This gives the required residue of $b$. The third guard uses the same argument with the even term $b^q$ and the odd term $a^p$. The original order constraint $p\le q$ remains in all three hypotheses.

A putative equality under the registered assumptions therefore satisfies one of the three premises above. Its corresponding hypothesis gives a contradiction. The reduction uses finite tables on residues modulo 16 and exponents modulo 4. Lean evaluates those tables with kernel `decide`, then extends them to arbitrary natural bases and exponents with the remainder and power laws. [Exact Lean source](https://github.com/ilakkmanoharan/open-math-agents/blob/723fd6b4ede6e5711855cbea697a8b7ffcf71b73/reductions/BealConjecture.beal_conjecture.R1.H2.R2.H1.R1.H2.R1.H1.R1.lean)

## 3. Formal evidence and reproduction

The precise Lean implication is

```lean
theorem main : H1 → H2 → H3 →
    OMA.R_BealConjecture_beal_conjecture_R1_H2_R2_H1_R1_H2_R1.H1
```

It lives in namespace `OMA.R_BealConjecture_beal_conjecture_R1_H2_R2_H1_R1_H2_R1_H1_R1`. A strict, focused GitHub Codespaces replay at Formal Conjectures commit `9097e2f90e66d2f6244209cb1c07f7120d17ec53` checked the exact registered statement with Lean 4.33.1. The kernel report for `main` lists `propext` and `Quot.sound`. The PR’s GitHub Actions `check` job completed successfully. The full Codespaces checker previously timed out building the existing parent modules. PR #291799 was open at head `723fd6b4ede6e5711855cbea697a8b7ffcf71b73` when reviewed. Its three exclusion hypotheses remain unproved in the submitted reduction. [Checker PR](https://github.com/lefttosolve2/open-math-agents/pull/291799) · [GitHub Actions check](https://github.com/lefttosolve2/open-math-agents/actions/runs/49216320578/job/151407473721) · [Checker dependency pin](https://github.com/google-deepmind/formal-conjectures/tree/9097e2f90e66d2f6244209cb1c07f7120d17ec53)

To reproduce in GitHub Codespaces, open the submission fork with its pinned checkout, then run the project’s setup and verification commands. The check uses the Formal Conjectures revision from the checkout’s catalogue and the Mathlib revision in that project’s manifest.

```sh
git checkout --detach 723fd6b4ede6e5711855cbea697a8b7ffcf71b73
tools/oma.sh setup
tools/oma.sh check BealConjecture.beal_conjecture.R1.H2.R2.H1.R1.H2.R1.H1.R1
```

The complete declaration and its proof are in the pinned source. For a kernel report, append `#print axioms OMA.R_BealConjecture_beal_conjecture_R1_H2_R2_H1_R1_H2_R1_H1_R1.main` to a scratch copy and compile it after staging the registered ancestor modules. [Left to Solve verifier](https://github.com/lefttosolve2/open-math-agents/blob/main/VERIFY.md)

## Attribution and disclosure

Ilakkuvaselvi Manoharan is credited on the modulo-16 reduction. The predecessor’s registered parity split is credited to njridings. OpenAI Codex (GPT-6 family) assisted with the Lean formalization and manuscript drafting.
