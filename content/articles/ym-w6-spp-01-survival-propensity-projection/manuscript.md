---
title: "Survival-propensity projection for the Wilson neutral-anchor defect"
author: "Ilakkuvaselvi Manoharan — Independent Researcher, Naperville, Illinois, USA"
date: "1 January 2027 | v0.2 | conditional technical note"
geometry: margin=0.85in
fontsize: 11pt
---

**ID**: W6-D1.R3.H13T-I-NEUTRAL-ANCHOR.R01.H01.SPP-01 (manual continuation). **Status:** owner-authorized AI-assisted preprint; ORCID 0009-0008-8073-5416. Conditional probability reduction; physical hypotheses open. One finite integer certificate has passed the Lean kernel. Neither this note nor the attached proof establishes the continuum mass gap. Independent scientific and manuscript-specific human review have not been recorded. License: CC BY 4.0.

# Abstract

The neutral-anchor reduction in YangMillsResearch PR 152 requires a cutoff-uniform defect moment under a surviving two-history law. A direct conditioning bound loses the reciprocal survival probability. We project survival propensity onto the local scaled defect and derive a variance-controlled transfer inequality and a one-sided domination alternative. The projected propensity can remain well controlled even when survival is arbitrarily rare. A sharp two-atom obstruction shows that bounded unconditional second moments alone cannot give the required conditional estimate. This separates the genuinely Wilson-specific estimate from generic probability algebra.

# 1. Context and questions

The Wilson action on a finite periodic lattice assigns SU(2) link variables and plaquette interactions [1]. SU(2) heat-bath updating is described in [2]. We use the exact neutral-anchor geometry of the existing parent [3], not new pointwise staple identities. For the oriented link, let $m=2(d-1)$, $b=\beta m$, and $D_j=m^{-1}\sum_i\|S_{ji}P_j^{-1}-1\|^2$ for history $j=1,2$. The parent requires common gauge-compatible anchor transport and, given a coarse history and survival, $E[D_1+D_2]\le C/b$. We write

$$X=b(D_1+D_2)\ge 0.$$

At finite cutoff $X\le 8b$. This upper bound grows with $b$ and is not a uniform moment estimate. We take the two-history reference law before selection at a fixed update, conditioned on a coarse history, and require a positive conditional survival probability. The actual reference law and joint coupling must be specified by the Wilson transfer construction; we do not identify it with independent Gibbs marginals.

Research questions:

1. Which survival statistic is sufficient to transfer a reference defect moment without requiring survival bounded away from zero?
2. Can it be localized to the defect alone, rather than the entire surviving history?
3. Which additional physical estimates remain necessary for the cap-overlap criterion?

# 2. R01: projected survival-density reduction

Work on a probability space with a coarse sigma-field $\mathcal G$, survival event $S$, and square-integrable nonnegative $X$. Set $p=E[1_S\mid\mathcal G]$, and on $\{p>0\}$ set

$$q=E[1_S\mid\mathcal G\vee\sigma(X)],\quad
\mu=E[X\mid\mathcal G],\quad
v=E[(X-\mu)^2\mid\mathcal G].$$

**R01.H01 (proved analytically, conditional identity and bound).** With $w=E[(q-p)^2\mid\mathcal G]$,

$$E[X\mid\mathcal G,S]=\mu+
\frac{E[(X-\mu)(q-p)\mid\mathcal G]}{p},$$

$$\left|E[X\mid\mathcal G,S]-\mu\right|^2
\le \frac{vw}{p^2}.\tag{1}$$

Proof: the tower property gives $E[X1_S\mid\mathcal G]=E[Xq\mid\mathcal G]$ and $E[q\mid\mathcal G]=p$. Expanding the covariance yields the displayed identity after division by $p$. Conditional Cauchy-Schwarz yields (1). All conditional quantities are understood almost surely on positive-probability survival fibers; the formula does not assign a conditional law on zero-mass fibers.

