---
title: "From quadratic likelihood loss to neutral energy retention"
subtitle: "W6-D1 / W6-E1 joint research batch QLE-01, version 0.1"
author: "Ilakkuvaselvi Manoharan"
date: "December 31, 2026"
geometry: margin=0.92in
fontsize: 10pt
---

**Preprint; not peer reviewed.** AI-assisted derivation, drafting and formalization. Research direction: Ilakkuvaselvi Manoharan, ORCID 0009-0008-8073-5416. The finite comparison below is a conditional criterion, not a physical Wilson-model theorem, and no mathematical novelty or mass-gap solution is claimed. Six finite-list declarations passed the local Lean kernel and axiom audit; see the exact-source verification receipt.

## Abstract

The D1 endpoint-likelihood program and E1 neutral-sector coercivity program require a transfer of quantitative information without assuming pointwise domination of physical conditional laws. We derive an exact finite nonnegative-energy retention inequality under a one-sided quadratic density-loss budget and an energy envelope restricted to the low-density set. A normalized two-atom example shows that even vanishing full chi-square divergence cannot by itself preserve an energy form. We give a natural-number certificate with a finite-list fold, explicit proof obligations and reproducible integer/rational regressions. The missing physical step is a cutoff-uniform energy envelope or a suitable integrated replacement, together with a reference coercivity estimate in the true Wilson neutral space.

## 1. Context and questions

W6-D1 studies conditional likelihood budgets; W6-E1 studies weighted innovation Gram bounds and charged overlap. This note is distinct from the SPP-01 projected propensity comparison of *conditional defect means* (PR 154): here the target is a *nonnegative quadratic energy form* on a common edge or transition space. The objective is to identify a sufficient transfer criterion and the extra information that the D1 scalar budget does not supply. Compare the existing Wilson-bridge moment obstruction (Lab PR 76), which concerns failure of uniform relative moments rather than energy retention.

- Q1 (D1): Can one bound the mass of transitions where the actual likelihood is too small?
- Q2 (E1): Can a reference energy bound survive loss of those transitions?
- Q3 (joint): What cutoff-uniform physical hypotheses would make the comparison useful for neutral Gram/Schur coercivity? Can small likelihood discrepancy alone suffice?

## 2. Definitions

On a finite common transition space let reference weights $w_i\ge0$, relative density $d_i\ge0$, and nonnegative test energy $e_i\ge0$. In a reversible Dirichlet-form application $e_i$ may be a squared difference of test-function values. There is no reversibility or Wilson realization assumption in this abstract calculation. Set
$$R=\sum_i w_i e_i,\qquad A=\sum_i w_i d_i e_i.$$
For a fixed $0<\tau<1$, let $B=\{i:d_i<\tau\}$, $m_B=\sum_{i\in B}w_i$, $E_B=\sum_{i\in B}w_i e_i$, and $S=\sum_i w_i(1-d_i)_+^2$. If the weights are a probability and $d$ is a normalized density, $S$ is at most the full chi-square divergence. Normalization is not required by the algebra below.

## 3. Numbered reductions and proofs

**R01.H01 (lower-tail likelihood budget).**
$$ (1-\tau)^2m_B\le S.$$
For $i\in B$, $1-d_i>1-\tau>0$; square, multiply by $w_i$, and sum. Indices outside $B$ contribute nonnegative terms.

**R01.H02 (bad-set energy envelope).** If $e_i\le L$ for every $i\in B$, then $E_B\le Lm_B$. Multiply the pointwise bound by the nonnegative reference weight and sum. The cap is needed only on bad transitions, not globally. A sharper integrated bad-energy bound can replace this assumption.

**R02.H01 (reference comparison).** $\tau R\le A+\tau E_B$. Indeed for a good transition $d_i\ge\tau$ so its actual energy dominates $\tau w_i e_i$; on a bad transition the missing term is bounded by $\tau w_i e_i$. Sum over both sets.

**R02.H02 (joint transfer).** Combining the three inequalities,
$$A\ge\tau\left(R-\frac{L S}{(1-\tau)^2}\right).$$
If $L S\le\epsilon (1-\tau)^2 R$ for $0\le\epsilon<1$, then $A\ge\tau(1-\epsilon)R$. Under an independent reference bound $R(f)\ge\gamma V(f)$, uniform in the intended test space, this yields $A(f)\ge\tau(1-\epsilon)\gamma V(f)$. This last statement is a conditional composition, not an asserted Wilson spectral gap.

**R02.H03 (half-retention certificate).** At $\epsilon=1/2$, the sufficient condition $2LS\le(1-\tau)^2R$ yields $A\ge\tau R/2$. The integer certificate below avoids divisions.

## 4. Why the extra energy hypothesis matters

