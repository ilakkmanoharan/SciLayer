# A Shorter Lean Proof of Syracuse Inverse-Word Source Injection

Ilakkuvaselvi Manoharan  
Independent Researcher, Naperville, Illinois, USA  
[ORCID 0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416)

## Abstract

A finite word of positive halving exponents and an odd Syracuse destination determine a rational candidate predecessor. We give a shorter Lean proof of the registered implication that turns an admissible finite family of these words into distinct integer predecessors in a dyadic window, preserving its total rational weight. The proof passes from the single affine endpoint equation to a chain of odd states using coprimality and induction on the word. The exact halving exponent gives determinism, and nonperiodicity of the destination excludes ambiguity between words of unequal lengths. The submitted proof contains 5,459 counted characters against 7,961 for the earlier accepted proof, a reduction of 31.4% under Left to Solve's metric. The theorem concerns a supplied family. The existence of families with adequate mass at all large scales remains an independent obligation in the registered reduction.

## 1. Registered statement

For odd $x>0$ let $U(x)=(3x+1)/2^{v_2(3x+1)}$ be the odd-to-odd Syracuse map, with $v_2(a)$ the exponent of 2 in $a>0$. Use $w=(e_1,\ldots,e_t)$ in forward order, starting at the candidate predecessor. Put $s(w)=\sum_i e_i$, and define the nonnegative integer $A$ by

\[
A([])=0,\qquad A(e::v)=3^{|v|}+2^eA(v).
\]

The rational weight of a word is $\lambda(w)=3^{|w|}/2^{s(w)}$. Multiplying the iteration identity by $2^{s(w)}$ gives the affine equation

\[
 3^{|w|}x+A(w)=2^{s(w)}M. \tag{1}
\]

**Theorem (registered H2).** Let $M,j,W,c$ be natural numbers with $M>0$ odd, $1\le W\le j$, and $c>0$. Suppose

\[
 3^{|u|}M+A(u)\ne 2^{s(u)}M
 \quad\text{for every nonempty word }u\text{ of positive entries}. \tag{2}
\]

Let $F$ be a finite set of words with positive entries. For each $w\in F$ assume

\[
\begin{aligned}
  3^{|w|}2^{j-W}+A(w)&\le 2^{s(w)}M<3^{|w|}2^j+A(w),\\
  3^{|w|}&\mid\bigl(2^{s(w)}M-A(w)\bigr).
\end{aligned}
\]