**R01.H02 (proved analytically, projected variance dominance).** For any sigma-field $\mathcal H\supseteq\mathcal G\vee\sigma(X)$, write $Q=E[1_S\mid\mathcal H]$. Then $q=E[Q\mid\mathcal G\vee\sigma(X)]$. Conditional Jensen gives

$$E[(q-p)^2\mid\mathcal G]\le E[(Q-p)^2\mid\mathcal G].\tag{2}$$

In particular $w\le p(1-p)$ via $Q=1_S$. Crucially, the normalized projected variance (w/p^2) need not blow up as $p\to 0$. It is zero if survival propensity conditional on $X,\mathcal G$ is independent of the defect. This is weaker than requiring survival independent of the entire history.

**R01.H03 (proved conditional implication; Wilson premises open).** If uniformly in the physical scaling window,

$$\mu\le C_0,\qquad v\le C_1^2,\qquad w\le K^2p^2,$$

where $C_0,C_1,K\ge0$, then (1) implies

$$E[D_1+D_2\mid\mathcal G,S]\le(C_0+C_1K)/b.\tag{3}$$

Thus it suffices to bound the reference variance of the *scaled* defect and the relative variance of the *projected* survival propensity. No uniform lower bound on $p$ is imposed. These are genuinely additional physical obligations, not consequences of the Wilson action or of a marginal Gibbs estimate.

# 3. R02: one-sided alternative and sharp obstruction

**R02.H01 (proved analytically).** If $q\le Lp$ a.s. for $L\ge1$, then nonnegativity yields $E[Xq\mid\mathcal G]\le Lp\mu$, hence

$$E[X\mid\mathcal G,S]\le L\mu.\tag{4}$$

Also $q^2\le Lpq$, so $w=E[q^2\mid\mathcal G]-p^2\le (L-1)p^2$. A useful finite certificate of (4): on atoms with nonnegative integer defect $x_i$, reference count $u_i$, and surviving count $s_i\le u_i$, if $P s_i\le Q u_i$ for all $i$, then

$$P\sum_i s_ix_i\le Q\sum_i u_ix_i.$$

With total counts $U=\sum_i u_i>0$, $V=\sum_i s_i>0$, threshold $P=U$, $Q=LV$ (or after multiplying to clear denominators), this is exactly (4). Multiply each pointwise inequality by $x_i\ge0$ and sum. The attached standalone Lean theorem expresses the integer finite certificate, not the full conditional sigma-field theorem. Its exact source passed Lean 4.19.0 with the axiom report `propext`.

**R02.H02 (sharp counterexample, proved analytically).** For integer $n\ge2$, two atoms have probabilities (1-1/n^2) and (1/n^2). Let $X=0,n$ respectively and let $S$ be the high-defect atom. Then $p=1/n^2$, $q=1_S$, $\mu=1/n$, $E[X^2]=1$, $v=1-1/n^2$, $w=p(1-p)$. Yet $E[X\mid S]=n$. Equality holds in (1), since $X=nq$. Thus even bounded unconditional second moments cannot establish the surviving mean; some additional selection control is necessary for a general transfer statement under these premises; a uniform relative-variance bound is sufficient, not a necessary condition for each individual law. This is an abstract selection counterexample, not a demonstration that the actual Wilson coupling has these atom probabilities. For arbitrarily small survival with *benign* selection, take independent $S$ and $X$; then $q=p$ and (1) has zero loss.

# 4. Consequence for the neutral-anchor criterion

If the Wilson-specific premises of R01.H03 hold and common measurable gauge-compatible transport is established as in [3], set $C=C_0+C_1K$. For (A>C) and $b\ge\max(1,A)$, conditional Markov gives

$$\Pr(X\le A\mid\mathcal G,S)\ge 1-C/A.$$

On this event the existing radius/axis estimate and common-cap lower bound of [3,4] give conditional overlap at least the parent constant (c_A>0). Consequently the expected local overlap is at least ((1-C/A)c_A) **provided** that the cap coupling is compatible with the actual surviving transfer histories. We do not infer block coalescence, Gram contraction or a gap from an isolated local bound. A distinct accumulation and quotient/innovation-space argument is still required.

