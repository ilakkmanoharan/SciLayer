**SciLayer preprint notice — scoped verification update v0.2.** The original paper is preserved and paired with the [verification addendum](https://sci-layer.vercel.app/papers/ym-w6-d1-r3-h13t-c-central-twist-oscillation/Verification_Addendum_v0.2.pdf). The [exact successful Lean audit](https://github.com/ilakkmanoharan/YangMillsResearch/actions/runs/52679620267/job/163030280526) supersedes only historical “not run” language for the one listed scalar identity. The full analytic/physical statements are not Lean-verified; no independent scientific review or manuscript-specific human review is represented. The owner has authorized publication of eligible preprints; substantial AI assistance is disclosed. No continuum Yang–Mills mass-gap proof or external upstream acceptance is asserted. [Complete verification receipt](https://github.com/ilakkmanoharan/YangMillsResearch/blob/5e13faa7f5dc774dae8497636ac689cc91f77cb6/registers/verification-receipts/2026-12-29-W6-H13T-A-C-kernel-audit.json).


**Research ID:** W6-D1.R3.H13T-C, v0.1 (research in review). Finite analytic result; no kernel certification of the main theorem.

## Abstract

For the actual temporally Haar-integrated SU(2) Wilson transfer row with identity spatial start and identity or center-twisted spatial endpoint, we identify an antiperiodic four-component spin partition function. On a periodic spatial torus with longitudinal size $L$ and cross-section $A$, the exact maximal action defect is $\Delta=AL(1-\cos(\pi/L))$. We give a nonasymptotic free-energy comparison $0\le \log(Z_+/Z_-)\le\beta\Delta$ and prove that its slope approaches $\Delta$ as the coupling $\beta$ tends to infinity at fixed volume. The corresponding integrated row log-likelihood has essential oscillation at least twice this defect in log partition functions. This rules out a bounded-in-coupling global row-range premise at fixed volume; it does not establish an obstruction along a simultaneous physical cutoff limit, or disprove the desired conditional-moment bound.

## Question, assumptions and related work

We study the one-step row of the finite stationary ground-state Wilson transfer construction of H13T [2], using its central-cocycle invariance. H13T-A [3] bounded integrated temporal-block likelihoods by the raw cut support and a global minorization; H13T-B [4] derived higher moments and a general tail obstruction. Here we examine the actual Haar integral at explicit physical endpoint configurations rather than the unintegrated score or an abstract kernel. Wilson [1] is the lattice setting. The identification of SU(2) with the unit 3-sphere and the use of periodic/antiperiodic spin energies are classical. No comprehensive independent novelty search or review has been completed.

Let the finite rectangular spatial torus have each side at least 3, longitudinal size $L$, $A$ longitudinal cycles, $N=AL$ vertices and $E$ oriented positive spatial edges (one per direction per vertex). Independent link variables are in SU(2). Let $R$ flip the center sign of precisely the longitudinal links crossing the periodic seam. The plaquette-sign product is one, so the spatial action is invariant. Consider spatial links all the identity, denoted $I$. In the temporal factor of the kernel from [2], set the spatial start to $I$ and the endpoint to either $I$ or $RI$. The temporal integrations then read

$$Z_\pm=\int \exp\left(\beta\sum_{e=(x,y)}s_e^\pm\,v_x\cdot v_y\right)\prod_x d\sigma(v_x),$$

where $v_x\in S^3$ is the temporal SU(2) variable written as a unit quaternion, $\sigma$ is Haar probability, and $s_e^+=1$ while $s_e^-=-1$ on the seam and $+1$ elsewhere. This is a spin model arising at *these boundary configurations*, not the full Wilson law.

## R1. Exact temporal action deficit

For each fixed transverse coordinate, the signed longitudinal shift on $L$ sites is the antiperiodic cyclic shift. Its eigenvalues over the complex numbers are $e^{i(2k+1)\pi/L}$; its real symmetric part has largest eigenvalue $\cos(\pi/L)$. Applying the quadratic form to each of the four real coordinate vectors gives a bound $L\cos(\pi/L)$ for each longitudinal cycle. The transverse edges each contribute at most one. The upper bound is attained by setting all transverse copies of the temporal variable at longitudinal coordinate $j$ equal to $q^j$, with $q=\cos(\pi/L)+\mathbf i\sin(\pi/L)$. At the seam the sign compensates $q^L=-1$. The periodic maximum is $E$; the antiperiodic maximum is $E-\Delta$, where

$$\Delta=AL(1-\cos(\pi/L)).$$

See the R1 companion for the complete finite-dimensional argument and exact equality case. In three spatial dimensions on a cube, $A=L^2$, so $\Delta\sim (\pi^2/2)L$ as $L\to\infty$.

## R2. Free-energy bracket and essential row oscillation

Write $D_\beta=\log(Z_+/Z_-)$. The termwise expansion of the spin dot-product exponential in real coordinates gives $Z_-\le Z_+$: nonzero Haar monomial integrals are nonnegative and the periodic coefficients are nonnegative, while the signed expansion differs only by signs. Absolute convergence follows by bounded finite-dimensional exponential expansions.

For the other direction, change variables by left multiplying each spin at coordinate $j$ by $q^j$ or $q^{-j}$. Both changes preserve product Haar. The signed longitudinal seam is spread into the uniform relative rotation $q$ or $q^{-1}$, transverse terms unchanged. The average of the two transformed longitudinal terms is $\cos(\pi/L)$ times the periodic term. Pointwise convexity of the exponential and $v_x\cdot v_y\le1$ give

$$Z_-\ge e^{-\beta\Delta}Z_+.$$

Thus $0\le D_\beta\le\beta\Delta$ at all $\beta\ge0$. A compact-space Laplace principle yields $D_\beta/\beta\to\Delta$ as $\beta\to\infty$ at this fixed torus; an explicit finite-coupling lower bound is given in the R2 companion.

Let the positive stationary transfer density relative to its ground-state law be $k_1$. The invariant ground-state weight and spatial action cancel in $r(y)=k_1(I,Ry)/k_1(I,y)$. At $y=I$ the ratio is $Z_-/Z_+$; at $y=RI$ it is its reciprocal. Continuity of the strictly positive quotient kernel and full support of the conditional row law imply

$$\mathrm{ess\,osc}_{y}\log r(y)\ge 2D_\beta.$$

The same inequality lower-bounds the supremum over starts, and even the joint essential range because both values persist in open neighborhoods of the identity start. Hence a uniform-in-$\beta$ absolute oscillation hypothesis for the actual single-step row at fixed spatial size is false. This is distinct from an exponential-moment bound, a typical-history/local-conditional bound, or a block row bound.

## Scope and next objectives

The result is for a single link-time strip, explicit flat central endpoints, and fixed finite spatial volume as $\beta$ increases. The upper bound at those endpoints is improved from a seam-area scale to $AL(1-\cos(\pi/L))$; it is NOT an upper bound on the oscillation of arbitrary rows. The lower bound is not uniform in a joint limit $L,\beta\to\infty$. The explicit entropy loss in R2 makes this limitation transparent. It does not show divergence of the coarse inverse moment in physical scaling: the neighborhoods can have very small actual row mass, and time-block averaging can change the ratio. The full fine common-history representation, uniform physical W6-D1 budget and Yang--Mills mass gap remain open.

The next decisive objectives are (i) a joint-volume free-energy lower bound or matching upper estimate beyond the fixed-volume Laplace argument, (ii) a physically weighted localized likelihood-tail estimate rather than a global essential range, and (iii) actual exact formalization/audit of the finite spin shift and Haar transformations.

## Evidence and reproduction

Run `python3 experiments/check.py` for deterministic numerical linear-algebra and unit-quaternion consistency tests. These are not Gibbs samples or an independent proof. The exact analytic proof is in the two companions. See `evidence/CHECKER_STATUS.md` and `VERIFICATION_MATRIX.md`; the exact scalar declaration WilsonEndpoint.reciprocal_log_gap passed the pinned Lean 4.19.0 audit with permitted axioms only; the main theorem remains unformalized, and no registered official target or external receipt is asserted. No claim of independently checked novelty, human review, or formal acceptance.

## References

[1] K. G. Wilson, Confinement of quarks, Phys. Rev. D 10 (1974), 2445--2459. [DOI](https://doi.org/10.1103/PhysRevD.10.2445).

[2] I. Manoharan, Relocatable center twists and exact cut-score decorrelation for the finite Wilson transfer law, [H13T #92](https://github.com/ilakkmanoharan/YangMillsResearch/pull/92), earlier owner research in review.

[3] I. Manoharan, Conditional temporal-block likelihood estimates for finite Wilson transfer chains, [H13T-A #95](https://github.com/ilakkmanoharan/YangMillsResearch/pull/95), earlier owner research in review.

[4] I. Manoharan, All-order coarse endpoint bounds and the tail barrier for finite Wilson transfer likelihoods, [H13T-B #98](https://github.com/ilakkmanoharan/YangMillsResearch/pull/98), predecessor in review at head 3bbb6ce9e54f13409fcaf221b4090fcdfe319d35. References [2--4] are dependencies, not independent corroboration.

CC BY 4.0 manuscript; substantive AI assistance disclosed. Independent scientific review and manuscript-specific human approval not recorded.
