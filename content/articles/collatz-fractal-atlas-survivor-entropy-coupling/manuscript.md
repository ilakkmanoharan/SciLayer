# Exact Survivor Trees, Exceptional Adic Sets, and Coupled Dynamics in the Collatz–Fractal Atlas

**Ilakkuvaselvi Manoharan** · ORCID 0009-0008-8073-5416 · 24 December 2026  
AI-assisted research manuscript; preliminary, not peer-reviewed.

## Abstract

We extend the 59-map residue-affine catalogue plus classical Collatz to exact finite survivor enumeration for every rule, including nonunit branches. Ordinary Collatz and its shortcut clock are separately recorded. We establish the affine recurrence, the well-founded descent implication, and synchronous entry into closed targets for finite products, with five new Lean declarations checked in CI. Rigorous rational moment estimates bound the dimension of an exceptional symbolic set for 47 relatively prime rules (including shortcut Collatz). We show why a common global one-step ellipsoidal contraction cannot hold for the catalogue and formulate rigorously testable block and switching alternatives. The experiments do not settle any universal cycle-entry conjecture or any physical claim about the universe.

## 1. Definitions and scope

For modulus m ≥ 2 and positive integer coefficients a_r, define T(mq+r)=a_r q+b_r for 0 ≤ r < m. The catalogue specifies a nonempty finite ordered positive target cycle C for each of 60 systems. All target transitions were checked by exact arithmetic. Ordinary and shortcut Collatz are equivalent for entry into their respective cycles but use different clocks; the shortcut variant is an additional row, not a 60th new conjecture.

A survivor of depth k is a positive integer n with T^j(n) ≥ n and T^j(n) ∉ C for every 0 ≤ j ≤ k. Let S_k be their set. S_{k+1} ⊆ S_k. For positive invariant maps, universal entry into a verified closed target is equivalent to every n eventually entering C or visiting a value strictly below n. Strong induction proves the sufficiency; necessity follows from entry itself. Equivalently, intersection of all S_k is empty. The least surviving positive integer, interpreted as +∞ for an empty set, must then tend to infinity: a bounded sequence of nondecreasing integer minima stabilizes at a fixed survivor.

## 2. Exact finite survivor classes (paper proof and experiment)

For a prefix of k residues, write D=m^k, T^k(n)=(A n+B)/D with A positive. At one step using residue s, c=m b_s−s a_s. Then

    A' = a_s A,   B' = a_s B+cD,   D' = mD.

For a seed class n ≡ r (mod D), each lift r+jD (0≤j<m) yields a well-defined next residue because T^k(r+jD)=(Ar+B)/D+Aj. The next value is therefore fixed modulo m for all seeds congruent to that lift modulo mD. This direction does not require gcd(A,m)=1. In the nonunit case multiple lifts can yield the same next residue; no word-to-cylinder bijection is assumed.

The inequalities (A_j−D_j)n+B_j≥0 over all prefixes define a closed integer interval [L,U], allowing U=+∞. When A_j>D_j, update L by ceil(−B_j/(A_j−D_j)); when A_j<D_j, update U by floor(B_j/(D_j−A_j)); when equal and B_j<0 discard. Removing preimages of C at each prefix removes finitely many seeds because every prefix has strictly positive slope on its class. The algorithm lazily checks the least interval representative and increments by D until it finds a seed avoiding C (or exceeds U); it terminates because the excluded set is finite. Prefix refinement preserves exactness by induction.

We limit the number of candidate lifts per level to 120,000 and depth to 12. Each returned depth is exact over all positive seed classes, while subsequent levels are not computed. All 60 maps and the shortcut clock attain at least depth 1. The finite cross-check compares each retained class's interval prediction with direct orbit simulation for all seeds 1–300 at every achieved depth: **162,600 seed/depth/map checks**. Every reported class minimum is also checked by its actual orbit. Selected results: ordinary Collatz depth 12, 416 classes, minimum 27; shortcut Collatz depth 12, 226 classes, minimum 27; ternary seven-cycle depth 12, 38,912 classes, minimum 41. The older deeper two-map scan remains useful and is not replaced.

The bounded-entry audit's memoized suffix accounting was corrected: a cache hit is a success only if the total entry time is within the user-specified horizon. Ordinary Collatz seeds 1–100 at ten ordinary steps yield 27 successes, not 83. Independent direct iteration confirms the 100-seed ten-step counts of every catalogue rule and shortcut variant. The corrected original 10,000-seed, 100,000-step experiment still records 600,000 successes, but is only finite evidence.

