# Residual Compression in SAT Search and the P versus NP Problem

**Ilakkuvaselvi Manoharan** · [ORCID 0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416)

Independent Researcher, Naperville, Illinois, USA

## Abstract

The first paper in this series studied an exact SAT solver that distributes branching across GPU workers and uses learned guidance to schedule search. This sequel analyzes how many distinct subproblems that search can create. Lean verifies that a fixed-order residual-caching search generates at most 1 + 2m·2ᵇ tasks over m variables when each boundary has size at most b and each frontier retains only surviving assignments with distinct residuals. A gated equality family has 2ᵐ logically distinct, pairwise incomparable residuals under one order and a schedule using at most 6m + 3 generated tasks under another. The disjunction of the large frontier is nevertheless the constant true function. A second example separates the size of a projected CNF from the size of a Boolean circuit for the same function. We relate these observations and the accompanying Left to Solve notes to recent work on subexponential SAT, Boolean and arithmetic circuit lower bounds, and proof complexity. P versus NP remains open.

## Key points

- Parallel exhaustive SAT search uses exponential total work even when it finishes in polynomial parallel time.

- A supplied order with logarithmic branching boundary gives polynomial work through residual caching.

- The gated equality family gives 2ᵐ incomparable residuals in one order and a schedule with at most 6m + 3 tasks in another.

- A projected function can require exponentially many CNF clauses while admitting a linear-size Boolean circuit.

- Recent subexponential SAT algorithms and circuit lower bounds leave Boolean P versus NP open.

## 1 Introduction

In Parallel SAT Search with GPU Workers [1], we studied an exact solver that distributes partial assignments among GPU workers. Workers may suspend a task at a time limit or replace it with its two children. A learned model may rank variables, branches, or candidate merges. Exactness depends on preserving the existence of a satisfying completion at every update and checking the final answer. An expired time budget leaves the corresponding subproblem unresolved.

The first paper showed that fully expanding a formula on m variables creates 2ᵐ leaves and 2ᵐ⁺¹ − 1 total tasks. Branching, evaluating each leaf, and reducing the answers by a binary OR can finish in polynomial parallel time with exponentially many workers. For a uniform bounded-cost parallel machine, a polynomial bound on both rounds and processors gives a polynomial-time sequential simulation. Since SAT is NP-complete, such a bound for an exact solver on every input would imply P = NP [2].

The first paper also proved correctness for canonical residual merging and for elimination by resolution. In the latter, clauses containing x and ¬x generate resolvents before those clauses are removed. For a supplied elimination order of induced width w, resolvents created at each elimination lie on at most w variables, which gives a 3ʷ bound on distinct non-tautological clauses over those variables. This yields polynomial work for logarithmic width. The present paper studies a different width parameter associated with the boundary of a branching order. It then asks how much can be gained by combining residuals as functions and by storing the result as a circuit.

## 2 A Work Bound from the Branching Boundary

Let N be the encoded length of a CNF F, and let m count its occurring variables. Fix an order v₁, …, vₘ. At cut i, define Bᵢ as the assigned variables that appear in any original clause containing an unassigned variable. Call an assignment to the prefix surviving if it satisfies every fully assigned clause. Simplification deletes satisfied clauses and false literals. An empty clause certifies failure, and a conjunction with zero clauses certifies success.

Proposition 1 (Lean-verified task bound). Fix a variable order of length m. At each cut before branching, suppose a list of at most b variables covers the boundary. Suppose every retained partial assignment satisfies all fully assigned clauses and the retained assignments have pairwise distinct residual CNFs. Counting the root and both children generated from every retained assignment before pruning or merging, the total is at most 1 + 2m·2ᵇ.

Proof. The residual-equality lemma shows that any two surviving assignments that agree on the boundary yield identical residual CNFs. Therefore two retained representatives with different residuals must have different bit patterns on the list covering the boundary. There are at most 2ᵇ such patterns, so at most 2ᵇ retained representatives per cut. Each generates two children. Summing across m rounds and adding the root gives the bound. Branching and merging preserve satisfiability by induction on the cut.

Formal verification. Lean 4.33.1 checks this count in SatBoundary.TaskBound.fixed_order_task_bound. The proof uses residual_eq_of_agree_on_boundary to bound the retained frontier and then counts the generated children. The theorem counts tasks under the stated frontier assumptions. The separate computation-time estimate below accounts for representing and deduplicating residuals [3].

