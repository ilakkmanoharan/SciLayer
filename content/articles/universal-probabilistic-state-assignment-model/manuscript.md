---
title: "Universal Probabilistic State Assignment Model (UPSAM)"
subtitle: "An operational framework for quantum possibilities, measurement records, and constrained biological state spaces"
author: "Ilakkuvaselvi Manoharan"
date: "28 December 2026"
geometry: margin=1in
fontsize: 11pt
---

**Version 0.1 — exploratory theoretical preprint**

## Abstract

The Universal Probabilistic State Assignment Model (UPSAM) starts from a computational analogy: physical systems resemble variables whose admissible values and transition probabilities are constrained by other systems, dynamics, and measurement contexts. We refine the analogy into a typed, operational framework that distinguishes complex quantum amplitudes from classical probabilities, quantum evolution from recorded measurement outcomes, and physical identity from an observer's partial records. The framework uses density operators, quantum instruments, classical records, and conditional stochastic kernels. We derive a phase-sensitivity counterexample to a probability-only enum, an explicit two-path measurement-and-recoherence calculation, a no-signalling reduction for local instruments, an observer-record compatibility criterion, and a non-identifiability result for biological identity inferred from coarse observations. A parameterized excess-coherence hypothesis produces a falsifiable interferometric prediction distinct from the null model. We provide exact finite calculations and companion Lean-verified finite algebraic and logical reductions. The operational baseline is standard quantum theory, not a replacement for it. Whether a universal computational ontology, a privileged assignment event, or persistent personal identity exists is not established by these results.

**Keywords:** quantum instruments; superposition; quantum measurement; decoherence; observer-relative records; probabilistic programs; biological state spaces; formal verification.

## 1. Motivation and research questions

A variable in software can have a type, possible values, a current state, and transition rules. This suggests a model in which physical systems have admissible configurations, interactions constrain their outcomes, and detectors produce recorded values. The motivating observations are:

1. A photon propagating from A to B may be described by amplitudes for spatial or optical modes; detection produces a particular outcome.
2. If a nondestructive measurement prepares a definite state, later dynamics may generate another superposition.
3. Several detectors may observe complementary properties or different projections of the same system; can their records determine the underlying state?
4. An airborne coin illustrates uncertain future outcomes, while actual quantum interference demands more than an ordinary classical distribution.
5. Birth, development and death are transitions in biological organization. DNA constrains developmental possibilities, without being a probability distribution or a complete specification of an individual.
6. Distinct observers may assign different coordinate-dependent or partial records to one object. What mathematical conditions make their records mutually consistent?

These questions motivate an operational research program, not the premise that an unobserved system literally does not exist. A quantum state can describe a system before detection; the absence of a value for a specific observable does not imply the absence of the system. This work also does not infer consciousness before birth, after death, or across species from quantum mechanics.

## 2. Background and relation to existing theory

Standard quantum mechanics represents a finite-dimensional system by a Hilbert space $\mathcal H$ and a density operator $\rho\geq0$ with $\operatorname{Tr}\rho=1$. A pure state is a ray, not a tuple of independent ordinary probabilities. A projective measurement in an orthonormal basis $\{|i\rangle\}$ yields probabilities $|\langle i|\psi\rangle|^2$. Relative phases affect statistics in another basis. A quantum instrument generalizes measurement and its outcome-conditioned dynamics [1].

Decoherence describes the suppression of interference in a subsystem through entanglement with uncontrolled environmental degrees of freedom [2]. This is not, by itself, a unique resolution of the measurement problem. Relational quantum mechanics offers an interpretation in which physically meaningful facts are related to interactions [3]; UPSAM's record layer is inspired by this viewpoint but does not assert that it derives or supersedes that theory. No-cloning [4] and Bell's theorem [5] constrain any literal classical implementation of hidden global values. Known quantum nondemolition photon-number measurements demonstrate that detection need not annihilate a photon in every apparatus [6]. The tradeoff between path distinguishability and interference is quantified in complementarity results [7]. Finally, stochastic gene expression provides empirical motivation for distributions over biological development [8].

## 3. Typed operational model

### 3.1 Definitions and assumptions

For each modeled physical subsystem $S$, define

$$\mathcal V_S=(\mathcal H_S,\rho_S,\mathcal C_S,\mathcal I_S,\mathcal R_S).$$

