# Metric Distortion, Causal Boundaries and Dimension: Fifteen Scoped Reductions in Spacetime Geometry

**Ilakkuvaselvi Manoharan**  
Independent Researcher · ORCID [0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416)  
27 December 2026 · archival companion research manuscript, version 1 · AI-assisted compilation and mathematical exposition · independent review pending.

## Abstract

We distinguish projection, path-length distortion and intrinsic metric change from horizon formation, topology change and physical dimensionality. Under uniform quadratic-form bounds we obtain distance and Hausdorff-dimension comparisons; a summable relative metric distortion gives a nondegenerate limit. We contrast the Schwarzschild spatial throat with causal nontraversability, and derive a radial null-energy obstruction for smooth static spherical throats. Singular metric collapse, finite diffusion dimension, lensing degeneracy and cosmological slice dependence are addressed by separate models and explicit restrictions. Finite Lean certificates and reported numerical controls support selected abstractions, not a continuum gravity theory.

## 1. Research questions and objectives

1. Establish when embedding deformation changes projected or intrinsic length (SG-01–03).
2. Separate local lapse algebra, a spatial throat and a global causal boundary (SG-04–08).
3. Derive nondegeneracy and dimensional stability conditions, and identify singular exceptions (SG-09–11).
4. Specify diffusion, gravitational lensing, cosmological distance and reproducible numerical controls without conflating them with physical dimension (SG-12–15).

## 2. Logical dependencies, method and scope

The inequalities in SG-01–03 justify comparing distances only under explicit segment or tangent hypotheses. SG-09 iterates that comparison under summability; SG-10 transfers uniform distance bounds to Hausdorff dimension, while SG-11 shows what fails when the lower constant vanishes. SG-04–08 address a logically independent problem: causal cones and global reachability, not the shape of an embedded spatial slice. SG-12–15 then distinguish scale-dependent spectral estimates and optical/cosmological observables from a new dimension or a new gravitational theory.

Each numbered result below is reconstructed **only from the previously archived, exact-matching research notes**. The source was checked against its public LemmaLib counterpart; no new empirical run or Lean kernel verification is claimed. Mathematical arguments are scoped to their hypotheses. The original notes' explicit proof limitations and numerical status are retained. Standard mathematical and physical propositions are not claimed as original discoveries.

## 3. Detailed results, reductions and outstanding hypotheses

### 3.1. SG-01 — Projection versus intrinsic path length

Research review — 2026-12-24. AI-assisted review; no independent human referee endorsement is asserted.

#### Reviewed derivation
For a piecewise C¹ curve γ in Euclidean R^d and an orthogonal projection P onto a subspace, decompose v=Pv+(I−P)v into orthogonal terms. Then ||Pv||²≤||v||² so ||Pv||≤||v||. Integrate: projected curve length ≤ original length. Displacement of the projected endpoints is bounded by projected curve length by the triangle inequality for the integral (or partition sums for rectifiable paths). Equality in the first inequality requires tangents in the projected subspace almost everywhere. A fold can preserve intrinsic metric while shrinking projection; the image alone cannot distinguish an isometric deformation from a change of intrinsic metric. The Lean natural-cost comparison is a finite abstraction assuming segmentwise inequalities; it is not itself an orthogonal projection result.

#### Gate
This is complete as a scoped research deliverable only after relevant checks pass. Open physics or mathematical hypotheses and unformalized continuous arguments remain explicitly open; no evidence of a new physical dimension or traversable black hole is claimed.