For integer $n\ge2$, take reference probabilities $(1/n,1-1/n)$, density $(0,n/(n-1))$, and costs $(n,0)$. The density is normalized, the full chi-square divergence is $1/(n-1)\to0$, and $S=1/n$. Yet $R=1$ and $A=0$ for every $n$. Therefore even arbitrarily small chi-square divergence does not guarantee energy retention on a varying family of test costs. A positive cap $L=n$ on the first atom does not satisfy the needed small relative loss condition. This is an abstract two-atom obstruction, not a Wilson counterexample. An integrated $L^2$ energy alternative follows by Cauchy-Schwarz, $A\ge R-\sqrt{S\sum_i w_i e_i^2}$; it too requires relative energy-moment information. No formalization is claimed for that alternative or the limiting counterexample.

## 5. Exact finite formalization

Use integer weights $w_i$, density numerators $r_i$, costs $e_i$, and a positive integer density denominator $D$; $d_i=r_i/D$, $\tau=t/D$ with $0<t<D$. Set $M=(D-t)^2$, $S_I=\sum_i w_i(D-r_i)_+^2$, $A_I=\sum_i r_i w_i e_i$. Given integers $c>0,K\ge0$ and $ce_i\le K$ on $r_i<t$, the exact division-free conclusion is
$$cM tR\le cM A_I+tK S_I.$$
The sufficient half condition $2tKS_I\le cMtR$ gives $cMtR\le2cM A_I$. Cancelling strictly positive factors recovers the analytic comparison after rescaling. Rational data can be cleared to integers with consistent common scaling; arbitrary real measures are not formalized here. The Lean propositions include even degenerate integer parameters; the cancellation and physical interpretation require $c>0$ and $0<t<D$.

Six declarations were compiled successfully in core Lean 4.19.0 at the exact source hash recorded in the verification receipt: `total_domination`, `bad_mass_budget`, `bad_energy_cap`, `reference_comparison`, `coupled_budget`, `half_retention` (namespace `JointQLE`). The local kernel log reports only propext and Quot.sound; no admitted proofs or additional axioms were used. The manifest and separate receipt distinguish exact kernel evidence from analytic prose and regressions.

## 6. Reproduction and open physical obligations

The local Python exact checker enumerates 38,400 two-atom integer fixtures, with 76,800 budget/comparison checks, 65,280 applicable cap/joint checks, 11,146 applicable half-retention checks, and six exact rational obstruction cases. Run `python3 experiments/check.py`. This is synthetic arithmetic evidence only.

Use a pinned core Lean 4.19.0 executable: `lean lean/JointEnergy.lean`; inspect all six axiom reports and exact source hash. No Mathlib dependency is required. Kernel acceptance is separate from physical applicability.

- P1 (D1): establish a common positive reference transition measure and exact density for the interacting Wilson endpoint/neutral innovation construction, including the final residual and actual normalization.
- P2 (D1): prove a one-sided quadratic likelihood budget on that measure at fixed physical scale, uniformly over cutoff and volume.
- P3 (E1): establish a relative bad-energy estimate or relative moment bound uniformly on the complete neutral test space; the two-atom obstruction shows P2 alone does not give it.
- P4 (E1): construct the reference neutral energy/coercivity estimate and identify the correct physical Gram/Schur transfer, then verify charged and neutral assembly at fixed physical scales.
- P5: prove nontrivial continuum correlations and relativistic reconstruction independently. No continuum theorem follows from the present finite comparison.

The next decisive task is P3 jointly with P1/P2, not more detached arithmetic. A practical candidate is a separator-local integrated energy bound with uniform block-degree control; check whether test vectors may concentrate on the low-density set.

## References and provenance

1. K. G. Wilson, *Confinement of quarks*, Phys. Rev. D 10 (1974), 2445--2459, doi:10.1103/PhysRevD.10.2445.
2. A. Jaffe and E. Witten, *Quantum Yang-Mills Theory*, Clay Millennium problem description, https://www.claymath.org/wp-content/uploads/2022/06/yangmills.pdf.
3. I. Manoharan, W6-D1 and W6-E1 conditional research papers, YangMillsResearch PRs 11 and 10; `PROOF_STATUS.md` and `NEXT_OBJECTIVES.md` in that repository.
4. I. Manoharan, SPP-01 conditional survival propensity, YangMillsResearch PR 154; pinned parent head 6a9543fd3c68ad7017d83be68082518bc88b57a4.
5. I. Manoharan, conditional Wilson bridge moment obstruction, YangMillsMassGapLab PR 76.
6. Standard finite-measure domination and Cauchy-Schwarz inequalities; the contribution claimed here is a scoped explicit comparison interface and exact certificate, not novelty of these inequalities.