Here $\mathcal C_S$ is a set of admissible dynamical constraints, $\mathcal I_S$ is the allowed collection of instruments, and $\mathcal R_S$ is a classical space of recorded outcomes and their context. The term *enum* denotes an outcome alphabet rather than a complete representation of a quantum state.

**H1 (Quantum representation).** In the baseline, states and dynamical maps are those of ordinary quantum mechanics. This is a modeling assumption, not a deduction of quantum mechanics.

**H2 (Interaction rule).** An instrument $\{\mathcal J_r\}_{r\in R}$ consists of completely positive trace-nonincreasing maps whose sum is trace-preserving. For $p(r)>0$,

$$p(r)=\operatorname{Tr}\mathcal J_r(\rho),\qquad
\rho_r=\frac{\mathcal J_r(\rho)}{p(r)}.$$

A unitary between instruments acts as $\mathcal U(\rho)=U\rho U^\dagger$. The baseline supports both destructive and nondestructive instruments; the output Hilbert space may differ from the input.

**H3 (Records).** An observed value is a classical record $r$ together with the measurement context, identity of the preparation/device, and a suitable event label. The record may be definite in an operational description even when the unobserved joint quantum state has correlations or coherence.

**H4 (Composition).** Subsystems use tensor products and joint states; one cannot generally reconstruct a joint state from marginal states. Spacelike-separated local operations must satisfy no-signalling.

**H5 (Biological coarse-graining).** In a regime where a stochastic classical approximation is justified, biological state transitions are represented by conditional kernels on a coarse state space. No quantum coherence of an entire organism is presumed.

### 3.2 Sequential interactions

If channels $\mathcal E_i$ separate measurements, the probability of a record string is

$$p(r_1,\ldots,r_n)=\operatorname{Tr}\left[
\mathcal J^{(n)}_{r_n}\mathcal E_{n-1}\cdots
\mathcal J^{(1)}_{r_1}\mathcal E_0(\rho_0)\right].$$

This unnormalized formula avoids dividing by zero-probability branches. Summing over all records gives 1 because each summed instrument and intervening channel is trace-preserving. Conditional evolution depends on the actual instrument, not solely on the presence or absence of a detector. A switched-off instrument can be modeled as an identity channel only if all other interactions are negligible. In relativistic applications spacelike events do not require a single preferred global time.

**Proposition 1 (Record normalization).** For a finite sequence of trace-preserving channels and complete instruments, the joint record distribution is normalized.

*Proof.* Sum from the last record backward and use trace preservation at each step. The remaining trace is $\operatorname{Tr}\rho_0=1$. $\square$

## 4. Mathematical reductions: why an enum alone is insufficient

### 4.1 R1: Phase-sensitive obstruction

**Proposition 2.** A state encoding that retains only the computational-basis outcome distribution cannot predict all quantum measurements.

*Proof.* The two states

$$|+\rangle=(|0\rangle+|1\rangle)/\sqrt2,\quad
|-\rangle=(|0\rangle-|1\rangle)/\sqrt2$$

both give probabilities $(1/2,1/2)$ in the computational basis. Let $H$ be the Hadamard unitary. Since $H|+\rangle=|0\rangle$ and $H|-\rangle=|1\rangle$, their subsequent computational-basis outcomes differ with certainty. A function of their identical initial distributions alone must return the same prediction for both, a contradiction. $\square$

**Consequence.** UPSAM must retain phase-sensitive quantum information (or operationally equivalent information), not merely weighted enum values. This is an elementary consequence of standard interference, not a novel no-go theorem.

The same witness can be expressed with unnormalized integer amplitudes $(1,1)$ and $(1,-1)$ and unnormalized transform $(a,b)\mapsto(a+b,a-b)$. Squared masses differ after transformation. Normalization cancels their common scale. The accompanying Lean proof formalizes precisely this finite witness and obstruction.

### 4.2 R2: State preparation and return to superposition

**Proposition 3.** In a two-mode model, projective measurement followed by a Hadamard rotation yields a new superposition relative to the original basis.

*Proof.* A projective outcome $0$ prepares $|0\rangle$, provided the outcome had positive probability and the output is preserved. An intervening Hadamard gives $H|0\rangle=|+\rangle$. A new measurement in the original basis yields either result with probability $1/2$. The outcome $1$ similarly gives $|-\rangle$. $\square$

The absence of measurement alone does not guarantee superposition in an arbitrary basis: identity evolution leaves $|0\rangle$ unchanged. Turning detectors off and letting the photon propagate is therefore not the same as resetting all possible values.

