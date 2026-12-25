# Generalized Functional Graph Convergence: Graph Reductions and Arithmetic Itinerary Rigidity

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416

Working preprint · 25 December 2026 · AI-assisted · not peer reviewed

## Abstract

We organize classical Collatz and 59 reconstructed fractal-inspired integer maps within a common functional-graph framework. Reverse reachability and well-founded ranking characterize target entry; exact CRT cylinders encode compatible residue words. Prime-deficit certificates give itinerary separation and periodic rigidity for the reconstructed catalogue. Finite graph obstructions distinguish arithmetic liftability from abstract graph reachability. The paper states reusable reductions; universal convergence is not proved.

Research contribution, AI-assisted. Includes ordinary mathematical proofs, exact finite premise certificates for the reconstructed catalogue, and a bounded cycle census. No unrestricted cycle-entry theorem is claimed. Subsequent verified arithmetic-core declarations and finite catalogue premises are recorded in GFG10.md; full universal convergence remains open.

## Scope and provenance

The actual source is FractalDynamicsAtlas PR #25, corrected catalogue at head e6a9fe2632a2738672397951694f4f63c15b61c1, experiments/audit.py (SHA-256 72f8c5cef31d9f79330a90650effa9d89fa86630bfa428a86e2fa5a22ef6a711). IDs 1–59 are the proposed maps; ID 0 is ordinary Collatz (not shortcut Collatz). Generated deleted-cell and Thue–Morse families are materialized using the existing source. The complete statements are relative to those reconstructed rules, not an independent verification against the original publication.

Let X = positive integers, T:X→X, and C a designated finite nonempty cycle. For residue-affine rules use T(mq+r)=a_r q+b_r, 0≤r<m, a_r>0. The catalogue positivity conditions are a_r≥1, b_0≥0, b_r≥1 for r>0.

## GFG-01 — Functional-graph decomposition (theorem)

Every SCC of the directed functional graph is a singleton or a directed cycle. Indeed, if distinct x,y mutually reach each other, x is periodic and every vertex mutually reachable with x lies on its unique forward cycle. A nonrepeating positive-integer orbit tends to infinity: for any bound B it can visit each of 1..B at most once. Therefore universal target entry is exactly the joint exclusion of competing periodic cycles and aperiodic escape. The condensation DAG alone is insufficient: T(n)=n+1 gives an infinite directed path.

## GFG-02 — Reverse reachability / target hitting (theorem)

Let R0=C and R(k+1)=Rk ∪ T^{-1}(Rk). By induction Rk={x: ∃j≤k,T^j(x)∈C}. Thus union Rk=X iff universal entry. Each y has at most m immediate predecessors for a residue-affine rule: for each r solve q=(y-b_r)/a_r, retain q nonnegative integral and mq+r>0. Reverse BFS gives exact first-entry distances, absent truncation. A depth/node budget stops computation; it does not certify completeness.

## GFG-03 — Condensation and well-founded rank (theorem)

Contract SCCs; the quotient is acyclic. Universal entry iff C is the only cyclic SCC and every forward path in the condensation graph reaches C. On an infinite graph, acyclicity does not establish well-foundedness.

Equivalent criteria:
- universal entry;
- the relation y ≺ x iff x∉C and T(x)=y is well-founded;
- there exists a natural-valued rank decreasing on every step outside C;
- there exists a map V into a well-founded strict order such that for every x∉C there is k>0 with V(T^k(x))<V(x);
- for every x∉C some iterate is in C or strictly less than x.

Proof: entry implies first-entry time is a natural rank. A rank implies entry by well-founded induction. Block-rank induction is identical since x∉C leads to a lower-rank endpoint and the two paths concatenate. The last condition proves entry by strong induction on x; the converse follows from target entry, since the condition permits entry regardless of the endpoint's size. A hitting-time rank is circular as a method of discovering convergence, not as an equivalence.

## GFG-04 — Exact residue graph (theorem)

For Q>0 divisible by m, write any positive representative in class r as r+Qq, 0≤r<Q. Extend the arithmetic branch formula to the representative 0 when needed. Then T(r+Qq)=T(r)+a_(r mod m)(Q/m)q. The exact existential edge r→s exists iff

    gcd(Q,a_(r mod m)*Q/m) divides (s-T(r)).

Necessity is linear congruence arithmetic. Sufficiency: all congruence solutions form a class of q, which admits arbitrarily large positive q. This is a sound one-step overapproximation; consecutive existential edges need not share one lifted seed. Contracting the *abstract* SCC is not equivalent to contracting the actual integer SCC. For large Q, compress each adjacency row as (divisor,residue); never materialize a huge complete graph unnecessarily.

