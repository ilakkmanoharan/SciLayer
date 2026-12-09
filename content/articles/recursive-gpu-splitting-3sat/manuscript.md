# Recursive GPU splitting for 3-SAT

Ilakkuvaselvi Manoharan · [ORCID 0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416)

A simulation and Lean research note · December 5, 2026

## The condition that would establish P = NP

A single, uniform, deterministic algorithm must decide satisfiability on **every** 3-CNF formula in time polynomial in its encoded length, including unsatisfiable inputs. A satisfying assignment can be checked by inspecting the clauses. A guarantee that solving has exactly the same time cost as checking would be stronger than P = NP requires. The decisive property is polynomial worst-case solving time.

A parallel harness could establish the same conclusion if a uniform sequential simulator could run it in polynomial time. For example, polynomially many bounded-cost workers, polynomially many rounds, and polynomial scheduling, memory, data movement, and aggregation overhead would suffice. The proof has to account for those resources even if each worker only solves a tiny subproblem. There is no proved general bound of this kind for the proposed harness.

## Harness and fixture

A worker receives a partial assignment. It may split on an unassigned variable and schedule both children, reject a branch whose partial assignment falsifies a complete clause, or check a full candidate. The conjunction of all eight three-literal clauses on variables 0, 1, and 2 is unsatisfiable, since every assignment falsifies one of those clauses. Padding adds one clause (x_i OR x_0 OR x_1) for each i ≥ 3, so that every variable appears in a genuine 3-CNF clause. Lean checks unsatisfiability and the total of n+5 clauses.

The simulator processes one frontier at a time and schedules at most W tasks per round. A task is one split, prune, or leaf check. The one-task cost is an idealized unit. It includes no claim about measured GPU latency or transfer time. The simulator executes on a CPU and enumerates actual tasks. Its rounds measure this specific batch scheduler. The peak frontier is the largest number of tasks ready at once.

Three policies separate scheduling from search reduction. Leaf-only defers checks until the entire assignment is set. Padding-first prunes falsified clauses but branches on the padding variables first. Core-first uses the same pruning rule and branches on the three core variables first. The fixture deliberately makes the core visible to illustrate the potential value of a good split, while providing no algorithm for discovering such a split on arbitrary inputs.

## Simulation results

For n=16 and 21 clauses:

| Policy | Tasks | Leaf checks | Peak frontier | Rounds with 8 workers | Rounds with 256 workers |
| --- | ---: | ---: | ---: | ---: | ---: |
| Leaf-only | 131071 | 65536 | 65536 | 16386 | 519 |
| Padding-first with pruning | 114689 | 49154 | 49154 | 14339 | 456 |
| Core-first with pruning | 15 | 0 | 8 | 4 | 4 |

The eight core assignments are rejected in partial tasks, so core-first checks zero complete assignments in this run. Both full-assignment policies still return UNSAT. All 24 runs and exact counts are in results.csv. In the leaf-only policy, 65,536 simultaneous leaf checkers could check all 16-bit candidates in one leaf round after task creation. The full harness still needs to create, dispatch, and collect their work. Unlimited workers do not turn an exponential task count into a polynomial one.

## Lean-checked statements and limits

The research note imports the existing SatBoundary proofs for binary splits and complete assignments. GpuHarness.paddedUnsat and GpuHarness.paddedClauseCount establish the fixture properties. GpuHarness.suppliedPolicyLeafCount verifies that every fully expanded depth-n binary policy has exactly 2^n leaves, even when the choice adapts to its state. GpuHarness.leafCapacity verifies W·T ≥ 2^n from the capacity premise that all those leaves are checked and each worker can check at most one leaf per round. GpuHarness.oneRoundRequiresExponentialWorkers gives the one-round specialization.

The resource theorem concerns full expansion and explicit checks. Pruning, merging, a stronger decision algorithm, or a representation that replaces the explicit leaves changes its premises. The core-first result is an executable example of such a change. The checker does not verify the entire Python simulation or a GPU implementation. P versus NP remains open.

## Memoization and scheduling work on harder fixtures

The follow-up compares fixed and maximum-occurrence splitting on three width-at-most-three pigeonhole instances and three seeded random formulas. It separately charges task scheduling, simplification, ranking, exact key encoding, and linear-scan or binary-trie cache operations. On the 93-clause six-pigeons/five-holes instance, occurrence-first splitting without memoization uses 599 requests and 484,013 work units. Both memoized runs use 389 requests and 47 hits. The linear scan costs 11,166,105 units, and the trie costs 779,428. These are abstract work units from the serialized simulator.

Lean proves that the work plus scheduling for its abstract binary cache-run model is at most (1 + 2K)(L + KC + S), where K is the size of the key pool and L, C, and S bound local work, one comparison, and per-request scheduling. If K ≤ (n+1)² and L+S and C are bounded by c(n+1)², total work is at most 6c(n+1)⁶. The size and unit-cost premises remain to be proved for a general solver. An implementation that expands children concurrently must also coordinate in-flight misses to justify one expansion per key.

## Reproduction

See [LemmaPilot PR #3](https://github.com/ilakkmanoharan/LemmaPilot-evidence/tree/main/research/pnp-gpu-harness) for the memoization simulation and proofs. Run `python3 simulate.py` and compare its CSV with results.csv. Run `LEAN=/path/to/lean ./check.sh` with Lean 4.33.1. The check uses trust level zero and audits the imported boundary module and this note for sorryAx.

## References and submission scope

- [Clay Mathematics Institute problem statement](https://www.claymath.org/millennium/p-vs-np/).
- [Left to Solve exact target](https://lefttosolve.com/p/ComplexityTheory.P_ne_NP).
- [LemmaPilot Cook–Levin research and checked verifier adapter](https://sci-layer.vercel.app/articles/lemmapilot-p-versus-np-research).
- [Conjectures.io submission workflow](https://conjectures.io/how-it-works) checks an exact listed conjecture. This note does not resolve a listed bounty.
- [Prize Problem Ledger entry PPL 091](https://prizeproblems.org/problems/091/) lists the Clay rules and is a reward catalogue. The official target remains open.