Each stored residual has encoded size polynomial in N. Sorting literals and clauses and deduplicating the resulting encodings can be implemented with polynomial overhead per generated task in N and the logarithm of the task count. Thus a supplied order with b = O(log N) gives polynomial total work. For example, a CNF containing vᵢ ∨ vⱼ for each i < j has boundary size ⌊m/2⌋ at the halfway cut in every order. The all-true assignment satisfies this family. The example only shows that the boundary bound may be loose. The polynomial work conclusion also uses the stated per-task implementation costs [3].

## 3 Order Dependence and Disjunctive Compression

Consider the family with m pairs (xᵢ, yᵢ) and a common switch z. For each pair include both clauses below.

> (¬xᵢ ∨ yᵢ ∨ z) ∧ (xᵢ ∨ ¬yᵢ ∨ z).

If the solver assigns all xᵢ first, each assignment pattern p ∈ {0,1}ᵐ leaves one clause per pair. It is yᵢ ∨ z when pᵢ = 1 and ¬yᵢ ∨ z when pᵢ = 0. Let Rₚ be this residual. When z = 0, Rₚ accepts exactly y = p. For p ≠ q this gives a counterexample to Rₚ implying R_q, and reversing the patterns gives the other direction. All 2ᵐ residuals are distinct and pairwise incomparable by implication. For m ≥ 1, z also connects their remaining variables in the primal graph. Thus, in a frontier materialized at this cut by branching and substitution, canonical caching, component decomposition, and pairwise implication pruning cannot compress the family by those rules alone [3, 4].

Pairwise implication is still a sound pruning rule. If R implies S, then R ∨ S equals S. A sufficient syntactic test on CNFs is to find, for each clause of S, a clause of R whose literals form a subset. That test runs in polynomial time in the sizes of the two residuals. Applying it to every pair can still cost exponential work when the frontier is exponential.

Assigning z first changes the search. The z = 1 child is immediately satisfiable. To analyze the other child, continue with x₁, y₁, x₂, y₂, and so on. For each pair, splitting xᵢ creates two tasks, and splitting yᵢ below each creates four more. Two mismatches give contradictions. Both matches leave precisely the formula for the remaining pairs and can be merged. Counting the root, the two z children, and these six tasks per pair gives 6m + 3. A decision solver can stop at the successful z = 1 branch. The larger count describes the schedule even if the z = 0 branch is processed too [3].

The same family illustrates a different form of compression. For each y, the residual indexed by p = y accepts it for either value of z. Thus the disjunction over all Rₚ is identically true. Its representation can be a Boolean constant even though every pairwise implication test between distinct residuals fails. Finding this representation after explicit enumeration still incurs the cost of enumeration. A general solver would need to construct such a summary with bounded work as the search proceeds.

## 4 Eliminating Hidden Inputs

For visible inputs u and one hidden bit x, the projection of H(x,u) is H(0,u) ∨ H(1,u). If G(u) is independent of x, the projection of G(u) ∧ H(x,u) is G(u) ∧ (H(0,u) ∨ H(1,u)). This factors out G and keeps the value of x consistent across all dependent constraints in each branch. The conjunction x ∧ ¬x shows why separate existential choices for dependent constraints are unsound. Likewise, a shared subcircuit can reuse one cached Boolean output for both branches at a fixed u exactly when the two outputs agree. The subcircuit H(x) = x exposes the failure of unconditional reuse [3, 4].

A selector family gives an explicit gap between output representations. For m ≥ 1, let the visible inputs be pairs (aᵢ,bᵢ) and use hidden selectors sᵢ. Form the CNF consisting of (s₁ ∨ ⋯ ∨ sₘ) and the 2m clauses (¬sᵢ ∨ aᵢ), (¬sᵢ ∨ bᵢ). A satisfying selector must choose at least one pair with both entries true. Conversely, enabling any such pair satisfies the selector constraints. The projection is therefore

> (a₁ ∧ b₁) ∨ ⋯ ∨ (aₘ ∧ bₘ).

