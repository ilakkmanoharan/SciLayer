# Pointwise Pressure Bounds and Exact Competing-Cycle Exclusions in Residue-Affine Maps

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416

Working preprint · 25 December 2026 · AI-assisted · not peer reviewed

## Abstract

We derive exact mixed-cycle necessity, coefficient-histogram period inequalities, distinct-state packing and a logarithmic pressure bound for nonrepeating survivors. A direct audit covers one million seeds per reconstructed map and exact period exclusions are recorded for all 60 systems. Nine generic Lean lemmas support the arithmetic reductions. Larger mixed cycles and arbitrary aperiodic escape remain open.

**Status: partial mathematical reductions and exact finite evidence; unrestricted exclusion OPEN.** This follows GFG-10D and GFG-07/07B. The catalogue comprises the 59 reconstructed fractal-inspired systems plus ordinary Collatz. Catalogue reconstructions require independent source review.

For each map write \(T(mq+r)=a_rq+b_r\), \(a_r>0\), and \(c_r=mb_r-a_rr\), so \(mT(x)=a_rx+c_r\) for \(x\equiv r\pmod m\). The survivor sets are defined relative to the starting integer as in GFG-10.

## 1. Exhaustive structural split and finite exclusion

A forever-surviving seed either has a repeated state, hence enters a competing positive-integer cycle, or has pairwise distinct states. The latter orbit tends to infinity: at most \(R\) distinct positive integers lie in \([1,R]\). Any competing cycle has a minimum \(n\), and all its iterates remain at least \(n\) and avoid the target; hence its minimum belongs to every \(S_L\).

The direct, seed-relative sweep (no suffix cache) tested all 60 maps and seeds \(1\le n\le10^6\), with a limit of 100,000 iterations per non-target seed. No unresolved seed was observed; the largest first-discharge time was 9,842 steps (deleted cells d=10, seed 78,733). This excludes every competing cycle with minimum at most \(10^6\), without a period restriction, and proves eventual target entry for that finite seed range by strong induction at first discharge. The finite computation is not a Lean proof of the audit.

Set \(N=1,000,001\). Every infinite survivor starts at least \(N\); every competing cycle lies entirely at or above \(N\).

## 2. Exact mixed-cycle exclusion (all 60)

For \(x\ge N\), define \(D=mN\), \(\ell_r=a_rN+\min(c_r,0)\), \(u_r=a_rN+\max(c_r,0)\). Then \(\ell_r/D\le T(x)/x\le u_r/D\). All lower factors are positive in the catalogue at this threshold. Multiplying along a cycle of period \(k\) gives

\[
\prod_{j<k}\ell_{r_j}\le D^k\le\prod_{j<k}u_{r_j}.
\]

The GFG-07B equality graph is acyclic: for the certified prime \(p\mid m\), exponent \(e=v_p(m)\), every \(L\)-step block contains a strict valuation-deficit branch, \(L\le7\). Every neutral branch \(a_r=m\) is an equality branch. Hence no block contains only neutral branches.

For every system exact integer comparisons verify

\[
 U_c\max(D,\max_{a_r\le m}u_r)^{L-1}<D^L
 <L_e\min(D,\min_{a_r\ge m}\ell_r)^{L-1},
\]

where \(U_c=\max_{a_r<m}u_r\), \(L_e=\min_{a_r>m}\ell_r\).

Consequences:

* Every competing cycle contains both an expanding and a contracting coefficient. Otherwise, repeating the cycle in length-\(L\) blocks forces strict decay or strict growth, contrary to periodicity.
* Every never-descending, nonrepeating orbit must use expanding coefficients infinitely often. An eventual tail with no expansion would contract geometrically and eventually fall below the seed.
* In 23 systems the induced noncontracting residue graph (vertices \(a_r\ge m\)) has only simple cyclic SCCs. Any infinite path in it eventually follows a directed residue cycle. GFG-07 says every arithmetically realized eventual periodic residue itinerary is eventually periodic in the integers, so nonrepeating survivors in those 23 must also use contracting coefficients infinitely often. This is not asserted for the remaining 37 systems.

## 3. Exact cycle length certificates

Group residues by coefficient \(a\), take the minimum \(\ell_a\) and maximum \(u_a\) within each group, and let \(h_a\) count its occurrences. Every competing cycle satisfies

\[
\sum_a h_a=k,\quad
\prod_a\ell_a^{h_a}\le D^k\le\prod_a u_a^{h_a},\quad
L\sum_a h_a(e-v_p(a))\ge k.
\]

