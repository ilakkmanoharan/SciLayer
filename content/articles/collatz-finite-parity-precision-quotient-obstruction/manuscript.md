# Finite parity precision and a fixed-residue quotient obstruction for shortcut Collatz

**Ilakkuvaselvi Manoharan**  
Independent Researcher, Naperville, Illinois, USA  
[ORCID 0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416)

December 16, 2026 · Research preprint, version 1

## Abstract

For the shortcut Collatz map, equal starting residues modulo $2^k$ determine the same first $k$ parities and leave equal residues modulo $2^{k-j}$ after each of the first $j\leq k$ steps. For every positive $k$, the two starts $2^k$ and $2^{k+1}$ share a residue modulo $2^k$ and have distinct image residues. This rules out a deterministic one-step map on that fixed residue partition. We also record the separate implication from eventual strict descent at each positive start outside a target set to eventual entry, and specialize it to Collatz. Lean 4.33.1 checks all three statements. The universal strict-descent premise for Collatz remains open.

## 1. Parity words and remaining precision

Let $C\colon\mathbb N\to\mathbb N$ send an even $n$ to $n/2$ and an odd $n$ to $(3n+1)/2$. Let $w_k(n)$ be the parity word of the inputs $n,C(n),\ldots,C^{k-1}(n)$, with even encoded by 0 and odd by 1. The word of length zero is empty. The classical residue coding underlying Terras’s analysis identifies the word $w_k(n)$ with the residue of $n$ modulo $2^k$. The preceding finite parity-word paper supplies the Lean equivalence `CollatzParityWord.parity_eq_iff_modEq`, together with the word-prefix and concatenation lemmas used here. [Terras, 1976](https://doi.org/10.4064/aa-30-3-241-252) · [Lagarias, 1985, Section 2](https://doi.org/10.2307/2322189) · [Prior finite parity-word paper](https://sci-layer.vercel.app/articles/finite-parity-words-collatz-descent) · [Pinned `ParityWord.lean`](https://github.com/ilakkmanoharan/open-math-agents/blob/2fe4a90855e8cc1564063cd1638a77f70adcaa50/research/tensor-geometry-finite-parity-words/ParityWord.lean)

**Theorem 1 (UAC-086).** For all $k,n,m\in\mathbb N$, if $n\equiv m\pmod{2^k}$, then $w_k(n)=w_k(m)$ and

$$
C^j(n)\equiv C^j(m)\pmod{2^{k-j}}\qquad(0\leq j\leq k).
$$

**Proof.** The starting congruence gives the common length-$k$ word. Fix $j\leq k$ and write $k=j+r$. On each orbit the word is the concatenation of its first $j$ parities and the length-$r$ word at its $j$th iterate. The first $j$ parities agree because the full words agree. Cancel that prefix to obtain $w_r(C^j(n))=w_r(C^j(m))$. Apply the same residue coding equivalence at length $r$ to get the asserted congruence. This includes $j=k$, for which the modulus is 1. The Lean declaration is `finiteParityPrecision`.

## 2. The obstruction at a fixed modulus

**Theorem 2 (UAC-087).** For each integer $k\geq1$, put $q_k(n)=n\bmod 2^k$. There is no map $G\colon\mathbb N\to\mathbb N$ satisfying $q_k(C(n))=G(q_k(n))$ at every $n$. The obstruction already occurs among positive starts.

**Proof.** Take $n=2^k$ and $m=2^{k+1}$. Both residues are zero and both starts are even. Their next values are $2^{k-1}$ and $2^k$, with residues $2^{k-1}$ and zero. A function evaluated at their common input residue would have to give the two distinct output residues. Lean records the positive witness as `fixedPowerTwoObstruction` and the semiconjugacy consequence as `noFixedPowerTwoFactor`.

Theorem 1 gives a map from the initial residue modulo $2^k$ to the residue after $j$ steps modulo $2^{k-j}$. Theorem 2 concerns a one-step update that uses the same modulus $2^k$ at input and output. Its scope is precisely the residue partition $q_k$ for each $k\geq1$. The modulus-1 partition admits the constant quotient.

## 3. Target entry under strict descent

**Theorem 3 (UAC-088).** Let $F\colon\mathbb N\to\mathbb N$ preserve positivity and let $A\subseteq\mathbb N$. Suppose that for each $n>0$ outside $A$ there is a $j>0$ with $F^j(n)<n$. Then every $n>0$ has a time $t\geq0$ such that $F^t(n)\in A$.

**Proof.** Use strong induction on the positive starting value $n$. If $n\in A$, choose $t=0$. Otherwise choose $j$ as in the premise. The value $m=F^j(n)$ is positive by preservation of positivity and satisfies $m<n$. The induction hypothesis gives $s\geq0$ with $F^s(m)\in A$. The original orbit reaches $A$ at $t=j+s$. In Lean, `reachesTargetOfStrictDescent` specializes the earlier verified energy-rank theorem to the identity rank. [Descent foundations preprint](https://sci-layer.vercel.app/articles/arithmetic-geometry-collatz-dynamics) · [Pinned `Descent.lean`](https://github.com/ilakkmanoharan/open-math-agents/blob/29474376dda155ded3d9245fa5822212b6aa12b6/research/tensor-geometry-descent-foundations/Descent.lean)

For $F=C$ and $A=\{1\}$, the checked implication `shortcutReachesOneOfStrictDescent` says that if every $n>1$ has a strictly smaller positive iterate, every positive start reaches 1. Establishing that premise for all shortcut Collatz starts, and hence settling universal convergence, remains open. The finite congruence result and the fixed-residue obstruction do not require this premise.

## 4. Lean evidence and reproduction

The five declarations above are in namespace `UniverseAsComputation.SymbolicCollatz`. Each reports exactly `propext`, `Classical.choice`, and `Quot.sound` in `#print axioms`. The GitHub Codespaces check passed on December 16, 2026, with Lean 4.33.1 at `819816b2e0a3bf405af45ae5c7af2491d8f5bee6`, Mathlib `0df444a360eaa60ab8c11dca51a86af692955474`, and Formal Conjectures `9097e2f90e66d2f6244209cb1c07f7120d17ec53`. The exact theorem source and output are pinned at the supporting-research revision. [Pinned source](https://github.com/ilakkmanoharan/open-math-agents/blob/76c75dd345ac83e2664d264dbfa3a75f1c86dbed/research/uac-symbolic-collatz/SymbolicCollatz.lean) · [Axiom report and source hashes](https://github.com/ilakkmanoharan/open-math-agents/blob/76c75dd345ac83e2664d264dbfa3a75f1c86dbed/research/uac-symbolic-collatz/SymbolicCollatz.axioms.txt)

In GitHub Codespaces, use the pinned Formal Conjectures checkout with its Mathlib cache available. Put the pinned files `ParityWord.lean`, `Descent.lean`, and `SymbolicCollatz.lean` linked above in one directory, set `evidence` to its absolute path, and run these commands from the Formal Conjectures checkout in Bash.

```bash
export LEAN_PATH="$evidence${LEAN_PATH:+:$LEAN_PATH}"
lean_flags=(--root="$evidence" -j 2 -DElab.async=false -DautoImplicit=false
  -DrelaxedAutoImplicit=false -DwarningAsError=true)
lake env lean "${lean_flags[@]}" -o "$evidence/ParityWord.olean" "$evidence/ParityWord.lean"
lake env lean "${lean_flags[@]}" -o "$evidence/Descent.olean" "$evidence/Descent.lean"
lake env lean "${lean_flags[@]}" "$evidence/SymbolicCollatz.lean"
```

The Left to Solve PR records supporting research. The evidence record has no matching exact checker target or checker acceptance for these declarations. [LemmaPilot PR #41](https://github.com/ilakkmanoharan/LemmaPilot/pull/41) · [Left to Solve research PR #303804](https://github.com/lefttosolve2/open-math-agents/pull/303804) · [Research fork PR #21](https://github.com/ilakkmanoharan/open-math-agents/pull/21) · [LemmaLib PR #11](https://github.com/ilakkmanoharan/lemmalib/pull/11)

**AI disclosure.** OpenAI Codex assisted with the Lean formalization, verification, and manuscript drafting. The prior parity coding and earlier rank implication retain their original credit.