## 3. Recurrence and descent in Lean

The source branch contains five additional named theorems: trajectory_add, trajectory_stays, finite_joint_entry, descent_implies_entry, affine_step_recurrence. Lean 4.19.0 CI independently ran the build and `lake env lean FractalDynamicsAtlas.lean` successfully at commit 7b322f210f3e5101cdf9e8531b131654471c64f4 ([run 51678940456](https://github.com/ilakkmanoharan/FractalDynamicsAtlas/actions/runs/51678940456)). The theorem's descent premise is an obligation, not an axiom asserting that the catalogue satisfies it. Positivity is needed to instantiate the natural-valued theorem on positive integers; use positive-state encoding or add the zero state to the target together with a positivity invariant. A finite product enters its product target at a common time if each component eventually enters its own forward-invariant target. This follows by induction over coordinates, summing their hitting times and applying preservation. None of the 59 universal hypotheses was discharged.

## 4. Ellipsoidal contraction: obstruction and a conditional certificate

For a single affine branch f(n)=a n/m+c/m with a>m, the ratio f(n)/n tends to a/m>1 along its unbounded residue class. Therefore no scalar positive definite quadratic q(n)=p(n−z)^2 can strictly decrease on all positive integers outside a bounded target, for any fixed p>0 and z. Every examined map has an expanding branch (61 including both clocks).

For a decoupled product of branches, hold the other coordinates fixed and send one expanding coordinate to infinity in its residue class. For any fixed positive definite Q and center z, the leading term in V(F(x))−V(x), V(x)=(x−z)^T Q(x−z), is Q_ii((a_i/m_i)^2−1)x_i^2>0. Thus no fixed globally decreasing one-step ellipsoidal energy exists for the product. This does not exclude piecewise, state-dependent, or variable-length Lyapunov functions.

For a block with f_w(n)=(An+B)/D and A<D, strict descent holds whenever n>B/(D−A) in its admissible class. For a family of finite contracting diagonal block linear parts L=diag(A_i/D_i), a common positive diagonal Q gives L^T Q L≼ρ² Q for ρ=max_i A_i/D_i<1. Affine offsets prevent automatic contraction about an arbitrary center; if a common fixed center exists, the inequality holds about it; otherwise use the bound ||Lx+b||_Q ≤ ρ||x||_Q+||b||_Q to obtain an absorbing ball whenever ρ<1 and offsets are uniformly bounded. Integer rank descent still requires a strict decrease outside a finite set and a verified target for every state in that set.

**Open conjecture FDA-C1 (covering variable-length blocks).** For each catalogue rule, every positive state outside its target admits a finite prefix with strict descent or target entry. A constructive coverage certificate producing that prefix would settle the corresponding entry conjecture. A uniform global length bound is not assumed.

## 5. Exceptional symbolic sets: exact rational certificates

Assume all a_r are units modulo m. Then for each residue-word prefix of length k, the m lifts have all m possible next residues, exactly once. Thus length-k words biject with seed residue classes modulo m^k. The compatible inverse limit gives a symbolic coding in the m-adic ultrametric with cylinder diameter m^{-k}; normalized Haar measure assigns every such cylinder mass m^{-k}. For composite m, use the inverse limit of Z/m^kZ and its cylinder metric, not a claim of a prime-adic field.

Let X_r=log(a_r/m) and S_k=Σ_{j=1}^k X_{r_j}. If ρ(t)=m^{-1}Σ_r (a_r/m)^t<1 for t>0, the fraction of words with S_k≥−εk is at most (e^{tε}ρ(t))^k by Markov's inequality. Hence their cylinders are at most m^k(e^{tε}ρ(t))^k. The set of itineraries with liminf S_k/k≥0 is eventually covered by these cylinders for every ε>0; taking a countable union of eventual thresholds and then ε↓0 yields

    dim_H E ≤ 1 + log ρ(t)/log m < 1

in the cylinder metric (and Haar measure zero). The same upper bound holds for limsup S_k/k≥0 by a limsup covering with any larger dimension exponent. The finite count is exact at ε=0 after replacing each root by an upper rational bound. For t=1/K and scale M=10^8, compute the least u≥0 with m u^K≥a_r M^K via integer binary search. Then (a_r/m)^{1/K}≤u/M, and ρ≤Σ_r u_r/(mM). A strict integer comparison to mM certifies ρ<1 without floating-point roots. The dimension displayed in JSON is only an approximate evaluation of the rigorous rational bound.

All 47 unit rules (including shortcut Collatz, excluding ordinary Collatz) obtain rational certificates, with 14 nonunit rows not covered. These bound the high-average-slope set, not the complete set of nonentering positive-integer seeds: one must control additive corrections along candidate escaping orbits, and even measure zero cannot exclude a single ordinary positive integer. The logarithmic slope is not physical curvature.

**Open conjecture FDA-C2 (arithmetic exceptional-set exclusion).** For each unit rule, under an appropriate proved additive-correction estimate, exclude every nonentering positive integer from the exceptional itinerary set. Do not infer the exclusion from its dimension estimate alone.

**Open problem FDA-C3 (nonunit coding).** Develop transfer-matrix or automaton weighted counts for nonunit lifts, including multiplicity and dependence. The unit-word Bernoulli estimate is not valid there without a separate argument.

## 6. Coupling, phase geometry and falsifiability

We study ordered compositions T_j∘T_0 and T_0∘T_j with T_0 the shortcut Collatz map and j ranging over the 60 ordinary catalogue entries. For each direction and seeds 1–20, up to 100 two-map blocks were examined (terminate early on a repeated boundary state, nonpositive state, or a 4096-bit cap). Of 2,400 trials, 2,324 encountered a repeated block-boundary state; 76 were unresolved within the declared limits. Every pair has a seed with different one-block outputs in the two orders. These are composition cycles, not necessarily either original target cycle. The distinction matters: individual convergence does not imply convergence of switching or composition to the same target.

On a verified cycle with period p_j, assign phase θ_j=2π k_j/p_j, and place (cos θ_j,sin θ_j) in R². Finite product phases occupy a subset of a product of circles, a torus embedded in the sphere of radius √d in R^{2d}; equal total squared norm follows from sin²+cos²=1. The synchronized diagonal time shift has orbit length lcm(p_j), not generally a single orbit through the entire product. This construction is a choice of embedding; it does not establish that the arithmetic orbit has unique intrinsic Euclidean geometry. An invertible change of embedding can deform a circle to an ellipse. Scalar point convergence requires quotienting phase or the target set. Physical universe geometry needs independently specified physical observables, units, dynamical laws and falsifiable data; there is no inference that the only shape in nature is an ellipse.

**Open conjecture FDA-C4 (coupled block certificate).** For a specified allowed switching graph, determine whether a common variable-length rank with strict decrease to a finite invariant set exists, or produce a concrete competing periodic orbit. Do not assume a common target shared by incompatible cycles.

## 7. Reproducibility and next steps

Run `python3 experiments/phase2.py > experiments/phase2-evidence.json` beside `experiments/audit.py`. The two programs use only the Python standard library. The original bounded audit can be rerun with `python3 experiments/audit.py --bound 10000 --steps 100000`. The evidence JSON includes exact certificate numerators/denominators, survivor depths, and order witnesses. The results are reviewed separately from the conditional proof obligations.

1. Extend deep survivor refinements with chunking and compressed residue classes.
2. Formalize interval/lift exactness in Lean and verify a standalone certificate checker.
3. Build multi-step cover certificates instead of a single fixed quadratic.
4. Connect unit entropy bounds to rigorous additive error along a candidate escape and develop nonunit automata.
5. Classify composition cycles and study explicitly coupled, not merely independently synchronized, models.

## References and provenance

- Ilakkuvaselvi Manoharan, [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures), 2026.
- Ilakkuvaselvi Manoharan, [Fractal Structure and Exceptional Trajectories in Residue-Affine Dynamical Systems](https://sci-layer.vercel.app/articles/fractal-structure-exceptional-trajectories), 2026.
- Ilakkuvaselvi Manoharan, [Arithmetic Geometry of Collatz and Fifty-Nine Fractal-Inspired Dynamical Systems](https://sci-layer.vercel.app/articles/arithmetic-geometry-collatz-dynamics), 2026.
- FractalDynamicsAtlas research PRs #25, #27, #28, #29, #30, #31, #32 and #33 (private review records). The present manuscript adds explicit all-catalogue experiments and rational certificates, not a claim of originality of standard tools such as Markov's inequality, strong induction, or affine composition.