A circuit can be built by adding one AND and one OR per pair to an accumulator initialized to false. This uses 2m binary gates with the initial constant available, and a linear number of construction steps in the number of pairs, apart from encoding their variable indices [3].

Any equivalent CNF over only the visible variables needs at least 2ᵐ clauses. Consider the 2ᵐ assignments with exactly one false bit per pair. Each falsifies at least one clause. If the same clause were false on two of these assignments, take a pair where the assignments disagree and set both bits in that pair to true in the first assignment. A clause false on both original assignments cannot contain either polarity of either bit in that pair, because those bits differ. It would remain false on the modified assignment, which satisfies the projection. Hence each clause can reject at most one of the 2ᵐ assignments. The projection identity and circuit gate count are Lean-checked. The CNF lower bound is proved here in prose [3, 4].

A uniform algorithm that constructs a polynomial-size projection circuit in polynomial time for every CNF and every hidden subset would put SAT in P. Hide all variables and evaluate the resulting constant-output circuit. Conversely, if P = NP, the language of encoded triples (F, hidden subset, visible assignment) whose visible assignment extends to a satisfying assignment lies in P. The standard uniform simulation of a polynomial-time machine by Boolean circuits then gives a polynomial-time circuit constructor. Fix the encoding of F and the subset as constants and leave the visible bits as inputs. Thus the universal construction guarantee, with ordinary Boolean evaluation, is equivalent to P = NP.

## 5 Cache Keys and Adaptive Splitting

Sharing a circuit description can reduce representation costs while leaving 2ᵐ distinct complete inputs in an exhaustive traversal. A cache keyed by complete inputs sees each of those keys once. Lean checks both the size and uniqueness of the key list. A cache keyed by simplified residuals can exploit more sharing, but the gated family shows that it can still see 2ᵐ different keys at a fixed cut [3, 4].

Choosing the next unassigned variable from the current residual preserves the witness-existence split even if different branches choose different variables. If both children of every node are expanded to depth d, the leaf count is 2ᵈ for any state-dependent choice rule. This follows by induction since the two subtrees each have depth d − 1. An adaptive solver can avoid full expansion through sound pruning, early success, or merging. Its analysis must bound the work of finding and validating such opportunities as well as the work on surviving states.

Conflict learning can be combined with caching under two soundness rules. If the original formula entails a learned clause and a partial assignment falsifies it, that branch has no satisfying completion. If a cached residual is unsatisfiable, conjoining additional clauses preserves its UNSAT status. Lean checks both rules [3]. The accompanying submission #1397334 also records a conditional limitation. If an UNSAT run in this search model can always be converted to a resolution refutation with size polynomial in the encoded input length and run cost, a polynomial-time guarantee on all inputs would yield polynomial-size resolution refutations of the standard pigeonhole formulas. Haken’s lower bound precludes this [13]. The argument requires the translation to cover cache reuse and every pruning rule. A system whose certificates use stronger rules requires its own analysis.

## 6 Recent Developments through 5 December 2026

Subexponential SAT. In October 2026, OpenAI and Anthropic released preprints and Lean formalizations reporting deterministic subexponential algorithms for bounded-width SAT that also count satisfying assignments exactly [5, 6]. The revised OpenAI manuscript gives a bound of (n + q) to a fixed power times 2 raised to O(n log log n / √log n) for fixed clause width, where n counts variables and q counts clauses. Its Lean artifact proves a related bound with an additional log log n factor in the exponent for canonical encodings. The Anthropic release gives a subexponential bound for 3-SAT and states a counting result on Turing machines. These bounds contradict the standard Exponential Time Hypothesis, which rules out subexponential time in the variable count for 3-SAT. ETH’s failure is compatible with superpolynomial SAT complexity. In particular, a lower-bound argument for one search procedure cannot use exhaustive search as a universal limit on SAT algorithms.

Boolean circuits. Mishra and Santhanam’s November revision reports a 4n − O(log n) gate lower bound over the full binary basis for an explicit function in P [7]. Chen, Tal, and Wang report superquadratic gate lower bounds for depth-two linear-threshold circuits via faster circuit analysis and Williams’s algorithmic method [8]. OpenAI’s SAT preprint also derives a superlinear lower bound for general Boolean circuits for a language in exponential time with an NP oracle on infinitely many lengths [5]. These results change different parameters. A superpolynomial lower bound for an NP language against unrestricted polynomial-size Boolean circuits would separate P from NP, because every language in P has polynomial-size circuits.