Provenance: [original source note](https://github.com/ilakkmanoharan/lemmalib/blob/0b9c322363ddd72e93d35b0df08640f8b6c8bac3/research/spacetime-geometry-20261224/research/reviews/SG-01.md) (Git blob `3c985f4cb57ad0d614dba8d2d59631fa2f417e35`); [public archive PR #24](https://github.com/ilakkmanoharan/lemmalib/pull/24).

### 3.2. SG-02 — Sinusoidal wrinkle length and asymptotic bound

Research review — 2026-12-24. AI-assisted review; no independent human referee endorsement is asserted.

#### Reviewed derivation and error bound
D>0, λ>0, A real, a=2πA/λ. For every u≥0 Taylor's formula gives 0≤1+u/2−sqrt(1+u)≤u²/8, since |f''(u)|=(1/4)(1+u)^(-3/2)≤1/4. Take u=a²cos²(2πx/λ). Integrating yields the original D≤L≤D√(1+a²). For D an integer multiple of λ, the averages of cos² and cos⁴ are 1/2 and 3/8, so 0≤1+a²/4−L/D≤3a⁴/64. This makes the small-slope approximation quantitatively testable. If a≠0 and D>0, strict lower inequality follows by continuity near x=0. For a=0, L=D. The bound holds for both signs of A. SG-15 validates quadrature, not the theorem; a future mathlib proof would require real integration/derivative APIs.

#### Gate
This is complete as a scoped research deliverable only after relevant checks pass. Open physics or mathematical hypotheses and unformalized continuous arguments remain explicitly open; no evidence of a new physical dimension or traversable black hole is claimed.

Provenance: [original source note](https://github.com/ilakkmanoharan/lemmalib/blob/0b9c322363ddd72e93d35b0df08640f8b6c8bac3/research/spacetime-geometry-20261224/research/reviews/SG-02.md) (Git blob `8957ca17c5f3835821593ea70e666e247cac6041`); [public archive PR #24](https://github.com/ilakkmanoharan/lemmalib/pull/24).

### 3.3. SG-03 — Finite metric comparison and distance distortion

Research review — 2026-12-24. AI-assisted review; no independent human referee endorsement is asserted.

#### Reviewed derivation
Let h,k be smooth Riemannian metrics on a common connected manifold and 0<α≤β with α²h(v,v)≤k(v,v)≤β²h(v,v) for every tangent vector. Square-root monotonicity gives α||v||_h≤||v||_k≤β||v||_h. Integrate over every piecewise smooth curve γ: αL_h≤L_k≤βL_h. Infimum over the identical nonempty family of joining curves gives d_k≥αd_h. For the upper bound choose a curve with L_h<d_h+δ and let δ↓0. Hence d_k≤βd_h. If disconnected, restrict to components (or extended distances). The discrete Lean lemmas establish list scaling and monotonicity, not the real integral/infimum argument. This is a metric comparison theorem under uniform pointwise bounds, not a general comparison between arbitrarily sliced spacetime geometries.

#### Gate
This is complete as a scoped research deliverable only after relevant checks pass. Open physics or mathematical hypotheses and unformalized continuous arguments remain explicitly open; no evidence of a new physical dimension or traversable black hole is claimed.

Provenance: [original source note](https://github.com/ilakkmanoharan/lemmalib/blob/0b9c322363ddd72e93d35b0df08640f8b6c8bac3/research/spacetime-geometry-20261224/research/reviews/SG-03.md) (Git blob `5c43b2d0724fc3d8af8076bf0f4428c2d680253e`); [public archive PR #24](https://github.com/ilakkmanoharan/lemmalib/pull/24).

### 3.4. SG-04 — Schwarzschild horizon algebra and sign regimes

Research review — 2026-12-24. AI-assisted review; no independent human referee endorsement is asserted.

#### Reviewed derivation
For M>0, r>0, f(r)=(r−2M)/r. Positive denominator preserves sign and f vanishes iff the numerator does. The exterior r>2M has f>0; the interior 0<r<2M has f<0. The static chart is singular at f=0. In ingoing Eddington–Finkelstein coordinates v=t+r* the radial-time metric is −f dv²+2 dv dr, with determinant −1, so r=2M is not a curvature singularity. The null radial outgoing slope dr/dv=f/2 vanishes there. In the maximal Schwarzschild extension the future horizon is a causal boundary; see SG-06. The Lean Int lemmas establish only the numerator signs. No claim that every metric lapse zero is a global event horizon.

#### Gate
This is complete as a scoped research deliverable only after relevant checks pass. Open physics or mathematical hypotheses and unformalized continuous arguments remain explicitly open; no evidence of a new physical dimension or traversable black hole is claimed.

Provenance: [original source note](https://github.com/ilakkmanoharan/lemmalib/blob/0b9c322363ddd72e93d35b0df08640f8b6c8bac3/research/spacetime-geometry-20261224/research/reviews/SG-04.md) (Git blob `1a465c714e5693d8a1c9938ec20df458dad078e6`); [public archive PR #24](https://github.com/ilakkmanoharan/lemmalib/pull/24).

### 3.5. SG-05 — Einstein–Rosen embedding has a minimum throat

Research review — 2026-12-24. AI-assisted review; no independent human referee endorsement is asserted.

#### Reviewed derivation
Fix r_s>0. On the time-symmetric equatorial exterior slice the induced line element is (1−r_s/r)^{-1}dr²+r²dφ². A Euclidean surface of revolution z=z(r) has radial term (1+z'(r)²)dr². Equating at r>r_s gives z'²=r_s/(r−r_s). Integrate each sign: z=±2√(r_s(r−r_s)), with the additive constant chosen zero at the throat. Inverting gives r=r_s+z²/(4r_s). Every z has r≥r_s with equality exactly z=0; d²r/dz²=1/(2r_s)>0. Units: z and r are lengths, and z²/(4r_s) is length. No extension of static Schwarzschild coordinates into r<r_s is used. The spatial slice includes a bifurcation sphere in the maximally extended solution; the Euclidean embedding coordinate z is not a physical extra coordinate or a causal time parameter. See SG-06 for global causality.
The Lean integer-normalized minimum lemma is narrower than this real calculus argument; it does not prove the embedding itself.

#### Gate
This is complete as a scoped research deliverable only after relevant checks pass. Open physics or mathematical hypotheses and unformalized continuous arguments remain explicitly open; no evidence of a new physical dimension or traversable black hole is claimed.

Provenance: [original source note](https://github.com/ilakkmanoharan/lemmalib/blob/0b9c322363ddd72e93d35b0df08640f8b6c8bac3/research/spacetime-geometry-20261224/research/reviews/SG-05.md) (Git blob `d3c0cb9cb5dc385bf3b89c6cd49d4f16cdce17a3`); [public archive PR #24](https://github.com/ilakkmanoharan/lemmalib/pull/24).

### 3.6. SG-06 — Spatial bridge versus future-directed causal reachability

Research review — 2026-12-24. AI-assisted review; no independent human referee endorsement is asserted.

#### Reviewed causal derivation
On the Kruskal extension in null coordinates U,V the metric is −C(r)dU dV+r²dΩ² with C(r)>0 for r>0. For a future-directed causal tangent X, C·U'V'≥r²||Ω'||²≥0. Choose orientation for which T=(U+V)/2 increases; thus U'+V'>0 for a nonzero future causal tangent (the coordinate degeneracy at angular poles is avoided with local charts). Product nonnegative and sum positive imply both U',V'≥0. Integration along a piecewise smooth causal curve yields U_end≥U_start and V_end≥V_start. Exterior I has U<0,V>0; exterior III has U>0,V<0. I→III would decrease V, III→I would decrease U. Neither is possible. This is a direct global obstruction within the eternal maximally extended Schwarzschild model, not an assertion about arbitrary wormholes, collapse or quantum geometry. The Lean addition formalizes the discrete product-order barrier; analytic sign and domain verification establishes the application, not a machine formalization of Lorentzian manifolds.
Reference: D. Tong, General Relativity §6, https://www.damtp.cam.ac.uk/user/tong/gr/grhtml/S6.html

#### Gate
This is complete as a scoped research deliverable only after relevant checks pass. Open physics or mathematical hypotheses and unformalized continuous arguments remain explicitly open; no evidence of a new physical dimension or traversable black hole is claimed.

Provenance: [original source note](https://github.com/ilakkmanoharan/lemmalib/blob/0b9c322363ddd72e93d35b0df08640f8b6c8bac3/research/spacetime-geometry-20261224/research/reviews/SG-06.md) (Git blob `4ad6130853f6d3aa8acdda4b4b130b9c761b26d5`); [public archive PR #24](https://github.com/ilakkmanoharan/lemmalib/pull/24).

### 3.7. SG-07 — Throat shape does not imply a black-hole horizon

Research review — 2026-12-24. AI-assisted review; no independent human referee endorsement is asserted.

#### Reviewed counterexample
Take a>0, r(l)=sqrt(l²+a²), on R_t×R_l×S², with ds²=−dt²+dl²+r(l)²dΩ², geometric units. Then r'=l/r and r''=a²/r³>0; the throat l=0 has radius a, r(l)~|l| at each end. A radial curve l(t)=l_0±(t−t_0) is null, crosses l=0 in finite coordinate time, and can run to either asymptotic end; for any event a future directed outgoing radial null geodesic reaches the corresponding future null infinity. Thus this ultrastatic model has no black-hole region relative to either connected end (one can also cross to the other). In an orthonormal frame radial null k=(1,1,0,0), R(k,k)=−2r''/r=−2a²/r⁴, so T(k,k)=−a²/(4πr⁴) under Einstein's equation. This explicitly violates NEC; it is an exact hypothetical metric, not evidence that ordinary matter supports a wormhole. Contrast Schwarzschild's spatial throat, for which no future causal crossing connects exteriors. Source: SG-08 derivation.

#### Gate
This is complete as a scoped research deliverable only after relevant checks pass. Open physics or mathematical hypotheses and unformalized continuous arguments remain explicitly open; no evidence of a new physical dimension or traversable black hole is claimed.

Provenance: [original source note](https://github.com/ilakkmanoharan/lemmalib/blob/0b9c322363ddd72e93d35b0df08640f8b6c8bac3/research/spacetime-geometry-20261224/research/reviews/SG-07.md) (Git blob `7810d724679e66e3f4ce749170e0e239261f0a40`); [public archive PR #24](https://github.com/ilakkmanoharan/lemmalib/pull/24).

### 3.8. SG-08 — Traversability, flare-out and null energy condition

Research review — 2026-12-24. AI-assisted review; no independent human referee endorsement is asserted.

#### Reviewed radial null contraction
Use proper radial coordinate l near a smooth throat: ds²=−exp(2Φ(l))dt²+dl²+r(l)²dΩ². Assume r,Φ C², r(0)=r0>0, r'(0)=0, r''(0)>0, finite Φ. The base Christoffels are Γ^t_{tl}=Φ', Γ^l_{tt}=e^{2Φ}Φ'. For a 2D base warped by r over S², the horizontal Ricci components are Ric^4_ab=Ric^2_ab−2 r^{-1} Hess_ab r. The 2D base Ricci is proportional to its metric and vanishes on a null contraction. For k=e^{-Φ}∂t+∂l, Hess_tt r=−e^{2Φ}Φ'r', Hess_ll r=r'', Hess_tl r=0; therefore Ric(k,k)=2(Φ'r'−r'')/r. Einstein's equation contracted with k removes scalar-curvature and cosmological terms, giving 8πT(k,k)=2(Φ'r'−r'')/r. At the throat this becomes −2r''(0)/r0<0. For the Morris–Thorne coordinate b(r) with r'^2=1−b/r on one side (r'>0), differentiate and extend by continuity: r''(0)=(1−b'(r0))/(2r0). Hence 8πT(k,k)=(b'(r0)−1)/r0²<0. Scope: classical Einstein gravity, static smooth spherically symmetric throat; no universal claim for modified gravity or quantum stress. Reference Morris–Thorne DOI 10.1119/1.15620. The Lean lemma separately captures the negative numerator in integer-scaled form.

#### Gate
This is complete as a scoped research deliverable only after relevant checks pass. Open physics or mathematical hypotheses and unformalized continuous arguments remain explicitly open; no evidence of a new physical dimension or traversable black hole is claimed.

Provenance: [original source note](https://github.com/ilakkmanoharan/lemmalib/blob/0b9c322363ddd72e93d35b0df08640f8b6c8bac3/research/spacetime-geometry-20261224/research/reviews/SG-08.md) (Git blob `0c60ad67670f468ca2dba27fd550d1c2653610e2`); [public archive PR #24](https://github.com/ilakkmanoharan/lemmalib/pull/24).

### 3.9. SG-09 — Recursive metric distortion and product control

Research review — 2026-12-24. AI-assisted review; no independent human referee endorsement is asserted.

#### Reviewed variable-factor bound
Let h_n be positive quadratic forms; assume (1−ε_n) h_n≤h_{n+1}≤(1+ε_n)h_n with 0≤ε_n<1 and E=Σ ε_n<∞. Induction gives product bounds A_n h_0≤h_n≤B_n h_0, A_n=∏(1−ε_i), B_n=∏(1+ε_i). From log(1+x)≤x, B_n≤exp(E). Eventually ε_i≤1/2; there log(1−ε_i)≥−2ε_i, hence inf_n A_n>0 including the finitely many positive early factors. For each x, the relative h_0 operator norm ||h_{n+1}−h_n||_{h_0}≤ε_nB_n≤exp(E)ε_n by the quadratic-form order and self-adjoint spectral norm. This gives uniform Cauchy convergence in the h_0-relative norm when the hypotheses are global, so a continuous limit metric exists if h_n are continuous; no smoothness of the limit is implied. The limit is positive definite and uniformly comparable to h_0. Length and induced path distance compare by square-root constants as in SG-03. This precludes metric degeneracy under this summable perturbation regime; it does not imply dimension change or address nonsummable/singular regimes. Lean addition proves a variable Nat multiplier recurrence, not the infinite real product theorem.

#### Gate
This is complete as a scoped research deliverable only after relevant checks pass. Open physics or mathematical hypotheses and unformalized continuous arguments remain explicitly open; no evidence of a new physical dimension or traversable black hole is claimed.

Provenance: [original source note](https://github.com/ilakkmanoharan/lemmalib/blob/0b9c322363ddd72e93d35b0df08640f8b6c8bac3/research/spacetime-geometry-20261224/research/reviews/SG-09.md) (Git blob `bde5c6beba2c3ac21abf948a8c44dfc7ba8c57c9`); [public archive PR #24](https://github.com/ilakkmanoharan/lemmalib/pull/24).

### 3.10. SG-10 — Dimension stability under nonsingular metric changes

Research review — 2026-12-24. AI-assisted review; no independent human referee endorsement is asserted.

#### Reviewed derivation
A replacement of a smooth positive-definite metric does not change the smooth atlas or local coordinate dimension n. For two metrics with c d_h≤d_k≤C d_h, 0<c≤C<∞, each covering set satisfies c diam_h≤diam_k≤C diam_h, so for each s>0 the Hausdorff covering sums are comparable by c^s,C^s and the zero-measure thresholds agree (change diameter cutoffs by these constants). Therefore Hausdorff dimensions agree. On a compact smooth manifold, fixed smooth positive metrics admit uniform comparison by extreme eigenvalue bounds; on noncompact manifolds global constants need not exist, although local comparison applies. A singular limit is outside this argument (SG-11). The Lean coordinate-list count invariant is intentionally much weaker than a theorem about manifolds.

#### Gate
This is complete as a scoped research deliverable only after relevant checks pass. Open physics or mathematical hypotheses and unformalized continuous arguments remain explicitly open; no evidence of a new physical dimension or traversable black hole is claimed.

Provenance: [original source note](https://github.com/ilakkmanoharan/lemmalib/blob/0b9c322363ddd72e93d35b0df08640f8b6c8bac3/research/spacetime-geometry-20261224/research/reviews/SG-10.md) (Git blob `75a0955241491b1af433712100d7d47e9c2d7582`); [public archive PR #24](https://github.com/ilakkmanoharan/lemmalib/pull/24).

### 3.11. SG-11 — Singular dimension collapse versus smooth wrinkles

Research review — 2026-12-24. AI-assisted review; no independent human referee endorsement is asserted.

#### Reviewed GH bound
For compact connected smooth Riemannian B with intrinsic distance d_B (a point is permitted), let C_ε be a circle of radius ε. Product distance is sqrt(d_B²+d_C²). Map (b,c) to b. For any two points, 0≤d_product−d_B≤d_C≤πε by sqrt(a²+b²)≤a+b. The graph of projection is a correspondence with distortion ≤πε, so d_GH≤πε/2. Therefore X_ε→B as ε↓0. For every positive ε, the product is a smooth manifold of dimension dim B+1, while the limit has dim B. Hausdorff dimension equals smooth Riemannian manifold dimension; uniform metric comparison with a fixed reference fails because circle directions shrink to zero. This demonstrates collapse only under a singular family and says nothing about creating extra physical dimensions.

#### Gate
This is complete as a scoped research deliverable only after relevant checks pass. Open physics or mathematical hypotheses and unformalized continuous arguments remain explicitly open; no evidence of a new physical dimension or traversable black hole is claimed.

Provenance: [original source note](https://github.com/ilakkmanoharan/lemmalib/blob/0b9c322363ddd72e93d35b0df08640f8b6c8bac3/research/spacetime-geometry-20261224/research/reviews/SG-11.md) (Git blob `0897eeeb87eb10bc2d9e4574a6b2817abea3fcec`); [public archive PR #24](https://github.com/ilakkmanoharan/lemmalib/pull/24).

### 3.12. SG-12 — Scale-dependent spectral dimension of multiscale metric models

Research review — 2026-12-24. AI-assisted review; no independent human referee endorsement is asserted.

#### Controlled experiment and nonphysical baseline
Take the periodic rectangular product graph C_n×C_m with physical edge spacings L/n,W/m and positive combinatorial Laplacian scaled by spacing^-2 on each axis, counting measure, periodic boundary. Eigenvalues of one factor are 4(n/L)^2 sin²(πk/n); product eigenvalues add. P(t)=Tr exp(−tΔ)/(nm) and d_s(t)=2t (Σλe^{-tλ})/(Σe^{-tλ}); the product trace factorizes and the dimensions add. Calculate spectra directly, avoiding stochastic trace error. Compare L=64,W=4 at (n,m)=(128,16),(256,32),(512,64) to a square L=W=64 with equal resolution on both axes. At t=8 the rectangle yields 1.003969,1.000981,1.000245; square 2.007938,2.001961,2.000489. At t=4096 both tend to zero (finite graph). Window t=4,8,16 satisfies tolerance 0.03 for rectangular d_s=1 and 0.06 for square d_s=2. Vary short length W by eight seeded samples in [3,5] (seed 20261224), obtaining d_s(8) within 0.03 of one; this is parameter sensitivity, not a random-disorder graph control. Code: experiments/test_spectral.py; six tests passed locally. No rounding-based formal proof or uncertainty confidence interval is claimed: the experiment sums the known finite spectrum using binary floating point, and resolution/sensitivity bounds are finite tests. It demonstrates a dimensional crossover in a compactified product toy model, not fractal curvature, quantum-gravity dynamics, or new spacetime dimensions. The original broad hypothesis remains open; next isolate irregular geometry from compactification and compare matched random-conductance controls.

#### Gate
This is complete as a scoped research deliverable only after relevant checks pass. Open physics or mathematical hypotheses and unformalized continuous arguments remain explicitly open; no evidence of a new physical dimension or traversable black hole is claimed.

Provenance: [original source note](https://github.com/ilakkmanoharan/lemmalib/blob/0b9c322363ddd72e93d35b0df08640f8b6c8bac3/research/spacetime-geometry-20261224/research/reviews/SG-12.md) (Git blob `46cacfbd85b42ebb33c8efc16728b34ea4d3a904`); [public archive PR #24](https://github.com/ilakkmanoharan/lemmalib/pull/24).

### 3.13. SG-13 — Lensing, gravitational delay and geometry identifiability

Research review — 2026-12-24. AI-assisted review; no independent human referee endorsement is asserted.

#### Controlled inverse-problem counterexample
In thin-lens weak-field approximation the dimensionless Fermat potential is φ(θ,β)=|θ−β|²/2−ψ(θ), image points satisfy ∇φ=0, and delay differences are Δt=(D_Δt/c) Δφ, D_Δt=(1+z_l)D_l D_s/D_ls (angular-diameter distances). Mass-sheet transform ψ_s=sψ+(1−s)|θ|²/2, β_s=sβ, s>0. Substitution gives φ_s=sφ+s(s−1)|β|²/2, so stationary image locations unchanged and Δφ_s=sΔφ. If D_Δt is unknown, D'_Δt=D_Δt/s leaves Δt unchanged, establishing non-identifiability even with delays in this family. Conversely known D_Δt and a measured nonzero delay difference determine s within this fixed one-parameter family under noiseless model assumptions. Code uses one-dimensional point-mass ψ=b² ln|θ| with analytic roots θ=(β±sqrt(β²+4b²))/2; s∈{0.5,0.8,1}, several sources. Tests certify numerical equality within declared tolerance, not physical inference. Independent external convergence/mass or cosmology data may break this specific degeneracy, but not general uniqueness or topology. Three local tests passed. Broad inference hypothesis remains open.

#### Gate
This is complete as a scoped research deliverable only after relevant checks pass. Open physics or mathematical hypotheses and unformalized continuous arguments remain explicitly open; no evidence of a new physical dimension or traversable black hole is claimed.

Provenance: [original source note](https://github.com/ilakkmanoharan/lemmalib/blob/0b9c322363ddd72e93d35b0df08640f8b6c8bac3/research/spacetime-geometry-20261224/research/reviews/SG-13.md) (Git blob `d0342ecc75bfae63f5ca67c355f432fc91c73a90`); [public archive PR #24](https://github.com/ilakkmanoharan/lemmalib/pull/24).

### 3.14. SG-14 — Cosmological proper distance and slice dependence

Research review — 2026-12-24. AI-assisted review; no independent human referee endorsement is asserted.

#### Reviewed derivation
In spatially flat FLRW, ds²=−c²dt²+a(t)² d x·d x with a(t)>0. At fixed cosmic time, all path lengths equal a(t) times Euclidean lengths; for fixed comoving endpoints x,y in R³ their minimum is straight-line a(t)χ, χ=||x−y||. If a is differentiable then Ḋ=a'χ=(a'/a)D=HD. For curved spatial FLRW use the comoving geodesic distance of the normalized constant-curvature spatial metric instead. For a radial null ray in the flat model dχ=±c dt/a(t); for source at comoving distance χ, angular diameter distance is a(t_em)χ and luminosity distance is (1+z)^2D_A when photon conservation and metric light propagation apply. Radar time and arrival time are other observables; all should not be identified with the snapshot proper distance. No implication that bound local systems participate in expansion.

#### Gate
This is complete as a scoped research deliverable only after relevant checks pass. Open physics or mathematical hypotheses and unformalized continuous arguments remain explicitly open; no evidence of a new physical dimension or traversable black hole is claimed.

Provenance: [original source note](https://github.com/ilakkmanoharan/lemmalib/blob/0b9c322363ddd72e93d35b0df08640f8b6c8bac3/research/spacetime-geometry-20261224/research/reviews/SG-14.md) (Git blob `2ad8cc8c01d6a5df2227a6f443b2a683b63f9f8a`); [public archive PR #24](https://github.com/ilakkmanoharan/lemmalib/pull/24).

### 3.15. SG-15 — Wrinkle arc-length experiment and reproducible tests

Research review — 2026-12-24. AI-assisted review; no independent human referee endorsement is asserted.

#### Reviewed numerical model
The implementation is composite trapezoid quadrature of a positive continuous smooth integrand on [0,D] with D≥0, λ>0, N≥1. The finite sample weights sum to D; each sample lies between 1 and sqrt(1+a²), so exact arithmetic respects analytic length bounds (floating roundoff is possible at endpoints). Resolution doubling gives a practical convergence check, not a rigorous quadrature enclosure. Added tests will compare the explicit SG-02 small-slope remainder for full periods, negative amplitudes, and zero span. For a noninteger period D the approximation formula with mean cos²=1/2 must not be used. Scope remains Euclidean cross-section, not a GR solver.

#### Gate
This is complete as a scoped research deliverable only after relevant checks pass. Open physics or mathematical hypotheses and unformalized continuous arguments remain explicitly open; no evidence of a new physical dimension or traversable black hole is claimed.

Provenance: [original source note](https://github.com/ilakkmanoharan/lemmalib/blob/0b9c322363ddd72e93d35b0df08640f8b6c8bac3/research/spacetime-geometry-20261224/research/reviews/SG-15.md) (Git blob `8f32371618193bcdefbc13fdc9958e7e98bc5629`); [public archive PR #24](https://github.com/ilakkmanoharan/lemmalib/pull/24).

## 4. Formal verification and research limits

The following existing Lean source files belong to the public archive. Presence of these files does not establish a successful fresh run. Review each theorem's precise statement, the pinned toolchain and recorded axioms; where the source note reports a finite certificate, it is not a proof of the corresponding real analysis or Lorentzian assertion.

- [SG01_Projection.lean](https://github.com/ilakkmanoharan/lemmalib/blob/0b9c322363ddd72e93d35b0df08640f8b6c8bac3/research/spacetime-geometry-20261224/LeanProofs/SG01_Projection.lean)
- [SG03_MetricComparison.lean](https://github.com/ilakkmanoharan/lemmalib/blob/0b9c322363ddd72e93d35b0df08640f8b6c8bac3/research/spacetime-geometry-20261224/LeanProofs/SG03_MetricComparison.lean)
- [SG04_Horizon.lean](https://github.com/ilakkmanoharan/lemmalib/blob/0b9c322363ddd72e93d35b0df08640f8b6c8bac3/research/spacetime-geometry-20261224/LeanProofs/SG04_Horizon.lean)
- [SG05_Throat.lean](https://github.com/ilakkmanoharan/lemmalib/blob/0b9c322363ddd72e93d35b0df08640f8b6c8bac3/research/spacetime-geometry-20261224/LeanProofs/SG05_Throat.lean)
- [SG06_CausalReach.lean](https://github.com/ilakkmanoharan/lemmalib/blob/0b9c322363ddd72e93d35b0df08640f8b6c8bac3/research/spacetime-geometry-20261224/LeanProofs/SG06_CausalReach.lean)
- [SG08_Flareout.lean](https://github.com/ilakkmanoharan/lemmalib/blob/0b9c322363ddd72e93d35b0df08640f8b6c8bac3/research/spacetime-geometry-20261224/LeanProofs/SG08_Flareout.lean)
- [SG09_RecursiveDistortion.lean](https://github.com/ilakkmanoharan/lemmalib/blob/0b9c322363ddd72e93d35b0df08640f8b6c8bac3/research/spacetime-geometry-20261224/LeanProofs/SG09_RecursiveDistortion.lean)
- [SG10_Dimension.lean](https://github.com/ilakkmanoharan/lemmalib/blob/0b9c322363ddd72e93d35b0df08640f8b6c8bac3/research/spacetime-geometry-20261224/LeanProofs/SG10_Dimension.lean)

Existing archive audit: [COMPLETION_AUDIT.md](https://github.com/ilakkmanoharan/lemmalib/blob/0b9c322363ddd72e93d35b0df08640f8b6c8bac3/research/spacetime-geometry-20261224/COMPLETION_AUDIT.md) (blob `524ac50e935a819562837a92d10e43958abdf6e3`).

## 5. Next mathematical objectives

1. Formalize continuous path length and infimum comparison, and the real summable metric-limit estimates.
2. Formalize the Lorentzian causal argument in an adequate manifold library, independent of the finite reachability lemmas.
3. Formalize smooth warped-product curvature and the null-energy contraction under explicitly stated geometric assumptions.
4. Develop a resolution-controlled diffusion experiment with predeclared windows and matched controls.
5. Establish identifiability under complete physical forward models and independent observables.

## 6. Publication and provenance

This source is a retrospective companion manuscript assembled from the public archive [LemmaLib PR #24](https://github.com/ilakkmanoharan/lemmalib/pull/24); no new DOI, journal acceptance, independent reproduction or original upstream acceptance is claimed. The paper is organized to cover every named research item while avoiding redundant republication of the archived notes. Individual source records remain canonical. External publication eligibility, author review and licensing must be confirmed before a new venue deposit. CI evidence belongs to its original checked commit.
