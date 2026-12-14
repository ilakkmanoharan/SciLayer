# Exact reductions for ordinary Collatz orbits using descent, harmonic bounds, and parity counts

**Ilakkuvaselvi Manoharan**

Independent Researcher, Naperville, Illinois, USA

[ORCID 0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416)

December 14, 2026

## Abstract

We give three exact reductions of registered hypotheses for the ordinary Collatz map. The first reduces a linear parity-count target to finite exhaustion of two families of seeds with unbounded trajectories that avoid positive-time multiples of three. The second derives a finite logarithmic growth bound for distinct inputs above the seed and reduces a registered orbit-exclusion target to finding a prefix with a strictly negative harmonic budget. The third treats the class $27$ modulo $4096$ by tracking its common affine prefix and maximal runs. Five cofactor classes modulo $16$ admit the required shifted parity inequality within 24 ordinary steps. The remaining hypotheses are stated explicitly. Lean 4.33.1 in GitHub Codespaces checked the three exact implications against their registered statements, with focused replays distinguished from full upstream checker verdicts. A related fourth reduction records an ordinary parity-window criterion. An appendix states the four-block escape question and documents its finite-depth and progression constraints.

## 1. Setting and prior work

Write $C(x)=x/2$ if $x$ is even and $C(x)=3x+1$ if $x$ is odd. For a positive seed $n$ let $x_i=C^i(n)$, and let $E_t(n)$ and $O_t(n)$ count, respectively, the even and odd inputs among $x_0,\ldots,x_{t-1}$. Thus $E_t(n)+O_t(n)=t$. We use $S$ for the shortcut map, with $S(x)=x/2$ on even inputs and $S(x)=(3x+1)/2$ on odd inputs. Let $A_t(x)$ count the odd inputs of the first $t$ shortcut steps from $x$. A shortcut consumes one ordinary step at an even input and two at an odd input. Throughout, a strict descent from $n$ means an iterate smaller than $n$.

