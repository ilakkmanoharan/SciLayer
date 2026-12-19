# The Universe as Computation

## An Information–Geometric Framework for Quantum Matter, Gravity, and Biological Form

**Ilakkuvaselvi Manoharan**  
Independent Researcher, Naperville, Illinois, USA  
ORCID: [0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416)  
**Version 2 — expanded preprint, December 19, 2026**

[Version 1 on SciLayer](https://sci-layer.vercel.app/articles/universe-as-computation) (initial conceptual manuscript, December 16, 2026). This revision preserves the original proposal and expands its mathematical research program into 112 individually reviewable UAC modules. The original paper is not superseded as evidence of what was previously proved.

**Status:** Research monograph and preprint; not peer reviewed. AI-assisted drafting, proof construction, compilation and editing are disclosed. The proposed information-first ontology, quantum gravity model and biological hypotheses are not established scientific theories.

## Abstract

This expanded manuscript studies the universe-as-computation interpretation through a typed multiscale framework. It separates physical theories, mathematical representation, conditional reductions, finite executable certificates and open empirical hypotheses. The original conceptual program connects quantum fields and possible string excitations, tensor geometry, stress-energy and general relativity, inherited biological information, spatial signaling, and organization maintained by dynamics. We organize 112 modular research targets from deterministic and stochastic predictive closure to quantum channels, tensor contraction, relational geometry, gravity, developmental diffusion, symbolic itineraries, fractal scaling and physical persistence.

For exact coarse-graining, forward congruence permits a well-defined quotient update; finite stochastic strong lumpability is equivalent to a common macro kernel for all initial distributions. For approximate coarse-graining, finite total variation bounds quantify error accumulation and observable prediction. The gravity branch distinguishes surface acceleration, tidal magnitude and full curvature. The biology branch verifies exactly the original 80-site reaction-decay toy model for three rate parameters. Symbolic-dynamics results give conditional descent and reachability tools but do not solve Collatz. Each module states assumptions, mathematical theory, a proof or an open obligation, the Lean representation and dependency/acceptance criteria.

The companion Lean 4.33.1 file was compiled and audited: 97 theorem declarations, including reusable helper lemmas, passed the final audit, of which 6 finite certificates use native decision and its additional compiler-trust axioms. Of the 112 modules, 37 have a checked core mathematical theorem, 2 have a completed native finite certificate, 29 have partial/conditional Lean results, 17 have type-checked definitions/interfaces, 17 have statement/interface coverage without a checked proof of the full target, and 10 remain open hypotheses with typed specifications. No manually declared axioms or admitted proofs are included. These precise counts do not imply that 112 full original targets have been proved. The framework is a research agenda and collection of reusable mathematical results, not a validated theory of everything.

**Keywords:** multiscale dynamics; strong lumpability; information theory; quantum channels; tensor networks; Riemannian geometry; Einstein field equations; DNA; morphogenesis; Collatz; Lean 4; reproducible research.

## Reading and verification guide

This monograph uses stable identifiers UAC-001 through UAC-112. Definitions introduce carriers and typed maps. Proof modules include conventional mathematical arguments; reductions establish an implication conditional on explicit premises. Verification modules include reproducible finite tests. Hypothesis modules are not mathematical theorems.

The module labels indicate the exact machine-checked scope, not the novelty of the result. A core-checked module may still have ancillary implementation tasks or corollaries. A partial module has a real compiled subtheorem but lacks at least one obligation of the complete mathematical target. Checked interfaces for information theory, quantum states, geometry and scientific models are parametric; they do not prove that supplied functions instantiate actual logarithms, complex quantum channels, differential geometry or empirical relationships. The native certificates rely on Lean's native compiler in addition to the kernel; distinguish them from proofs relying only on the ordinary Lean foundation. The complete source and audit log are supplied separately and in the PDF appendix. To reproduce a result, use the pinned Mathlib commit cited in Appendix A and run the checks from the companion directory.

**Dependency order:** UAC-001–025 establish exact dynamics; UAC-026–037 extend these to controlled approximation. UAC-038–068 address information, quantum, tensor and geometric models; UAC-069–081 analyze a biological interpretation; UAC-082–091 specialize to symbolic dynamics, Collatz and persistence; UAC-092–096 are research gates; UAC-097–112 add extensions. Conceptual dependency links need not be all direct Lean imports.

**Attribution and prior work:** The standard results (e.g., Markov lumpability, data-processing inequalities, matrix identities, Einstein trace reversal, the maximum principle) are not asserted to be original discoveries. The proposed contribution is the synthesis, the labeled modular program, explicit conditional boundaries, and reusable checked artifacts. The initial philosophical discussion is the author's; AI assisted with this expansion. 


## Part 0 — Context and motivation from Version 1


This contextual exposition preserves the physical motivation and hypotheses of the first manuscript. The later numbered modules give additional formal details and update its proof status. References [1]–[19] are retained.


### 1. Introduction: the universe as the computer

The phrase “Let there be light” offers a striking metaphor for a question at the intersection of physics, mathematics, biology, and computation: what if existence unfolds from an initial physical state under a set of generative rules? Instead of imagining an external machine that renders a simulated world, consider the possibility that the universe itself constitutes the physical process by which information is transformed. Matter is then not discarded; it is the physical carrier and manifestation of that information.

In this picture, the universe's “code” corresponds to its dynamical laws; its “memory” to distinguishable physical states; its “processing” to state transformations; its geometric architecture to the relationships among degrees of freedom; and its biological “programs” to inherited molecular instructions enacted in living systems. The metaphor unites several ideas, but these analogies have limits. Natural laws are not proven to be software, a quantum state is not necessarily a digital bit string, and an initial condition does not establish a creator, compiler, or external clock.

The central proposed research question is therefore operational rather than metaphysical: **Can physically meaningful information and geometric relations provide predictive, scale-bridging descriptions of the emergence and persistence of organized structure?** We divide this question into three levels: (i) the laws and physical degrees of freedom at the microscopic scale; (ii) emergent descriptions of matter, dynamics, and geometry at macroscopic scales; and (iii) the organization of living systems through heritable information, local communication, and energy exchange.

The proposed synthesis is inspired by the author's discussion of a universe constituted by quantum particles, waves, signals, possible strings, tensors, and biological information [1]. Related work already includes Wheeler's informational interpretation of physics, Landauer's physical view of information, Deutsch's physical principle of computation, and Lloyd's study of the computational capacity of the universe [2–5]. Wolfram’s exploration of cellular automata and simple rules generating complex patterns offers another related line of inquiry [18]. These works motivate the investigation but do not establish that a single computational ontology is correct.

### 2. Foundations and boundaries of the framework

#### 2.1 Quantum fields, waves, and information

In quantum field theory (QFT), fields are quantum degrees of freedom extending throughout spacetime; particle states arise as quantized excitations of the relevant fields [6]. Electrons, photons, and quarks need not be pictured as miniature classical beads following predetermined paths. Interference, entanglement, and quantum probabilities are integral to the theory. The term “wave” refers to a quantum amplitude or field-related behavior, not necessarily a mechanical wave traveling through a material medium. A signal, by contrast, is a physical variation that conveys distinguishable information to another system; not every excitation is being used as a message. Shannon’s statistical information theory [19] makes this distinction operational through probability distributions and channels. Atomic and molecular structures arise through quantum-mechanical interactions, particularly electromagnetic interactions among electrons and nuclei, not through an independent information signal exempt from physical law.

For a closed quantum system with a time-independent Hamiltonian H, conventional quantum mechanics gives:

$$ i\hbar\frac{d}{dt}|\psi(t)\rangle=\hat H|\psi(t)\rangle,\qquad U(t)=e^{-i\hat Ht/\hbar}. $$

The state and its dynamics form a precise mathematical model of information-bearing physical configurations and transformations. For an open subsystem, one generally uses a density operator and a reduced dynamical description. A quantum channel, when appropriate, can be written as a completely positive trace-preserving map:

$$ \rho' = \mathcal{E}(\rho),\qquad \mathcal{E}(\rho)=\sum_j K_j\rho K_j^\dagger,\quad \sum_jK_j^\dagger K_j=I. $$

This mathematical structure is compatible with computational analysis. It does not prove that evolution occurs in discrete algorithmic steps or that the universe is fundamentally a circuit. Relativistic quantum field theory and general relativity also require attention to locality, symmetry, and the role of time; the displayed evolution equations are ordinary quantum models, not a universal cosmological equation.

#### 2.2 Strings as a possible deeper substrate

String theory proposes extended microscopic objects whose allowed excitation modes can correspond to particle states. In familiar perturbative closed-string constructions, a massless spin-two excitation has the properties associated with a graviton [7]. Appropriate low-energy limits contain gravitational dynamics related to general relativity. However, fundamental strings and gravitons have not been directly established experimentally, and string theory is not synonymous with QFT.

We consequently introduce “string-like modes” only as one candidate implementation of a microscopic informational substrate. A valid framework should also be formulated for conventional quantum fields and other candidate microscopic theories. Its central hypotheses should not require string theory to be correct unless that dependence is explicitly stated.

#### 2.3 Geometry and tensors

Riemann's 1854 geometrical work made variable curvature and higher-dimensional spaces mathematically tractable. Einstein's general relativity subsequently made the geometry of spacetime dynamical [8]. A tensor is a mathematical object with a coordinate-independent transformation law. It can describe metric structure, stresses, curvature, or relationships among components. It is not intrinsically a material object, a weight, or a particle. Spinor fields, gauge structure, operators, and other mathematical objects are also needed in modern physics.

Tensor networks constitute a different but related mathematical idea. They represent high-dimensional arrays by contracting smaller tensors on a graph [9]. For a finite quantum system, a matrix product state has the schematic form

$$ \psi_{s_1\cdots s_N}=A^{s_1}_{1}A^{s_2}_{2}\cdots A^{s_N}_{N}. $$

The expression assumes appropriate boundary vectors or indices. Such factorizations make particular correlated states computationally tractable, depending on their entanglement and required approximation accuracy. A tensor network is a useful representation, not evidence that nature is literally made from the tensors used by the model.

Emergent-spacetime research offers a more ambitious possibility. In specific holographic settings, relationships between quantum entanglement and classical geometry motivate investigating whether geometry emerges from more fundamental quantum degrees of freedom [10]. We take this as a research precedent, not as a completed derivation of the observed universe.

### 3. Gravity: interpreting the idea of “heavy tensors”

#### 3.1 Stress-energy and curvature

The phrase “heavy tensors cause gravity” can be translated into an established mathematical relationship once the kind of tensor is specified. In four-dimensional general relativity, the metric g describes spacetime geometry. The Einstein field equation takes the form [16]:

$$ G_{\mu\nu}+\Lambda g_{\mu\nu}=\frac{8\pi G}{c^4}T_{\mu\nu},\qquad G_{\mu\nu}=R_{\mu\nu}-\frac{1}{2} Rg_{\mu\nu}. $$

Here T is the stress-energy tensor, which represents energy density, momentum density, energy flux, and stresses; R and the Ricci tensor describe contractions of the curvature tensor; and Lambda is the cosmological constant. For ordinary slowly moving matter in a local orthonormal rest frame, T₀₀ is approximately the mass density times c squared. Pressure and other stresses can also contribute. Test bodies in free fall follow spacetime geodesics, not a force directed by an abstract tensor's weight.

This clarifies two essential constraints. First, gravitational effects cannot generally be inferred from a single energy-density component: the complete source, geometry, boundary conditions, and dynamics matter. Second, curvature can persist in regions with zero local matter stress-energy. For example, the Schwarzschild exterior has nonzero Riemann curvature even where its Ricci tensor vanishes. Vacuum gravitational waves provide another example. Thus a stronger model must describe both matter-sourced curvature and propagating gravitational degrees of freedom.

#### 3.2 Earth and Mars as a quantitative consistency check

Under a spherical, weak-field approximation, the surface gravitational acceleration is

$$ g=\frac{GM}{R^2}=\frac{4\pi G}{3}\bar\rho R. $$

NASA's mean planetary parameters [11] are M for Earth = 5.9722 × 10²⁴ kg, mean radius 6,371.0 km and mean density 5,513 kg/m³; for Mars, M = 6.4169 × 10²³ kg, mean radius 3,389.5 km and mean density 3,934 kg/m³. Earth's mass is about 9.31 times Mars's, while its average radius is about 1.88 times larger. Therefore,

$$ \frac{g_E}{g_M}\approx\frac{9.31}{1.88^2}\approx 2.63. $$

NASA reports mean surface accelerations of 9.82 m/s² and 3.73 m/s², respectively. The approximation reproduces their ratio to the precision relevant here. The mass and radius are essential; density alone does not give the entire answer.

A distinct indicator, the radial tidal gradient in the Newtonian approximation, scales as 2GM/R³. Its Earth–Mars ratio is approximately 1.40, consistent with the ratio of mean densities. The contrast illustrates that gravitational acceleration and local tidal curvature are different observables. Any proposed “tensor concentration” must distinguish them and preserve their dimensions.

#### 3.3 Candidate emergence hypothesis

A speculative extension is that an underlying relational quantum state determines effective metric and stress-energy observables after coarse-graining. Denote the microscopic state by rho and the construction at a length scale ell by C\_ell:

$$ (g_{\mu\nu}^{(\ell)},T_{\mu\nu}^{(\ell)},\ldots)=C_\ell(\rho). $$

This is a proposed mapping, not a derivation. To become a physical theory, the construction would have to specify the microscopic state space, admissible observables, metric signature and causal structure, transformation properties, and conservation laws. It would need to reproduce the Einstein equation in an appropriate limit, respect known tests of relativity, and explain vacuum solutions and gravitational waves. The mapping should also produce a quantitative prediction that differs from standard models in some regime; otherwise it remains a reinterpretation of existing physics.

### 4. Biological information: from atoms to living geometry

#### 4.1 DNA as a generative program

DNA is an information-bearing polymer with a sequence drawn from the four-letter alphabet A, C, G, and T. In living cells, genetic information guides RNA synthesis, protein production, and regulation [12]. The molecular machinery uses the relationships between nucleotide triplets and amino acids to assemble proteins, which fold and interact under physical and chemical constraints. DNA is therefore better understood as part of a generative program than as a three-dimensional blueprint specifying the coordinate of every atom.

The sequence has meaning within an existing molecular system. A DNA molecule in isolation does not construct a cell, and the same DNA sequence does not guarantee the same organism or cellular state in every environment. Regulatory architecture, chromatin state, maternal contributions, developmental history, metabolism, biomechanical forces, stochasticity, and local chemical signals all matter. The “program” is enacted by distributed, physically embodied machinery, with feedback between its products and their expression [13].

#### 4.2 A developmental state model

Let D denote heritable sequence and regulatory information, X(t) the current molecular and cellular configuration, E(t) external conditions and available resources, and S(X,t) the signals generated or received by the cells. A proposed effective description is

$$ \dot X = F_D(X,S(X,t),E,t)+\eta(t). $$

Here F\_D is a system of physically grounded reaction, transport, gene-regulatory, and mechanical interactions; eta represents a specified stochastic component if needed. D constrains the rules but does not determine a trajectory without initial and boundary conditions. At the level of a spatial tissue, X can include local concentrations, regulatory states, mechanical parameters, and cellular identities.

Turing's reaction-diffusion theory offers an early mathematical account of how local chemical reactions and transport can create spatial patterns [14]. Wolpert's positional-information framework explains how cells can acquire spatial identities from signals and developmental context [15]. These established ideas provide a bridge from genetic information to macroscopic organization without requiring direct manipulation of quantum strings by DNA.

#### 4.3 Reproducible toy illustration: identical rules, different geometry

Consider 80 uniformly spaced sites representing a one-dimensional tissue. Each site uses the same hypothetical two-threshold decision rule to assign cell identities A, B, or C according to the local concentration u of a signaling molecule. In arbitrary dimensionless units, impose u₀ = 1 and u₇₉ = 0.

At steady state, the interior concentration satisfies a discrete diffusion-decay equation (with diffusion coefficient D\_m = 1 and spacing normalized to one):

$$ 0 = D_m(u_{i-1}-2u_i+u_{i+1})-ku_i,\quad 1\leq i\leq78. $$

Assign A if u ≥ 0.65; B if 0.25 ≤ u < 0.65; otherwise assign C. This rule is a deliberately simplified stand-in for a genetic response function. The model is not a simulation of a particular gene, organism, or clinical outcome.

Solving the corresponding tridiagonal linear system gives the following site counts. At decay k = 0.001, the counts are A = 14, B = 28, C = 38. At k = 0.004, they are 7, 15, and 58. At k = 0.016, they are 4, 7, and 69. The middle-site concentrations (site 39) are approximately 0.2700, 0.0844, and 0.0072.

![Figure 1 (Version 1 model). Concentration profiles and resulting cell identities for the same response rule under three decay rates.](/papers/universe-as-computation/Morphogen_Patterns.png)

The same response rule yields different spatial patterns as the signal environment changes. This result demonstrates the sufficiency of the toy mechanism for pattern variation; it does not validate information-first cosmology, prove DNA fully determines body shape, or establish that actual cells implement precisely these thresholds. An improved biological study should use measured signaling and gene-expression data, account for spatial and temporal uncertainty, and include alternative models.

#### 4.4 Life as a maintained pattern

A living body remains organized while many of its molecular components are exchanged, transported, repaired, or replaced. The identity of a living system cannot be described solely by a list of its atoms; its spatial arrangement, regulatory state, interactions, and capacity for ongoing self-maintenance matter.

A living system is open: energy and material flows support its organized state, and it produces entropy in its surroundings. This is compatible with thermodynamics rather than evidence that living structures evade it. The informational view must therefore include energy expenditure, entropy, and the temporal persistence of organization. Landauer's work underscores that physical information processing is constrained by physics [3]. It would be a category error to infer from this that a quantity of information alone determines gravity or biological form.

### 5. A multiscale mathematical framework

#### 5.1 State spaces, dynamics, and coarse-graining

The proposal is to model a hierarchy of physical descriptions at scales ell₀, ell₁, ..., ell\_n. At each scale, define an admissible state space X\_ell; an evolution law F\_ell, or a transition kernel P\_ell for stochastic systems; a set of observables O\_ell; and a coarse-graining map C linking successive scales.

$$ X_{\ell_0}\overset{C_0}{\longrightarrow}X_{\ell_1}\overset{C_1}{\longrightarrow}\cdots\overset{C_{n-1}}{\longrightarrow}X_{\ell_n}. $$

Potential levels include quantum fields, atomic and molecular configurations, chemical reaction networks, cell states, tissue geometry, and organ-level function. A tensor or graph representation can be used when it is mathematically appropriate. The scale mappings need not be tensor contractions, and distinct levels may require distinct models and time scales.

An effective law is useful when it predicts the observables of interest without retaining every microscopic variable. The main mathematical challenge is determining when the coarse state is sufficient to predict the future at the desired resolution. If relevant information is lost, memory, additional state variables, or approximation-error terms are necessary.

#### 5.2 Proposition: exact predictive closure for a finite model

Let X and Y be finite sets, q: X → Y a surjective coarse-graining map, and P(x,x') a row-stochastic microscopic transition matrix. Write C\_b = q⁻¹(b). Suppose that for every pair x and z with q(x) = q(z), and every b in Y,

$$ \sum_{x'\in C_b}P(x,x')=\sum_{x'\in C_b}P(z,x'). $$

Then define the coarse transition probability Q(a,b) to be that shared value for any x with q(x)=a. Q is well-defined and row-stochastic, and Y\_t = q(X\_t) is a Markov chain with transition matrix Q for every initial distribution of X\_t.

**Proof.** The stated equality makes Q independent of the choice of representative. Its entries are nonnegative and sum to one because the fibers are a partition of X and P is stochastic. Conditional on any observed coarse history ending in Y\_t=a, the distribution of X\_t is supported on C\_a. The probability of Y_{t+1}=b is a weighted average of the identical values Q(a,b) across this fiber, and hence equals Q(a,b). This establishes the Markov property on all positive-probability histories. Iteration gives agreement of microscopic projection and coarse evolution at every finite time. QED.

This is a standard finite-chain strong lumpability condition [17], derived here as a reusable formal benchmark rather than claimed as a new theorem. It makes precise the engineering analogy of replacing many microscopic variables with a sufficient higher-level state. If two states with the same aggregate produce different next-step aggregate distributions, an exact Markovian closure for all initial distributions is impossible; the one-step distributions from those two initial states already disagree.

#### 5.3 Approximate closure, information, and validation

For coarse classes C\_a, define an error measure epsilon as the maximum total variation distance between projected one-step transition laws of microscopic states in the same class:

$$ \epsilon=\max_{q(x)=q(z)}\frac{1}{2}\sum_{b\in Y}\left|\sum_{x'\in C_b}[P(x,x')-P(z,x')]\right|. $$

Exact closure is recovered at epsilon=0. For epsilon greater than zero, a representative coarse transition law can be selected for each class. An elementary coupling or triangle-inequality argument gives a worst-case bound of min(1,t epsilon) on the total variation error of the projected state distribution after t steps when initialized with the correct coarse distribution. This bound assumes a time-homogeneous Markov microscopic model and no additional modeling or sampling errors. It is not a bound on quantum or biological systems in general.

Mutual information, conditional mutual information, prediction error, and computational cost are additional operational measures. In classical finite models, conditional mutual information I(Y_{t+1}; Y_{0:t-1} | Y\_t) measures residual history dependence under the sampled distribution. A small value can suggest approximate closure on that distribution, but does not establish the worst-case condition above. In quantum systems, one must specify the quantum state, partitions, observables, or channel and select corresponding quantum information measures.

The point is to replace the vague notion of a “heavier tensor” or a “stronger signal” with defined quantities, units, and measurable relationships, while preserving the differences between physics, chemistry, and computation.

### 6. Recursive structures, fractals, and mathematical analogies

Recursive local rules can produce complicated global patterns. Branching in biological structures, such as vascular trees, often shows repeated organization across limited scales. Fractal dimension, scaling laws, branching ratios, and multifractal measures can quantify some of these similarities. Exact mathematical self-similarity must not be inferred merely from visual resemblance.

An adjacent research direction connects this framework to the author's work on Collatz-type and other discrete dynamical systems. Such maps have explicit state spaces, update rules, symbolic itineraries, and questions about recurrent or attracting sets. One may study residue trees, symbolic strings, recurrence, and state reductions using a common vocabulary of dynamical systems and information flow. However, mathematical iterates are not physical particles, their strings are symbolic words rather than fundamental strings, and convergence to a cycle is not a physical gravitational mechanism.

Riemann's curvature theory, the Riemann zeta function, and the Riemann hypothesis are also distinct mathematical subjects. Spectral geometry and dynamical zeta functions may suggest research tools, but there is no established direct implication from them to Collatz convergence, biological development, or string-theoretic gravity. A useful future result would require an explicit mapping, a theorem connecting its invariants, and proof of the hypotheses required for that theorem.

The constructive opportunity is to develop reusable mathematical definitions and certified reductions in finite models. LemmaPilot could support a modular workflow for stating transition systems, proving equivalence or subsumption, and checking the soundness of state-space reductions. This would test the proposed methodology without conflating axiomatic mathematical proof with empirical physical evidence.

### 7. Research hypotheses and falsification program

#### H1. Informational closure across selected scales

**Hypothesis:** In a specified family of finite local dynamical systems, selected coarse-grained states preserve predictive information with substantially fewer degrees of freedom, while meeting a prespecified accuracy threshold.

**Test:** Construct finite cellular automata, stochastic reaction networks, or small quantum circuits with explicitly defined observables. Compare exact simulation with graph- and tensor-based coarse models on unseen initial conditions. Measure total variation error, observable error, conditional history dependence, time, and memory; include identical compute budgets and conventional aggregation baselines. Certify exact closure on tractable instances using the proposition in Section 5.2.

**Failure condition:** The compressed states systematically fail to predict unseen trajectories, require as much information as the full model, or show performance gains that disappear under fair baseline comparisons. A negative result narrows the supported state fragment rather than falsifying quantum mechanics.

#### H2. Biological geometry from information and context

**Hypothesis:** A model combining genetic regulation, local signaling, and physical constraints predicts tissue-level spatial patterning better than a sequence-only or signal-only model when evaluated on a specified developmental dataset.

**Test:** Begin with the toy model in Section 4.3 and progress to measured developmental systems. Define lineage or cell-type maps, gene-expression and spatial measurements, perturbations, and held-out experimental conditions ahead of evaluation. Compare spatial prediction error, boundary-position error, fate prediction, calibration, and robustness to measurement noise. Control for cell history, maternal factors, time, and relevant environmental covariates.

**Failure condition:** The joint model does not improve held-out prediction over appropriately matched baselines, or its proposed causal dependencies fail under controlled interventions. This empirical question is narrower and more testable than an assertion that DNA directly commands atoms or waves.

#### H3. Geometry from microscopic relational structure

**Hypothesis:** Within a precisely specified candidate quantum model, relational quantities such as correlations or entanglement can construct a meaningful effective geometry that obeys an independently derived low-energy dynamic law.

**Test:** Choose a tractable model; specify subsystems, observables, reconstruction rules, causal and symmetry constraints. Demonstrate that distances or geometry are identifiable under those rules. Derive and numerically test the relevant weak-field or continuum limit, using independent observables rather than calibrating solely to a target equation. For an eventual gravitational theory, require Newtonian behavior, Einstein dynamics in the valid regime, appropriate conservation laws, and vacuum gravitational degrees of freedom.

**Failure condition:** The map produces incompatible distances, coordinate-dependent artifacts, wrong dynamics or dimensions, or fails in known regimes. A toy geometric reconstruction is not yet a physically viable theory of spacetime.

#### H4. A unified description of persistence and organization

**Hypothesis:** Scale-appropriate combinations of predictive information, energy flow, and geometry explain the persistence of defined organized patterns better than any single measure alone.

**Test:** Compare classes of dissipative, reaction-diffusion, regulatory and discrete dynamical systems. Define persistence via return rates, perturbation recovery, or invariant sets as appropriate. Identify quantities that are stable across changes in representation and compare to energy-only or information-only predictors.

**Failure condition:** No invariant or predictive relationship survives changes of representation, system class, or perturbation. Distinct criteria may be required for different systems; universality is an empirical and mathematical question, not an assumption.



## Part I — Deterministic dynamics


### UAC-001 — Typed multiscale state spaces

**Classification:** Definition. **Dependencies:** None (foundation). **Background:** Version 1 and preceding modules.

**Formal target and assumptions.** Define a family X\_ℓ of state spaces indexed by an ordered finite sequence of scales, a time-step function F\_ℓ : X\_ℓ → X\_ℓ, and a map c\_ℓ : X\_ℓ → X\_(ℓ+1). Define an observable O\_ℓ : X\_ℓ → V\_ℓ. The types need not have equal cardinality or share coordinates.

**Theory.** The model separates physics from its representation: a microscopic update is a map on microscopic states; a coarse state is an image under an explicitly given map. Neither discreteness nor a tensor representation is asserted for the physical universe. For the initial fragment, use arbitrary types and then finite instances.

**Derivation, example, or research design.** A typed tower is a diagram, not a common array: choose carriers X₀,…,X\_L, endomorphisms F\_i and maps q\_i:X\_i→X_{i+1}. The composite q_{ij}=q_{j-1}∘…∘q\_i is defined only when i≤j; q_{ii}=id. Observable maps separately determine what can be compared. For example a microstate (position, velocity, temperature) can have a temperature-only projection; its update need not close on temperature. Require coherence of dimensions and time clocks before comparing F\_i and F\_j. The Lean carrier is parameterized by type; the finite tower is a family rather than a universal physical lattice.

**Machine-check status:** Lean definition or typed interface checked. 

The following excerpt is from the checked source (surrounding section variables/imports are in Appendix A).

```lean
structure System (X : Type*) where
  step : X → X
```


**Lean declarations and locations:** `UAC.System` (lines 17–19); `UAC.ScaleFamily` (lines 956–956); `UAC.CoarseLink` (lines 957–960); `UAC.Observable` (lines 961–962).


**Scope and remaining acceptance criteria.** The typed definitions/interface compiled. Theorems about actual representations or analytic structures must be supplied separately. define a structure for a system with a state type and update, and a structure for a coarse map between systems. Define orbit by iteration, an observable, and scale-map composition; demonstrate two finite toy systems. Acceptance: type-check definitions; no axioms about physical realization.


### UAC-002 — Initial state and deterministic trajectory

**Classification:** Proof. **Dependencies:** UAC-001. **Background:** Version 1 and preceding modules.

**Formal target and assumptions.** For F : X → X and x₀ : X, define xₙ = F^[n](x₀). Prove x₀ is the specified initial state, x\_(n+1)=F(xₙ), and uniqueness of every sequence satisfying these equations.

**Theory.** Induct on n: equality at zero is assumed; at the successor, congruence of F preserves equality. An initial state plus a deterministic law fixes a sequence, but this does not answer why that initial state or law exists. This is the precise mathematical analogue of initialization and code.

**Derivation, example, or research design.** Set T\_F(x,0)=x and T\_F(x,n+1)=F(T\_F(x,n)). Existence is primitive recursion on n. If T and U satisfy these equations, T(x,0)=U(x,0); equality at n implies equality at n+1 by applying F, so uniqueness follows by induction. Inducting on j gives T\_F(x,i+j)=T\_F(T\_F(x,i),j). No reversibility or finiteness assumption is needed. The recurrence is a modeling choice; a continuous flow would require a semigroup action and a specified sampling interval.

**Machine-check status:** Core mathematical theorem checked in Lean. 

The following excerpt is from the checked source (surrounding section variables/imports are in Appendix A).

```lean
theorem uac002 {X : Type*} (F : X → X) (x : X) (n : Nat) :
    trajectory F x n = (F^[n]) x := by
  induction n with
  | zero => rfl
  | succ n ih => rw [trajectory, ih, Function.iterate_succ_apply' ]
```


**Lean declarations and locations:** `UAC.trajectory` (lines 20–23); `UAC.uac002` (lines 24–29); `UAC.trajectory_add` (lines 1077–1082).


**Scope and remaining acceptance criteria.** The core statement represented by the listed theorem(s) compiled. Any ancillary corollary, external model instantiation or implementation listed below is not automatically certified. prove orbit\_zero, orbit\_succ and orbit\_unique for any type. Normalize the orientation of iteration to Mathlib's Function.iterate convention. Acceptance: arbitrary X; no assumptions beyond the stated recurrence.


### UAC-003 — Exact deterministic factor maps (commuting square)

**Classification:** Definition. **Dependencies:** UAC-001. **Background:** Version 1 and preceding modules.

**Formal target and assumptions.** Define ExactFactor(F,G,q) := ∀x, q(F x)=G(q x). Define the equivalence relation x ~ z iff q x=q z, and the property ForwardCongruence := ∀x z, x~z → F x~F z.

**Theory.** A coarse update is compatible with a microscopic update precisely when q commutes with the updates. Think of q as abstraction, rather than a claim that any grouping is valid. For finite partitions, classes are the inverse images of labels.

**Derivation, example, or research design.** An exact factor is a commuting square: qF=Gq. The relation identifies states based on information retained under q, not physical similarity. Test a finite instance by enumerating x and comparing q(Fx) and G(qx); a single mismatch refutes exactness. An observable that depends on an erased coordinate is not guaranteed to factor. This is the deterministic counterpart of strong lumpability and the typed prerequisite for quantum-channel intertwiners.

**Machine-check status:** Lean definition or typed interface checked. 

The following excerpt is from the checked source (surrounding section variables/imports are in Appendix A).

```lean
def ExactFactor {X Y : Type*} (F : X → X) (G : Y → Y) (q : X → Y) : Prop :=
  ∀ x, q (F x) = G (q x)
```


**Lean declarations and locations:** `UAC.ExactFactor` (lines 30–32); `UAC.Congruence` (lines 33–35).


**Scope and remaining acceptance criteria.** The typed definitions/interface compiled. Theorems about actual representations or analytic structures must be supplied separately. introduce definitions for exact factors, fibers and forward congruence; prove reflexivity, symmetry and transitivity of the kernel relation. Acceptance: small example where q is noninjective but exact, and an example where exactness fails.


### UAC-004 — Congruence iff quotient update exists

**Classification:** Proof. **Dependencies:** UAC-003. **Background:** Version 1 and preceding modules.

**Formal target and assumptions.** If q : X → Y is surjective, prove ForwardCongruence(q,F) iff there exists G : Y → Y with ExactFactor(F,G,q). Show the compatible G is unique.

**Theory.** Necessity follows by substitution. Sufficiency: select a representative r(y) with q(r(y))=y; set G(y)=q(F(r(y))). Congruence implies independence of r. For any other G', choose a preimage x of y and evaluate the square to obtain G(y)=G'(y). The surjectivity assumption matters for uniqueness on all of Y.

**Derivation, example, or research design.** Let R(x,z) mean qx=qz. Necessity: if qF=Gq, qFx=Gqx=Gqz=qFz. Sufficiency: for each a choose s(a) in its nonempty fiber. Define G(a)=qF(s(a)). Then qF(x)=qF(s(qx))=G(qx). If another G' satisfies the square, take x=s(a), obtaining G'(a)=qFx=G(a). Thus it is unique on the image; surjectivity extends uniqueness to all Y. Non-surjective maps can retain arbitrary values outside their image.

**Machine-check status:** Core mathematical theorem checked in Lean. 

The following excerpt is from the checked source (surrounding section variables/imports are in Appendix A).

```lean
theorem uac004 {X Y : Type*} (F : X → X) (q : X → Y) (hs : Surjective q) :
    Congruence F q ↔ ∃! G, ExactFactor F G q := by
  constructor
  · intro h
    let r : Y → X := fun y => Classical.choose (hs y)
    have hr : ∀ y, q (r y) = y := fun y => Classical.choose_spec (hs y)
    let G : Y → Y := fun y => q (F (r y))
    have hG : ExactFactor F G q := fun x => h x (r (q x)) (hr (q x)).symm
    refine ⟨G, hG, ?_⟩
    intro G' hG'
    funext y
    obtain ⟨x, rfl⟩ := hs y
    exact (hG' x).symm.trans (hG x)
  · rintro ⟨G,hG,_⟩ x z hx
    rw [hG x, hG z, hx]
```


**Lean declarations and locations:** `UAC.uac004` (lines 36–51).


**Scope and remaining acceptance criteria.** The core statement represented by the listed theorem(s) compiled. Any ancillary corollary, external model instantiation or implementation listed below is not automatically certified. use a right inverse supplied as data or Classical.choose from surjectivity; prove existence, representative independence and uniqueness separately. Acceptance: theorem with explicit surjectivity; no circular use of orbit preservation.


### UAC-005 — One-step factorization implies all finite-time projection identities

**Classification:** Reduction. **Dependencies:** UAC-002, UAC-003. **Background:** Version 1 and preceding modules.

**Formal target and assumptions.** Prove q(F^(n) x)=G^[n](q x) for all n from ExactFactor(F,G,q). Conversely the statement at n=1 implies exactness.

**Theory.** Induct on n, use the commuting square on the current microscopic state, and substitute the induction hypothesis. This reduces potentially unbounded verification of trajectories to a single local equality. It is the deterministic special case of stochastic lumpability.

**Derivation, example, or research design.** For n=0 both sides equal qx. Assuming qT\_F(x,n)=T\_G(qx,n), qT\_F(x,n+1)=qF(T\_F(x,n))=G(qT\_F(x,n))=T\_G(qx,n+1). Conversely evaluate at n=1. The quantifier over all x is essential; checking a few trajectories cannot establish the theorem. This reduction replaces arbitrary-horizon simulation with one local law and is the central proof pattern reused in UAC-017 and UAC-046.

**Machine-check status:** Core mathematical theorem checked in Lean. 

The following excerpt is from the checked source (surrounding section variables/imports are in Appendix A).

```lean
theorem uac005 {X Y : Type*} (F : X → X) (G : Y → Y) (q : X → Y) :
    ExactFactor F G q ↔ ∀ n x, q (trajectory F x n) = trajectory G (q x) n := by
  constructor
  · intro h n x
    induction n with
    | zero => rfl
    | succ n ih => exact (h _).trans (congrArg G ih)
  · intro h x
    exact h 1 x
```


**Lean declarations and locations:** `UAC.uac005` (lines 52–61).


**Scope and remaining acceptance criteria.** The core statement represented by the listed theorem(s) compiled. Any ancillary corollary, external model instantiation or implementation listed below is not automatically certified. prove iterate\_factor with Nat induction; add a one-step iff all-steps corollary. Acceptance: arbitrary types and all n, including n=0; no finite enumeration.


### UAC-006 — Composition of exact scale transitions

**Classification:** Proof. **Dependencies:** UAC-003, UAC-005. **Background:** Version 1 and preceding modules.

**Formal target and assumptions.** For q:X→Y and r:Y→Z, suppose q∘F=G∘q and r∘G=J∘r. Prove (r∘q)∘F=J∘(r∘q) and its iterated form.

**Theory.** At each x, substitute q(Fx)=G(qx), then r(G(qx))=J(r(qx)). This shows a hierarchy of exact abstractions is automatically compatible without redoing every microscopic proof. It does not guarantee that suitable q and r exist.

**Derivation, example, or research design.** For compatible maps q:X→Y and r:Y→Z, r(q(Fx))=r(G(qx))=H(r(qx)), proving exactness. Repeated composition is associative as function composition; the identity map commutes with every endomorphism. Along a chain of exact factors, every selected observable on the last carrier can be projected directly from the first. This also permits independently reviewed transitions between adjacent model layers.

**Machine-check status:** Core mathematical theorem checked in Lean. 

The following excerpt is from the checked source (surrounding section variables/imports are in Appendix A).

```lean
theorem uac006 {X Y Z : Type*} {F : X → X} {G : Y → Y} {H : Z → Z}
    {q : X → Y} {r : Y → Z} (hq : ExactFactor F G q) (hr : ExactFactor G H r) :
    ExactFactor F H (r ∘ q) := fun x => (congrArg r (hq x)).trans (hr (q x))
```


**Lean declarations and locations:** `UAC.uac006` (lines 62–65).


**Scope and remaining acceptance criteria.** The core statement represented by the listed theorem(s) compiled. Any ancillary corollary, external model instantiation or implementation listed below is not automatically certified. prove factor\_comp and factor\_chain using compositional rewriting or induction on a typed chain. Acceptance: three distinct state types, with no equality assumption between them.


### UAC-007 — Observable factorization and predictive equivalence

**Classification:** Proof. **Dependencies:** UAC-003, UAC-005. **Background:** Version 1 and preceding modules.

**Formal target and assumptions.** For observable O:X→V, assume O=o∘q and q is an exact factor. Then O(F^(n) x)=o(G^[n](q x)). If x and z lie in the same fiber, their observable sequences agree for all n.

**Theory.** Use associativity of composition and PR005. Conversely, O constant on q-fibers iff O factors through a surjective q; construct the induced observable by representative choice. Distinguish prediction of specified observables from reconstruction of microscopic states.

**Derivation, example, or research design.** If O=Ō∘q, then O(T\_F(x,n))=Ō(T\_G(qx,n)). Two states x,z with qx=qz therefore agree at every n on every observable that factors through q. The converse is valid when the observable family separates macro states at n=0; without separation, observations may identify distinct macro labels. Use this distinction when evaluating proof-search state equivalence: identical current features are weaker than identical future obligations.

**Machine-check status:** Core mathematical theorem checked in Lean. 

The following excerpt is from the checked source (surrounding section variables/imports are in Appendix A).

```lean
theorem uac007 {X Y A : Type*} {F : X → X} {G : Y → Y} {q : X → Y}
    (h : ExactFactor F G q) (O : Y → A) (x z : X) (hz : q x = q z) (n : Nat) :
    O (q (trajectory F x n)) = O (q (trajectory F z n)) := by
  rw [(uac005 F G q).mp h n x, (uac005 F G q).mp h n z, hz]
```


**Lean declarations and locations:** `UAC.uac007` (lines 66–70).


**Scope and remaining acceptance criteria.** The core statement represented by the listed theorem(s) compiled. Any ancillary corollary, external model instantiation or implementation listed below is not automatically certified. prove observable\_factors\_iff and observable\_iterate\_eq; provide counterexample in which q collapses distinct microscopic states but preserves the chosen observable. Acceptance: universal n and both factorization directions.


### UAC-008 — Reachability and cycle images under factor maps

**Classification:** Proof. **Dependencies:** UAC-005. **Background:** Version 1 and preceding modules.

**Formal target and assumptions.** If F^[n](x)=z, prove G^[n](q x)=q z. If F^[p](x)=x for p>0, prove q x is periodic with period p (not necessarily minimal). If an orbit enters an invariant target A and q maps A into B, its image enters B.

**Theory.** Apply PR005 directly. A quotient may collapse a nontrivial cycle into a fixed point and may hide distinctions relevant to the original conjecture. Reverse reachability is not asserted.

**Derivation, example, or research design.** If F^n x lies in q⁻¹(B), exactness implies G^n(qx)∈B, and conversely. If F^p x=x, then G^p(qx)=qx. A minimal positive macro period divides p: divide p by the minimal period and apply the composition law; a nonzero remainder would contradict minimality. A periodic macro image does not imply a periodic microstate; F may continue moving in the erased fiber.

**Machine-check status:** Partial or conditional Lean result; remaining obligations open. 

The following excerpt is from the checked source (surrounding section variables/imports are in Appendix A).

```lean
theorem uac008 {X Y : Type*} {F : X → X} {G : Y → Y} {q : X → Y}
    (h : ExactFactor F G q) (x : X) (n : Nat) (hx : trajectory F x n = x) :
    trajectory G (q x) n = q x := by
  rw [← (uac005 F G q).mp h n x, hx]
```


**Lean declarations and locations:** `UAC.uac008` (lines 71–75); `UAC.uac010` (lines 88–92).


**Scope and remaining acceptance criteria.** The listed subresult(s) compiled, but the complete original target is not fully formalized. The prose derivation remains an independently reviewable mathematical argument, not a machine certificate for omitted obligations. define Reachable and IsPeriodicPt or equivalent local predicates; prove image lemmas for arbitrary q; explicitly exhibit collapse of a two-cycle to a singleton. Acceptance: no false converse.


### UAC-009 — Finite deterministic recurrence and eventual periodicity

**Classification:** Proof. **Dependencies:** UAC-002. **Background:** Version 1 and preceding modules.

**Formal target and assumptions.** For nonempty finite X of cardinality N and F:X→X, every trajectory has indices 0≤i<j≤N with F^(i)x=F^(j)x. Its tail has period j−i.

**Theory.** The N+1 visited states cannot be distinct by pigeonhole. Apply F^(k) to the repeated equality to propagate it to all later times; iterate-addition gives the periodic tail. This proves recurrence on a finite space only, not convergence to one designated attractor or an unbounded integer map.

**Derivation, example, or research design.** The map from Fin(N+1) to X sending i to T\_F(x,i) cannot be injective because |X|=N. Choose i<j in the collision and put p=j−i>0. By trajectory addition, T\_F(x,i+k)=T\_F(T\_F(x,i),k)=T\_F(T\_F(x,j),k)=T\_F(x,j+k). Hence the suffix is periodic. This is a cardinality argument only for a finite carrier, and cannot prove the unbounded Collatz conjecture.

**Machine-check status:** Core mathematical theorem checked in Lean. 

The following excerpt is from the checked source (surrounding section variables/imports are in Appendix A).

```lean
theorem uac009_repeat {X : Type*} [Fintype X] (F : X → X) (x : X) :
    ∃ i j : Fin (Fintype.card X + 1), i ≠ j ∧ trajectory F x i = trajectory F x j := by
  classical
  by_contra h
  push Not at h
  have hi : Injective (fun i : Fin (Fintype.card X+1) => trajectory F x i) := by
    intro i j he
    by_contra hn
    exact h i j hn he
  have hc := Fintype.card_le_of_injective _ hi
  simp at hc
```


**Lean declarations and locations:** `UAC.uac009_repeat` (lines 76–87); `UAC.uac009_period` (lines 1083–1095).


**Scope and remaining acceptance criteria.** The core statement represented by the listed theorem(s) compiled. Any ancillary corollary, external model instantiation or implementation listed below is not automatically certified. use Fin (N+1), Fintype.card and pigeonhole/injectivity contradiction; prove the repeated-point lemma and eventual\_periodic. Acceptance: bound and nonzero period, with no assumption of invertibility.


### UAC-010 — Finite quotient with exact reachability certificate

**Classification:** Reduction. **Dependencies:** UAC-004, UAC-005, UAC-007, UAC-009. **Background:** Version 1 and preceding modules.

**Formal target and assumptions.** Given finite q and F and a proposed G, reduce validation of the entire observable-level execution to enumerating q(Fx)=G(qx) for each x and O(x)=o(qx). If checks pass, all horizons are certified.

**Theory.** Define executable checks using decidable equality and Finset.univ. Prove the check returns true iff every condition holds; combine PR005 and PR007. Use counterexamples when a check fails, rather than treating matching sample trajectories as proof.

**Derivation, example, or research design.** Let B be the target macro set. The exact reachability formula is ∃n, q(T\_F(x,n))∈B iff ∃n, T\_G(qx,n)∈B. On a finite Y, explore until B is visited or a macro state repeats. UAC-009 bounds the number of distinct visited states by |Y|. The certificate consists of the visited labels and checked successor equalities; a repetition with no target excludes future visits. If B is not saturated on microstates, this is not a certificate for the original target.

**Machine-check status:** Partial or conditional Lean result; remaining obligations open. 

The following excerpt is from the checked source (surrounding section variables/imports are in Appendix A).

```lean
theorem uac010 {X Y : Type*} {F : X → X} {G : Y → Y} {q : X → Y}
    (h : ExactFactor F G q) (A : Y → Prop) (x : X) :
    (∃ n, A (q (trajectory F x n))) ↔ ∃ n, A (trajectory G (q x) n) := by
  simp_rw [(uac005 F G q).mp h]
```


**Lean declarations and locations:** `UAC.uac010` (lines 88–92).


**Scope and remaining acceptance criteria.** The listed subresult(s) compiled, but the complete original target is not fully formalized. The prose derivation remains an independently reviewable mathematical argument, not a machine certificate for omitted obligations. build a boolean checker, theorem check\_sound, check\_complete, and tests on Fin n. Acceptance: produce a witness of failure or a certified quotient; proof not a mere external script.



## Part II — Stochastic coarse-graining


### UAC-011 — Finite probability vector and row-stochastic transition kernel

**Classification:** Definition. **Dependencies:** None (foundation). **Background:** [17].

**Formal target and assumptions.** For finite nonempty X, define a probability vector μ:X→ℝ with μ(x)≥0 and ∑ₓ μ(x)=1. Define P:X→X→ℝ row-stochastic if each row is a probability vector, and evolution (μP)(z)=∑ₓ μ(x)P(x,z).

**Theory.** This is the minimal finite state setting of the paper. Use a row-vector convention consistently. Nonnegativity and normalization are part of data; the model does not assume reversible or continuous dynamics. For executable instances, permit rational entries with cast lemmas.

**Derivation, example, or research design.** A probability law is a vector in the simplex: nonnegative entries with sum one. Kernels are typed rectangular arrays P:X×Y→K; a square kernel is an endomorphism in stochastic dynamics. Define row action (pP)(y)=Σ\_x p(x)P(x,y). All stochastic algebra below works over an ordered field, in particular exact rationals and real probabilities, when finite sums are used. A matrix not normalized row-wise is not a Markov kernel.

**Machine-check status:** Lean definition or typed interface checked. 

The following excerpt is from the checked source (surrounding section variables/imports are in Appendix A).

```lean
def Prob (p : X → K) : Prop := (∀ x, 0 ≤ p x) ∧ ∑ x, p x = 1
```


**Lean declarations and locations:** `UAC.Prob` (lines 115–115); `UAC.Kernel` (lines 116–116); `UAC.evolve` (lines 117–117); `UAC.comp` (lines 118–119).


**Scope and remaining acceptance criteria.** The typed definitions/interface compiled. Theorems about actual representations or analytic structures must be supplied separately. define FinProb and FinKernel (or reuse existing Mathlib structures after checking). Prove extensionality by entry equality. Acceptance: identity and uniform/constant-row examples, with assumptions [Fintype X] and [Nonempty X] where required.


### UAC-012 — Stochastic evolution preserves normalization and positivity

**Classification:** Proof. **Dependencies:** UAC-011. **Background:** [17].

**Formal target and assumptions.** Prove μP is a probability vector if μ and every row of P are. Prove ∑_z∑_x μ(x)P(x,z)=1.

**Theory.** Nonnegativity follows termwise; swap finite sums, factor μ(x), apply row normalization, then μ normalization. This supplies the closure of a one-step model before discussing macrostates.

**Derivation, example, or research design.** Each summand p(x)P(x,y)≥0. Interchange finite sums and distribute: Σ\_y (pP)(y)=Σ\_x p(x)Σ\_y P(x,y)=Σ\_x p(x)=1. Hence the simplex is invariant, so stochastic iteration remains well typed at every finite horizon. No limit exchange or independence assumption is needed.

**Machine-check status:** Core mathematical theorem checked in Lean. 

The following excerpt is from the checked source (surrounding section variables/imports are in Appendix A).

```lean
theorem uac012 {p : X → K} {P : X → Y → K} (hp : Prob p) (hP : Kernel P) :
    Prob (evolve p P) := by
  constructor
  · intro y
    exact sum_nonneg fun x _ => mul_nonneg (hp.1 x) ((hP x).1 y)
  · unfold evolve
    rw [sum_comm]
    simp_rw [← mul_sum_uac, fun x => (hP x).2, mul_one]
    exact hp.2
```


**Lean declarations and locations:** `UAC.uac012` (lines 120–129).


**Scope and remaining acceptance criteria.** The core statement represented by the listed theorem(s) compiled. Any ancillary corollary, external model instantiation or implementation listed below is not automatically certified. finite sum nonnegativity; Finset sum commutation and distributivity. Acceptance: construct an updated FinProb, with no positivity restriction on every entry (zeros permitted).


### UAC-013 — Pushforward distribution along a finite coarse map

**Classification:** Proof. **Dependencies:** UAC-011. **Background:** [17].

**Formal target and assumptions.** For q:X→Y, define q\_\*μ(b)=∑_{x:q(x)=b} μ(x). Show it is a probability vector and (r∘q)\_\*μ = r\_\*(q\_\*μ).

**Theory.** Fibers form a disjoint exhaustive partition of X, including empty fibers of unused labels. Summing over labels counts every x exactly once. Composition follows by rearranging the nested finite sum. Surjectivity is not needed for pushforward itself.

**Derivation, example, or research design.** Introduce B\_q(x,b)=1 if qx=b and 0 otherwise. Each row has one unit entry, so pB\_q is a probability vector. It is the pushforward q\_\*p because all terms outside the fiber vanish. For r:Y→Z, (B\_q B\_r)(x,c)=Σ\_b B\_q(x,b)B\_r(b,c)=B\_r(qx,c)=B_{r∘q}(x,c). Associativity proves composition. The construction also works for non-surjective q; unused labels get mass zero.

**Machine-check status:** Core mathematical theorem checked in Lean. 

The following excerpt is from the checked source (surrounding section variables/imports are in Appendix A).

```lean
theorem uac013 [DecidableEq Y] (q : X → Y) {p : X → K} (hp : Prob p) :
    Prob (push q p) := uac012 hp (indicator_kernel q)
```


**Lean declarations and locations:** `UAC.indicator` (lines 130–131); `UAC.push` (lines 132–133); `UAC.indicator_kernel` (lines 134–142); `UAC.uac013` (lines 143–145); `UAC.uac013_comp` (lines 265–273).


**Scope and remaining acceptance criteria.** The core statement represented by the listed theorem(s) compiled. Any ancillary corollary, external model instantiation or implementation listed below is not automatically certified. define pushProb via filter or sum-if, prove normalization, nonnegativity and push\_comp. Acceptance: allow non-surjective q and explicitly test a label of zero mass.


### UAC-014 — Projected microscopic transition rows and lumpability predicate

**Classification:** Definition. **Dependencies:** UAC-011, UAC-013. **Background:** [17].

**Formal target and assumptions.** Let R\_q(x,b)=∑_{z:q(z)=b}P(x,z). Define StrongLumpable(P,q) to mean q(x)=q(x') implies R\_q(x,b)=R\_q(x',b) for all labels b.

**Theory.** R\_q is the distribution of the next observed macrostate from a specific microstate. Equality of full microstate rows is unnecessary; only their projected rows must agree. Each R\_q(x,·) is a probability distribution by PR013.

**Derivation, example, or research design.** The projected row R\_q(x,·)=P(x,·)B\_q is itself normalized. Strong lumpability asks equality of these rows whenever qx=qz. This differs from weak lumpability, which only requires a selected initial distribution to yield a Markov image. A disagreement at one pair and destination label invalidates the stronger property; no history model can masquerade as a uniform memoryless law.

**Machine-check status:** Lean definition or typed interface checked. 

The following excerpt is from the checked source (surrounding section variables/imports are in Appendix A).

```lean
def Row [DecidableEq Y] (P : X → X → K) (q : X → Y) (x : X) : Y → K := push q (P x)
```


**Lean declarations and locations:** `UAC.Row` (lines 156–156); `UAC.Lumpable` (lines 157–159).


**Scope and remaining acceptance criteria.** The typed definitions/interface compiled. Theorems about actual representations or analytic structures must be supplied separately. define projectRow and lumpable; prove projectedRow\_normalized. Acceptance: deterministic kernels with q congruent satisfy the predicate; show a non-lumpable pair via one unequal projected coordinate.


### UAC-015 — Representative-independent macro kernel

**Classification:** Reduction. **Dependencies:** UAC-014. **Background:** [17].

**Formal target and assumptions.** Assume StrongLumpable(P,q) and q surjective. Construct Q(a,b)=R\_q(s(a),b), where s is any section q∘s=id. Show Q(a,b)=R\_q(x,b) whenever q(x)=a, and that Q does not depend on s.

**Theory.** Use q(s(a))=a and the defining equality. Each row is normalized and nonnegative by PR014; uniqueness follows from surjectivity. This is the central construction of the paper's proposition.

**Derivation, example, or research design.** Choose a section s:Y→X (q∘s=id). Define Q(a,·)=R\_q(s(a),·). The equality on each fiber implies R\_q(x,·)=Q(qx,·). Each row is a pushforward of a P row, hence nonnegative and normalized by UAC-013. If Q' also works, evaluate at s(a) to get Q'(a)=Q(a) for every a. Choice is noncomputable for general types but can be implemented by finite representative search over explicit finite carriers.

**Machine-check status:** Core mathematical theorem checked in Lean. 

The following excerpt is from the checked source (surrounding section variables/imports are in Appendix A).

```lean
theorem uac015 [DecidableEq Y] {P : X → X → K} {q : X → Y}
    (hP : Kernel P) (h : Lumpable P q) (s : Y → X) (hs : ∀ y, q (s y) = y) :
    ∃! Q : Y → Y → K, Kernel Q ∧ ∀ x, Row P q x = Q (q x) := by
  let Q := fun y => Row P q (s y)
  refine ⟨Q, ⟨fun y => uac013 q (hP (s y)), fun x => h x (s (q x)) (hs (q x)).symm⟩, ?_⟩
  intro Q' hQ'
  funext y b
  have h' := congrFun (hQ'.2 (s y)) b
  rw [hs y] at h'
  exact h'.symm
```


**Lean declarations and locations:** `UAC.uac015` (lines 160–170).


**Scope and remaining acceptance criteria.** The core statement represented by the listed theorem(s) compiled. Any ancillary corollary, external model instantiation or implementation listed below is not automatically certified. define macroKernel from explicit section, prove row agreement and extensional equality for two sections; add existential version obtained by choice. Acceptance: no need to assign arbitrary transition probabilities to missing labels because q is assumed surjective.


### UAC-016 — One-step intertwining of microscopic and macroscopic distributions

**Classification:** Proof. **Dependencies:** UAC-012, UAC-013, UAC-015. **Background:** [17].

**Formal target and assumptions.** Prove q\_\*(μP)=(q\_\*μ)Q for every probability μ whenever P is lumpable and Q derived. Equivalently, for indicator matrix B(x,b)=1 when q(x)=b and 0 otherwise, PB=BQ.

**Theory.** Expand coordinate b, swap sums, replace R\_q(x,b) by Q(q x,b), and group by a=q x. This demonstrates that the macro prediction depends only on the coarse input, even if microscopic distributions differ.

**Derivation, example, or research design.** For every x,b, (PB\_q)(x,b)=R\_q(x,b)=Q(qx,b)=(B\_qQ)(x,b). Multiply on the left by any row p and use associativity: (pP)B\_q=p(PB\_q)=p(B\_qQ)=(pB\_q)Q. This finite identity does not require the initial law to have full support and in fact holds for all row vectors. If interpreted probabilistically, p must be a valid law.

**Machine-check status:** Core mathematical theorem checked in Lean. 

The following excerpt is from the checked source (surrounding section variables/imports are in Appendix A).

```lean
theorem uac016 [DecidableEq Y] {P : X → X → K} {Q : Y → Y → K} {q : X → Y}
    (h : ∀ x, Row P q x = Q (q x)) (p : X → K) :
    push q (evolve p P) = evolve (push q p) Q := by
  unfold push
  rw [uac021_assoc, uac021_assoc]
  congr 1
  funext x y
  change Row P q x y = _
  rw [h x]
  simp only [comp, evolve, indicator, ite_mul, one_mul, zero_mul]
  exact (delta_sum (q x) (fun b => Q b y)).symm
```


**Lean declarations and locations:** `UAC.uac016` (lines 171–182).


**Scope and remaining acceptance criteria.** The core statement represented by the listed theorem(s) compiled. Any ancillary corollary, external model instantiation or implementation listed below is not automatically certified. prove push\_step\_intertwine by finite-sum algebra; optionally define B using Matrix over ℝ and show PB=BQ (separate lemma). Acceptance: exact equality for every μ, no division by possibly zero class mass.


### UAC-017 — All-time projection theorem

**Classification:** Proof. **Dependencies:** UAC-016. **Background:** [17].

**Formal target and assumptions.** For μ₀ on X and ν₀=q\_\*μ₀, prove q\_\*(μ₀P^t)=ν₀Q^t for every t∈ℕ. The theorem also holds for each starting point distribution δₓ.

**Theory.** Induct on t, replace the microscopic next-step pushforward with the macro update using PR016, then apply the induction hypothesis. Matrix powers are interchangeable with iterated distribution updates after a composition lemma.

**Derivation, example, or research design.** Let p\_t=p₀P^t and r\_t=(q\_\*p₀)Q^t. The case t=0 is the definition. Apply UAC-016 to p\_t and the induction hypothesis to obtain q\_\*p_{t+1}=(q\_\*p\_t)Q=r\_tQ=r_{t+1}. This is the deterministic commuting square on the carrier of probability vectors and justifies using an abstract iteration lemma rather than repeated matrix multiplication proofs.

**Machine-check status:** Core mathematical theorem checked in Lean. 

The following excerpt is from the checked source (surrounding section variables/imports are in Appendix A).

```lean
theorem uac017 [DecidableEq Y] {P : X → X → K} {Q : Y → Y → K} {q : X → Y}
    (h : ∀ x, Row P q x = Q (q x)) (p : X → K) (n : Nat) :
    push q (trajectory (fun a => evolve a P) p n) =
      trajectory (fun a => evolve a Q) (push q p) n :=
  (uac005 (fun a => evolve a P) (fun a => evolve a Q) (push q)).mp (uac016 h) n p
```


**Lean declarations and locations:** `UAC.uac017` (lines 183–188).


**Scope and remaining acceptance criteria.** The core statement represented by the listed theorem(s) compiled. Any ancillary corollary, external model instantiation or implementation listed below is not automatically certified. define iterated distributions by recursion; prove t=0/succ identities and projection\_all\_times. Acceptance: arbitrary finite P,Q satisfying explicit assumptions, and all time horizons. This is the most immediately valuable Lean target from the paper.


### UAC-018 — One-step closure necessity using point masses

**Classification:** Proof. **Dependencies:** UAC-013, UAC-014. **Background:** [17].

**Formal target and assumptions.** Assume a fixed Q on Y satisfies q\_\*(μP)=(q\_\*μ)Q for every μ. Show P is strongly lumpable with respect to q, without requiring q surjective for the necessity direction.

**Theory.** Take μ=δₓ and δ\_z where q(x)=q(z). Both coarse input distributions are δ\_(q x); equality implies their projected next-step rows equal. Conversely, one unequal coordinate supplies a constructive refutation of any common Q.

**Derivation, example, or research design.** Suppose closure holds for every probability vector. Take p=δ\_x, the vector concentrated at x. Then q\_\*(δ\_x P)=R\_q(x,·), and (q\_\*δ\_x)Q=Q(qx,·). Thus R\_q(x,·)=Q(qx,·). Equal q labels imply equal projected rows. Failure of lumpability is exhibited by two point-mass initializations; it cannot be repaired by choosing another fixed Q.

**Machine-check status:** Core mathematical theorem checked in Lean. 

The following excerpt is from the checked source (surrounding section variables/imports are in Appendix A).

```lean
theorem uac018 [DecidableEq X] [DecidableEq Y] {P : X → X → K} {Q : Y → Y → K} {q : X → Y}
    (h : ∀ p : X → K, Prob p → push q (evolve p P) = evolve (push q p) Q) :
    ∀ x, Row P q x = Q (q x) := by
  intro x
  let p : X → K := indicator id x
  have hp : Prob p := indicator_kernel id x
  have he : evolve p P = P x := by
    funext z
    simp only [p, evolve, indicator, id_eq, ite_mul, one_mul, zero_mul]
    exact delta_sum x (fun j => P j z)
  have hpush : push q p = indicator id (q x) := by
    funext b
    simp only [p, push, evolve, indicator, id_eq, ite_mul, one_mul, zero_mul]
    exact delta_sum x (fun j => if q j = b then 1 else 0)
  have hh := h p hp
  rw [he, hpush] at hh
-- continued in Appendix A / UAC.lean
```


**Lean declarations and locations:** `UAC.uac018` (lines 189–210).


**Scope and remaining acceptance criteria.** The core statement represented by the listed theorem(s) compiled. Any ancillary corollary, external model instantiation or implementation listed below is not automatically certified. define Dirac on a finite type with decidable equality; prove push\_dirac and dirac\_step; conclude lumpable\_of\_commute. Acceptance: necessity for all starting distributions, not just a fixed stationary initialization.


### UAC-019 — Strong lumpability iff exact predictive closure

**Classification:** Proof. **Dependencies:** UAC-015, UAC-016, UAC-018. **Background:** [17].

**Formal target and assumptions.** For surjective q, prove StrongLumpable(P,q) ↔ ∃! row-stochastic Q, ∀μ, q\_\*(μP)=(q\_\*μ)Q. Also show equivalence with the every-horizon statement.

**Theory.** Combine PR015 construction and uniqueness, PR016 sufficiency, and PR018 necessity; PR017 supplies all times and n=1 the reverse. This is a standard strong lumpability characterization, not a claimed original theorem.

**Derivation, example, or research design.** Combine UAC-015 and UAC-016 for existence and UAC-018 for necessity. The uniqueness calculation uses surjectivity: for a choose its preimage x and read Q(a)=R\_q(x,·). Equivalence with every horizon follows from UAC-017 and evaluation at t=1. This established finite-chain theorem is foundational here, not a novel Markov result.

**Machine-check status:** Core mathematical theorem checked in Lean. 

The following excerpt is from the checked source (surrounding section variables/imports are in Appendix A).

```lean
theorem uac019 [DecidableEq X] [DecidableEq Y] {P : X → X → K} {q : X → Y}
    (hP : Kernel P) (s : Y → X) (hs : ∀ y, q (s y) = y) :
    Lumpable P q ↔ ∃! Q : Y → Y → K, Kernel Q ∧
      ∀ p : X → K, Prob p → push q (evolve p P) = evolve (push q p) Q := by
  have equiv (Q : Y → Y → K) :
      (Kernel Q ∧ ∀ x, Row P q x = Q (q x)) ↔
      (Kernel Q ∧ ∀ p : X → K, Prob p → push q (evolve p P) = evolve (push q p) Q) := by
    constructor
    · rintro ⟨hk, hh⟩
      exact ⟨hk, fun p _ => uac016 hh p⟩
    · rintro ⟨hk, hh⟩
      exact ⟨hk, uac018 hh⟩
  constructor
  · intro h
    obtain ⟨Q,hQ,hu⟩ := uac015 hP h s hs
    exact ⟨Q,(equiv Q).mp hQ, fun R hR => hu R ((equiv R).mpr hR)⟩
-- continued in Appendix A / UAC.lean
```


**Lean declarations and locations:** `UAC.uac019` (lines 211–230).


**Scope and remaining acceptance criteria.** The core statement represented by the listed theorem(s) compiled. Any ancillary corollary, external model instantiation or implementation listed below is not automatically certified. compose earlier lemmas rather than reproducing finite sums. Acceptance: theorem plus uniqueness explicitly, with regressions for a valid and invalid partition.


### UAC-020 — Path probability and the macro Markov property

**Classification:** Proof. **Dependencies:** UAC-011, UAC-014, UAC-015. **Background:** [17].

**Formal target and assumptions.** For any finite path labels a₀,…,a\_t with positive path probability, prove Pr(Y\_(t+1)=b | Y₀=a₀,…,Y\_t=a\_t)=Q(a\_t,b) when P is strongly lumpable. State the multiplication rule without division for all histories.

**Theory.** Sum over microscopic paths consistent with the labels. For each path ending at x with q(x)=a\_t, sum over its next microscopic state in fiber b; PR015 gives the common factor Q(a\_t,b). Thus joint path probability equals prefix probability times Q. For zero-probability histories the product identity still holds, but conditional probability is not defined by division.

**Derivation, example, or research design.** Let H denote a coarse history ending in a. For each microstate x in the fiber, let w\_x=Pr(H,X\_t=x). By the microscopic Markov property Pr(H,Y_{t+1}=b)=Σ_{qx=a} w\_x R\_q(x,b)=Q(a,b)Σ\_xw\_x=Q(a,b)Pr(H). If Pr(H)>0 divide by it; if it is zero the multiplication equality remains true. Repeating gives the path probability ν₀(a₀)∏_{i<t}Q(a\_i,a_{i+1}). This verifies only the macro process induced by a valid micro Markov law.

**Machine-check status:** Partial or conditional Lean result; remaining obligations open. 

The following excerpt is from the checked source (surrounding section variables/imports are in Appendix A).

```lean
theorem uac020 {I : Type*} [Fintype I] (w p : I → ℚ) (Q : ℚ)
    (h : ∀ i, p i = Q) : (∑ i, w i*p i) = (∑ i, w i)*Q := by
  simp_rw [h, sum_mul_uac]
```


**Lean declarations and locations:** `UAC.uac020` (lines 830–833).


**Scope and remaining acceptance criteria.** The listed subresult(s) compiled, but the complete original target is not fully formalized. The prose derivation remains an independently reviewable mathematical argument, not a machine certificate for omitted obligations. start with finite paths encoded as lists or Fin (t+1)→X; define cylinder path weights and constrained sum; prove extension factorization before conditional corollary. Acceptance: all initial μ; explicit positive-denominator condition.


### UAC-021 — Composition of stochastic kernels and matrix powers

**Classification:** Proof. **Dependencies:** UAC-011, UAC-012. **Background:** [17].

**Formal target and assumptions.** Define (PQ)(x,z)=∑ᵧP(x,y)Q(y,z) for compatible row-stochastic kernels. Prove stochasticity, associativity, identity, and μ(PQ)=(μP)Q.

**Theory.** Nonnegativity follows termwise; normalization and associativity follow exchanging finite sums and applying row sums. This supports matrix-power computation and typed transitions between different state spaces.

**Derivation, example, or research design.** Associativity follows by expansion: ((pP)Q)(z)=Σ\_yΣ\_x p(x)P(x,y)Q(y,z)=Σ\_x p(x)Σ\_y P(x,y)Q(y,z). The same argument with p a row of another kernel proves kernel associativity. The rectangular identity matrix is the Kronecker delta on the matching carrier. Since a row of PQ is the evolution of a P-row by Q, UAC-012 proves stochasticity. The result makes stochastic scale-composition mechanically auditable.

**Machine-check status:** Partial or conditional Lean result; remaining obligations open. 

The following excerpt is from the checked source (surrounding section variables/imports are in Appendix A).

```lean
theorem uac021_assoc (p : X → K) (P : X → Y → K) (Q : Y → Z → K) :
    evolve (evolve p P) Q = evolve p (comp P Q) := by
  funext z
  simp only [evolve, comp]
  simp_rw [sum_mul_uac, mul_sum_uac, mul_assoc]
  exact sum_comm
```


**Lean declarations and locations:** `UAC.uac021_assoc` (lines 146–152); `UAC.uac021_kernel` (lines 153–155).


**Scope and remaining acceptance criteria.** The listed subresult(s) compiled, but the complete original target is not fully formalized. The prose derivation remains an independently reviewable mathematical argument, not a machine certificate for omitted obligations. use Finset.sum\_comm and multiplication distribution, or bridge to Matrix.mul\_apply. Acceptance: type-correct composition X→Y→Z, identity and normalization, plus equivalence of iteration and powers.


### UAC-022 — Composition of strongly lumpable scales

**Classification:** Proof. **Dependencies:** UAC-016, UAC-021. **Background:** [17].

**Formal target and assumptions.** Suppose q:X→Y strongly lumps P into Q and r:Y→Z strongly lumps Q into J. Show r∘q strongly lumps P into J, assuming both maps surjective for uniqueness.

**Theory.** For every μ, (r∘q)\_\*(μP)=r\_\*(q\_\*(μP))=r\_\*((q\_\*μ)Q)=((r∘q)\_\*μ)J. PR018 yields the predicate and PR019 uniqueness. This turns multi-layer predictive abstraction into a compositional proof.

**Derivation, example, or research design.** Use B_{r∘q}=B\_qB\_r. From PB\_q=B\_qQ and QB\_r=B\_rJ obtain PB\_qB\_r=B\_qQB\_r=B\_qB\_rJ, so the projected row for r∘q equals J(r(qx)). Surjectivity gives uniqueness, not sufficiency. Intermediate compression can be composed without retaining microscopic states, provided the two closures act on matching time steps and state domains.

**Machine-check status:** Core mathematical theorem checked in Lean. 

The following excerpt is from the checked source (surrounding section variables/imports are in Appendix A).

```lean
theorem uac022 [DecidableEq Y] [DecidableEq Z]
    {P : X → X → K} {Q : Y → Y → K} {J : Z → Z → K} {q : X → Y} {r : Y → Z}
    (h : ∀ x, Row P q x = Q (q x)) (hr : ∀ y, Row Q r y = J (r y)) :
    ∀ x, Row P (r ∘ q) x = J ((r ∘ q) x) := by
  intro x
  change push (r ∘ q) (P x) = J (r (q x))
  rw [uac013_comp]
  change push r (Row P q x) = _
  rw [h x]
  exact hr (q x)
```


**Lean declarations and locations:** `UAC.uac022` (lines 274–284); `UAC.uac013_comp` (lines 265–273).


**Scope and remaining acceptance criteria.** The core statement represented by the listed theorem(s) compiled. Any ancillary corollary, external model instantiation or implementation listed below is not automatically certified. rewrite with push\_comp and intertwine, then apply necessity. Acceptance: three different finite types, demonstrate that source and destination kernels have appropriate row dimensions.


### UAC-023 — Stationary distribution projection

**Classification:** Proof. **Dependencies:** UAC-016. **Background:** [17].

**Formal target and assumptions.** If μP=μ, show ν=q\_\*μ satisfies νQ=ν under exact closure. More generally, periodic distributions project to periodic macro-distributions, with possibly smaller periods.

**Theory.** Apply pushforward to the stationarity equality and use the intertwining identity. A stationary macro-distribution need not uniquely lift, and arbitrary micro-distributions lifting it need not be stationary. This is important when using coarse attractors to describe persistence.

**Derivation, example, or research design.** If pP=p, take ν=q\_\*p. Then νQ=q\_\*(pP)=q\_\*p=ν. If pP^k=p, iterate UAC-017 to obtain νQ^k=ν. Distinct micro stationary laws may project to the same macro law; uniqueness of the macro stationary law does not imply micro uniqueness. The argument does not prove irreducibility or convergence to stationarity.

**Machine-check status:** Core mathematical theorem checked in Lean. 

The following excerpt is from the checked source (surrounding section variables/imports are in Appendix A).

```lean
theorem uac023 [DecidableEq Y] {P : X → X → K} {Q : Y → Y → K} {q : X → Y}
    (h : ∀ x, Row P q x = Q (q x)) {p : X → K} (hp : evolve p P = p) :
    evolve (push q p) Q = push q p := by rw [← uac016 h, hp]
```


**Lean declarations and locations:** `UAC.uac023` (lines 231–234); `UAC.uac017` (lines 183–188).


**Scope and remaining acceptance criteria.** The core statement represented by the listed theorem(s) compiled. Any ancillary corollary, external model instantiation or implementation listed below is not automatically certified. define IsStationary; prove stationary\_push and periodic\_push using PR017 for the latter. Acceptance: explicit counterexample to the claim that every lift is stationary; avoid asserting nonexistence of any stationary lift.


### UAC-024 — Partition refinement algorithm for coarsest compatible refinement

**Classification:** Reduction. **Dependencies:** UAC-014, UAC-019. **Background:** [17].

**Formal target and assumptions.** For finite rational P and an initial partition Π₀ preserving required observables, split each class according to its vector of transition sums to current classes. Iterate until no split occurs. Prove termination and that the stable partition is the coarsest strongly lumpable refinement of Π₀.

**Theory.** Each strict split increases the number of nonempty blocks, bounded by |X|. For minimality, any stable refinement of the initial partition refines every intermediate partition: if two states share a stable fine block, their transition sums to unions of fine blocks agree. At a fixed point, equality of signatures is exactly lumpability.

**Derivation, example, or research design.** Represent a partition by the equivalence relation R. The refinement R' retains R(x,z) and adds equality of sums to every R-block. If strict, some block splits and the block count increases by at least one; a finite N-state space permits at most N−1 strict splits. If S is any stable refinement, each coarse R-block is a disjoint union of S-blocks, hence S-equivalent states have equal sums to it. Inductively S refines every iterate. At a fixed point R'=R, stability follows, so R is the coarsest stable refinement. The finite algorithm has exact equality checks and no model-dependent convergence assumption.

**Machine-check status:** Statement/interface checked; proof not checked in Lean. 

The following excerpt is from the checked source (surrounding section variables/imports are in Appendix A).

```lean
def Refinement {X : Type*} (fine coarse : X → X → Prop) : Prop :=
  ∀ x y, fine x y → coarse x y
```


**Lean declarations and locations:** `UAC.Refinement` (lines 963–964); `UAC.StablePartition` (lines 965–968); `UAC.CoarsestStable` (lines 969–973).


**Scope and remaining acceptance criteria.** The statement or relevant abstract interface compiled. The full proof is not claimed to have passed Lean; a supplied operation must be instantiated and its required laws proved. represent partitions by equivalence relations or canonical label maps; rational equality makes signatures decidable. Prove refinement invariant, termination via decreasing |X|−#blocks, stability and coarseness. Acceptance: no floating equality test, preserve initial observations.


### UAC-025 — Executable rational lumpability checker and failure witness

**Classification:** Verification. **Dependencies:** UAC-014, UAC-019. **Background:** [17].

**Formal target and assumptions.** For a proposed partition q and rational stochastic matrix P, enumerate all x,z in the same fiber and b∈Y, checking exact equality of projected sums. Return pass or a triple (x,z,b) proving inequality.

**Theory.** Finite universal quantification is decidable; pass iff StrongLumpable. The witness has an operational interpretation: two identical observed states differ at time one, so no common exact macro law can serve every initial distribution. Separate calculation cost from proof.

**Derivation, example, or research design.** Loop over x,z,b; if qx=qz but projected row entries differ, return the triple and the two exact rational entries. If the loop finishes, every quantified equality holds. The Boolean certificate is equivalent to the logical predicate by decision soundness. Example: all three rows (1/2,0,1/2) with labels (0,0,1) pass. Changing the second row to (0,0,1) fails at (0,1,label 1). This independent checker produces the actual witness and the Lean Boolean verifies pass/fail.

**Machine-check status:** Partial or conditional Lean result; remaining obligations open. 

The following excerpt is from the checked source (surrounding section variables/imports are in Appendix A).

```lean
theorem uac025 {n m : Nat} (P : Fin n → Fin n → ℚ) (q : Fin n → Fin m) :
    checkPartition P q = true ↔ Lumpable P q := by
  unfold checkPartition Lumpable
  simp only [decide_eq_true_eq]
  constructor
  · intro h x z hz
    funext b
    exact h x z hz b
  · intro h x z hz b
    exact congrFun (h x z hz) b
```


**Lean declarations and locations:** `UAC.checkPartition` (lines 798–799); `UAC.uac025` (lines 800–810); `UAC.uac025_good` (lines 1128–1128); `UAC.uac025_bad` (lines 1129–1131).


**Scope and remaining acceptance criteria.** The listed subresult(s) compiled, but the complete original target is not fully formalized. The prose derivation remains an independently reviewable mathematical argument, not a machine certificate for omitted obligations. build a computable checker over Fin n and ℚ; prove soundness/completeness and witness correctness, cast theorem to ℝ where needed. Acceptance: small verified positive and negative examples; use native\_decide only on concrete decidable computations, not arbitrary real equations.



## Part III — Approximate closure and error bounds


### UAC-026 — Total variation distance for finite distributions

**Classification:** Definition. **Dependencies:** UAC-011. **Background:** [17].

**Formal target and assumptions.** Define TV(μ,ν)=½∑ₓ |μ(x)−ν(x)| on finite probability vectors. Specify equality componentwise. For rational vectors define an exact executable version.

**Theory.** The distance measures distinguishability under bounded event tests, independent of coordinate order. Include bounds 0≤TV≤1 as a later proof target. The factor ½ is essential to match the usual probability convention.

**Derivation, example, or research design.** For finite p,q set TV(p,q)=Σ\_x|p(x)−q(x)|/2. It is half the ℓ¹ distance and equals the largest absolute difference of event probabilities for normalized laws: let A collect positive differences and observe Σ(p−q)=0. The positive and negative masses coincide and equal TV. The same formula is algebraically defined on arbitrary vectors but the bound by one requires probability normalization.

**Machine-check status:** Lean definition or typed interface checked. 

The following excerpt is from the checked source (surrounding section variables/imports are in Appendix A).

```lean
def TV (p q : X → K) : K := (∑ x, |p x - q x|) / 2
```


**Lean declarations and locations:** `UAC.TV` (lines 235–235).


**Scope and remaining acceptance criteria.** The typed definitions/interface compiled. Theorems about actual representations or analytic structures must be supplied separately. define tv with real absolute value and finite sums; register distribution extensionality. Acceptance: examples TV(δ₀,δ₁)=1 and TV(μ,μ)=0; separate definition from metric proof.


### UAC-027 — Total variation is a bounded metric

**Classification:** Proof. **Dependencies:** UAC-026. **Background:** [17].

**Formal target and assumptions.** Prove symmetry, triangle inequality, identity of indiscernibles, and 0≤TV≤1. For the upper bound use |a−b|≤a+b for nonnegative entries.

**Theory.** The triangle is obtained pointwise, then summed. A sum of nonnegative terms is zero iff every term is zero. Normalization gives ∑μ+∑ν=2. These facts are prerequisites for accumulated error estimates.

**Derivation, example, or research design.** Nonnegativity follows from |u|≥0. Symmetry uses |a−b|=|b−a|; triangle uses |p−r|≤|p−q|+|q−r| termwise and finite summation. If TV=0 every nonnegative term vanishes, yielding p=q. For normalized nonnegative vectors, |p−q|≤p+q, so TV≤(1+1)/2=1. These metric facts are the prerequisites for certified approximate compression.

**Machine-check status:** Core mathematical theorem checked in Lean. 

The following excerpt is from the checked source (surrounding section variables/imports are in Appendix A).

```lean
theorem uac027_bound {p q : X → K} (hp : Prob p) (hq : Prob q) : TV p q ≤ 1 := by
  unfold TV
  have h : (∑ x, |p x - q x|) ≤ ∑ x, (p x + q x) := by
    apply sum_le_sum
    intro x _
    rw [abs_le]
    constructor <;> linarith [hp.1 x,hq.1 x]
  rw [sum_add_distrib,hp.2,hq.2] at h
  linarith
```


**Lean declarations and locations:** `UAC.tv_nonneg` (lines 236–238); `UAC.tv_symm` (lines 239–241); `UAC.tv_triangle` (lines 242–247); `UAC.tv_zero_iff` (lines 285–296); `UAC.uac027_bound` (lines 248–257).


**Scope and remaining acceptance criteria.** The core statement represented by the listed theorem(s) compiled. Any ancillary corollary, external model instantiation or implementation listed below is not automatically certified. prove tv\_nonneg, tv\_symm, tv\_triangle, tv\_eq\_zero\_iff, tv\_le\_one. Acceptance: arbitrary finite type and normalized probabilities, no unproved metric axioms or division by zero.


### UAC-028 — Mixture convexity inequality

**Classification:** Proof. **Dependencies:** UAC-026. **Background:** [17].

**Formal target and assumptions.** For weights w\_i≥0 summing to 1 and distributions μ\_i,ν\_i, show TV(∑ᵢw\_i μ\_i,∑ᵢw\_i ν\_i)≤∑ᵢw\_i TV(μ\_i,ν\_i).

**Theory.** Expand each coordinate; |∑w\_i(μ\_i−ν\_i)|≤∑w\_i|μ\_i−ν\_i|. Sum over coordinates and commute sums. If all rows differ from a target by at most ε, any mixture is within ε.

**Derivation, example, or research design.** For every destination b, |Σ\_x w\_x(p\_x(b)−q\_x(b))|≤Σ\_x w\_x|p\_x(b)−q\_x(b)| when w\_x≥0. Sum over b, commute the two sums and divide by two, obtaining the desired convexity inequality. Normalization of weights is not needed for the algebraic inequality; it is needed to interpret the mixtures as distributions and bound their TV by one.

**Machine-check status:** Core mathematical theorem checked in Lean. 

The following excerpt is from the checked source (surrounding section variables/imports are in Appendix A).

```lean
theorem uac028 (w : X → K) (p q : X → Y → K) (hw : ∀ x, 0 ≤ w x) :
    TV (evolve w p) (evolve w q) ≤ ∑ x, w x * TV (p x) (q x) := by
  unfold TV evolve
  have h : (∑ y, |(∑ x, w x*p x y) - ∑ x, w x*q x y|) ≤
      ∑ y, ∑ x, w x*|p x y-q x y| := by
    apply sum_le_sum
    intro y _
    rw [← sum_sub_distrib]
    simp_rw [← mul_sub]
    calc
      _ ≤ ∑ x, |w x*(p x y-q x y)| := abs_sum_le_sum_abs _ _
      _ = _ := sum_congr rfl fun x _ => abs_scale _ _ (hw x)
  rw [sum_comm] at h
  simp_rw [← mul_sum_uac] at h
  have hh := div_le_div_of_nonneg_right h (show (0:K) ≤ 2 by norm_num)
  convert hh using 1
-- continued in Appendix A / UAC.lean
```


**Lean declarations and locations:** `UAC.uac028` (lines 302–323).


**Scope and remaining acceptance criteria.** The core statement represented by the listed theorem(s) compiled. Any ancillary corollary, external model instantiation or implementation listed below is not automatically certified. define normalized mixture; derive inequality using finite sum absolute-value bounds. Acceptance: zero weights and both indexed families, not just two components.


### UAC-029 — Data processing by finite pushforward

**Classification:** Proof. **Dependencies:** UAC-013, UAC-026. **Background:** [17].

**Formal target and assumptions.** Prove TV(q\_\*μ,q\_\*ν)≤TV(μ,ν) for every q. If q is bijective, prove equality.

**Theory.** Apply triangle inequality to the sum inside each fiber, then use disjoint partition to count each microscopic coordinate once. Equality for a bijection follows singleton fibers or applying contraction to its inverse.

**Derivation, example, or research design.** For each b, q\_\*p(b)−q\_\*r(b)=Σ_{qx=b}(p(x)−r(x)); the absolute value is no larger than the sum of absolute values over that fiber. Summing across disjoint fibers yields TV contraction. A bijection gives one-element fibers and equality, or apply the inequality to the inverse as well. This formalizes information loss without inventing a physical entropy law.

**Machine-check status:** Partial or conditional Lean result; remaining obligations open. 

The following excerpt is from the checked source (surrounding section variables/imports are in Appendix A).

```lean
theorem uac029 [DecidableEq Y] (q : X → Y) (p r : X → K) :
    TV (push q p) (push q r) ≤ TV p r := uac030 p r (indicator_kernel q)
```


**Lean declarations and locations:** `UAC.uac029` (lines 344–346).


**Scope and remaining acceptance criteria.** The listed subresult(s) compiled, but the complete original target is not fully formalized. The prose derivation remains an independently reviewable mathematical argument, not a machine certificate for omitted obligations. develop finite sum absolute-value bound and sum over fibers; specialize to bijections. Acceptance: empty fiber labels and non-surjective q are permitted.


### UAC-030 — Markov kernel contraction in total variation

**Classification:** Proof. **Dependencies:** UAC-012, UAC-026. **Background:** [17].

**Formal target and assumptions.** For row-stochastic K:X→Y, prove TV(μK,νK)≤TV(μ,ν).

**Theory.** Expand |∑ₓ(μ(x)−ν(x))K(x,y)|, bound by ∑ₓ|μ(x)−ν(x)|K(x,y), exchange sums and use row normalization. This works for non-square kernels.

**Derivation, example, or research design.** Expand (pP−qP)(y)=Σ\_x(p−q)(x)P(x,y). Use the triangle inequality and P≥0 to bound the absolute value by Σ\_x|p−q|(x)P(x,y). Interchange sums, use Σ\_yP(x,y)=1, then divide by two. Equality can occur; strict contraction requires additional structure. In particular mixing cannot increase distinguishability in total variation.

**Machine-check status:** Core mathematical theorem checked in Lean. 

The following excerpt is from the checked source (surrounding section variables/imports are in Appendix A).

```lean
theorem uac030 (p q : X → K) {P : X → Y → K} (hP : Kernel P) :
    TV (evolve p P) (evolve q P) ≤ TV p q := by
  unfold TV evolve
  apply div_le_div_of_nonneg_right _ (by norm_num)
  calc
    _ ≤ ∑ y, ∑ x, |p x-q x| * P x y := by
      apply sum_le_sum
      intro y _
      rw [← sum_sub_distrib]
      simp_rw [← sub_mul]
      calc
        _ ≤ ∑ x, |(p x-q x)*P x y| := abs_sum_le_sum_abs _ _
        _ = _ := by
          apply sum_congr rfl
          intro x _
          rw [mul_comm (p x-q x), abs_scale _ _ ((hP x).1 y), mul_comm]
-- continued in Appendix A / UAC.lean
```


**Lean declarations and locations:** `UAC.uac030` (lines 324–343).


**Scope and remaining acceptance criteria.** The core statement represented by the listed theorem(s) compiled. Any ancillary corollary, external model instantiation or implementation listed below is not automatically certified. use positivity of K, triangle inequality and absolute-value multiplication, simplify row sums. Acceptance: proof over ℝ with all finite distributions; no assumed contractivity axiom.


### UAC-031 — Fiber diameter as certified closure defect

**Classification:** Definition. **Dependencies:** UAC-014, UAC-026, UAC-027. **Background:** [17].

**Formal target and assumptions.** For surjective q between nonempty finite sets define ε(P,q)=max_{q(x)=q(z)} TV(R\_q(x,·),R\_q(z,·)). Define EpsLumpable(P,q,ε) to require that bound for every same-fiber pair, and ε≥0.

**Theory.** The finite maximum includes (x,x), so exists and lies in [0,1]. For proofs use the predicate directly to avoid maximum-existence boilerplate; for rational experiments compute the maximum and witness.

**Derivation, example, or research design.** When the set of same-fiber pairs is nonempty and finite, the maximum exists and is attained. Define eps as that maximum and store its pair witness. It is in [0,1] by UAC-027 because projected rows are normalized. For eps=0 every same-fiber pair has TV zero, giving equality of projected rows. Empty state spaces require a separate convention and are excluded from this maximum definition.

**Machine-check status:** Lean definition or typed interface checked. 

The following excerpt is from the checked source (surrounding section variables/imports are in Appendix A).

```lean
def EpsLumpable [DecidableEq Y] (P : X → X → K) (q : X → Y) (eps : K) : Prop :=
  0 ≤ eps ∧ ∀ x z, q x = q z → TV (Row P q x) (Row P q z) ≤ eps
```


**Lean declarations and locations:** `UAC.EpsLumpable` (lines 258–260); `UAC.FiberBound` (lines 974–977).


**Scope and remaining acceptance criteria.** The typed definitions/interface compiled. Theorems about actual representations or analytic structures must be supplied separately. define predicate; computable max for rational data; prove equivalence to upper-bound predicate and zero iff StrongLumpable. Acceptance: exact computed example of nonzero defect.


### UAC-032 — Approximate macro kernel by representative or mixture

**Classification:** Reduction. **Dependencies:** UAC-015, UAC-028, UAC-031. **Background:** [17].

**Formal target and assumptions.** If EpsLumpable(P,q,ε), choose a representative s(a) or probability weights w\_a supported in q⁻¹(a), and define Q(a,·)=R\_q(s(a),·) or their mixture. Then TV(R\_q(x,·),Q(qx,·))≤ε for every x.

**Theory.** A representative is in the same fiber. For a mixture, each component is within ε of R\_q(x,·), so PR028 bounds the distance. Both constructions are stochastic; ε need not be optimal.

**Derivation, example, or research design.** For every x let a=qx. Since s(a) lies in the same fiber, TV(R\_x,R_{s(a)})≤eps directly from the definition. Q is normalized by UAC-013. For the mixture Q\_a=Σ\_z w\_a(z)R\_z, treat R\_x as a constant family and apply UAC-028: TV(R\_x,Q\_a)≤Σ\_z w\_a(z)eps=eps. A mixture may improve actual error, but the diameter is already a uniform certificate.

**Machine-check status:** Partial or conditional Lean result; remaining obligations open. 

The following excerpt is from the checked source (surrounding section variables/imports are in Appendix A).

```lean
theorem uac032 [DecidableEq Y] {P : X → X → K} {q : X → Y} {eps : K}
    (h : EpsLumpable P q eps) (s : Y → X) (hs : ∀ y, q (s y) = y) (x : X) :
    TV (Row P q x) (Row P q (s (q x))) ≤ eps := h.2 x _ (hs _).symm
```


**Lean declarations and locations:** `UAC.uac032` (lines 261–264).


**Scope and remaining acceptance criteria.** The listed subresult(s) compiled, but the complete original target is not fully formalized. The prose derivation remains an independently reviewable mathematical argument, not a machine certificate for omitted obligations. prove row\_error\_of\_section and row\_error\_of\_weighted\_fiber; explicit support proof. Acceptance: no arbitrary missing-class distribution because surjectivity assumed.


### UAC-033 — One-step approximate projection identity

**Classification:** Proof. **Dependencies:** UAC-028, UAC-032. **Background:** [17].

**Formal target and assumptions.** Show TV(q\_\*(μP),(q\_\*μ)Q)≤ε for every μ when each projected row lies within ε of its Q row.

**Theory.** Write the first distribution as ∑ₓμ(x)R\_q(x,·) and the second as ∑ₓμ(x)Q(qx,·). Apply mixture convexity. No uniformity of conditional microscopic states within a class is required.

**Derivation, example, or research design.** The microscopic projected law is Σ\_x p(x)R\_x. Its macro successor is Σ\_a(q\_\*p)(a)Q\_a=Σ\_x p(x)Q_{qx}. Apply UAC-028 with weights p(x) and row distance at most eps, then sum p=1. This proves the bound for all laws, not only representative initial points. It is the important bridge from finite pairwise testing to universal prediction guarantees.

**Machine-check status:** Core mathematical theorem checked in Lean. 

The following excerpt is from the checked source (surrounding section variables/imports are in Appendix A).

```lean
theorem uac033 [DecidableEq Y] (p : X → K) (P : X → X → K) (Q : Y → Y → K)
    (q : X → Y) (hp : Prob p) {eps : K} (h : ∀ x, TV (Row P q x) (Q (q x)) ≤ eps) :
    TV (push q (evolve p P)) (evolve (push q p) Q) ≤ eps := by
  unfold push
  rw [uac021_assoc, uac021_assoc]
  apply uac033_bound _ _ _ hp
  intro x
  have hh : comp (indicator q) Q x = Q (q x) := by
    funext y
    simp only [comp,evolve,indicator,ite_mul,one_mul,zero_mul]
    exact delta_sum (q x) (fun j => Q j y)
  rw [hh]
  exact h x
```


**Lean declarations and locations:** `UAC.uac033` (lines 355–369); `UAC.uac033_bound` (lines 347–354).


**Scope and remaining acceptance criteria.** The core statement represented by the listed theorem(s) compiled. Any ancillary corollary, external model instantiation or implementation listed below is not automatically certified. reuse finite-sum identity from PR016 without invoking lumpability; then apply PR028. Acceptance: all μ and nonnegative ε, including ε=0.


### UAC-034 — Accumulated finite-time prediction error

**Classification:** Proof. **Dependencies:** UAC-012, UAC-027, UAC-030, UAC-033. **Background:** [17].

**Formal target and assumptions.** For μₜ₊₁=μₜP, νₜ₊₁=νₜQ, and e₀=TV(q\_\*μ₀,ν₀), prove TV(q\_\*μₜ,νₜ)≤min(1,e₀+tε). In the paper ν₀=q\_\*μ₀, yielding min(1,tε).

**Theory.** At step t+1 insert (q\_\*μₜ)Q. PR033 bounds model defect, PR030 bounds propagated error by eₜ, and PR027 gives eₜ₊₁≤ε+eₜ. Induct and intersect with 1.

**Derivation, example, or research design.** Define e\_t=TV(q\_\*p\_t,ν\_t). Insert (q\_\*p\_t)Q between q\_\*p_{t+1} and ν\_tQ. Triangle, UAC-033 and UAC-030 yield e_{t+1}≤eps+e\_t. Induction gives e\_t≤e₀+t eps; UAC-027 gives the independent bound 1. Finite-time approximation does not imply uniform-in-time accuracy; an error horizon must be specified.

**Machine-check status:** Core mathematical theorem checked in Lean. 

The following excerpt is from the checked source (surrounding section variables/imports are in Appendix A).

```lean
theorem uac034 {e : Nat → K} {eps : K} (h : ∀ n, e (n+1) ≤ e n + eps) (n : Nat) :
    e n ≤ e 0 + (n : K)*eps := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [Nat.cast_succ]
    calc
      e (n+1) ≤ e n + eps := h n
      _ ≤ e 0 + (n : K)*eps + eps := add_le_add_left ih _
      _ = _ := by ring
```


**Lean declarations and locations:** `UAC.uac034` (lines 415–425); `UAC.uac034_finite` (lines 467–493).


**Scope and remaining acceptance criteria.** The core statement represented by the listed theorem(s) compiled. Any ancillary corollary, external model instantiation or implementation listed below is not automatically certified. prove recurrence then Nat-to-Real bound; add exact and nonzero-initial-error corollaries. Acceptance: all t, no assertion guarantee stays informative at large t.


### UAC-035 — Refined error bound under a contractive macro kernel

**Classification:** Proof. **Dependencies:** UAC-030, UAC-034. **Background:** [17].

**Formal target and assumptions.** Assume TV(aQ,bQ)≤α TV(a,b) with 0≤α<1. Derive eₜ≤α^t e₀+ε∑_{j=0}^{t−1}α^j≤α^t e₀+ε/(1−α).

**Theory.** Use the preceding triangle step with coefficient α and solve scalar recurrence. Steady error is bounded independently of horizon under this stronger hypothesis. General stochastic Q need not have α<1.

**Derivation, example, or research design.** If TV(aQ,bQ)≤αTV(a,b), the same argument yields e_{t+1}≤αe\_t+eps. Induction gives α^t e₀+epsΣ_{j=0}^{t−1}α^j. For 0≤α<1 the geometric sum is (1−α^t)/(1−α)≤1/(1−α). In particular eps/(1−α) is a uniform additive budget. Lean directly proves the looser closed form using eps≥0; neither the contraction coefficient nor positivity may be inferred from experiments alone.

**Machine-check status:** Partial or conditional Lean result; remaining obligations open. 

The following excerpt is from the checked source (surrounding section variables/imports are in Appendix A).

```lean
theorem uac035 {e : Nat → K} {eps a : K} (ha : 0 ≤ a) (hlt : a < 1)
    (he : 0 ≤ eps) (h : ∀ n, e (n+1) ≤ a*e n + eps) (n : Nat) :
    e n ≤ a^n * e 0 + eps/(1-a) := by
  have hd : 0 < 1-a := sub_pos.mpr hlt
  have hs : a*(eps/(1-a)) + eps = eps/(1-a) := by
    have hh : (eps / (1-a)) * (1-a) = eps := div_mul_cancel₀ _ (ne_of_gt hd)
    linarith only [hh, show (eps/(1-a))*(1-a) = eps/(1-a)-a*(eps/(1-a)) by ring]
  induction n with
  | zero =>
    simp only [pow_zero,one_mul]
    exact le_add_of_nonneg_right (div_nonneg he hd.le)
  | succ n ih =>
    calc
      e (n+1) ≤ a*e n + eps := h n
      _ ≤ a*(a^n*e 0+eps/(1-a))+eps := by
        exact add_le_add_left (mul_le_mul_of_nonneg_left ih ha) _
      _ = a^(n+1)*e 0+eps/(1-a) := by rw [pow_succ, mul_add, add_assoc, hs]; ring
```


**Lean declarations and locations:** `UAC.uac035` (lines 426–443).


**Scope and remaining acceptance criteria.** The listed subresult(s) compiled, but the complete original target is not fully formalized. The prose derivation remains an independently reviewable mathematical argument, not a machine certificate for omitted obligations. induction and finite geometric series identity; positive denominator. Acceptance: preserve explicit contractivity assumption; optionally estimate α from max pairwise row TV later.


### UAC-036 — Bounded-observable prediction error from TV

**Classification:** Proof. **Dependencies:** UAC-026, UAC-034. **Background:** [17].

**Formal target and assumptions.** For O:Y→ℝ with a≤O(y)≤b, prove |E\_μO−E\_νO|≤(b−a)TV(μ,ν). Thus ε gives an observable-specific error budget.

**Theory.** Subtract a since distributions sum to 1. Split δ=μ−ν into positive and negative parts, each of mass TV because ∑δ=0. Each weighted part lies in [0,(b−a)TV], so their difference is bounded. For |O|≤M recover 2M TV.

**Derivation, example, or research design.** Use the centered observable m=(a+b)/2. Because Σ(p−q)=0, E\_pO−E\_qO=Σ\_x(p−q)(x)(O(x)−m). The triangle inequality and |O−m|≤(b−a)/2 give the bound (b−a)TV. If |O|≤M set a=−M,b=M. The result relies on a declared finite range and fails for arbitrary unbounded observables under TV alone.

**Machine-check status:** Core mathematical theorem checked in Lean. 

The following excerpt is from the checked source (surrounding section variables/imports are in Appendix A).

```lean
theorem uac036 (p q O : X → K) (hp : Prob p) (hq : Prob q) (a b : K)
    (ha : ∀ x, a ≤ O x) (hb : ∀ x, O x ≤ b) :
    |(∑ x, p x*O x)-(∑ x,q x*O x)| ≤ (b-a)*TV p q := by
  let d := fun x => p x-q x
  have hz : (∑ x,d x) = 0 := by simp [d,sum_sub_distrib,hp.2,hq.2]
  let m := (a+b)/2
  have hshift : (∑ x,p x*O x)-(∑ x,q x*O x) = ∑ x,d x*(O x-m) := by
    simp_rw [mul_sub,sum_sub_distrib, ← sum_mul_uac,hz,zero_mul,sub_zero]
    simp_rw [d,sub_mul,sum_sub_distrib]
  rw [hshift]
  have hO (x : X) : |O x-m| ≤ (b-a)/2 := by
    rw [abs_le]
    constructor <;> dsimp [m] <;> linarith [ha x,hb x]
  have ha' (x : X) : |d x * (O x-m)| ≤ |d x| *((b-a)/2) := by
    by_cases hdx : 0 ≤ d x
    · rw [abs_scale _ _ hdx,abs_of_nonneg hdx]
-- continued in Appendix A / UAC.lean
```


**Lean declarations and locations:** `UAC.uac036` (lines 370–395).


**Scope and remaining acceptance criteria.** The core statement represented by the listed theorem(s) compiled. Any ancillary corollary, external model instantiation or implementation listed below is not automatically certified. expectation, positive/negative parts, equal masses and weighted bound. Acceptance: no unbounded-observable guarantee; connect to PR034.


### UAC-037 — Exact rational approximation certificate and witness

**Classification:** Verification. **Dependencies:** UAC-031, UAC-033, UAC-034. **Background:** [17].

**Formal target and assumptions.** Build checker calculating ε, chosen Q, and rational bound min(1,tε) for P,q,t. Compare exact microscopic pushforward vs macro prediction on examples, including ε>0 and actual error.

**Theory.** No need to enumerate μ: universal theorem follows from worst-case row bound. A test at one initial μ is not universal verification. Store a maximizing pair and projected rows.

**Derivation, example, or research design.** The exact example with q=(0,0,1) has a pass case with all micro rows (1/2,0,1/2) and a fail case changing the second row to (0,0,1). In the fail case the two projected rows differ by TV=1/2; a representative macro kernel with both rows (1/2,1/2) gives error bound min(1,t/2). Independently verify these values and 54 point-mass time comparisons; the generic UAC-034 theorem, not the finite tests, supplies universality.

**Machine-check status:** Statement/interface checked; proof not checked in Lean. 

The following excerpt is from the checked source (surrounding section variables/imports are in Appendix A).

```lean
def ApproxCertificate {X Y : Type*} [Fintype X] [Fintype Y] [DecidableEq Y]
    (P : X → X → ℚ) (Q : Y → Y → ℚ) (q : X → Y) (eps : ℚ) : Prop :=
  Kernel P ∧ Kernel Q ∧ FiberBound P q eps ∧ ∀ x, TV (Row P q x) (Q (q x)) ≤ eps
```


**Lean declarations and locations:** `UAC.ApproxCertificate` (lines 978–981).


**Scope and remaining acceptance criteria.** The statement or relevant abstract interface compiled. The full proof is not claimed to have passed Lean; a supplied operation must be instantiated and its required laws proved. finite rational max and proof-producing check; verify Q row sums, pairwise defect and time bound via prior lemmas. Acceptance: computed positive/negative examples, exact fractions, proof status and runtime separately.



## Part IV — Information theory and quantum dynamics


### UAC-038 — Finite information measures and support conventions

**Classification:** Definition. **Dependencies:** UAC-011. **Background:** [19–20].

**Formal target and assumptions.** Define Shannon entropy H(p)=−∑p(x)log p(x), with 0 log 0 := 0. For joint p(x,y) define marginals and I(X;Y)=H(X)+H(Y)−H(X,Y). Define conditional mutual information I(A;B|C) via entropy sums.

**Theory.** Log base fixes units (e gives nats; 2 gives bits). Joint laws and support must be explicit. Entropy is not energy, mass or a tensor; information alone does not fix geometry.

**Derivation, example, or research design.** For each p(x)>0 use natural log; terms with p=0 contribute zero by the continuous convention. Define H(X,Y) on the joint law, marginalize by finite sums, and set H(X|Y)=H(X,Y)−H(Y). The chain rule follows from log p(x,y)=log p(y)+log p(x|y) on positive support. Conditional mutual information is H(X,Z)+H(Y,Z)−H(Z)−H(X,Y,Z). Information is dimensionless for natural logs (nats); it is not energy.

**Machine-check status:** Lean definition or typed interface checked. 

The following excerpt is from the checked source (surrounding section variables/imports are in Appendix A).

```lean
def entropy (log : K → K) (p : X → K) : K := -(∑ x, if p x = 0 then 0 else p x * log (p x))
```


**Lean declarations and locations:** `UAC.entropy` (lines 985–985); `UAC.jointEntropy` (lines 986–987); `UAC.mutualInfo` (lines 988–989).


**Scope and remaining acceptance criteria.** The typed definitions/interface compiled. Theorems about actual representations or analytic structures must be supplied separately. functions with zero branches; marginals as PR013. Acceptance: singleton/deterministic and independent bit examples, correct zero handling and log base.


### UAC-039 — Finite entropy under deterministic relabeling

**Classification:** Proof. **Dependencies:** UAC-013, UAC-038. **Background:** [19–20].

**Formal target and assumptions.** For bijection q prove H(q\_\*p)=H(p). For any q prove H(q\_\*p)≤H(p) via H(X)=H(q(X))+H(X|q(X)).

**Theory.** Bijective case reindex a sum. General: group positive p(x) by fibers of mass ν(b)>0; expand log p(x)=log ν(b)+log(p(x)/ν(b)). Conditional entropy nonnegative since respective probabilities in [0,1]; zero fibers contribute zero.

**Derivation, example, or research design.** For q bijective, relabel the sum and preserve the probabilities. In general Z=q(X) deterministically, so H(X,Z)=H(X), as each x contributes one nonzero joint entry. The chain rule yields H(X)=H(Z)+Σ\_z p(z)H(X|Z=z). Every summand is nonnegative since −p log p≥0 for 0<p≤1. Thus H(Z)≤H(X), with equality precisely when each positive-probability fiber has a single supported x.

**Machine-check status:** Statement/interface checked; proof not checked in Lean. 

The following excerpt is from the checked source (surrounding section variables/imports are in Appendix A).

```lean
def EntropyMonotoneTarget [DecidableEq Y] (log : K → K) (q : X → Y) : Prop :=
  ∀ p : X → K, Prob p → entropy log (push q p) ≤ entropy log p
```


**Lean declarations and locations:** `UAC.EntropyMonotoneTarget` (lines 990–991).


**Scope and remaining acceptance criteria.** The statement or relevant abstract interface compiled. The full proof is not claimed to have passed Lean; a supplied operation must be instantiated and its required laws proved. reindex first; define conditional entropy with zero-mass branch and establish decomposition; use log monotonicity. Acceptance: no log 0 simplification without branch.


### UAC-040 — Data processing for deterministic statistics

**Classification:** Proof. **Dependencies:** UAC-038, UAC-039. **Background:** [19–20].

**Formal target and assumptions.** If Z=q(X) for a finite joint law of X,Y, prove I(Z;Y)≤I(X;Y), using I(X;Y)=I(Z;Y)+I(X;Y|Z).

**Theory.** Apply entropy chain identities and conditional mutual information nonnegativity. Prove latter via finite KL-divergence inequality (log t≤t−1 on positive support), handling zero probabilities. This limits compressed observations.

**Derivation, example, or research design.** Since Z is a deterministic function of X, I(X,Z;Y)=I(X;Y). Expand the left side by chain rule as I(Z;Y)+I(X;Y|Z). The last term is an average of KL divergences between conditional joint and product laws; nonnegativity follows by log u≤u−1 or Jensen. Hence I(Z;Y)≤I(X;Y). Need a separate log/KL formalization over real numbers; row-TV contraction is not by itself a proof of mutual-information data processing.

**Machine-check status:** Statement/interface checked; proof not checked in Lean. 

The following excerpt is from the checked source (surrounding section variables/imports are in Appendix A).

```lean
def DataProcessingTarget [DecidableEq Z] (log : K → K) (q : X → Z) : Prop :=
  ∀ p : X → Y → K, (∀ x y, 0≤p x y) → (∑ x,∑ y,p x y)=1 →
    mutualInfo log (mapJoint q p) ≤ mutualInfo log p
```


**Lean declarations and locations:** `UAC.DataProcessingTarget` (lines 994–996).


**Scope and remaining acceptance criteria.** The statement or relevant abstract interface compiled. The full proof is not claimed to have passed Lean; a supplied operation must be instantiated and its required laws proved. stage KL\_nonneg, conditional\_KL decomposition, deterministic DPI. Acceptance: specify support/infinite-divergence convention; positive joint mass implies positive marginals. No classical-to-quantum conflation.


### UAC-041 — Predictive sufficiency via conditional independence

**Classification:** Reduction. **Dependencies:** UAC-038, UAC-040. **Background:** [19–20].

**Formal target and assumptions.** For Z=q(X), Y a finite future outcome, show I(Y;X|Z)=0 under a fixed joint law iff for all x of positive mass, the conditional law of Y given X=x agrees with that given Z=q(x).

**Theory.** Expand conditional mutual information as weighted sum of nonnegative KL divergences. Zero precisely when conditional laws coincide on relevant support. Zero-mass x untested. A sampled law cannot establish worst-case row equality.

**Derivation, example, or research design.** For each z of positive probability, expand conditional mutual information as Σ_{x:qx=z}p(x|z) KL(p(Y|x)||p(Y|z)), weighted by p(z). KL≥0, and KL=0 iff its two finite distributions coincide, using strictness of log u≤u−1 on positive support and checking zero terms. Hence zero conditional mutual information is equivalent to equality of future distributions at all supported x. It says nothing about never-observed states, unlike universal strong lumpability.

**Machine-check status:** Statement/interface checked; proof not checked in Lean. 

The following excerpt is from the checked source (surrounding section variables/imports are in Appendix A).

```lean
def PredictivelySufficient [DecidableEq Z] (q : X → Z) (p : X → Y → K) : Prop :=
  ∀ x y, 0 < (∑ b,p x b) →
    p x y/(∑ b,p x b) = mapJoint q p (q x) y/(∑ b,mapJoint q p (q x) b)
```


**Lean declarations and locations:** `UAC.PredictivelySufficient` (lines 997–999).


**Scope and remaining acceptance criteria.** The statement or relevant abstract interface compiled. The full proof is not claimed to have passed Lean; a supplied operation must be instantiated and its required laws proved. prove KL zero iff equality under finite probability conventions, then weighted equality. Acceptance: support restrictions and explicit counterexample hiding non-lumpability under a law on a single microstate.


### UAC-042 — Finite quantum state and density matrix

**Classification:** Definition. **Dependencies:** None (foundation). **Background:** [21–22].

**Formal target and assumptions.** For finite Hilbert coordinate type I, represent pure state ψ:I→ℂ with squared norm 1 and mixed state ρ:Matrix I I ℂ Hermitian, positive semidefinite (v†ρv≥0 real for all v), and trace 1.

**Theory.** Finite model supports quantum calculation without asserting actual QFT has finite dimension. Pure-state global phase is redundant for density observables; ρ=ψψ† represents the ray. Define adjoint, trace and PSD using suitable matrix notation.

**Derivation, example, or research design.** A finite pure state has ψ†ψ=1 in C^d; global phase e^{iθ} leaves ψψ† invariant. A mixed state is a Hermitian matrix ρ with Trρ=1 and v†ρv≥0 for all v; convex mixtures remain density operators by linearity and positivity. Define the expectation Tr(ρO) for Hermitian O. Quantum coherence and entanglement are not arbitrary classical probability vectors. The Lean interface parameterizes the scalar conjugation and positivity test; actual complex analysis and spectral theory must instantiate it.

**Machine-check status:** Lean definition or typed interface checked. 

The following excerpt is from the checked source (surrounding section variables/imports are in Appendix A).

```lean
def Density (conj : S → S) (positive : S → Prop) (rho : I → I → S) : Prop :=
  adjoint conj rho = rho ∧ trace rho = 1 ∧
    ∀ v : I → S, positive (∑ i,∑ j,conj (v i)*rho i j*v j)
```


**Lean declarations and locations:** `UAC.Density` (lines 1010–1012); `UAC.adjoint` (lines 1007–1007); `UAC.trace` (lines 1008–1008).


**Scope and remaining acceptance criteria.** The typed definitions/interface compiled. Theorems about actual representations or analytic structures must be supplied separately. definitions and pure-density positivity/normalization. Acceptance: finite nonempty basis, verify basis state and diagonal mixture, no full QFT encoding.


### UAC-043 — Unitary evolution preserves quantum state invariants

**Classification:** Proof. **Dependencies:** UAC-042. **Background:** [21–22].

**Formal target and assumptions.** For unitary U (U†U=UU†=I), show ψ↦Uψ preserves squared norm and ρ↦UρU† preserves Hermiticity, PSD and trace. Show U then V equals VU.

**Theory.** Norm from U†U=I; for PSD test any v and rewrite v†UρU†v=(U†v)†ρ(U†v). Trace cyclicity and adjoint rules finish.

**Derivation, example, or research design.** For pure states, (Uψ)†(Uψ)=ψ†U†Uψ=ψ†ψ. For mixed states, adjoint reverses multiplication, so (UρU†)†=Uρ†U†=UρU†. For v, v†UρU†v=(U†v)†ρ(U†v)≥0. Trace cyclicity gives Tr(UρU†)=Tr(ρU†U)=Trρ=1. Applying U then V gives VUρ(VU)†. These are finite-dimensional matrix identities; full Lean verification requires a complex-matrix adjoint and trace API.

**Machine-check status:** Statement/interface checked; proof not checked in Lean. 

The following excerpt is from the checked source (surrounding section variables/imports are in Appendix A).

```lean
def Unitary [DecidableEq I] (conj : S → S) (U : I → I → S) : Prop :=
  contract (adjoint conj U) U = identity ∧ contract U (adjoint conj U) = identity
```


**Lean declarations and locations:** `UAC.Unitary` (lines 1013–1014); `UAC.Density` (lines 1010–1012).


**Scope and remaining acceptance criteria.** The statement or relevant abstract interface compiled. The full proof is not claimed to have passed Lean; a supplied operation must be instantiated and its required laws proved. matrix adjoint/mul/trace lemmas then combine. Acceptance: dimensions clear, complex conjugation correct, no assumed physical Hamiltonian.


### UAC-044 — Kraus channel preserves density operators

**Classification:** Proof. **Dependencies:** UAC-042. **Background:** [21–22].

**Formal target and assumptions.** Given finite K\_j : ℂ^{Y×X} with ∑K\_j†K\_j=I\_X, define E(ρ)=∑K\_jρK\_j†. Prove Hermiticity, PSD, trace preservation and complete positivity on every finite ancillary dimension.

**Theory.** Trace cyclicity and completeness preserve trace; quadratic forms show positivity. Ancillary action uses K\_j⊗I\_A and same argument. No assertion all infinite-dimensional channels admit finite Kraus representation.

**Derivation, example, or research design.** For each Kraus term, adjoint symmetry and PSD hold as in UAC-043 with K†v instead of U†v; sums preserve both. Trace is Σ\_j Tr(ρK\_j†K\_j)=Tr(ρΣ\_jK\_j†K\_j)=Trρ=1. For any ancilla, the extension has Kraus operators K\_j⊗I, so its output on a PSD matrix is PSD by the same quadratic-form proof, establishing complete positivity. Without completeness, trace need not be one; arbitrary positive maps need not be completely positive.

**Machine-check status:** Statement/interface checked; proof not checked in Lean. 

The following excerpt is from the checked source (surrounding section variables/imports are in Appendix A).

```lean
def KrausComplete [DecidableEq I] (conj : S → S) (K : B → J → I → S) : Prop :=
  ∀ i j, (∑ b, contract (adjoint conj (K b)) (K b) i j) = identity i j
```


**Lean declarations and locations:** `UAC.KrausComplete` (lines 1015–1016); `UAC.KrausMap` (lines 1017–1018); `UAC.KrausPreservesTarget` (lines 1019–1021).


**Scope and remaining acceptance criteria.** The statement or relevant abstract interface compiled. The full proof is not claimed to have passed Lean; a supplied operation must be instantiated and its required laws proved. prove state preservation first then ancillary matrix action using product-index types. Acceptance: rectangular trace identity, finite ancillary proof and explicit basis dimensions.


### UAC-045 — Composition of finite quantum channels

**Classification:** Proof. **Dependencies:** UAC-044. **Background:** [21–22].

**Formal target and assumptions.** For E\_K:X→Y and E\_L:Y→Z, prove E\_L∘E\_K is represented by {L\_jK\_i} and ∑_{j,i}(L\_jK\_i)†(L\_jK\_i)=I\_X.

**Theory.** Expand sums and use associativity. Sum j first to insert ∑L\_j†L\_j=I\_Y, then completeness of K\_i. Supplies composable transitions.

**Derivation, example, or research design.** Expand E\_L(E\_K(ρ))=Σ\_jΣ\_i L\_jK\_iρK\_i†L\_j†, giving composed operators M_{ji}=L\_jK\_i. Then Σ_{ji}M†M=Σ\_iK\_i†(Σ\_jL\_j†L\_j)K\_i=Σ\_iK\_i†K\_i=I. This derives the Kraus representation without conflating a channel with a unitary. The dimensions of adjacent input and output spaces must agree.

**Machine-check status:** Statement/interface checked; proof not checked in Lean. 

The following excerpt is from the checked source (surrounding section variables/imports are in Appendix A).

```lean
def KrausMap (conj : S → S) (K : B → J → I → S) (rho : I → I → S) (i j : J) : S :=
  ∑ b, contract (contract (K b) rho) (adjoint conj (K b)) i j
```


**Lean declarations and locations:** `UAC.KrausMap` (lines 1017–1018); `UAC.KrausComplete` (lines 1015–1016).


**Scope and remaining acceptance criteria.** The statement or relevant abstract interface compiled. The full proof is not claimed to have passed Lean; a supplied operation must be instantiated and its required laws proved. define composition on product index, completeness and equality. Acceptance: distinct finite dimensions; identity channel with one identity Kraus operator.


### UAC-046 — Quantum exact coarse-graining through commuting channels

**Classification:** Reduction. **Dependencies:** UAC-044, UAC-045. **Background:** [21–22].

**Formal target and assumptions.** Let E\_X,E\_Y be finite channels and C:X→Y CPTP. If C∘E\_X=E\_Y∘C as linear maps, prove C(E\_X^tρ)=E\_Y^t(Cρ) for all t. Any observable O on Y has equal coarse predictions.

**Theory.** Lift deterministic commuting-square theorem to functions on density operators. Apply Tr(O·) to equal matrices. This is conditional; finding a physical C generally difficult.

**Derivation, example, or research design.** With C E\_X=E\_Y C, the same induction as UAC-005 gives C E\_X^t=E\_Y^t C. Consequently Tr(O C E\_X^tρ) equals Tr(O E\_Y^t Cρ) for each compatible observable O. The Lean theorem checks exact commutation for arbitrary state types, including quantum states once CPTP preservation is independently established. It does not prove there exists a useful quantum coarse map.

**Machine-check status:** Core mathematical theorem checked in Lean. 

The following excerpt is from the checked source (surrounding section variables/imports are in Appendix A).

```lean
theorem uac046 {X Y : Type*} (E : X → X) (G : Y → Y) (C : X → Y)
    (h : ExactFactor E G C) (rho : X) (n : Nat) :
    C (trajectory E rho n) = trajectory G (C rho) n := (uac005 E G C).mp h n rho
```


**Lean declarations and locations:** `UAC.uac046` (lines 812–815); `UAC.ExactFactor` (lines 30–32).


**Scope and remaining acceptance criteria.** The core statement represented by the listed theorem(s) compiled. Any ancillary corollary, external model instantiation or implementation listed below is not automatically certified. reuse PR005 by treating channel action as endomap of density states; prove channel equality by extensionality. Acceptance: all finite t, not just samples.


### UAC-047 — Finite relational quantum coarse-graining with guarantees

**Classification:** Hypothesis. **Dependencies:** UAC-042, UAC-043, UAC-044, UAC-045, UAC-046. **Background:** [21–22].

**Formal target and assumptions.** For a specified finite family of circuit steps, candidate C and E\_Y, ask whether closure can be certified on a specified state fragment and observables with reduced simulation cost.

**Theory.** Start product states and elementary channels with analytic closure; then include entangled inputs, which may falsify product approximations. Approximate theorem needs trace distance or defined contractive metric, uniform defect over allowed states, and invariance of that fragment. Do not use classical TV directly.

**Derivation, example, or research design.** Freeze a family of finite circuits, a state fragment S and observables O before evaluating. A candidate C must be physically admissible (CPTP) and the fragment invariant. Compare exact output or trace distance against the macro prediction; count dimensions, memory and execution time on the same hardware. Falsify the hypothesis if no lower-cost admissible map meets the predetermined error tolerance on held-out initial states. Even successful tests cover that fragment only.

**Machine-check status:** Open hypothesis; typed specification only. 

The following excerpt is from the checked source (surrounding section variables/imports are in Appendix A).

```lean
def QuantumCompression {X Y : Type*} (C : X → Y) (E : X → X) (G : Y → Y)
    (costMicro : ℚ) (costMacro : ℚ) : Prop :=
  ExactFactor E G C ∧ costMacro < costMicro
```


**Lean declarations and locations:** `UAC.QuantumCompression` (lines 865–868).


**Scope and remaining acceptance criteria.** This is an open hypothesis. The compiled predicate specifies a possible obligation; no theorem establishes it, and empirical evaluation remains required if applicable. define finite channel residual; prove propagation under explicit defect and contractivity assumptions (or generic metric theorem). Empirical acceptance: held-out states, errors, resource baselines; general existence open.



## Part V — Tensor networks and relational geometry


### UAC-048 — Finite tensor networks as contracted arrays

**Classification:** Definition. **Dependencies:** None (foundation). **Background:** [9–10].

**Formal target and assumptions.** Define a tensor with finite index types as a function of its indices into a scalar field (ℝ or ℂ). Represent a network by a finite graph with open and contracted indices; evaluation sums over every internal index assignment the product of vertex tensors.

**Theory.** A tensor network here is a representation of arrays, not a definition of material substance. Index dimensions and basis choices are part of its specification. Begin with chain networks, avoiding general graph formalism until needed.

**Derivation, example, or research design.** Label each internal edge e by a finite index I\_e; an open edge is a free index. A vertex tensor T\_v is a function of all incident indices. At fixed open labels, network evaluation is Σ_{(i\_e) internal}∏_v T\_v((i\_e) incident). Matching edge types are mandatory. This finite formalization describes tensors as arrays and does not identify the underlying physical ontology with arrays.

**Machine-check status:** Lean definition or typed interface checked. 

The following excerpt is from the checked source (surrounding section variables/imports are in Appendix A).

```lean
def TensorEvaluation {E V : Type*} [Fintype E] [Fintype V]
    (Tensor : V → E → S) : S := ∑ e, ∏ v,Tensor v e
```


**Lean declarations and locations:** `UAC.TensorEvaluation` (lines 1025–1026); `UAC.contract` (lines 501–502).


**Scope and remaining acceptance criteria.** The typed definitions/interface compiled. Theorems about actual representations or analytic structures must be supplied separately. define rank-1/2 arrays and finite contraction with dependent or product index types; define chain contraction recursively. Acceptance: concrete contraction agrees with matrix multiplication and finite scalar sum.


### UAC-049 — Contraction order invariance for finite networks

**Classification:** Proof. **Dependencies:** UAC-048. **Background:** [9–10].

**Formal target and assumptions.** Under finite index sets and a commutative scalar semiring, prove evaluating a valid tensor network by summing two distinct internal indices in either order gives the same tensor.

**Theory.** For fixed external indices, the expression is ∑ᵢ∑ⱼ f(i,j); commute finite sums. To evaluate partial contractions first, distribute products over sums and ensure unaffected factors are independent of eliminated indices. Extend through adjacent swaps/permutation of elimination order.

**Derivation, example, or research design.** Fix all remaining internal indices and open indices. Let the product of vertex entries be f(i,j). By finite sum commutativity Σ\_iΣ\_j f(i,j)=Σ\_jΣ\_i f(i,j). Arbitrary permutations follow via adjacent swaps; distributivity justifies partial contractions followed by multiplication. No floating-point associativity is claimed: a numerical contraction order can change rounding error and cost even when exact values coincide.

**Machine-check status:** Core mathematical theorem checked in Lean. 

The following excerpt is from the checked source (surrounding section variables/imports are in Appendix A).

```lean
theorem uac049 (f : I → J → K) : (∑ i, ∑ j, f i j) = ∑ j, ∑ i, f i j := sum_comm
```


**Lean declarations and locations:** `UAC.uac049` (lines 503–503).


**Scope and remaining acceptance criteria.** The core statement represented by the listed theorem(s) compiled. Any ancillary corollary, external model instantiation or implementation listed below is not automatically certified. prove two-index exchange, distributivity lemma, then induction/permutation result for chain or finite list of indices. Acceptance: all external index entries equal; separate arithmetic-operation cost from result.


### UAC-050 — Matrix product representation and cut-rank bound

**Classification:** Proof. **Dependencies:** UAC-048, UAC-049. **Background:** [9–10].

**Formal target and assumptions.** For an open-boundary matrix product state ψ(s₁,…,s\_N)=A₁^{s₁}⋯A\_N^{s\_N}, prove the bipartite flattening at cut k has rank ≤ the bond dimension r\_k.

**Theory.** Split the contraction at its shared bond: ψ(L,R)=∑_{α=1}^{r\_k} L(L,α)R(α,R), so the flattening factors through an r\_k-dimensional space. Rank of a product is bounded by the intermediate dimension. Bound concerns representation rank, not spacetime curvature.

**Derivation, example, or research design.** Split the tensor train after site k. Contract its left factors into L_{aβ} indexed by left configuration a and bond β, and right factors into R_{βb}. Then flattening M_{ab}=Σ\_β L_{aβ}R_{βb}=(LR)_{ab}. Every column of M is a linear combination of the r\_k columns of L, so rank M≤r\_k. An open-boundary MPS is assumed. This yields a lower bound on bond dimension from the true flattening rank.

**Machine-check status:** Statement/interface checked; proof not checked in Lean. 

The following excerpt is from the checked source (surrounding section variables/imports are in Appendix A).

```lean
def BondFactorization (A : I → J → S) : Prop :=
  ∃ L : I → B → S, ∃ R : B → J → S, A = contract L R
```


**Lean declarations and locations:** `UAC.BondFactorization` (lines 1027–1028).


**Scope and remaining acceptance criteria.** The statement or relevant abstract interface compiled. The full proof is not claimed to have passed Lean; a supplied operation must be instantiated and its required laws proved. define finite left/right multi-index types and partial contractions, prove factorization then apply a matrix rank bound. Acceptance: explicit open boundary dimensions; no assumption every state has a small bond.


### UAC-051 — Tensor-network gauge invariance on an internal bond

**Classification:** Proof. **Dependencies:** UAC-048, UAC-049. **Background:** [9–10].

**Formal target and assumptions.** For adjacent matrix factors A and B sharing an r-dimensional index, and invertible S:r×r, prove replacing A by AS and B by S⁻¹B leaves AB and full contraction invariant.

**Theory.** Associativity gives (AS)(S⁻¹B)=A(SS⁻¹)B=AB. Therefore entries of internal tensors are not unique physical observables. This cautions against interpreting large component magnitudes as intrinsic heaviness.

**Derivation, example, or research design.** Write A'SB notation carefully: replace A by AS and B by S⁻¹B. Associativity gives (AS)(S⁻¹B)=A(SS⁻¹)B=AB. All other contractions can be left untouched. Require S square invertible on the internal bond; a rectangular truncation generally changes the state. The Lean monoid cancellation proves the square algebraic identity; rectangular matrix factorization needs typed composition.

**Machine-check status:** Partial or conditional Lean result; remaining obligations open. 

The following excerpt is from the checked source (surrounding section variables/imports are in Appendix A).

```lean
theorem uac051 (a b S T : A) (h : S*T=1) :
    (a*S)*(T*b)=a*b := by
  simp only [mul_assoc, ← mul_assoc S T b, h, one_mul]
```


**Lean declarations and locations:** `UAC.uac051` (lines 919–921); `UAC.uac048_assoc` (lines 1115–1123).


**Scope and remaining acceptance criteria.** The listed subresult(s) compiled, but the complete original target is not fully formalized. The prose derivation remains an independently reviewable mathematical argument, not a machine certificate for omitted obligations. use an explicit invertible matrix or supplied two-sided inverse identity. Prove local identity, then network substitution. Acceptance: nontrivial S example where tensor entries change but state does not.


### UAC-052 — Low-rank approximation with certified observable error

**Classification:** Reduction. **Dependencies:** UAC-048, UAC-050. **Background:** [9–10].

**Formal target and assumptions.** Let A,B matrices on finite Hilbert spaces with ∥A−B∥_F≤δ. For fixed test matrix O prove |Tr(O†(A−B))|≤∥O∥_F δ. With a rank-r SVD truncation, the residual Frobenius norm is the square root of the discarded squared singular values, assuming a supplied orthonormal SVD.

**Theory.** Flatten into vectors and apply complex Cauchy–Schwarz. For the truncation, orthonormal factors preserve Frobenius norm, so residual diagonal entries are discarded singular values. This certifies selected linear observables; not automatic accurate quantum kinetics.

**Derivation, example, or research design.** Let Δ=A−B. Hilbert–Schmidt inner product is ⟨O,Δ⟩=Tr(O†Δ). Cauchy–Schwarz gives |⟨O,Δ⟩|≤(Σ|O\_ij|²)¹ᐟ²(Σ|Δ\_ij|²)¹ᐟ²≤||O||_F δ. For a supplied SVD A=Σ\_i σ\_i u\_i v\_i† with orthonormal vectors, the outer products are orthonormal, so ||A−A\_r||_F²=Σ_{i>r}σ\_i². This supplies an error certificate for truncation, not a proof of arbitrary physical accuracy.

**Machine-check status:** Statement/interface checked; proof not checked in Lean. 

The following excerpt is from the checked source (surrounding section variables/imports are in Appendix A).

```lean
def LowRankErrorTarget {A : Type*} (norm : A → ℚ) (pair : A → A → ℚ)
    (sub : A → A → A) : Prop :=
  ∀ O a b delta, norm (sub a b) ≤ delta → |pair O (sub a b)| ≤ norm O * delta
```


**Lean declarations and locations:** `UAC.LowRankErrorTarget` (lines 1134–1136).


**Scope and remaining acceptance criteria.** The statement or relevant abstract interface compiled. The full proof is not claimed to have passed Lean; a supplied operation must be instantiated and its required laws proved. define Frobenius inner product/norm; prove bound first without SVD, then conditional diagonal truncation. Acceptance: explicit dimensions and residual certificate; full SVD existence may be a separate library dependency.


### UAC-053 — Relational graph and distance reconstruction candidates

**Classification:** Definition. **Dependencies:** None (foundation). **Background:** [9–10].

**Formal target and assumptions.** Define vertices V as named subsystems, pairwise weights w:V×V→ℝ, and graphs whose undirected edges have strictly positive lengths. Define d\_G shortest-path length on a finite connected graph and define a general candidate map from a state to such weights.

**Theory.** Distinguish correlation, edge cost, graph distance and physical spacetime metric. Arbitrary pairwise correlations are not a metric. Finite graph reconstruction cannot alone establish Lorentzian geometry.

**Derivation, example, or research design.** Use a finite vertex set with a symmetric adjacency relation and positive real weights only on edges. A path is a finite sequence with adjacent consecutive vertices; length is the sum of its edge weights (zero for a singleton). For connected graphs, define d(v,w) as the minimum length: delete positive cycles to obtain simple paths of at most |V|−1 edges, so there are finitely many candidates. A reconstruction map must specify how state observables choose edges and weights.

**Machine-check status:** Lean definition or typed interface checked. 

The following excerpt is from the checked source (surrounding section variables/imports are in Appendix A).

```lean
def PathLength (w : V → V → ℚ) : List V → ℚ
  | x::y::rest => w x y + PathLength w (y::rest)
  | _ => 0
```


**Lean declarations and locations:** `UAC.PathLength` (lines 1036–1038); `UAC.ShortestPathSpec` (lines 1039–1042).


**Scope and remaining acceptance criteria.** The typed definitions/interface compiled. Theorems about actual representations or analytic structures must be supplied separately. define weighted path lengths and metric candidate; prove path reversal and append identities; require connectedness and positivity. Acceptance: test a three-vertex path with specified edge lengths.


### UAC-054 — Shortest-path metric from positive weighted graph

**Classification:** Proof. **Dependencies:** UAC-053. **Background:** [9–10].

**Formal target and assumptions.** For finite connected undirected graph with symmetric strictly positive edge lengths, show d\_G≥0, symmetric, d\_G(v,v)=0, d\_G(v,w)>0 for v≠w, and triangle inequality.

**Theory.** Any repeated-vertex segment can be removed without increasing length; finite simple paths then attain the minimum. Reverse a path for symmetry; concatenate shortest paths for triangle; nontrivial paths have positive length. If disconnected or zero-cost edges are allowed, conditions change.

**Derivation, example, or research design.** Nonnegativity follows from positive edges. A zero-length path is possible from v to itself; every path joining distinct vertices has at least one edge and positive length, and the finite minimum is positive. Reversing paths preserves length because weights are symmetric, yielding symmetry. Concatenating minimizing v→w and w→z paths gives a candidate with length d(v,w)+d(w,z), proving triangle inequality. Directed or zero-cost edges require a different statement.

**Machine-check status:** Statement/interface checked; proof not checked in Lean. 

The following excerpt is from the checked source (surrounding section variables/imports are in Appendix A).

```lean
def GraphMetricAxioms (d : V → V → ℚ) : Prop :=
  (∀ x y, 0 ≤ d x y) ∧ (∀ x y, d x y = d y x) ∧
  (∀ x y, d x y = 0 ↔ x=y) ∧ ∀ x y z, d x z ≤ d x y+d y z
```


**Lean declarations and locations:** `UAC.GraphMetricAxioms` (lines 1033–1035); `UAC.ShortestPathSpec` (lines 1039–1042).


**Scope and remaining acceptance criteria.** The statement or relevant abstract interface compiled. The full proof is not claimed to have passed Lean; a supplied operation must be instantiated and its required laws proved. prove cycle deletion or start with explicit minimizer certificate; finite minimum over simple paths and path concatenation. Acceptance: metric axioms with actual finite existence, not only infimum assumption.


### UAC-055 — Euclidean distance from a Gram matrix

**Classification:** Proof. **Dependencies:** None (foundation). **Background:** [9–10].

**Formal target and assumptions.** Given vectors v\_i in ℝ^d, define K\_ij=⟨v\_i,v\_j⟩. Prove d(i,j)^2=K\_ii+K\_jj−2K\_ij, and that d(i,j)=∥v\_i−v\_j∥ is a pseudometric, a metric iff i↦v\_i is injective.

**Theory.** Expand squared norm bilinearly, then inherit symmetry and triangle from Euclidean norm. PSD follows ∑a\_i a\_jK\_ij=∥∑a\_i v\_i∥²≥0. This gives an explicit reconstruction when an embedding exists.

**Derivation, example, or research design.** Expand ||v\_i−v\_j||²=⟨v\_i,v\_i⟩+⟨v\_j,v\_j⟩−2⟨v\_i,v\_j⟩=K\_ii+K\_jj−2K\_ij. Nonnegativity and symmetry follow from the norm; the norm triangle gives triangle for d. Distinct indices may represent the same vector, so d is a pseudometric. It is a metric exactly when the map i↦v\_i is injective. A PSD Gram matrix is necessary for Euclidean reconstruction; the algebraic identity alone does not show spacetime is Euclidean.

**Machine-check status:** Partial or conditional Lean result; remaining obligations open. 

The following excerpt is from the checked source (surrounding section variables/imports are in Appendix A).

```lean
theorem uac055_gram {I : Type*} [Fintype I] (v w : I → ℚ) :
    (∑ i, (v i-w i)^2) =
      (∑ i, v i^2)+(∑ i, w i^2)-∑ i, 2*v i*w i := by
  simp_rw [uac055_scalar, sum_sub_distrib, sum_add_distrib]
```


**Lean declarations and locations:** `UAC.uac055_gram` (lines 790–793); `UAC.uac055_scalar` (lines 789–789).


**Scope and remaining acceptance criteria.** The listed subresult(s) compiled, but the complete original target is not fully formalized. The prose derivation remains an independently reviewable mathematical argument, not a machine certificate for omitted obligations. finite-dimensional Euclidean vectors and inner product; prove squared-distance identity, PSD and pseudometric properties. Acceptance: zero distance for duplicate vectors demonstrates why injectivity matters.


### UAC-056 — Correlation alone cannot guarantee metric reconstruction

**Classification:** Proof. **Dependencies:** UAC-038, UAC-053. **Background:** [9–10].

**Formal target and assumptions.** Give a finite counterexample to the claim d(i,j)=1−corr(i,j) always defines a metric. Let standardized vectors at angles 0°,60°,120° yield correlations ½,½,−½. Then d₁₂=d₂₃=½ and d₁₃=1.5, violating triangle inequality.

**Theory.** Use explicit rational Gram entries generated by v₁=(1,0), v₂=(½,√3/2), v₃=(−½,√3/2). All vectors unit; d nonnegative and symmetric but not triangular. Relational information must pass metric axioms, and quantum entanglement is not equivalent to this classical correlation.

**Derivation, example, or research design.** Choose unit vectors v₁=(1,0), v₂=(1/2,√3/2), v₃=(−1/2,√3/2). Their dot products are 1/2,1/2,−1/2 for pairs 12,23,13. Under d=1−corr, d₁₃=3/2 while d₁₂+d₂₃=1. Hence triangle fails even for a PSD correlation matrix. Euclidean chord distance √(2−2corr) instead is valid for normalized vectors, with possible coincident points.

**Machine-check status:** Core mathematical theorem checked in Lean. 

The following excerpt is from the checked source (surrounding section variables/imports are in Appendix A).

```lean
theorem uac056 : ¬ ((1-(-1/2):ℚ) ≤ (1-1/2)+(1-1/2)) := by norm_num
```


**Lean declarations and locations:** `UAC.uac056` (lines 533–534).


**Scope and remaining acceptance criteria.** The core statement represented by the listed theorem(s) compiled. Any ancillary corollary, external model instantiation or implementation listed below is not automatically certified. avoid trigonometry by using these vector coordinates or the numerical Gram matrix with separate realizability proof; verify 3/2>1 exactly. Acceptance: concrete counterexample, no claim all alternative transformations fail.


### UAC-057 — Identifiability of effective geometry from relational observables

**Classification:** Hypothesis. **Dependencies:** UAC-053, UAC-054, UAC-055, UAC-056. **Background:** [9–10].

**Formal target and assumptions.** For a precisely defined state family ρ and relational observable matrix K(ρ), hypothesize that a selected reconstruction map recovers effective geometries uniquely up to declared equivalence (e.g., graph isomorphism or Euclidean isometry), in a specified regime.

**Theory.** First verify a controlled family with an explicit inverse; then find pairs of distinct states yielding identical K, or inequivalent geometries from the same K. Identifiability means K(ρ)=K(σ) implies equivalent target geometries. State family and equivalence are necessary; the general claim is false without restrictions.

**Derivation, example, or research design.** Let Obs map states to a matrix of relational measurements and Geo to geometries modulo an explicitly chosen equivalence relation ∼. Identifiability is Obs(s)=Obs(t)⇒Geo(s)∼Geo(t). Falsify by exhibiting two states with identical declared observables but inequivalent geometries. Stronger stability asks a Lipschitz or Hölder bound between observables and geometry quotient distances. Conduct these as separate tests; an inverse reconstruction formula is not automatically unique.

**Machine-check status:** Open hypothesis; typed specification only. 

The following excerpt is from the checked source (surrounding section variables/imports are in Appendix A).

```lean
def GeometryIdentifiable {S K G : Type*} (obs : S → K) (geom : S → G)
    (equiv : G → G → Prop) : Prop :=
  ∀ s t, obs s = obs t → equiv (geom s) (geom t)
```


**Lean declarations and locations:** `UAC.GeometryIdentifiable` (lines 869–872).


**Scope and remaining acceptance criteria.** This is an open hypothesis. The compiled predicate specifies a possible obligation; no theorem establishes it, and empirical evaluation remains required if applicable. formalize reconstruction and identifiability predicate; verify a finite injective toy instance and any discovered counterexample. Research acceptance: constructive map, uniqueness characterization, failure cases; quantum-gravity conclusion remains open.


### UAC-058 — Metric dynamics and continuum-limit reconstruction

**Classification:** Hypothesis. **Dependencies:** UAC-054, UAC-057. **Background:** [9–10].

**Formal target and assumptions.** Select a sequence of finer weighted graphs or other finite relational states, reconstruction maps C\_ℓ and evolution laws. Ask whether their geometries converge in a stated topology/metric and whether limit dynamics obey an independently specified equation.

**Theory.** Specify sampling, boundary conditions, scale normalization and convergence notion; convergence of graph distances to Riemannian distances is distinct from recovery of spacetime causal structure. Require timestep and spatial refinements with error control, stability and consistency. Lorentzian metric recovery is an additional mathematical obligation.

**Derivation, example, or research design.** Fix a sequence of resolutions ℓ→0, embedding or correspondence maps into a common comparison space, and a convergence metric such as measured Gromov–Hausdorff distance for Riemannian cases. Specify effective time evolution independently and estimate both reconstruction error and dynamic residual. A residual converging to zero does not itself imply convergence of the geometries; need compactness, stability and a justified passage to the limit. Lorentzian signatures require causal structure beyond graph shortest-path space.

**Machine-check status:** Open hypothesis; typed specification only. 

The following excerpt is from the checked source (surrounding section variables/imports are in Appendix A).

```lean
def LimitCompatible {S G : Type*} (C : S → G) (F : S → S) (E : G → G)
    (dist : G → G → ℚ) (s : Nat → S) : Prop :=
  ∀ eps : ℚ, 0 < eps → ∃ N, ∀ n, N ≤ n →
    dist (C (F (s n))) (E (C (s n))) ≤ eps
```


**Lean declarations and locations:** `UAC.LimitCompatible` (lines 873–877).


**Scope and remaining acceptance criteria.** This is an open hypothesis. The compiled predicate specifies a possible obligation; no theorem establishes it, and empirical evaluation remains required if applicable. formalize finite approximant and conditional limit theorem for a tractable family (e.g., equally spaced line with mesh→0). Acceptance: exact error estimate for toy model; no universal continuum or Einstein-equation derivation claimed.



## Part VI — Gravity and tensor geometry


### UAC-059 — Coordinate tensor transformations and metric data

**Classification:** Definition. **Dependencies:** UAC-048. **Background:** [8, 11, 16].

**Formal target and assumptions.** Define a finite-dimensional real vector space with a nondegenerate symmetric bilinear form g, and coordinate change by invertible matrix S. The covariant metric in the new basis is g'=SᵀgS and inverse contravariant metric is (g')⁻¹=S⁻¹g⁻¹(Sᵀ)⁻¹.

**Theory.** A tensor has a transformation rule; the norm of an arbitrary coordinate array is not invariant. Separate positive-definite Euclidean/Riemannian toy metrics from indefinite Lorentzian bilinear forms. This PR is algebraic, not differential geometry.

**Derivation, example, or research design.** If x=Sy and g(x,x')=xᵀg x', new coordinates satisfy g'=SᵀgS. Multiply candidate inverse S⁻¹g⁻¹(Sᵀ)⁻¹ by g' on both sides to obtain I. Invertibility and symmetry do not imply positive definiteness; spacetime metric is nondegenerate with Lorentzian signature. Tensor transformation rules express coordinate independence rather than extra mass-bearing objects.

**Machine-check status:** Lean definition or typed interface checked. 

The following excerpt is from the checked source (surrounding section variables/imports are in Appendix A).

```lean
def MetricChange {A : Type*} [Monoid A] (g S St : A) : A := St*g*S
```


**Lean declarations and locations:** `UAC.MetricChange` (lines 1137–1137).


**Scope and remaining acceptance criteria.** The typed definitions/interface compiled. Theorems about actual representations or analytic structures must be supplied separately. define nondegenerate bilinear form or invertible symmetric matrix; prove transformed inverse identity and g' nondegenerate. Acceptance: arbitrary invertible S and explicit basis convention.


### UAC-060 — Scalar invariance of contraction under basis changes

**Classification:** Proof. **Dependencies:** UAC-059. **Background:** [8, 11, 16].

**Formal target and assumptions.** For a vector with coordinates v'=S⁻¹v and metric g'=SᵀgS, prove v'ᵀg'v'=vᵀgv. For covariant T'=SᵀTS, prove trace((g')⁻¹T')=trace(g⁻¹T).

**Theory.** Substitute transformations and cancel S and S⁻¹. For trace, the transformed mixed matrix is S⁻¹g⁻¹TS, similar to the original; trace is cyclic. Individual components can change while scalar contraction remains invariant.

**Derivation, example, or research design.** For v'=S⁻¹v, v'ᵀg'v'=vᵀ(S⁻¹)ᵀSᵀgSS⁻¹v=vᵀgv. For T'=SᵀTS, multiply (g')⁻¹T'=S⁻¹g⁻¹TS, and cyclic trace gives Tr(g⁻¹T). This is a scalar independent of the chosen basis. A single tensor component, in contrast, can change under basis transformation. The Lean cancellation identity is the algebraic core, not a proof of a smooth-manifold transformation theorem.

**Machine-check status:** Partial or conditional Lean result; remaining obligations open. 

The following excerpt is from the checked source (surrounding section variables/imports are in Appendix A).

```lean
theorem uac060 (v g w S T St Tt : A) (h : S*T=1) (ht : Tt*St=1) :
    (v*Tt)*(St*g*S)*(T*w)=v*g*w := by
  simp only [mul_assoc, ← mul_assoc S T w,h,one_mul, ← mul_assoc Tt St (g*w),ht,one_mul]
```


**Lean declarations and locations:** `UAC.uac060` (lines 922–924).


**Scope and remaining acceptance criteria.** The listed subresult(s) compiled, but the complete original target is not fully formalized. The prose derivation remains an independently reviewable mathematical argument, not a machine certificate for omitted obligations. matrix associativity/inverse and trace cyclicity, including nondegenerate indefinite g. Acceptance: explicit scaling-basis counterexample to invariant component size; scalar invariant theorem.


### UAC-061 — Stress-energy, metric, Ricci and Einstein tensor interface

**Classification:** Definition. **Dependencies:** UAC-059. **Background:** [8, 11, 16].

**Formal target and assumptions.** Specify symbols g\_μν, T\_μν, R^ρ_{σμν}, Ricci R\_μν and scalar R=g^{μν}R\_μν, with G\_μν=R\_μν−½Rg\_μν. Define a predicate EinsteinEq(G,T,Λ,κ) meaning G+Λg=κT, κ=8πG\_N/c⁴.

**Theory.** At initial stage treat curvature data as supplied with explicit symmetries, not derived from arbitrary arrays. A full GR formalization requires smooth Lorentzian metrics, Levi-Civita connection, derivatives and curvature construction. The interface guards against conflating the stress-energy tensor with the Einstein or Riemann tensor.

**Derivation, example, or research design.** Use metric inverse g^{μν} to contract R_{μν} into R, and set Einstein tensor G=Ric−Rg/2. Specify a curvature sign convention and distinguish G\_N, Newton's constant, from the tensor G. EinsteinEq means G+Λg=κT, κ=8πG\_N/c⁴. Stress-energy includes momentum and stresses; tensors are mathematical objects, not heavy particles. Local coordinates are an interface to geometry, not an independent physical law.

**Machine-check status:** Lean definition or typed interface checked. 

The following excerpt is from the checked source (surrounding section variables/imports are in Appendix A).

```lean
def EinsteinComponent (ricci scalar metric stress lam k : ℚ) : Prop :=
  ricci-scalar*metric/2+lam*metric=k*stress
```


**Lean declarations and locations:** `UAC.EinsteinComponent` (lines 1047–1049); `UAC.curvature` (lines 777–778); `UAC.ricci` (lines 779–780).


**Scope and remaining acceptance criteria.** The typed definitions/interface compiled. Theorems about actual representations or analytic structures must be supplied separately. define index contraction and equation for finite matrices/tensor data, add trace identity as a separate theorem. Acceptance: dimensional assumptions and distinction between input curvature data and a geometrically constructed curvature.


### UAC-062 — Trace reversal of the four-dimensional Einstein equation

**Classification:** Proof. **Dependencies:** UAC-061. **Background:** [8, 11, 16].

**Formal target and assumptions.** Assume dimension n=4, invertible metric and EinsteinEq. Show −R+4Λ=κ tr\_g(T); if Λ=0, derive R\_μν=κ(T\_μν−½ tr\_g(T)g\_μν). More generally recover R\_μν=κ(T\_μν−½Tg\_μν)+Λg\_μν.

**Theory.** Take g-inverse contraction; tr\_g(g)=4, so tr\_g(G)=R−2R=−R. Substitute the trace result back into the original equation. This is an algebraic consequence of the assumed field equation, not a derivation of that equation itself.

**Derivation, example, or research design.** Contract EinsteinEq by g^{μν}. Since g^{μν}g_{μν}=4, the left side is R−2R+4Λ=−R+4Λ. Write T=tr\_g(T), so R=4Λ−κT. Substitute this into Ric−Rg/2+Λg=κT to get Ric=κ(T\_tensor−Tg/2)+Λg. In dimension n≠2 the trace coefficient is 1−n/2 and the trace reversal changes; the stated theorem is four-dimensional.

**Machine-check status:** Core mathematical theorem checked in Lean. 

The following excerpt is from the checked source (surrounding section variables/imports are in Appendix A).

```lean
theorem uac062 (R Lam k T : K) (h : -R + 4*Lam = k*T) :
    R = 4*Lam-k*T := by linarith
```


**Lean declarations and locations:** `UAC.uac062` (lines 509–511); `UAC.uac062_tensor` (lines 512–518).


**Scope and remaining acceptance criteria.** The core statement represented by the listed theorem(s) compiled. Any ancillary corollary, external model instantiation or implementation listed below is not automatically certified. finite dimension 4, prove contraction linearity and identity trace, then algebra. Acceptance: include general Λ and specialize; verify signs under chosen convention.


### UAC-063 — Vacuum Ricci does not imply zero full curvature (algebraic model)

**Classification:** Proof. **Dependencies:** UAC-061. **Background:** [8, 11, 16].

**Formal target and assumptions.** Construct an algebraic curvature tensor in four-dimensional Euclidean space whose Ricci contraction vanishes but whose Riemann components do not. Use sectional entries R\_1212=1, R\_1313=−1, R\_2424=−1, R\_3434=1, all other independent plane entries zero, extend by Riemann symmetries.

**Theory.** Each diagonal Ricci sum of sectional entries is zero, off-diagonal terms zero; first Bianchi identity holds for a curvature operator diagonal on simple wedge basis (check index cases explicitly). A nonzero component witnesses nonflat algebraic curvature. This Euclidean example refutes a purely algebraic implication; it is not a physical vacuum solution.

**Derivation, example, or research design.** On an orthonormal Euclidean basis e₁,…,e₄ assign weights +1 to planes 12,34, −1 to 13,24 and 0 to 14,23, keeping weights symmetric. Define R_{ijkl}=w_{ij}(δ_{ik}δ_{jl}−δ_{il}δ_{jk}); diagonal weights are zero. Antisymmetries and pair symmetry follow from the deltas; the cyclic Bianchi sum vanishes because only paired indices contribute and those contributions cancel. Ric_{jl}=Σ\_iR_{ijil} is diagonal and each diagonal sum of incident weights is zero. Yet R_{1212}=1. The finite Lean certificate checks all indices and symmetries, not a Lorentzian vacuum solution.

**Machine-check status:** Finite native-decision certificate checked. 

The following excerpt is from the checked source (surrounding section variables/imports are in Appendix A).

```lean
theorem uac063 :
    (∀ i j k l : Fin 4, curvature i j k l = -curvature j i k l ∧
      curvature i j k l = -curvature i j l k ∧
      curvature i j k l = curvature k l i j ∧
      curvature i j k l + curvature i k l j + curvature i l j k = 0) ∧
    (∀ j l : Fin 4, ricci j l = 0) ∧ curvature 0 1 0 1 ≠ 0 := by native_decide
```


**Lean declarations and locations:** `UAC.sectionWeight` (lines 772–776); `UAC.curvature` (lines 777–778); `UAC.ricci` (lines 779–780); `UAC.uac063` (lines 781–787).


**Scope and remaining acceptance criteria.** The finite certificate compiled using native decision. Compiler-trust axioms are logged; this is not an analytic universal result. finite Fin 4 tensor + explicit definitions, verify symmetries, Bianchi and contraction by finite enumeration; use rational values. Acceptance: nonzero curvature with zero Ricci; distinguish from Lorentzian Schwarzschild and wave solutions.


### UAC-064 — Vacuum gravity compatibility obligations for emergent models

**Classification:** Reduction. **Dependencies:** UAC-061, UAC-062, UAC-063. **Background:** [8, 11, 16].

**Formal target and assumptions.** A proposed microscopic reconstruction of geometry must distinguish local source T=0 from the stronger statement Riemann=0. Specify an interface where an effective vacuum field satisfies Ricci=0 for Λ=0 while nonzero curvature is permitted.

**Theory.** Trace reversal establishes the vacuum Ricci condition only. To realize actual gravitational degrees of freedom, derive metric and curvature from a smooth Lorentzian geometry and demonstrate a nonflat vacuum solution or propagating linearized vacuum modes. Algebraic counterexample PR063 is only a preliminary obstacle to source-only representations.

**Derivation, example, or research design.** In four dimensions, EinsteinEq with T=0, Λ=0 implies Ric=0 by UAC-062. UAC-063 disproves Ric=0⇒Riemann=0 at the algebraic level. General relativity additionally admits vacuum curvature such as Schwarzschild exterior and gravitational radiation. A candidate emergent theory must reconstruct the full curvature tensor, allow nonzero Weyl degrees of freedom and recover their dynamics. No derivation may define curvature to vanish whenever local stress-energy vanishes.

**Machine-check status:** Partial or conditional Lean result; remaining obligations open. 

The following excerpt is from the checked source (surrounding section variables/imports are in Appendix A).

```lean
theorem uac062 (R Lam k T : K) (h : -R + 4*Lam = k*T) :
    R = 4*Lam-k*T := by linarith
```


**Lean declarations and locations:** `UAC.uac062` (lines 509–511); `UAC.uac063` (lines 781–787); `UAC.GravityObligations` (lines 878–884).


**Scope and remaining acceptance criteria.** The listed subresult(s) compiled, but the complete original target is not fully formalized. The prose derivation remains an independently reviewable mathematical argument, not a machine certificate for omitted obligations. formalize logical reduction and non-implication; later import or construct smooth differential geometry to verify a specific vacuum solution. Acceptance: no claiming the algebraic example solves GR or proves gravitational-wave physics.


### UAC-065 — Spherical Newtonian surface-gravity identity

**Classification:** Proof. **Dependencies:** None (foundation). **Background:** [8, 11, 16].

**Formal target and assumptions.** Assume spherical Newtonian model with positive mass M, radius R, G\_N>0 and mean density ρ̄=M/(4πR³/3). Prove g=G\_N M/R²=(4πG\_N/3)ρ̄R.

**Theory.** Substitute M=(4π/3)ρ̄R³ and cancel the positive radius. The weak-field and spherical assumptions supply the starting physical law; the formal proof establishes algebraic equivalence, not shell theorem or GR.

**Derivation, example, or research design.** For a spherical body of radius R>0 and mass M, average density is ρ=M/(4πR³/3), hence M=(4π/3)ρR³. Substitute into g=G\_N M/R² and cancel R²: g=(4πG\_N/3)ρR. Dimensions are L/T² for g, M/L³ for density. This is a Newtonian spherical weak-field relationship, not the Einstein equation or a claim that surface acceleration follows solely from density.

**Machine-check status:** Core mathematical theorem checked in Lean. 

The following excerpt is from the checked source (surrounding section variables/imports are in Appendix A).

```lean
theorem uac065 (G M r vol rho : K) (hr : r ≠ 0)
    (hm : M = vol*r^3*rho) : G*M/r^2 = G*vol*rho*r := by
  rw [hm]
  have hh : r^2 ≠ 0 := pow_ne_zero _ hr
  apply (div_eq_iff hh).mpr
  ring
```


**Lean declarations and locations:** `UAC.uac065` (lines 519–525).


**Scope and remaining acceptance criteria.** The core statement represented by the listed theorem(s) compiled. Any ancillary corollary, external model instantiation or implementation listed below is not automatically certified. define positive-parameter variables, field-simp with R≠0 and ring. Acceptance: radius and density dimensions documented, exact equality with no empirical claim.


### UAC-066 — Earth–Mars gravity ratio from paper data

**Classification:** Verification. **Dependencies:** UAC-065. **Background:** [8, 11, 16].

**Formal target and assumptions.** Use the paper's values M\_E=5.9722×10²⁴ kg, M\_M=6.4169×10²³ kg, R\_E=6371.0 km, R\_M=3389.5 km. Verify ratio g\_E/g\_M=(M\_E/M\_M)(R\_M/R\_E)² lies between 2.62 and 2.65.

**Theory.** G\_N and consistent radius units cancel. Represent reported decimals as rational inputs; use exact inequalities. NASA comparison in the paper: 9.82/3.73≈2.633. Parameter precision and spherical approximation are not proven by arithmetic.

**Derivation, example, or research design.** Express both radii in kilometers so the length units cancel, and the masses in common kilograms. The exact rational ratio is (59722/64169)·10·(33895/63710)². Cross-multiplication or rational normalization establishes 2.62<ratio<2.65. Measured surface effective gravity can include rotation and local departures from sphericity; this is the nominal weak-field comparison using the manuscript's data.

**Machine-check status:** Core mathematical theorem checked in Lean. 

The following excerpt is from the checked source (surrounding section variables/imports are in Appendix A).

```lean
theorem uac066 : (262/100:ℚ) < gravityRatio ∧ gravityRatio < 265/100 := by
  norm_num [gravityRatio]
```


**Lean declarations and locations:** `UAC.gravityRatio` (lines 526–526); `UAC.uac066` (lines 528–529).


**Scope and remaining acceptance criteria.** The core statement represented by the listed theorem(s) compiled. Any ancillary corollary, external model instantiation or implementation listed below is not automatically certified. literal ℚ values, prove exact formula and interval with norm\_num/decide or explicit cross-multiplication; validate data provenance from manuscript ref [11]. Acceptance: rational certificate and units; no claim to verify NASA's observations.


### UAC-067 — Distinguish gravitational acceleration and tidal gradient

**Classification:** Proof. **Dependencies:** UAC-065. **Background:** [8, 11, 16].

**Formal target and assumptions.** For potential Φ(r)=−G\_NM/r, r>0, show g magnitude G\_NM/r² and second radial derivative Φ''(r)=−2G\_NM/r³. Thus tidal magnitude τ=2G\_NM/R³=(8πG\_N/3)ρ̄.

**Theory.** Differentiate twice, using positive r; plug in mean density. Earth–Mars τ ratio equals ratio of mean densities under consistent spherical model, approximately 1.40 with manuscript values. This is not the same observable as surface acceleration, nor a full Riemann tensor.

**Derivation, example, or research design.** Differentiate Φ(r)=−G\_NM r⁻¹: Φ'(r)=G\_NM/r², Φ''(r)=−2G\_NM/r³. Thus the magnitude of radial acceleration is Φ' and its radial change has magnitude 2G\_NM/r³, with units 1/T². At R, substitute M=(4π/3)ρR³ to obtain (8πG\_N/3)ρ. The Earth/Mars tidal ratio is (59722/64169)·10·(33895/63710)³ and lies in (1.39,1.42). The Lean numeric check does not prove differentiability of Φ.

**Machine-check status:** Partial or conditional Lean result; remaining obligations open. 

The following excerpt is from the checked source (surrounding section variables/imports are in Appendix A).

```lean
theorem uac067_numeric : (139/100:ℚ) < tidalRatio ∧ tidalRatio < 142/100 := by
  norm_num [tidalRatio]
```


**Lean declarations and locations:** `UAC.tidalRatio` (lines 527–527); `UAC.uac067_numeric` (lines 530–532); `UAC.TidalIdentityTarget` (lines 1138–1139).


**Scope and remaining acceptance criteria.** The listed subresult(s) compiled, but the complete original target is not fully formalized. The prose derivation remains an independently reviewable mathematical argument, not a machine certificate for omitted obligations. stage derivative lemmas for reciprocal powers in ℝ, then algebra; verify ratio interval 1.39–1.42 using rational approximate densities or mass/radius formula. Acceptance: signs, units (τ has s⁻²), and assumptions explicit.


### UAC-068 — Information-geometric gravity recovery with independent predictions

**Classification:** Hypothesis. **Dependencies:** UAC-057, UAC-058, UAC-060, UAC-061, UAC-064, UAC-065, UAC-067. **Background:** [8, 11, 16].

**Formal target and assumptions.** Given specified microscopic quantum model and C\_ℓ that reconstructs g and T, ask whether a low-energy scaling limit satisfies EinsteinEq and Newtonian consistency, including vacuum solutions, stress-energy conservation and correct causal signature.

**Theory.** Necessary obligations: define microscopic states, observable map, covariance, smooth limit, Lorentzian signature, derivative approximations, dynamical equation, conservation and independent observable predictions. String-like modes may be one candidate, not an axiom of nature. A model reproducing known equations only by definition is circular.

**Derivation, example, or research design.** Specify microscopic Hilbert-space or other state model, admissible relational observables, map C\_ℓ≔(g\_ℓ,T\_ℓ) and scaling parameter. Require correct dimensions, Lorentzian causal behavior, coordinate invariance, conservation and vacuum as independent checks. Then derive a continuum equation and verify its low-energy predictions against known gravity. A discriminating observable must be predicted independently rather than used as calibration. This remains open and does not follow from the algebraic vacuum counterexample.

**Machine-check status:** Open hypothesis; typed specification only. 

The following excerpt is from the checked source (surrounding section variables/imports are in Appendix A).

```lean
structure GravityObligations where
  covariance : Prop
  lorentzSignature : Prop
  einsteinLimit : Prop
  vacuumDynamics : Prop
  conservation : Prop
  independentObservableTest : Prop
```


**Lean declarations and locations:** `UAC.GravityObligations` (lines 878–884); `UAC.GravityRecovery` (lines 885–888).


**Scope and remaining acceptance criteria.** This is an open hypothesis. The compiled predicate specifies a possible obligation; no theorem establishes it, and empirical evaluation remains required if applicable. write records for candidate reconstruction and separate conditional theorem statements, verify no proof assumes the conclusion through definitions. Acceptance: no “proof of gravity” until every mathematical reduction is proven and distinct empirical tests are validated. This is an open model-specific research hypothesis.



## Part VII — DNA and biological morphogenesis


### UAC-069 — Genetic sequence and parameterized developmental rule

**Classification:** Definition. **Dependencies:** UAC-001. **Background:** [12–15].

**Formal target and assumptions.** Define alphabet Base={A,C,G,T}, a genome as a finite word D, and a developmental state type X. Define a context type E and update F : Genome→E→X→X (or time-dependent/stochastic analogue). Distinguish inherited sequence, regulatory state, initial state, signal field and environment.

**Theory.** The same genome can parameterize different outputs because context and starting state are part of the dynamical system. Do not equate an arbitrary alphabet string with a functioning biological genome or assume DNA directly positions every atom.

**Derivation, example, or research design.** Let DNA be a word over {A,C,G,T}; a developmental state includes regulatory expression, spatial arrangement and current signals, while E includes resources and boundary conditions. Updates F(D,E,X) are parameterized by inherited information and current context. One can extend to stochastic kernels or ODEs with explicitly stated domains. A genetic sequence does not assign atom coordinates; molecular interactions and cellular machinery mediate its effects.

**Machine-check status:** Lean definition or typed interface checked. 

The following excerpt is from the checked source (surrounding section variables/imports are in Appendix A).

```lean
inductive Base | A | C | G | T deriving DecidableEq, Repr
```


**Lean declarations and locations:** `UAC.Base` (lines 543–543); `UAC.Genome` (lines 544–544); `UAC.Development` (lines 545–546).


**Scope and remaining acceptance criteria.** The typed definitions/interface compiled. Theorems about actual representations or analytic structures must be supplied separately. define inductive four-symbol alphabet, lists/vectors of bases, abstract typed local-rule structure. Acceptance: a simple context-dependent rule, no empirical assertion about an actual gene.


### UAC-070 — Context dependence despite identical genetic instruction

**Classification:** Proof. **Dependencies:** UAC-069. **Background:** [12–15].

**Formal target and assumptions.** Give an explicit finite counterexample to “same D implies same developmental configuration.” Let X={A,B,C} cell fates and E include signal level u. Define F\_D(u) by fixed threshold classifications; same D with u=0.8 vs u=0.1 yields A vs C.

**Theory.** A single deterministic program can have distinct outputs on different inputs. This is a logical existence result about the model, not proof that actual development is completely determined by a threshold or genotype.

**Derivation, example, or research design.** With fixed thresholds low=1/4, high=13/20, choose context u=4/5 or u=1/10. Since 4/5≥13/20 the fate is A; since 1/10<1/4 the fate is C. Both use the same deterministic response rule and can have identical D. Thus D alone does not determine the response in this model. This finite counterexample demonstrates context dependence, not a particular biological gene mechanism.

**Machine-check status:** Core mathematical theorem checked in Lean. 

The following excerpt is from the checked source (surrounding section variables/imports are in Appendix A).

```lean
theorem uac070 : fate (1/4) (13/20) (4/5) = 2 ∧ fate (1/4) (13/20) (1/10) = 0 := by
  norm_num [fate]
```


**Lean declarations and locations:** `UAC.uac070` (lines 548–550); `UAC.fate` (lines 547–547).


**Scope and remaining acceptance criteria.** The core statement represented by the listed theorem(s) compiled. Any ancillary corollary, external model instantiation or implementation listed below is not automatically certified. implement toy thresholds over ℚ, prove two different outputs for the same parameter D, then generic lemma if context-sensitive outputs differ. Acceptance: explicit witnesses; contradiction only to universal DNA-only model, not empirical generalization.


### UAC-071 — Discrete diffusion-decay boundary value problem

**Classification:** Definition. **Dependencies:** None (foundation). **Background:** [12–15].

**Formal target and assumptions.** For N≥3 sites 0,…,N−1 with u₀=1 and u_{N−1}=0, let D\_m>0, k≥0. Define steady interior equation D\_m(u_{i−1}−2u\_i+u_{i+1})−ku\_i=0. Define tridiagonal A with diagonal 2D\_m+k and off-diagonal −D\_m, and b=(D\_m,0,…,0) for the N−2 unknowns.

**Theory.** This is a one-dimensional normalized toy gradient; boundary site values are prescribed. A expresses discrete local signaling, not calibrated tissue physics. For N=3 the single RHS entry is D\_m because right endpoint is zero.

**Derivation, example, or research design.** For sites 0,…,N with N≥2, boundary values 1 and 0, rearrange D(u_{i-1}−2u\_i+u_{i+1})−ku\_i=0 into (2D+k)u\_i−Du_{i-1}−Du_{i+1}=0. Eliminate the known endpoints: b₁=D, all other entries zero, and matrix A tridiagonal with positive diagonal and negative nearest-neighbor coefficients. The manuscript experiment uses N=79 intervals, 80 sites; distinguish N sites from N intervals. No dynamic biological assumptions follow from this steady linear model.

**Machine-check status:** Lean definition or typed interface checked. 

The following excerpt is from the checked source (surrounding section variables/imports are in Appendix A).

```lean
def Steady (N : Nat) (D k : ℚ) (u : Nat → ℚ) : Prop :=
  u 0 = 1 ∧ u N = 0 ∧ ∀ i, 0 < i → i < N →
    D*(u (i-1)-2*u i+u (i+1))-k*u i=0
```


**Lean declarations and locations:** `UAC.Steady` (lines 551–554).


**Scope and remaining acceptance criteria.** The typed definitions/interface compiled. Theorems about actual representations or analytic structures must be supplied separately. define Fin N sites and interior Fin(N−2), neighbor indexing and boundary conditions; define matrix entries and RHS. Acceptance: prove matrix form equivalent to all interior equations, avoiding out-of-bounds index arithmetic.


### UAC-072 — Energy identity and uniqueness of diffusion-decay solution

**Classification:** Proof. **Dependencies:** UAC-071. **Background:** [12–15].

**Formal target and assumptions.** For arbitrary interior v with boundary extensions v₀=v_{N−1}=0, prove vᵀAv=D\_m∑_{i=0}^{N−2}(v_{i+1}−v\_i)²+k∑_{i=1}^{N−2}v\_i². Show strict positivity whenever v≠0.

**Theory.** Expand squares and gather cross terms. If energy is zero, positive D\_m gives every neighbor difference zero, so by zero boundaries v is identically zero. Thus kernel of A is zero; in finite dimension A invertible. Existence and uniqueness for every b follows.

**Derivation, example, or research design.** Extend any difference v of two candidate interior solutions by zero endpoints. Expand Σ_{i=0}^{N−1}(v_{i+1}−v\_i)²: every interior square occurs twice and each adjacent product has coefficient −2. Multiplying by D and adding kΣ interior v\_i² gives vᵀAv. It is nonnegative; if zero, D>0 forces each adjacent difference zero, then endpoints force v=0. Thus A is positive definite and injective, and in finite equal dimensions invertible. Existence and uniqueness follow, including k=0.

**Machine-check status:** Partial or conditional Lean result; remaining obligations open. 

The following excerpt is from the checked source (surrounding section variables/imports are in Appendix A).

```lean
theorem uac072_local (D k x y : ℚ) (hd : 0 < D) (hk : 0 ≤ k) :
    0 ≤ D*(x-y)^2+k*x^2 := by positivity
```


**Lean declarations and locations:** `UAC.uac072_local` (lines 794–796); `UAC.DiffusionUniqueTarget` (lines 1050–1051).


**Scope and remaining acceptance criteria.** The listed subresult(s) compiled, but the complete original target is not fully formalized. The prose derivation remains an independently reviewable mathematical argument, not a machine certificate for omitted obligations. finite telescoping/index identity, sum-of-squares zero lemma, linear map injectivity→surjectivity for equal finite dimensions. Acceptance: k=0 included, D\_m>0 crucial.


### UAC-073 — Discrete maximum principle and bounds 0≤u≤1

**Classification:** Proof. **Dependencies:** UAC-071, UAC-072. **Background:** [12–15].

**Formal target and assumptions.** Prove every solution of the boundary problem satisfies 0≤u\_i≤1. For k>0, any negative interior minimum contradicts the equation because neighbors are at least u\_i and −ku\_i>0; any positive interior maximum >1 similarly contradicts it.

**Theory.** At k=0, equality at an interior global extremum forces both neighbors to have the same value; propagate to either endpoint, contrary to extremum outside [0,1]. Alternatively derive k=0 linear profile separately. Strict interior positivity follows by zero-minimum propagation to left endpoint; interior value <1 follows similarly or k>0.

**Derivation, example, or research design.** For k>0 take a negative interior minimum u\_i. Both neighbors are ≥u\_i, so DΔu\_i≥0 and −ku\_i>0, contradicting the equation. Similarly a maximum >1 implies DΔu\_i≤0 and −ku\_i<0. For k=0 an interior strict out-of-range extremum forces its neighbors equal by the equation; propagate to a boundary, contradiction. The same argument for an interior zero or one gives strict interior positivity (and u\_i<1) because the left and right boundary values differ.

**Machine-check status:** Partial or conditional Lean result; remaining obligations open. 

The following excerpt is from the checked source (surrounding section variables/imports are in Appendix A).

```lean
theorem uac073_local (D k l u r : ℚ) (hd : 0 < D) (hk : 0 < k)
    (hl : u ≤ l) (hr : u ≤ r) (hu : u < 0) :
    D*(l-2*u+r)-k*u > 0 := by
  have h1 : 0 ≤ l-2*u+r := by linarith
  have h2 := mul_nonneg hd.le h1
  have h3 := mul_neg_of_pos_of_neg hk hu
  linarith
```


**Lean declarations and locations:** `UAC.uac073_local` (lines 555–562); `UAC.MaximumTarget` (lines 1052–1053).


**Scope and remaining acceptance criteria.** The listed subresult(s) compiled, but the complete original target is not fully formalized. The prose derivation remains an independently reviewable mathematical argument, not a machine certificate for omitted obligations. finite argmin/argmax and neighbor propagation; prove non-strict bounds first, strict interior second. Acceptance: separate k=0 and k>0 cases with boundary values included.


### UAC-074 — Monotone spatial concentration and exact linear limiting case

**Classification:** Proof. **Dependencies:** UAC-071, UAC-073. **Background:** [12–15].

**Formal target and assumptions.** Show u_{i+1}<u\_i for every adjacent pair. From the recurrence, u_{i+1}−u\_i=(u\_i−u_{i−1})+(k/D\_m)u\_i, so consecutive forward differences are nondecreasing. The last forward difference equals −u_{N−2}<0; all earlier ones are ≤ it.

**Theory.** When k=0, differences are constant, and boundary endpoints give u\_i=1−i/(N−1). Thus monotonicity is a theorem of this model, not a property of every biological signal.

**Derivation, example, or research design.** Let d\_i=u_{i+1}−u\_i. The equation gives d\_i−d_{i−1}=(k/D)u\_i≥0 by UAC-073. The last d_{N−1}=−u_{N−1}<0 from strict interior positivity, hence every preceding d\_i<0. For k=0 all differences are equal and boundary conditions imply d\_i=−1/N, so u\_i=1−i/N. The verified local inequality and linear recurrence are not a complete Lean proof of the global monotonicity theorem.

**Machine-check status:** Partial or conditional Lean result; remaining obligations open. 

The following excerpt is from the checked source (surrounding section variables/imports are in Appendix A).

```lean
theorem uac074_local (D k l u r : ℚ) (hd : 0 < D) (hk : 0 ≤ k)
    (hu : 0 ≤ u) (h : D*(l-2*u+r)-k*u=0) :
    u-l ≤ r-u := by
  by_contra hn
  have hn' : l-2*u+r < 0 := by linarith
  have h1 := mul_neg_of_pos_of_neg hd hn'
  have h2 := mul_nonneg hk hu
  linarith
```


**Lean declarations and locations:** `UAC.uac074_local` (lines 563–571); `UAC.uac074_linear` (lines 1110–1112); `UAC.MonotoneTarget` (lines 1054–1055).


**Scope and remaining acceptance criteria.** The listed subresult(s) compiled, but the complete original target is not fully formalized. The prose derivation remains an independently reviewable mathematical argument, not a machine certificate for omitted obligations. define differences with safe indexing, prove recurrence, induction for order, strict decrease and linear case. Acceptance: exact endpoints and all sites; handle N=3.


### UAC-075 — Increasing decay decreases interior signal

**Classification:** Proof. **Dependencies:** UAC-071, UAC-072, UAC-073. **Background:** [12–15].

**Formal target and assumptions.** Let u solve decay k and v solve k'≥k, same boundary values D\_m>0. Prove v\_i≤u\_i everywhere, strictly at interior sites if k'>k.

**Theory.** Set w=u−v, with zero boundary. For operator A\_k, A\_k w=(k'−k)v≥0 componentwise. A negative minimum of w contradicts A\_k w≥0 for k>0; for k=0 propagate equality at a negative minimum to boundaries. If k'>k, interior v>0, hence RHS strictly positive, ruling out an interior zero minimum.

**Derivation, example, or research design.** Let w=v−u. Subtract the two equations written at decay k: DΔw−kw=(k'−k)v≥0 and w has zero endpoints. If w had a positive maximum, the left side would be ≤0 and strictly negative if k>0. If k'=k, uniqueness gives w=0. If k'>k, strict interior positivity of v makes the right side positive at any interior maximum, even k=0. Hence w≤0 and an interior zero would yield the same contradiction; strict interior inequality follows.

**Machine-check status:** Partial or conditional Lean result; remaining obligations open. 

The following excerpt is from the checked source (surrounding section variables/imports are in Appendix A).

```lean
theorem uac075_local (D k kp l u r v : ℚ) (hd : 0 < D) (hk : 0 ≤ k)
    (hkp : k < kp) (hu : 0 < u) (hv : u ≤ v)
    (hl : l ≤ v-u) (hr : r ≤ v-u) :
    D*(l-2*(v-u)+r)-k*(v-u) < (kp-k)*v := by
  have h1 := mul_nonpos_of_nonneg_of_nonpos hd.le (show l-2*(v-u)+r ≤ 0 by linarith)
  have h2 := mul_nonneg hk (sub_nonneg.mpr hv)
  have h3 := mul_pos (sub_pos.mpr hkp) (hu.trans_le hv)
  linarith
```


**Lean declarations and locations:** `UAC.uac075_local` (lines 572–580); `UAC.DecayOrderingTarget` (lines 1056–1057).


**Scope and remaining acceptance criteria.** The listed subresult(s) compiled, but the complete original target is not fully formalized. The prose derivation remains an independently reviewable mathematical argument, not a machine certificate for omitted obligations. generalized comparison/maximum principle with nonnegative RHS and zero boundaries, then specialize to w. Acceptance: strict conclusion only for interior and k'>k; no extrapolation to nonlinear reaction networks.


### UAC-076 — Threshold-based cell-fate map and spatial boundaries

**Classification:** Definition. **Dependencies:** UAC-069, UAC-071. **Background:** [12–15].

**Formal target and assumptions.** Choose thresholds 0≤θ\_low<θ\_high≤1. Define fate A if u≥θ\_high, B if θ\_low≤u<θ\_high, else C. Define fate counts as finite cardinalities of their inverse-image sets.

**Theory.** These abstract fates stand for a fixed response “program.” Ties are assigned consistently to the higher class, crucial for exact reproducibility. Count includes both endpoints as the paper's calculation does.

**Derivation, example, or research design.** Define fate rank f(u)=2 when u≥high, 1 when low≤u<high, and 0 otherwise. The inequalities make boundary cases unambiguous and the sets partition the finite site set. Counts are #A=Σ\_i1[u\_i≥high], #B=Σ\_i1[low≤u\_i<high], #C=Σ\_i1[u\_i<low]. For arbitrary profiles do not infer contiguous regions; that requires monotonicity in UAC-077.

**Machine-check status:** Lean definition or typed interface checked. 

The following excerpt is from the checked source (surrounding section variables/imports are in Appendix A).

```lean
def fate (low high u : ℚ) : Nat := if high ≤ u then 2 else if low ≤ u then 1 else 0
```


**Lean declarations and locations:** `UAC.fate` (lines 547–547); `UAC.countFates` (lines 630–632).


**Scope and remaining acceptance criteria.** The typed definitions/interface compiled. Theorems about actual representations or analytic structures must be supplied separately. use an inductive Fate with decidable equality, exact rational thresholds and Finset.card. Acceptance: classify equal-to-threshold cases and prove counts sum to N.


### UAC-077 — Contiguous fate regions under monotone gradient

**Classification:** Proof. **Dependencies:** UAC-074, UAC-076. **Background:** [12–15].

**Formal target and assumptions.** For nonincreasing u over ordered sites, show all A sites form an initial segment, all C sites form a terminal segment, and all B sites lie between them (possibly empty). The sequence of fate ranks A=2,B=1,C=0 is nonincreasing.

**Theory.** Threshold map is monotone in u. Compose it with nonincreasing sequence; prove for i<j that rank\_i≥rank\_j. An initial/terminal segment characterization follows directly from the order. This explains region geometry from local rule and spatial field without an explicit coordinate blueprint.

**Derivation, example, or research design.** For any u≤v, f(u)≤f(v): if u≥high then v≥high; if u lies between thresholds then v lies in B or A; if u<low then f(u)=0. Therefore a spatially nonincreasing u\_i produces a nonincreasing fate rank, so an A at index j forces all earlier indices A, a C at index j forces all later indices C, and B occupies the interval between. Empty intervals and exact threshold ties are included by the definition.

**Machine-check status:** Partial or conditional Lean result; remaining obligations open. 

The following excerpt is from the checked source (surrounding section variables/imports are in Appendix A).

```lean
theorem uac077 (low high u v : ℚ) (h : u ≤ v) :
    fate low high u ≤ fate low high v := by
  by_cases hu : high ≤ u
  · have hv : high ≤ v := hu.trans h
    simp [fate,hu,hv]
  · by_cases hv : high ≤ v
    · by_cases hl : low ≤ u <;> simp [fate,hu,hv,hl]
    · by_cases hl : low ≤ u
      · have hlv := hl.trans h
        simp [fate,hu,hv,hl,hlv]
      · by_cases hlv : low ≤ v <;> simp [fate,hu,hv,hl,hlv]
```


**Lean declarations and locations:** `UAC.uac077` (lines 581–592).


**Scope and remaining acceptance criteria.** The listed subresult(s) compiled, but the complete original target is not fully formalized. The prose derivation remains an independently reviewable mathematical argument, not a machine certificate for omitted obligations. prove fateRank monotone and region membership implications, then optional boundary indices as counts. Acceptance: empty A/B/C allowed under general thresholds; for paper thresholds endpoints ensure A and C nonempty.


### UAC-078 — Fate count changes under increased decay

**Classification:** Proof. **Dependencies:** UAC-075, UAC-076. **Background:** [12–15].

**Formal target and assumptions.** For k'≥k, prove #A(k')≤#A(k), #C(k')≥#C(k), and #(A∪B)(k')≤#(A∪B)(k). Do not claim #B alone is monotone.

**Theory.** Pointwise signal ordering implies high-threshold sets shrink and low-threshold-failure sets grow. B is a difference of two nested threshold sets that may both shrink, so its count may increase, decrease or stay fixed. This supplies a provable subset of the paper's pattern-change hypothesis.

**Derivation, example, or research design.** By UAC-075, v\_i≤u\_i. Thus {i:v\_i≥high}⊆{i:u\_i≥high}; similarly for low, giving decreases in #A and #(A∪B). Complements give an increase in #C. The band count #B is the difference of two nonincreasing counts, which need not be monotone. The Lean cardinality theorem proves upper-threshold inclusion for any finite rational profiles; positivity/ordering of the actual solutions is still a separate obligation.

**Machine-check status:** Partial or conditional Lean result; remaining obligations open. 

The following excerpt is from the checked source (surrounding section variables/imports are in Appendix A).

```lean
theorem uac078 {I : Type*} [Fintype I] (u v : I → ℚ) (h : ∀ i, v i ≤ u i) (t : ℚ) :
    (univ.filter (fun i => t ≤ v i)).card ≤ (univ.filter (fun i => t ≤ u i)).card := by
  apply card_le_card
  intro i hi
  simp only [mem_filter,mem_univ,true_and] at hi ⊢
  exact hi.trans (h i)
```


**Lean declarations and locations:** `UAC.uac078` (lines 593–599).


**Scope and remaining acceptance criteria.** The listed subresult(s) compiled, but the complete original target is not fully formalized. The prose derivation remains an independently reviewable mathematical argument, not a machine certificate for omitted obligations. use Finset subset/card monotonicity, prove inequalities using threshold conditions. Acceptance: three claims only; optional counterexample for B monotonicity at abstract monotone profiles.


### UAC-079 — Exact rational reproduction of 80-site signaling experiment

**Classification:** Verification. **Dependencies:** UAC-071, UAC-072, UAC-076. **Background:** [12–15].

**Formal target and assumptions.** For N=80, D\_m=1, θ\_high=13/20, θ\_low=1/4, k∈{1/1000,1/250,2/125}, verify exact counts (14,28,38), (7,15,58), (4,7,69) respectively. Verify u₃₉ intervals [0.2699,0.2701], [0.0843,0.0845], [0.0071,0.0074].

**Theory.** Rather than trust floating-point NumPy, solve the tridiagonal rational recurrence by an exact certificate: take c₇₉=0,c₇₈=1 and recursively c_{i−1}=(2+k)c\_i−c_{i+1}; define u\_i=c\_i/c₀. Verify c₀>0, boundary and recurrence, then uniqueness from PR072.

**Derivation, example, or research design.** Compute backwards c\_N=0,c_{N−1}=1,c_{i−1}=(2+k)c\_i−c_{i+1}; if c₀>0 then u\_i=c\_i/c₀ satisfies both boundaries and all 78 interior equations for each of three k. Check all 79 strict adjacent inequalities, the exact midpoint intervals, and 80 classifications at each k. The counts are (14,28,38), (7,15,58), (4,7,69). Both Python Fraction checks and Lean native rational certificates reproduce the result; native decision uses Lean's compiler trust, not experimental evidence.

**Machine-check status:** Finite native-decision certificate checked. 

The following excerpt is from the checked source (surrounding section variables/imports are in Appendix A).

```lean
theorem uac079_a : certificate (1/1000) [14,28,38] (2699/10000) (2701/10000) = true := by native_decide
```


**Lean declarations and locations:** `UAC.rawProfile` (lines 623–626); `UAC.profile` (lines 627–629); `UAC.countFates` (lines 630–632); `UAC.certificate` (lines 633–640); `UAC.uac079_a` (lines 641–641); `UAC.uac079_b` (lines 642–642); `UAC.uac079_c` (lines 643–644).


**Scope and remaining acceptance criteria.** The finite certificate compiled using native decision. Compiler-trust axioms are logged; this is not an analytic universal result. implement rational recurrence safe indexing, prove solution certificate, compute counts using exact comparison and native\_decide only for finite rational predicates. Acceptance: 3 certificates, 240 fate classifications, explicit interval checks; paper's floating illustration upgraded to proposed exact verification, not actual organism evidence.


### UAC-080 — Classification robustness under bounded perturbation

**Classification:** Proof. **Dependencies:** UAC-076. **Background:** [12–15].

**Formal target and assumptions.** Let u,v be real profiles with |u\_i−v\_i|≤δ. If min(|u\_i−θ\_low|,|u\_i−θ\_high|)>δ, prove fate\_u(i)=fate\_v(i). Consequently mismatch count ≤ number of sites whose original values are within δ of at least one threshold.

**Theory.** Strict margin ensures perturbation cannot cross or hit either threshold; compare all inequalities branch by branch. A site at a threshold has zero margin and cannot enjoy this guarantee. This turns simulation error into a rigorous label-stability certificate.

**Derivation, example, or research design.** For threshold θ, if |u−θ|>δ and |u−v|≤δ then u and v lie on the same side of θ. For u>θ, v≥u−δ>θ; for u<θ, v≤u+δ<θ. Apply this separately to low and high. Every mismatch is thus in the union of the two δ-neighborhoods around thresholds; finite cardinality gives the mismatch bound. The strict margin is important at threshold equality.

**Machine-check status:** Partial or conditional Lean result; remaining obligations open. 

The following excerpt is from the checked source (surrounding section variables/imports are in Appendix A).

```lean
theorem uac080 (lo hi u v delta : ℚ)
    (h : |u-v| ≤ delta) (hlo : delta < |u-lo|) (hhi : delta < |u-hi|) :
    fate lo hi u = fate lo hi v := by
  rw [abs_le] at h
  have same (t : ℚ) (ht : delta < |u-t|) : t ≤ u ↔ t ≤ v := by
    by_cases ht' : t ≤ u
    · rw [abs_of_nonneg (sub_nonneg.mpr ht')] at ht
      constructor
      · intro _
        linarith
      · intro _
        exact ht'
    · rw [abs_of_nonpos (by linarith)] at ht
      constructor
      · intro ha
        exact (ht' ha).elim
-- continued in Appendix A / UAC.lean
```


**Lean declarations and locations:** `UAC.uac080` (lines 600–620).


**Scope and remaining acceptance criteria.** The listed subresult(s) compiled, but the complete original target is not fully formalized. The prose derivation remains an independently reviewable mathematical argument, not a machine certificate for omitted obligations. scalar threshold robustness first; then finite cardinal subset proof. Acceptance: δ≥0, strict margin and tie conventions respected; test borderline counterexample.


### UAC-081 — Context-aware developmental prediction on measured tissue

**Classification:** Hypothesis. **Dependencies:** UAC-069, UAC-070, UAC-076, UAC-079, UAC-080. **Background:** [12–15].

**Formal target and assumptions.** Specify a dataset of spatial fate labels with genetic/regulatory measurements, signaling and environmental covariates. Hypothesize joint model J predicts held-out spatial patterns better than genome-only G and signal-only S under matched budgets and prespecified metrics.

**Theory.** Compare boundary errors, fate accuracy/calibration, perturbation response and context controls. Use independent subjects/experiments to prevent leakage; compare to strong baselines and quantify uncertainty. Toy threshold proof establishes mathematical possibility, not superiority on real data.

**Derivation, example, or research design.** Choose a measured tissue and pre-register held-out conditions, cell-type labels, signaling fields, gene expression and lineage information. Compare a combined model against same-budget genome-only and signal-only models with calibration and boundary error. The proposed margin must be positive and justified before looking at held-out data. Negative results must be kept; confounding by maternal state or stage can create apparent improvement without causal evidence.

**Machine-check status:** Open hypothesis; typed specification only. 

The following excerpt is from the checked source (surrounding section variables/imports are in Appendix A).

```lean
def UAC081 (joint genome signal : Benchmark) (margin : ℚ) : Prop :=
  improves joint margin ∧ joint.candidateLoss + margin ≤ genome.candidateLoss ∧
  joint.candidateLoss + margin ≤ signal.candidateLoss
```


**Lean declarations and locations:** `UAC.UAC081` (lines 889–892); `UAC.Benchmark` (lines 857–861).


**Scope and remaining acceptance criteria.** This is an open hypothesis. The compiled predicate specifies a possible obligation; no theorem establishes it, and empirical evaluation remains required if applicable. verify metrics, split disjointness, finite toy ground truth and error certificates. Empirical acceptance: preregister data cohort, effect criterion and falsification; if no reliable improvement, record failure. No Lean proof of real biological causality from toy assumptions.



## Part VIII — Symbolic dynamics, fractals and Collatz


### UAC-082 — Symbolic itineraries of deterministic systems

**Classification:** Definition. **Dependencies:** UAC-001, UAC-002. **Background:** [18].

**Formal target and assumptions.** Given F:X→X and label function a:X→Σ over a finite alphabet, define word w\_n(x)=(a(x),a(Fx),…,a(F^(n−1)x)). Define prefix, shift and concatenation with clear length semantics.

**Theory.** A symbolic string records an orbit's labels; it is distinct from physical vibrating strings and DNA sequences. Such words enable shared formal methods for finite automata and residue-pattern trees, but the semantics differ by application.

**Derivation, example, or research design.** Define w₀(x)=empty and w_{n+1}(x)=a(x)::w\_n(Fx). By induction length is n. The nth future label is a(F^n x); a symbolic word is not a string-theoretic object. Finite words are useful because many starting values share short itineraries even when their long-term orbits differ. Word equality at finite n does not imply exact residual equivalence.

**Machine-check status:** Lean definition or typed interface checked. 

The following excerpt is from the checked source (surrounding section variables/imports are in Appendix A).

```lean
def word {X S : Type*} (F : X → X) (a : X → S) (x : X) : Nat → List S
  | 0 => []
  | n+1 => a x :: word F a (F x) n
```


**Lean declarations and locations:** `UAC.word` (lines 646–649).


**Scope and remaining acceptance criteria.** The typed definitions/interface compiled. Theorems about actual representations or analytic structures must be supplied separately. define itinerary as Fin n→Σ or list generated by range; prove length n and zero/successor identities. Acceptance: explicit examples under a binary labeling; consistent time indexing.


### UAC-083 — Itinerary concatenation and prefix refinement

**Classification:** Proof. **Dependencies:** UAC-082. **Background:** [18].

**Formal target and assumptions.** Prove w_{m+n}(x)=w\_m(x) ++ w\_n(F^(m)x), and truncating w_{m+n} to length m gives w\_m. If two states share a length n word then they share every prefix.

**Theory.** Use iterate\_add: label at m+j equals label of F^[j](F^[m]x). Equality of lists follows matching length and indexed entries. Prefix equality defines nested equivalence relations as n grows.

**Derivation, example, or research design.** Induct on m in the recurrence: for m=0 the concatenation has empty prefix. For m+1, w_{m+1+n}(x)=a(x)::w_{m+n}(Fx)=a(x)::(w\_m(Fx)++w\_n(F^m(Fx)))=w_{m+1}(x)++w\_n(F^{m+1}x). Taking the first m elements gives w\_m; shorter-prefix equality follows by deterministic truncation. This is precise clock bookkeeping for residue words.

**Machine-check status:** Partial or conditional Lean result; remaining obligations open. 

The following excerpt is from the checked source (surrounding section variables/imports are in Appendix A).

```lean
theorem uac083 {X S : Type*} (F : X → X) (a : X → S) (x : X) (m n : Nat) :
    word F a x (m+n) = word F a x m ++ word F a (trajectory F x m) n := by
  induction m generalizing x with
  | zero => simp [word,trajectory]
  | succ m ih =>
    rw [Nat.succ_add,word,word,ih (F x),trajectory_shift]
    rfl
```


**Lean declarations and locations:** `UAC.uac083` (lines 656–663).


**Scope and remaining acceptance criteria.** The listed subresult(s) compiled, but the complete original target is not fully formalized. The prose derivation remains an independently reviewable mathematical argument, not a machine certificate for omitted obligations. prove indexed list lemma, concat and take-prefix identity. Acceptance: all m,n including zero; avoid mixing formal indexing with original paper's qualitative analogies.


### UAC-084 — Symbolic residual state and exact suffix equivalence

**Classification:** Reduction. **Dependencies:** UAC-007, UAC-082, UAC-083. **Background:** [18].

**Formal target and assumptions.** Define x≈z iff all future labels agree, ∀n, a(F^(n)x)=a(F^(n)z). Prove this is an equivalence relation preserved by F, and is the coarsest forward congruence that respects the present label a.

**Theory.** Present label equality follows n=0; preservation follows shifting n+1. Any forward congruence respecting a yields equal labels at every time by induction, hence refines ≈. For finite X this yields a minimal observable quotient, obtainable by refinement.

**Derivation, example, or research design.** Residual equivalence means ∀n≥0, a(F^n x)=a(F^n z). Reflexivity, symmetry and transitivity are pointwise equality. Shift n→n+1 proves forward preservation. If R respects current a and is preserved by F, induct to show F^n x R F^n z for every n, hence equality of all labels. Thus R⊆residual equivalence, which is the coarsest such relation. It identifies predictive behavior rather than internal states.

**Machine-check status:** Core mathematical theorem checked in Lean. 

The following excerpt is from the checked source (surrounding section variables/imports are in Appendix A).

```lean
theorem uac084_equiv {X S : Type*} (F : X → X) (a : X → S) :
    Equivalence (Residual F a) :=
  ⟨fun _ _ => rfl, fun h n => (h n).symm, fun h h' n => (h n).trans (h' n)⟩
```


**Lean declarations and locations:** `UAC.Residual` (lines 664–665); `UAC.uac084_equiv` (lines 666–668); `UAC.uac084` (lines 669–674); `UAC.uac084_coarsest` (lines 675–684).


**Scope and remaining acceptance criteria.** The core statement represented by the listed theorem(s) compiled. Any ancillary corollary, external model instantiation or implementation listed below is not automatically certified. define future equivalence and prove equivalence/congruence/coarseness; quotient relation or representative labels. Acceptance: infinite quantifier theorem plus finite checker via partition refinement as a separate task.


### UAC-085 — Finite symbolic partition stabilization

**Classification:** Proof. **Dependencies:** UAC-009, UAC-083, UAC-084. **Background:** [18].

**Formal target and assumptions.** For finite nonempty X with |X|=N, define Π\_n by equality of words w\_n. Show Π_{n+1} is the refinement separating present label and successor Π\_n. If Π_{n+1}=Π\_n then all future partitions equal, so Π\_n=≈.

**Theory.** Each strict refinement increases block count, at most N−1 strict refinements starting Π₀ with one block. A first equality occurs by n≤N−1; induction using recurrence proves stabilization. This finite result gives a bound for suffix-equivalence checking.

**Derivation, example, or research design.** Let R\_n mean equality of length-n words. The recurrence gives R_{n+1}(x,z) iff a(x)=a(z) and R\_n(Fx,Fz). Therefore refinements are nested. If R_{n+1}=R\_n, this recurrence makes R\_n forward-stable and label-preserving, so UAC-084 gives R\_n⊆residual; the reverse holds by equality at the first n labels. Finite partitions can strictly refine at most N−1 times; finite stabilization does not extend to infinite integer dynamics without further proof.

**Machine-check status:** Partial or conditional Lean result; remaining obligations open. 

The following excerpt is from the checked source (surrounding section variables/imports are in Appendix A).

```lean
theorem uac085_fixed {X S : Type*} (F : X → X) (a : X → S) (R : X → X → Prop)
    (h : ∀ x y, R x y ↔ a x = a y ∧ R (F x) (F y))
    (x y : X) (hxy : R x y) : Residual F a x y :=
  uac084_coarsest F a R (fun u v hu => ((h u v).mp hu).2)
    (fun u v hu => ((h u v).mp hu).1) x y hxy
```


**Lean declarations and locations:** `UAC.RefinementWord` (lines 1058–1059); `UAC.WordStableTarget` (lines 1060–1062); `UAC.uac085_fixed` (lines 1103–1108).


**Scope and remaining acceptance criteria.** The listed subresult(s) compiled, but the complete original target is not fully formalized. The prose derivation remains an independently reviewable mathematical argument, not a machine certificate for omitted obligations. characterize equality of words length n+1; prove refinement, fixed-point stability, pigeonhole/cardinality bound. Acceptance: explicit indexing around Π₀; no result for infinite Collatz states.


### UAC-086 — Collatz shortcut parity words depend on finite residue precision

**Classification:** Proof. **Dependencies:** UAC-082, UAC-083. **Background:** [18].

**Formal target and assumptions.** For shortcut C(n)=n/2 if n even, (3n+1)/2 if n odd, prove n≡m mod 2^k implies the first k shortcut parity labels coincide and C^(j)n≡C^(j)m mod 2^{k−j} for j≤k.

**Theory.** For k≥1, congruence modulo 2^k gives same parity. If even, difference after halving divisible by 2^{k−1}; if odd, difference is 3(n−m)/2 and also divisible. Formalize using modular natural arithmetic or integer differences. Induct on j. This is a finite-prefix statement, not an infinite proof.

**Derivation, example, or research design.** For shortcut Collatz, if m=n+2^k t with k≥1, n and m have the same parity. In the even case C(m)−C(n)=2^{k−1}t, in the odd case =3·2^{k−1}t because both odd numerators divide by two exactly. For arbitrary order swap n,m, using congruence to express the nonnegative difference as a multiple. By induction after j≤k steps, congruence holds modulo 2^{k−j}; for j<k parity still agrees. This finite precision property alone is not a descent proof for a fixed starting number.

**Machine-check status:** Partial or conditional Lean result; remaining obligations open. 

The following excerpt is from the checked source (surrounding section variables/imports are in Appendix A).

```lean
theorem uac086_step (n t : Nat) :
    shortcut (n+2*t) = shortcut n + (if n%2=0 then t else 3*t) := by
  have he : (n+2*t)%2=n%2 := by omega
  unfold shortcut
  rw [he]
  split <;> omega
```


**Lean declarations and locations:** `UAC.shortcut` (lines 685–686); `UAC.uac086_step` (lines 929–935); `UAC.ParityResidueTarget` (lines 1063–1065).


**Scope and remaining acceptance criteria.** The listed subresult(s) compiled, but the complete original target is not fully formalized. The prose derivation remains an independently reviewable mathematical argument, not a machine certificate for omitted obligations. parity congruence, branch-specific division congruence and iterated precision lemma; prefer ℤ bridge to avoid truncated subtraction. Acceptance: k=0 and parity count conventional first k labels; no cycle-entry assertion.


### UAC-087 — Fixed finite-modulus quotient obstruction for shortcut Collatz

**Classification:** Proof. **Dependencies:** UAC-003, UAC-086. **Background:** [18].

**Formal target and assumptions.** For k≥1, show q\_k(n)=n mod 2^k is generally not an exact deterministic factor of shortcut C. Choose n=2^k and m=2^{k+1}; same residue 0 and both even. C(n)=2^{k−1}, C(m)=2^k, producing different residues.

**Theory.** This explains why local finite parity information loses one bit per step and cannot naively be recycled indefinitely as an exact fixed-state quotient. It does not rule out other certified abstractions with varying precision or extra memory.

**Derivation, example, or research design.** For any k≥1 take t=2^{k−1}>0, n=2t, m=4t. They are congruent to zero modulo 2t and even. Their shortcuts are t and 2t, giving residues t and 0, distinct because 0<t<2t. Thus no single deterministic macro update on mod 2^k can commute with shortcut Collatz for all n. Enlarging residue precision can give finite-horizon information, not a fixed finite quotient of the entire system.

**Machine-check status:** Core mathematical theorem checked in Lean. 

The following excerpt is from the checked source (surrounding section variables/imports are in Appendix A).

```lean
theorem uac087 (t : Nat) (ht : 0 < t) :
    (2*t) % (2*t) = (4*t) % (2*t) ∧
    shortcut (2*t) % (2*t) ≠ shortcut (4*t) % (2*t) := by
  have hz : 2*t ≠ 0 := by omega
  have hmod : (4*t) % (2*t) = 0 := by
    apply Nat.mod_eq_zero_of_dvd
    exact ⟨2,by omega⟩
  have h1 : shortcut (2*t) = t := by
    unfold shortcut
    have he : 2*t % 2 = 0 := by omega
    rw [if_pos he]
    omega
  have h2 : shortcut (4*t) = 2*t := by
    unfold shortcut
    have he : 4*t % 2 = 0 := by omega
    rw [if_pos he]
-- continued in Appendix A / UAC.lean
```


**Lean declarations and locations:** `UAC.uac087` (lines 836–855).


**Scope and remaining acceptance criteria.** The core statement represented by the listed theorem(s) compiled. Any ancillary corollary, external model instantiation or implementation listed below is not automatically certified. construct witnesses for every k≥1, prove modular equalities and contradiction to congruence PR003. Acceptance: positive starts, k=1 included; no claim all finite quotients impossible.


### UAC-088 — Universal strict descent implies cycle entry by well-founded induction

**Classification:** Reduction. **Dependencies:** UAC-002, UAC-008. **Background:** [18].

**Formal target and assumptions.** For F:ℕ→ℕ preserving positive integers, let target A⊆ℕ. Assume every positive n∉A admits j>0 with F^[j](n)<n, and every such iterate remains positive. Prove every positive n reaches A.

**Theory.** Strong induction on n: if n∈A use j=0; otherwise choose a smaller positive iterate m, apply induction to m, then concatenate iterates. For Collatz target {1}, this is a conditional reduction. The strict-descent premise remains the open obstacle.

**Derivation, example, or research design.** Induct on positive starting n by well-founded order. If n∈A, entry time is zero. Otherwise use the assumed descent j>0 to get a positive m=F^j(n)<n. Induction supplies i with F^i(m)∈A; trajectory addition gives F^{j+i}(n)∈A. For Collatz the universal descent premise is the unsolved part, and positivity of the map is separate. The reduction verifies an implication, not Collatz.

**Machine-check status:** Core mathematical theorem checked in Lean. 

The following excerpt is from the checked source (surrounding section variables/imports are in Appendix A).

```lean
theorem uac088 (F : Nat → Nat) (A : Nat → Prop)
    (hp : ∀ n, 0 < n → 0 < F n)
    (desc : ∀ n, 0 < n → ¬ A n → ∃ j, 0 < j ∧ trajectory F n j < n) :
    ∀ n, 0 < n → ∃ i, A (trajectory F n i) := by
  have pos (n : Nat) (hn : 0 < n) (i : Nat) : 0 < trajectory F n i := by
    induction i with
    | zero => exact hn
    | succ i ih => exact hp _ ih
  have add_iter (x i j : Nat) : trajectory F x (i+j) = trajectory F (trajectory F x i) j := by
    induction j with
    | zero => rfl
    | succ j ih => exact congrArg F ih
  intro n
  induction n using Nat.strong_induction_on with
  | h n ih =>
    intro hn
-- continued in Appendix A / UAC.lean
```


**Lean declarations and locations:** `UAC.uac088` (lines 687–708).


**Scope and remaining acceptance criteria.** The core statement represented by the listed theorem(s) compiled. Any ancillary corollary, external model instantiation or implementation listed below is not automatically certified. use Nat.strong\_induction\_on or well-founded recursion, prove positivity through iteration, iterate-addition. Acceptance: target membership and positivity explicit; no claim universal Collatz descent was proved.


### UAC-089 — Finite recursive branching, scaling and idealized dimension

**Classification:** Definition. **Dependencies:** None (foundation). **Background:** [18].

**Formal target and assumptions.** Define a regular symbolic tree of b children per node, 0<r<1 length scale ratio, N\_n=b^n and diam\_n=r^n. Define formal similarity exponent d=log b/log(1/r) for b≥1.

**Theory.** This models exact recursive scale counts, not all vascular networks or natural forms. Under suitable non-overlap/open set conditions, classical similarity dimensions have a geometric interpretation; those conditions are separate. Avoid inferring exact fractality from observed branching.

**Derivation, example, or research design.** At depth n, b branches per node give b^n words by induction. The idealized geometric scale is r^n for 0<r<1. The similarity exponent solves b r^d=1, hence d=log b/log(1/r). To identify this with Hausdorff dimension of an actual fractal requires geometric hypotheses such as suitable separation; a combinatorial branching model is not automatically a geometric fractal.

**Machine-check status:** Lean definition or typed interface checked. 

The following excerpt is from the checked source (surrounding section variables/imports are in Appendix A).

```lean
def BranchCount (b n : Nat) := b^n
```


**Lean declarations and locations:** `UAC.BranchCount` (lines 1066–1066); `UAC.ScaleDiameter` (lines 1067–1067).


**Scope and remaining acceptance criteria.** The typed definitions/interface compiled. Theorems about actual representations or analytic structures must be supplied separately. recursive tree count by induction and real exponent/log expressions; prove N\_(n+1)=bN\_n. Acceptance: positive parameters, b=1 gives d=0, document formal vs Hausdorff dimension distinction.


### UAC-090 — Scaling exponent is invariant across idealized generation depths

**Classification:** Proof. **Dependencies:** UAC-089. **Background:** [18].

**Formal target and assumptions.** For n≥1, derive log N\_n / log(1/diam\_n)=log b/log(1/r). Prove log(1/r)>0 and denominator nonzero.

**Theory.** Use logarithm of positive powers and 1/r^n=(1/r)^n, then cancel n>0. This only verifies count-versus-scale relation for exact regular branching; overlaps and finite observations cannot prove Hausdorff dimension of real geometry.

**Derivation, example, or research design.** For n≥1, log(b^n)=n log b and log(1/r^n)=n log(1/r). Since r∈(0,1), 1/r>1 and the denominator is positive, so the ratio reduces to d. This proves invariance across idealized generation depth, not invariance for an arbitrary nonuniform fractal, empirical branching network or Collatz tree. Scalar log laws and positivity are distinct Lean obligations.

**Machine-check status:** Statement/interface checked; proof not checked in Lean. 

The following excerpt is from the checked source (surrounding section variables/imports are in Appendix A).

```lean
def ScalingTarget (log : ℚ → ℚ) (b : Nat) (r : ℚ) : Prop :=
  ∀ n : Nat, 0<n → log ((BranchCount b n : Nat):ℚ)/log (1/ScaleDiameter r n) =
    log (b:ℚ)/log (1/r)
```


**Lean declarations and locations:** `UAC.ScalingTarget` (lines 1068–1070).


**Scope and remaining acceptance criteria.** The statement or relevant abstract interface compiled. The full proof is not claimed to have passed Lean; a supplied operation must be instantiated and its required laws proved. positive-real power/log lemmas and field simplification; cast natural b,n into reals. Acceptance: numeric example b=2,r=1/3 with symbolic exponent, no unjustified geometry equivalence.


### UAC-091 — Persistence from invariance, Lyapunov descent and finite-time entry

**Classification:** Reduction. **Dependencies:** UAC-002, UAC-008, UAC-088. **Background:** [18].

**Formal target and assumptions.** Define invariant A by F(A)⊆A, entry-time τ\_A(x) (least n if one exists), and natural-valued rank V. If every x∉A has V(Fx)<V(x), prove entry within V(x)+1 steps; once entered, invariance gives persistence. A sharper bound V(x) follows when outside V>0 (which strict descent already implies).

**Theory.** Assume no entry over first V(x)+1 steps; each step decreases a natural by ≥1, impossible below zero. A reached attractor can allow nontrivial cycles; invariance is not a claim of dynamical asymptotic stability. Finite ranks capture discrete control certificates, not biological metabolism.

**Derivation, example, or research design.** For a rank V:X→N strictly decreasing outside A, prove by induction on V(x) that x reaches A within V(x) steps: if outside, V(Fx)<V(x), so apply induction at Fx and add one. A rank-zero point must already be in A since no negative natural rank exists. If A is forward invariant, induction on elapsed steps proves persistence after entry. The construction gives a terminating proof-search reduction only when rank strictness is established.

**Machine-check status:** Core mathematical theorem checked in Lean. 

The following excerpt is from the checked source (surrounding section variables/imports are in Appendix A).

```lean
theorem uac091 {X : Type*} (F : X → X) (A : X → Prop) (V : X → Nat)
    (h : ∀ x, ¬ A x → V (F x) < V x) (x : X) :
    ∃ n, n ≤ V x ∧ A (trajectory F x n) := by
  have aux : ∀ k (x : X), V x = k → ∃ n, n ≤ k ∧ A (trajectory F x n) := by
    intro k
    induction k using Nat.strong_induction_on with
    | h k ih =>
      intro x hx
      by_cases ha : A x
      · exact ⟨0,Nat.zero_le _,ha⟩
      · obtain ⟨n,hn,hA⟩ := ih (V (F x)) (by rw [← hx];exact h x ha) (F x) rfl
        exact ⟨n+1,by have hh := h x ha; omega, by rw [← trajectory_shift]; exact hA⟩
  exact aux (V x) x rfl
```


**Lean declarations and locations:** `UAC.uac091` (lines 709–722); `UAC.uac091_invariant` (lines 1096–1102).


**Scope and remaining acceptance criteria.** The core statement represented by the listed theorem(s) compiled. Any ancillary corollary, external model instantiation or implementation listed below is not automatically certified. iterate rank inequality under no-entry prefix, contradiction by natural arithmetic, then invariant iteration proof. Acceptance: explicit step bound and target case; optional minimal entry certificate.



## Part IX — Open unified research hypotheses


### UAC-092 — H1 benchmark: predictive compression beyond exact toy models

**Classification:** Hypothesis. **Dependencies:** UAC-019, UAC-024, UAC-025, UAC-034, UAC-037, UAC-046. **Background:** Version 1 and preceding modules.

**Formal target and assumptions.** Fix a supported fragment of finite cellular automata, stochastic networks and small circuits, a compression method, observable family, error threshold ε*, and compute budget. Hypothesize a reduced representation achieves prespecified savings in memory or compute without exceeding observable/predictive error on held-out cases.

**Theory.** Compare exact simulation and conventional partitioning/aggregation, distinguish total work and wall time; count proof-search cost and verification cost. Prefer certified row/commuting-square bounds where available; label sampled tests empirical. Failure occurs if accuracy/savings do not hold under fair matched conditions.

**Derivation, example, or research design.** Predeclare the exact supported fragments, evaluation initializations, observables, horizon, error budget and memory/time baseline. For deterministic exact compression use factor criteria; stochastic use UAC-019 or UAC-034; quantum require CPTP admissibility and a trace-distance guarantee. Measure actual compute and memory, including construction overhead. Reject claims of speedup if full-state simulation is needed to compute each coarse step or if accuracy fails on held-out cases.

**Machine-check status:** Open hypothesis; typed specification only. 

The following excerpt is from the checked source (surrounding section variables/imports are in Appendix A).

```lean
def UAC092 (b : Benchmark) (err maxErr memory originalMemory : ℚ) : Prop :=
  err ≤ maxErr ∧ memory < originalMemory ∧ b.candidateCost ≤ b.budget
```


**Lean declarations and locations:** `UAC.UAC092` (lines 893–895).


**Scope and remaining acceptance criteria.** This is an open hypothesis. The compiled predicate specifies a possible obligation; no theorem establishes it, and empirical evaluation remains required if applicable. verify checker soundness and certificate composition; prove metric computations for finite examples. Acceptance: benchmark manifest, splits, code, measured failures and resource metrics. No proof of generic efficient compression from existence of some exact quotient.


### UAC-093 — H2 benchmark: programmed form from inherited rules and context

**Classification:** Hypothesis. **Dependencies:** UAC-069, UAC-076, UAC-079, UAC-080, UAC-081. **Background:** Version 1 and preceding modules.

**Formal target and assumptions.** Operationalize H2 across a declared developmental domain: at least one reproducible perturbation experiment comparing a fixed genetic-response rule across altered signals or context, with a joint model outperforming prespecified baselines.

**Theory.** Use tissue shape or cell-type boundary as output and record environmental and genetic covariates. Separate intervention evidence from correlation; avoid claiming direct string-frequency control of DNA. Falsify if signal-aware improvements disappear on held-out perturbations or confounding explains them.

**Derivation, example, or research design.** A controlled perturbation must keep the declared response model fixed while altering a measured signal or context. Compare site-fate and boundary-position predictions to baselines, with held-out interventions rather than a single fitted curve. The 80-site recurrence is a proof of model behavior only; it is not evidence that DNA directly instructs atoms or fundamental strings. A successful empirical study would support the specified context-aware developmental model, not the universe ontology.

**Machine-check status:** Open hypothesis; typed specification only. 

The following excerpt is from the checked source (surrounding section variables/imports are in Appendix A).

```lean
def UAC093 (joint genome signal : Benchmark) (margin : ℚ) (perturbationReproduced : Prop) : Prop :=
  UAC081 joint genome signal margin ∧ perturbationReproduced
```


**Lean declarations and locations:** `UAC.UAC093` (lines 896–898).


**Scope and remaining acceptance criteria.** This is an open hypothesis. The compiled predicate specifies a possible obligation; no theorem establishes it, and empirical evaluation remains required if applicable. formalize label alignment, boundary metrics and robustness certificates; no inference of causality from logical proof. Acceptance: data provenance, held-out perturbations, code and uncertainty, and honest negative outcomes.


### UAC-094 — H3 benchmark: geometry emergence and recovery of known physics

**Classification:** Hypothesis. **Dependencies:** UAC-054, UAC-055, UAC-057, UAC-058, UAC-062, UAC-064, UAC-066, UAC-067, UAC-068. **Background:** Version 1 and preceding modules.

**Formal target and assumptions.** Choose a concrete candidate quantum/relational model, scale maps, and effective geometry. Hypothesize a reconstruction meets nondegeneracy, covariance, dynamical-limit and independent observable tests simultaneously in a stated regime.

**Theory.** Split into metric consistency, identifiability, causality, continuum convergence, field-equation approximation, conservation, weak-field and vacuum tests. Use known geometry generated independently as a benchmark; never define output simply as a target solution and count that as prediction.

**Derivation, example, or research design.** A valid benchmark must define reconstruction prior to fitting the effective dynamics, state convergence topology, conservation residual, causal signature and vacuum regime. Use independent observables to compare predictions, including weak-field and tidal behavior separately. A Euclidean graph metric alone cannot recover an indefinite Lorentzian spacetime. Reject if signature, units, covariance or vacuum degrees of freedom fail, regardless of visually plausible geometry.

**Machine-check status:** Open hypothesis; typed specification only. 

The following excerpt is from the checked source (surrounding section variables/imports are in Appendix A).

```lean
def GravityRecovery (b : GravityObligations) : Prop :=
  b.covariance ∧ b.lorentzSignature ∧ b.einsteinLimit ∧ b.vacuumDynamics ∧
  b.conservation ∧ b.independentObservableTest
```


**Lean declarations and locations:** `UAC.GravityRecovery` (lines 885–888); `UAC.GeometryIdentifiable` (lines 869–872); `UAC.LimitCompatible` (lines 873–877).


**Scope and remaining acceptance criteria.** This is an open hypothesis. The compiled predicate specifies a possible obligation; no theorem establishes it, and empirical evaluation remains required if applicable. verify finite reconstruction and algebraic obligations; later formalize differential-geometry/limit lemmas under stated assumptions. Acceptance: numerical error convergence and independent checks; mark physical model unvalidated until empirical evidence exists.


### UAC-095 — H4 benchmark: information, energy and geometry jointly predict persistence

**Classification:** Hypothesis. **Dependencies:** UAC-036, UAC-038, UAC-053, UAC-080, UAC-091. **Background:** Version 1 and preceding modules.

**Formal target and assumptions.** Define persistence per system (invariant-set entry, return rates, recovery after perturbation, or time-to-exit). Hypothesize a combined model using predictive information, energy flow and geometric features outperforms information-only, energy-only and geometry-only predictors on specified dynamical families.

**Theory.** First build discrete examples with exactly provable invariance or descent; then test reaction-diffusion and other open-system cases with explicit energy/resource balance. Normalize units and ensure readouts are not simply restatements of target persistence. No universal shared scalar is assumed.

**Derivation, example, or research design.** Define persistence appropriately per family: invariant-set occupancy for deterministic systems, survival probability for stochastic systems, recovery or steady-state error for dissipative systems. Record energy inputs and losses, predictive information and relational geometric summaries. Train or calibrate on declared systems and evaluate against energy-only, information-only and geometry-only baselines on withheld systems. Do not pool incomparable persistence measures without normalization and an explicit transfer hypothesis.

**Machine-check status:** Open hypothesis; typed specification only. 

The following excerpt is from the checked source (surrounding section variables/imports are in Appendix A).

```lean
def UAC095 (combined energy information geometry : Benchmark) (margin : ℚ) : Prop :=
  improves combined margin ∧ combined.candidateLoss+margin ≤ energy.candidateLoss ∧
  combined.candidateLoss+margin ≤ information.candidateLoss ∧
  combined.candidateLoss+margin ≤ geometry.candidateLoss
```


**Lean declarations and locations:** `UAC.UAC095` (lines 899–903).


**Scope and remaining acceptance criteria.** This is an open hypothesis. The compiled predicate specifies a possible obligation; no theorem establishes it, and empirical evaluation remains required if applicable. certify finite persistence labels and invariants; prove simple feature invariance under bijection where appropriate. Acceptance: preregister metric, comparison protocol and failure criteria across held-out systems; empirical generality remains open.


### UAC-096 — Top-level evidence and dependency gate for the universe-as-computation framework

**Classification:** Reduction. **Dependencies:** UAC-019, UAC-034, UAC-046, UAC-057, UAC-068, UAC-079, UAC-081, UAC-091, UAC-092, UAC-093, UAC-094, UAC-095. **Background:** Version 1 and preceding modules.

**Formal target and assumptions.** Define a conditional research-program theorem: for a specific model family satisfying certified state closure, valid relational reconstruction, physically correct limiting dynamics, and experimentally supported developmental/persistence models, the corresponding stated observables are predicted within explicitly derived tolerances.

**Theory.** Prove only the logical composition of separately specified obligations; use typed interfaces, triangle bounds for compatible metrics, and explicit scale assumptions. There is no single proof that established physics + toy biology imply an informational ontology. Treat “the universe is the computer” and first-prompt language as interpretive proposals unless independently operationalized.

**Derivation, example, or research design.** Declare individual certified errors e₁,e₂,e₃ for compatible observable targets. If a common metric permits intermediate comparison, repeated triangle inequality bounds final error by their sum. For incommensurable quantities retain a vector of bounds instead of adding units. The conditional result takes independently established premises as input, including empirical ones; it proves no such premises and cannot infer literal computation of the universe from compatible mathematics.

**Machine-check status:** Partial or conditional Lean result; remaining obligations open. 

The following excerpt is from the checked source (surrounding section variables/imports are in Appendix A).

```lean
theorem uac096 {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
    (d a b c e1 e2 e3 : K) (h : d ≤ a+b+c) (h1 : a≤e1) (h2 : b≤e2) (h3 : c≤e3) :
    d ≤ e1+e2+e3 := h.trans (add_le_add (add_le_add h1 h2) h3)
```


**Lean declarations and locations:** `UAC.uac096` (lines 910–914); `UAC.uac111_finite` (lines 396–409).


**Scope and remaining acceptance criteria.** The listed subresult(s) compiled, but the complete original target is not fully formalized. The prose derivation remains an independently reviewable mathematical argument, not a machine certificate for omitted obligations. build a record of evidence artifacts and assumptions, then construct the conditional composition with no new axioms hiding scientific claims. Acceptance: dependency graph resolves, proof artifacts compile, hypotheses marked unresolved if not established, and no theorem claims the universe is literally a computer.



## Part X — Further mathematical extensions


### UAC-097 — Finite Hamiltonian evolution from a supplied spectral decomposition

**Classification:** Proof. **Dependencies:** UAC-042, UAC-043. **Background:** [21–22].

**Formal target and assumptions.** Suppose finite Hermitian H=V diag(E\_j)V† with V unitary, E\_j real and ℏ>0. Define U(t)=V diag(exp(−iE\_j t/ℏ))V†. Prove U(t) unitary, U(0)=I and U(t+s)=U(t)U(s).

**Theory.** Each phase has modulus one, conjugate is inverse; the complex exponential law gives the group property entrywise. If derivatives are available, derive iℏ U'(t)=HU(t). This constructs closed evolution given the spectral decomposition, not full interacting QFT.

**Derivation, example, or research design.** Given H=V diag(E\_j)V† with real E\_j and unitary V, define phases z\_j(t)=exp(−iE\_jt/ℏ). Since |z\_j|=1, the diagonal D(t) satisfies D†D=I. Thus U†U=VD†V†VDV†=I. At t=0, D=I; phases multiply by exponential addition, so U(t+s)=U(t)U(s). The finite spectral decomposition is assumed, not derived for arbitrary unbounded Hamiltonians.

**Machine-check status:** Statement/interface checked; proof not checked in Lean. 

The following excerpt is from the checked source (surrounding section variables/imports are in Appendix A).

```lean
def PhaseGroupTarget {A : Type*} [Monoid A] (phase : ℚ → A) : Prop :=
  phase 0=1 ∧ ∀ t s,phase (t+s)=phase t*phase s
```


**Lean declarations and locations:** `UAC.PhaseGroupTarget` (lines 1140–1141).


**Scope and remaining acceptance criteria.** The statement or relevant abstract interface compiled. The full proof is not claimed to have passed Lean; a supplied operation must be instantiated and its required laws proved. prove diagonal phase identities and matrix cancellation first; add differentiation theorem conditional on entrywise differentiability. Acceptance: explicit real energies and nonzero ℏ, separation from a proof of spectral theorem.


### UAC-098 — Trace invariance of local quantum operations on an unobserved subsystem

**Classification:** Proof. **Dependencies:** UAC-042, UAC-044. **Background:** [21–22].

**Formal target and assumptions.** For a bipartite density ρ\_AB and trace-preserving channel E\_A acting locally, show Tr\_A((E\_A⊗id\_B)(ρ\_AB))=Tr\_A(ρ\_AB). Equivalently expectation of I\_A⊗O\_B is unchanged.

**Theory.** For Kraus K\_j⊗I\_B, cycle trace to obtain ∑(K\_j†K\_j)⊗O\_B=I\_A⊗O\_B. Output equality follows matrix-observable separation or entrywise partial-trace proof. Conditional postselected outcomes are not trace-preserving and do not satisfy this unconditional assertion in general.

**Derivation, example, or research design.** For a local Kraus family K\_j on A, compute the partial trace matrix element at B indices b,c: Σ_{a,j,a',a''} K\_j(a,a') ρ(a',b;a'',c) conjugate(K\_j(a,a'')). Summing over a,j yields δ_{a'a''} by completeness. The result becomes Σ_{a'}ρ(a',b;a',c), the original partial trace. Thus no local trace-preserving operation changes the unconditional reduced state at B. Postselection or communicated outcomes require different conditioning.

**Machine-check status:** Statement/interface checked; proof not checked in Lean. 

The following excerpt is from the checked source (surrounding section variables/imports are in Appendix A).

```lean
def PartialTrace (rho : (I × J) → (I × J) → S) (b c : J) : S := ∑ a,rho (a,b) (a,c)
```


**Lean declarations and locations:** `UAC.PartialTrace` (lines 1022–1022); `UAC.LocalTraceTarget` (lines 1023–1024).


**Scope and remaining acceptance criteria.** The statement or relevant abstract interface compiled. The full proof is not claimed to have passed Lean; a supplied operation must be instantiated and its required laws proved. define finite partial trace, Kronecker product and observable expectation; use finite trace calculation and completeness. Acceptance: arbitrary finite dimensions, preserve all B observables; no claim of controllable signaling by entanglement.


### UAC-099 — Discrete vibrating string: normal modes of a fixed-end chain

**Classification:** Proof. **Dependencies:** None (foundation). **Background:** Version 1 and preceding modules.

**Formal target and assumptions.** For N≥2 intervals, internal coordinates i=1,…,N−1 with fixed endpoints, define L v\_i=2v\_i−v_{i−1}−v_{i+1}. For m∈{1,…,N−1}, v\_i=sin(πmi/N) is eigenvector with λ\_m=2−2cos(πm/N)≥0.

**Theory.** Use sin(x+y)+sin(x−y)=2sin(x)cos(y); endpoints vanish since m integer. If u''=−ω₀²Lu, the separated mode u(t)=v cos(ω₀√λ\_m t) satisfies the equation given real amplitude. This is a classical discretized string illustration, not fundamental string theory.

**Derivation, example, or research design.** Put θ=πm/N. The sine addition identity gives sin((i−1)θ)+sin((i+1)θ)=2cosθ sin(iθ). Apply L to obtain (2−2cosθ)sin(iθ). The endpoints vanish because sin 0=sin(mπ)=0; the mode is nonzero for 1≤m≤N−1; eigenvalue ≥0 since cos≤1. For a mass-spring chain actual frequencies require spring/mass constants; these classical normal modes do not establish fundamental quantum strings.

**Machine-check status:** Statement/interface checked; proof not checked in Lean. 

The following excerpt is from the checked source (surrounding section variables/imports are in Appendix A).

```lean
def NormalModeTarget (N : Nat) (v : Nat → ℚ) (eig : ℚ) : Prop :=
  v 0=0 ∧ v N=0 ∧ ∀ i, 0<i → i<N → 2*v i-v (i-1)-v (i+1)=eig*v i
```


**Lean declarations and locations:** `UAC.NormalModeTarget` (lines 1073–1076).


**Scope and remaining acceptance criteria.** The statement or relevant abstract interface compiled. The full proof is not claimed to have passed Lean; a supplied operation must be instantiated and its required laws proved. define finite indexing with endpoints, prove trigonometric eigenidentity and boundary equations, then conditional ODE verification. Acceptance: nonzero eigenvector (sin(πm/N)>0), exact analytic relation, no particle interpretation.


### UAC-100 — String-like excitation as an alternative microscopic implementation

**Classification:** Hypothesis. **Dependencies:** UAC-097, UAC-099, UAC-068. **Background:** Version 1 and preceding modules.

**Formal target and assumptions.** For a precisely defined candidate string model, hypothesize its finite excitation sector supports consistent state transitions, symmetries and a geometric coarse map whose low-energy observables match a specified target theory. The requirement of a massless spin-two excitation is model-specific, not derived by PR099.

**Theory.** Begin with a mathematical oscillator/field toy model to validate representation and conservation. To address actual string theory, specify action, quantization, gauge constraints, physical state space and perturbative regime; use independent physical observables. A normal-mode spectrum does not establish that fundamental strings exist.

**Derivation, example, or research design.** Fix the candidate string-like state space, excitation spectrum, symmetry action, local interactions and low-energy target. Test invariance of the allowed sector and independently compare observables after a proposed coarse map; specify energy range and errors. A finite vibrating chain supplies a mathematical analogy but no proof of a graviton or fundamental string. Reject models that cannot reproduce the declared low-energy invariants or that assume the target equations by definition.

**Machine-check status:** Open hypothesis; typed specification only. 

The following excerpt is from the checked source (surrounding section variables/imports are in Appendix A).

```lean
def UAC100 {S G : Type*} (F : S → S) (C : S → G) (E : G → G)
    (allowed : S → Prop) (dist : G → G → ℚ) (eps : ℚ) : Prop :=
  (∀ s, allowed s → allowed (F s)) ∧
  (∀ s, allowed s → dist (C (F s)) (E (C s)) ≤ eps)
```


**Lean declarations and locations:** `UAC.UAC100` (lines 904–908).


**Scope and remaining acceptance criteria.** This is an open hypothesis. The compiled predicate specifies a possible obligation; no theorem establishes it, and empirical evaluation remains required if applicable. verify finite oscillator algebra or finite stated submodel; record remaining infinite-dimensional and field-theory prerequisites as hypotheses. Acceptance: no identification of classical sinusoidal modes with gravitons; failure if spectrum, symmetry or target dynamics disagree.


### UAC-101 — Geodesic-type equation under constant linear coordinate transformations

**Classification:** Proof. **Dependencies:** UAC-059, UAC-060. **Background:** Version 1 and preceding modules.

**Formal target and assumptions.** For differentiable coordinate trajectory x(t) satisfying x''^a+Γ^a\_bc x'^b x'^c=0, and constant invertible S with x=S y, define Γ' = S⁻¹ Γ(S·,S·), evaluated at Sy. Prove y satisfies transformed equation.

**Theory.** Since S constant, x'=S y', x''=S y''. Multiply equation by S⁻¹ and substitute definition. For nonlinear coordinate changes, extra second derivative terms occur; they are deliberately not modeled in this PR.

**Derivation, example, or research design.** Let x=Sy for constant invertible S, so x'=Sy' and x''=Sy''. Substituting in x''+Γ(x)(x',x')=0 and multiplying by S⁻¹ yields y''+S⁻¹Γ(Sy)(Sy',Sy')=0. This defines Γ' for a linear change. For nonlinear coordinate transformations, derivative terms of the coordinate map appear and Christoffel symbols are not tensors. The linear calculation does not certify the full differential-geometric geodesic transformation.

**Machine-check status:** Partial or conditional Lean result; remaining obligations open. 

The following excerpt is from the checked source (surrounding section variables/imports are in Appendix A).

```lean
theorem uac101_algebra {A : Type*} [AddCommGroup A] (S T : A → A)
    (hadd : ∀ a b,T (a+b)=T a+T b) (h0 : T 0=0) (hinv : ∀ a,T (S a)=a)
    (acc gamma : A) : GeodesicLinearTarget S T acc gamma := by
  intro h
  have hh := congrArg T h
  rw [hadd,hinv,h0] at hh
  exact hh
```


**Lean declarations and locations:** `UAC.GeodesicLinearTarget` (lines 1142–1144); `UAC.uac101_algebra` (lines 1145–1151).


**Scope and remaining acceptance criteria.** The listed subresult(s) compiled, but the complete original target is not fully formalized. The prose derivation remains an independently reviewable mathematical argument, not a machine certificate for omitted obligations. formalize vector/matrix algebra of acceleration and bilinear connection coefficients pointwise; add calculus lemma for linear time derivatives if needed. Acceptance: constant invertible changes only, no claim of full differential geometry formalization.


### UAC-102 — Stress-energy conservation from contracted Bianchi identity

**Classification:** Reduction. **Dependencies:** UAC-061, UAC-062. **Background:** Version 1 and preceding modules.

**Formal target and assumptions.** In a smooth Lorentzian geometry with metric-compatible connection, assume ∇^μG\_μν=0 (contracted Bianchi), ∇g=0, constant Λ and κ≠0, and G+Λg=κT. Prove ∇^μT\_μν=0.

**Theory.** Apply covariant divergence linearly to field equation; constant coefficients factor out, both left terms vanish, and divide by κ. Deriving the Bianchi identity from the Levi-Civita connection is a separate substantial differential-geometric task.

**Derivation, example, or research design.** Apply covariant divergence to G+Λg=κT. Linearity and constant Λ,κ give ∇·G+Λ∇·g=κ∇·T. Contracted Bianchi and metric compatibility make the left side zero, and κ≠0 allows cancellation to conclude ∇·T=0. The Bianchi identity and smooth differential geometry are assumptions at this reduction, not derived from finite array arithmetic. Local covariant conservation need not imply a global conserved gravitational energy.

**Machine-check status:** Core mathematical theorem checked in Lean. 

The following excerpt is from the checked source (surrounding section variables/imports are in Appendix A).

```lean
theorem uac102 (divG divg divT Lam k : K) (hk : k ≠ 0)
    (hG : divG = 0) (hg : divg = 0) (hEq : divG+Lam*divg=k*divT) :
    divT = 0 := by
  rw [hG,hg,mul_zero,zero_add] at hEq
  exact (mul_eq_zero.mp hEq.symm).resolve_left hk
```


**Lean declarations and locations:** `UAC.uac102` (lines 535–540).


**Scope and remaining acceptance criteria.** The core statement represented by the listed theorem(s) compiled. Any ancillary corollary, external model instantiation or implementation listed below is not automatically certified. first express an abstract linear divergence map with those two vanishing conditions and prove conservation. Later connect to smooth tensor divergence if supported. Acceptance: clearly labeled conditional reduction, never treating assumed Bianchi as formalized physical law.


### UAC-103 — Exact mesh reconstruction of line distances

**Classification:** Proof. **Dependencies:** UAC-053, UAC-054. **Background:** Version 1 and preceding modules.

**Formal target and assumptions.** For sites i∈{0,…,N}, N≥1, connect adjacent sites with length 1/N. Show d\_G(i,j)=|i−j|/N, equal to Euclidean distance between i/N and j/N. For each x∈[0,1], a nearest mesh vertex has distance ≤1/N.

**Theory.** Any path from i to j needs at least |i−j| steps; monotone path attains bound. For approximation, floor Nx or nearest integer yields the error. Thus a simple finite graph approximates one-dimensional metric geometry; no curved Lorentzian reconstruction inferred.

**Derivation, example, or research design.** A path along consecutive vertices from i to j uses |i−j| edges, giving length |i−j|/N. Every path changes index by ±1 per edge, hence needs at least |i−j| steps by the integer triangle inequality; the direct path minimizes. For x∈[0,1], floor(Nx) lies between 0 and N; its mesh point differs by less than 1/N except exact endpoint equality. This explicitly recovers ordinary line distance, not arbitrary spacetime geometry.

**Machine-check status:** Statement/interface checked; proof not checked in Lean. 

The following excerpt is from the checked source (surrounding section variables/imports are in Appendix A).

```lean
def MeshDistanceTarget (d : Nat → Nat → ℚ) (N : Nat) : Prop :=
  0<N ∧ ∀ i j, i≤N → j≤N → d i j = |(i:ℚ)-(j:ℚ)|/(N:ℚ)
```


**Lean declarations and locations:** `UAC.MeshDistanceTarget` (lines 1071–1072).


**Scope and remaining acceptance criteria.** The statement or relevant abstract interface compiled. The full proof is not claimed to have passed Lean; a supplied operation must be instantiated and its required laws proved. prove path step lower bound telescoping integer differences, construct monotone path, show mesh approximation with floor/ceiling. Acceptance: N≥1 and clear topology/error; independent toy benchmark for PR058.


### UAC-104 — Shortest-path sensitivity to edge-weight perturbation

**Classification:** Proof. **Dependencies:** UAC-054. **Background:** Version 1 and preceding modules.

**Formal target and assumptions.** For fixed finite connected graph on n vertices, positive symmetric weights w,w' with |w(e)−w'(e)|≤δ, prove |d\_w(v,z)−d\_w'(v,z)|≤(n−1)δ.

**Theory.** A simple shortest path has at most n−1 edges. Evaluate each minimizing path under the other weight set and use triangle inequality for its sum; one inequality per direction. This does not bound changes caused by deleting edges or arbitrary topology changes.

**Derivation, example, or research design.** Select a simple minimizing path p for w; positive weights imply cycles can be removed. It has at most n−1 edges, each with perturbation at most δ, so len_{w'}(p)≤len\_w(p)+(n−1)δ. Since d_{w'} is minimal, d_{w'}−d\_w≤(n−1)δ. Exchange w,w' for the reverse bound. Graph topology must be unchanged and both weight systems must stay positive; otherwise simple-path and connectivity arguments can fail.

**Machine-check status:** Statement/interface checked; proof not checked in Lean. 

The following excerpt is from the checked source (surrounding section variables/imports are in Appendix A).

```lean
def PerturbationBoundTarget (d d' : V → V → ℚ) (n : Nat) (delta : ℚ) : Prop :=
  ∀ x y, |d x y-d' x y| ≤ ((n-1:Nat):ℚ)*delta
```


**Lean declarations and locations:** `UAC.PerturbationBoundTarget` (lines 1043–1044).


**Scope and remaining acceptance criteria.** The statement or relevant abstract interface compiled. The full proof is not claimed to have passed Lean; a supplied operation must be instantiated and its required laws proved. path length perturbation by induction; simple path cardinal bound; use minimum witness PR054. Acceptance: same topology, positive weights, exact finite bound.


### UAC-105 — Open-system energy bookkeeping and cumulative budget

**Classification:** Proof. **Dependencies:** UAC-002. **Background:** Version 1 and preceding modules.

**Formal target and assumptions.** For discrete state evolution with stored energy E\_t≥0, supplied input I\_t≥0 and loss/output L\_t≥0 satisfying E\_(t+1)−E\_t=I\_t−L\_t, prove E\_T=E₀+∑_{t<T}I\_t−∑_{t<T}L\_t and ∑L\_t≤E₀+∑I\_t.

**Theory.** Telescoping establishes equality; nonnegative final energy gives inequality. If maintenance demands L\_t≥c>0 at every step without input, derive Tc≤E₀. This is conditional conservation bookkeeping, not a derivation of cellular metabolism or thermodynamics.

**Derivation, example, or research design.** Sum E_{t+1}−E\_t=I\_t−L\_t over t=0,…,T−1; the left telescopes to E\_T−E₀. Thus E\_T=E₀+ΣI−ΣL. Since E\_T≥0, ΣL≤E₀+ΣI. The model treats energy stored in a declared subsystem and counts boundary flows; this bookkeeping identity does not prove global energy conservation for arbitrary cosmology.

**Machine-check status:** Core mathematical theorem checked in Lean. 

The following excerpt is from the checked source (surrounding section variables/imports are in Appendix A).

```lean
theorem uac105 (E I L : Nat → ℚ) (h : ∀ t, E (t+1)-E t=I t-L t) (T : Nat) :
    E T = E 0 + (∑ t ∈ range T, I t) - ∑ t ∈ range T, L t := by
  induction T with
  | zero => simp
  | succ T ih =>
    rw [sum_range_succ,sum_range_succ]
    linarith only [h T,ih]
```


**Lean declarations and locations:** `UAC.uac105` (lines 723–730); `UAC.uac105_bound` (lines 937–940).


**Scope and remaining acceptance criteria.** The core statement represented by the listed theorem(s) compiled. Any ancillary corollary, external model instantiation or implementation listed below is not automatically certified. finite telescoping sums, positivity and lower bound on cumulative loss; explicit energy units. Acceptance: no assertion entropy decreases or information creates energy.


### UAC-106 — Positive time stepping for discrete diffusion-decay

**Classification:** Proof. **Dependencies:** UAC-071. **Background:** Version 1 and preceding modules.

**Formal target and assumptions.** Use explicit Euler with interior u\_i^+=hD\_m u_{i−1}+(1−h(2D\_m+k))u\_i+hD\_m u_{i+1}, fixed endpoints 1,0. If 0≤h≤1/(2D\_m+k) and all u\_i∈[0,1], prove all u\_i^+∈[0,1].

**Theory.** Coefficients nonnegative and sum to 1−hk≤1; the update is a subconvex combination, with missing weight assigned to zero. Endpoints remain prescribed. Thus positivity is guaranteed only under the specified timestep constraint.

**Derivation, example, or research design.** Let a=hD and b=1−h(2D+k). For h≥0, D>0,k≥0, and h≤1/(2D+k), a,b≥0. The total of weights is 2a+b=1−hk≤1. Multiplying old values in [0,1] by nonnegative weights gives new interior values ≥0 and ≤2a+b≤1. Prescribed boundary values remain in range. The proof supplies a sufficient explicit Euler positivity condition, not unconditional stability for arbitrary h.

**Machine-check status:** Core mathematical theorem checked in Lean. 

The following excerpt is from the checked source (surrounding section variables/imports are in Appendix A).

```lean
theorem uac106 (a b l u r : ℚ) (ha : 0 ≤ a) (hb : 0 ≤ b) (hc : 2*a+b ≤ 1)
    (hl : 0 ≤ l ∧ l ≤ 1) (hu : 0 ≤ u ∧ u ≤ 1) (hr : 0 ≤ r ∧ r ≤ 1) :
    0 ≤ a*l+b*u+a*r ∧ a*l+b*u+a*r ≤ 1 := by
  constructor
  · exact add_nonneg (add_nonneg (mul_nonneg ha hl.1) (mul_nonneg hb hu.1)) (mul_nonneg ha hr.1)
  · have h1 := mul_le_mul_of_nonneg_left hl.2 ha
    have h2 := mul_le_mul_of_nonneg_left hu.2 hb
    have h3 := mul_le_mul_of_nonneg_left hr.2 ha
    linarith
```


**Lean declarations and locations:** `UAC.uac106` (lines 731–740).


**Scope and remaining acceptance criteria.** The core statement represented by the listed theorem(s) compiled. Any ancillary corollary, external model instantiation or implementation listed below is not automatically certified. prove coefficient nonnegativity and weighted interval bound; verify all sites and induction over time. Acceptance: h=0 allowed, D\_m>0,k≥0, no unconditional stability at arbitrary step.


### UAC-107 — Convergence of positive diffusion-decay time stepping to steady state

**Classification:** Proof. **Dependencies:** UAC-072, UAC-106. **Background:** Version 1 and preceding modules.

**Formal target and assumptions.** For k>0 and 0<h≤1/(2D\_m+k), prove sup-norm distance to the unique steady state contracts each Euler step by at most α=1−hk<1. Consequently e\_t≤α^t e₀→0.

**Theory.** The difference of two profiles with identical fixed endpoints obeys the same linear weighted interior recurrence, homogeneous at boundaries. Nonnegative coefficients sum to α and each difference is ≤e\_t in absolute value. Combined with steady-state fixed-point identity, get geometric decay. k=0 needs a separate spectral or multistep argument.

**Derivation, example, or research design.** Subtract the steady solution from the Euler update and let e=max\_i|u\_i−u\_i*|. Each interior difference is bounded by a e+b e+a e=(1−hk)e while boundary differences are zero. Hence e\_t≤α^t e₀ for α=1−hk∈[0,1). Geometric convergence follows since α<1. Existence/uniqueness of the steady state comes from UAC-072. Lean certifies the local bound and geometric iteration; analytic convergence and global sup-norm integration remain separately stated.

**Machine-check status:** Partial or conditional Lean result; remaining obligations open. 

The following excerpt is from the checked source (surrounding section variables/imports are in Appendix A).

```lean
theorem uac107_step (a b l u r e : ℚ) (ha : 0 ≤ a) (hb : 0 ≤ b)
    (hl : |l| ≤ e) (hu : |u| ≤ e) (hr : |r| ≤ e) :
    |a*l+b*u+a*r| ≤ (2*a+b)*e := by
  rw [abs_le] at hl hu hr ⊢
  constructor
  · have h1 := mul_le_mul_of_nonneg_left hl.1 ha
    have h2 := mul_le_mul_of_nonneg_left hu.1 hb
    have h3 := mul_le_mul_of_nonneg_left hr.1 ha
    linarith only [h1,h2,h3,show (2*a+b)*e=2*(a*e)+b*e by ring]
  · have h1 := mul_le_mul_of_nonneg_left hl.2 ha
    have h2 := mul_le_mul_of_nonneg_left hu.2 hb
    have h3 := mul_le_mul_of_nonneg_left hr.2 ha
    linarith only [h1,h2,h3,show (2*a+b)*e=2*(a*e)+b*e by ring]
```


**Lean declarations and locations:** `UAC.uac107_step` (lines 741–754); `UAC.uac107_iter` (lines 942–952).


**Scope and remaining acceptance criteria.** The listed subresult(s) compiled, but the complete original target is not fully formalized. The prose derivation remains an independently reviewable mathematical argument, not a machine certificate for omitted obligations. finite maximum absolute difference, step inequality, induction and real geometric convergence. Acceptance: strict k,h positivity, boundary equality and fixed point; no claim for nonlinear developmental dynamics.


### UAC-108 — Quadratic diffusion energy as Lyapunov function

**Classification:** Proof. **Dependencies:** UAC-071, UAC-072. **Background:** Version 1 and preceding modules.

**Formal target and assumptions.** For interior vector u and symmetric positive-definite A from PR072, define J(u)=½uᵀAu−bᵀu. For differentiable gradient flow u' = b−Au, prove dJ/dt=−∥Au−b∥²≤0 and derivative zero iff Au=b.

**Theory.** Differentiate the quadratic, use symmetry to combine cross terms, then substitute flow. Complete the square around steady u* with Au*=b to show J(u)−J(u*)=½(u−u*)ᵀA(u−u*)≥0 with equality only there. This gives stability structure for the toy flow.

**Derivation, example, or research design.** For J(u)=uᵀAu/2−bᵀu and symmetric A, differentiate: ∇J=Au−b. Along u'=b−Au, chain rule gives J'=⟨Au−b,b−Au⟩=−||Au−b||²≤0. Equality iff Au=b. Positive definiteness supplies unique equilibrium and a lower bound for J. The Lean scalar nonpositivity check alone is not a formal proof of the chain rule for matrix gradient flow.

**Machine-check status:** Partial or conditional Lean result; remaining obligations open. 

The following excerpt is from the checked source (surrounding section variables/imports are in Appendix A).

```lean
theorem uac108 (a : ℚ) : -(a*a) ≤ 0 := by nlinarith
```


**Lean declarations and locations:** `UAC.uac108` (lines 755–756); `UAC.GradientFlowTarget` (lines 1152–1152).


**Scope and remaining acceptance criteria.** The listed subresult(s) compiled, but the complete original target is not fully formalized. The prose derivation remains an independently reviewable mathematical argument, not a machine certificate for omitted obligations. prove algebraic square identity, then conditional coordinate derivative identity and norm-square positivity. Acceptance: differentiability and symmetry explicitly, do not equate this mathematical energy with biological thermodynamic energy.


### UAC-109 — Quantum distinguishability via the trace-distance metric

**Classification:** Reduction. **Dependencies:** UAC-042, UAC-044. **Background:** [21–22].

**Formal target and assumptions.** For finite density states define trace distance D(ρ,σ)=½∥ρ−σ∥₁, with trace norm from singular values. Using the finite Hermitian spectral decomposition, show D(ρ,σ)=max_{0≤M≤I}Tr(M(ρ−σ)). Prove a CPTP map contracts D using its unital positive adjoint.

**Theory.** For Hermitian traceless Δ, decompose positive and negative eigenparts of equal trace. Any effect M yields value ≤Tr Δ_+, achieved by projection onto positive eigenspace. For channel E, E*(M)=∑K†MK remains between 0 and I by completeness; hence each output test is an input effect. This is the quantum analogue of PR030, not classical TV for arbitrary matrices.

**Derivation, example, or research design.** Let Δ=ρ−σ be Hermitian with trace zero. Spectrally split Δ=Δ₊−Δ₋ with positive parts on orthogonal subspaces and equal trace. For 0≤M≤I, Tr(MΔ)≤TrΔ₊, attained at the projector onto the positive eigenspace. Since ||Δ||₁=TrΔ₊+TrΔ₋, the supremum equals trace distance. For CPTP E, its adjoint is unital and positive, so 0≤E†(M)≤I and Tr(MEΔ)=Tr(E†(M)Δ)≤D(ρ,σ). Maximize over M to prove contraction. The Lean reduction certifies the last variational implication under supplied hypotheses, not the full spectral theorem.

**Machine-check status:** Partial or conditional Lean result; remaining obligations open. 

The following excerpt is from the checked source (surrounding section variables/imports are in Appendix A).

```lean
theorem uac109_conditional {X Y M N : Type*} (E : X → Y)
    (evalX : M → X → X → ℚ) (evalY : N → Y → Y → ℚ)
    (adj : N → M) (DX : X → X → ℚ) (DY : Y → Y → ℚ)
    (heval : ∀ m x z, evalY m (E x) (E z) = evalX (adj m) x z)
    (upper : ∀ m x z, evalX m x z ≤ DX x z)
    (attain : ∀ y z, ∃ m, DY y z = evalY m y z) (x z : X) :
    DY (E x) (E z) ≤ DX x z := by
  obtain ⟨m,hm⟩ := attain (E x) (E z)
  rw [hm,heval]
  exact upper _ _ _
```


**Lean declarations and locations:** `UAC.uac109_conditional` (lines 818–828).


**Scope and remaining acceptance criteria.** The listed subresult(s) compiled, but the complete original target is not fully formalized. The prose derivation remains an independently reviewable mathematical argument, not a machine certificate for omitted obligations. stage spectral decomposition and PSD order, prove variational formula conditional on positive/negative decomposition first; prove channel adjoint effect preservation. Acceptance: no unproved norm/duality step hidden; finite-dimensional assumptions and real-valued trace inequality.


### UAC-110 — Approximate quantum channel closure under trace distance

**Classification:** Proof. **Dependencies:** UAC-046, UAC-109. **Background:** [21–22].

**Formal target and assumptions.** Suppose all allowed microscopic states ρ satisfy D(C E\_Xρ,E\_Y Cρ)≤ε, and E\_X preserves that allowed fragment. With initially correct macro state Cρ₀, show D(C E\_X^tρ₀,E\_Y^t Cρ₀)≤min(1,tε), using trace-distance contraction of E\_Y.

**Theory.** Insert E\_Y C E\_X^tρ₀, apply triangle, use uniform defect and contraction, induct. Trace distance bounded by one for density operators; establish this from trace norm or variational formula. With an initial macro mismatch add e₀.

**Derivation, example, or research design.** Put e\_t=D(C E\_X^tρ₀,E\_Y^tν₀). Insert E\_Y C E\_X^tρ₀ and apply triangle, uniform defect ≤eps and CPTP trace-distance contraction to obtain e_{t+1}≤eps+e\_t. Thus e\_t≤e₀+t eps, bounded by 1 on density operators. With ν₀=Cρ₀, e₀=0. The generic Lean metric perturbation theorem implements this recursion; to instantiate it in quantum mechanics, prove admissibility, trace-distance axioms and closure of the allowed fragment.

**Machine-check status:** Partial or conditional Lean result; remaining obligations open. 

The following excerpt is from the checked source (surrounding section variables/imports are in Appendix A).

```lean
theorem uac110 {X Y : Type*} (F : X → X) (G : Y → Y) (q : X → Y)
    (d : Y → Y → K) (eps : K) (tri : ∀ x y z, d x z ≤ d x y + d y z)
    (nonexp : ∀ x y, d (G x) (G y) ≤ d x y)
    (defect : ∀ x, d (q (F x)) (G (q x)) ≤ eps)
    (x : X) (y : Y) (n : Nat) :
    d (q (trajectory F x n)) (trajectory G y n) ≤ d (q x) y + (n : K)*eps := by
  let e := fun n => d (q (trajectory F x n)) (trajectory G y n)
  apply uac034 (e:=e) (eps:=eps) _ n
  intro i
  change d (q (F (trajectory F x i))) (G (trajectory G y i)) ≤ e i + eps
  calc
    _ ≤ d (q (F (trajectory F x i))) (G (q (trajectory F x i))) +
        d (G (q (trajectory F x i))) (G (trajectory G y i)) := tri _ _ _
    _ ≤ eps + e i := add_le_add (defect _) (nonexp _ _)
    _ = _ := add_comm _ _
```


**Lean declarations and locations:** `UAC.uac110` (lines 444–459).


**Scope and remaining acceptance criteria.** The listed subresult(s) compiled, but the complete original target is not fully formalized. The prose derivation remains an independently reviewable mathematical argument, not a machine certificate for omitted obligations. express generic metric perturbation theorem and specialize once trace metric properties proved. Acceptance: quantified allowed-state uniformity, invariance and CPTP assumptions; trajectory samples not enough.


### UAC-111 — Composition of approximate coarse maps with error budgets

**Classification:** Proof. **Dependencies:** UAC-013, UAC-029, UAC-033. **Background:** Version 1 and preceding modules.

**Formal target and assumptions.** For q:X→Y and r:Y→Z with one-step uniform defects ε₁ and ε₂ for (P,Q) and (Q,J), show TV((r∘q)\_\*(μP),((r∘q)\_\*μ)J)≤ε₁+ε₂ for every μ.

**Theory.** Insert r\_\*((q\_\*μ)Q); the first discrepancy is ≤ε₁ by pushforward contraction and the second ≤ε₂ by the next-scale approximation. The bound can be capped at one. Combine PR034 to obtain all-time accumulation for composite closure.

**Derivation, example, or research design.** Insert r\_\*((q\_\*μ)Q) between (r∘q)\_\*(μP) and ((r∘q)\_\*μ)J. By pushforward composition and contraction, first distance ≤TV(q\_\*(μP),(q\_\*μ)Q)≤eps₁. The second is ≤eps₂ by approximate closure at r. Triangle gives the sum; if both quantities are distributions also cap by 1. No independence of errors is assumed. This is the multiscale error-composition theorem needed for a tower of reductions.

**Machine-check status:** Core mathematical theorem checked in Lean. 

The following excerpt is from the checked source (surrounding section variables/imports are in Appendix A).

```lean
theorem uac111_finite [DecidableEq Y] [DecidableEq Z]
    (p : X → K) (P : X → X → K) (Q : Y → Y → K) (J : Z → Z → K)
    (q : X → Y) (r : Y → Z) (hp : Prob p) (eps1 eps2 : K)
    (h1 : ∀ x, TV (Row P q x) (Q (q x)) ≤ eps1)
    (h2 : ∀ y, TV (Row Q r y) (J (r y)) ≤ eps2) :
    TV (push (r ∘ q) (evolve p P)) (evolve (push (r ∘ q) p) J) ≤ eps1+eps2 := by
  rw [uac013_comp,uac013_comp]
  calc
    _ ≤ TV (push r (push q (evolve p P))) (push r (evolve (push q p) Q)) +
        TV (push r (evolve (push q p) Q)) (evolve (push r (push q p)) J) := tv_triangle _ _ _
    _ ≤ eps1+eps2 := add_le_add
      ((uac029 r _ _).trans (uac033 p P Q q hp h1))
      (uac033 (push q p) Q J r (uac013 q hp) h2)
```


**Lean declarations and locations:** `UAC.uac111_finite` (lines 396–409).


**Scope and remaining acceptance criteria.** The core statement represented by the listed theorem(s) compiled. Any ancillary corollary, external model instantiation or implementation listed below is not automatically certified. push\_comp plus triangle inequality and PR029, then t-horizon corollary. Acceptance: domains match, explicit bound and no independence assumption across scale errors.


### UAC-112 — Finite observations cannot uniquely determine a universal update law

**Classification:** Proof. **Dependencies:** UAC-001, UAC-002. **Background:** Version 1 and preceding modules.

**Formal target and assumptions.** Let a finite deterministic trajectory prefix x₀,…,x\_T be consistent with some F, and suppose an unvisited input z∈X lies outside {x₀,…,x\_(T−1)} with at least two possible next states. Construct G differing from F at z but agreeing on all visited transition inputs; then G yields the same observed prefix.

**Theory.** Define G(x)=new value if x=z, else F(x), choosing new value unequal to F(z). Induct over T transitions. Thus an initial observation or “first prompt” analogy does not identify the entire dynamical law, let alone its cause, without additional assumptions or predictions.

**Derivation, example, or research design.** Let G(x)=y if x=z, else F(x), with y≠F(z). By assumption every input x\_i for i<T differs from z. Induct from x₀ to show G^i(x₀)=F^i(x₀) for i≤T: the induction step evaluates G at the same visited input and hence equals F there. But G(z)≠F(z), so a finite observed prefix cannot identify the universal update without additional model constraints. This is an identifiability obstruction, not evidence for or against a particular ontology.

**Machine-check status:** Core mathematical theorem checked in Lean. 

The following excerpt is from the checked source (surrounding section variables/imports are in Appendix A).

```lean
theorem uac112 {X : Type*} [DecidableEq X] (F : X → X) (x z y : X)
    (T : Nat) (hne : y ≠ F z) (h : ∀ n, n < T → trajectory F x n ≠ z) :
    ∃ G : X → X, G z ≠ F z ∧ ∀ n, n ≤ T → trajectory G x n = trajectory F x n := by
  let G : X → X := fun a => if a=z then y else F a
  refine ⟨G,by simpa [G] using hne,?_⟩
  intro n
  induction n with
  | zero => intro _; rfl
  | succ n ih =>
    intro hn
    rw [trajectory,trajectory,ih (by omega)]
    simp [G,h n (by omega)]
```


**Lean declarations and locations:** `UAC.uac112` (lines 757–770).


**Scope and remaining acceptance criteria.** The core statement represented by the listed theorem(s) compiled. Any ancillary corollary, external model instantiation or implementation listed below is not automatically certified. use decidable equality and explicit witness z, value; prove G≠F and equality of F/G iterates through T. Acceptance: no claim laws are never identifiable under richer observations or restricted model classes.


## Synthesis and conclusion

The rigorous core of this program is a family of exact and approximate predictive relations: one-step commutation implies all-time commutation, a finite stochastic lumpability condition ensures predictable projection, and nonexpansive evolution permits an explicit error budget. These proofs concern defined mathematical dynamics. They are reusable across appropriately typed models, including a quantum subsystem only after its mathematical properties are independently supplied.

Geometry and gravity require additional information not contained in the local scalar stress-energy density. The finite curvature counterexample demonstrates the necessity of distinguishing Ricci contraction from full curvature. The Earth–Mars comparison is a numerical weak-field check, not evidence for heavy tensors as physical entities. Biological structure depends on inherited information enacted through cellular machinery, context and resource flows. The 80-site example illustrates model dependence and does not establish direct quantum-string control by DNA. Collatz-related statements give formal conditional tools, not a universal descent proof. The ten hypotheses remain unresolved.

The next milestones are full finite partition-refinement and certificate proofs; real logarithmic information theory; concrete complex Kraus/spectral theory; global discrete maximum principle and gradient flow proofs; complete weighted graph and continuum geometry modeling; and carefully controlled empirical tests. The modular structure supports independent review, correction and contribution without treating all scientific claims as corollaries of one abstract theorem.

## Appendix A — Formal verification and reproducibility

Lean toolchain: `leanprover/lean4:v4.33.1`. Mathlib commit: `0df444a360eaa60ab8c11dca51a86af692955474`. The source has 97 named theorem declarations, including auxiliary results. The audit applies `#print axioms` to every named theorem; the final command returned exit code 0. No manually declared axioms, `sorry` or `admit` are in the source.

The 6 native decision theorems are `UAC.uac079_a`, `UAC.uac079_b`, `UAC.uac079_c`, `UAC.uac063`, `UAC.uac025_good`, `UAC.uac025_bad`. Their audit includes compiler-generated `native_decide` axioms; they are separately classified from ordinary kernel proofs. The remaining 91 declarations have only the ordinary Lean foundations (where used: propositional extensionality, classical choice and quotient soundness) or no axioms. The verified core does not rely on the truth of the open hypothesis predicates.

Reproduce using a checked-out Mathlib at the pinned commit with a matching built cache. Activate Lean 4.33.1, set MATHLIB\_ROOT and execute:

```bash
MATHLIB_ROOT=/path/to/mathlib4 ./check.sh
python3 check_rational_examples.py
python3 check_partitions.py
```

The audit is reproduced by compiling Audit.lean with the same LEAN\_PATH as check.sh; this file contains UAC.lean followed by all axiom print commands. The witness scripts use Python standard-library Fraction arithmetic. The full artifact package contains source, both exact-arithmetic scripts, verification.log, numerical.log, status index, and the source manuscript. `UAC.lean` is the canonical code; snippets in the body are excerpts and may depend on earlier definitions and section variables.

## Appendix B — Exact numerical results

The following output is generated by the independent rational tests, not hand-entered measurements:

```text
UAC-066/067: exact rational interval checks passed
surface gravity ratio (decimal display): 2.634299431372389
radial tidal magnitude ratio (decimal display): 1.401500223298809
UAC-079: k = 1/1000 counts = [14, 28, 38] u[39] (decimal display) = 0.2699588242438836
UAC-079: k = 1/250 counts = [7, 15, 58] u[39] (decimal display) = 0.08437422662549969
UAC-079: k = 2/125 counts = [4, 7, 69] u[39] (decimal display) = 0.007227147534246967
All 240 fate classifications, 234 interior equations, two boundary values per model, and midpoint intervals certified by exact rational arithmetic.
UAC-025/037 defect: 0 witness: None representative Q: ((Fraction(1, 2), Fraction(1, 2)), (Fraction(1, 2), Fraction(1, 2)))
UAC-024 stable refinement: (0, 0, 1)
UAC-025/037 defect: 1/2 witness: (1, 0, 0) representative Q: ((Fraction(1, 2), Fraction(1, 2)), (Fraction(1, 2), Fraction(1, 2)))
UAC-024 stable refinement: (0, 1, 2)
54 exact finite-time initial-state comparisons passed; generic guarantees are separate Lean theorems.
```

## Appendix C — Index and scope

```text
001  D  Typed multiscale state spaces
002  K  Initial state and deterministic trajectory
003  D  Exact deterministic factor maps (commuting square)
004  K  Congruence iff quotient update exists
005  K  One-step factorization implies all finite-time projection identities
006  K  Composition of exact scale transitions
007  K  Observable factorization and predictive equivalence
008  P  Reachability and cycle images under factor maps
009  K  Finite deterministic recurrence and eventual periodicity
010  P  Finite quotient with exact reachability certificate
011  D  Finite probability vector and row-stochastic transition kernel
012  K  Stochastic evolution preserves normalization and positivity
013  K  Pushforward distribution along a finite coarse map
014  D  Projected microscopic transition rows and lumpability predicate
015  K  Representative-independent macro kernel
016  K  One-step intertwining of microscopic and macroscopic distributions
017  K  All-time projection theorem
018  K  One-step closure necessity using point masses
019  K  Strong lumpability iff exact predictive closure
020  P  Path probability and the macro Markov property
021  P  Composition of stochastic kernels and matrix powers
022  K  Composition of strongly lumpable scales
023  K  Stationary distribution projection
024  S  Partition refinement algorithm for coarsest compatible refinement
025  P  Executable rational lumpability checker and failure witness
026  D  Total variation distance for finite distributions
027  K  Total variation is a bounded metric
028  K  Mixture convexity inequality
029  P  Data processing by finite pushforward
030  K  Markov kernel contraction in total variation
031  D  Fiber diameter as certified closure defect
032  P  Approximate macro kernel by representative or mixture
033  K  One-step approximate projection identity
034  K  Accumulated finite-time prediction error
035  P  Refined error bound under a contractive macro kernel
036  K  Bounded-observable prediction error from TV
037  S  Exact rational approximation certificate and witness
038  D  Finite information measures and support conventions
039  S  Finite entropy under deterministic relabeling
040  S  Data processing for deterministic statistics
041  S  Predictive sufficiency via conditional independence
042  D  Finite quantum state and density matrix
043  S  Unitary evolution preserves quantum state invariants
044  S  Kraus channel preserves density operators
045  S  Composition of finite quantum channels
046  K  Quantum exact coarse-graining through commuting channels
047  H  Finite relational quantum coarse-graining with guarantees
048  D  Finite tensor networks as contracted arrays
049  K  Contraction order invariance for finite networks
050  S  Matrix product representation and cut-rank bound
051  P  Tensor-network gauge invariance on an internal bond
052  S  Low-rank approximation with certified observable error
053  D  Relational graph and distance reconstruction candidates
054  S  Shortest-path metric from positive weighted graph
055  P  Euclidean distance from a Gram matrix
056  K  Correlation alone cannot guarantee metric reconstruction
057  H  Identifiability of effective geometry from relational observables
058  H  Metric dynamics and continuum-limit reconstruction
059  D  Coordinate tensor transformations and metric data
060  P  Scalar invariance of contraction under basis changes
061  D  Stress-energy, metric, Ricci and Einstein tensor interface
062  K  Trace reversal of the four-dimensional Einstein equation
063  N  Vacuum Ricci does not imply zero full curvature (algebraic model)
064  P  Vacuum gravity compatibility obligations for emergent models
065  K  Spherical Newtonian surface-gravity identity
066  K  Earth–Mars gravity ratio from paper data
067  P  Distinguish gravitational acceleration and tidal gradient
068  H  Information-geometric gravity recovery with independent predictions
069  D  Genetic sequence and parameterized developmental rule
070  K  Context dependence despite identical genetic instruction
071  D  Discrete diffusion-decay boundary value problem
072  P  Energy identity and uniqueness of diffusion-decay solution
073  P  Discrete maximum principle and bounds 0≤u≤1
074  P  Monotone spatial concentration and exact linear limiting case
075  P  Increasing decay decreases interior signal
076  D  Threshold-based cell-fate map and spatial boundaries
077  P  Contiguous fate regions under monotone gradient
078  P  Fate count changes under increased decay
079  N  Exact rational reproduction of 80-site signaling experiment
080  P  Classification robustness under bounded perturbation
081  H  Context-aware developmental prediction on measured tissue
082  D  Symbolic itineraries of deterministic systems
083  P  Itinerary concatenation and prefix refinement
084  K  Symbolic residual state and exact suffix equivalence
085  P  Finite symbolic partition stabilization
086  P  Collatz shortcut parity words depend on finite residue precision
087  K  Fixed finite-modulus quotient obstruction for shortcut Collatz
088  K  Universal strict descent implies cycle entry by well-founded induction
089  D  Finite recursive branching, scaling and idealized dimension
090  S  Scaling exponent is invariant across idealized generation depths
091  K  Persistence from invariance, Lyapunov descent and finite-time entry
092  H  H1 benchmark: predictive compression beyond exact toy models
093  H  H2 benchmark: programmed form from inherited rules and context
094  H  H3 benchmark: geometry emergence and recovery of known physics
095  H  H4 benchmark: information, energy and geometry jointly predict persistence
096  P  Top-level evidence and dependency gate for the universe-as-computation framework
097  S  Finite Hamiltonian evolution from a supplied spectral decomposition
098  S  Trace invariance of local quantum operations on an unobserved subsystem
099  S  Discrete vibrating string: normal modes of a fixed-end chain
100  H  String-like excitation as an alternative microscopic implementation
101  P  Geodesic-type equation under constant linear coordinate transformations
102  K  Stress-energy conservation from contracted Bianchi identity
103  S  Exact mesh reconstruction of line distances
104  S  Shortest-path sensitivity to edge-weight perturbation
105  K  Open-system energy bookkeeping and cumulative budget
106  K  Positive time stepping for discrete diffusion-decay
107  P  Convergence of positive diffusion-decay time stepping to steady state
108  P  Quadratic diffusion energy as Lyapunov function
109  P  Quantum distinguishability via the trace-distance metric
110  P  Approximate quantum channel closure under trace distance
111  K  Composition of approximate coarse maps with error budgets
112  K  Finite observations cannot uniquely determine a universal update law
```

K = checked core theorem (37); N = native finite certificate (2); P = partial/conditional Lean result (29); D = checked definition/interface (17); S = statement/interface only (17); H = unresolved hypothesis (10). The source comes with a machine-readable status manifest and the prior dependency graph. No LeftToSolve PRs were submitted by this publication.

## References

[1] Manoharan, I. (2026). “Universe as Computer.” Shared conceptual discussion, December 16, 2026. https://chatgpt.com/share/6b22c224-9c38-83ea-b75f-10240c07b753. Author's ideas also developed in associated discussions on tensors, gravity and DNA.

[2] Wheeler, J. A. (1989). “Information, physics, quantum: The search for links.” Proceedings of the International Symposium on Foundations of Quantum Mechanics, Tokyo, pp. 354–368. https://inspirehep.net/literature/1806513

[3] Landauer, R. (1991). “Information is physical.” Physics Today 44(5). https://doi.org/10.1063/1.881299

[4] Deutsch, D. (1985). “Quantum theory, the Church–Turing principle and the universal quantum computer.” Proceedings of the Royal Society A 400, 97–117. https://doi.org/10.1098/rspa.1985.0070

[5] Lloyd, S. (2002). “Computational capacity of the universe.” Physical Review Letters 88, 237901. https://doi.org/10.1103/PhysRevLett.88.237901

[6] Tong, D. “Quantum Field Theory.” Lecture notes, canonical quantization and relativistic fields. https://davidtong.org/teaching/quantum-field-theory/

[7] MIT OpenCourseWare (2014). “Lecture 12: String Spectrum and Graviton.” String Theory and Holographic Duality. https://ocw.mit.edu/courses/8-821-string-theory-and-holographic-duality-fall-2014/resources/string-spectrum-and-graviton/

[8] American Physical Society (2013). “June 10, 1854: Riemann’s classic lecture on curved space.” APS News. https://www.aps.org/apsnews/2013/06/riemanns-curved-space

[9] Orús, R. (2014). “A practical introduction to tensor networks: Matrix product states and projected entangled pair states.” Annals of Physics 349, 117–158. https://doi.org/10.1016/j.aop.2014.06.013

[10] Van Raamsdonk, M. (2010). “Building up spacetime with quantum entanglement.” General Relativity and Gravitation 42, 2323–2329. https://arxiv.org/abs/1005.3035

[11] NASA National Space Science Data Center. “Mars Fact Sheet: Mars/Earth Comparison.” https://nssdc.gsfc.nasa.gov/planetary/factsheet/marsfact.html

[12] National Human Genome Research Institute. “Deoxyribonucleic Acid (DNA) Fact Sheet.” https://www.genome.gov/about-genomics/fact-sheets/Deoxyribonucleic-Acid-Fact-Sheet

[13] National Human Genome Research Institute. “Epigenomics Fact Sheet.” https://www.genome.gov/about-genomics/fact-sheets/Epigenomics-Fact-Sheet

[14] Turing, A. M. (1952). “The chemical basis of morphogenesis.” Philosophical Transactions of the Royal Society B 237, 37–72. https://www.mit.edu/~kardar/teaching/IITS/lectures/lec8/TuringPhilTransB1952.pdf

[15] Wolpert, L. (1981). “Positional information and pattern formation.” Philosophical Transactions of the Royal Society B 295, 441–450. https://doi.org/10.1098/rstb.1981.0152

[16] Blanchet, L. (2002). “Gravitational Radiation from Post-Newtonian Sources and Inspiralling Compact Binaries.” Living Reviews in Relativity 5, 3. https://doi.org/10.12942/lrr-2002-3

[17] Kemeny, J. G., and Snell, J. L. (1976). Finite Markov Chains. Springer. Chapter VI, section 6.3. https://math.pku.edu.cn/teachers/yaoy/Fall2011/Kemeny-Snell1976.pdf

[18] Wolfram, S. (2002). A New Kind of Science. Wolfram Media. Chapter 3, “Some Conclusions.” https://www.wolframscience.com/nks/p106--some-conclusions/

[19] Shannon, C. E. (1948). “A mathematical theory of communication.” Bell System Technical Journal 27, 379–423, 623–656. https://doi.org/10.1002/j.1538-7305.1948.tb01338.x

[20] Cover, T. M., and Thomas, J. A. (2006). *Elements of Information Theory*, 2nd ed., Wiley. https://www.wiley-vch.de/en/areas-interest/computing-computer-sciences/computer-science-17cs/information-technologies-17cs3/elements-of-information-theory-978-0-471-24195-9

[21] Nielsen, M. A., and Chuang, I. L. (2010). *Quantum Computation and Quantum Information*, 10th anniversary ed., Cambridge University Press. https://www.cambridge.org/highereducation/books/quantum-computation-and-quantum-information/01E10196D0A682A6AEFFEA52D53BE9AE

[22] Watrous, J. (2018). *The Theory of Quantum Information*, Cambridge University Press. Author's book: https://johnwatrous.com/wp-content/uploads/TQI.pdf

**Contribution and disclosure.** Conceived and directed by Ilakkuvaselvi Manoharan, with AI-assisted drafting, code development, proof-checking and verification. The mathematical statements and artifact logs are open to independent audit and correction. This revised preprint does not represent peer review, a discovery of quantum gravity, a proof of Collatz, or experimentally validated morphogenesis.

