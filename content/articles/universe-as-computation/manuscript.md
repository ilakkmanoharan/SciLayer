# The Universe as Computation
## An Information–Geometric Framework for Quantum Matter, Gravity, and Biological Form

**Ilakkuvaselvi Manoharan**  
Independent Researcher, Naperville, Illinois, USA  
ORCID: [0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416)  
Conceptual research manuscript • December 16, 2026  
Working draft for author review — not a peer-reviewed or experimentally validated theory.

Licensed under [Creative Commons Attribution 4.0 International (CC BY 4.0)](https://creativecommons.org/licenses/by/4.0/).

## Abstract

Can the physical universe be understood as a system that processes information through its own laws, rather than as a collection of independent material objects or a simulation running on an external computer? This paper develops an information–geometric research framework connecting quantum field theory, the speculative possibility of fundamental strings, tensor representations, general relativity, genetic information, and biological morphogenesis. In this framework, physical laws define permissible transformations, quantum states carry physical information, geometric tensors describe relationships, and biological structures arise through local interactions constrained by inherited instructions and environmental signals. The motivating phrase “Let there be light” is treated as a philosophical metaphor for initialization, not as a scientific hypothesis about a literal prompt or programmer. We distinguish the established physics of stress-energy and spacetime curvature from the conjecture that both could emerge from a deeper informational substrate. A quantitative Earth–Mars comparison illustrates why gravitational effects depend on mass distribution and geometry, not the hypothetical weight of abstract tensors. We formulate a finite-state theorem identifying when a macroscopic description closes under microscopic dynamics, and report a simple, reproducible reaction-diffusion-inspired illustration of spatial pattern formation under an unchanged genetic decision rule. Finally, we propose explicit benchmark hypotheses, falsification criteria, and a staged mathematical and computational research program. The aim is not to claim a new theory of everything, but to establish a rigorous path for investigating how information, energy, geometry, and organization connect across physical and biological scales.

**Keywords:** computational universe; quantum information; tensor networks; spacetime curvature; stress-energy; DNA; morphogenesis; coarse-graining; emergence; dynamical systems.

## 1. Introduction: the universe as the computer

The phrase “Let there be light” offers a striking metaphor for a question at the intersection of physics, mathematics, biology, and computation: what if existence unfolds from an initial physical state under a set of generative rules? Instead of imagining an external machine that renders a simulated world, consider the possibility that the universe itself constitutes the physical process by which information is transformed. Matter is then not discarded; it is the physical carrier and manifestation of that information.

In this picture, the universe's “code” corresponds to its dynamical laws; its “memory” to distinguishable physical states; its “processing” to state transformations; its geometric architecture to the relationships among degrees of freedom; and its biological “programs” to inherited molecular instructions enacted in living systems. The metaphor unites several ideas, but these analogies have limits. Natural laws are not proven to be software, a quantum state is not necessarily a digital bit string, and an initial condition does not establish a creator, compiler, or external clock.

The central proposed research question is therefore operational rather than metaphysical: **Can physically meaningful information and geometric relations provide predictive, scale-bridging descriptions of the emergence and persistence of organized structure?** We divide this question into three levels: (i) the laws and physical degrees of freedom at the microscopic scale; (ii) emergent descriptions of matter, dynamics, and geometry at macroscopic scales; and (iii) the organization of living systems through heritable information, local communication, and energy exchange.

The proposed synthesis is inspired by the author's discussion of a universe constituted by quantum particles, waves, signals, possible strings, tensors, and biological information [1]. Related work already includes Wheeler's informational interpretation of physics, Landauer's physical view of information, Deutsch's physical principle of computation, and Lloyd's study of the computational capacity of the universe [2–5]. Wolfram’s exploration of cellular automata and simple rules generating complex patterns offers another related line of inquiry [18]. These works motivate the investigation but do not establish that a single computational ontology is correct.

## 2. Foundations and boundaries of the framework

### 2.1 Quantum fields, waves, and information

In quantum field theory (QFT), fields are quantum degrees of freedom extending throughout spacetime; particle states arise as quantized excitations of the relevant fields [6]. Electrons, photons, and quarks need not be pictured as miniature classical beads following predetermined paths. Interference, entanglement, and quantum probabilities are integral to the theory. The term “wave” refers to a quantum amplitude or field-related behavior, not necessarily a mechanical wave traveling through a material medium. A signal, by contrast, is a physical variation that conveys distinguishable information to another system; not every excitation is being used as a message. Shannon’s statistical information theory [19] makes this distinction operational through probability distributions and channels. Atomic and molecular structures arise through quantum-mechanical interactions, particularly electromagnetic interactions among electrons and nuclei, not through an independent information signal exempt from physical law.

For a closed quantum system with a time-independent Hamiltonian H, conventional quantum mechanics gives:

$$
i\hbar\frac{d}{dt}|\psi(t)\rangle=\hat H|\psi(t)\rangle,\qquad U(t)=e^{-i\hat Ht/\hbar}.
$$

The state and its dynamics form a precise mathematical model of information-bearing physical configurations and transformations. For an open subsystem, one generally uses a density operator and a reduced dynamical description. A quantum channel, when appropriate, can be written as a completely positive trace-preserving map:

$$
\rho' = \mathcal{E}(\rho),\qquad \mathcal{E}(\rho)=\sum_j K_j\rho K_j^\dagger,\quad \sum_jK_j^\dagger K_j=I.
$$

This mathematical structure is compatible with computational analysis. It does not prove that evolution occurs in discrete algorithmic steps or that the universe is fundamentally a circuit. Relativistic quantum field theory and general relativity also require attention to locality, symmetry, and the role of time; the displayed evolution equations are ordinary quantum models, not a universal cosmological equation.

### 2.2 Strings as a possible deeper substrate

String theory proposes extended microscopic objects whose allowed excitation modes can correspond to particle states. In familiar perturbative closed-string constructions, a massless spin-two excitation has the properties associated with a graviton [7]. Appropriate low-energy limits contain gravitational dynamics related to general relativity. However, fundamental strings and gravitons have not been directly established experimentally, and string theory is not synonymous with QFT.

We consequently introduce “string-like modes” only as one candidate implementation of a microscopic informational substrate. A valid framework should also be formulated for conventional quantum fields and other candidate microscopic theories. Its central hypotheses should not require string theory to be correct unless that dependence is explicitly stated.

### 2.3 Geometry and tensors

Riemann's 1854 geometrical work made variable curvature and higher-dimensional spaces mathematically tractable. Einstein's general relativity subsequently made the geometry of spacetime dynamical [8]. A tensor is a mathematical object with a coordinate-independent transformation law. It can describe metric structure, stresses, curvature, or relationships among components. It is not intrinsically a material object, a weight, or a particle. Spinor fields, gauge structure, operators, and other mathematical objects are also needed in modern physics.

Tensor networks constitute a different but related mathematical idea. They represent high-dimensional arrays by contracting smaller tensors on a graph [9]. For a finite quantum system, a matrix product state has the schematic form

$$
\psi_{s_1\cdots s_N}=A^{s_1}_{1}A^{s_2}_{2}\cdots A^{s_N}_{N}.
$$

The expression assumes appropriate boundary vectors or indices. Such factorizations make particular correlated states computationally tractable, depending on their entanglement and required approximation accuracy. A tensor network is a useful representation, not evidence that nature is literally made from the tensors used by the model.

Emergent-spacetime research offers a more ambitious possibility. In specific holographic settings, relationships between quantum entanglement and classical geometry motivate investigating whether geometry emerges from more fundamental quantum degrees of freedom [10]. We take this as a research precedent, not as a completed derivation of the observed universe.

## 3. Gravity: interpreting the idea of “heavy tensors”

### 3.1 Stress-energy and curvature

The phrase “heavy tensors cause gravity” can be translated into an established mathematical relationship once the kind of tensor is specified. In four-dimensional general relativity, the metric g describes spacetime geometry. The Einstein field equation takes the form [16]:

$$
G_{\mu\nu}+\Lambda g_{\mu\nu}=\frac{8\pi G}{c^4}T_{\mu\nu},\qquad G_{\mu\nu}=R_{\mu\nu}-\frac{1}{2} Rg_{\mu\nu}.
$$

Here T is the stress-energy tensor, which represents energy density, momentum density, energy flux, and stresses; R and the Ricci tensor describe contractions of the curvature tensor; and Lambda is the cosmological constant. For ordinary slowly moving matter in a local orthonormal rest frame, T₀₀ is approximately the mass density times c squared. Pressure and other stresses can also contribute. Test bodies in free fall follow spacetime geodesics, not a force directed by an abstract tensor's weight.

This clarifies two essential constraints. First, gravitational effects cannot generally be inferred from a single energy-density component: the complete source, geometry, boundary conditions, and dynamics matter. Second, curvature can persist in regions with zero local matter stress-energy. For example, the Schwarzschild exterior has nonzero Riemann curvature even where its Ricci tensor vanishes. Vacuum gravitational waves provide another example. Thus a stronger model must describe both matter-sourced curvature and propagating gravitational degrees of freedom.

### 3.2 Earth and Mars as a quantitative consistency check

Under a spherical, weak-field approximation, the surface gravitational acceleration is

$$
g=\frac{GM}{R^2}=\frac{4\pi G}{3}\bar\rho R.
$$

NASA's mean planetary parameters [11] are M for Earth = 5.9722 × 10²⁴ kg, mean radius 6,371.0 km and mean density 5,513 kg/m³; for Mars, M = 6.4169 × 10²³ kg, mean radius 3,389.5 km and mean density 3,934 kg/m³. Earth's mass is about 9.31 times Mars's, while its average radius is about 1.88 times larger. Therefore,

$$
\frac{g_E}{g_M}\approx\frac{9.31}{1.88^2}\approx 2.63.
$$

NASA reports mean surface accelerations of 9.82 m/s² and 3.73 m/s², respectively. The approximation reproduces their ratio to the precision relevant here. The mass and radius are essential; density alone does not give the entire answer.

A distinct indicator, the radial tidal gradient in the Newtonian approximation, scales as 2GM/R³. Its Earth–Mars ratio is approximately 1.40, consistent with the ratio of mean densities. The contrast illustrates that gravitational acceleration and local tidal curvature are different observables. Any proposed “tensor concentration” must distinguish them and preserve their dimensions.

### 3.3 Candidate emergence hypothesis

A speculative extension is that an underlying relational quantum state determines effective metric and stress-energy observables after coarse-graining. Denote the microscopic state by rho and the construction at a length scale ell by C_ell:

$$
(g_{\mu\nu}^{(\ell)},T_{\mu\nu}^{(\ell)},\ldots)=C_\ell(\rho).
$$

This is a proposed mapping, not a derivation. To become a physical theory, the construction would have to specify the microscopic state space, admissible observables, metric signature and causal structure, transformation properties, and conservation laws. It would need to reproduce the Einstein equation in an appropriate limit, respect known tests of relativity, and explain vacuum solutions and gravitational waves. The mapping should also produce a quantitative prediction that differs from standard models in some regime; otherwise it remains a reinterpretation of existing physics.

## 4. Biological information: from atoms to living geometry

### 4.1 DNA as a generative program

DNA is an information-bearing polymer with a sequence drawn from the four-letter alphabet A, C, G, and T. In living cells, genetic information guides RNA synthesis, protein production, and regulation [12]. The molecular machinery uses the relationships between nucleotide triplets and amino acids to assemble proteins, which fold and interact under physical and chemical constraints. DNA is therefore better understood as part of a generative program than as a three-dimensional blueprint specifying the coordinate of every atom.

The sequence has meaning within an existing molecular system. A DNA molecule in isolation does not construct a cell, and the same DNA sequence does not guarantee the same organism or cellular state in every environment. Regulatory architecture, chromatin state, maternal contributions, developmental history, metabolism, biomechanical forces, stochasticity, and local chemical signals all matter. The “program” is enacted by distributed, physically embodied machinery, with feedback between its products and their expression [13].

### 4.2 A developmental state model

Let D denote heritable sequence and regulatory information, X(t) the current molecular and cellular configuration, E(t) external conditions and available resources, and S(X,t) the signals generated or received by the cells. A proposed effective description is

$$
\dot X = F_D(X,S(X,t),E,t)+\eta(t).
$$

Here F_D is a system of physically grounded reaction, transport, gene-regulatory, and mechanical interactions; eta represents a specified stochastic component if needed. D constrains the rules but does not determine a trajectory without initial and boundary conditions. At the level of a spatial tissue, X can include local concentrations, regulatory states, mechanical parameters, and cellular identities.

Turing's reaction-diffusion theory offers an early mathematical account of how local chemical reactions and transport can create spatial patterns [14]. Wolpert's positional-information framework explains how cells can acquire spatial identities from signals and developmental context [15]. These established ideas provide a bridge from genetic information to macroscopic organization without requiring direct manipulation of quantum strings by DNA.

### 4.3 Reproducible toy illustration: identical rules, different geometry

Consider 80 uniformly spaced sites representing a one-dimensional tissue. Each site uses the same hypothetical two-threshold decision rule to assign cell identities A, B, or C according to the local concentration u of a signaling molecule. In arbitrary dimensionless units, impose u₀ = 1 and u₇₉ = 0.

At steady state, the interior concentration satisfies a discrete diffusion-decay equation (with diffusion coefficient D_m = 1 and spacing normalized to one):

$$
0 = D_m(u_{i-1}-2u_i+u_{i+1})-ku_i,\quad 1\leq i\leq78.
$$

Assign A if u ≥ 0.65; B if 0.25 ≤ u < 0.65; otherwise assign C. This rule is a deliberately simplified stand-in for a genetic response function. The model is not a simulation of a particular gene, organism, or clinical outcome.

Solving the corresponding tridiagonal linear system gives the following site counts. At decay k = 0.001, the counts are A = 14, B = 28, C = 38. At k = 0.004, they are 7, 15, and 58. At k = 0.016, they are 4, 7, and 69. The middle-site concentrations (site 39) are approximately 0.2700, 0.0844, and 0.0072.

![Figure 1. Concentration profiles and resulting cell identities for the same response rule under three decay rates.](/papers/universe-as-computation/Morphogen_Patterns.png)

The same response rule yields different spatial patterns as the signal environment changes. This result demonstrates the sufficiency of the toy mechanism for pattern variation; it does not validate information-first cosmology, prove DNA fully determines body shape, or establish that actual cells implement precisely these thresholds. An improved biological study should use measured signaling and gene-expression data, account for spatial and temporal uncertainty, and include alternative models.

### 4.4 Life as a maintained pattern

A living body remains organized while many of its molecular components are exchanged, transported, repaired, or replaced. The identity of a living system cannot be described solely by a list of its atoms; its spatial arrangement, regulatory state, interactions, and capacity for ongoing self-maintenance matter.

A living system is open: energy and material flows support its organized state, and it produces entropy in its surroundings. This is compatible with thermodynamics rather than evidence that living structures evade it. The informational view must therefore include energy expenditure, entropy, and the temporal persistence of organization. Landauer's work underscores that physical information processing is constrained by physics [3]. It would be a category error to infer from this that a quantity of information alone determines gravity or biological form.

## 5. A multiscale mathematical framework

### 5.1 State spaces, dynamics, and coarse-graining

The proposal is to model a hierarchy of physical descriptions at scales ell₀, ell₁, ..., ell_n. At each scale, define an admissible state space X_ell; an evolution law F_ell, or a transition kernel P_ell for stochastic systems; a set of observables O_ell; and a coarse-graining map C linking successive scales.

$$
X_{\ell_0}\overset{C_0}{\longrightarrow}X_{\ell_1}\overset{C_1}{\longrightarrow}\cdots\overset{C_{n-1}}{\longrightarrow}X_{\ell_n}.
$$

Potential levels include quantum fields, atomic and molecular configurations, chemical reaction networks, cell states, tissue geometry, and organ-level function. A tensor or graph representation can be used when it is mathematically appropriate. The scale mappings need not be tensor contractions, and distinct levels may require distinct models and time scales.

An effective law is useful when it predicts the observables of interest without retaining every microscopic variable. The main mathematical challenge is determining when the coarse state is sufficient to predict the future at the desired resolution. If relevant information is lost, memory, additional state variables, or approximation-error terms are necessary.

### 5.2 Proposition: exact predictive closure for a finite model

Let X and Y be finite sets, q: X → Y a surjective coarse-graining map, and P(x,x') a row-stochastic microscopic transition matrix. Write C_b = q⁻¹(b). Suppose that for every pair x and z with q(x) = q(z), and every b in Y,

$$
\sum_{x'\in C_b}P(x,x')=\sum_{x'\in C_b}P(z,x').
$$

Then define the coarse transition probability Q(a,b) to be that shared value for any x with q(x)=a. Q is well-defined and row-stochastic, and Y_t = q(X_t) is a Markov chain with transition matrix Q for every initial distribution of X_t.

**Proof.** The stated equality makes Q independent of the choice of representative. Its entries are nonnegative and sum to one because the fibers are a partition of X and P is stochastic. Conditional on any observed coarse history ending in Y_t=a, the distribution of X_t is supported on C_a. The probability of Y_{t+1}=b is a weighted average of the identical values Q(a,b) across this fiber, and hence equals Q(a,b). This establishes the Markov property on all positive-probability histories. Iteration gives agreement of microscopic projection and coarse evolution at every finite time. QED.

This is a standard finite-chain strong lumpability condition [17], derived here as a reusable formal benchmark rather than claimed as a new theorem. It makes precise the engineering analogy of replacing many microscopic variables with a sufficient higher-level state. If two states with the same aggregate produce different next-step aggregate distributions, an exact Markovian closure for all initial distributions is impossible; the one-step distributions from those two initial states already disagree.

### 5.3 Approximate closure, information, and validation

For coarse classes C_a, define an error measure epsilon as the maximum total variation distance between projected one-step transition laws of microscopic states in the same class:

$$
\epsilon=\max_{q(x)=q(z)}\frac{1}{2}\sum_{b\in Y}\left|\sum_{x'\in C_b}[P(x,x')-P(z,x')]\right|.
$$

Exact closure is recovered at epsilon=0. For epsilon greater than zero, a representative coarse transition law can be selected for each class. An elementary coupling or triangle-inequality argument gives a worst-case bound of min(1,t epsilon) on the total variation error of the projected state distribution after t steps when initialized with the correct coarse distribution. This bound assumes a time-homogeneous Markov microscopic model and no additional modeling or sampling errors. It is not a bound on quantum or biological systems in general.

Mutual information, conditional mutual information, prediction error, and computational cost are additional operational measures. In classical finite models, conditional mutual information I(Y_{t+1}; Y_{0:t-1} | Y_t) measures residual history dependence under the sampled distribution. A small value can suggest approximate closure on that distribution, but does not establish the worst-case condition above. In quantum systems, one must specify the quantum state, partitions, observables, or channel and select corresponding quantum information measures.

The point is to replace the vague notion of a “heavier tensor” or a “stronger signal” with defined quantities, units, and measurable relationships, while preserving the differences between physics, chemistry, and computation.

## 6. Recursive structures, fractals, and mathematical analogies

Recursive local rules can produce complicated global patterns. Branching in biological structures, such as vascular trees, often shows repeated organization across limited scales. Fractal dimension, scaling laws, branching ratios, and multifractal measures can quantify some of these similarities. Exact mathematical self-similarity must not be inferred merely from visual resemblance.

An adjacent research direction connects this framework to the author's work on Collatz-type and other discrete dynamical systems. Such maps have explicit state spaces, update rules, symbolic itineraries, and questions about recurrent or attracting sets. One may study residue trees, symbolic strings, recurrence, and state reductions using a common vocabulary of dynamical systems and information flow. However, mathematical iterates are not physical particles, their strings are symbolic words rather than fundamental strings, and convergence to a cycle is not a physical gravitational mechanism.

Riemann's curvature theory, the Riemann zeta function, and the Riemann hypothesis are also distinct mathematical subjects. Spectral geometry and dynamical zeta functions may suggest research tools, but there is no established direct implication from them to Collatz convergence, biological development, or string-theoretic gravity. A useful future result would require an explicit mapping, a theorem connecting its invariants, and proof of the hypotheses required for that theorem.

The constructive opportunity is to develop reusable mathematical definitions and certified reductions in finite models. LemmaPilot could support a modular workflow for stating transition systems, proving equivalence or subsumption, and checking the soundness of state-space reductions. This would test the proposed methodology without conflating axiomatic mathematical proof with empirical physical evidence.

## 7. Research hypotheses and falsification program

### H1. Informational closure across selected scales

**Hypothesis:** In a specified family of finite local dynamical systems, selected coarse-grained states preserve predictive information with substantially fewer degrees of freedom, while meeting a prespecified accuracy threshold.

**Test:** Construct finite cellular automata, stochastic reaction networks, or small quantum circuits with explicitly defined observables. Compare exact simulation with graph- and tensor-based coarse models on unseen initial conditions. Measure total variation error, observable error, conditional history dependence, time, and memory; include identical compute budgets and conventional aggregation baselines. Certify exact closure on tractable instances using the proposition in Section 5.2.

**Failure condition:** The compressed states systematically fail to predict unseen trajectories, require as much information as the full model, or show performance gains that disappear under fair baseline comparisons. A negative result narrows the supported state fragment rather than falsifying quantum mechanics.

### H2. Biological geometry from information and context

**Hypothesis:** A model combining genetic regulation, local signaling, and physical constraints predicts tissue-level spatial patterning better than a sequence-only or signal-only model when evaluated on a specified developmental dataset.

**Test:** Begin with the toy model in Section 4.3 and progress to measured developmental systems. Define lineage or cell-type maps, gene-expression and spatial measurements, perturbations, and held-out experimental conditions ahead of evaluation. Compare spatial prediction error, boundary-position error, fate prediction, calibration, and robustness to measurement noise. Control for cell history, maternal factors, time, and relevant environmental covariates.

**Failure condition:** The joint model does not improve held-out prediction over appropriately matched baselines, or its proposed causal dependencies fail under controlled interventions. This empirical question is narrower and more testable than an assertion that DNA directly commands atoms or waves.

### H3. Geometry from microscopic relational structure

**Hypothesis:** Within a precisely specified candidate quantum model, relational quantities such as correlations or entanglement can construct a meaningful effective geometry that obeys an independently derived low-energy dynamic law.

**Test:** Choose a tractable model; specify subsystems, observables, reconstruction rules, causal and symmetry constraints. Demonstrate that distances or geometry are identifiable under those rules. Derive and numerically test the relevant weak-field or continuum limit, using independent observables rather than calibrating solely to a target equation. For an eventual gravitational theory, require Newtonian behavior, Einstein dynamics in the valid regime, appropriate conservation laws, and vacuum gravitational degrees of freedom.

**Failure condition:** The map produces incompatible distances, coordinate-dependent artifacts, wrong dynamics or dimensions, or fails in known regimes. A toy geometric reconstruction is not yet a physically viable theory of spacetime.

### H4. A unified description of persistence and organization

**Hypothesis:** Scale-appropriate combinations of predictive information, energy flow, and geometry explain the persistence of defined organized patterns better than any single measure alone.

**Test:** Compare classes of dissipative, reaction-diffusion, regulatory and discrete dynamical systems. Define persistence via return rates, perturbation recovery, or invariant sets as appropriate. Identify quantities that are stable across changes in representation and compare to energy-only or information-only predictors.

**Failure condition:** No invariant or predictive relationship survives changes of representation, system class, or perturbation. Distinct criteria may be required for different systems; universality is an empirical and mathematical question, not an assumption.

## 8. Implementation and formal verification roadmap

The first phase should implement finite-state dynamics, typed coarse-graining maps, deterministic symbolic systems, and Markov-chain models. Formalize the exact closure proposition in Lean, including the construction of Q, row stochasticity, composition, and the finite-time projection identity. For approximate closure, formalize total variation for finite sets, the mixture inequality, contraction of Markov kernels, and an accumulated-error lemma. These are proposed formalization tasks; no Lean certification is claimed in this paper.

The second phase should develop reproducible experiments: the one-dimensional signaling model, a reaction-diffusion baseline, finite quantum simulation, and tensor-network approximation on systems with known reference observables. Version model parameters, random seeds, training and evaluation splits, numerical tolerances, and hardware conditions. Report negative findings and confidence intervals when measurement or sampling warrants them.

The third phase should focus on larger cross-scale models, uncertainty, and geometric reconstruction. Compare the proposed representations with standard numerical solvers and coarse-graining techniques. The key milestones are (i) a mathematically specified supported fragment, (ii) certified reductions within that fragment, and (iii) experimentally or computationally validated predictions on held-out instances. Evidence in one domain must not be represented as validation in another domain.

## 9. Discussion: initialization, existence, and the limits of the metaphor

The image of a first prompt evokes the philosophical distinction between a physical initial condition, a law of evolution, and a reason for their existence. A model might specify an initial state and laws, but it does not thereby explain why those laws exist, establish that they were selected by an agent, or demonstrate that time had a unique first computational step. Modern cosmology concerns the observable history of an expanding universe; a proposed origin mechanism would need mathematical definitions and empirical consequences beyond the metaphor.

Likewise, information is not necessarily prior to matter. Landauer emphasizes the physical nature of information, and quantum information is defined relative to physical states and operations. One can treat information as a foundational language without assuming that it exists independently of a substrate. The converse, that all material properties emerge from an exclusively informational ontology, is an additional conjecture.

The strongest defensible claim of this manuscript is methodological: organization can be studied through the interaction of local rules, physical resources, spatial relations, and preserved or transformed information. Quantum physics supplies a microscopic description in its domain of validity. General relativity supplies a dynamical geometry at gravitational scales. Molecular biology supplies mechanisms of inheritance and development. The research program seeks mathematically explicit relations among effective descriptions rather than a premature identification of all these mechanisms as a single substance.

## 10. Conclusion

The universe-as-computation idea provides a unifying question: how do lawful transformations of physical information generate the structures we observe, from atoms and gravitational systems to living bodies? Riemannian geometry and tensors help describe relations and curvature; QFT relates particle phenomena to quantum fields; string theory proposes a possible deeper substrate; DNA encodes instructions used by cellular machinery; and local signaling and energetic interactions contribute to the formation and persistence of living geometry.

These observations motivate, but do not prove, an information-first universe. The paper proposes concrete criteria for progress: define state spaces and scale mappings, prove predictive-closure results, validate computational models against independent data, and require candidate gravitational models to recover known physical laws while offering genuinely discriminating predictions. By making the distinctions between metaphor, established theory, mathematical theorem, numerical illustration, and empirical hypothesis explicit, the program turns an expansive intuition into a set of researchable questions.

## Appendix A. Reproducing the illustrative signaling calculation

The following Python code fully specifies the reported computation. Python with NumPy can solve the stated linear system; no training data or random seed is needed.

```python
import numpy as np
N = 80
D = 1.0
for k in (0.001, 0.004, 0.016):
    A = np.diag(np.full(N-2, 2*D+k))
    A += np.diag(np.full(N-3, -D), 1)
    A += np.diag(np.full(N-3, -D), -1)
    b = np.zeros(N-2)
    b[0] = D
    u = np.r_[1., np.linalg.solve(A, b), 0.]
    f = np.where(u >= .65, 0, np.where(u >= .25, 1, 2))
    print(k, np.bincount(f, minlength=3), u[39])
```

The endpoints are prescribed; the calculation uses unit spacing and normalized concentration, not calibrated biological units. The figure and reported numerical values derive from this calculation.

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

**Manuscript status and contribution note.** This is a conceptual draft based on the author's articulated ideas and the cited scientific literature, developed with AI-assisted drafting. Only the finite-state mathematical argument and the illustrative numerical calculation are supplied here; neither constitutes a new physical unification result. No real biological experiment, experimental quantum-gravity test, or formal Lean verification has been performed. The author should review the statements and references before submitting or publishing this manuscript.
