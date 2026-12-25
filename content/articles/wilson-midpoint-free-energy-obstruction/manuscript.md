# Midpoint free energy of global center transport on the Wilson lattice: an endpoint obstruction and localized conditional criterion

Ilakkuvaselvi Manoharan  
Independent Researcher, Naperville, Illinois, USA. [ORCID 0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416).  
December 25, 2026. AI-assisted analytical research preprint, not independently refereed.

## Abstract

We investigate YM-53B.7d-H2-W, the uniform bound on the signed-action midpoint free energy for gauge-aligned center transport. For the actual interacting SU(2) Wilson ground-transfer history, we prove a positive, transverse-volume-independent lower bound on the two-time correlation of a fixed-length winding character at each fixed coupling and finite time separation. Combining this with an elementary strong-coupling Gibbs comparison yields a rigorous obstruction: on rectangular spatial tori with fixed winding length and increasing transverse area, every full-history transport fixing the initial gauge orbit and twisting the final gauge orbit by the nontrivial center has diverging midpoint free energy whenever the transport satisfies the signed-action density identity. This holds even in a regime with uniform centered physical transfer contraction. It is not a counterexample to the four-dimensional mass gap, and does not settle the isotropic running-coupling continuum limit. We give an exact conditional affinity decomposition for projected observations and a sufficient localized entropy budget. The remaining weak-coupling estimates are explicitly separated from the established statements.

## 1. Actual Wilson law and the scope of the proposed uniform estimate

Use the temporal-gauge Wilson transfer from SectorTwistAudit.md. Fix SU(2) with defining representation, normalized Haar, normalized trace tr=Tr/2, and V(g)=1-tr(g) in [0,2] (SU(2) traces are real). Let spatial periods be L,L2,L3>=3, with L the winding direction and m=L2 L3 the number of disjoint parallel winding lines. Each positively oriented spatial link belongs to four spatial plaquettes. Define

    D(x)=exp[-beta S_sp(x)/2],
    k(g)=exp[-beta V(g)],
    K(x,y)=product_links k(x_i y_i^-1), T=D K D.

Here D is a multiplication operator. T is compact, self-adjoint, strictly positive as a kernel, and positive semidefinite as an operator: k=e^{-beta} exp[(beta/2) chi], where chi=Tr is the real fundamental character; expansion in tensor powers of the fundamental representation has nonnegative character coefficients. Each character is a positive-definite function and convolution is positive semidefinite by Schur orthogonality. Products and multiplication by D preserve operator positivity. Let h>0 be the unit-L2 Perron eigenfunction, T h=Lambda h, and pi=h^2 Haar. The actual stationary ground Markov kernel P(x,dy)=T(x,y)h(y)/(Lambda h(x))dy is unitarily equivalent to T/Lambda on L2(pi). It is reversible and positive semidefinite, and commutes with simultaneous spatial gauge transformations, spatial translations and center symmetry. These are exact finite-lattice facts, not free-field substitutions.

Fix beta>0 and integer b>=1. Write mu for the stationary history law (X_0,...,X_b), including harmless auxiliary variables as necessary. For the center twist z=-I (multiply all cut links in the chosen direction by -I), let F be an invertible history map fixing the initial gauge orbit and mapping the terminal gauge orbit to the z-twisted one. When F preserves the underlying product Haar reference and the endpoints' h factors are unchanged, Delta=S(Fx)-S(x) is the complete beta-weighted signed Wilson action difference and nu=F^{-1}_*mu has density exp(-Delta) relative to mu. The exact identity from SignedTransportCongestion.md is

    I(F):= -log A(mu,nu)
          = (1/2) integral_0^1 min(s,1-s) Var_{mu_s}(Delta) ds,          (1)

where A is Hellinger affinity and mu_s has density proportional to exp(-s Delta) relative to mu. For an arbitrary valid change of variables the same identity holds for Delta=-log(d nu/d mu) under appropriate differentiability; a non-Haar transport must include its Jacobian/reference-density correction. The obstruction below is even independent of that correction because it concerns endpoint data processing. Our claim concerns the stated global twist and unrestricted rectangular volumes at fixed beta,b,L. We do not assume that these rectangular exhaustions are the continuum scaling requested in prior work.

## 2. A nonzero winding correlation for the interacting ground transfer at every fixed beta>0

Let S consist of the L links along a chosen winding line. Let f(x)=chi(product_{i in S} x_i), a real gauge-invariant character. The center twist changes f to -f, |f|<=2, and integral_S f^2 dHaar=1 by the Haar product law and character orthogonality. It is centered under pi by symmetry. Define c_b=<f,P^b f>_pi. We show

    c_1 >= exp(-20 beta L) kappa(beta)^L,
    c_b >= c_1^b / 4^(b-1) >= c_* > 0,                             (2)
    kappa(beta) = (1/2) integral k(g) chi(g) dg >= beta exp(-beta)/4.

