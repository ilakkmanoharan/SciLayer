# Finite parity-witness counts and a pointwise restriction for Collatz

Ilakkuvaselvi Manoharan  
Independent Researcher, Naperville, Illinois, USA  
[ORCID 0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416)  
December 13, 2026 · Preprint, version 1

## Abstract

We count cofactor classes for starts congruent to 27 modulo 4096 whose parity deficit stays positive in the shifted Left to Solve witness test. Binomial upper and lower bounds give the exact exponential rate at shortcut boundaries. Lean 4.33.1 verifies the affine parity bijection, an exponential upper bound at ordinary time, and convergence for positive shortcut starts below 500. A separate argument gives a necessary positive lower limit for the normalized deficit of any seed that indefinitely avoids the witness. The pointwise witness and the Collatz conjecture remain open.

## Registered question

Let $T$ be the ordinary Collatz map, and let $S$ be the shortcut map $S(x)=x/2$ on even inputs and $S(x)=(3x+1)/2$ on odd inputs. The registered hypothesis asks for an ordinary-time prefix from $y=(3n+1)/2$ whose even-step count $E_m$ satisfies $27m+10\le44E_m$, for every eligible $n$. The deficit is $D=27m+10-44E_m$. One ordinary odd step adds 27 to the deficit and one even step subtracts 17. Thus the weight of a complete odd shortcut is $+10$, and the weight of an even shortcut is $-17$. An intermediate point of an odd shortcut increases the deficit, so it cannot be the first crossing from a positive value to a nonpositive one. [Registered hypothesis](https://lefttosolve.com/p/CollatzConjecture.collatz_conjecture.R2.H2.R1.H3.R2.H2.R1.H2) · [Merged parent reduction](https://github.com/lefttosolve2/open-math-agents/pull/225197)

For $n=27+4096q$, the prefix from $y=41+6144q$ has 19 ordinary steps with positive deficit throughout and ends at $x=137+19683q$ with deficit 39. Set $D_0=39$ at this state and write $D_j$ for the deficit after $j$ complete shortcuts from it. The registered class conditions on this progression are $q\ge8$ and $q\equiv0$ or $1\pmod 3$. [Existing residue-27 reduction and prefix proof](https://github.com/lefttosolve2/open-math-agents/pull/248096) · [Preprint, classical parity and LP5](https://sci-layer.vercel.app/articles/collatz-research-record)

## How many residue classes can lack a short witness?

For an integer $k\ge1$, let $N_k$ count the residue classes of $q$ modulo $2^{27k}$ with no crossing through the first $27k$ complete tail shortcuts. The count satisfies

$$
\frac{1}{27k}\binom{27k}{17k}\ \le\ N_k\ \le\ (27k)\binom{27k}{17k-1}.
$$

$$
\frac{N_k}{2^{27k}}\ \le\ \frac32\left(\frac{5^{27}}{2^{37}3^{17}}\right)^k < \frac{3}{2^{k+1}}.
$$

After fixing a prefix of $j$ shortcut parities, increasing the input by $2^j$ increases the endpoint by $3^s$, where $s$ is the number of odd shortcuts in the prefix. This follows by propagating the input difference through each parity-preserving step. Since $3^s$ is odd, the two lifts to depth $j+1$ give opposite next parities. Induction therefore bijects depth-$j$ parity words with residues modulo $2^j$. The initial coefficient $19683$ is odd, so the same bijection holds for $q$. This specializes the standard finite parity-vector parametrization and the counting method used in Terras's exponential stopping-time estimate to the registered shifted test. [Bernstein and Lagarias, *The 3x+1 Conjugacy Map*](https://doi.org/10.4153/CJM-1996-060-x) · [Lagarias, survey Theorem D](https://web.williams.edu/Mathematics/sjmiller/public_html/355Sp24/addcomments/Lagarias_3x%2B1AndItsGeneralizations.pdf#page=7)

A word with $s$ odd shortcuts at depth $27k$ has endpoint deficit $39+27s-459k$. If it has no crossing, this endpoint is positive and hence $s\ge17k-1$. The binomial coefficients decrease from this threshold onward, and there are at most $27k$ terms. For the exponential bound, weight a word by $3^s2^{27k-s}$. The total weight over all words is $5^{27k}$, and each surviving word has weight at least $3^{17k-1}2^{10k+1}$. Dividing the resulting count bound by $2^{27k}$ gives the stated fraction. The strict inequality follows from the exact comparison $2\cdot5^{27}<2^{37}3^{17}$. The Chinese remainder theorem gives the same fraction in each eligible ternary class, measured modulo $3\cdot2^{27k}$. Every word recorded as having a crossing before this shortcut boundary supplies one by ordinary time $19+54k$.

For the lower bound, consider words with exactly $17k$ odd and $10k$ even shortcuts. Their total weight in the deficit walk is zero. Rotate each word just after a place where its partial deficit change is minimal. Every prefix of the rotated word has nonnegative change, so the baseline 39 stays positive. At most $27k$ words produce any one rotation. This gives the lower bound and, by the binomial entropy limit, the exact exponential rate $\lim_{k\to\infty} \log_2 N_k/(27k) = H_2(17/27)$, where $H_2(p)=-p\log_2 p-(1-p)\log_2(1-p)$.

## What indefinite avoidance would require of one seed

For any positive integer shortcut start and any fixed positive initial deficit, an orbit with $\liminf_{j\to\infty}D_j/j<1/100$ reaches 1. Consequently, a fixed eligible seed that never gets the registered witness must have $\liminf D_j/j\ge1/100$.

To prove this, the sequence $100D_j-j$ must be unbounded below under the stated liminf condition. At arbitrarily large new record minima $j$, every suffix of $d=j-i$ shortcuts has $100(D_j-D_i)\le d$. If $s$ of them are odd, then $D_j-D_i=27s-17d$, and hence $s\le63d/100$. The affine slope of that suffix is $3^s/2^d\le r^d$, where $r=3^{63/100}/2<999/1000$. The strict comparison is equivalent to $3^{63}1000^{100}<2^{100}999^{100}$.

Each odd shortcut adds $1/2$ before its later suffix is applied, and an even shortcut adds zero. Writing $x_j=S^j(x_0)$, the affine expansion at a record time therefore gives

$$
  x_j\le r^j x_0+\frac12\sum_{d=0}^{j-1}r^d
      = r^j x_0+\frac{1-r^j}{2(1-r)}.
$$

As the record times tend to infinity, the right side tends to $1/(2(1-r))<500$. At a sufficiently late record time, the state is a positive integer below 500. These starts reach 1 by finite checking. Once the trajectory reaches 1, the shortcut cycle $1\to2\to1$ decreases the deficit by 7 every two shortcuts, eventually giving the witness. This argument also excludes a fixed positive seed from the balanced infinite concatenations used for the lower bound.

The classical multiplicative parity estimate also gives a stronger necessary condition for an orbit avoiding 1. Every state in such an orbit is at least 500. An odd shortcut multiplies each positive state by at most $(3+1/500)/2$, and an even shortcut multiplies it by $1/2$. Hence $500\le x_j\le x_0(1501/500)^{s_j}/2^j$, where $s_j$ counts odd shortcuts. Taking logarithms gives $\liminf s_j/j\ge\log 2/\log(1501/500) >63/100$, where the strict comparison is $1501^{63}<2^{100}500^{63}$. This implies $\liminf D_j/j>1/100$. The suffix-record argument above gives a separate finite-time criterion at a sufficiently late low-debt record. [Monks and Yazinski, Theorem 2.7 and Lemma 4.2](https://monks.scranton.edu/files/pubs/AutoConjV13.pdf#page=6)

The count describes sets of residue classes across changing depths. A nested sequence can contain a single positive integer despite an exponentially shrinking fraction of surviving classes. The suffix argument gives a necessary rate of deficit growth for such an integer. Excluding that growth for every eligible seed, or supplying a different pointwise witness, remains open. Terras and Everett proved density-one finite first descent, and Tao proved an almost-everywhere orbit-minimum theorem in logarithmic density. The estimate here concerns the specified shifted parity test. [Terras](https://eudml.org/doc/205540) · [Tao](https://doi.org/10.1017/fmp.2022.8)

## Finite Lean evidence

Lean 4.33.1 in GitHub Codespaces checked the weighted word sum, endpoint weight bound, and affine parity bijection. The ordinary-time consequence is

`CollatzPrefixBounds.residue27_bounded_exception_count`.

It bounds twice the number of cofactor representatives with no witness by ordinary time $19+54k$ by $3\cdot2^{26k}$. The sharper estimate at the shortcut boundary and the matching entropy rate follow from the mathematical derivations above. [Finite word source](https://github.com/lefttosolve2/open-math-agents/blob/b7983166c314fff20b22af2a330c5ac7be3a6d98/research/collatz-frontier-prefix-bounds/PrefixBounds.lean) · [Residue-27 source](https://github.com/lefttosolve2/open-math-agents/blob/b7983166c314fff20b22af2a330c5ac7be3a6d98/research/collatz-frontier-prefix-bounds/Residue27PrefixBounds.lean) · [Axiom report](https://github.com/lefttosolve2/open-math-agents/blob/b7983166c314fff20b22af2a330c5ac7be3a6d98/research/collatz-frontier-prefix-bounds/AXIOMS-PREFIX.txt)

In `CollatzSmallOrbit`, Lean checked `ratio_margin` and `multiplicative_margin` without axiom dependencies. It checked `hits_one_below_500`, which exhibits a time at most 129 for every positive seed below 500 and depends on `propext` and `Quot.sound`. The suffix and logarithmic arguments are paper proofs. [Small-orbit source](https://github.com/lefttosolve2/open-math-agents/blob/b7983166c314fff20b22af2a330c5ac7be3a6d98/research/collatz-frontier-prefix-bounds/SmallOrbit.lean) · [Axiom report](https://github.com/lefttosolve2/open-math-agents/blob/b7983166c314fff20b22af2a330c5ac7be3a6d98/research/collatz-frontier-prefix-bounds/AXIOMS-SMALL.txt)

The source archive contains the original checked files in `Formal/`. Use the following checkout revisions in Codespaces.

- Formal Conjectures at `9097e2f90e66d2f6244209cb1c07f7120d17ec53`.
- Mathlib at `0df444a360eaa60ab8c11dca51a86af692955474`.

From that project, run the following with the path to the evidence directory. The two helper files reproduce the earlier 19-step prefix and the ordinary/shortcut parity bridge. [Prior bridge source](https://github.com/ilakkmanoharan/SciLayer/blob/4f5ebb26a080268e36b6db9452ce1a11902c4c11/content/articles/collatz-tail-density-equivalence/CollatzTailDensity.lean)

```sh
lake env bash -c '
  set -e
  export LEAN_PATH="$1:$LEAN_PATH"
  cd "$1"
  lean --version
  lean -o CollatzFrontierDelay.olean CollatzFrontierDelay.lean
  lean -o CollatzTailDensity.olean CollatzTailDensity.lean
  lean -o PrefixBounds.olean PrefixBounds.lean
  lean Residue27PrefixBounds.lean
  lean -DautoImplicit=false -DrelaxedAutoImplicit=false SmallOrbit.lean
' _ /absolute/path/to/this/evidence
```

## Research record and AI disclosure

OpenAI Codex (GPT-6 family) assisted with the mathematical argument and Lean formalisation and produced most of the written draft. The named author directs the research and takes responsibility for this release. The Lean certificates and the mathematical arguments above have the separate scopes stated in the evidence section. [Pinned Left to Solve evidence](https://github.com/lefttosolve2/open-math-agents/tree/b7983166c314fff20b22af2a330c5ac7be3a6d98/research/collatz-frontier-prefix-bounds) · [Left to Solve PR #288015](https://github.com/lefttosolve2/open-math-agents/pull/288015) · [LemmaPilot PR #25](https://github.com/ilakkmanoharan/LemmaPilot/pull/25) · [LemmaPilot proof record](https://ilakk-manoharan.vercel.app/projects/lemmapilot/collatz-conjecture/reductions#shifted-parity-witness-counts) · [Collatz Conjecture Challenge record](https://ccchallenge.org/#Manoharan2026z)
