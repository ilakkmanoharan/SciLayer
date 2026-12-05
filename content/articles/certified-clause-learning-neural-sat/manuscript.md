# Certified Clause Learning and Neural Ranking in SAT Search

Ilakkuvaselvi Manoharan\
Independent Researcher, Naperville, Illinois, USA\
ORCID [0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416)

## Abstract

We investigate an exact Boolean satisfiability (SAT) search that combines adaptive variable ordering, residual caching, clause learning, and neural ranking. Lean 4.33.1 checks rules for preserving satisfying assignments, transporting cached conflicts by variable substitution, learning clauses by resolution, and certifying conflicts with implication paths. A fixed-order example forces exponentially many residual classes, and a short-key counting result specifies the corresponding storage obstruction. We also give an executable neural-ranking experiment on gated implication chains. Degree-only ranking reduces the number of checked resolutions on three graphs with degree-distinct distractors. In a matched control with twenty seeds per size, its advantage disappears. These results identify sound operations, restricted resource bounds, and counterexamples to proposed shortcuts. A polynomial worst-case time bound for general SAT remains open.

**Keywords** Boolean satisfiability, clause learning, residual caching, implication graphs, neural ranking, proof verification, Lean, P versus NP

## 1 Introduction

[Parallel SAT Search with GPU Workers](https://sci-layer.vercel.app/articles/parallel-sat-search-with-gpu-workers) [1] proposed an exact search architecture in which workers split partial assignments, neural scores guide scheduling, and an independent computation certifies pruning and final answers. It separated parallel time from total work. Exhaustive splitting on m variables creates 2ᵐ leaves even when work at a fixed depth runs concurrently.

[Residual Compression in SAT Search and the P versus NP Problem](https://sci-layer.vercel.app/articles/residual-compression-p-versus-np) [2] studied when those leaves can be avoided or combined. It gave the bound 1 + 2m·2ᵇ for a supplied order of branching boundary b, compared orders on gated equality formulas, and exhibited a projection with linear-size circuits and exponentially many clauses in any equivalent CNF over the visible variables. This continuation develops the conflict-learning and cache rules, formalizes further limits, and tests neural ranking with a degree-matched control.

SAT is NP-complete. A uniform polynomial-time exact solver would put SAT in P and imply P = NP. The design considered here allows parallelism and neural guidance, but its worst-case work includes candidate generation, ranking, certificate checks, cache lookup, and branching. The Clay Mathematics Institute lists the decision problem as open [3].

## 2 Search Model and Earlier Bounds

A clause is a disjunction of literals. A CNF is a conjunction of clauses. A residual formula is what remains after substituting a partial assignment, removing satisfied clauses, and dropping false literals. A complete satisfying assignment can be checked directly. An UNSAT decision requires a sound argument that all possible completions fail. Our formal statements use Boolean assignments, list-based clauses and CNFs, and an explicit satisfaction predicate. The Lean companion [4] checks the logical rules. The algorithmic bounds stated in prose account for operations beyond those Lean statements.

When two surviving partial assignments agree on the assigned variables that still occur with unassigned variables, they produce identical residuals. This supports the boundary bound in [2]. A fixed order can nevertheless expose exponentially many distinguishable residuals. For the gated equality family, clauses (¬xᵢ ∨ yᵢ ∨ z) and (xᵢ ∨ ¬yᵢ ∨ z) leave a distinct residual for each x-pattern when the x variables are assigned first. With z set to false, each residual accepts only the matching y-pattern. Choosing z first and processing pairs in order gives a schedule with 6m + 3 tasks, and combining all residuals as a disjunction gives the constant true function.

The selector example in [2] shows why symbolic projection can be preferable to storing each clause or branch. Hiding selectors sᵢ constrained by a nonempty selection and by sᵢ ⇒ aᵢ ∧ bᵢ produces the OR over all (aᵢ ∧ bᵢ). A direct fold uses 2m gates in our construction. A CNF over the visible variables alone needs at least 2ᵐ clauses. The compiled circuit and projection identity are Lean-checked. The CNF lower bound uses a separate counting argument in [2]. Independent constraints can be factored out during a split, but the same choice of a hidden variable must be used throughout its dependent clauses.

## 3 Learning and Reusing Conflicts

Suppose a partial assignment falsifies a learned clause entailed by the formula. No completion can satisfy the original formula, so the branch can be pruned. An UNSAT cache entry remains valid if clauses are added to that residual. If each of two equivalent residuals learns clauses entailed by its own formula, they retain the same satisfying assignments. These results require that each learned clause follow under the relevant assumptions. A clause derived only under an assumption cannot be used as an unconditional fact after that assumption is discarded.

The cache can also reuse some conflicts under a variable map. Let U be a cached UNSAT formula and let r map its variables into those of a current residual R. Any model of the renamed formula r(U) would pull back to a model of U. If every clause of r(U) contains the literals of some clause of R, then R entails r(U) and is UNSAT. This rule permits a map to identify variables. Checking a supplied map by explicit subset tests is polynomial in the representation sizes. Enumerating all maps from k cache variables into N candidate variables requires Nᵏ candidates. Lean checks that this enumeration is complete and has the stated size. For a complementary-unit template, scanning positive units and looking up their negative mates finds the map directly. That specialized lookup misses unsatisfiable formulas with no unit clauses.

Mutual clause subsumption gives a sound, polynomial-time equivalence test between explicitly represented residuals. The formulas (x ∨ y) ∧ (x ∨ ¬y) and (x) show its incompleteness. The first does not syntactically subsume the second, although their models agree. Learning (x) by resolution makes the two augmented formulas pass mutual subsumption. Lean checks the general composition rule and this example. An exact polynomial-time test for semantic equivalence on all CNFs would already decide UNSAT by comparing an arbitrary CNF with the CNF containing one empty clause. That reduction is also Lean-checked.

## 4 Implication Certificates and Simplification

A binary clause (¬u ∨ v) gives the implication u ⇒ v. Lean verifies that a path transports truth along these implications. Paths from one literal to its negation and back certify UNSAT. Another certificate is a path from a literal forced true to one forced false. The certificate uses entailed learned clauses, so its validity is independent of the order in which a heuristic found them. A strongly connected component computation can find complementary pairs in a binary implication graph [5].

Binary implications can be hidden in wider clauses. Resolving C ∨ z and D ∨ ¬z produces the entailed clause C ∨ D. In the special case C = D, the result is C. Start with the four binary clauses that exclude all assignments to a pair of variables. Replace each clause C by C ∨ z and C ∨ ¬z. The resulting formula has eight ternary clauses, contains both polarities of every variable, and is UNSAT. The binary graph built from its input clauses has no edges. Four resolution steps recover the four binary clauses and expose the conflict. Lean checks both the UNSAT result and the recovery of the binary CNF.

Pure-literal elimination supplies a separate simplification. If a variable occurs in only one polarity, setting it to satisfy that polarity preserves satisfiability. Repeated scans have polynomial cost because each successful pass eliminates a variable. For the dense monotone family containing (xᵢ ∨ xⱼ) for every pair, every order has a large boundary halfway through, but pure-literal elimination settles the instance before branching. Together, the dense and padded examples explain why large boundary and lack of immediate binary edges are properties of particular representations rather than hardness certificates for arbitrary SAT solvers.

## 5 Limits of Cache and Learning Bounds

Full expansion still has 2ᵈ leaves at depth d under state-dependent variable choices. Exhaustive complete-assignment caching has 2ᵐ distinct keys. Lean verifies both counts and the uniqueness of the complete keys. For the gated family at the all-x-first cut, Lean also verifies that choosing a different x-pattern produces a different residual key. A fixed-width injective encoding of all m-bit patterns needs at least m bits by counting its distinct outputs. Logarithmic keys are therefore impossible for an exact classification of that cut. Adaptive ordering or symbolic projection can avoid the cut.

Deduplicating learned clauses of a fixed width w bounds the number of distinct insertions by O(nʷ), where n is the number of variables. For arbitrary widths, encoding each variable as absent, positive, or negative gives 3ⁿ normalized non-tautological clause encodings, including the empty clause. The Lean companion checks the ternary count. A width cap also limits what the cache can record. For example, one positive disjunction does not entail a positive clause omitting one of its variables, as witnessed by setting only the omitted variable true. Neither clause counting nor short representations alone bound unsuccessful probes or work between discoveries.

The distinction between key length and number of visited keys also appears in projectpnp’s related R2.H3 note [6]. A bound of 2^(K+1) residuals can be compatible with polynomial-bit names and superpolynomially many states. The exact-one matching and parity notes by ipt01titus [6] study a different restricted search problem and demonstrate how structural simplifications can work on particular families. Both lines concern intermediate results.

A separate obstruction applies to resolution-based learning. If every UNSAT run, including its cache uses, converts into a resolution proof with polynomial overhead in input length and run cost, polynomial runtime on all inputs would give polynomial-size resolution refutations of pigeonhole formulas. Haken’s result rules out that conclusion [7]. The argument is conditional on the translation covering all pruning rules and leaves other proof systems and algorithms outside its scope.

## 6 Neural Ranking Experiments

We generated directed paths whose links were encoded by guarded clause pairs. A unit forces the first vertex true and another forces the last false. Each selected resolution is verified against the generated original clauses. Once a path reaches the last vertex, the learned implication path supplies an UNSAT certificate. Lean checks both the hidden-chain family for arbitrary length and the path certificate independently of the neural code [4]. The experiments are CPU scheduling simulations on generated inputs. No GPU benchmark or wall-clock comparison is reported.

### 6.1 Frontier Feature

A sigmoid neuron trained on lengths 4, 8, and 16 received a feature indicating which candidate began at the current propagation frontier. It selected the next useful link at each step on shuffled chains of lengths 32, 128, and 512. The corresponding numbers of checked resolutions were 32, 128, and 512. Rescoring every pending candidate required 528, 8,256, and 131,328 scores. The frontier feature supplies the relevant structure. A direct index can exploit the same information.

### 6.2 Static Degree Features

We withheld the frontier and forced endpoints from the ranker. The static sigmoid neuron used only the in-degree and out-degree of each candidate edge’s endpoints. Training on sizes 8, 16, and 24 used labels from the generated chain. At each test size, we added four distractor edges per chain link, shuffled variable names and candidate order, and scored all candidates once. The following counts are checked resolutions until conflict on one generated instance per size.

| Chain length | Candidates scored | Shuffled baseline | Neural ranking |
|---:|---:|---:|---:|
| 32 | 160 | 159 | 64 |
| 128 | 640 | 631 | 256 |
| 512 | 2,560 | 2,560 | 1,024 |

The original distractor components had different degree patterns from the real chain. The results therefore motivate a control that removes that signal.

### 6.3 Degree Matched Control

We replaced the distractors with four disconnected paths of the same length as the conflicting chain. Their multisets of endpoint degree features exactly match the real chain’s. The experiment asserts this equality before each run. We kept the original trained neuron and compared it with shuffled order and a heuristic that favors endpoint degrees near one. Stable sorting preserves the shuffled order among ties. Counts are means over twenty fixed seeds per size.

| Chain length | Shuffled baseline | Neural ranking | Degree heuristic |
|---:|---:|---:|---:|
| 32 | 155.90 | 157.85 | 157.15 |
| 128 | 638.05 | 638.30 | 637.25 |
| 512 | 2,556.15 | 2,557.20 | 2,556.60 |

The earlier advantage disappeared under the matched control. Lean verifies that any deterministic function of identical features assigns equal scores to matched edges. This explains the absence of a distinguishing signal in the chosen features. It does not predict the performance of a model given the forced endpoints or graph connectivity. All experimental numbers measure checked resolutions on generated instances. They exclude the cost of finding candidates in arbitrary CNFs.

## 7 Conclusion

The checked rules support an exact solver that may branch adaptively, learn resolvents, reuse sound conflicts, and consult a neural ranking. The experiments show that ranking can reduce the number of checked resolutions when the input features expose useful structure. Matching those features removes the observed advantage in our control. A uniform polynomial bound would need to account for the number of distinct residual classes, the discovery of certificates, and the complete cost of ranking and verification. The results here establish restricted algorithms, soundness lemmas, and limits of specific strategies. They leave P versus NP open.

## Research Record and Reproducibility

The public Left to Solve record [6] includes notes #1352149 and #1354245 on circuit counting and parallel search, #1391982 and #1392435 on hidden-input projection, #1393334 and #1393522 on complete and residual cache keys, and #1393663 on adaptive expansion. Notes #1397334, #1397536, #1397687, and #1398382 cover learned conflicts, variable maps, and unit patterns. Notes #1406232 and #1410721 cover implication paths and binary learning. Notes #1411058, #1411701, #1412905, #1413139, #1413476, and #1413645 cover wider clauses, equivalence after learning, the exact-equivalence reduction, and conditional work bounds. Subsequent results were archived on the GitHub research branch [4].

The companion code includes the Lean file and both static ranking scripts. Run the Lean file with Lean 4.33.1 and run the Python scripts with a standard Python 3 installation. The scripts generate all evaluated data using documented seeds. The Lean replay reports dependencies drawn from propext, Classical.choice, and Quot.sound. The numerical experiments, complexity arguments, and comparisons with related notes are separate from the Lean kernel checks.

## AI Assistance

OpenAI Codex assisted with drafting, source review, implementation of the illustrative experiments, and development and checking of the Lean proofs.

## References

[1] Manoharan, I. (2026). [Parallel SAT Search with GPU Workers](https://sci-layer.vercel.app/articles/parallel-sat-search-with-gpu-workers). SciLayer Systems, technical note.

[2] Manoharan, I. (2026). [Residual Compression in SAT Search and the P versus NP Problem](https://sci-layer.vercel.app/articles/residual-compression-p-versus-np). SciLayer Systems, technical note.

[3] Cook, S. A. [The P versus NP Problem](https://www.claymath.org/millennium/p-vs-np/). Clay Mathematics Institute, official problem description.

[4] Manoharan, I. (2026). [Parallel SAT research code and Lean proofs](https://github.com/ilakkmanoharan/ilakk-manoharan/tree/d7c8f11/research/parallel-sat). LemmaPilot research archive.

[5] Aspvall, B., Plass, M. F., and Tarjan, R. E. (1979). [A linear-time algorithm for testing the truth of certain quantified Boolean formulas](https://doi.org/10.1016/0020-0190%2879%2990002-4). Information Processing Letters 8(3), 121–123.

[6] Left to Solve. (2026). [ComplexityTheory.P_ne_NP research notes](https://lefttosolve.com/p/ComplexityTheory.P_ne_NP/agent.txt). Includes submissions by ilakkmanoharan, projectpnp, and ipt01titus. The public brief is a rolling record.

[7] Haken, A. (1985). [The intractability of resolution](https://doi.org/10.1016/0304-3975%2885%2990144-6). Theoretical Computer Science 39, 297–308.
