---
title: "Continuous Spectral Certificates for Wilson Cutoff Limits"
subtitle: "YM-CSC-01 | Conditional research note | Version 0.1"
author: "Ilakkuvaselvi Manoharan (research direction)"
date: "31 December 2026"
geometry: margin=1in
fontsize: 11pt
---

**Status:** Analytic conditional reduction and exact-rational regression tests. No new Lean kernel receipt; no four-dimensional Yang-Mills existence or mass-gap proof. AI-assisted derivation and manuscript preparation; independent mathematical and author review pending.

## Abstract

We isolate one common cutoff-limit interface for the four registered Yang-Mills goals: orthogonal-sector half-contraction, one-field positive-energy decay, a nonzero positive-energy witness, and continuum hierarchy existence. Compactifying energy by $x=e^{-\tau E}$ makes the filtered moments $x^n(1-x)$ continuous even at the vacuum endpoint. A second filter $x(1-x)$ also vanishes at the infinite-energy endpoint and yields an explicit finite positive-energy-band witness. We prove the abstract measure implications, identify precisely what must be established for the actual Wilson theory, and give exact-rational failure examples for invalid endpoint and limit interchanges. These elementary certificates are not claimed novel as abstract measure theory.

## 1. Setting and exact targets

Write $E=|\operatorname{time}(p)|$ for the orthogonal-sector target, and $E=\operatorname{time}(p)\ge0$ for the one-field and witness applications; the latter nonnegative spectrum must be proved or supplied by the hierarchy. Fix a common physical time $\tau>0$, independent of the cutoff, vector and label. Push forward finite positive diagonal spectral measures under $x=\exp(-\tau E)$, viewed on the compact interval $[0,1]$. The point $x=1$ is zero energy, and $x=0$ is an infinite-energy compactification point, not a finite physical energy.

Let $\nu_{j,v}$ denote finite-cutoff measures and $\nu_v$ their proposed weak limits (convergence against all continuous functions on $[0,1]$). The measures must come from the same reconstructed physical hierarchy, not arbitrary independent choices.

The registered targets are:

- P100 (YM-33.H1): common $\tau>0$; all vacuum- and one-field-orthogonal $v$; all $n\ge0$; unfiltered moment half-contraction.
- P99 (YM-32.H1): common $a,\tau>0$ and $0\le q<e^{-\tau a}$; a label/smearing-dependent $A$; every positive-energy raw moment at most $Aq^n$.
- P98 (R3.H1): for every allowed simple gauge group, a regular Wilson family and physical hierarchy with a vector of nonzero positive-energy spectral measure.
- P97 (R1.H1): for every allowed gauge group, existence of that regular hierarchy including curvature content and translation stress tensor.

The first two statements descend from merged upstream reductions #336178 and #333550. The exact H1 of R3 is in the upstream reduction source [3]. The last two goals include genuine interacting continuum existence.

## 2. R01: orthogonal-sector moment stability

**Proposition 1 (conditional).** Suppose for every eligible continuum vector $v$ there is a sequence of cutoff measures $\nu_{j,v}\rightharpoonup\nu_v$. For every fixed $n\ge0$, eventually in $j$ assume
$$
\int x^{n+1}\,d\nu_{j,v}\le \tfrac12\int x^n\,d\nu_{j,v}+\epsilon_{j,v,n},
\qquad \epsilon_{j,v,n}\to0.
$$
Then $\int x^{n+1}d\nu_v\le\frac12\int x^n d\nu_v$ for every $n\ge0$. This is exactly the spectral integral form of P100, provided the limit measure is the pushed-forward diagonal measure of the eligible continuum vector.

**Proof.** Fix $v,n$. Both functions $x^n,x^{n+1}$ are continuous and bounded on the compact interval (define $x^0=1$ including at zero). Pass to the limit of the real inequality. Since $v,n$ were arbitrary and the same $\tau$ was used throughout, the conclusion has the required quantifier order. No uniformity of convergence in $n$ is necessary.