All constants in (2) are independent of the transverse periods. The estimate is crude but strictly positive at fixed beta,L,b.

Proof. Write x=(s,e), where e denotes all remaining spatial links; set u(s,e)=D(s,e)h(s,e). When s alone changes, the temporal deficit changes by at most 2L and the half spatial deficit by at most 4L (at most 4L incident plaquettes, each in [0,2]). Thus fixed-y transfer ratios are bounded between exp(-6 beta L) and exp(6 beta L). The positive eigenfunction equation implies the same ratio for h(s,e)/h(s',e). D ratios are bounded by exp(4 beta L); hence
    min_s u(s,e) >= exp(-10 beta L) max_s u(s,e).

Define w(e)=integral_S u(s,e) ds and v(e)=integral_S f(s)^2 u(s,e) ds. The last inequality and unit Haar-square norm give v>=exp(-10 beta L)w pointwise.

The restricted convolution K_S has f as an eigenfunction of eigenvalue kappa^L: convolution by the central SU(2) kernel acts by scalar kappa on each fundamental matrix coefficient. Tensoring across L links gives the same scalar on the character of their product. The coefficient kappa>0 follows by the character expansion: integral chi^2=1, and integral chi^{n+1} is the nonnegative dimension of the invariant subspace of the (n+1)-fold tensor power. Retaining the n=1 term yields the last bound in (2). By positivity of K_S and K_E, K_S tensor K_E dominates kappa^L P_f tensor K_E, where P_f is the orthogonal rank-one projection onto f (unit Haar norm). Therefore
    Lambda c_1 = <uf,K uf> >= kappa^L <v,K_E v>
                 >= kappa^L exp(-20 beta L) <w,K_E w>.
The last step uses the pointwise positive kernel of K_E. On the other hand, since the kernel K_S<=1 pointwise,
    Lambda=<u,K u> <= <w,K_E w>.
Divide by Lambda>0 to obtain the first inequality in (2). If the spectral measure of P at f has mass q=||f||_pi^2<=4, its first moment is c_1>0. The spectrum lies in [0,1]; Jensen for t^b gives c_b>=q(c_1/q)^b>=c_1^b/4^(b-1). This completes the proof. In particular, using only entrywise positivity of T instead of operator positivity in this argument would not suffice.

## 3. Transverse variance control for the stationary strong-coupling Wilson history

Assume now 0<beta<1/28. Put alpha=14 beta<1/2. Work first with a finite free-end temporal cylinder containing times 0 and b in its interior. Its factor-graph vertices are spatial-link variables at each integer time. The factors are temporal pairs and spatial plaquettes (end weights half). For different variables i,j, define D_ij=beta times the sum of factor weights containing both; D_ii=0. The conditional TV influence is at most D_ij: the log-likelihood ratio oscillation from changing j is at most 4 beta times the shared weight, and the elementary normalized likelihood-ratio TV bound is tanh of one-quarter of this oscillation, hence at most beta times the shared weight. There are four plaquettes each with three neighbors and two temporal pairs, giving row and column sums <=alpha. These estimates include fixed arbitrary exterior variables.

For observables U on coordinates A, W on disjoint B, set delta_i(U)=sup of change when only i changes, osc(W)=sup W-inf W. Conditional comparison gives
    |Cov(U,W)| <= osc(W) sum_{i in A} delta_i(U) sum_{j in B} R_ij,
    R=sum_{n>=1} D^n.                                              (3)
Indeed condition on B, and compare the conditional laws on its complement using maximal-coupled random-scan single-coordinate Gibbs updates. The vector of mismatch probabilities after an update is bounded by ((1-1/N)I+D_FF/N) times the old vector plus D_FB times the boundary mismatch vector divided by N, where F is the set of unfixed coordinates and N=|F|. Iterating the contracting nonnegative matrix yields the bound (I-D_FF)^(-1)D_FB, dominated by R. Telescoping U along coordinate differences bounds the oscillation of E[U|B]; covariance with W is bounded by the product of those two oscillations. This proves (3), without an assumption on the mixing of the Wilson transfer. All row sums of R are <=alpha/(1-alpha).

For each winding line w, put Y_w=f_w(X_0) f_w(X_b), with support A_w of size 2L (b>=1), |Y_w|<=4 and osc(Y_w),delta_i(Y_w)<=8. Distinct lines have disjoint supports, including at both times. Its diagonal variance is <=16. Apply (3), sum over distinct lines, and use the row-sum bound:
    sum_{w'} |Cov(Y_w,Y_w')| <= 16 + 128 L alpha/(1-alpha) =: K0.
Consequently for the empirical transverse average Ybar=m^{-1} sum_w Y_w,
    Var(Ybar) <= K0/m.                                              (4)
The estimates apply to every finite cylinder with free ends and any length extending beyond times 0,b. For each fixed finite spatial torus, the marginal of an increasingly long free-end cylinder converges to the true stationary ground history law: the end weights give positive boundary vectors, and powers of the compact strictly positive transfer converge after Perron normalization to the Perron projection by its simple dominant eigenvalue. Continuity of bounded observables passes (4) to mu. There is no assumption that the Perron vector h itself has a local Gibbs specification. By translation invariance E_mu Ybar=c_b>=c_* given by (2).

## 4. The full-history midpoint bound fails on this rectangular family

For any transport F as in Section 1, f_w is gauge invariant and changes sign under the terminal center twist (or its inverse, identical for SU(2)). Therefore the law of Ybar under nu is the negative of its law under mu. Set E={Ybar>0}. Chebyshev and (4) yield
    mu(E^c) <= K0/(m c_*^2), nu(E) <= K0/(m c_*^2).
Cauchy-Schwarz applied separately to E,E^c then gives
    A(mu,nu) <= sqrt(mu(E)nu(E))+sqrt(mu(E^c)nu(E^c))
              <= min(1, 2 sqrt(K0/(m c_*^2))).
Thus
    I(F) >= max(0, (1/2) log(m c_*^2/(4 K0))).                    (5)
This lower bound is transport-independent within the specified endpoint class, including tree alignment, path spreading, or arbitrary auxiliary randomization. It arises already from a gauge-invariant endpoint observation; changing internal histories cannot remove it. Therefore the proposed supremum over unrestricted rectangular lattices is infinite at any fixed 0<beta<1/28, L>=3 and b>=1. The physical-time choice b=ceil(tau/a) is consistent at a fixed spacing a. The same argument works along any sequence for which the uniform lower correlation and transverse variance estimates imply m c_*^2/K0 -> infinity; our explicit constants do not establish this along running beta or growing L,b.

This counterexample is to a **sufficient global overlap criterion**, not to the confinement or mass-gap problem. In the very same strong-coupling regime the full centered transfer contracts uniformly: the conditional oscillation comparison across time separation b bounds the maximum one-coordinate oscillation of each of the forward and reverse endpoint conditional channels by alpha^b/(1-alpha) times the input maximum. Iterating their positive self-adjoint composition and taking spectral-moment roots proves the centered norm bound min(1,alpha^b/(1-alpha)); see MultiscaleWilsonBounds.md for the proof and passage to the stationary ground law. Since alpha<1/2 this is a strict contraction at b>=1, independent of volume. Hence even a genuinely interacting non-Abelian Wilson kernel can have strong contraction and vanishing global terminal-twist affinity at once. Rectangular limits with L fixed are not the usual isotropic infinite-volume/continuum limit. In cubic boxes L grows, c_* may decay too rapidly; and beta(a)->infinity invalidates the particular Dobrushin bound. Neither a positive nor a negative answer for the intended weak-coupling isotropic trajectory follows from (5).

## 5. Localized conditional midpoint decomposition, including exterior information

Let pi_E be any common measurable observation E of the two laws, e.g. a specified physical-scale block endpoint plus a retained exterior history, and write p_E,q_E for their marginal densities against a common measure. Disintegrate mu and nu into the corresponding conditional laws mu_e,nu_e. All applications here can use finite products of compact group coordinates or finite labels, with standard Borel spaces and positive densities. Where both marginals are positive, define r_e=A(mu_e,nu_e) in [0,1], and A_E=integral sqrt(p_E q_E). If A_E>0, define the midpoint observation law omega(de)=sqrt(p_E q_E) de/A_E. Fubini applied to the geometric-mean density gives the exact identity

    A(mu,nu) = A_E E_omega[r_e],
    I(F) = -log A_E - log E_omega[exp(-J_e)],
    J_e=-log r_e.                                                   (6)

In particular I(F)>=-log A_E and, by Jensen,
    I(F) <= -log A_E + E_omega J_e                               (7)
when the RHS is finite. For matching conditional reference measures with log-likelihood Delta_e=-log(d nu_e/d mu_e), J_e itself equals the midpoint tilted-variance integral analogous to (1). The normalized log-likelihood is essential: one cannot insert the unconditional action difference without the marginal normalizations. If omega(J_e<=K)>=p>0 and A_E>=eta>0 then
    A(mu,nu)>=eta p exp(-K), I(F)<=-log(eta p)+K.                    (8)
Unlike a worst-case conditional bound, the latter admits bad exterior histories and does not require J_e integrable. Crucially the probability p is evaluated under the midpoint observation law, not under either unnormalized original law. For nested observations the affinity loss telescopes through the conditional midpoint laws; applying (7) gives an additive sufficient entropy budget at each retained scale. A joint exterior with a macroscopically distinguishable terminal twist can itself have A_E->0, as (5) shows. No amount of conditional interior improvement repairs that loss. Use local observables and prove their specific control, rather than presuming that a global Hellinger bound follows from spectral mixing.

For a projected finite label pair the same exact identity applies to its probability vectors, regardless of whether the fine transport is Haar-preserving. A lower bound on projected overlap still implies the sufficient charged-sector estimate in SignedTransportCongestion.md; it is not in general necessary. The positive-chain routing obstruction there, and now the actual Wilson global-affinity obstruction here, motivate a direct sector quadratic-form estimate or localized projective norms instead of a global change of measure. We do not claim a uniform localized gate in (8) for the interacting running-coupling law.

## 6. Milestone audit and next research obligation

- H2-W.1: PROVED ANALYTICALLY, actual interacting SU(2) fixed-coupling winding-line correlation lower bound (2), uniform in transverse size at fixed L,b.
- H2-W.2: PROVED ANALYTICALLY, fixed strong coupling transverse variance bound (4) and transport-independent global rectangular midpoint divergence (5), compatible with uniform contraction. The unrestricted rectangular interpretation of the target is false in this regime.
- H2-W.3: PROVED ANALYTICALLY, exact conditional affinity identity (6), average conditional entropy and rare-history criteria (7)-(8).
- H2-W.4: OPEN, weak-coupling isotropic limit; local physical-scale block endpoint affinity and exterior-history screening, or a direct charged-sector quadratic-form lower bound avoiding global affinity. Establish a summable conditional multiscale budget, not an unrestricted global one.
- YM-53B.7d-N/I: OPEN, neutral-sector uniform actual equilibration, exits and aggregate transitions.
- YM-54/55: OPEN, continuum identification and reconstruction.
- YM-32/33 exact H2 proofs unchanged and gated on upstream parent registration.

The accompanying scalar Lean file checks supporting natural-number inequality and bookkeeping certificates only; the infinite-volume, SU(2), Gibbs comparison and spectral analysis are paper proofs, not kernel formalizations. Finite regression tests use exact rational calibration laws or verified elementary bounds, not simulated four-dimensional continuum Wilson data. No Yang–Mills existence or mass-gap solution or independent review is claimed.

## References

- A. Jaffe and E. Witten, Yang–Mills Existence and Mass Gap, Clay Mathematics Institute, https://www.claymath.org/millennium/yang-mills-the-maths-gap/ (open continuum problem).
- E. T. Tomboulis, RG decimation-based approach to confinement, PoS LAT2005 311, https://pos.sissa.it/020/311/pdf (context for center twists and vortex free energy).
- Internal precursor notes: [SectorTwistAudit.md](https://github.com/ilakkmanoharan/ilak-conjectures/blob/b9641a417885b7d4fbae900c6e66e8e0e7aba7a2/research/yang-mills-wilson-2026-12-24/SectorTwistAudit.md); [MultiscaleWilsonBounds.md](https://github.com/ilakkmanoharan/ilak-conjectures/blob/b9641a417885b7d4fbae900c6e66e8e0e7aba7a2/research/yang-mills-wilson-2026-12-24/MultiscaleWilsonBounds.md); [SignedTransportCongestion.md](https://github.com/ilakkmanoharan/ilak-conjectures/blob/b9641a417885b7d4fbae900c6e66e8e0e7aba7a2/research/yang-mills-wilson-2026-12-24/SignedTransportCongestion.md). The transfer estimate, covariance comparison and affinity inequalities above are derived explicitly; no external result on the unknown continuum mass gap is invoked.

## Appendix A. Supporting arithmetic verification and replication


**Verification receipt (2026-12-25):** Lean 4.33.1 compiled exact `MidpointObstructionScalar.lean` blob `86650cb6463aa7af6c46a4858c2fc90c6020b4e9`, source commit `7b716ace92d896e87c8d27fdf49d50d1ca06c86c` in [private CI job](https://github.com/ilakkmanoharan/LemmaPilot/actions/runs/51831169422/job/160240104292). Six arithmetic declarations passed: `threshold_budget` and `finite_covariance_budget` are axiom-free; `positive_integer_budget`, `double_tail_budget`, `conditional_mass_budget`, and `nested_cost_budget` use only propext and Quot.sound. No sorryAx, native_decide or Lean errors reported. All 119 regression tests and byte-identical deterministic 18-case sweep passed. The actual Wilson-measure derivations, rectangular obstruction and conditional entropy identity are analytical, not kernel-certified. No uniform continuum gap or official submission claimed.

The six declarations are in MidpointObstructionScalar.lean. Run the file with Lean 4.33.1; inspect the six #print axioms results and run python3 -m unittest -v test_midpoint_obstruction. The full 119-test integrated suite and deterministic sweep are recorded in the research register; the small independent product-law calibrations do not simulate the four-dimensional Wilson system.
