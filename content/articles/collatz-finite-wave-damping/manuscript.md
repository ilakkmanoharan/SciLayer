# Finite Wave Damping and Parity Certificates for Collatz

**Ilakkuvaselvi Manoharan**  
Independent Researcher, Naperville, Illinois, USA  
[ORCID 0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416)

December 12, 2026 · Preprint, version 1

## Abstract

For $t$ distinct odd Collatz inputs coprime to 3 and at least $M\ge5$, the multiplicative correction $R_t$ satisfies $R_t^9\le(3M+9t-7)/(3M-7)$. This gives an integer comparison sufficient for descent on a finite odd-to-odd segment. For $n=27+4096q$, exactly the cofactor classes $4,5,9,11,13$ modulo 16 have positive parity credit by shortcut step 16. The classes 9 and 11 satisfy a previously proposed residual inequality within four ordinary steps after a maximal halving run. Lean 4.33.1 verifies the correction bound and the finite parity certificates. Universal descent and Collatz convergence remain open.

## 1. Maps and stopping conditions

The ordinary Collatz map $C$ sends even $x$ to $x/2$ and odd $x$ to $3x+1$. The shortcut map $T$ sends even $x$ to $x/2$ and odd $x$ to $(3x+1)/2$. The odd-to-odd map sends an odd positive integer $x$ to $(3x+1)/2^{\nu_2(3x+1)}$, where $\nu_2(y)$ is the greatest exponent $a$ for which $2^a$ divides $y$. All three maps give equivalent questions about reaching 1, starting the third at the first odd state. Universal first descent for $C$ from every $n>1$ would imply convergence by strong induction.

Sections 2 and 3 give complementary finite tests. The first controls the additive $+1$ correction when cumulative halving counts are known. The second fixes a short parity window on a family of starting residues and verifies two specified parity inequalities from an earlier reduction. Terras [1] studies the distribution of first descent, and Tao [3] bounds orbit minima for almost all starting values in logarithmic density.

## 2. An elementary bound on the odd-to-odd correction

Let $x_0,\ldots,x_t$ be consecutive states of the odd-to-odd map and write $a_j=\nu_2(3x_j+1)$. Set $A_t=\sum_{j<t}a_j$ and $R_t=\prod_{j<t}(1+1/(3x_j))$. Iterating $2^{a_j}x_{j+1}=3x_j+1$ gives

$$\frac{x_t}{x_0}=\frac{3^t}{2^{A_t}}R_t.$$

Every odd-to-odd image is coprime to 3 because $2^{a_j}x_{j+1}\equiv1\pmod3$. If the first odd input is divisible by 3, its factor can be handled separately from the subsequent inputs.

**Theorem 1.** If the $t$ input states $x_0,\ldots,x_{t-1}$ are pairwise distinct, coprime to 3, and at least $M\ge5$, then

$$R_t^9\le\frac{3M+9t-7}{3M-7}.$$

In particular, $x_t<x_0$ whenever $2^{9A_t}(3M-7)>3^{9t}(3M+9t-7)$.

**Proof.** The eligible inputs have residue 1 or 5 modulo 6. The gaps in the increasing list of all such integers alternate between 2 and 4. Any $j$ consecutive gaps total at least $3j-1$. Consequently the sorted inputs satisfy $y_j\ge M+3j-1$ for $0\le j<t$.

For $z\ge0$, the binomial identity yields $(1+z)^9(1-4z)\le1+5z$. The coefficient of $z^i$ for $2\le i\le9$ is nonpositive because $\binom{9}{i}/\binom{9}{i-1}=(10-i)/i\le4$. The coefficient at degree 10 is $-4$. Substituting $z=1/(3y_j)$ and dividing by $1-4/(3y_j)>0$ gives

$$\left(1+\frac1{3y_j}\right)^9\le\frac{3y_j+5}{3y_j-4}\le\frac{3M+9j+2}{3M+9j-7}.$$

The second inequality uses the fact that $1+9/(3y-4)$ decreases for $y>4/3$. The upper bounds telescope because $3M+9j+2=3M+9(j+1)-7$. The orbit identity gives the descent comparison. $\square$

For example, $11\to17\to13\to5$ has $t=3$, $M=11$, and $A_t=6$. Here $(2^6/3^3)^9=(64/27)^9>53/26$, which certifies descent below 11.

**Scope of the bound.** The exponent $1/9$ is sharp for products over arbitrary sets of eligible integers. For the $t$ smallest eligible integers at least $M$, $y_j=3j+O_M(1)$, so $\log(1+1/(3y_j))=1/(9j)+O_M(j^{-2})$ for $j\ge1$. Summation gives $\log R_t=(1/9)\log t+O_M(1)$. This sharpness concerns sets of integers, with no assumption that their elements occur together in an orbit.