## GFG-05 — Weighted affine-path contraction (conditional theorem)

Set alpha_r=a_r/m and beta_r=b_r-a_r*r/m. On a sound finite abstraction (with each edge preserving its concrete branch), suppose all directed cycles have slope product <1. Choose rho∈(0,1) strictly greater than every simple-cycle geometric mean (if no cycles, any rho). Every path decomposes into simple cycles and one simple path. The normalized product with slopes alpha/rho is ≤K where K is the maximum normalized product over simple paths including the empty path. Thus every path and every suffix has product ≤K rho^length.

An equivalent practical sufficient certificate for a chosen rho is a positive rational vertex potential h with alpha_u h(u)≤rho h(v) on each edge. Then K=max(h)/min(h) by telescoping. The implementation constructs h by multiplicative Bellman–Ford or reports that the chosen rho has no feasible potential. It does not infer divergence from infeasibility.

For B=max_r |beta_r|, the exact affine expansion and suffix bounds give

    T^k(x) ≤ K rho^k x + KB/(1-rho).

For each seed, choose k large enough that the first term ≤1. Hence all orbits eventually enter the finite interval 1..ceil(1+KB/(1-rho)). If direct (possibly out-of-interval) trajectories from every seed in that interval are certified to hit C, the original infinite conjecture follows. A stronger bound can come from an arithmetic-compatible macro-transition graph. Soundness and complete coverage of all concrete trajectories are indispensable.

## GFG-06 — Exact path lifting (theorem)

For a residue word r0,...,r(k-1), define (A0,B0,D0)=(1,0,1), and

    A(j+1)=a_r A(j)
    B(j+1)=a_r B(j)+(m b_r-a_r r)D(j)
    D(j+1)=m D(j).

On the word, T^j(x)=(A(j)x+B(j))/D(j). The entire word is realizable from x iff all congruences

    A(j)x+B(j) ≡ D(j)r_j (mod m D(j))

hold. Proof: induction on j; congruences ensure integrality and the next residue. Positivity follows from x>0 and T preserving positivity. Each linear congruence is empty or a single congruence class after division by its gcd; intersections are exact by generalized CRT. Thus a word lifts to the empty set or a single positive-integer congruence cylinder, even for nonunit multipliers. Unlike one-step edges, these conditions retain the exact dependence on the original seed.

## GFG-07 — Periodic-itinerary rigidity (theorem)

Let a nonempty word of length k repeat forever along a positive-integer orbit, beginning at x0. Put D=m^k, and let X_t=T^(kt)(x0). Then

    D X_(t+1)=A X_t+B.

If D does not divide A, let g=gcd(A,D), u=A/g, v=D/g>1. With H_t=(D-A)X_t-B, direct algebra gives D H_(t+1)=A H_t, hence v^t H_t=u^t H_0. Since gcd(u,v)=1 and H_t is an integer, v^t divides H_0 for every t. The only integer with that property is zero. Thus (D-A)X_0=B, and the block fixes X_0. The orbit is periodic from the beginning of the repeated word. The candidate is unique, B/(D-A), and must pass integer, positivity, and exact-word checks.

### Catalogue-wide sufficient premises

Choose p|m with e=v_p(m)>0, such that v_p(a_r)≤e for every branch. If D divides A for a word of length k, valuation additivity forces each used residue into E={r:v_p(a_r)=e}. There are two certificates:
1. Every r∈E has a_r≤m, and the exact one-step abstract graph induced by neutral equality residues a_r=m has no directed cycle. Then A≤D; divisibility would force A=D so all branches neutral, contradicting the repeated-word closed walk.
2. The graph induced by all of E is acyclic. Then a repeating word cannot be confined to E, regardless of slopes.

These are finite exact premises, not a uniform-residue heuristic. For the 59 maps method 1 holds (often E is empty); ordinary Collatz uses method 2 with p=2 and E={1}: the odd block goes to an even integer, so no odd-only closed walk. The audit verifies an applicable certificate for all 60 rules. This proves, relative to the reconstructed catalogue, that any eventually periodic residue itinerary belongs to an eventually periodic *integer* orbit. It follows that every divergent orbit must have a non-eventually-periodic residue itinerary. More strongly, the shortest period of a periodic orbit equals that of its residue itinerary, and every cyclic residue word (up to rotation) has at most one concrete positive integer cycle. No inference that all aperiodic residue itineraries are unrealizable is made.

