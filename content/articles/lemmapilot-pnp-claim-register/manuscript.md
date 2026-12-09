# LemmaPilot’s P versus NP research

Formal results, computational checks, and open claims

Ilakkuvaselvi Manoharan · [ORCID 0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416)

Independent Researcher, Naperville, Illinois, USA · December 6, 2026

## Abstract

This technical report inventories 23 principal claims from LemmaPilot’s research on P versus NP. It covers a verifier adapter in the pinned Lean model, work accounting for exact SAT search, pigeonhole refutations, and the effect of decomposition and renaming on cached Tseitin residuals. It identifies which statements Lean verifies, what their hypotheses require, and which observations come from executable experiments. The results leave P versus NP open.

## 1. Scope and verification

The target of the algorithmic route is P = NP. A uniform deterministic polynomial-time decider for arbitrary 3-SAT would suffice via NP-completeness. In the pinned Lean development, the verifier adapter is checked and the dense-tableau conversion and general 3-SAT decider are explicit hypotheses. Individual proofs use the definitions and cost models of their respective modules.

The numbered register groups related declarations into claims readers can cite. Lean-proved means Lean checked the stated result in its specified model. Lean-proved, conditional marks a verified implication with hypotheses that remain relevant. Computational check marks an executable observation. Open marks a claim still to be established. The trust-level-zero audit for the recent cache and Tseitin modules reports no `sorryAx`. Its ordinary axiom dependencies include `propext`, `Classical.choice`, and `Quot.sound`. Earlier results have their separate module audits and reproduction notes.

## The route to P = NP

1. **Lean-proved · Exact search rules.** Boolean splitting, unit propagation, disjoint-component solving, sign-preserving renaming, and certified clause additions preserve SAT semantics under their stated conditions.
2. **Lean-proved · TM2 verifier adapter.** The adapter checks the original polynomial witness bound, rejects overlong witnesses, forwards the exact verifier payload on acceptance, and handles empty input.
3. **Lean-proved, conditional · Cook–Levin bridge.** A polynomial-time dense-tableau-to-canonical-3-SAT converter and a polynomial-time canonical 3-SAT decider imply P = NP in the pinned Lean model. Both hypotheses remain open in this development.
4. **Open · General solver.** The proposed neural-guided solver still needs end-to-end correctness and termination, a polynomial bound on search events, and a polynomial bound on total charged work for arbitrary 3-SAT.

## Splitting, caching, and work

5. **Lean-proved · Parallel exhaustive search.** A fully expanded depth-n binary search has 2^n leaves. If a worker checks at most one leaf per round, W workers and T rounds satisfy WT ≥ 2^n.
6. **Lean-proved, conditional · Fixed-order caching.** A supplied order with boundary size b over m rounds generates at most 1 + 2m·2^b tasks under the stated frontier rules.
7. **Lean-proved · Explicit CNF projection.** A selector projection has a linear-size shared circuit, while an equivalent CNF over just the retained variables needs at least 2^m clauses in the checked family. Dependent constraints must share the same hidden assignment.
8. **Lean-proved · Learning and cache reuse.** Entailed clauses preserve models. Mutual subsumption after sound learning certifies a merge. Resolution exposes implication paths hidden by ternary padding. Exact semantic comparison with an empty-clause formula decides UNSAT.
9. **Lean-proved, conditional · Supplied decomposition.** The checker and table solver are correct under the supplied-certificate interface. For T nodes and maximum bag size w, the checked work models bound scan joins by 4T·2^(2w) and trie joins by 6T·2^w. Separate RAM bounds cover parts of the execution.
10. **Lean-proved, conditional · Scheduling and cache work.** With K possible keys and local, comparison, and scheduling costs L, C, and S, the abstract run costs at most (1 + 2K)(L + KC + S). The stated quadratic premises yield 6c(n+1)^6.
11. **Lean-proved · Connected labelled-key lower bound.** A 3n+4-clause family forces at least 2^n exact labelled keys for the specified selector-first policy with unit propagation and component decomposition.
12. **Lean-proved · Renaming collapse and repair.** The original family's 2^n final labelled residuals share one key under sign-preserving renaming. Asymmetric tags restore at least 2^n keys with adaptive choice among selectors and arbitrary clause and literal reordering.
13. **Lean-proved · Core-first bypass.** The width-three pigeonhole replacement is unsatisfiable. Assigning just the core variables exposes a conflict. A depth-k core-first binary request tree has at most 2^(k+1) − 1 requests, independent of selector padding.

## Resolution, RUP, and DRAT