For a divergent orbit, discard its first odd state and start at a minimum $M$ of the remaining odd states. These states are distinct and coprime to 3. For every such prefix the absence of descent below $M$ and Theorem 1 give

$$A_t-t\log_2 3\le\tfrac19\log_2\!\left(1+\frac{9t}{3M-7}\right).$$

The same upper bound holds for one least period of a nontrivial positive cycle beginning at its smallest odd state. The left side is then positive by the orbit identity and $R_t>1$. García and Tal [2, equation (6) and Corollary 1] give a stronger asymptotic consequence for divergent orbits. Their estimate gives a bound of order $(r+1)2^{r(1-\eta)}$ for distinct orbit values in the shell $[2^r,2^{r+1})$, for some $\eta>0$. Summing the shell contributions bounded by $(r+1)2^{-r\eta}$ gives convergence of the sum of orbit reciprocals and hence bounded $R_t$ along each divergent orbit. Theorem 1 provides an explicit elementary bound in terms of the segment length and its minimum input.

## 3. A complete parity window for residue 27 modulo 4096

For a seed $n$, let $p_n(t)$ count the odd inputs through the first $t$ shortcut applications and put $S_n(t)=17t-27p_n(t)$. Let $E_v(m)$ count even inputs through the first $m$ ordinary applications from $v$. Each shortcut is one ordinary step on an even input or two on an odd input, and each contains exactly one even ordinary input. Thus $m=t+p_v(t)$ ordinary steps have $E_v(m)=t$.

**Theorem 2.** For $n=27+4096q$ with $q\ge0$, a prefix of at most 16 shortcut applications has $S_n(t)>0$ exactly if $q\bmod16\in\{4,5,9,11,13\}$. At time 16 the credit is 29 in class 13 and 2 in classes 4, 5, 9, and 11. In each of these five classes there exists $m\le24$ with $27m+10\le44E_{T(n)}(m)$.

**Proof.** Congruence modulo $2^t$ fixes the first $t$ shortcut parities. Indeed, if two arguments differ by $2^t u$ for $t>0$, their initial parities agree and one application leaves a difference of $2^{t-1}u$ or $3\cdot2^{t-1}u$. Induction proves the claim. The difference between a seed with cofactor $q$ and its representative with cofactor $r=q\bmod16$ is divisible by $2^{16}$. This is the finite parity-class property used in Terras's stopping-time analysis [1].

For every representative $r$, the recurrence $x_0=27+4096r$, $x_{i+1}=T(x_i)$, $p(i+1)=p(i)+(x_i\bmod2)$ gives the following table. A blank entry denotes no positive credit among steps 1 through 16.

| $r$ | $p(16)$ | First positive step | $r$ | $p(16)$ | First positive step |
| --: | --: | --: | --: | --: | --: |
| 0 | 12 | | 8 | 11 | |
| 1 | 11 | | 9 | 10 | 16 |
| 2 | 13 | | 10 | 12 | |
| 3 | 11 | | 11 | 10 | 16 |
| 4 | 10 | 16 | 12 | 11 | |
| 5 | 10 | 15 | 13 | 9 | 15 |
| 6 | 12 | | 14 | 11 | |
| 7 | 12 | | 15 | 11 | |

The seed $n$ is odd. With $p_n(16)\le10$, the first 15 shortcuts from $T(n)$ have odd input count at most 9. They therefore give $m\le24$ ordinary steps and $E_{T(n)}(m)=15$. Since $27\cdot24+10\le44\cdot15$, the witness follows. $\square$

## 4. Two witnesses after the affine prefix

The earlier Left to Solve reduction [5] reaches $a=137+19683q$ after a fixed affine prefix. Let

$$a+1=2^ku,\qquad 3^ku=2^ev+1,\qquad u,v\text{ odd}.$$

The proposed residual budget asks for $27m+39+10k\le44E_v(m)+17e$. Earlier evidence [4, 5] describes the first maximal halving run and gives the individual example $q=9$. The next result gives a uniform witness in the two previously uncovered cofactor classes within the 16-step classification.

**Theorem 3.** If $q\equiv9$ or $11\pmod{16}$ and the displayed factorizations hold, then the residual budget holds for some ordinary time $m\le4$.

**Proof.** Both classes have odd $q$, so $a$ is even and $k=0$. In class $q=16s+9$, the factorization gives $e=2$ and $v=44321+78732s\equiv1\pmod4$. The next two shortcuts have odd input count 1, hence $m=3$ and $E_v(m)=2$. The inequality is $120\le122$. In class $q=16s+11$, we have $e=1$ and $v=108325+157464s\equiv5\pmod8$. The next three shortcuts have odd input count 1, giving $m=4$ and $E_v(m)=3$. The inequality is $147\le149$. $\square$

Theorem 2 classifies a fixed window, so a cofactor outside the five classes can still have positive parity credit later. Theorem 3 leaves the other residual cofactor families open. Universal descent remains open.

