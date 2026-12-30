**SciLayer preprint notice.** This paper is published as author-authorized AI-assisted finite analytic research, with independently unreviewed mathematical claims and exact scoped Lean evidence only. See [owner batch #105](https://github.com/ilakkmanoharan/YangMillsResearch/pull/105), [kernel audit](https://github.com/ilakkmanoharan/YangMillsResearch/actions/runs/52681769819/job/163037311919) and [original PDF](https://sci-layer.vercel.app/papers/ym-w6-d1-r3-h13t-d-winding-bond-screening/Research_Paper.pdf). No full physical Yang–Mills mass-gap proof or upstream acceptance is asserted.


**Research ID:** W6-D1.R3.H13T-D. Finite analytic research in review; substantial AI-assisted derivation and writing. No continuum claim or full kernel formalization.

## Abstract

For arbitrary fixed spatial endpoints of the one-step SU(2) Wilson transfer kernel, we give a positive auxiliary-bond representation in which a longitudinal center twist can be gauged away on every active subgraph with no odd winding cycle. The distribution of active edges is dominated by independent Bernoulli edges of parameter $p=1-e^{-2\beta}$. The two endpoint partition integrals have an identical unfrustrated part, which yields a symmetric pointwise ratio bound controlled by a winding event. A simple-cycle count gives joint-volume exponential screening at sufficiently small coupling on growing cubes; an independent cut bound gives screening on long thin tori even with increasing coupling in a specified regime. The row ratio bounds propagate to every positive integer time block by the actual semigroup, without accumulating an error per step. Inverse moments under the reference row are consequently controlled; at moment order one there is a quadratic rather than linear error. The physical weak-coupling cubic limit and fine-history conditional moments remain open.

## Question and assumptions

Extend the central-endpoint comparison in H13T-C [4] to a joint geometry estimate. Unlike its special flat-boundary argument, the present comparison allows arbitrary **fixed** spatial SU(2) links $U,V$. Use the finite transfer construction in [2], not a continuum model. Let the periodic rectangular spatial lattice have dimension $d$, every side at least 3, longitudinal length $L$, cross-section $A$ and $N=AL$ vertices. Let $E$ denote its positively oriented nearest-neighbor edges, viewed as an undirected simple graph for the auxiliary bonds. Write $s_e=-1$ on the seam in the longitudinal direction and $+1$ elsewhere. The center transformation $R$ multiplies precisely these spatial links by $-I$. All spatial plaquette signs cancel, and the ground-state weight is center invariant in the positive finite transfer setting of [2].

For temporal spins $g_x\in SU(2)$, put $f_e(g)=(1/2)\operatorname{ReTr}(U_e g_y V_e^{-1}g_x^{-1})$ for $e=(x,y)$. The factor is real in $[-1,1]$; sign changes of temporal variables satisfy $f_e(\eta g)=\eta_x\eta_y f_e(g)$ for vertex signs $\eta_x\in\{\pm1\}$. The exact orientation convention can be reversed without changing these two facts. The temporal partition integrals are

$$ Z_t(U,V)=\int \prod_{e\in E} e^{\beta t_e f_e(g)}\,d\mu(g),\qquad t=1\text{ or }s, $$

with product normalized Haar $\mu$ and $\beta\ge0$. The ratio of the full stationary row densities $k_1(U,RV)/k_1(U,V)$ equals $Z_s/Z_1$ since the spatial action and ground-state factors cancel. We use the positive-bond expansion idea of joint spin-bond representations [5] and the general philosophy of percolative boundary control [6]. These elementary tools are established; we claim no comprehensive novelty review.

## R1. Common good mass (H1 and H2)

For $w_e^t(g)=e^{\beta(1+t_ef_e(g))}-1\ge0$, expand

$$ e^{\beta |E|} Z_t=\sum_{B\subseteq E} W_t(B),\qquad W_t(B)=\int\prod_{e\in B}w_e^t(g)\,d\mu(g). $$

The graph $B$ is good if every cycle in it has sign product $+1$. On such a graph there are vertex signs with $s_e=\eta_x\eta_y$ on every active edge: assign a sign at each component root and extend along a spanning tree; cycle consistency checks the nontree edges. Conversely such signs imply positive products on cycles. Haar invariance under $g_x\mapsto\eta_xg_x$ proves $W_s(B)=W_1(B)$ for every good $B$. Thus the two full positive sums share the same strictly positive good mass (including the empty subset), although they may differ on bad graphs.

For either $t$, normalize the joint spin-bond measure with weights $\prod_{e\in B}w_e^t(g)$. Its spin marginal is the actual temporal conditional distribution. Given $g$, the bonds are independent, with probability $w/(1+w)=1-e^{-\beta(1+t_e f_e)}\le p:=1-e^{-2\beta}$. Couple using independent uniforms per edge, conditionally on the sampled spins. The active graph is contained in a product Bernoulli-$p$ graph. Badness is increasing, so both normalized bad masses are at most the product-model bad probability. See the R1 companion for the exact proof and role of center symmetry.

## R2. Winding, cuts and semigroup likelihood (H1-H3)

A bad graph contains a simple cycle whose lift to the longitudinal covering direction moves by an odd multiple of $L$. It has at least $L$ edges. Numbering starting vertices and directed first steps overcounts the simple cycles of length $k$ by at most $N(2d)(2d-1)^{k-1}$. With $\rho=(2d-1)p$, the probability of a bad graph is at most

$$ b_{\mathrm{cycle}}=\frac{2dN}{2d-1}\frac{\rho^L}{1-\rho}\quad(\rho<1). $$

Independently, every odd-winding cycle uses an edge crossing each of the $L$ transverse cuts (take the signed crossing number of the lifted cycle). Those cuts consist of $A$ disjoint edges each. In the product bond model, the event that every cut has at least one active edge has probability

$$ b_{\mathrm{cut}}=[1-(1-p)^A]^L=[1-e^{-2\beta A}]^L. $$

In the formulas below take $\epsilon$ to be the minimum of $b_{\mathrm{cut}}$ and $b_{\mathrm{cycle}}$ when the latter is defined, otherwise $b_{\mathrm{cut}}$. In finite volume and finite coupling $0\le\epsilon<1$. Denote $a=1-\epsilon$. Because the common good mass is at least $a$ times either full sum and at most either sum,

$$ a\le Z_s/Z_1\le a^{-1}. $$

This estimate is uniform in the spatial endpoints. In particular at the central flat endpoints of [4], $0\le D_\beta=\log(Z_1/Z_s)\le-\log a$. In all rows, the essential log-oscillation is at most $-2\log a$.

For every integer $m\ge1$, integrate the pointwise last-step bound against the nonnegative $(m-1)$-step density relative to the stationary ground-state law $\pi$. The exact semigroup gives

$$ a\le r_m(U,V):=k_m(U,RV)/k_m(U,V)\le a^{-1}. $$

The bound is independent of $m$; it is not a product of per-step costs. For the reference row $Q_U(dV)=k_m(U,V)\pi(dV)$, center invariance and normalization give $\mathbb E_{Q_U}r_m=1$. For any $q\ge0$, $\mathbb E r_m^{-q}\le a^{-q}$. At $q=1$ the scalar chord bound $1/r\le a+a^{-1}-r$ on $[a,a^{-1}]$ improves this to

$$ \mathbb E_{Q_U} r_m^{-1}-1\le \frac{\epsilon^2}{1-\epsilon}. $$

This last implication is standard convexity on a bounded likelihood interval, not a separate physics novelty. The R2 companion proves the counting, cut and semigroup steps in detail.

## Joint scales and limitations

On cubes, $N=L^d$, a fixed range $\beta<-(1/2)\log(1-1/(2d-1))$ gives screening as $L\to\infty$ uniformly in arbitrary spatial endpoints and time blocks. For any sequence with $L e^{-2\beta A}\to\infty$, the cut bound tends to zero via $(1-u)^L\le e^{-Lu}$. For instance fixed $A$ and $\beta=(\log L)/(4A)$ gives a bound $e^{-\sqrt{L}}$ on the bad probability. This is a genuine joint increasing-coupling limit **for a thin torus**, not a cubic continuum limit. When $A\asymp L^2$ and $\beta$ increases, the independent-edge bounds become ineffective. They neither prove nor disprove the wanted physical W6-D1 weak-coupling cutoff-uniform estimate. The true bond law may be much sparser topologically than its crude domination. Also, a row marginal endpoint bound does not control the entire prescribed fine-history conditional likelihood, or the variance of the unprojected score.

Next: characterize the probability of odd winding under the actual spin-bond law at physical cubic scaling, perhaps using better estimates on compatible paths and gauge-invariant correlations; study whether analogues for the fine temporal residual reveal preserve the common good mass. The independent weak-coupling lower free-energy estimate remains open. No identified exact registered official target; no external submission or DOI declared.

## Verification and reproduction

Run `python3 experiments/check.py` from this packet. Discrete Q8 spin enumerations use exact integers, and finite graph/gauge checks are exhaustively tested on small graphs. Q8 is not SU(2) Haar: these are regression analogues, not empirical Wilson data or a substitute for the analytical proof. The exact scoped Lean source WindingBudget.lean was accepted for the common-good-mass scalar implication and inverse-likelihood chord by the public standard-runner [audit job](https://github.com/ilakkmanoharan/YangMillsResearch/actions/runs/52681769819/job/163037311919), with Lean 4.19.0, the pinned Mathlib revision and only propext, Classical.choice, Quot.sound. This is not a formalization of the spin-bond representation; see the verification matrix for scope. Independent scientific review and human manuscript approval are not recorded.

## References

[1] K. G. Wilson, Confinement of quarks, Phys. Rev. D 10 (1974), 2445-2459. [DOI](https://doi.org/10.1103/PhysRevD.10.2445).

[2] I. Manoharan, finite stationary Wilson transfer lift and relocatable center twists, [H13T #92](https://github.com/ilakkmanoharan/YangMillsResearch/pull/92), owner research in review.

[3] I. Manoharan, finite temporal-block likelihoods, [H13T-A #95](https://github.com/ilakkmanoharan/YangMillsResearch/pull/95) and [H13T-B #98](https://github.com/ilakkmanoharan/YangMillsResearch/pull/98), owner research in review.

[4] I. Manoharan, central-endpoint twist energy and finite Wilson row oscillation, [H13T-C #101](https://github.com/ilakkmanoharan/YangMillsResearch/pull/101), exact predecessor 23bd11d3273d3aa164cc2d58efa62e78361142b2. References [2]-[4] are dependencies, not independent confirmations.

[5] R. G. Edwards and A. D. Sokal, Generalization of the Fortuin-Kasteleyn-Swendsen-Wang representation and Monte Carlo algorithm, Phys. Rev. D 38 (1988), 2009-2012. [DOI](https://doi.org/10.1103/PhysRevD.38.2009).

[6] J. van den Berg and C. Maes, Disagreement percolation in the study of Markov fields, Ann. Probab. 22 (1994), 749-763. [DOI](https://doi.org/10.1214/aop/1176988728).

CC BY 4.0 manuscript; substantial AI assistance disclosed.
