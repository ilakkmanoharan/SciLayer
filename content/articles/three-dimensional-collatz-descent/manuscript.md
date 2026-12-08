# Three Dimensional Geometry and Collatz Descent

Ilakkuvaselvi Manoharan
Independent Researcher · ORCID 0009-0008-8073-5416
December 7, 2026

## Abstract

Can the repeated structure of the backward Collatz graph explain why every positive starting value should reach the same loop? We formulate this idea using a geometric representation of the Collatz map and prove that an everywhere-defined integer rank with eventual decrease would imply convergence. We show that unrestricted geometric representations and unrestricted ranks leave the full conjecture intact. Two elementary obstructions rule out fixed residue labels for recognizing inverse branches at arbitrary depth and a uniform time window for strict descent. These results specify what a three-dimensional approach must establish.

## 1 The Collatz map and its inverse branches

For a positive integer n, let T(n) = n/2 if n is even and T(n) = 3n + 1 if n is odd. Write Tᵏ(n) for the result after k steps, with T⁰(n) = n. The Collatz conjecture asserts that every positive n has some k ≥ 0 with Tᵏ(n) = 1 [1]. The values after the first visit to 1 repeat the cycle 1 → 4 → 2 → 1. On the full set of integers, 0 is fixed and −1 lies in a separate two-cycle.

**Proposition 1.** The predecessors of a positive integer m are 2m and, exactly when m ≡ 4 (mod 6), (m − 1)/3.

Proof. The even branch gives the unique even predecessor 2m. Writing an odd predecessor as 2j + 1 gives 3(2j + 1) + 1 = 6j + 4. Conversely, every positive m congruent to 4 modulo 6 gives a positive odd integer (m − 1)/3.

Starting from 1, draw arrows to predecessors and omit the arrow from 4 back to 1. Each vertex reached by this process has a unique forward path to its first visit to 1. Conversely, such a path reverses to a path from the root. Thus the backward tree contains exactly the positive integers whose orbits reach 1. For 3 ∤ m, the even vertices on the doubling ray alternate between residues 2 and 4 modulo 6. This is one exact source of the tree’s repeated branching.

## 2 A criterion for geometric descent

A faithful representation in three dimensions consists of an injective map e from the positive integers into R³ and an update F on the image of e satisfying F(e(n)) = e(T(n)). Induction gives Fᵏ(e(n)) = e(Tᵏ(n)) for every k ≥ 0. A rank is a function R from the image of e to the nonnegative integers.

**Theorem 2.** Suppose that for every n > 1 there is some k ≥ 1 such that R(Fᵏ(e(n))) < R(e(n)). Then every positive Collatz orbit reaches 1.

Proof. If any positive orbit avoids 1, choose a start n of least rank among all such starts. Every later iterate of n also avoids 1. By the rank hypothesis some later iterate has smaller rank, contradicting minimality. Therefore every orbit visits 1 and then follows the stated cycle.

The open part is to construct the rank and prove its decrease from properties of the geometry. Indeed, if the conjecture holds, the first hitting time of 1 already gives a rank. For n > 1 this time decreases by exactly one at the next step. This proves that existence of an unrestricted rank is equivalent to the conjecture. Defining the rank by first hitting time assumes the very coverage that a geometric argument would need to establish.

Faithful representation alone imposes no convergence constraint. Every self-map S of the positive integers can be represented by e(n) = (n, 0, 0) and F(e(n)) = e(S(n)). For instance, S(n) = n + 1 gives an orbit that escapes along the axis. The same argument applies to any ambient dimension of at least one. A proof that uses three dimensions needs a specified geometric property that yields descent and a derivation that uses that property.

## 3 Limits of fixed local information

**Proposition 3.** For any fixed modulus M ≥ 1, a starting residue modulo M cannot determine how many times the inverse word consisting of two doublings followed by an odd-predecessor step can be legally repeated.

Proof. Consider the inverse word consisting of two doublings and an odd-predecessor step. Its map is B(m) = (4m − 1)/3, defined exactly when m ≡ 1 (mod 3), and B(m) − 1 = 4(m − 1)/3. Write M = 3ʳd with 3 ∤ d. The integers x = 1 + 2d·3ʳ and y = 1 + 2d·3ʳ⁺¹ agree modulo M. Both admit r applications of B, since at each earlier stage the difference from 1 is divisible by 3. At stage r the differences from 1 are 2d·4ʳ and 6d·4ʳ. Only the second is divisible by 3, so only the orbit of y admits one more application.

## 4 Strict descent has no uniform time bound

**Proposition 4.** For each integer r ≥ 2, the first 2r standard steps from n = 2ʳ − 1 remain at or above n.

Proof. Pair each odd update with the immediately following halving. After j such pairs, for 0 ≤ j ≤ r, the value is 3ʲ·2ʳ⁻ʲ − 1. For j < r the value is odd. The paired rule (3x + 1)/2 gives the formula at j + 1, and the resulting value exceeds the preceding value because x is positive. The intermediate standard iterate is twice the value at the end of its pair, so it also exceeds the starting value.

Consequently, strict numerical descent cannot be proved by checking a single fixed number of iterates uniformly for every positive starting value. This obstruction concerns numerical descent. A geometric rank may decrease during a segment on which the integer values increase.

## 5 The geometric research question

**Open question.** Can one define a faithful three-dimensional representation of all positive Collatz states and an integer rank from an explicit geometric construction, then use exact inverse-branch relations to prove eventual rank decrease from every state above 1?

A construction should specify the coordinates, the update and the geometric quantity that defines the rank for every positive integer. It should derive the decrease from identities or estimates available before convergence is known. If three dimensions are claimed to be essential to the proof, the argument should identify the geometric step that uses them. Propositions 3 and 4 motivate retaining variable-depth arithmetic information and allowing a descent time that depends on the state.

The conjecture also has a precise failure criterion. A positive orbit avoiding 1 either repeats a value and enters a different cycle or consists of distinct positive integers and therefore eventually exceeds every fixed bound. The rank criterion excludes both by the same minimality argument. Proving the required rank decrease remains the open task.

## Acknowledgment

OpenAI Codex assisted in formalizing the geometric question, developing the arguments and drafting and formatting the manuscript.

## References

[1] Terence Tao. Almost all orbits of the Collatz map attain almost bounded values. Forum of Mathematics, Pi 10 (2022), e12. <https://arxiv.org/abs/1909.03562>

[2] Left to Solve. Collatz conjecture.
<https://lefttosolve.com/p/CollatzConjecture.collatz_conjecture>

[3] Ilakkuvaselvi Manoharan. The Backward Collatz Fractal and the Problem of Descent. SciLayer, version 4, 2026. <https://sci-layer.vercel.app/articles/backward-collatz-fractal-descent>
