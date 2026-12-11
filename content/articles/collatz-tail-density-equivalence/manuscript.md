# An Odd-Density Criterion for Collatz Convergence

**Ilakkuvaselvi Manoharan**  
Independent Researcher, Naperville, Illinois, USA  
[ORCID 0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416)  
Preprint, version 1 · December 10, 2026

## Abstract

For every positive starting value of the shortcut Collatz map, the orbit reaches 1 if and only if the lower asymptotic density of odd inputs is strictly less than 17/27. The Lean 4.33.1 theorem expresses this density condition using a fixed rational margin and arbitrarily long prefixes. Its forward direction uses an integer product estimate above 255 and a kernel-checked table for the remaining positive values. The same margin supplies a finite parity-count witness for any prescribed debt in the residue-27 reduction modulo 4096. The universal residue-27 assertion remains open.

## 1. Statement and density convention

Use the shortcut map $T(x)=x/2$ for even $x$ and $T(x)=(3x+1)/2$ for odd $x$. Write $o_x(t)$ for the number of odd inputs among $x,T(x),\ldots,T^{t-1}(x)$. The Lean predicate `DensitySlack x` asserts that a positive integer $b$ exists such that for every natural $N$ some $t\ge N$ satisfies

$$b\,27o_x(t)+t\le b\,17t.\tag{1}$$

For $t>0$, this gives $o_x(t)/t\le17/27-1/(27b)$ along arbitrarily long prefixes. Conversely, when the lower limit is below $17/27$, choose $b$ so that $1/(27b)$ is smaller than the gap. Arbitrarily large $t$ then satisfy (1). This is the real-analysis interpretation of the integer predicate.

**Theorem.** For every positive natural $x$, `DensitySlack x` holds if and only if $T^t(x)=1$ for some natural $t$. The declaration is `CollatzTailDensity.densitySlack_iff_hits_one`.

## 2. Proof

For any natural debt $D$, choose a witness to (1) with $N=bD$. Then $27o_x(t)+D\le17t$. Assume every state of the orbit is at least 256. An even input $z$ satisfies $2T(z)=z$, and an odd input satisfies $512T(z)=768z+256\le769z$. Multiplication along a prefix with $o=o_x(t)$ odd inputs gives

$$2^t256^oT^t(x)\le769^o x.$$

Raise this to the seventeenth power and use the exact integer comparison $769^{17}\le 2^{27}256^{17}$. Cancelling $256^{17o}$ gives $2^{17t}T^t(x)^{17}\le2^{27o}x^{17}$. Using $27o+D\le17t$ and positivity, we obtain $2^D\le x^{17}$. Taking $D=x^{17}$ contradicts $2^D>D$. Thus the orbit reaches a positive integer below 256. A finite Lean calculation verifies that $T^{150}(u)$ is 1 or 2 for all $1\le u\le255$. The orbit then reaches 1 within at most 151 further shortcut steps.

For the converse, suppose $T^i(x)=1$. The cycle $1\to2\to1$ contributes exactly $s$ odd inputs in $2s$ steps, so $o_x(i+2s)\le i+s$. For a given $N$, take $s=N+11i$ and $t=i+2s$. Then $t\ge N$ and $27(i+s)\le16(i+2s)$, since $11i\le5s$. This gives (1) with $b=1$.

## 3. Application to the residue-27 reduction

Let $C$ be the ordinary map, with odd branch $3z+1$ and even branch $z/2$. A shortcut prefix of length $t$ expands to $m=t+o_x(t)$ ordinary steps with exactly $t$ even inputs. If $E_x(m)$ denotes their number, (1) therefore yields a witness to $27m+D\le44E_x(m)$ for every natural $D$.

In the residue-27 reduction, take $n=27+4096q$ with $q\ge8$ and $q\not\equiv2\pmod3$. The affine prefix reaches $a=137+19683q$ from $(3n+1)/2$ after 19 ordinary steps. Write $a+1=2^ku$ and $3^ku=2^ev+1$ with $u,v$ odd. Applying the debt result to $v$ with the positive part of $39+10k-17e$ gives

$$27m+39+10k\le44E_v(m)+17e.$$

For $q=9$ the seed is $36{,}891$, with $k=0$, $e=2$, $v=44{,}321$, and debt 5. Lean verifies $T^{49}(44{,}321)=1$. This supplies one positive-debt instance. The density hypothesis for all eligible tails is equivalent to convergence of those same tails. Establishing the finite parity-debt witness for every eligible tail remains open here.

## 4. Lean axiom audit

The formal statement uses natural numbers throughout. The proof was checked in Codespaces with Lean 4.33.1. In the table, P denotes `propext`, C denotes `Classical.choice`, and Q denotes `Quot.sound`. These are transitive dependencies reported by `#print axioms`. The finite orbit table uses kernel evaluation via `decide`.

| Declaration in namespace `CollatzTailDensity` | Dependencies |
| --- | --- |
| `shortcut_prefix` | P, C, Q |
| `densitySlack_pays` | P, C, Q |
| `residue27_residual` | P, C, Q |
| `product_above_cutoff` | P, Q |
| `densitySlack_hits_cutoff` | P, C, Q |
| `small_seed_hits_one` | P, Q |
| `densitySlack_iff_hits_one` | P, C, Q |
| `small_tail_residual` | P, C, Q |
| `residue27_q9_densitySlack` | P, Q |

In the matching Mathlib environment, include the source directory on `LEAN_PATH`. Run `lake env lean -j 1 -DautoImplicit=false -DrelaxedAutoImplicit=false -o CollatzTailDensity.olean CollatzTailDensity.lean`, then run the same Lean command with `CollatzTailDensityCutoff.lean` as input and omit the `-o` option. The two sources contain all audit commands. The release archive includes the full audit output and source hashes.

## Research records

- [Left to Solve PR #251173 and formalization at the audited revision](https://github.com/lefttosolve2/open-math-agents/pull/251173/commits/09b6343b52fe3870cc05109c9b4bf48b3610b124)
- [Left to Solve PR #248096, residue-27 parity-count reduction](https://github.com/lefttosolve2/open-math-agents/pull/248096)
- [LemmaPilot PR #15, supporting notes](https://github.com/ilakkmanoharan/LemmaPilot/pull/15)

AI assistance was used to draft this preprint from the research record and prepare the release.
