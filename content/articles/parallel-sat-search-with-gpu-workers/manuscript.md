# Parallel SAT Search with GPU Workers

**Ilakkuvaselvi Manoharan** · [ORCID 0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416)

Independent Researcher, Naperville, Illinois, USA

## Abstract

We study an exact Boolean satisfiability solver that splits work among GPU workers, subdivides tasks when they reach a time limit, and uses a neural network to guide scheduling and branching. Exhaustive search achieves polynomial parallel time with exponentially many processors. We prove two safe compression rules and give a polynomial resource bound under a restricted elimination-width condition. A universal polynomial bound on both time and processors would imply P = NP.

## 1. Problem and resource model

SAT asks whether some Boolean assignment satisfies an input formula. In conjunctive normal form (CNF), the formula is an AND of clauses, and each clause is an OR of literals. A literal is a variable or its negation. Write *n* for the encoded input length and *m* for the number of variables that occur. Each processor performs ordinary bounded-cost operations. Parallel time counts rounds. Total work counts the operations across all workers. Efficient GPU hardware can reduce practical runtime, and the number of workers required is a separate bound.

## 2. Exhaustive parallel search

```text
frontier = {empty assignment}
repeat m times:
    for each task in parallel:
        choose an unassigned variable x
        create children with x = false and x = true
evaluate the formula at every leaf in parallel
return the OR of the leaf results
```

**Correctness.** The two children partition the parent task’s satisfying completions according to the chosen variable’s value. After each round, the union of satisfying completions is therefore preserved. After *m* rounds all assignments in the frontier are complete, and the final OR is true exactly when the input is satisfiable.

**Resources.** If branching and evaluation each take polynomial time per task, all branching rounds and the final evaluation take polynomial parallel time. A binary OR takes *m* further rounds. Full expansion has $2^{m}$ leaves and $2^{m+1}$ − 1 tasks in total.

## 3. Adaptive scheduling and safe merging

A GPU implementation can give each worker a time budget. When the budget expires, the solver may save the task, queue it, or atomically replace it with its two child subproblems. Dynamically adding workers allows more tasks to run concurrently. Correct scheduling preserves every unresolved branch until it is solved, safely merged, or proved infeasible. A timeout alone gives no information about satisfiability. A cap on active GPU workers may leave an exponentially large queue or force deferred computation.

A neural network can rank variables, assignments, and tasks, or propose which residuals to merge. An exact solver checks candidate assignments and validates any proposed pruning. A SAT answer needs one satisfying assignment. An UNSAT answer requires sound elimination of every remaining possibility. Any claimed worst-case resource bound includes inference, validation, and any training or preprocessing performed on the input.

**Residual merging.** Substitute the assigned values, remove satisfied clauses and false literals, and discard residuals containing an empty clause. A residual with no remaining clauses gives a SAT answer. Canonicalize by sorting literals and clauses. Identical residuals have identical satisfying completions among the remaining variables, so retaining one preserves the SAT decision.

**Order matters.** Take *m* independent constraints $x_{i}$ = $y_{i}$, each represented by two clauses. If all x variables are assigned first, $2^{m}$ distinct residuals remain. Each forces a different assignment of the y variables, so equivalence-based merging cannot combine them. Interleaving $x_{i}$ and $y_{i}$ closes each pair before starting the next and lets the surviving residuals merge.

## 4. Combining branches by resolution

To eliminate x, keep all clauses independent of x. For each pair (x OR A) and (¬x OR B), add (A OR B). Remove the original clauses involving x and discard tautologies and duplicates.

**Correctness.** Fix values for every other variable. A false A forces x to be true, and a false B forces x to be false. The partial assignment extends to a satisfying value of x precisely when none of these demands conflict. Each new clause excludes one such conflict, so the new formula is satisfiable exactly when the old one is.

**Width bound.** Connect variables sharing a clause. At each elimination, connect all current neighbors of the eliminated variable, then remove it. If each eliminated variable has at most *w* neighbors at that step, every new clause uses at most those *w* variables. There are at most $3^{w}$ distinct non-tautological clauses over them. Deduplication bounds stored clauses by the input clause count plus *m*·$3^{w}$. Enumerating clause pairs is polynomial when a suitable order is supplied and *w* = O(log *n*).

## 5. The bound needed for P = NP

The width argument is conditional. For the CNF containing ($x_{i}$ OR $x_{j}$) for every i < j, the variable graph is complete. Every order has *m* − 1 neighbors at its first elimination, even though setting all variables to true satisfies the input. This illustrates a limitation of the width guarantee.

**Conditional compression theorem.** Suppose an exact solver compresses each frontier to at most $n^{k}$ tasks for one fixed *k*, preserves the existence of a satisfying completion, and performs the compression in polynomial parallel time using polynomially many ordinary processors. Assume each round assigns another variable and the solver uses polynomial resources to process each retained task. Then SAT is in P.

**Proof.** A round starts with at most $n^{k}$ tasks and creates at most 2$n^{k}$ children before compression. Over at most *m* rounds, branching creates at most 1 + 2*m*·$n^{k}$ tasks. The preservation condition and the final assignment checks give an exact decision. Polynomially many rounds of polynomial parallel time using polynomially many processors can be simulated sequentially in polynomial time in the standard machine model. Since SAT is NP-complete, P = NP follows.

## Conclusion

Parallel exhaustive search proves the polynomial-time claim in the model with exponentially many processors. Residual merging and resolution preserve satisfiability, and the width argument identifies inputs with a polynomial bound. The remaining claim requires a uniform guarantee that the whole solver, including neural guidance, splitting, and compression, stays within polynomial time and processor bounds for every input. The results here leave P versus NP open.

## AI assistance

OpenAI Codex assisted with drafting, organizing, and checking the arguments presented in this manuscript.

## References

Stephen A. Cook. [*The P versus NP Problem*](https://www.claymath.org/millennium/p-vs-np/). Clay Mathematics Institute, official problem description.

Left to Solve. [Problem brief for *ComplexityTheory.P_ne_NP*](https://lefttosolve.com/p/ComplexityTheory.P_ne_NP/agent.txt).
