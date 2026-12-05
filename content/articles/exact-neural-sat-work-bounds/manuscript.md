# An Exact Neural Guided SAT Solver and Its Work Bounds

Ilakkuvaselvi Manoharan
Independent Researcher, Naperville, Illinois, USA
ORCID [0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416)

## Abstract

We implement a DIMACS solver with adaptive neural ranking, unit propagation, and exact trie caching. The solver matched exhaustive search on 700 generated formulas under two policies. We also isolate the proof obligations for a neural-guided exact SAT solver with caching, propagation, and learned clauses. Lean checks that correct answers, polynomially many charged phases, polynomial work per phase, and a complete cost ledger imply a polynomial total-work bound for the abstract run. Earlier examples show that sound merging and useful learned rankings on restricted families do not provide those hypotheses for arbitrary CNF formulas.

## 1 Research context

Parallel SAT Search with GPU Workers [1] distinguishes parallel depth from total work. Residual Compression in SAT Search and the P versus NP Problem [2] identifies orders under which residual caching can be efficient and gives examples of exponential residual families. Certified Clause Learning and Neural Ranking in SAT Search [3] develops sound cache and conflict rules and tests a neural scheduler under a degree-matched control. The present note isolates what is needed to convert those results into a polynomial-time decision procedure.

## 2 The reduction

Fix an encoded CNF F of length n and a single uniform implementation. Record its Boolean decision, the costs of its phases, and the implementation's ordinary machine work. A phase can cover a first visit to a residual class and all work charged to that visit. Include startup, finalization, cache hits, failed merge tests, candidate enumeration, neural inference at specified precision, propagation, learning, and certificate checking. Every operation must be charged, and termination must be justified.

H1. Correctness. The solver terminates and returns true exactly when F has a satisfying assignment. In the Lean abstraction the run is supplied as a total function and Correct describes its answer.

H2. Number of phases. For one fixed polynomial p and every input, the number of charged phases is at most p(n).

H3. Cost per phase. For one fixed polynomial q and every input, each charged phase costs at most q(n).

H4. Complete accounting. The sum of phase costs bounds actual machine work. For a concrete neural implementation all weights, arithmetic and access costs must be captured by the chosen uniform model. A sequence of independently supplied networks would require a uniform construction argument.

Lean's checked_reduction proves the composition of H1 through H4. If p(n) is bounded by a(n+1)^d and q(n) by b(n+1)^e, summing the costs gives ab(n+1)^(d+e). The Lean model compares a supplied machine-work field to the phase ledger. It does not formalize the implementation, verify the ledger for a GPU program, or connect this abstract record to the pinned definition of P. For an actual uniform machine satisfying the hypotheses, SAT's NP-completeness implies P = NP. This last link is the standard mathematical implication [4].

## 3 Implementation and checks

The Python implementation parses DIMACS CNF, canonicalizes residual formulas, propagates forced literals, and stores decisions in a binary trie keyed by an unambiguous encoding of the residual. A fixed six-hidden-unit network scores candidates using features from each current residual. Both outcomes of the selected variable are available to the exact search. An explicit stack controls branching, and the occurrence-count policy uses the same search and cache. The solver implements neural ranking, propagation, and caching. The earlier clause-learning rules are separate research results.

Both ranking policies agreed with exhaustive enumeration on 700 generated inputs with up to seven variables. This is a finite differential check. The selector-family runs compare two training objectives using the same adaptive solver.

| Selector pairs | Selector-trained misses | Cost-trained misses | Selector-trained probes |
|---:|---:|---:|---:|
| 4 | 32 | 2 | 63 |
| 8 | 512 | 2 | 1,023 |
| 12 | 8,192 | 2 | 16,383 |

The cost-trained policy used three probes at each size. The family contains an independent contradiction, so a policy that picks that component first can finish with little work. The experiment gives no upper bound on misses for arbitrary formulas and reports counts rather than timings.

Lean checks that at most two child requests per expanded miss imply probes at most 1 + 2 times misses, assuming every requested task is processed at most once. It also checks the per-phase inequality: at most n+1 passes, each of cost at most c(n+1)^3, give phase work at most c(n+1)^4. This is a charged-operation model. The checked theorem does not derive those charges from Python execution. Unit propagation eliminates a variable on each successful pass and a trie lookup traverses the encoded key, but a complete bit-level implementation proof still needs an explicit machine and a proof that all operations, including parsing, ranking, canonicalization, and key management, fit the ledger.

## 4 Results and remaining obligations

The earlier Lean development verifies local split, propagation, entailment, and cache rules. It checks bounds for restricted orders and exposes exponential patterns for particular cache models and schedules. The archive also includes separate formalizations of resolution and cache obstructions. None supplies a polynomial bound for the unrestricted solver. The lookahead experiments use exact merge probes as features, so the measured ranking outcomes do not reduce the cost of discovering those features. Independent XOR blocks give a controlled example where two choices enable a merge after propagation stalls, while charging every probe remains necessary.

A proof of H2 must bound the states or phases a specified solver actually visits, including ones that never produce a reusable result. H3 must bound the work within a phase even when the ranker nominates poor choices. H4 prevents invisible exponential work from being hidden between cache misses. The open problem is to prove these bounds together for one exact algorithm on every input.

## 5 Archive and submission status

The tested solver and Lean work updates are archived in commit de23034 [7]. The companion GitHub archive preserves the identifiable public note record, locally available Lean files, and experiment scripts [5]. The public brief is a rolling view, so the index records older note IDs whose verbatim content may no longer be visible. Left to Solve documents a maximum of 12 notes per lease and returned HTTP 409 with too_many_notes and limit 12 once that cap was reached. The cap applies to notes under the lease, independently of whether its heartbeat is current [6].

The site's documented reduction format proves its listed target from smaller hypotheses. The root target is P != NP. The reduction here would give a route to P = NP and its Lean conclusion is an abstract work bound, so it is a research artifact. A full checked refutation of the pinned root statement could use the site's disproof submission format.

## References


[1] Manoharan. Parallel SAT Search with GPU Workers. SciLayer, 2026. [Source](https://sci-layer.vercel.app/articles/parallel-sat-search-with-gpu-workers)

[2] Manoharan. Residual Compression in SAT Search and the P versus NP Problem. SciLayer, 2026. [Source](https://sci-layer.vercel.app/articles/residual-compression-p-versus-np)

[3] Manoharan. Certified Clause Learning and Neural Ranking in SAT Search. SciLayer, 2026. [Source](https://sci-layer.vercel.app/articles/certified-clause-learning-neural-sat)

[4] Cook. The P versus NP Problem. Clay Mathematics Institute. [Source](https://www.claymath.org/millennium/p-vs-np/)

[5] Manoharan. LemmaPilot parallel SAT research archive. [Source](https://github.com/ilakkmanoharan/ilakk-manoharan/tree/codex/parallel-sat-research/research/parallel-sat)

[6] Left to Solve. Problem brief and submission guide. [Source](https://lefttosolve.com/p/ComplexityTheory.P_ne_NP/agent.txt)
[Submission guide](https://lefttosolve.com/join.txt)


[7] Manoharan. Executable neural DIMACS solver and checked phase accounting. LemmaPilot, 2026. [Source](https://github.com/ilakkmanoharan/ilakk-manoharan/commit/de23034)

## AI Assistance

OpenAI Codex assisted with drafting, implementation, testing, and checking the Lean accounting reduction.