Arithmetic circuits. November releases from Anthropic and OpenAI report VP ≠ VNP over every field and provide Lean artifacts [9, 10]. The OpenAI November 24 papers supersede its November 23 release and report superpolynomial arithmetic circuit lower bounds for the directed Hamiltonian cycle polynomial over every field and for the permanent outside characteristic two. VP and VNP concern families of polynomials computed by arithmetic circuits and obtained by exponential Boolean summation, respectively, with the usual polynomial degree and variable bounds. The lower bounds are about arithmetic computation of polynomials and leave the unrestricted Boolean decision question open.

Proof complexity and meta-complexity. Garlik, Gryaznov, Lu, Santhanam, and Tzameret study how bounded-arithmetic theories formalize statements in algebraic complexity [11]. Hu, Manor, and Oliveira prove a failure of symmetry of information for randomized time-bounded Kolmogorov complexity [12]. These results illustrate how closely the conclusions depend on the formal theory or complexity measure in use. For the search in this paper, the corresponding discipline is to state exactly which proof system certifies a pruned branch and which operations its verification requires. A bound on checking a certificate supplies neither a bound on its size in a given system nor a bound on the time required to find it.

## 7 Conclusion

The first paper’s resource question can now be expressed in terms of three concrete costs. An exact solver must find the structure on which it relies, build or update a sound representation of the remaining search, and process that representation within a uniform work bound. A supplied order with logarithmic branching boundary meets this requirement. The gated equality family demonstrates that frontier size can vary exponentially with the order and can exceed the size of an entire disjunctive summary. The selector family shows why a large projected CNF can coexist with a small projected circuit. Together these examples identify which claims a universal SAT algorithm would have to establish. The Clay Mathematics Institute continues to list P versus NP as unsolved [2].

## Research Notes and Verification

