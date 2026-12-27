# Recursive Metric Refinement, Curvature and Spectral Dimension: Eleven Mathematical Reductions and Control Experiments

**Ilakkuvaselvi Manoharan**  
Independent Researcher · ORCID [0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416)  
27 December 2026 · archival companion research manuscript, version 1 · AI-assisted compilation and mathematical exposition · independent review pending.

## Abstract

We develop a coherent comparison of subdivision-invariant graph distances, summable metric tails, snowflake metrics, singular product collapse, diffusion-based effective dimension, multiscale conformal curvature, Lorentzian causal invariance, and lensing identifiability. The main contrast is between controlled length-metric convergence and uncontrolled curvature: a uniformly convergent conformal factor can preserve distance comparability while Gaussian curvature diverges. Finite gasket experiments and Lean certificate sources are included as existing evidence. No claim is made that actual spacetime is fractal or that these models solve Einstein's equations.

## 1. Research questions and objectives

1. Characterize graph subdivision invariance and real metric tail budgets (RS-01–02).
2. Separate topology, Hausdorff, volume and spectral dimension, with explicit finite diffusion controls (RS-03–05).
3. Exhibit distance-convergent but curvature-divergent metrics, and isolate conformal causal invariance (RS-06–08).
4. Quantify singular collapse and demonstrate lensing nonidentifiability; set falsifiable research gates (RS-09–11).

## 2. Logical dependencies, method and scope

RS-01 provides exact finite refinement invariance; RS-02 extends the comparison idea to uniform log length-element budgets on a common manifold. The snowflake example RS-03 changes Hausdorff dimension without changing topology, but violates length-metric structure. RS-06 distinguishes metric convergence from curvature control. RS-07–08 show why changing a positive conformal factor cannot establish changes in causal reachability on a fixed time-oriented manifold and completion. RS-09 is a singular-limit contrast; RS-10 and RS-11 require observable identifiability and independently checked physical models.

Each numbered result below is reconstructed **only from the previously archived, exact-matching research notes**. The source was checked against its public LemmaLib counterpart; no new empirical run or Lean kernel verification is claimed. Mathematical arguments are scoped to their hypotheses. The original notes' explicit proof limitations and numerical status are retained. Standard mathematical and physical propositions are not claimed as original discoveries.

## 3. Detailed results, reductions and outstanding hypotheses

### 3.1. RS-01 — Recursive graph refinement and coarse-distance invariants

**Recursive Spacetime Curvature and Spectral Dimension**

Classification: Analytical reduction + executable certificate. Dependencies: SG-03, SG-09. Prepared 2026-12-24; AI-assisted, independent expert review pending.

#### Model and theorem
Fix a finite connected weighted graph G with strictly positive edge lengths. Replace each edge e=(u,v) by a finite chain of positive lengths whose sum equals its original length; internal chain vertices must be new and degree two. For old vertices, the refined shortest-path distance equals the original distance. Every old walk lifts with equal cost, giving the upper inequality. Any refined shortest walk between old vertices is simple (positive weights); whenever it enters a new internal vertex it must exit the full chain, so contracting each chain gives an old walk of equal cost. If a chain total differs by a factor in [a,b], a>0, the same argument gives a*d_G ≤ d_ref ≤ b*d_G. New cross-links violate the hypothesis and can produce shortcuts.
#### Reproduction
The exact rational Dijkstra suite tests preservation across recursive subdivision, a bounded nonuniform perturbation, and a shortcut counterexample. This is a graph model, not spacetime curvature. A continuous extension must control identification of points and the curve family.
#### Acceptance and future work
Verify tests and review the contraction proof; then formalize weighted walks, infima and the subdivision correspondence in Mathlib.