## 5. Formal evidence and reproduction

Lean 4.33.1 checked the sources in GitHub Codespaces using [toolchain commit `819816b2`](https://github.com/leanprover/lean4/commit/819816b2e0a3bf405af45ae5c7af2491d8f5bee6) and the Mathlib environment from [Formal Conjectures commit `9097e2f9`](https://github.com/google-deepmind/formal-conjectures/commit/9097e2f90e66d2f6244209cb1c07f7120d17ec53). The correction source proves the lower envelope for the sorted list and the rational product bound. The odd-to-odd identity, its descent consequence, and the asymptotic sharpness are mathematical proofs above. The residue source proves parity-count invariance, the exact classification, and both ordinary-step witness results. It checks the finite representative classifications with `decide` in the Lean kernel. The auxiliary 16-row table was also computed with exact integers in Codespaces. The research PRs carry supporting evidence, and the exact registered Collatz target remains open.

| Declaration in `CollatzWaveDamping` | Lean `#print axioms` |
| --- | --- |
| `sorted_residue_lower_envelope` | `propext`, `Quot.sound` |
| `sorted_residue_correction` | `propext`, `Classical.choice`, `Quot.sound` |

| Declaration in `CollatzResidue27` | Lean `#print axioms` |
| --- | --- |
| `oddCount_add_pow` | `propext`, `Quot.sound` |
| `credit_at_sixteen` | `propext`, `Quot.sound` |
| `credit_by_sixteen` | `propext`, `Quot.sound` |
| `ordinary_witness` | `propext`, `Classical.choice`, `Quot.sound` |
| `residual_second_wave` | `propext`, `Classical.choice`, `Quot.sound` |

In the pinned Lake environment set `proof_dir` to the absolute directory containing the three released `.lean` sources. Run the following commands. The dependency is compiled before checking `Residue27.lean`.

```sh
base_lean_path=$(lake env printenv LEAN_PATH)
export LEAN_PATH="$proof_dir:$base_lean_path"
lean --root="$proof_dir" -j 1 -DElab.async=false "$proof_dir/FiniteCorrection.lean"
lean --root="$proof_dir" -j 1 -DautoImplicit=false -DrelaxedAutoImplicit=false \
  -o "$proof_dir/CollatzTailDensity.olean" "$proof_dir/CollatzTailDensity.lean"
lean --root="$proof_dir" -j 1 -DautoImplicit=false -DrelaxedAutoImplicit=false \
  "$proof_dir/Residue27.lean"
```

The correction is pinned in Left to Solve [PR #277414, checked revision](https://github.com/lefttosolve2/open-math-agents/pull/277414/commits/5bd217299386dfa2a9a77ef1346bf69bdc02f686) and mirrored in [LemmaPilot PR #17](https://github.com/ilakkmanoharan/LemmaPilot/pull/17). The residue certificates are pinned in [PR #277443, checked revision](https://github.com/lefttosolve2/open-math-agents/pull/277443/commits/c5673f7efb86b5d94a40c3abaf8cd6323d58d5bb) and mirrored in [LemmaPilot PR #19](https://github.com/ilakkmanoharan/LemmaPilot/pull/19).

**AI assistance.** OpenAI Codex assisted with mathematical derivation, Lean formalization, and substantial manuscript drafting. The named Lean declarations were checked against the kernel in the stated environment.

## References

1. Riho Terras. *A stopping time problem on the positive integers*. Acta Arithmetica 30(3), 241–252 (1976). [DOI 10.4064/aa-30-3-241-252](https://doi.org/10.4064/aa-30-3-241-252).
2. M. V. P. Garcia and Fabio A. Tal. *A note on the generalized 3n+1 problem*. Acta Arithmetica 90(3), 245–250 (1999). [DOI 10.4064/aa-90-3-245-250](https://doi.org/10.4064/aa-90-3-245-250).
3. Terence Tao. *Almost all orbits of the Collatz map attain almost bounded values*. Forum of Mathematics, Pi 10, e12 (2022). [DOI 10.1017/fmp.2022.8](https://doi.org/10.1017/fmp.2022.8).
4. Ilakkuvaselvi Manoharan. *An Odd-Density Criterion for Collatz Convergence*. SciLayer preprint (2026). [Preprint](https://sci-layer.vercel.app/articles/collatz-tail-density-equivalence) · [Left to Solve PR #251173, checked revision](https://github.com/lefttosolve2/open-math-agents/pull/251173/commits/09b6343b52fe3870cc05109c9b4bf48b3610b124).
5. Ilakkuvaselvi Manoharan. *Collatz parity-count reduction for residue 27*. Left to Solve research record (2026). [PR #248096, cited revision](https://github.com/lefttosolve2/open-math-agents/pull/248096/commits/0a979f863fdbb65798b9c5a716c1b8c5ac28a18e).
