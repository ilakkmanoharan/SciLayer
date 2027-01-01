**SciLayer preprint notice — not peer reviewed.** Owner-authorized AI-assisted research by Ilakkuvaselvi Manoharan (Independent Researcher, Naperville, Illinois, USA; ORCID [0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416)). Original manuscript and PDF are preserved in the canonical source; SciLayer PDF adds the complete author identity. The [exact successful scalar Lean audit](https://github.com/ilakkmanoharan/YangMillsResearch/actions/runs/53090350629/job/164400206808) supersedes the historical candidate status of three scalar declarations only; [verification receipt](https://github.com/ilakkmanoharan/YangMillsResearch/blob/54653f4c72801f055484e4af46363e4e76abffec/theory/YM-THEORY-01/research-areas/02-charged-sector/lemmas/W6-D1/extension-R3-H13T-I-NEUTRAL-ANCHOR-SPP-01-R03-H03-RLB-01/evidence/LEAN_VERIFICATION_RECEIPT.json). No unrestricted physical R03.H03 proof, continuum mass gap, independent human review, or external acceptance asserted.

---
title: "A Wilson heat-bath likelihood budget for projected survival propensity"
author: "Ilakkuvaselvi Manoharan (research owner); AI-assisted mathematical draft"
date: "31 December 2026 | v0.1 | conditional research"
geometry: margin=0.85in
fontsize: 11pt
---

**ID:** W6-D1.R3.H13T-I-NEUTRAL-ANCHOR.R01.H01.SPP-01.R03.H03.RLB-01. **Scope:** analytic uniform likelihood bound for a controlled SU(2) refresh, and a conditional transfer to arbitrary survival-selected mixtures. The actual Wilson-history defect R03.H03 remains OPEN. No continuum mass-gap claim, independent scientific or author review.

# Abstract

The preceding survival-propensity projection (SPP-01, YangMillsResearch PR 154) reduces the neutral-anchor defect estimate to relative variance of the propensity projected onto the scaled defect. We obtain a new sufficient route through pairwise quadratic likelihood control of refreshed data. The exact SU(2) Wilson one-link heat-bath density gives a partition-function identity; in a high-field common angular shell the resulting likelihood second moment is uniformly bounded in the cutoff. Convexity extends this estimate to arbitrary mixtures, and conditional path likelihood multiplication plus data processing extends it to a finite controlled refresh block. This does not control defects frozen before the refresh or surviving histories outside the shell. We exhibit the opposed-field obstruction and state the missing physical hypotheses exactly.

# 1. Target and research questions

Given coarse history $G$, survival event $S$ with $p=\Pr(S\mid G)>0$, and scaled pre-update anchor defect $X=b(D_1+D_2)$ with $b=\beta m$, $m=2(d-1)$, define $q_X=E[1_S\mid G,X]$. SPP-01 requires

$$E[(q_X-p)^2\mid G]/p^2\le K^2.$$

For fixed positive-probability coarse fibers, if $\mu$ is the reference law of $X$ and $\mu_S$ its surviving law, then $d\mu_S/d\mu=q_X/p$. Thus the target is exactly $\chi^2(\mu_S\|\mu)\le K^2$, where $1+\chi^2(P\|Q)=\int (dP/dQ)^2\,dQ$. This is a direct conditional measure identity, not a Wilson estimate.

RQ1: Can the selection law be arbitrary and survival arbitrarily rare, provided a suitable observation kernel is refreshed after survival is determined?

RQ2: In actual Wilson heat-bath geometry, on what explicit field shell is a two-boundary quadratic likelihood budget uniform?

RQ3: What additional coupling/refresh and exceptional-history estimates are required for the actual neutral-anchor defect?

# 2. R01: mixture and projection bridge

**R01.H01 (analytic proof).** Let $K_z$ be probability kernels on a common observation space with positive densities $k_z$ with respect to a reference measure. Assume $\int k_z^2/k_w\le M$ for every pair of admissible latent states $z,w$, with $M\ge1$. For arbitrary mixing probability measures $\alpha,\gamma$ supported there, let $P=\int K_z\,d\alpha(z)$, $Q=\int K_w\,d\gamma(w)$. Then

$$1+\chi^2(P\|Q)\le M. \tag{1}$$

Proof: pointwise Jensen of $(a,b)\mapsto a^2/b$ for positive $b$, or separately Jensen on the square and on the reciprocal, gives $(\int k_z\,d\alpha)^2/(\int k_w\,d\gamma)\le\iint k_z^2/k_w\,d\alpha\,d\gamma$. Tonelli integrates this to (1). For two weights the exact perspective gap identity is

$$\left(\left[t a^2/c+(1-t)d^{-1}b^2\right][tc+(1-t)d]-(ta+(1-t)b)^2\right)cd=t(1-t)(ad-bc)^2.$$

For $c,d>0$, $0\le t\le1$, the right hand side is nonnegative. This proves the finite two-point convexity used here; the candidate Lean declarations target that real scalar statement, not the integral theorem.

**R01.H02 (analytic proof).** Suppose the latent state includes the history determining $S$, and a common observation kernel is run *after* survival selection. In each coarse fiber, $\alpha$ can be its selected prior law and $\gamma$ its unconditional reference prior. If both support the same admissible shell, (1) holds regardless of $p>0$. For an observation $X'=F(Y)$ given fixed coarse history, conditional expectation of $dP/dQ$ given $X'$ is the projected density. Jensen gives $\chi^2(P_{X'}\|Q_{X'})\le\chi^2(P\|Q)$. Consequently $E[(q_{X'}-p)^2\mid G]/p^2\le M-1$. This applies to a refreshed statistic, not to an arbitrary statistic of the previous latent state. If only the reference prior has shell mass $\eta>0$ and all selected states are in shell, then $Q\ge\eta Q_{\rm shell}$, so the bound becomes $M/\eta-1$; selected out-of-shell mass is not covered.

# 3. R02: exact Wilson heat-bath comparison

Fix an oriented link with quaternion conditional field $h=\beta\sum_{i=1}^m S_i$. On normalized Haar measure $\nu$ on $S^3\simeq SU(2)$ the conditional density is

$$f_h(u)=e^{h\cdot u}/Z(r),\qquad r=\|h\|,\quad Z(r)=\int e^{h\cdot u}\,d\nu(u).$$

This is the actual finite Wilson one-link conditional density for frozen other links. It is not a claim about the joint prior distribution of two surviving histories.

**R02.H01 (analytic proof).** For $k$ with $s=\|k\|$ and $w=\|2h-k\|$, positivity gives the exact identity

$$\int f_h^2/f_k\,d\nu=Z(w)Z(s)/Z(r)^2. \tag{2}$$

For $r\ge1$, Haar projection onto the field axis has density $(2/\pi)\sqrt{1-t^2}$ for $-1\le t\le1$ (uniform direction in four real dimensions). Substituting $x=1-t$ gives

$$Z(r)=e^r(2/\pi)\int_0^2 e^{-rx}\sqrt{x(2-x)}\,dx.$$

On $0\le x\le 1/r$, $\sqrt{x(2-x)}\ge\sqrt{x}$ and $e^{-rx}\ge e^{-1}$. For the upper bound use $\sqrt{x(2-x)}\le\sqrt{2x}$ and integrate to infinity. Therefore

$$C_-e^r r^{-3/2}\le Z(r)\le C_+e^r r^{-3/2},\quad C_-=\frac{4}{3\pi e},\quad C_+=\sqrt{2/\pi}.$$

**R02.H02 (analytic proof, actual local conditional shell).** Assume $b\ge2$, $3b/4\le r,s\le b$, and the axes $a=h/r$, $c=k/s$ in the *same frame* have squared chord $\delta=\|a-c\|^2\le T/b$. Then $w\ge2r-s\ge b/2$, and

$$w^2=(2r-s)^2+2rs\delta.$$

Since $w+2r-s\ge b$, the identity implies

$$w+s-2r = \frac{2rs\delta}{w+2r-s}\le 2b\delta\le2T. \tag{3}$$

Using (2) and the radial bounds, $w,s,r\ge1$ and $ws\ge3b^2/8$, hence

$$\int f_h^2/f_k\,d\nu\le M_T:= (C_+/C_-)^2(8/3)^{3/2}e^{2T}. \tag{4}$$

This is independent of $\beta$ and lattice spacing. If each axis is within $2\sqrt{A/b}$ of a common anchor (as in the existing #152 geometry), their mutual chord is at most $4\sqrt{A/b}$, so $T=16A$ suffices; the radius lower bound follows from defect $\le A/b$ when $b\ge2A$. Thus real finite Wilson link conditionals satisfy a quantitative uniform quadratic likelihood budget **on this shell**. It is not established that reference/survivor conditional fields in the actual history law stay in the shell.

# 4. R03: sequential refresh and decisive gap

**R03.H01 (analytic proof, conditional path bridge).** Suppose for two admissible initial histories every sequential refresh kernel has positive common-prefix densities $f_j(\cdot\mid y_{<j}),g_j(\cdot\mid y_{<j})$ and each integration $\int f_j^2/g_j\le M_j$ uniformly over prefixes. The product density ratio on the refreshed path has second moment at most $\prod_j M_j$: integrate the last conditional density ratio first, bound by $M_j$, and iterate backward. Consequently the arbitrary-mixture and projection argument applies with $M=\prod_j M_j$. This requires a common admissible prefix support and a finite or summably bounded log-likelihood budget. For a fixed finite local block with uniform field shell and fixed $T_j$, the product is cutoff uniform. A growing block with constant $M_j>1$ is not sufficient.

**R03.H02 (analytic obstruction).** If $k=-h$, $s=r$, $w=3r$, (2) equals $Z(3r)/Z(r)\ge(C_-/C_+)3^{-3/2}e^{2r}$ for $r\ge1$. Thus an unrestricted all-boundary quadratic likelihood bound fails exponentially. PR 152 supplies finite Wilson opposed-staple configurations; this calculation yields a sharper quantitative failure of unrestricted likelihood control. It does not establish that the physical survival-selection law chooses those histories.

A separate obstruction is frozen latent data. Even identical refresh kernels cannot control propensity projected onto a latent defect not measurable in the refreshed data: take a rare set $A$ of latent states with probability $p$, $S=A$, $X=1_A$, and refresh independent of the latent state. Every refreshed likelihood ratio is 1, but $\chi^2(\mu_{X|S}\|\mu_X)=p^{-1}-1$. Therefore a heat-bath comparison on the central link alone cannot discharge the original target. In PR 152 the staple and anchor defect is determined by *other* links; refreshing only the central link leaves that defect frozen.

**R03.H03 (OPEN physical realization).** Identify an actual survival-adapted refresh of the staple/anchor neighborhoods which determines the intended defect in a common frame, with the reference and surviving laws obtained as mixtures of those same kernels. Prove the high-field angular shell along the relevant common prefixes, or replace the uniform shell with an integrable quadratic-likelihood budget controlling out-of-shell histories, including rare selection. Prove that the observation at that refresh coincides with, or controls, the exact pre-update defect required in SPP-01. Until this is shown, the uniform projected propensity bound of the original R03.H03 is not proved. It is improper to assume shell membership from unconditional concentration or to identify an independent refresh statistic with an earlier frozen defect.

# 5. Verification and next objectives

The attached Lean source targets three precisely scoped real scalar declarations: the perspective gap identity, two-point convexity, and the shell exponent drift. Lean/Mathlib kernel audit is pending at drafting time; the separate exact receipt must record any actual successful output. Mathematical integral, mixture, path and Wilson statements are proved analytically in the text under their specified assumptions, not formalized as measure-theoretic Lean theorems.

The Python exact rational suite checks the perspective identity, mixture and projection bounds, path budget, squared shell drift and rare-selection obstruction for synthetic finite distributions. It is not physical SU(2) sampling. The actual tool output is in evidence/regression.json.

Next decisive objectives:

* **R04.H01 (OPEN):** construct the actual survival-adapted shared staple refresh and semantically match its output to the SPP-01 defect. Specify a coarse history and jointly measurable gauge transport.
* **R04.H02 (OPEN):** establish a uniform quadratic likelihood budget for all relevant refreshed prefixes (or a weighted exceptional-history alternative). Quantify why selection of opposed-staple configurations does not destroy the budget.
* **R04.H03 (OPEN):** discharge the reference scaled-defect moment and common-transport obligations of SPP-01 and accumulate actual neutral block coalescence/Gram contraction. The mass gap and continuum reconstruction remain separate.

# References

[1] K. G. Wilson, Confinement of quarks, Phys. Rev. D 10 (1974), 2445-2459. doi:10.1103/PhysRevD.10.2445.

[2] A. D. Kennedy and B. J. Pendleton, Improved heatbath method for Monte Carlo calculations in lattice gauge theories, Physics Letters B 156 (1985), 393-399. doi:10.1016/0370-2693(85)91632-6.

[3] SPP-01, YangMillsResearch PR 154, current head 6a9543fd3c68ad7017d83be68082518bc88b57a4. https://github.com/ilakkmanoharan/YangMillsResearch/pull/154

[4] Neutral-anchor parent, YangMillsResearch PR 152. https://github.com/ilakkmanoharan/YangMillsResearch/pull/152

[5] Neutral-cap and local-occupation parents, YangMillsResearch PRs 149 and 146. https://github.com/ilakkmanoharan/YangMillsResearch/pull/149 ; https://github.com/ilakkmanoharan/YangMillsResearch/pull/146

Quadratic perspective convexity, data processing and likelihood identities are standard probability/algebra. No novelty claim about those general facts is made; the contribution is the explicit quantitative shell criterion and uniform selected-mixture bridge in the existing research program.