Both expansion and contraction occur. The deficit inequality follows by summing the \(k\) cyclic windows of length \(L\), with multiplicity even when \(k<L\). This implies \(\prod_a a^{h_a}\ne m^k\). Any period with no compatible histogram is excluded.

The elementary independent test excludes \(k\) if \(U_cU_{\max}^{k-1}<D^k\). In a least-period cycle, the remaining \(k-1\) states are distinct, so the sorted values are at least \(N,N+1,\ldots\). Let \(a_*=\max_r a_r\) and \(c_*=\max(0,\max_{a_r\ge m}c_r)\). Contracting ratios are less than 1, and \(a_*/m>1\). Consequently every other step ratio is bounded above by \((a_*y+c_*)/(my)\) at any lower magnitude \(y\) for that state. A stronger rank-packed necessary inequality is

\[
1\le\frac{U_c}{D}\prod_{j=0}^{k-2}\frac{a_*(N+j)+c_*}{m(N+j)}.
\]

The implementation uses dyadic rank bins, bounding each decreasing factor by its value at the left endpoint. All comparisons use exact integer products.

The histogram algorithm uses exact monotone product updates for two coefficient groups, and integer branch-and-bound for multiple groups, halting conservatively at recorded caps. A compatible histogram is only the first unexcluded length, **not a cycle**. A search cap does not exclude its first untested length.

Selected exact lower bounds for the least period of a hypothetical competing cycle:

```text
| System | Lower bound (map iterations) |
|---|---:|
| Ordinary Collatz | 7,667 |
| Ternary seven-cycle | 665 |
| Sierpiński triangle | 665 |
| Cantor dust | 577 |
| Thue-Morse d=10 | 7,095 |
| Deleted cells d=7 | 14,123 |
| Deleted cells d=8 | 36,995 |
| Deleted cells d=9 | 50,001 (cap) |
| Deleted cells d=10 | 50,001 (cap) |
```

All 60 rows and search reasons are in the JSON. No unrestricted cycle exclusion is claimed.

## 4. New pointwise necessary condition (all 60)

Let \(x_0=n>1,x_1,\ldots,x_k\) be an orbit prefix with \(x_j\ge n\) and distinct \(x_0,\ldots,x_{k-1}\). Define

\[
P_k=\frac{\prod_{j<k}a_{r_j}}{m^k},\qquad
\eta=\max_r\frac{\max(0,c_r)}{a_r}.
\]

Exact multiplication of the affine equations and \(1+t\le e^t\) give

\[
1\le x_k/n=P_k\prod_{j<k}\left(1+\frac{c_{r_j}}{a_{r_j}x_j}\right)
\le P_k\exp\left(\eta\sum_{j<k}\frac1{x_j}\right).
\]

All visited states are distinct and at least \(n\). Sorting them yields \(x_{(j)}\ge n+j\); hence

\[
\sum_{j<k}1/x_j\le\sum_{j<k}\frac1{n+j}\le\log\frac{n+k-1}{n-1}.
\]

For every prefix of a nonrepeating infinite survivor,

\[
\boxed{P_k\ge\left(\frac{n-1}{n+k-1}\right)^\eta.}
\]

In particular a negative linear log-coefficient drift, or any subsequence below this logarithmic lower envelope, is impossible. This is pointwise, not a density argument. Nonnegative drift and sufficiently near-critical negative drift remain open.

For ordinary Collatz, \(m=2\), \(a_0=1,a_1=6,c_0=0,c_1=2\), \(\eta=1/3\). With \(o_k\) odd and \(e_k=k-o_k\) even steps,

\[
e_k\log2-o_k\log3\le\frac13\log\frac{n+k-1}{n-1}.
\]

Equivalently \(o_k\ge [k\log2-\tfrac13\log((n+k-1)/(n-1))]/\log6\). The lower asymptotic odd-step frequency is at least \(\log2/\log6\approx0.38685\). It is not established that every realized integer itinerary violates the inequality.

## 5. Residue-packed exact refinement

If residue \(r\) occurs \(h_r\) times among the distinct states, its sorted states are at least \(y_{r,j}=n+((r-n)\bmod m)+mj\), \(0\le j<h_r\), with the least nonnegative residue chosen. Replace negative offsets by zero and use monotonicity of each positive-offset ratio. A necessary integer inequality is

\[
\boxed{\prod_r\prod_{j<h_r}(a_ry_{r,j}+c_r^+)
\ge m^k\prod_r\prod_{j<h_r}y_{r,j},\quad c_r^+=\max(0,c_r).}
\]

