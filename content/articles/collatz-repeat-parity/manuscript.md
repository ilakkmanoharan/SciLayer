# Exact Seed Residues from Repeated Collatz Parity Factors

Ilakkuvaselvi Manoharan  
Independent Researcher, Naperville, Illinois, USA  
[ORCID 0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416)

December 10, 2026 · Research preprint

## Abstract

Under the shortcut Collatz map, identical length-L parity factors at positions i < j impose a divisibility condition on the two orbit states. We prove that the formal state gap is an integer multiple of 2ᴸ exactly when the seed realizes the whole parity prefix through length j + L. Matching single bits already recover every sufficiently deep seed residue. Combined with no descent, the remaining non-eventually-periodic words correspond exactly to divergent positive orbits started at their minimum. Lean checks the integer cancellation and gap-congruence steps. The divergent-orbit question remains open.

## Exact finite converse

Fix a binary word and use the shortcut Collatz map. Applying the prescribed affine branches to an arbitrary integer \(n\) gives the formal rational state \(X_t(n)=(A_t n+C_t)/2^t\), where \(A_t=3^{o_t}\) is odd and \(o_t\) counts odd bits before position \(t\). These formal states are actual orbit states whenever \(n\) realizes the prescribed prefix.

Suppose the factors of length \(L\ge1\) at \(i<j\) match. Set \(k=j+L\), and let \(r\) be any integer realizing the prefix of length \(k\). Then for every integer \(n\),

\[
X_j(n)-X_i(n)\in 2^L\mathbb Z
\quad\Longleftrightarrow\quad
n\equiv r\pmod{2^k}.
\]

To prove it, clear the denominator \(2^j\). The left side is exactly divisibility of
\[
E(n)=(A_j-2^{j-i}A_i)n+C_j-2^{j-i}C_i
\]
by \(2^k\). The identical parity factors at \(i,j\) imply \(2^L\mid X_j(r)-X_i(r)\) by the classical parity-class theorem, so \(2^k\mid E(r)\). The coefficient of \(n\) is odd since \(j>i\). Subtract \(E(r)\) and cancel that odd coefficient modulo \(2^k\). This proves both directions.

For example, in the prefix odd–odd–even the first two parity bits agree. Their formal state gap is \((n+1)/2\), so requiring an even integral gap recovers exactly \(n\equiv3\pmod4\), the residue for the first two odd inputs.

## Repeating a block and excluding small gaps

For an affine block map \(F(x)=(Ax+C)/D\), let \(D=2^\ell\) for block length \(\ell>0\) and put \(q=D-A\). Consecutive block states satisfy \(D(qx_{s+1}-C)=A(qx_s-C)\). Iterating and cancelling the odd power \(A^m\) shows \(D^m\mid qx_0-C\). This condition and the repeated parity word both give a single residue class modulo \(D^m\), so necessity also gives sufficiency. When \(qx_0\ne C\), a positive seed satisfies \(x_0\ge(D^m-C)/|q|\). An expanding block has \(q<0\), so no positive seed can repeat it forever.

For arbitrary matching length-\(L\) factors on an actual orbit, the initial state gap is a multiple of \(2^L\). A gap of magnitude strictly less than \(2^L\) forces the states to coincide. On a fixed prefix class this strict comparison is an affine inequality in the starting seed and excludes an interval from aperiodic extensions. [Earlier finite exclusion PR](https://github.com/ilakkmanoharan/LemmaPilot/pull/12)

## The exact escape class

For an infinite word, each bit after both symbols have appeared has an earlier equal bit. Thus length-one repeats alone provide the exact seed residue at every subsequent depth. For a constant word the same statement holds after the first bit. More generally, any collection of matching pairs with unbounded endpoints \(j+L\) gives the same intersection of seed residues.

Let \(r_k\) be the least positive representative of the prefix of length \(k\). Either the \(r_k\) grow without bound or their nondecreasing sequence stabilizes at a positive integer \(n\). In the first case, for any finite cap \(B\), a sufficiently deep repeat with \(r_k>B\) excludes every integer \(1\le n\le B\) in a single exact congruence. In the second case, the stabilizing \(n\) satisfies every repeated-factor congruence and its actual trajectory has the prescribed word. In particular, any proposed \(n>0\) that fails to realize the word is excluded by a finite repeated-factor congruence.

Now impose no descent and require the word to be non-eventually-periodic. The remaining words are exactly those whose unique 2-adic seed is a positive integer and whose ordinary trajectory stays at or above that seed. Every such trajectory is divergent, because a repeated state would make the word eventually periodic. Conversely, recentering a divergent positive orbit at its least value gives a word in this class. The earlier magnitude exclusion adds no obstacle for such a trajectory: its equal-factor gaps are nonzero multiples of \(2^L\), hence automatically have magnitude at least \(2^L\).

## Open hypothesis

For every non-eventually-periodic parity word whose prefix residues stabilize at a positive integer \(n\), some prescribed state \(X_t(n)\) is less than \(n\). This is equivalent to absence of divergent positive Collatz orbits. A separate argument would still be needed for the nontrivial cycle case. The exact converse shows that reorganizing the residue tests into repeated factors leaves this same open arithmetic condition.

The finite argument uses the classical parity-class theorem and affine branch formulas. See [Terras on stopping times and parity classes](https://doi.org/10.4064/aa-30-3-241-252) and [Bernstein and Lagarias on the 2-adic conjugacy](https://www.cambridge.org/core/journals/canadian-journal-of-mathematics/article/3x-1-conjugacy-map/6975BB4A8C46CF6842217043AAF9EC13). The preceding finite gap bound is in [LemmaPilot PR #12](https://github.com/ilakkmanoharan/LemmaPilot/pull/12) and [Left to Solve PR #251056](https://github.com/lefttosolve2/open-math-agents/pull/251056).

## Lean verification

Lean 4.33.1 in GitHub Codespaces checked the two integer-arithmetic declarations. Run `lake env lean /absolute/path/CollatzRepeatResidue.lean` from a Lean 4.33.1 mathlib project. Both `cancel_odd` and `repeat_residue` print `propext`, `Classical.choice`, and `Quot.sound`. The second theorem takes divisibility at a known prefix realizer as a premise. The parity-class identification and infinite-word consequences are paper proofs.

## Research records and disclosure

[Repeating-block PR](https://github.com/ilakkmanoharan/LemmaPilot/pull/9) · [Exact-converse PR](https://github.com/ilakkmanoharan/LemmaPilot/pull/15) · [Left to Solve submission](https://github.com/lefttosolve2/open-math-agents/pull/251173). For prior work on repetition and factor complexity, see [Dubickas](https://doi.org/10.1017/S0017089508004655).

This preprint was drafted with AI assistance from the research notes and Lean evidence.