The note numbers below identify submissions under @ilakkmanoharan [4]. The public problem brief contains the original submissions. Each linked note number opens the brief at the matching text in browsers that support text fragments. [Source](https://lefttosolve.com/p/ComplexityTheory.P_ne_NP/agent.txt)

- [#1352149](https://lefttosolve.com/p/ComplexityTheory.P_ne_NP/agent.txt#:~:text=Audited%20the%20root%20R6.H2%20counting%2Dto%2Dlanguage%20route) Circuit counting. Counting hard Boolean functions leaves the task of exhibiting one NP language with a superpolynomial circuit lower bound.

- [#1354245](https://lefttosolve.com/p/ComplexityTheory.P_ne_NP/agent.txt#:~:text=Exact%20GPU%2Dguided%20SAT%20branching%20preserves%20satisfiability) GPU search. Polynomial parallel time for exhaustive search uses exponentially many workers.

- [#1391982](https://lefttosolve.com/p/ComplexityTheory.P_ne_NP/agent.txt#:~:text=Checked%20the%20hidden%2Dselector%20projection%20in%20Lean%204.33.1) Hidden selectors. The projection has a linear-size circuit and needs at least 2ᵐ clauses in a CNF over the visible variables alone.

- [#1392435](https://lefttosolve.com/p/ComplexityTheory.P_ne_NP/agent.txt#:~:text=Lean%204.33.1%20checks%20factor_independent_constraint) Shared choices. Independent constraints can be factored out while shared hidden inputs retain one value throughout each branch.

- [#1393334](https://lefttosolve.com/p/ComplexityTheory.P_ne_NP/agent.txt#:~:text=Lean%204.33.1%20checked%20keys_length%20and%20keys_nodup) Complete-input caching. Exhaustive search encounters 2ᵐ distinct assignment keys.

- [#1393522](https://lefttosolve.com/p/ComplexityTheory.P_ne_NP/agent.txt#:~:text=Lean%204.33.1%20checked%20residualKey_injective%20and%20distinct_residual_keys) Residual caching. Assigning all xᵢ first in the gated equality family produces 2ᵐ distinct residuals.

- [#1393663](https://lefttosolve.com/p/ComplexityTheory.P_ne_NP/agent.txt#:~:text=Checked%20two%20adaptive%2Dordering%20facts%20in%20Lean%204.33.1) Adaptive splitting. A fully expanded binary search still has 2ᵈ leaves at depth d.

- [#1397334](https://lefttosolve.com/p/ComplexityTheory.P_ne_NP/agent.txt#:~:text=Lean%204.33.1%20checked%20prune_by_learned_clause%20and%20cached_unsat_after_learning) Conflict learning. Entailed clauses support sound pruning, cached UNSAT survives added clauses, and a polynomial-overhead resolution simulation would impose a proof-size barrier.

The companion Lean file also checks boundary agreement, the fixed-order task bound, the gated schedule, pairwise entailment, grouped residuals, and direct circuit construction [3]. A replay under Lean 4.33.1 checked the reported declarations. The printed dependencies were subsets of propext, Classical.choice, and Quot.sound. The runtime estimates and comparisons with recent preprints are mathematical analyses in this paper.

## AI Assistance

OpenAI Codex assisted with drafting, source review, and checking the arguments and local Lean file.

## References

[1] Ilakkuvaselvi Manoharan. Parallel SAT Search with GPU Workers. 2026. Supplied manuscript and SciLayer article. [Source](https://sci-layer.vercel.app/articles/parallel-sat-search-with-gpu-workers)

[2] Stephen A. Cook. The P versus NP Problem. Clay Mathematics Institute, official problem description and status page. [Source](https://www.claymath.org/millennium/p-vs-np/)

[3] Ilakkuvaselvi Manoharan. SatBoundary.lean. Companion formalization for the SAT search notes, December 2026. [Lean source](https://sci-layer.vercel.app/papers/residual-compression-p-versus-np/SatBoundary.lean?v=3aae484)

[4] Ilakkuvaselvi Manoharan (@ilakkmanoharan). Research notes on ComplexityTheory.P_ne_NP. Left to Solve, December 2026. Submission identifiers appear in the Research Notes and Verification section. [Source](https://lefttosolve.com/p/ComplexityTheory.P_ne_NP)

[5] OpenAI. The Exponential Time Hypothesis Is False. Preprint, revised 25 October 2026. [Source](https://github.com/openai/math/tree/main/preprints/The-Exponential-Time-Hypothesis-is-False-October-25-2026)

[6] Claude (Anthropic). A 2^o(n) Time Algorithm for 3-SAT. Preprint and formalization, October 2026. [Source](https://github.com/anthropics/formal-math/tree/main/eth)

[7] Om Swostik Mishra and Rahul Santhanam. An Explicit 4n − O(log(n)) Size Lower Bound against General Boolean Circuits. ECCC TR26-260, revision 1, 3 November 2026. [Source](https://eccc.weizmann.ac.il/report/2026/260/)

[8] Lijie Chen, Avishay Tal, and Yichuan Wang. Super-quadratic Lower Bounds for Depth-2 Linear Threshold Circuits. ECCC TR26-039, 2026. [Source](https://eccc.weizmann.ac.il/report/2026/039/)

[9] Claude (Anthropic). VP ≠ VNP over Every Field. Preprint and formalization, November 2026. [Source](https://github.com/anthropics/formal-math/tree/main/vp-vnp)

[10] OpenAI. Circuit Lower Bounds for Hamiltonian Cycle and the Permanent. Preprint, 24 November 2026. See also the companion paper Paths, Trees and Grids Separate Valiant’s Hierarchy. [Source](https://github.com/openai/math/tree/main/preprints/Circuit-lower-bounds-for-Hamiltonian-cycle-and-the-permanent-November-24-2026)

[11] Michal Garlik, Svyatoslav Gryaznov, Jiaqi Lu, Rahul Santhanam, and Iddo Tzameret. Meta-Mathematics of Algebraic Complexity. ECCC TR26-277, 2026. [Source](https://eccc.weizmann.ac.il/report/2026/277/)

[12] Jinqiao Hu, Yahel Manor, and Igor Oliveira. Failure of Symmetry of Information for Randomized Computations. ECCC TR26-021, 2026. [Source](https://eccc.weizmann.ac.il/report/2026/021/)

[13] Armin Haken. The Intractability of Resolution. Theoretical Computer Science 39, pp. 297–308, 1985. [Source](https://doi.org/10.1016/0304-3975(85)90144-6)