Artifact: [experiments/test_rs01_refinement.py](https://github.com/ilakkmanoharan/lemmalib/blob/bf1e86fe37e90f3b4b0504c754ae2a0ef647ee09/research/recursive-spacetime-20261224/experiments/test_rs01_refinement.py). Run `python -m unittest discover -s experiments -p 'test_rs*.py' -v`. Local tests passed.

Provenance: [original source note](https://github.com/ilakkmanoharan/lemmalib/blob/bf1e86fe37e90f3b4b0504c754ae2a0ef647ee09/research/recursive-spacetime-20261224/research/recursive-spacetime/RS-01.md) (Git blob `f9e59db8587b8cfc9e55026c9a6bc91ee2eb9a67`); [public archive PR #25](https://github.com/ilakkmanoharan/lemmalib/pull/25).

### 3.2. RS-02 — Summable metric perturbations and a nondegenerate limit

**Recursive Spacetime Curvature and Spectral Dimension**

Classification: Analytical reduction + Lean certificate. Dependencies: SG-09; RS-01 conceptual. Prepared 2026-12-24; AI-assisted, independent expert review pending.

#### Theorem
On a common connected manifold let g_n be positive definite and write h_n=distance(g_n). If |log of the length-element ratio| is bounded at each step by a_n ≥ 0 (uniformly in point and tangent direction) then exp(-a_n) h_n ≤ h_(n+1) ≤ exp(a_n) h_n. If Σ a_n=A<∞, iteration gives exp(-A) h_0 ≤ h_n ≤ exp(A) h_0 and for m>n,
exp(-Σ_(k=n)^(m-1) a_k) h_n ≤ h_m ≤ exp(Σ_(k=n)^(m-1) a_k) h_n.
Consequently h_n(x,y) converges for every pair; convergence is uniform on sets of bounded h_0-diameter. The limit separates points, inherits symmetry and the triangle inequality, and is bi-Lipschitz to h_0. No topological or Hausdorff dimension change occurs if h_0 has finite Hausdorff dimension. This alone does not show a smooth metric tensor or convergence of curvature.
#### Lean scope
The certificate proves a distinct additive finite telescoping budget in both directions for natural-valued sequences. It is a finite relative of the logarithmic estimate, not a formal proof of exponentials, metric limits or dimension.
#### Acceptance
Compile with the pinned Lean; check axioms; later port the real-valued logarithmic tail and uniform metric convergence into Mathlib.

Artifact: [LeanProofs/RS02_TailBudget.lean](https://github.com/ilakkmanoharan/lemmalib/blob/bf1e86fe37e90f3b4b0504c754ae2a0ef647ee09/research/recursive-spacetime-20261224/LeanProofs/RS02_TailBudget.lean). Run `bash scripts/check-lean.sh`. Lean status must be established by successful CI, not by the presence of a source file.

Provenance: [original source note](https://github.com/ilakkmanoharan/lemmalib/blob/bf1e86fe37e90f3b4b0504c754ae2a0ef647ee09/research/recursive-spacetime-20261224/research/recursive-spacetime/RS-02.md) (Git blob `92b5f6b58c83b4cb4664a5ae92938c4486afd505`); [public archive PR #25](https://github.com/ilakkmanoharan/lemmalib/pull/25).

### 3.3. RS-03 — Snowflake metric: same topology, different Hausdorff dimension

**Recursive Spacetime Curvature and Spectral Dimension**

Classification: Analytical theorem + exact covering experiment. Dependencies: SG-10; RS-02. Prepared 2026-12-24; AI-assisted, independent expert review pending.

#### Theorem and boundary
For metric space (X,d), 0<α<1, define d_α=d^α. Subadditivity (a+b)^α≤a^α+b^α yields the triangle inequality; balls satisfy B_(d_α)(x,r)=B_d(x,r^(1/α)). Thus topologies and topological dimensions agree. For every set U, diam_(d_α) U=(diam_d U)^α; the definition via δ-covers gives H^s_(d_α)(X)=H^(αs)_d(X) using the same diameter-power convention, hence dim_H(X,d_α)=dim_H(X,d)/α. Example [0,1], d=|x-y|, α=1/2: topological dimension 1, Hausdorff dimension 2. The same interval can therefore have distinct Hausdorff and topological dimensions. It is not a Riemannian length metric: any continuous curve from 0 to 1 has unbounded length by choosing successive first-hit times of j/m, giving length ≥m^(1-α). This is not an extra physical dimension or new theorem.
#### Exact experiment
At dyadic resolution m=2^k, cover with m equal intervals, each Euclidean diameter 1/m. At α=1/2 the exact squared-diameter content is m*(1/m)=1; the first-power content diverges on square resolutions. Check the exponent using rational values, not empirical proof.
#### Acceptance
Check the proof and exact covering computations. Existing Mathlib snowflaking API: https://leanprover-community.github.io/mathlib4_docs/Mathlib/Topology/MetricSpace/Snowflaking.html ; inspect existing lemmas before proposing an upstream change.

Artifact: [experiments/test_rs03_snowflake.py](https://github.com/ilakkmanoharan/lemmalib/blob/bf1e86fe37e90f3b4b0504c754ae2a0ef647ee09/research/recursive-spacetime-20261224/experiments/test_rs03_snowflake.py). Run `python -m unittest discover -s experiments -p 'test_rs*.py' -v`. Local tests passed.

Provenance: [original source note](https://github.com/ilakkmanoharan/lemmalib/blob/bf1e86fe37e90f3b4b0504c754ae2a0ef647ee09/research/recursive-spacetime-20261224/research/recursive-spacetime/RS-03.md) (Git blob `9ca6f7ef82bcc24f81d53d864bf161fe32684b26`); [public archive PR #25](https://github.com/ilakkmanoharan/lemmalib/pull/25).

### 3.4. RS-04 — Separate Hausdorff, volume-growth and spectral dimension

**Recursive Spacetime Curvature and Spectral Dimension**

Classification: Definitions + falsifiable hypothesis. Dependencies: RS-03. Prepared 2026-12-24; AI-assisted, independent expert review pending.

#### Definitions (not interchangeable)
Hausdorff dimension is a small-scale diameter-cover exponent; topological dimension is invariant under homeomorphism. For a metric-measure space with measure μ, local volume exponent is d_V(r)=d log μ(B(x,r))/d log r when defined. For heat trace P(t) (normalized per vertex in a finite graph), effective spectral dimension is d_s(t)=-2 d log P/d log t. A finite graph has Hausdorff dimension zero in its usual discrete metric, even when finite-scale growth and heat exponents are nonzero. A positive slope in a finite scale window is not the limiting Hausdorff dimension.
#### Hypothesis and falsifier
For a specified sequence of self-similar metric-measure approximants with time renormalization and a fixed reference Laplacian, a stable noninteger diffusion exponent can persist as resolution grows. Reject any apparent plateau if the matched scale window shrinks with refinement, a regular control has the same feature, or boundary/saturation effects explain it. Pre-register time windows and tolerances, include uncertainty and log-periodic corrections. No physical conclusion from graph data alone.
#### Acceptance
Document the definitions, normalization, scaling regime and controls before interpreting RS-05. Future work: prove heat-kernel scaling with a specified continuum operator and measure. Reference: Kigami, Measurable Riemannian geometry on the Sierpinski gasket, https://www-an.acs.i.kyoto-u.ac.jp/~kigami/kmsg.pdf

No executable proof supplied for this item.

Provenance: [original source note](https://github.com/ilakkmanoharan/lemmalib/blob/bf1e86fe37e90f3b4b0504c754ae2a0ef647ee09/research/recursive-spacetime-20261224/research/recursive-spacetime/RS-04.md) (Git blob `eed12ed743d5ce33821e5abba3bf777d1f55236e`); [public archive PR #25](https://github.com/ilakkmanoharan/lemmalib/pull/25).

### 3.5. RS-05 — Sierpinski gasket recursive diffusion experiment

**Recursive Spacetime Curvature and Spectral Dimension**

Classification: Exact finite walk experiment. Dependencies: RS-04. Prepared 2026-12-24; AI-assisted, independent expert review pending.

#### Construction
At level zero use the triangle with vertices (0,0),(1,0),(0,1). Level n+1 is the union of three translated copies of level n (offsets (0,0),(2^n,0),(0,2^n)), with shared vertices identified. Expected vertices (3^(n+1)+3)/2 and edges 3^(n+1). Graph adjacency is undirected; choose P=I-L/8 (integer walk weights 1 on edges, 8-deg on self-loops), symmetric stochastic, positive eigenvalues or zero. Compute normalized trace(P^t) exactly by independent source walk counts divided by N*8^t. Flat periodic square lattice is a control using the same walk generator. For dyadic t define the finite-window estimate -2 log(P(2t)/P(t))/log 2.
#### Protocol
Test exact vertex/edge counts, stochastic symmetry, return trace at t=0 and t=1, monotonic trace, and repeatability. Report levels 2,3,4 at t=4,8,16,32; include square control. Compare to the known gasket continuum reference d_s=2log(3)/log(5), not a target to force-fit. Discrete step counts are not continuum time; a genuine limit requires time rescaling and a growing intermediate window. See Kigami: https://www-an.acs.i.kyoto-u.ac.jp/~kigami/kmsg.pdf.
#### Acceptance
Pass deterministic standard-library tests; report actual slopes without selecting only favorable windows. A plateau or physical fractal spacetime remains unproved.

#### Local run (2026-12-24)
Exact return-trace slopes for windows [4,8], [8,16], [16,32]:
- n=2 (15 vertices), gasket 1.180235, 1.045558, 0.913781; square (16) 1.798984, 0.906126, 0.112513.
- n=3 (42), gasket 1.278151, 1.212866, 1.167644; square (36) 2.060852, 1.882730, 1.040364.
- n=4 (123), gasket 1.323274, 1.295315, 1.293171; square (121) 2.065215, 2.032294, 1.997873.
Reference continuum exponent 2log(3)/log(5)≈1.3652. The largest level approaches but does not establish a stable limiting exponent. Controls are approximately size-matched; finite size effects visible at smaller levels.


Artifact: [experiments/test_rs05_gasket_diffusion.py](https://github.com/ilakkmanoharan/lemmalib/blob/bf1e86fe37e90f3b4b0504c754ae2a0ef647ee09/research/recursive-spacetime-20261224/experiments/test_rs05_gasket_diffusion.py). Run `python -m unittest discover -s experiments -p 'test_rs*.py' -v`. Local tests passed.

Provenance: [original source note](https://github.com/ilakkmanoharan/lemmalib/blob/bf1e86fe37e90f3b4b0504c754ae2a0ef647ee09/research/recursive-spacetime-20261224/research/recursive-spacetime/RS-05.md) (Git blob `6e0d22ecc3b914df0386849821545a1b822d81c3`); [public archive PR #25](https://github.com/ilakkmanoharan/lemmalib/pull/25).

### 3.6. RS-06 — Multiscale conformal curvature with controlled distances

**Recursive Spacetime Curvature and Spectral Dimension**

Classification: Analytical theorem + numerical experiment. Dependencies: RS-02. Prepared 2026-12-24; AI-assisted, independent expert review pending.

#### Constructive example
On R², set u_n(x)=Σ_(k=1)^n 2^(-k) cos(2π·2^k x), g_n=e^(2u_n)(dx²+dy²). |u_n|≤1, so e^(-1)d_E≤d_n≤e d_E. Uniform convergence of u_n implies a bi-Lipschitz length metric limit on the same plane. On endpoints (0,0),(1,0), d_n equals ∫_0^1 exp(u_n(x)) dx: the lower bound follows by integrating e^u |dx| along any piecewise smooth path and the straight x-axis attains it. At x=0 K_n=-e^(-2u_n)u_n''=(2π)²e^(-2u_n(0)) Σ 2^k, which diverges even while distances remain bounded. Hence uniform length-metric control need not imply bounded curvature. More wrinkles need not produce a topological dimension change.
#### Experiment
Compute midpoint quadrature at resolutions chosen to resolve the highest frequency; check bound, convergence under refinement, and analytic curvature growth. This is a spatial conformal model, not a solution of Einstein's equations. Curvature formula reference: https://mtaylor.web.unc.edu/wp-content/uploads/sites/16915/2018/04/appendc.pdf.
#### Acceptance
Check differentiation, path proof, and quadrature sensitivity; future work: Einstein constraint equations and stress-energy admissibility for a Lorentzian extension.

#### Local run (2026-12-24)
Computed d_n and K_n(0):
- n=1: 1.063483371, 29.046596
- n=2: 1.088206926, 52.852954
- n=4: 1.095286013, 181.626343
- n=6: 1.095642157, 694.565201
- n=8: 1.095663358, 2746.210825
Distance saturates while curvature grows; analytic divergence follows from the exact formula, not from the finite numerical sequence.


Artifact: [experiments/test_rs06_conformal_curvature.py](https://github.com/ilakkmanoharan/lemmalib/blob/bf1e86fe37e90f3b4b0504c754ae2a0ef647ee09/research/recursive-spacetime-20261224/experiments/test_rs06_conformal_curvature.py). Run `python -m unittest discover -s experiments -p 'test_rs*.py' -v`. Local tests passed.

Provenance: [original source note](https://github.com/ilakkmanoharan/lemmalib/blob/bf1e86fe37e90f3b4b0504c754ae2a0ef647ee09/research/recursive-spacetime-20261224/research/recursive-spacetime/RS-06.md) (Git blob `249700b53be8a26c4d37e0a2e62c41fa7beca470`); [public archive PR #25](https://github.com/ilakkmanoharan/lemmalib/pull/25).

### 3.7. RS-07 — Conformal causal invariance and directed reachability

**Recursive Spacetime Curvature and Spectral Dimension**

Classification: Analytical theorem + Lean certificate. Dependencies: SG-06; RS-06. Prepared 2026-12-24; AI-assisted, independent expert review pending.

#### Theorem
Let (M,g) be time-oriented Lorentzian and Ω:M→(0,∞) smooth. For g'=Ω²g the sign of g'(v,v) equals that of g(v,v), with the same chosen time orientation. Causal and timelike curve classes agree and thus the relations J± and I± on the same manifold agree. Affine parameters, proper time and metric distances need not agree. A global event horizon relative to an actual future infinity requires compatible conformal completions; causal relation invariance by itself does not establish that boundary.
#### Lean scope
Define a generic inductive reachability relation. Inclusion of one step relation in another implies reachability inclusion; pointwise equivalence implies reachability equivalence. The certificate does not define Lorentzian metrics. Reference: https://cosmo.nyu.edu/yacine/teaching/GR_2018/lectures/lecture23.pdf.
#### Acceptance
Compile and check axiom output; formalize smooth positive conformal rescaling in a genuine Lorentzian theory in future.

Artifact: [LeanProofs/RS07_RelationalInvariance.lean](https://github.com/ilakkmanoharan/lemmalib/blob/bf1e86fe37e90f3b4b0504c754ae2a0ef647ee09/research/recursive-spacetime-20261224/LeanProofs/RS07_RelationalInvariance.lean). Run `bash scripts/check-lean.sh`. Lean status must be established by successful CI, not by the presence of a source file.

Provenance: [original source note](https://github.com/ilakkmanoharan/lemmalib/blob/bf1e86fe37e90f3b4b0504c754ae2a0ef647ee09/research/recursive-spacetime-20261224/research/recursive-spacetime/RS-07.md) (Git blob `1b48fac1186435d6f4c7396f7c7a8a5c04c10a40`); [public archive PR #25](https://github.com/ilakkmanoharan/lemmalib/pull/25).

### 3.8. RS-08 — Horizon changes require more than conformal wrinkles

**Recursive Spacetime Curvature and Spectral Dimension**

Classification: Analytical obstruction + finite graph counterexample. Dependencies: SG-04, SG-06; RS-07. Prepared 2026-12-24; AI-assisted, independent expert review pending.

#### Reduction
In an asymptotically flat spacetime a black-hole region relative to future null infinity is M\J^-(ℐ⁺), with horizon its boundary (subject to usual completion hypotheses). To alter causal reachability while holding the manifold and time orientation fixed one must alter causal cones, or alter global domain/boundary conditions; a positive conformal factor alone does not do so on the same M. A finite directed graph with designated escape set E models the predicate “has a path to E.” If directed edges are added, escape reachability can only increase, so the no-escape set can only shrink. Undirected distance, edge weight and directed reachability are distinct.
#### Experiment
Perform reverse reachability from E and compare a baseline with scaled weights (same adjacency), then add an edge to the escape set, then remove one. A graph cut is not an event horizon.
#### Acceptance
Use exact graph reachability tests; articulate physical constraints and conformal-completion assumptions before any prediction.

Artifact: [experiments/test_rs08_causal_escape.py](https://github.com/ilakkmanoharan/lemmalib/blob/bf1e86fe37e90f3b4b0504c754ae2a0ef647ee09/research/recursive-spacetime-20261224/experiments/test_rs08_causal_escape.py). Run `python -m unittest discover -s experiments -p 'test_rs*.py' -v`. Local tests passed.

Provenance: [original source note](https://github.com/ilakkmanoharan/lemmalib/blob/bf1e86fe37e90f3b4b0504c754ae2a0ef647ee09/research/recursive-spacetime-20261224/research/recursive-spacetime/RS-08.md) (Git blob `8147db91e87ab86ea19e1d4ae39d896521024575`); [public archive PR #25](https://github.com/ilakkmanoharan/lemmalib/pull/25).

### 3.9. RS-09 — Singular collapse of a compact product and its GH bound

**Recursive Spacetime Curvature and Spectral Dimension**

Classification: Analytical theorem + Lean certificate. Dependencies: SG-11; RS-02. Prepared 2026-12-24; AI-assisted, independent expert review pending.

#### Theorem
Let compact nonempty metric spaces X,Y, with product metric d_ε((x,y),(x',y'))=d_X(x,x')+ε d_Y(y,y'), ε>0. Product topology is fixed for every ε>0. Correspondence ((x,y),x) has distortion exactly ε diam(Y); therefore d_GH(X×Y,X)≤ε diam(Y)/2. In particular [0,1]×[0,1] with this shrinking L1 metric has topological/Hausdorff dimension 2 for every ε>0 but converges in GH distance to [0,1], dimension 1. The lower bi-Lipschitz constant tends to zero, so RS-02 does not apply. This is singular metric collapse, not physical dimension generation.
#### Lean scope
Prove integer-scaled L1 product distance decomposition and uniform distortion bound for nonnegative coordinate contributions. Continuous GH theory and dimension remain analytical. Reference for correspondence bound: https://staff.utia.cas.cz/swart/lecture_notes/Brown22_05_12.pdf (section 3.3).
#### Acceptance
Compile, review the correspondence and its two surjective projections, and separate topology of approximants from topology of limit.

Artifact: [LeanProofs/RS09_ProductDistortion.lean](https://github.com/ilakkmanoharan/lemmalib/blob/bf1e86fe37e90f3b4b0504c754ae2a0ef647ee09/research/recursive-spacetime-20261224/LeanProofs/RS09_ProductDistortion.lean). Run `bash scripts/check-lean.sh`. Lean status must be established by successful CI, not by the presence of a source file.

Provenance: [original source note](https://github.com/ilakkmanoharan/lemmalib/blob/bf1e86fe37e90f3b4b0504c754ae2a0ef647ee09/research/recursive-spacetime-20261224/research/recursive-spacetime/RS-09.md) (Git blob `a8325a0e72e3fa2972f67160761157594fdb454c`); [public archive PR #25](https://github.com/ilakkmanoharan/lemmalib/pull/25).

### 3.10. RS-10 — Lensing: multiscale perturbations versus mass-sheet degeneracy

**Recursive Spacetime Curvature and Spectral Dimension**

Classification: Analytical reduction + exact rational tests. Dependencies: SG-13; RS-06. Prepared 2026-12-24; AI-assisted, independent expert review pending.

#### Null hypothesis
Under the single-plane thin-lens equation β=θ−α(θ), transform α_λ(θ)=λ α(θ)+(1−λ)θ and β_λ=λβ for λ>0. Image positions are unchanged. The lens potential transforms ψ_λ=λψ+(1−λ)|θ|²/2, and Fermat-potential differences between images scale by λ because the extra β-dependent term cancels. Thus time delay alone cannot break the degeneracy if the time-delay distance is unknown. This is established lens theory, not novelty; see Schneider & Sluse https://arxiv.org/abs/1306.0901 and Schneider https://arxiv.org/abs/1409.0015.
#### Experiment
Use an exact rational 1D toy lens with polynomial deflection and known image roots, compare source positions and Fermat differences before/after mass-sheet transformation. Tests use Fraction, no observational claims. Proposed physical multiscale signals must be projected against mass-sheet and external convergence nuisance directions.
#### Acceptance
Recover exact identities and construct an identifiability protocol with independent distances, kinematics or multiple observables. A physical signature requires an independently valid mass/metric model.

Artifact: [experiments/test_rs10_lens_degeneracy.py](https://github.com/ilakkmanoharan/lemmalib/blob/bf1e86fe37e90f3b4b0504c754ae2a0ef647ee09/research/recursive-spacetime-20261224/experiments/test_rs10_lens_degeneracy.py). Run `python -m unittest discover -s experiments -p 'test_rs*.py' -v`. Local tests passed.

Provenance: [original source note](https://github.com/ilakkmanoharan/lemmalib/blob/bf1e86fe37e90f3b4b0504c754ae2a0ef647ee09/research/recursive-spacetime-20261224/research/recursive-spacetime/RS-10.md) (Git blob `d1c4f3a8fb3111de8418113a69c86a19e4344c12`); [public archive PR #25](https://github.com/ilakkmanoharan/lemmalib/pull/25).

### 3.11. RS-11 — Falsification protocol and research roadmap

**Recursive Spacetime Curvature and Spectral Dimension**

Classification: Research program / open hypotheses. Dependencies: RS-01–RS-10. Prepared 2026-12-24; AI-assisted, independent expert review pending.

#### Central question
Can recursive spacetime geometry alter observable distance, causal connectivity and effective dimensionality without changing underlying topological dimension?
#### Classification
Distance: YES in mathematical models, even with fixed topology (RS-02/06). Hausdorff dimension: YES for snowflaked metrics of the same topology, but those are not ordinary length metrics (RS-03). Spectral dimension: finite diffusion models have scale-dependent estimates; continuum scaling and physical relevance remain open (RS-04/05). Causal connectivity: NO for positive conformal rescaling on the same time-oriented manifold (RS-07); changing cones or global structure is necessary (RS-08). Dimension collapse: possible at singular limits (RS-09), not a smooth dimension change. Lensing: a proposed multiscale signature must break observational degeneracies (RS-10).
#### Gates
G1 mathematical: prove convergence and topology, verify assumptions and formalize continuous statements in a pinned Mathlib project; no placeholders. G2 physics: specify Lorentzian model, stress-energy, Einstein constraints, regularity, energy assumptions and asymptotics; no black-hole claim without a global causal boundary. G3 computational: resolution scaling, matched geometry controls, predeclared time windows, deterministic seeds, numerical error bounds and null cases. G4 observables: forward model with units and nuisance parameters, simulation-based calibration, out-of-sample checks, rank/degeneracy analysis and comparison with conventional models; reject if effects disappear or are unidentifiable. G5 review: human independent mathematical and physical review before external submission; avoid claiming novelty of standard results.
#### Deliverables
Maintain all PRs as separate tracker tasks; cite each checked artifact. Future candidate: use a fixed-topology family of physically admissible multiscale Lorentzian geometries and isolate nonconformal perturbations. Study whether they change causal paths without topological change and whether diffusion exponents survive a continuum limit. This is an open research program, not a theorem about the actual universe.

No executable proof supplied for this item.

Provenance: [original source note](https://github.com/ilakkmanoharan/lemmalib/blob/bf1e86fe37e90f3b4b0504c754ae2a0ef647ee09/research/recursive-spacetime-20261224/research/recursive-spacetime/RS-11.md) (Git blob `97509104363e336a97ada54ebfb701aba8ac5d2a`); [public archive PR #25](https://github.com/ilakkmanoharan/lemmalib/pull/25).

## 4. Formal verification and research limits

The following existing Lean source files belong to the public archive. Presence of these files does not establish a successful fresh run. Review each theorem's precise statement, the pinned toolchain and recorded axioms; where the source note reports a finite certificate, it is not a proof of the corresponding real analysis or Lorentzian assertion.

- [RS02_TailBudget.lean](https://github.com/ilakkmanoharan/lemmalib/blob/bf1e86fe37e90f3b4b0504c754ae2a0ef647ee09/research/recursive-spacetime-20261224/LeanProofs/RS02_TailBudget.lean)
- [RS07_RelationalInvariance.lean](https://github.com/ilakkmanoharan/lemmalib/blob/bf1e86fe37e90f3b4b0504c754ae2a0ef647ee09/research/recursive-spacetime-20261224/LeanProofs/RS07_RelationalInvariance.lean)
- [RS09_ProductDistortion.lean](https://github.com/ilakkmanoharan/lemmalib/blob/bf1e86fe37e90f3b4b0504c754ae2a0ef647ee09/research/recursive-spacetime-20261224/LeanProofs/RS09_ProductDistortion.lean)

## 5. Next mathematical objectives

1. Formalize weighted graph subdivision and real-valued metric convergence, including the uniform-tail bound.
2. Formalize snowflake Hausdorff scaling and the Gromov–Hausdorff correspondence bound using appropriate mathematical libraries.
3. Prove continuum diffusion scaling on a precisely specified limit operator and measure, beyond finite-window data.
4. Control differentiated metric convergence, curvature and Einstein constraints separately.
5. Analyze genuinely nonconformal Lorentzian perturbations and compatible asymptotic conditions, followed by identifiable observational tests.

## 6. Publication and provenance

This source is a retrospective companion manuscript assembled from the public archive [LemmaLib PR #25](https://github.com/ilakkmanoharan/lemmalib/pull/25); no new DOI, journal acceptance, independent reproduction or original upstream acceptance is claimed. The paper is organized to cover every named research item while avoiding redundant republication of the archived notes. Individual source records remain canonical. External publication eligibility, author review and licensing must be confirmed before a new venue deposit. CI evidence belongs to its original checked commit.