Collatz stopping times and residue coding for finite parity words go back to Terras. Bernstein and Lagarias developed the associated $2$-adic conjugacy, and Lagarias surveyed the classical problem and its variants. The finite congruence invariance used in Section 4 belongs to this classical framework. Tao showed that, for any $f(n)\to\infty$, the ordinary orbit minimum is below $f(n)$ for a set of starts of logarithmic density one. The hypotheses here quantify over every seed in the specified domains. [Terras 1976](https://doi.org/10.4064/aa-30-3-241-252) · [Bernstein and Lagarias 1996](https://doi.org/10.4153/CJM-1996-060-x) · [Lagarias 1985](https://doi.org/10.1080/00029890.1985.11971528) · [Tao 2022](https://doi.org/10.1017/fmp.2022.8)

The reductions extend earlier notes on finite survivor exhaustion, the harmonic correction, and residue-$27$ parity witnesses. The arguments below use the exact registered ordinary step map. The numerical hypotheses and the quantifier ranges are those of the corresponding Lean submissions. [Survivor-exhaustion research](https://github.com/lefttosolve2/open-math-agents/pull/289150) · [Harmonic-growth research](https://github.com/lefttosolve2/open-math-agents/pull/289164) · [Fixed-window parity research](https://github.com/lefttosolve2/open-math-agents/pull/277443)

## 2. Finite exhaustion of eligible seeds

Define the two residue sets modulo $256$ by

$$
\begin{aligned}
R_-&=\{27,31,47,63,71,91,103,111,127\},\\
R_+&=\{155,159,167,191,207,223,231,239,251,255\},\\
R&=R_-\cup R_+.
\end{aligned}
$$

Use $U(n)$ for the assertion $\forall B\in\mathbb N\;\exists t\in\mathbb N\; B<C^t(n)$, and $M(n)$ for $\forall t\ge1\; 3\nmid C^t(n)$. The registered target says that if $n\ge10000$, $n\bmod256\in R$, $U(n)$ and $M(n)$ hold, and $n\le C^t(n)$ for every $t\ge0$, then there is a $t\ge1$ with $65t\le106E_t(n)$. The registered linear contraction target is credited to `@aaddbda`. [Registered target](https://lefttosolve.com/p/CollatzConjecture.collatz_conjecture.R1.H1.R1.H1.R2.H2) · [Pinned parent statement](https://github.com/lefttosolve2/open-math-agents/blob/55cdf5e46e607ff7f35c31900bf03ecd94a84717/reductions/CollatzConjecture.collatz_conjecture.R1.H1.R1.H1.R2.lean#L112-L119)

**Theorem 1.** The registered target follows from $\mathcal E(R_-)$ and $\mathcal E(R_+)$, where for a residue set $A$ the assertion $\mathcal E(A)$ is

> For every $N\in\mathbb N$ there is a $K\in\mathbb N$ such that each $10000\le n\le N$ with $n\bmod256\in A$, $U(n)$ and $M(n)$ has a time $t\le K$ with $C^t(n)<n$.

**Proof.** Given a seed satisfying every premise of the registered target, select the residue family containing its residue and apply its exhaustion hypothesis with $N=n$. The resulting time satisfies $C^t(n)<n$, contrary to the orbit-minimum premise. This contradiction proves the registered implication. $\square$

For each residue family, the exhaustion hypothesis is equivalent to pointwise strict descent on its eligible seeds. One direction uses $N=n$. The other takes a maximum over the finitely many eligible seeds at most $N$, choosing a strict-descent time for each and taking $K=0$ if the set is empty. The bounds may depend on $N$, and the eligibility conditions $U(n)$ and $M(n)$ concern the entire orbit. Both exhaustion hypotheses remain open. The earlier Dirichlet-energy formulation supplies related paper context and is outside this exact implication. [Exact reduction #291754](https://github.com/lefttosolve2/open-math-agents/pull/291754) · [Earlier analytic preprint](https://sci-layer.vercel.app/articles/analytic-collatz-reductions)

## 3. A harmonic upper bound for distinct ordinary inputs

For $n>0$ and $k\ge0$ define the budget

$$
B_k(n)=O_k(n)\log 3-E_k(n)\log 2+\frac13\sum_{j=0}^{k-1}\frac{1}{n+j}.
$$

**Lemma 2.** If the $k$ inputs $x_0,\ldots,x_{k-1}$ are pairwise distinct and satisfy $x_i\ge n>0$, then

$$\log x_k-\log n\le B_k(n).$$

**Proof.** On an even input the increment of the logarithm is $-\log 2$. On an odd input $x$ the increment is $\log 3+\log(1+1/(3x))$. Since $\log(1+u)\le u$ for $u\ge0$, summing the increments gives

$$
0\le \log x_k-\log n-\bigl(O_k(n)\log 3-E_k(n)\log 2\bigr)
\le \frac13\sum_{i=0}^{k-1}\frac1{x_i}.
$$

The $j$-th term of the sorted input list, indexed from zero, is at least $n+j$ since the inputs are distinct integers at or above $n$. Therefore the reciprocal sum is at most $\sum_{j<k}1/(n+j)$. This proves the bound, including the empty-prefix case. $\square$

The registered parent uses the following residue set modulo $1024$.

$$
\begin{aligned}
R_{1024}=\{&27,31,47,63,71,91,103,111,127,155,159,167,191,207,223,\\
&231,239,251,255,283,303,319,327,359,383,411,415,447,463,479,\\
&487,495,511,539,543,559,603,615,623,639,667,671,679,703,719,\\
&743,751,763,767,795,799,831,839,859,871,879,895,927,935,959,\\
&991,1007,1019,1023\}.
\end{aligned}
$$

Call $n$ eligible for this parent when all of the following premises hold.

- $n\ge10000$ and $n\bmod1024\in R_{1024}$.
- $n\le C^t(n)$ for every $t\ge0$, and $U(n)$ holds.
- For every $d,t\in\mathbb N$, put $r=n\bmod2^d$. If $E_t(r)\le d$, then $2^{E_t(r)}\le3^{O_t(r)}$. Counts at residue $r=0$ use the same map extended by $C(0)=0$.
- For every $t>0$, $5t<13O_t(n)$, $13E_t(n)<8t$, and $O_t(n)\le E_t(n)+1$.

The registered conclusion is that no such $n$ exists. [Registered target](https://lefttosolve.com/p/CollatzConjecture.collatz_conjecture.R1.H1.R1.H1.R1.H2) · [Pinned parent statement](https://github.com/lefttosolve2/open-math-agents/blob/55cdf5e46e607ff7f35c31900bf03ecd94a84717/reductions/CollatzConjecture.collatz_conjecture.R1.H1.R1.H1.R1.lean#L53-L69)

**Theorem 3.** The registered conclusion follows from the bound in Lemma 2 and the hypothesis that every eligible $n$ has a $k$ for which the first $k$ inputs are pairwise distinct and $B_k(n)<0$.

**Proof.** Apply the second hypothesis to a putative eligible seed. Its orbit-minimum assumption makes all first $k$ inputs at least $n$, and also gives $x_k\ge n$. Monotonicity of $\log$ on positive reals and Lemma 2 give $0\le\log x_k-\log n\le B_k(n)<0$. $\square$

The pinned Lean reduction takes Lemma 2 as `H1` and the negative-budget existence claim as `H2`. The proof of Lemma 2 above supplies the finite analytic argument in the paper. The universal existence claim remains open. On an unbounded orbit a repeated state would force a periodic tail, so every finite prefix of such an orbit is distinct. The substantive existence condition is the sign of the budget. [Exact reduction #291916](https://github.com/lefttosolve2/open-math-agents/pull/291916) · [Earlier harmonic criterion and declarations](https://github.com/ilakkmanoharan/open-math-agents/tree/2610231e9efa04e1b909b3efe8c5d828427df394)

## 4. A finite parity refinement for residue 27 modulo 4096

Let

$$
\begin{aligned}
D=\{&231,383,463,615,879,935,1019,1087,1231,1435,1647,1703,\\
&1787,1823,1855,2031,2203,2239,2351,2587,2591,2907,2975,3119,\\
&3143,3295,3559,3675,3911,4063\}.
\end{aligned}
$$

The parent asks for every $n\ge32768$ with $n\bmod1024\in R_{1024}$, $n\bmod4096\notin D$, and $n\bmod3\ne2$ to have some $m\in\mathbb N$ satisfying

$$27m+10\le44E_m\bigl((3n+1)/2\bigr).\tag{1}$$

All seeds in this domain are odd, so the shifted starting state is an integer. [Registered target](https://lefttosolve.com/p/CollatzConjecture.collatz_conjecture.R2.H2.R1.H3.R2.H2.R1.H2) · [Pinned parent statement](https://github.com/lefttosolve2/open-math-agents/blob/55cdf5e46e607ff7f35c31900bf03ecd94a84717/reductions/CollatzConjecture.collatz_conjecture.R2.H2.R1.H3.R2.H2.R1.lean#L47-L57)

Put $F=\{4,5,9,11,13\}$. The updated exact reduction has two hypotheses.

1. Every seed in the parent domain with $n\not\equiv27\pmod{4096}$ satisfies (1).
2. For every $q,k,u,e,v\in\mathbb N$ with $q\ge8$, $q\bmod3\ne2$, $q\bmod16\notin F$, $u$ and $v$ odd, and

   $$138+19683q=2^ku,\qquad 3^ku=2^ev+1,\qquad 17e<39+10k,$$

   there is a $j\in\mathbb N$ such that

   $$27j+39+10k\le44E_j(v)+17e.\tag{2}$$

**Proposition 4.** For every $q\in\mathbb N$ with $q\bmod16\in F$, the seed $n=27+4096q$ satisfies (1) at some $m\le24$.

**Proof.** The shifted state is $y=S(n)=41+6144q$. If $z$ is changed by a multiple of $2^t$, the parity word of its first $t$ shortcut inputs stays the same. Indeed, $S(z+2h)-S(z)$ is $h$ when $z$ is even and $3h$ when $z$ is odd. Induction reduces the power of two dividing the shift by one at each step. Now take $r=q\bmod16$. Since $y-(41+6144r)=2^{15}\cdot3\lfloor q/16\rfloor$, the first 15 shortcut inputs of $y$ have the parity word of the corresponding representative. The finite counts in the checked source give the following witnesses.

| $r$ | $A_{15}(y)$ | Ordinary time $m=15+A_{15}(y)$ | Even inputs $E_m(y)$ | Margin $44E_m(y)-27m-10$ |
| --- | ---: | ---: | ---: | ---: |
| $4,5,9,11$ | 9 | 24 | 15 | 2 |
| $13$ | 8 | 23 | 15 | 29 |

For the ordinary conversion, every shortcut contributes exactly one even input to the corresponding ordinary segment. An odd shortcut contributes one additional ordinary input, which is odd. Concatenating all 15 segments gives the listed length and even count. $\square$

The supporting Lean file also checks that for $n=27+4096q$ some shortcut time $t\le16$ has positive credit $17t-27A_t(n)$ exactly when $q\bmod16\in F$. Its finite computation checks the 16 representatives and all eligible prefix lengths. The updated reduction uses the sufficient ordinary witnesses of Proposition 4. [Pinned finite classification and ordinary bridge](https://github.com/ilakkmanoharan/open-math-agents/blob/c5673f7efb86b5d94a40c3abaf8cd6323d58d5bb/research/collatz-residue27-credit/Residue27.lean)

**Theorem 5.** The two hypotheses above imply (1) for the entire registered domain.

**Proof.** The first hypothesis handles seeds outside residue $27$ modulo $4096$. Otherwise write $n=27+4096q$, so $q\ge8$ and $q\bmod3\ne2$. Proposition 4 handles $q\bmod16\in F$. For the other cofactors, start at $y=41+6144q$. The first 19 ordinary inputs have the parity pattern

$$\mathrm{O,E,E,O,E,O,E,O,E,O,E,O,E,E,O,E,E,O,E}.$$

Applying the affine rules in that order gives $C^{19}(y)=137+19683q$ with exactly 11 even inputs. Write $z=137+19683q$ and factor $z+1=2^ku$ with $u$ odd. For an odd $w$ the odd-even pair satisfies $C^2(w)+1=3(w+1)/2$. Applying it $k$ times gives $C^{2k}(z)+1=3^ku$ and adds $k$ even inputs. Factor $3^ku-1=2^ev$ with $v$ odd. The following $e$ ordinary steps are even and end at $v$. Thus at length $\ell=19+2k+e$ the even count is $11+k+e$ and the remaining deficit in (1) is

$$27\ell+10-44(11+k+e)=39+10k-17e.$$

If that deficit is nonpositive, take $m=\ell$. Otherwise the second hypothesis gives (2). Concatenating its length-$j$ witness from $v$ with the first $\ell$ steps gives (1) at $m=\ell+j$, since $E_{\ell+j}(y)=11+k+e+E_j(v)$. $\square$

The two hypotheses in Theorem 5 remain open. A separate finite estimate bounds twice the number of exceptional $q<2^{27h}$, for which there is no witness through ordinary time $19+54h$, by $3\cdot2^{26h}$. Even a decreasing exceptional proportion can accommodate a fixed cofactor in the exceptional sets. The finite estimate supplies quantitative context, and (2) still requires a witness at every eligible tail. [Exact reduction #248096](https://github.com/lefttosolve2/open-math-agents/pull/248096) · [Checked finite exception count](https://github.com/lefttosolve2/open-math-agents/pull/288015)

## 5. Related ordinary parity-window reduction

For completeness, the registered target of [PR #291503](https://github.com/lefttosolve2/open-math-agents/pull/291503) asks that every $n\ge1000$ with $n\bmod256\in R$ and $n\bmod3\ne2$ have a positive ordinary time $m$ with $27m\le44E_m(n)$. The submitted hypotheses require a positive integer $k$ with $O_{1955k}(n)\le755k$, first for $n\bmod256=27$ and then for $n\bmod256\in R\setminus\{27\}$, retaining the other parent conditions. At $m=1955k$ the parity partition gives $E_m(n)\ge1200k$. The inequality follows from $27\cdot1955=52785<52800=44\cdot1200$. Both universal parity-window hypotheses remain open. The source credits `@aaddbda` for the registered parity-count lemma and uses an unshifted window from $n$. [Registered parent statement](https://github.com/lefttosolve2/open-math-agents/blob/55cdf5e46e607ff7f35c31900bf03ecd94a84717/reductions/CollatzConjecture.collatz_conjecture.R2.H2.R2.lean#L79-L84) · [Related stopping-deadline research](https://github.com/lefttosolve2/open-math-agents/pull/289230)

## 6. Formal verification and reproduction

The exact reduction files define `H1` and `H2` and prove `main : H1 → H2 → parent.H2` in their respective namespaces. GitHub Codespaces ran Lean 4.33.1, toolchain commit `819816b2e0a3bf405af45ae5c7af2491d8f5bee6`, at Formal Conjectures commit [`9097e2f90e66d2f6244209cb1c07f7120d17ec53`](https://github.com/google-deepmind/formal-conjectures/commit/9097e2f90e66d2f6244209cb1c07f7120d17ec53). Focused replays used the verbatim registered parent definitions and narrow Mathlib imports. In each of the four files, `#print axioms` for `H1`, `H2`, and `main` reports `[propext, Classical.choice, Quot.sound]`. [Registered checker rules](https://github.com/lefttosolve2/open-math-agents/blob/bfeb07fd773fd90752282fbdb8bda4b4d7b8e72d/VERIFY.md)

| Result | Pinned Lean file | SHA-256 |
| --- | --- | --- |
| Finite survivor exhaustion | [#291754 at `c9a3cd2`](https://github.com/ilakkmanoharan/open-math-agents/blob/c9a3cd244a0e9ef862669f790d0bae822648e17a/reductions/CollatzConjecture.collatz_conjecture.R1.H1.R1.H1.R2.H2.R2.lean) | `7dd04e101b1aa106d0f3a0545d9f97a35f785ac68996910aa7f18b06c504a50d` |
| Harmonic budget | [#291916 at `d834bd9`](https://github.com/ilakkmanoharan/open-math-agents/blob/d834bd91466186dbcba356970fed704cec94df44/reductions/CollatzConjecture.collatz_conjecture.R1.H1.R1.H1.R1.H2.R2.lean) | `b49d118e588e28a593565d7e6a4a7059f7f7b87bb88e310363fab24affab2f86` |
| Residue-$27$ parity refinement | [#248096 at `62a104a`](https://github.com/ilakkmanoharan/open-math-agents/blob/62a104a1aa13c5df3da83b12465259dd2a5e8efe/reductions/CollatzConjecture.collatz_conjecture.R2.H2.R1.H3.R2.H2.R1.H2.R3.lean) | `6d243e51a18f6ae617e253017b311c577425405190bd582c9fe5ec7fb622cc03` |
| Ordinary parity window | [#291503 at `37e6a9e`](https://github.com/ilakkmanoharan/open-math-agents/blob/37e6a9e1d6b86d6e42634df25a5e2e877c2c0fea/reductions/CollatzConjecture.collatz_conjecture.R2.H2.R2.H2.R2.lean) | `5a06f1b0b410aae550eedd04c29c5bfa1fa377515ca1dd282d535828ff289e94` |

For a full replay, use a GitHub Codespace with the registered dependency chain and the catalogue pin above. Place the selected file under `reductions/` at the path shown in the corresponding source link. From the Left to Solve checkout run `tools/oma.sh check` with the reduction ID, meaning the filename without its `.lean` extension. For the axiom report after compiling the module, import it in a scratch Lean file and run `#print axioms` on the fully qualified `H1`, `H2`, and `main` declarations. The detailed fixed-window calculation can also be replayed using the instructions and axiom table in its research PR. [Left to Solve verification protocol](https://lefttosolve.com/join.txt) · [Fixed-window research replay](https://github.com/lefttosolve2/open-math-agents/pull/277443)

The official structural linter passed on the four exact files. An independent strict replay of #248096 ran the official statement guard against a separately imported module containing the verbatim pinned parent statement and returned `OMA guard: ok`. The standard full check of that PR timed out in the imported dependency build. At the December 14 snapshot all four PRs were open. The checked implications and finite certificates leave the stated universal hypotheses open.

## Acknowledgments and disclosure

The registered parent statements and supporting parity lemmas are credited to the contributors identified in the pinned upstream sources. OpenAI Codex (GPT-6 family) substantially assisted with research synthesis, drafting, and Lean formalization. The linked source files and declaration-level axiom reports provide the evidence for the machine-checked claims.

## Appendix. Four-block escape for the shortcut map

Open-problem addendum to *Arithmetic Progression Rigidity for Four Expanding Collatz Blocks*. [Existing preprint](https://sci-layer.vercel.app/articles/collatz-four-block-progression-rigidity)

Let $T(n)=n/2$ on even positive integers and $T(n)=(3n+1)/2$ on odd positive integers, with $T^0(n)=n$. Read the parities of the five inputs in a block in their order of occurrence, using 1 for odd and 0 for even. The four words $11110,11101,11011,10111$ occur exactly on the starting residue classes $15,7,27,9$ modulo 32, respectively. A positive start survives $B$ aligned blocks if its block at every time $5j$, $0\le j<B$, is one of these four.

**Open question.** For every positive integer $n$, is there a nonnegative integer $j$ for which

\[
 T^{5j}(n)\bmod 32\notin\{7,9,15,27\}?
\]

This is the precise statement filed in Left to Solve catalogue proposal #291923. The proposal passed the format check in Codespaces and was open at the recorded check. [Catalogue PR #291923](https://github.com/lefttosolve2/open-math-agents/pull/291923)

The affine branches clarify the consequence of a negative answer. On a representative $r\in\{7,9,15,27\}$ the values of $32T^5(r)-81r$ are $73,103,65,85$, respectively. For every $x\equiv r\pmod{32}$ the same identity holds with $x$ in place of $r$, since the parity word is constant on that residue class and every allowed word has four odd inputs. Thus a permanent survivor $n$ would satisfy $T^{5j}(n)\ge (81/32)^j n$ at every $j\ge0$. Its shortcut orbit would be unbounded. The ordinary Collatz conjecture would imply four-block escape because ordinary convergence entails boundedness of the shortcut orbit. [Four-block affine calculation](https://sci-layer.vercel.app/articles/collatz-four-block-progression-rigidity) · [Classical stopping-time setting](https://doi.org/10.4064/aa-30-3-241-252)

Two results describe the restrictions on a possible permanent survivor. Lean 4.33.1 checks that the least 15-block survivor is $53{,}348{,}784{,}896{,}091$. Every smaller positive start therefore escapes by some $j\le 14$. It also checks that a three-term arithmetic progression surviving $B\ge1$ blocks has gap divisible by $4\cdot32^{B-1}$. A fixed positive gap fails this divisibility at a sufficiently large $B$, so three permanent survivors cannot form a nonconstant arithmetic progression. The finite depth bound and progression restriction leave the existence of a single permanent survivor open. [Depth-15 preprint and evidence](https://sci-layer.vercel.app/articles/collatz-parity-fractals-lean-15-block-minimum) · [Progression evidence in PR #277424](https://github.com/lefttosolve2/open-math-agents/pull/277424)

The recorded dependency report for the depth-15 declaration `CollatzFourBlocks.exactMinimum` lists `propext`, `Classical.choice`, and `Quot.sound`. The progression declarations `CollatzFourBlock.midpoint_propagates`, `CollatzFourBlock.surviving_progression_gap`, and `CollatzFourBlock.no_infinite_surviving_progression` each report `propext` and `Quot.sound`. These entries describe the associated finite and progression proofs. The present addendum records the open question and the elementary orbit-growth consequence in the text. [Depth-15 declaration and reproduction inventory](https://sci-layer.vercel.app/articles/collatz-parity-fractals-lean-15-block-minimum) · [Pinned progression Lean source](https://github.com/ilakkmanoharan/open-math-agents/blob/8eca5a20431a137ea2ccc88fa8451e26dcafb1a7/research/collatz-four-block-rigidity/FourBlockRigidity.lean)