**Same-basis repeatability.** For an ideal projective measurement with projector $P_r$, the post-measurement state is supported on its range. An immediately repeated measurement in the same basis yields $r$ with probability one, since $P_r^2=P_r$ and orthogonal projectors have zero product. This proposition assumes no disturbance in between.

### 4.3 R3: Multiple detectors and locality

A photon is represented here by two optical modes, not by an assumed classical point trajectory. Two ideal output detectors measuring distinct absorbing modes can be represented by exclusive outcomes, together with a vacuum/no-click outcome when losses are present. The event that both ideal absorbing detectors click on one single-photon excitation is excluded in the ideal model. Real apparatus can exhibit background counts, multiphoton events and imperfect timing.

Simultaneous synchronized detectors do not bypass quantum incompatibility. Compatible observables can have joint measurements; incompatible sharp observables generally cannot share a joint sharp measurement. Quantum tomography requires a suitable collection of preparations and settings rather than complete reconstruction from one unknown specimen.

**Proposition 4 (Local instrument no-signalling).** Given a bipartite density operator $\rho_{AB}$ and a trace-preserving channel $\mathcal E_A$, the unconditioned state of B is unchanged:

$$\operatorname{Tr}_A[(\mathcal E_A\otimes\mathrm{id}_B)(\rho_{AB})]
=\operatorname{Tr}_A\rho_{AB}.$$

*Proof.* Write $\mathcal E_A(X)=\sum_k K_kXK_k^\dagger$ with $\sum_k K_k^\dagger K_k=I$. For every observable $M_B$, cyclicity of trace yields

$$\sum_k\operatorname{Tr}[(K_k^\dagger K_k\otimes M_B)\rho_{AB}]
=\operatorname{Tr}[(I\otimes M_B)\rho_{AB}].$$

Equality of all expectation values establishes the marginal equality. Conditioning on a disclosed remote outcome may change B's *conditional* state; communication of that record is distinct from signalling through the local choice. $\square$

This reduction must constrain all extensions of UPSAM.

### 4.4 R4: Classical local assignment obstruction

In a classical local deterministic hidden-variable model with measurement independence, write $a_x,b_y\in\{-1,1\}$ for settings $x,y\in\{0,1\}$. The CHSH expression is

$$S=a_0(b_0+b_1)+a_1(b_0-b_1).$$

For each realization, exactly one parenthesis vanishes and the other equals $\pm2$. Hence $|S|=2$, and averaging gives $|\mathbb E S|\leq2$. Quantum correlations can attain $2\sqrt2$ for suitable entangled states and measurement settings. A classical independent enum at each site with local predetermined outcomes is thus not an adequate universal representation under those assumptions. This is the standard Bell-type obstruction; relaxing locality or measurement independence changes the assumptions, and must be stated explicitly.

## 5. Observer-relative records and physical identity

A classical coarse model has a state space $X$ and observation maps $f_i:X\to R_i$. One car can produce distinct records $r_1=f_1(x)$ and $r_2=f_2(x)$ because the maps need not be the same. In special relativity, coordinate velocities also depend on reference frame; a comparison requires a common convention or appropriate transformations.

**Proposition 5 (Compatibility criterion).** A family of classical records $(r_i)$ is compatible with a shared state if and only if

$$\bigcap_i f_i^{-1}(\{r_i\})\neq\varnothing.$$

It uniquely identifies the state if this intersection is a singleton.

*Proof.* Membership in the intersection is exactly the conjunction $f_i(x)=r_i$ for all $i$. If two different states satisfy the records, there is no unique reconstruction without additional constraints. $\square$

**Proposition 6 (Joint observations restore information in a product model).** For $X=A\times B$, the two projection maps independently need not be injective; their ordered pair is injective.

*Proof.* If both coordinates of $x,y$ agree, then $x=y$ by product extensionality. $\square$

This classical result does not imply that two arbitrary quantum measurements expose simultaneously existing individual outcomes. For quantum tomography, an informationally complete measurement family gives an injective map $\rho\mapsto (\operatorname{Tr}(E_i\rho))_i$ over allowed density operators. These are probabilities estimated from an ensemble, not a single-shot complete state.

**C1 (Contextual record reconstruction).** For a specified accessible system class, constrained record families and an explicitly defined noise model may permit state reconstruction with a controlled error. A useful mathematical target is a stability bound