Example: ternary seven-cycle m=3, a=(1,4,4), b=(0,4,3). All a are 3-adic units, hence every nonempty repeating word has D∤A. The designated cycle [4,8,11,15,5,7,12] has residues [1,2,2,0,2,1,0]. Exact predecessor layer sizes through depth 6 are 7,6,8,15,22,35,55 (148 distinct vertices total). These layers are not a completeness certificate.

## GFG-07B — Uniform arithmetic separation (stronger catalogue-wide theorem)

For each rule, one can in fact choose p|m such that v_p(a_r)≤e=v_p(m) for every r and the **entire equality-residue graph** E={r:v_p(a_r)=e} is acyclic. The audit verifies this finite condition for all 60, choosing p=5 rather than p=3 for ID 22 (three-by-five Cantor product). Write L=|E|+1. An admissible word of L symbols cannot consist exclusively of equality residues; otherwise it revisits an equality vertex, creating a directed cycle. Since each strict deficit is at least 1, for every length-k admissible word,

    v_p(D_k)-v_p(A_k) = sum_j (e-v_p(a_{r_j})) >= floor(k/L).

If two positive seeds x,y realize the same length-k residue word, their endpoints differ by A_k(x-y)/D_k, an integer. Therefore

    p^floor(k/L) divides x-y.

This proves quantitative itinerary separation. Every nonempty exact cylinder from GFG-06 has modulus divisible by p^floor(k/L) (apply the difference result to two positive representatives differing by the cylinder modulus). Across the 60 maps p>=2 and L<=7: the cylinder modulus is at least 2^floor(k/7). Any two distinct seeds separate after at most L(v_p(|x-y|)+1) symbols; no two positive integers have the same infinite itinerary. This covers nonunit as well as unit cases. It also implies GFG-07's periodic-itinerary rigidity directly: a forever repeating word necessarily has a strict valuation deficit per repeated block (otherwise it violates the uniform block bound).

Crucial distinction: increasing **cylinder modulus** is not increasing **least positive representative**. A sequence of nested cylinders can contain one fixed positive integer forever despite rapidly growing moduli. The remaining survivor-exclusion conjecture asks whether a fixed integer can realize an indefinitely non-descending, non-target itinerary. This theorem significantly narrows the arithmetic geometry but does not discharge that conjecture.

## GFG-08 — First-level abstraction obstruction (exact finite structural result)

For Q=m all 60 abstract graphs have one SCC. The graphs for unit-multiplier rules are complete; explicit SCC checks handle small nonunit rules. For each of IDs 1–59 there is a unit-multiplier residue with a_r>m, hence a self-loop with slope >1. Ordinary Collatz has a two-cycle 0→1→0 with product (1/2)*3=3/2. Therefore every first-level graph contains a positive-slope-product obstruction to the sufficient uniform-contraction condition of GFG-05. This does not refute actual convergence. Refinement must preserve exact arithmetic path constraints, and any remaining spurious cycles must not be treated as true integer cycles.

## GFG-09 — Finite cycle exclusion (bounded result)

Cycle detection on the induced graph 1..100,000 (no edge closure at boundary) found exactly the designated cycle for each of 60 maps, all fully contained in the interval. This excludes competing cycles wholly contained in that interval only. It neither bounds the diameter of every true cycle nor excludes an escaping orbit. See gfgcf_evidence.json, produced independently of the earlier seed-entry memoization audit.

## GFG-10 — Shared open conjecture: Arithmetic-Compatible Descent Cover

For each remaining map, construct an exhaustive family of exact residue cylinders with block endpoint either in C or strictly smaller than the seed. For any word with A<D, the exact inequality (D-A)x>B implies strict descent; on its cylinder a finite lower threshold suffices. Words with A≥D and positive offset generally require extension or a different rank. Split cylinders and retain exact modular constraints plus lower bounds; an infinite branch may survive. Define S_L={x>0: no target entry and no strict descent through time L} for x outside C. The minima of nested S_L tend to infinity (empty set treated as infinity) iff eventual descent-or-entry holds for every x, via stabilization in a finite initial segment. Proving the minima diverge is the shared arithmetic exclusion task, not something that graph contraction alone discharges.

A complementary cycle research route is to enumerate cyclic words, solve their unique fixed-point candidate and rule out every competing admissible word of arbitrary length. Bounded enumeration is evidence, not an unrestricted exclusion.

## Research roadmap / acceptance gates