A sufficient finite-cutoff certificate for this inequality is support in $x\le 1/2$ up to leakage measured by
$$
L_{j,v}=\int (x-1/2)_+\,d\nu_{j,v}.
$$
Indeed $x^n(x-1/2)\le (x-1/2)_+$ for $x\in[0,1]$. Hence the additive defect is at most $L_{j,v}$, uniformly in $n$. The test function is continuous; the limiting leakage is zero if $L_{j,v}\to0$.

**Open R01.H01:** construct cutoff vectors whose actual Wilson spectral diagonal measures converge to those of every eligible continuum $v$, controlling the moving orthogonal subspaces. **Open R01.H02:** prove the uniform physical-time leakage bound $L_{j,v}\to0$ from actual Wilson transfer and W6-D1/E1 estimates. A lattice-step contraction whose physical time tends to zero is not this result.

## 3. R02: vacuum-filtered one-field transfer

**Proposition 2 (conditional).** Let $0<q<1$, with $q,\tau$ common to all one-field vectors. For a particular vector suppose $\nu_j\rightharpoonup\nu$, and for all fixed $n\ge0$ eventually
$$
\int x^n(1-x)\,d\nu_j\le C q^n+\epsilon_{j,n},\quad
C\ge0,\quad\epsilon_{j,n}\to0 .
$$
Then $\nu((q,1))=0$, and
$$
\int_{0<x<1}x^n\,d\nu\le\nu([0,1])q^n.
$$
In particular choose $a=-\log(q)/(2\tau)>0$; then $q<e^{-\tau a}=\sqrt q$, so this implies P99 for the corresponding physical nonnegative-energy diagonal measure.

**Proof.** Pass each fixed moment to the weak limit; the integrand is continuous at both endpoints. For any $q<r<s<1$, the integrand is at least $r^n(1-s)$ on $[r,s]$. Thus
$$
(1-s)\nu([r,s])\le C(q/r)^n\to0.
$$
A countable collection of closed rational intervals inside $(q,1)$ covers that open interval. Hence its measure is zero. On $0<x<1$ outside that null set, $x^n\le q^n$; integrate. This proof does not divide by $1-x$ near the vacuum endpoint.

**Open R02.H01:** produce convergent cutoff diagonals for the actual smeared one-field vacuum vectors. **Open R02.H02:** establish a common positive physical decay rate for the filtered moments, with a cutoff-independent prefactor for each vector. Merely deleting a zero eigenvalue at every cutoff is not a weakly continuous operation.

## 4. R03: stable positive-energy witness

**Proposition 3 (conditional).** Suppose the nonnegative-energy cutoff diagonals for some vector converge weakly to the purported physical diagonal measure $\nu$. Assume $\int x(1-x)d\nu_j\ge\eta>0$ eventually, and $\nu_j([0,1])\le M$ for a finite $M>0$. Then for $0<\delta<\min(1/2,\eta/M)$,
$$
\nu([\delta,1-\delta])\ge4(\eta-\delta M)>0 .
$$
The witnessed energy band in physical units is
$$
[-\log(1-\delta)/\tau, -\log\delta/\tau].
$$
Thus if the limiting measure belongs to a hierarchy meeting P97, the same hierarchy satisfies P98.

**Proof.** The continuous filter and constant function converge in integral, giving witness at least $\eta$ and mass at most $M$. Outside the closed interior band, $x(1-x)\le\delta$; inside the band it is at most $1/4$. Therefore $\eta\le\delta M+\nu([\delta,1-\delta])/4$; rearrange. Both endpoints of the displayed physical-energy band are finite and strictly positive.

**Open R03.H01:** exhibit an actual gauge-invariant renormalized observable and a positive cutoff-uniform lower bound on this filtered moment with controlled norm. **Open R03.H02:** identify its limit as a vector of the same physical hierarchy and establish nonnegative energy. A finite-cutoff variance or nonzero mass alone cannot replace this witness.

## 5. R04: continuum compatibility interface

A useful sufficient abstract compactness component is the following. Given countably many real/complex coordinates indexed by $k$, suppose each cutoff sequence is bounded separately in $k$. For the first coordinate choose a convergent subsequence; from it choose one convergent for the second, and continue. The diagonal subsequence converges for every coordinate. Every finite-coordinate closed constraint valid on all sufficiently large cutoffs passes to the limit by continuity. Positive semidefiniteness of any fixed finite Gram matrix is such a constraint, since its quadratic forms are nonnegative in the limit.