$$\|\rho-\sigma\|_1\leq C\|T(\rho)-T(\sigma)\|_2$$

for an informationally complete linear measurement map $T$. In the finite-dimensional case, injectivity on the trace-zero Hermitian space implies a positive minimum singular value in Hilbert-Schmidt norm; norm equivalence supplies a finite $C$. The open research question is a *uniform* or computationally efficient bound for physically restricted measurements as dimension grows. Neither an absolute simultaneity condition nor creation of a new car follows from heterogeneous records.

## 6. Biological possibilities, genome and identity

### 6.1 Conditional state space

Let $G$ be genetic information, $E_t$ the environment, $Z_t$ epigenetic and regulatory state, and $B_t$ a coarse biological state. A model may take

$$B_{t+1}\sim K_{G,E_t,Z_t}(\cdot\mid B_t).$$

The genome influences the kernel and admissible states; it does not encode a unique realized developmental trajectory. In particular, two individuals with equal genomes can have different environment, regulatory state, developmental fluctuations and history.

**Proposition 7 (Support remains within admissible states).** Let $A_t$ be the allowed coarse states at step $t$. If $p_t(A_t)=1$ and $K(y,A_{t+1})=1$ for every $y\in A_t$, then $p_{t+1}(A_{t+1})=1$.

*Proof.* Integrate the kernel over $p_t$, using that its mass is concentrated on $A_t$. Iteration yields the invariant. $\square$

**C2 (Genome-dependent developmental constraints).** In a specified biological dataset, a physically interpretable model with genotype, regulation and measured environment predicts future cell states better out of sample than a genotype-only model of comparable capacity. This is an empirical hypothesis requiring a chosen tissue, endpoint, split, proper scoring rule and uncertainty interval; it is not a universal claim about every population.

A computable reduction uses the law of total probability:

$$p(b'\mid g)=\sum_e p(b'\mid g,e)p(e\mid g)$$

for a discrete environment variable. Rows of a conditional kernel must normalize, and the mixture normalizes. The biological model cannot be inferred from the algebra alone.

### 6.2 Birth, death, and identity

Represent an organism by an organized trajectory $b_t$ plus an identity criterion derived from causal continuity. We use an abstract viability predicate $L(b)$ only to delineate modeling regimes; real biology has no universal instantaneous on/off boundary. A birth event initiates a biological trajectory in the selected modeling category; death is the irreversible loss of the physiological organization sustaining that organism. Matter and energy may persist without preserving a recoverable representation of the organism's identity.

Let $I$ be a putative identity variable, $P$ a prior physical record and $R=h(P)$ a residual record. If two distinct prior records with distinct identities map to the same residual record, no function of that record alone returns both identities correctly.

**Proposition 8 (Identity non-identifiability).** If $h(p)=h(q)$ and $i(p)\ne i(q)$, then no $d$ can satisfy $d\circ h=i$ on all prior records.

*Proof.* Apply $d$ to the common residual record and use transitivity to obtain $i(p)=i(q)$, contradiction. $\square$

**C3 (Recoverable biological information).** For a defined physical record channel, estimate the mutual information between a pre-transition property and accessible residual records. One can investigate bounds from data processing and channel noise. Recovery of molecular information or a memory record is distinct from persistence of subjective identity. An enum of human, dog, bird and deer is useful as a classification type for possible organisms, not a quantum superposition of an individual between species. The hypothesis of consciousness or personal identity prior to birth or after death has no established supporting evidence here and no operational prediction until an identity carrier and measurable channel are specified.

## 7. A falsifiable photon experiment

### 7.1 Baseline: two-path interference

Prepare a heralded single photon in two modes with initial state $(|0\rangle+|1\rangle)/\sqrt2$. Apply a phase shift $\phi$ to path 1. A path-record ancilla interacts through an isometry

$$|0\rangle|a\rangle\mapsto|0\rangle|a_0\rangle,\quad
|1\rangle|a\rangle\mapsto|1\rangle|a_1\rangle.$$

Set $\gamma=\langle a_1|a_0\rangle$. The reduced path density operator is

$$\rho_P=\frac12\begin{pmatrix}
1 & e^{-i\phi}\gamma\\
e^{i\phi}\bar\gamma & 1
\end{pmatrix}.$$

Recombine using the Hadamard and count output zero:

$$p_0=\tfrac12[1+\operatorname{Re}(e^{-i\phi}\gamma)],\qquad
p_1=1-p_0.$$