A dual lower bound uses \(c_r^-=\min(0,c_r)\) and clips negative numerators to zero; for a cycle both product bounds apply. This retains magnitude information discarded by coefficient pressure or survivor density. The Python code evaluates the interval with exact integer products.

## 6. Open proof obligations

1. Exclude all remaining mixed competing cycles satisfying exact histograms, packing, affine fixed-point and integer residue constraints.
2. Exclude all nonrepeating, arithmetically realized infinite survivors satisfying the logarithmic drift envelope.

GFG-07 excludes eventual periodic symbolic itineraries, not aperiodic ones. Exponential residue-density decay cannot establish pointwise exclusion: an isolated exceptional integer could survive every decreasing density-zero approximation. The prior 3n+5 control illustrates this distinction.

Proposed next objective GFG-10P-R: combine residue-packed bounds with exact affine cylinder arithmetic for nonperiodic near-critical or positive-pressure itineraries, establishing a pointwise obstruction rather than average drift. This is open.

Lean source formal/gfgcf/GFG10P.lean contains the product telescoping, weighted path, cycle interval, periodic minimum and finite exclusion lemmas. The real logarithmic envelope and catalogue length searches are ordinary mathematical arguments and exact Python computations, not claimed as kernel-verified conclusions.

## Reproduce

From experiments/:

    python3 gfg10p_seed_audit.py --workers 4 > /tmp/gfg10p_seed.json
    cmp gfg10p_seed_evidence.json /tmp/gfg10p_seed.json
    python3 gfg10p.py --N 1000001 --period-cap 50000 > /tmp/gfg10p.json
    cmp gfg10p_evidence.json /tmp/gfg10p.json
    python3 -m unittest -v test_gfg10p.py

From formal/gfgcf/: lake build; lake env lean GFG10P.lean.

## References and provenance

- J. C. Lagarias (1985), *The 3x + 1 Problem and its Generalizations*, American Mathematical Monthly 92(1), 3–23. [DOI 10.1080/00029890.1985.11971528](https://doi.org/10.1080/00029890.1985.11971528).
- M. V. P. Garcia and F. A. Tal (1999), *A note on the generalized 3n + 1 problem*, Acta Arithmetica 90, 245–250. [DOI 10.4064/AA-90-3-245-250](https://doi.org/10.4064/AA-90-3-245-250).
- T. Tao (2019), *Almost all orbits of the Collatz map attain almost bounded values*, [arXiv:1909.03562](https://arxiv.org/abs/1909.03562). This concerns almost-all results and is not an unrestricted convergence proof.
- I. Manoharan, [Fifty-nine fractal cycle-entry conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) (catalogue inspiration; the reconstructed rules still require independent source verification).
- I. Manoharan, [Orbit growth, cycle certificates, and descent criteria for Collatz maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (previous correction and orbit-sparsity work).
- I. Manoharan, [Exact survivor trees, exceptional adic sets, and coupled dynamics](https://sci-layer.vercel.app/articles/collatz-fractal-atlas-survivor-entropy-coupling) (related finite survivor enumeration and moment certificates).
- [Public complete research snapshot](https://github.com/ilakkmanoharan/ilak-conjectures/tree/e5d6a29e0636e717550bd8b9ee49fd2f997c012c/research/gfgcf/2026-12-25): Python experiments, exact JSON evidence, Lean 4.19 sources, and recorded axiom reports. The draft [research archive PR #11](https://github.com/ilakkmanoharan/ilak-conjectures/pull/11) is not an upstream acceptance.

**Verification scope.** The source snapshot records 85 distinct formal axiom reports in verified code run 51738938590, including 60 finite catalogue premises and seven new pressure lemmas. The 85 declarations contain only standard Lean axioms or none; the actual real/analytic proofs, original catalogue reconstruction and full convergence conjectures are not kernel formalized. A prior draft failing CI was corrected, not counted. The full 34-test local suite passed before the final sparsity extension; the six critical-pressure tests subsequently passed with the extension. See the evidence files, pinned source and milestone register for exact details. The latest complete results supersede historical roadmap statements in the notes.

**AI disclosure.** This preprint was developed with AI-assisted drafting, mathematical exploration, implementation and testing under the author's direction. It has not been peer reviewed. Neither novelty nor universal Collatz convergence is claimed. The author should review and verify the mathematical arguments and all publication metadata independently.


**Final archive CI:** [run 51739369172](https://github.com/ilakkmanoharan/FractalDynamicsAtlas/actions/runs/51739369172) passed the proof and reproducibility jobs at commit `b8ca9824b95a9c7c8a15c232e9d89838e4ff59fa`. The analytic real inequalities remain ordinary mathematical proofs rather than Lean theorems.