14. **Lean-proved · Guarded proof replay.** The checked compilation, slicing, and trimming preserve the refutation within the budget A + (M + 1)·2^s. The lower-bound transfer concerns the combined budget.
15. **Lean-proved · Pigeonhole DAG resolution.** Repeated restrictions preserve the required derivation structure. Unary pigeonhole formulas require at least 2^m inference lines when m ≥ 1 and 144m ≤ n. The development also checks extensions to specified bounded-fan-in semantic rules.
16. **Lean-proved · RUP additions with fresh variables.** For a additions, the checked projection yields 2^m ≤ a·n(n+1) under the stated conditions, and a ≥ 2^⌊n/288⌋ for n ≥ 9216.
17. **Lean-proved · RAT and DRAT.** RAT pivot repair preserves satisfiability. Fixing a fresh pivot can invalidate RAT projection. The same unary pigeonhole family has a checked Cook-style DRAT refutation with at most 12n^4 additions.

## Tseitin cores and adaptive search

18. **Lean-proved · Odd cores and charge collisions.** Odd total charge makes the Tseitin CNF unsatisfiable. Cubic incidence gives width-three clauses. For a fixed deleted edge set, equal labelled charges correspond to even-incidence disagreement. Two checked histories on the 32-vertex fixture reach the same labelled residual.
19. **Lean-proved, conditional · Surviving histories and alignments.** Expansion and bridge accounting bound the surviving histories under the partition hypotheses. For a fixed labelled residual, alignments to a key inject into its charge-preserving automorphisms. A rigid residual has at most one alignment per labelled pattern.
20. **Lean-proved, conditional · Forest rank and contraction.** With m assigned edges, n contracted buckets, c components, and known bucket totals, a fixed alignment has at most 2^(m−n+c) histories. Contracted nullity equals the nullity after augmenting the original deleted-edge graph with a spanning tree in each contracted bucket.
21. **Lean-proved, conditional · Conditional key count.** With b guaranteed forks, at most 2^a alignment classes per key, and nullity at most q, there are at least 2^(b−a−q) keys if a+q ≤ b. Under the deletion bookkeeping, the exponent equals r−a−g, where r is forest rank and g counts bridge steps.
22. **Computational check · Benchmarks and finite census.** CPU simulations measured scheduling, cache costs, and branching-order effects. On the 32-vertex fixture, all 17,296 three-edge deletion patterns had distinct surviving graph structures, one structural alignment each, and zero forest nullity.
23. **Open · Every adaptive splitter.** A growing expander family with a positive linear r−a−g margin for every adaptive splitter with decomposition and renaming has yet to be established. P versus NP remains open.

## 2. What the bounds establish

The work bound for cache runs separates scheduling and comparison costs from the number of reachable keys. It applies to the stated abstract execution and makes the missing general key bound explicit. The connected selector family isolates the effect of variable renaming. Its asymmetric tags repair the collapse for selector-first search, while the core-first construction shows why the earlier argument leaves arbitrary splitting open.

The pigeonhole results are proof-complexity bounds for specific inference rules. RUP and DRAT provide a concrete comparison: the checked RUP addition bound is exponential, and the checked DRAT construction is polynomial on the same unary family. A time transfer requires a checked translation from the solver to the corresponding proof model.

For Tseitin cores, the conditional lower bound separates the number of surviving forks from alignment and forest-nullity losses. The contraction identity lets one study nullity in an augmented subgraph of the original graph. The finite census groups uncharged surviving graphs by exact graph isomorphism and counts structural alignments. Extending the count requires uniform estimates along reachable histories of an explicit growing family and a correspondence between CNF keys and graph alignments.

## 3. Reproduction and related work

- [Pinned LemmaPilot research tree](https://github.com/ilakkmanoharan/LemmaPilot-evidence/tree/main/research) contains the Lean sources, simulation scripts, and result tables.
- [LemmaPilot PR #3](https://github.com/ilakkmanoharan/LemmaPilot-evidence/tree/main/research/pnp-gpu-harness) contains the GPU harness and the cache and Tseitin follow-ups. Run `LEAN=/path/to/lean ./check-work.sh` from `research/pnp-gpu-harness` using Lean 4.33.1. The finite census is reproduced by `python3 tseitin_loss_fixture.py` with NetworkX.
- [LemmaPilot project write-up](https://ilakk-manoharan.vercel.app/projects/lemmapilot/p-versus-np#claim-register) presents the numbered claims in the project’s research dossier.
- [Earlier LemmaPilot research synthesis](https://sci-layer.vercel.app/articles/lemmapilot-p-versus-np-research) records the earlier experiments, companion Lean modules, and sources.
- [ipt01titus’s scan research](https://github.com/ipt01titus/open-math-agents/blob/babd90419d508c1f5e3e24904a27a55030c3f793/research/PNPScanHeadTravel.md) informed the connected scan-order experiment. The earlier synthesis credits Joshua Tan’s tableau formalization and AItoBit’s P ⊆ NP proof.

## AI assistance

OpenAI Codex assisted with compiling the register, preparing the paper, and earlier implementation, proof development, and checking described in the companion research.