This follows by expanding $\langle+|\rho_P|+\rangle$. For phase scans with equal path weights, fringe visibility is $|\gamma|$. Full distinguishability ($\gamma=0$) gives flat $p_0=1/2$; no path record ($|\gamma|=1$) permits unit visibility in the ideal model. Reading the pointer at a later event does not itself restore unconditional coherence. Reversing a coherent detector interaction or postselecting a suitable ancilla basis can recover interference under appropriate conditions; standard quantum theory already predicts such effects.

### 7.2 C4: Residual coherence beyond a calibrated instrument

A minimal operational extension introduces a test parameter $\epsilon$ in the case of experimentally calibrated orthogonal path records, predicting

$$p_0^{\mathrm{ext}}(\phi)=\tfrac12(1+\epsilon\cos\phi),\quad |\epsilon|\leq1.$$

The null model has $\epsilon=0$ only in the ideal orthogonal-marker limit; actual residual overlap, phase error, visibility calibration and loss must enter the null. This formula defines a restricted probability model, not a complete new quantum channel or proof of non-collapse. If $\epsilon\ne0$ after all standard corrections, it could motivate investigation of apparatus effects or a new operational model. The extension must separately be shown to obey positivity, complete positivity when relevant, complementarity, conservation laws, and no-signalling. A null result bounds this parameter and cannot exclude every no-collapse interpretation.

### 7.3 Protocol and statistical plan

- Use a heralded single-photon two-path or polarization interferometer with controllable marker coupling; avoid claiming conventional photodiodes nondestructively measure a traveling photon.
- Pre-register marker settings (off, weak, near-orthogonal, coherent reversal), fixed randomized phase settings, acquisition duration, exclusion rules and analysis code. Independently estimate path-marker overlap and path distinguishability; record loss, dark count, coincidence rates, herald purity and multi-photon contamination.
- Estimate fringe amplitude and phase using a binomial model for each phase setting conditional on accepted heralded trials; report the acceptance rate by setting so postselection cannot conceal loss bias. Incorporate calibration uncertainties in a joint likelihood or coverage-checked parametric bootstrap.
- Compare the calibrated baseline $p_0(\phi)$ against a preregistered additive residual parameter on the *real* component of coherence. Keep probabilities in $[0,1]$, include a phase quadrature when justified, and control multiple comparisons. Require out-of-sample replication and apparatus controls, not a lone significant deviation.
- Illustrative scale: distinguishing $p=0.50$ from $p=0.51$ at two-sided 5% significance and 80% power with one ideal binomial setting and a known null takes roughly $[(1.96+0.84)0.5/0.01]^2=19,600$ independent trials. A full phase scan with uncertain calibration generally needs more. This is a design estimate, not realized data.

The companion code calculates the ideal predicted probabilities on an exact rational grid for real coherence and cardinal phases, verifies the finite phase witness, enumerates deterministic CHSH assignments and tests record compatibility. These are synthetic algebraic checks, not laboratory results.

## 8. Open conjectures and research roadmap

**UPSAM-C5 (Efficient compositional state representation).** Identify a restricted class of interacting quantum systems whose instrument-record distributions can be approximated within total variation $\delta$ by an efficiently updated, phase-sensitive representation. Specify dimension, correlation structure, circuit depth and error accumulation. A claim for arbitrary quantum circuits would require far stronger evidence; the project cannot assume efficient classical simulation of unrestricted quantum dynamics.

**UPSAM-C6 (Stable observer-record reconciliation).** Derive dimension-dependent error bounds for physically implementable incomplete observation families under a stated model class, or construct lower bounds showing non-identifiability.

**UPSAM-C7 (Consistent probabilistic assignment dynamics).** Construct a candidate extension with an explicit joint composition law and instrument action, prove complete positivity or an equally justified operational consistency condition, prove no-signalling for spacelike choices, and recover standard predictions where tested. A merely equivalent re-description is an interpretation rather than new predictive physics.

**UPSAM-C8 (Emergent biological individuality).** Define a measurable identity feature in a bounded biological system, quantify the prediction benefit of past causal structure relative to present coarse measurements, and test on longitudinal data. This concerns operational information and does not imply survival of consciousness after death.

The priority order is R1/R2 finite formal verification, C4 calibrated physical discriminability, C7 composition and no-signalling, C1/C6 reconstruction stability, and C2/C3/C8 empirical modeling. Each step admits a negative outcome and a clear statement of assumptions.