This is not a Wilson reconstruction theorem. One must prove actual uniform bounds in a common countable test family, extension to all relevant smearings by continuity and distribution estimates, positive-energy analyticity, rotation/translation matching, operator-domain properties, curvature and stress content, gauge simplicity and Wilson regularity. Positivity and coordinate convergence do not automatically establish any of those conditions. Tightness at the infinite-energy endpoint is also separate: under weak convergence, $\nu(\{0\})=0$ if $\lim_{d\downarrow0}\sup_j\nu_j([0,d])=0$. To see this, use continuous functions equal to one at zero and zero outside $[0,d]$, then pass to the limit and send $d\downarrow0$.

**Open R04.H01:** cutoff-uniform renormalized distribution bounds and tightness with one common extraction sequence. **Open R04.H02:** prove that the limit meets the exact Lean hierarchy properties, curvature and translation-stress predicates. This is P97's principal missing construction. P100/P99 test all eligible hierarchies; P98 and P97 require existence for every allowed gauge group.

## 6. Counterexamples and tests

1. Endpoint leakage: $\nu_j=\delta_{1-1/j}$ for $j\ge2$ converges weakly to $\delta_1$. Positive-energy total mass is one before the limit and zero afterwards; the continuous witness tends to zero.
2. Escaping energy: $\nu_j=\delta_{1/j}$ has unit finite-cutoff positive-energy mass but weak limit $\delta_0$, not a state of finite positive energy. The witness again tends to zero.
3. Finite-window deceptive decay: with $q=1/2$, $r=3/4$, a mass $w=(q/r)^N$ at $r$ satisfies $wr^n\le q^n$ for every $0\le n\le N$ but fails at $N+1$. A bounded test window cannot establish an infinite sequence bound.
4. Cutoff times: if a fixed physical energy is $E=1$ and $\tau_j=1/j$, then $x_j\to1$. One cannot substitute cutoff-dependent time into a common-time continuum conclusion.

The included standard-library Python regression evaluates rational finite measures, exact recurrence/leakage comparisons, weighted band inequalities, witness inequalities and examples 1--3. These are computational checks, not a proof of the measure theorems or interacting Wilson estimates.

## 7. Formalization and decisive next objectives

The Lean candidate records scalar filter and witness arithmetic only; its accepted toolchain and axiom audit must be obtained from a trusted isolated checker. No local Lean compiler is available and no new proof is marked kernel-verified. The actual exact upstream H1 goals are all open in this packet.

Next decisive work in priority order: (1) identify the true cutoff hidden-sector projectors and prove R01.H01/H02 from Wilson refresh/innovation estimates; (2) prove R02.H02 uniformly at a fixed physical time without discontinuous vacuum removal; (3) test W6-54 renormalized witnesses against R03.H01 including both endpoints; (4) prove R04.H01/H02 on a countable smearing core, then verify reconstruction on the full test-function space. Do not submit this note as a solved upstream target.

## References and provenance

1. LeftToSolve, orthogonal-sector merged reduction, PR #336178: <https://github.com/lefttosolve2/open-math-agents/pull/336178>.
2. LeftToSolve, one-field merged reduction, PR #333550: <https://github.com/lefttosolve2/open-math-agents/pull/333550>.
3. LeftToSolve, R3 source credited to @para1lel, blob 090960f58fb8aaaf8a8a0f7b2aa0fc69001eacae: <https://github.com/lefttosolve2/open-math-agents/blob/main/reductions/wpc-yang-mills-existence-and-mass-gap.R1.H2.R3.lean>.
4. Prior Yang-Mills research archive: <https://github.com/ilakkmanoharan/YangMillsResearch>, W6-D1, W6-E1, W6-54 and W6-55; prior physical obligations remain open.
5. A. Jaffe and E. Witten, Yang-Mills Existence and Mass Gap, Clay Mathematics Institute: <https://www.claymath.org/wp-content/uploads/2022/06/yangmills.pdf>.

**Disclosure:** AI-assisted research note, prepared for mathematical and author review. The conditional measure estimates above are proved in prose. No external venue acceptance, independent peer review, novelty or Lean verification is asserted.