- GFG-01/02/03/04: ordinary proofs, implemented graph infrastructure; review and formalize in Lean.
- GFG-05: proof of conditional certificate, exact rational verifier and negative controls; actual all-map certificates open.
- GFG-06: exact CRT path lifting, checked against independent simulations (including nonunit maps).
- GFG-07/07B: ordinary proof + all 60 finite periodic rigidity and uniform block deficit premise checks; independent review and Lean formalization pending.
- GFG-08: first-level obstruction on all 60, checked using independent reachability controls.
- GFG-09: finite bounded cycle census, not universal; independent audit and larger bounds optional.
- GFG-10: decisive open objective: sound complete descent cover or proof of least-survivor divergence.
- GFG-11: formalize general graph lemmas, CRT and valuation rigidity in Lean; reuse existing PR #32's trajectory and descent theorem. Require no sorry/custom axioms, version-pinned CI, axiom audit, and exact catalogue certificates before saying Lean-verified.
- GFG-12: catalogue-by-catalogue convergence proof only after either full descent cover or both unrestricted cycle exclusion and aperiodic escape exclusion.

## Reproduction

From experiments/ directory in the source packet (Python 3.10+, standard library):

    python3 -m unittest -v test_gfgcf.py
    python3 gfgcf.py --bound 100000 > /tmp/gfgcf_evidence.json
    cmp gfgcf_evidence.json /tmp/gfgcf_evidence.json

14 unit tests cover the exact graph edges, quotient SCCs, first-level obstruction, rational weighted potentials, exact path-lifting against direct trajectories, inverse trees, periodic fixed-point candidates, independent verification of finite prime premises and neutral/equality acyclicity, bounded cycle census and negative controls. The six million bounded vertices are scanned, not six million globally certified starting seeds. No universal convergence claim is made.

## References and provenance

- J. C. Lagarias (1985), *The 3x + 1 Problem and its Generalizations*, American Mathematical Monthly 92(1), 3–23. [DOI 10.1080/00029890.1985.11971528](https://doi.org/10.1080/00029890.1985.11971528).
- M. V. P. Garcia and F. A. Tal (1999), *A note on the generalized 3n + 1 problem*, Acta Arithmetica 90, 245–250. [DOI 10.4064/AA-90-3-245-250](https://doi.org/10.4064/AA-90-3-245-250).
- T. Tao (2019), *Almost all orbits of the Collatz map attain almost bounded values*, [arXiv:1909.03562](https://arxiv.org/abs/1909.03562). This concerns almost-all results and is not an unrestricted convergence proof.
- I. Manoharan, [Fifty-nine fractal cycle-entry conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) (catalogue inspiration; the reconstructed rules still require independent source verification).
- I. Manoharan, [Orbit growth, cycle certificates, and descent criteria for Collatz maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (previous correction and orbit-sparsity work).
- I. Manoharan, [Exact survivor trees, exceptional adic sets, and coupled dynamics](https://sci-layer.vercel.app/articles/collatz-fractal-atlas-survivor-entropy-coupling) (related finite survivor enumeration and moment certificates).
- [Public complete research snapshot](https://github.com/ilakkmanoharan/ilak-conjectures/tree/e5d6a29e0636e717550bd8b9ee49fd2f997c012c/research/gfgcf/2026-12-25): Python experiments, exact JSON evidence, Lean 4.19 sources, and recorded axiom reports. The draft [research archive PR #11](https://github.com/ilakkmanoharan/ilak-conjectures/pull/11) is not an upstream acceptance.

**Verification scope.** The source snapshot records 85 distinct formal axiom reports in verified code run 51738938590, including 60 finite catalogue premises and seven new pressure lemmas. The 85 declarations contain only standard Lean axioms or none; the actual real/analytic proofs, original catalogue reconstruction and full convergence conjectures are not kernel formalized. A prior draft failing CI was corrected, not counted. The full 34-test local suite passed before the final sparsity extension; the six critical-pressure tests subsequently passed with the extension. See the evidence files, pinned source and milestone register for exact details. The latest complete results supersede historical roadmap statements in the notes.

**AI disclosure.** This preprint was developed with AI-assisted drafting, mathematical exploration, implementation and testing under the author's direction. It has not been peer reviewed. Neither novelty nor universal Collatz convergence is claimed. The author should review and verify the mathematical arguments and all publication metadata independently.


**Final archive CI:** [run 51739369172](https://github.com/ilakkmanoharan/FractalDynamicsAtlas/actions/runs/51739369172) passed the proof and reproducibility jobs at commit `b8ca9824b95a9c7c8a15c232e9d89838e4ff59fa`. The analytic real inequalities remain ordinary mathematical proofs rather than Lean theorems.