## 9. Formal verification scope and reproducibility

The companion source `formal/UPSAM.lean` is designed for Lean 4 core/Std. It contains 13 kernel-checked theorem declarations for phase-blind equality and separation under an integer Hadamard proxy, impossibility of a decoder based only on basis masses, two nonzero Hadamard output amplitudes after basis preparation, repeatable ideal Boolean projection, commuting independent coordinate writes, record-pair injectivity, the non-identifiability reduction, finite CHSH deterministic values, and integer two-branch mass preservation. The formal objects use discrete arithmetic and functions, not the infinite-dimensional physical theories. The complete-positivity, general trace, tomography and experimental derivations are analytical arguments above, not claimed Lean theorems.

Verification was completed on 28 December 2026 (Central time) using Lean 4.19.0, commit 6caaee842e94, in GitHub Actions run 52435825107, job 162206540025. The checked repository commit is `c36060b79a80eae1e8979f0fb9dd784bcb11581b`. The runner reported SHA-256 `293e5a147862b5a5b179cd5d78a9ca58a29fa490c7bff72b9573e57d80e9d4ee`, matching the companion Lean source. All 13 declarations compiled; 12 were individually printed for axiom dependencies, with 11 reporting no axioms and the integer-branch mass result reporting the standard Lean axioms `propext` and `Quot.sound`. The remaining phase-separation theorem is used by the axiom-free decoder theorem. No custom axioms, `sorry`, or `admit` appear in the formal source. The exact synthetic test suite passed 1,594 cases both locally and in CI. Verification receipt: https://github.com/ilakkmanoharan/UniversalProbabilisticStateAssignmentModel/actions/runs/52435825107. These proofs are not evidence of a new physical law.

To reproduce, use `python3 experiments/checks.py` and, with the pinned Lean toolchain installed, `lean formal/UPSAM.lean`. No third-party dataset or experimental observations are included.

## 10. Limitations and conclusion

UPSAM provides a rigorous reinterpretation of the computational-variable analogy, not a simulation proof of the universe. It identifies a necessary departure from literal classical enums (phase and contextual quantum instruments), a distinction between definite classical records and evolving states, and a precise route to testing an operational extension. Standard quantum theory already explains re-created superposition, nondestructive instruments, interference, conditional records and no-signalling. The genuinely open parts are a scalable representation, an explicit alternative dynamics with nonstandard predictions, and well-defined operational information studies in biology. The framework does not establish observer-created existence, a universal update clock, reincarnation, a hidden persistent identity carrier, or a resolution of the measurement problem.

**Research and assistance disclosure.** The organizing idea and motivating questions are attributable to Ilakkuvaselvi Manoharan. AI assistance was used for literature-guided structuring, mathematical exposition, formal proof development and synthetic checks. This preprint is exploratory; it has not undergone peer review or experimental validation. The author should review the manuscript and independent checker outputs before treating its new hypotheses as established results.

## References

1. Watrous, J. (2018). *The Theory of Quantum Information*. Cambridge University Press. https://jhwatrous.github.io/books-and-courses.html
2. Zurek, W. H. (2003). Decoherence, einselection, and the quantum origins of the classical. *Rev. Mod. Phys.* 75, 715. https://doi.org/10.1103/RevModPhys.75.715
3. Rovelli, C. (1996). Relational quantum mechanics. *Int. J. Theor. Phys.* 35, 1637–1678. https://doi.org/10.1007/BF02302261
4. Wootters, W. K., & Zurek, W. H. (1982). A single quantum cannot be cloned. *Nature* 299, 802–803. https://doi.org/10.1038/299802a0
5. Bell, J. S. (1964). On the Einstein Podolsky Rosen paradox. *Physics* 1, 195–200. https://doi.org/10.1103/PhysicsPhysiqueFizika.1.195
6. Nogues, G., et al. (1999). Seeing a single photon without destroying it. *Nature* 400, 239–242. https://doi.org/10.1038/22275
7. Englert, B.-G. (1996). Fringe visibility and which-way information: An inequality. *Phys. Rev. Lett.* 77, 2154–2157. https://doi.org/10.1103/PhysRevLett.77.2154
8. Elowitz, M. B., Levine, A. J., Siggia, E. D., & Swain, P. S. (2002). Stochastic gene expression in a single cell. *Science* 297, 1183–1186. https://doi.org/10.1126/science.1070919