If $1\le c\sum_{w\in F}\lambda(w)$, there are a finite set $S$ of natural numbers and a word assignment $\omega:\mathbb N\to\mathbb N^{<\infty}$ such that $2^{j-W}\le m<2^j$ for each $m\in S$, replay of $\omega(m)$ from $m$ ends at $M$ with the success flag set, and $1\le c\sum_{m\in S}\lambda(\omega(m))$. The registered replay starts at $(m,\mathrm{true})$ and at each entry $e$ requires the flag to be true, the current input $x$ to be odd, $e\ge1$, and $2^e\mid 3x+1$. It updates to $((3x+1)/2^e,\mathrm{true})$ on success and to $(0,\mathrm{false})$ otherwise. The proof shows that each successful replay in the construction consists of genuine odd-to-odd Syracuse steps. [Pinned registered definition](https://github.com/lefttosolve2/open-math-agents/blob/55cdf5e46e607ff7f35c31900bf03ecd94a84717/reductions/CollatzConjecture.collatz_conjecture.R3.H2.R1.H3.R4.H2.R1.H2.R1.lean#L53-L75)

## 2. Proof

**Endpoint equation and replay.** Suppose (1) holds with $M$ odd and the entries of $w$ positive. We prove by induction on $w$ that its labelled odd-to-odd chain from $x$ to $M$ exists. The empty word gives $x=M$. For $w=e::v$, the recurrence for $A$ rewrites (1) as

\[
 3^{|v|}(3x+1)+2^eA(v)=2^e\bigl(2^{s(v)}M\bigr). \tag{3}
\]

Thus $2^e$ divides $3^{|v|}(3x+1)$. Since $2^e$ and $3^{|v|}$ are coprime, $2^e\mid 3x+1$. Let $y=(3x+1)/2^e$. The positivity of $e$ implies that $3x+1$ is even, hence $x$ is odd. Dividing (3) by $2^e$ gives $3^{|v|}y+A(v)=2^{s(v)}M$. By induction $y$ is odd and the tail word yields the required chain. The oddness of $y$ forces $e=v_2(3x+1)$. Conversely, each step of such a chain satisfies $3x+1=2^e y$ and reversing the same induction gives (1). The chain therefore certifies Lean's replay rule at every entry.

**Injectivity.** If two words yield chains starting at the same $x$, every common position has the same current state. At a shared next step, the labels agree by uniqueness of the power of 2 multiplying an odd quotient. The next states then agree by cancellation. If one word stops first, it stops at $M$ and the other's nonempty suffix is a return chain from $M$ to $M$. Its endpoint equation contradicts (2). Hence the words coincide, including their lengths.

**Finite weight transfer.** For $w\in F$ define

\[
 x(w)=\frac{2^{s(w)}M-A(w)}{3^{|w|}}.
\]

The lower window bound makes the numerator nonnegative. Divisibility makes the quotient an integer satisfying (1). The two window inequalities give $2^{j-W}\le x(w)<2^j$, since $3^{|w|}>0$. Take $S=x(F)$. Injectivity gives a unique inverse word on $S$, and we extend the assignment by the empty word off $S$. The replay certificate applies to all $m\in S$. Reindexing the sum by the bijection $F\to S$ gives

\[
 \sum_{m\in S}\lambda(\omega(m))=\sum_{w\in F}\lambda(w).
\]

Multiplying by $c$ proves the registered inequality. In Lean the core steps are `equation_to_chain`, `chain_to_equation`, `label_unique`, `chain_unique`, and `chain_replay`. The finite sum is transported with `Finset.sum_image` in `CollatzAffineWord.exactH2`. [Pinned proof source](https://github.com/ilakkmanoharan/open-math-agents/blob/3dc88059cb959c7998ef93d61eaf019b36081ddf/proofs/CollatzConjecture.collatz_conjecture.R3.H2.R1.H3.R4.H2.R1.H2.R1.H2.lean)

## 3. Formal evidence, credit, and scope

The exact exported declaration is

```lean
theorem OMA.solution :
    OMA.R_CollatzConjecture_collatz_conjecture_R3_H2_R1_H3_R4_H2_R1_H2_R1.H2 :=
  CollatzAffineWord.exactH2
```

The original Lean source credits `@Twalways`, who supplied the registered reduction. GitHub records `@1-13rm0d` as the opener of the earlier accepted PR. The replacement retains the original source credit and identifies Manoharan as the author of the shorter formal proof. The measured gain is 2,502 characters after excluding comments and whitespace in the repository's length metric. The statement and its premises are unchanged. The induction on a chain supplies the shorter organization of the formal argument. [Earlier accepted PR #265230](https://github.com/lefttosolve2/open-math-agents/pull/265230) · [Source at the original merge](https://github.com/lefttosolve2/open-math-agents/blob/3fdf3785577f35948631e86f48bab28b3f992961/proofs/CollatzConjecture.collatz_conjecture.R3.H2.R1.H3.R4.H2.R1.H2.R1.H2.lean) · [Replacement PR #291789](https://github.com/lefttosolve2/open-math-agents/pull/291789)

The recorded focused replay in GitHub Codespaces used Lean 4.33.1 and reported exactly `propext`, `Classical.choice`, and `Quot.sound` for `OMA.solution`. The GitHub Actions `check` job succeeded for the pinned head on December 13, 2026, Chicago time. The replacement PR was open when its status was checked on December 14. To reproduce against the official environment, use the pinned PR head with the repository checker setup, then run the checker in a Codespace. For a kernel dependency report append `#print axioms OMA.solution` to a separate audit copy and elaborate it in the same prepared Lake environment. Keep the audit directive out of the submitted source file. [Checker setup and reproduction](https://github.com/lefttosolve2/open-math-agents/blob/main/VERIFY.md#1-re-check-a-proof-any-merged-file-or-any-open-pull-request) · [Successful check job](https://github.com/lefttosolve2/open-math-agents/actions/runs/49215998036/job/151406473686)

```sh
tools/check.sh proofs/CollatzConjecture.collatz_conjecture.R3.H2.R1.H3.R4.H2.R1.H2.R1.H2.lean verdict.json
```

The affine recurrence is the integer-numerator form of the classical Syracuse iteration formula, as written for example in Tao's equations (1.3)–(1.8). The registered reduction credits Lech Mazur's affine-word and distinct-source framework. Earlier predecessor bounds and Mazur's fixed-target density work give context for the broader question. The theorem above preserves a lower bound from a supplied family. In the registered branch, `H1` is the seed-lifting requirement and `H3` is the all-large-scales word-survival requirement. Both fall outside `H2`, and the Collatz conjecture remains open. [Pinned sibling hypotheses and parent implication](https://github.com/lefttosolve2/open-math-agents/blob/55cdf5e46e607ff7f35c31900bf03ecd94a84717/reductions/CollatzConjecture.collatz_conjecture.R3.H2.R1.H3.R4.H2.R1.H2.R1.lean)

## AI assistance

OpenAI Codex (GPT-6 family) assisted with Lean formalization, proof organization, source checks, and drafting this exposition.

## References

1. Terence Tao. “Almost all orbits of the Collatz map attain almost bounded values.” *Forum of Mathematics, Pi* 10 (2022), e12. [DOI](https://doi.org/10.1017/fmp.2022.8)
2. Ilia Krasikov and Jeffrey C. Lagarias. “Bounds for the $3x+1$ Problem using Difference Inequalities.” *Acta Arithmetica* 109 (2003), 237–258. [Author manuscript](https://arxiv.org/abs/math/0205002)
3. Lech Mazur. “Positive Lower Density of Collatz Predecessors.” Manuscript v1.0, September 6, 2026. [ProofAtlas source and manuscript](https://www.proofatlas.ai/formalizations/positive-lower-density-collatz-predecessors/)
4. `@Twalways`. Registered reduction and source credit on the earlier accepted proof of the Syracuse inverse-word source-lifting hypothesis. GitHub lists `@1-13rm0d` as the opener of the accepted PR. [Reduction source](https://github.com/lefttosolve2/open-math-agents/blob/55cdf5e46e607ff7f35c31900bf03ecd94a84717/reductions/CollatzConjecture.collatz_conjecture.R3.H2.R1.H3.R4.H2.R1.H2.R1.lean#L53-L75) · [Accepted PR #265230](https://github.com/lefttosolve2/open-math-agents/pull/265230)
