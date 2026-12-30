**SciLayer preprint notice — scoped verification update v0.2.** The original paper is preserved and paired with the [verification addendum](https://sci-layer.vercel.app/papers/ym-w6-d1-r3-h13t-a-temporal-block-likelihood/Verification_Addendum_v0.2.pdf). The [exact successful Lean audit](https://github.com/ilakkmanoharan/YangMillsResearch/actions/runs/52679620267/job/163030280526) supersedes only historical “not run” language for the two listed scalar helpers. The full analytic/physical statements are not Lean-verified; no independent scientific review or manuscript-specific human review is represented. The owner has authorized publication of eligible preprints; substantial AI assistance is disclosed. No continuum Yang–Mills mass-gap proof or external upstream acceptance is asserted. [Complete verification receipt](https://github.com/ilakkmanoharan/YangMillsResearch/blob/5e13faa7f5dc774dae8497636ac689cc91f77cb6/registers/verification-receipts/2026-12-29-W6-H13T-A-C-kernel-audit.json).


## Abstract

We derive exact temporal-link integration, optimal disjoint-block averaging and an explicit finite Wilson row-likelihood bound. This strengthens H13T from a stationary endpoint estimate to a uniform-in-start estimate and yields a deterministic inverse-moment bound for a coarse endpoint filtration. We do not establish a continuum-uniform running-coupling estimate or the Yang--Mills mass gap.

## Background and relationship to prior work

Wilson [1] provides the gauge-invariant Euclidean lattice setting. We use the finite stationary ground-state transfer lift of H13T [3], specifically its center-symmetry preservation of the ground-state law, strip-wise Haar integration, and exact cut pushforward. That owner research is a dependency rather than independent corroboration. The variance and reversible-chain arguments use standard conditional expectation, Jensen, Cauchy–Schwarz, and Markov mixing ideas; see [2] for the general finite Markov-chain framework. We do not assert novelty for those tools or for the conventional Wilson action. The contribution here is the particular finite projected block-likelihood comparison and its stated conditional application; novelty beyond the identified predecessor is not independently established.

## Result 1. Conditional transfer and block averaging

Under the finite stationary Wilson transfer assumptions of H13T, let k_ell be the ell-step transition density relative to the invariant ground-state law pi. A central cocycle action R commutes with the transfer operator. For an interval of ell steps, conditional integration of its cut score over all temporal links and intermediate spatial slices produces precisely

$$r_{\ell,g}(x,y)=k_\ell(x,R_g^{-1}y)/k_\ell(x,y).$$

Write v_ell for the stationary centered second moment of this likelihood and u_ell for its essential-supremum conditional centered second moment given the starting slice. For any disjoint blocks of lengths ell_i inside b steps and deterministic weights summing to one:

$$v_{b,g}\leq\sum_i w_i^2v_{\ell_i,g},\qquad u_{b,g}\leq\sum_i w_i^2u_{\ell_i,g}.$$

Every block score has conditional mean one given its starting history, so the centered scores are pairwise orthogonal even with a fixed starting slice. Their conditional expectation given the two outer endpoints equals r_b by transfer commutation. Jensen proves both bounds. Optimal weights give the harmonic reciprocal sum; equal blocks give u_b at most u_ell divided by the number of complete blocks. A zero budget forces zero endpoint variance. See the block-averaging companion for the exact derivations.

## Result 2. Actual finite Wilson inputs

Let E be the spatial link count, d_g the twisted link count and beta the Wilson coupling. Define epsilon=exp(-4 beta E), q=1-epsilon, M=exp(4 beta E) and B_g=exp(2 beta d_g)-1. Temporal Haar integration bounds the kernel factor between exp(-beta E) and exp(beta E). The normalized row-density ratio between any two starts is between epsilon and M. Stationary mixing gives the same bounds for k_1 relative to pi. Thus P decomposes into epsilon times the stationary kernel plus q times a reversible probability kernel; its mean-zero L2 norm is at most q. The initial likelihood variance is at most B_g from its exact row mean and maximum. A row-difference contraction combined with the lower bound on k_ell and temporal blocks gives, when beta E>0,

$$u_{b,g}\leq\min_{1\leq\ell\leq b}\frac{1}{\lfloor b/\ell\rfloor}\min\left(\frac{B_g}{\ell},\frac{M q^{2(\ell-1)}B_g}{1-q^\ell}\right).$$

At beta E=0 the twist likelihood is one. The Wilson-budget companion proves each inequality. The expression can be evaluated along any running coupling beta(a), but does not establish a uniform estimate along physical cutoffs. A sufficient condition from the first branch is 2 beta(a)d_g(a) <= log b(a)+constant. The second branch additionally depends on spatial volume and is not established to improve this regime uniformly.

## Result 3. Coarse W6-D1 budget

For the uniform mixture of G-twisted endpoint laws, first reveal X0 and then the entire endpoint Y. The first likelihood increment equals one. For 0<p<=1, the final inverse-moment logarithmic budget is bounded uniformly in the starting history by

$$p\log\left(1+\frac{1}{|G|}\sum_{h\in G}u_{b,g^{-1}h}\right).$$

This follows directly by convexity of squared density ratios and concavity of the power p. A physical uniform row bound would therefore bypass the raw-score sufficient condition for this coarse filtration. It does not establish the original localized common-history filtration budget or p>1.

## Result 4. What is not implied

An exact reversible two-state chain with flip probability 1/n squared, b=n and swap twist satisfies u_b>=n-4, n>=5. It shows that positivity, reversibility and twist commutation alone do not force uniform endpoint control. This is not a Wilson counterexample. Conditional averaging also cannot give an upper bound on the unprojected H13T score variance. The original supremum of raw v_g(a)/b(a) remains open.

## Reproducibility and limitations

The accompanying standard-library Python program checks exact rational finite Markov examples, conditional orthogonality, kernel projections, optimized bounds, inverse moments and the abstract obstruction. These are synthetic checks, not physical lattice data. The exact scoped scalar declarations H13TA.equalBlockBudget and H13TA.coarseBudgetScalar passed the pinned Lean 4.19.0 audit, with permitted axioms only. The full finite transfer statements are not formalized by those two helpers. Research direction: Ilakkuvaselvi Manoharan. Substantial AI-assisted derivation and code; independent scientific review and manuscript-specific human approval are not recorded. The parent and companion papers constitute an analytic finite conditional advance, not a completed mass-gap proof.

## Next objective

Derive a volume-sensitive physically localized bound for a block row likelihood at a length ell(a) with uniformly bounded u_ell(a)/floor(b(a)/ell(a)); control prescribed common-history increments and residual gauge data without replacing the required physical filtration. Separately test weak-coupling cut geometry and the raw variance criterion.

## Reproducibility

From the root of this packet run `python3 experiments/block_score_check.py > /tmp/h13ta-replay.json` and `cmp /tmp/h13ta-replay.json evidence/block-score-check.json`. Standard-library Python fractions, no data download. The existing output is exact synthetic finite Markov matrix evidence (7 models, 1,075 row projections, 493 conditional orthogonality identities, 153 weighted bounds, 63 stationary bounds, 102 minorization checks, 204 coarse inverse checks, 5 abstract obstruction checks). These are not simulated or observed SU(2) lattice data. The replay was reproduced byte-for-byte on 29 December 2026 CT. Run the supplied renderer with `sh render.sh` (Python, Matplotlib, Pillow, ReportLab, DejaVu Serif fonts); the pinned Lean command is documented separately in the original CHECKER_STATUS.md; actual exact-source acceptance is now recorded in the linked v0.2 verification addendum.

## References

[1] K. G. Wilson, Confinement of quarks, Physical Review D 10 (1974), 2445–2459. [DOI and publisher abstract](https://doi.org/10.1103/PhysRevD.10.2445).

[2] D. A. Levin and Y. Peres, with contributions by E. L. Wilmer, Markov Chains and Mixing Times, second edition (2017). [Author's book page](https://pages.uoregon.edu/dlevin/MARKOV/).

[3] I. Manoharan, W6-D1.R3.H13T, Relocatable center twists and exact cut-score decorrelation for the finite Wilson transfer law (2026), [pinned source](https://github.com/ilakkmanoharan/YangMillsResearch/blob/a48bed67a810ac62bc3e7af4a0d0f06347f5e005/theory/YM-THEORY-01/research-areas/02-charged-sector/lemmas/W6-D1/extension-R3-H13T/manuscript.md), [review PR #92](https://github.com/ilakkmanoharan/YangMillsResearch/pull/92). Owner research in review; not an independent published result.

Research direction: Ilakkuvaselvi Manoharan, Independent Researcher, Naperville, Illinois, USA; ORCID 0009-0008-8073-5416. Substantial AI-assisted derivation, coding and manuscript. Independent scientific review and manuscript-specific human approval not recorded. CC BY 4.0 manuscript; prepared for review.