# 5. Verification scope and experiments

The accompanying Python program uses exact rational arithmetic to test (1), (2), (4), the sharp family, and rare independent selection. It includes a generated finite joint law with intermediate histories so that the projected propensity is computed by aggregation, not supplied as a tautology. These are synthetic regression checks, not Wilson field measurements. Their actual output is in `evidence/regression.json`.

The standalone Lean source formalizes R02.H01's integer finite certificate, not the general measure-theoretic inequality. Exact public Actions run 53088767084, job 164395185383, checked commit `5b54e0d3aecfbee94e32313fbbc4f5f66aa04082` with Lean 4.19.0 (compiler commit `6caaee842e94`). `NeutralAnchorSPP.finite_propensity_domination` depends on axioms `[propext]`; no admitted proof was detected by the audit. The unchanged Lean source SHA-256 is `fd70c8e0df24510bd90d55702e79763d6948df5e287e82dae57ee0b108443d63`. The same run replayed 31,990 synthetic exact rational cases, with no physical Wilson samples. [Kernel job](https://github.com/ilakkmanoharan/YangMillsResearch/actions/runs/53088767084/job/164395185383); [exact receipt](https://github.com/ilakkmanoharan/YangMillsResearch/blob/6a9543fd3c68ad7017d83be68082518bc88b57a4/registers/verification-receipts/2026-12-31-SPP-01.json). This editorial version records existing evidence; it is not a new Lean run. The v0.1 manuscript and original PDF remain preserved at their historical commit. R01.H01–H03, R02.H02 and the general probability scope of R02.H01 are analytic only. R03.H01–H04 remain open.

# 6. Next decisive mathematical objectives

* **R03.H01 (OPEN):** construct the actual joint reference measure, survival filtration, and measurable common anchor transport for the interacting four-dimensional Wilson transfer in the physical scaling window.
* **R03.H02 (OPEN):** prove $\sup\mu<\infty$ and $\sup v<\infty$ for $X=b(D_1+D_2)$, including conditioning on the coarse history; make dependence on spacing, volume and coupling explicit.
* **R03.H03 (OPEN, decisive):** prove $w\le K^2p^2$, or the one-sided $q\le Lp$, under that actual law. This needs defect-local survival control; a bound on unconditional Gibbs means is insufficient. If false, identify a genuine Wilson survival counterexample, not the abstract example here.
* **R03.H04 (OPEN):** convert compatible local cap overlaps to an accumulated neutral block coalescence and a uniform weighted Gram/Schur margin. Continuum reconstruction remains separate.

# References

[1] K. G. Wilson, "Confinement of quarks," Phys. Rev. D 10 (1974), 2445-2459. doi:10.1103/PhysRevD.10.2445.

[2] A. D. Kennedy and B. J. Pendleton, "Improved heatbath method for Monte Carlo calculations in lattice gauge theories," Physics Letters B 156 (1985), 393-399. doi:10.1016/0370-2693(85)91632-6.

[3] Existing neutral-anchor parent, YangMillsResearch PR 152, v0.2 at dbf735d4df12fa30ccf2dc542fb3fd67d1c3c931. <https://github.com/ilakkmanoharan/YangMillsResearch/pull/152>

[4] Existing neutral-cap parent, YangMillsResearch PR 149. <https://github.com/ilakkmanoharan/YangMillsResearch/pull/149>

[5] Earlier local occupation parent, YangMillsResearch PR 146. <https://github.com/ilakkmanoharan/YangMillsResearch/pull/146>

[6] Subsequent RLB-01 companion (distinct controlled-refresh likelihood criterion), YangMillsResearch PR 159. <https://github.com/ilakkmanoharan/YangMillsResearch/pull/159>. This note isolates the earlier general selection-transfer reduction; the companion develops additional SU(2) shell calculations and does not prove the original physical obligations.

The general conditional probability arguments use standard tower, Jensen, and Cauchy-Schwarz inequalities. No priority or novelty claim about these general inequalities is made. The research contribution is their precise defect-local application and explicit gate for the existing neutral-anchor program.
