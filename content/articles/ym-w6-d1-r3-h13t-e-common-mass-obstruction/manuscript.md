**SciLayer preprint notice.** This paper is published as author-authorized AI-assisted finite analytic research, with independently unreviewed mathematical claims and exact scoped Lean evidence only. See [owner batch #108](https://github.com/ilakkmanoharan/YangMillsResearch/pull/108), [kernel audit](https://github.com/ilakkmanoharan/YangMillsResearch/actions/runs/52685819640/job/163050555279) and [original PDF](https://sci-layer.vercel.app/papers/ym-w6-d1-r3-h13t-e-common-mass-obstruction/Research_Paper.pdf). No full physical Yang–Mills mass-gap proof or upstream acceptance is asserted.


**Research ID:** W6-D1.R3.H13T-E. **Focal objective:** task1.1.1.1. Finite analytic obstruction and exact alternative representation; not a continuum theorem. Independent scientific review and manuscript-specific human approval are not recorded.

**Review PR:** [#108](https://github.com/ilakkmanoharan/YangMillsResearch/pull/108); [parent integration #108](https://github.com/ilakkmanoharan/YangMillsResearch/pull/108), [R1 #106](https://github.com/ilakkmanoharan/YangMillsResearch/pull/106), [R2 #107](https://github.com/ilakkmanoharan/YangMillsResearch/pull/107).

## Abstract

For the actual positive temporal spin-bond law of H13T-D, at central flat untwisted spatial endpoints, the SU(2) temporal integral is the ferromagnetic O(4) sphere model. A closed prescribed edge set has probability at most $e^{-\beta |F|}$, derived exactly by deleting its interactions and using coefficientwise nonnegative partition functions. If active bonds admit the longitudinal center seam as a coboundary, closed bonds contain a connected dual surface of at least $L^2$ plaquettes on the three-dimensional periodic cube. A deterministic connected-set count gives $\Pr_1(\mathrm{good})\le 3L^3 12^{2(L^2-1)}e^{-\beta L^2}$. Thus common-good-mass screening fails at these endpoints along every growing cubic sequence with $\beta\to\infty$. This is the actual correlated bond law, not a product approximation. It does not decide the ratio of twisted and untwisted partition functions. A separate nonnegative power-series representation gives the exact signed parity formula $Z_s/Z_1=1-2\Pr(\mathrm{odd})$, identifying the discrepancy that needs control.

## 1. Model and provenance

On the three-dimensional periodic cubic spatial lattice $V=(\mathbb Z/L\mathbb Z)^3$, $L\ge3$, let $E$ contain the $3L^3$ positively oriented nearest-neighbor edges (each uniquely represents an undirected edge). The longitudinal direction is coordinate one; the sign $s_e$ equals $-1$ only for an edge wrapping that coordinate from $L-1$ to 0. Its product around each elementary plaquette is $+1$, and along each longitudinal circle is $-1$.

At flat endpoints $U_e=V_e=I$, the SU(2) temporal spin is a unit quaternion $g_x$, uniformly Haar distributed on $S^3$. Its edge interaction is $f_e(g)=\frac{1}{2}\mathrm{ReTr}(g_y g_x^{-1})=g_x\cdot g_y$. For $t=1,s$, put $Z_t=\int\prod_e e^{\beta t_e g_x\cdot g_y}\,d\mu$ with product normalized sphere measure. The prior H13T-D batch [1] defines active bonds $B$ by the positive factors $e^{\beta(1+t_e f_e)}-1$. The good event is that $s$ becomes a vertex coboundary on $B$: $s_{xy}=\eta_x\eta_y$ on $B$ for some vertex signs $\eta_x\in\{\pm1\}$. This is equivalent to absence of an odd seam cycle by spanning tree propagation [1]. We investigate the untwisted joint law $\Pr_1$. Generalized spin-bond representations, nonnegative expansion of sphere spins, and Peierls contour methods are established tools [2--4]; this note isolates their consequence for the specific H13T-D good-mass strategy, not a general novelty claim.

## 2. R1: Closed-edge deletion and topological witness

**H1 (deletion identity and monotonicity).** Let $F\subseteq E$ and $Z_{E\setminus F}$ denote the untwisted partition sum with the interactions on $F$ deleted. Under the actual joint law, given spins the absence probabilities are $e^{-\beta(1+f_e)}$, independently across edges. Integrating after cancellation with the Gibbs density gives the exact identity

$$\Pr_1(F\cap B=\varnothing)=e^{-\beta |F|}\frac{Z_{E\setminus F}}{Z_1}\le e^{-\beta |F|}. $$

To justify monotonicity, expand each exponential for the untwisted model in multidegrees and each dot-product power into coordinate monomials. The series can be integrated termwise, since the absolute series of coordinate monomials is bounded by $\prod_e\exp(\beta\sum_{j=1}^4|g_{x,j}g_{y,j}|)\le e^{\beta|E|}$ by Cauchy--Schwarz and the unit norm. Coefficients are nonnegative. A product sphere moment is zero if any coordinate at a vertex has odd exponent, by reflection symmetry, and nonnegative otherwise. Thus every integrated coefficient is nonnegative. Deleting edges sets their degrees to zero and removes only nonnegative terms, giving $Z_{E\setminus F}\le Z_1$. This step needs flat ferromagnetic endpoints; arbitrary fixed Wilson endpoints can have signed coordinate coefficients.

**H2 (connected closed witness).** Suppose $B$ is good and choose signs $\eta$ as above. Let $F=\{e=(x,y):s_e\eta_x\eta_y=-1\}$, a subset of closed edges. Every elementary primal plaquette has an even number of edges of $F$: multiply its seam signs (product +1) and its vertex factors (each appears twice). Every longitudinal circle contains an odd number of edges of $F$: its seam product is -1 and vertex factors cancel.

Connect two distinct edges of $F$ if they belong to one elementary primal plaquette. These are dual plaquettes sharing a dual edge, but the proof needs no dual-complex formalism. Each component $C$ of this adjacency graph has even intersection with the four edges of each elementary primal plaquette: if a plaquette touches $F$, all its $F$ edges are in the same component. Every longitudinal circle at a fixed transverse coordinate is homologous modulo two to its neighbor: take the strip of $L$ elementary plaquettes between them. The boundaries of the strip cancel the transverse edges in pairs, leaving exactly the two circles. Even local intersection implies equal component intersection parity on neighboring circles, hence on all $L^2$ longitudinal circles. Since $F$ has odd intersection on each, at least one component $C$ has odd intersection on a chosen circle, and therefore on every circle. These circles have pairwise disjoint edges; hence $|C|\ge L^2$. The component consists entirely of closed edges.

## 3. R2: Weak-coupling obstruction and alternative parity target

**H1 (connected-set counting).** In the graph of all primal edges with adjacency given by sharing a plaquette, each edge lies in four plaquettes, each with three other edges. The degree is at most $D=12$. A connected set of $m\ge1$ vertices containing a fixed root admits a rooted spanning tree. Deterministically choose one tree and order its branches; a depth-first traversal is a walk of exactly $2(m-1)$ steps. Its visited set recovers the connected set. Thus at most $D^{2(m-1)}$ sets of size $m$ contain a specified root. Any connected set of size at least $m$ has a connected subset of exactly $m$ (take a rooted tree and remove leaves until the desired size).

Put $m=L^2$. The good event is covered by the existence of such a connected all-closed set of exactly $m$ edges. There are at most $3L^3 D^{2(m-1)}$ witness sets, counting each at least once by a root. The finite union bound with R1.H1 and R1.H2 yields

$$\boxed{\Pr_1(\mathrm{good})\le\min\{1,\ 3L^3\,12^{2(L^2-1)}e^{-\beta L^2}\}.}$$

For any $L\to\infty$ and $\beta(L)\to\infty$, the logarithm of the nontrivial bound is $\log(3L^3)-2\log12-(\beta-2\log12)L^2\to-\infty$. Therefore $\Pr_1(\mathrm{bad})\to1$ in the actual joint law. Even fixed $\beta>2\log12$ suffices. In the notation of H13T-D, $C/M_1=\Pr_1(\mathrm{good})\to0$; in particular, a uniform lower bound $a>0$ on both $C/M_t$ for all endpoint pairs and this scaling is impossible. The obstruction applies to that **specific common-good-mass approach**, not to the sought likelihood budget itself, nor to the mass gap. It provides neither a lower free-energy gap nor a positive measure of a neighborhood of flat endpoints uniform in cutoff. No estimate of $C/M_s$ follows here.

**H2 (signed parity representation).** Use instead the nonnegative integrated coordinate expansion of R1.H1, with nonnegative weights $a_\nu$ indexed by all edge-coordinate powers $\nu=(n_{e,j})$. Set $n_e=\sum_j n_{e,j}$. Their absolute sum is finite and $\sum_\nu a_\nu=Z_1>0$. In the twisted integral the same term acquires factor $\prod_e s_e^{n_e}$. With $P(\nu)=a_\nu/Z_1$, let $p_{\mathrm{odd}}=P(\sum_{e\text{ on seam}} n_e\equiv1\pmod 2)$. Exact cancellation gives

$$\frac{Z_s}{Z_1}=1-2p_{\mathrm{odd}}>0,\qquad 0\le p_{\mathrm{odd}}<\tfrac{1}{2}.$$

The positivity is from the original exponential integral, not a quantitative lower bound on parity imbalance. Each nonzero term has even incident multiplicity for each coordinate at every vertex, by reflection symmetry. The total mod-two current is consequently an even subgraph; its seam parity records winding. This is a distinct representation from the positive Bernoulli-like auxiliary bond law. The fact that almost all active bond graphs are bad cannot be substituted for $p_{\mathrm{odd}}$, and does not imply $Z_s/Z_1\to0$.

A precise follow-up is to bound the parity imbalance $1-2p_{\mathrm{odd}}$ along joint weak-coupling scaling without assuming the desired mass gap. Another is to bound actual row-weighted likelihood tails beyond the flat endpoints. The refined physical filtration and final gauge reveal remain separate obligations.

## 4. Reproducibility and verification scope

Run `python3 experiments/check.py`. It exercises all sign choices in a small two-dimensional periodic analogue, deterministic sampled signs and constructed good active graphs on three-dimensional cubes, and exact rational discrete Q8 subgroup deletion identities on small graphs. These are regression checks only, not samples from the SU(2) Haar Gibbs law. The analytic proof is in Sections 2--3.

The exact module `formal/ClosedSurface.lean` passed all three scoped declarations in [Lean audit job 163050555279](https://github.com/ilakkmanoharan/YangMillsResearch/actions/runs/52685819640/job/163050555279): the finite weighted witness union bound with explicit cover assumption, scalar partition deletion implication and scalar parity identity. The logged toolchain is Lean 4.19.0, Mathlib c44e0c8ee63ca166450922a373c7409c5d26b00b, with only propext, Classical.choice and Quot.sound. The geometric cover, sphere moment monotonicity, infinite series and physical statements are not formalized. The separately recorded checker receipt specifies the actual outcome; no full-physics kernel proof is asserted.

## References

[1] I. Manoharan, H13T-D, [W6-D1 batch PR #105](https://github.com/ilakkmanoharan/YangMillsResearch/pull/105), predecessor owner research in review, exact head 021c5e10edf4b7bf64bd1a6837d0387d6ea0c62b. See also [H13T-C #101](https://github.com/ilakkmanoharan/YangMillsResearch/pull/101). Neither is independent confirmation.

[2] R. G. Edwards and A. D. Sokal, Generalization of the Fortuin-Kasteleyn-Swendsen-Wang representation and Monte Carlo algorithm, Phys. Rev. D 38 (1988), 2009, [doi:10.1103/PhysRevD.38.2009](https://doi.org/10.1103/PhysRevD.38.2009).

[3] C. Benassi and D. Ueltschi, Loop Correlations in Random Wire Models, Commun. Math. Phys., [doi:10.1007/s00220-019-03474-9](https://doi.org/10.1007/s00220-019-03474-9), in particular Section 6 on classical O(N) models.

[4] K. G. Wilson, Confinement of quarks, Phys. Rev. D 10 (1974), 2445, [doi:10.1103/PhysRevD.10.2445](https://doi.org/10.1103/PhysRevD.10.2445).

CC BY 4.0; substantial AI assistance disclosed. No independent review, official upstream acceptance, DOI, or full mass-gap proof claimed.
