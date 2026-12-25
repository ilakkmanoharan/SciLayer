# Arithmetic Lifting, Symbolic Entropy, and the Positive-Seed Obstruction in Collatz-Type Dynamics

Ilakkuvaselvi Manoharan · LemmaPilot / FractalDynamicsAtlas · 2026-12-25 (CT). AI-assisted working research; not peer reviewed.

**Status.** Partial theorem and obstruction to a proof strategy, not a proof of GFG-10P-R7 or Collatz. Exact catalogue certificates for 46 of 60 reconstructed maps and the shortcut clock. The generic nested-cylinder equivalence applies to all maps with separation moduli tending to infinity. The 14 nonunit catalogue maps require separate symbolic-measure constructions. Novelty and source provenance require independent review.

## Abstract

The proposed subword-complexity ceiling is equivalent to eventual periodicity for positive-integer orbits under the previously certified strict separation rate. We express the exact fixed-integer lifting problem as stabilization of an increasing canonical digit staircase. For unit-coefficient residue-affine maps, every word has a unique compatible residue class modulo the corresponding power of the branch modulus. We construct a positive-measure family of full-factor-complexity words with exponential pressure, cofinal positive finite-prefix survivor witnesses, and no long early repetitions, for which the least positive prefix representative grows exponentially almost surely. The divergence result follows from an information bound; the countable set of actual positive-integer seeds is exceptional and is not ruled out merely by a measure-zero argument. An explicit computable shortcut word also has full complexity and supercritical pressure, but cannot correspond to a fixed positive seed. These results isolate the missing pointwise arithmetic obligation.

## 1. The ceiling is equivalent to eventual periodicity

For an orbit x_k=T^k(n), let w be its residue itinerary and p_w(L) the number of distinct length-L factors. The earlier R7-S theorem shows for every injective positive orbit

    p_w(L) >= (beta_T/g_T)L - C_n,   beta_T/g_T > 6/5.

If an orbit is not injective, equality at two times implies eventual periodicity by determinism. For any ultimately periodic itinerary with preperiod a and period b there are at most a+b different L-factors (the factor starts before a, or at one of b phases). Thus

    liminf p_w(L)/L <= 6/5  iff  the positive-integer orbit is eventually periodic,

for each of the 60 maps subject to the certified hypotheses. The forward implication follows from separation and the reverse from bounded complexity. This is a reformulation of aperiodic escape exclusion, not an independent weaker theorem. Unrestricted competing cycles are still a separate obligation. The classical Morse-Hedlund lower bound for non-ultimately-periodic words is L+1; it does not provide the required upper bound.

## 2. Exact nested-cylinder staircase

For any map of the form T(mq+r)=a_r q+b_r, exact finite-word lifting gives either an empty class or a single class r_L mod H_L. Assume all prefixes are compatible. Because cylinders are nested, H_L divides H_(L+1), and there is a unique integer digit d_L in [0,H_(L+1)/H_L) such that

    r_(L+1)=r_L+d_L H_L,    0 <= r_L < H_L.

The canonical representatives r_L are nondecreasing. Let u_L be the least positive representative: r_L if positive, H_L otherwise. Then u_L is also nondecreasing by nesting. If H_L tends to infinity (as supplied by R7-S separation), a common positive-integer seed exists iff u_L is bounded, iff u_L eventually stabilizes. Indeed, a common seed bounds u_L; a bounded nondecreasing integer sequence stabilizes; the eventual constant belongs to every nested cylinder. For nonzero r_L this is equivalent to having only finitely many nonzero digits. The all-zero canonical sequence instead has u_L=H_L and gives no positive seed.

For a unit map (gcd(a_r,m)=1 for each r), every word is compatible and H_L=m^L. Write T^L(x)=(A_L x+B_L)/m^L on its length-L word, and y_L=T^L(r_L), using the extension to integer 0 if necessary. For the next required symbol s,

    d_L = (s-y_L) A_L^(-1) mod m,
    r_(L+1)=r_L+d_L m^L.

The endpoint from r_L+d_L m^L at time L is y_L+A_L d_L, so this unique digit enforces the new residue. Induction proves the exact bijection between length-L words and residues modulo m^L; it is the familiar parity-vector conjugacy for the shortcut. In particular a fixed positive n has r_L=n for all m^L>n. The missing universal assertion is that any full word with positive pressure and high complexity forces infinitely many nonzero lift digits (or an independent contradiction); one cannot infer this from a finite cylinder computation.

## 3. Information-to-seed-growth theorem (arbitrary prefix measures)

Let mu be any probability measure on infinite compatible words, and let [w|L] denote a length-L cylinder. Assume that for mu-almost every word

    liminf (-log mu([w|L]))/L >= h > 0.

For any 0<epsilon<h/2, there are at most floor(exp((h-2epsilon)L)) different words of length L that admit a positive seed at most exp((h-2epsilon)L), since each such seed determines a unique word. Intersect this event with the condition that its cylinder mass is at most exp(-(h-epsilon)L). Its probability is at most exp(-epsilon L), summable over L. By the first Borel-Cantelli lemma, almost surely there are only finitely many such intersections. The assumed information lower bound makes the mass condition eventual. Let epsilon decrease to zero along a countable sequence. Hence

    liminf log(u_L)/L >= h   almost surely.

This argument needs no independence between lengths. It does not say every individual word obeys the information hypothesis, and it cannot exclude a fixed seed from a measure-zero exceptional set.

## 4. Full-complexity supercritical candidate family (unit maps)

Let m>=2 and all numerators be units modulo m, with a_*=max a_r >=m+1. Choose the expanding symbol * with probability 1-eps, distribute eps uniformly over the other m-1 symbols, and set eps=1/(2m^2). Every symbol has positive probability. Let P_k=product_{i<k}(a_{w_i}/m).

The mean logarithmic pressure mu obeys the rational lower bound (using log(1+1/m)>=1/(m+1) and log m<=m-1)

    mu >= (1-eps)/(m+1)-eps(m-1) = 1/[2(m+1)] > 0.

The strong law gives log(P_k)/k -> mu. The same law applied to -log of the symbol probability gives the information hypothesis in Section 3 with Shannon entropy h=-sum p_r log p_r>0. Every finite word occurs infinitely often almost surely: test disjoint blocks of that fixed length, which are independent with positive success probability, then intersect the countably many events. Therefore p_w(L)=m^L for every L, not merely superlinear.

There is also an early-repetition bound. Put q=max p_r<1. For i<j, the probability of equality of the two length-L words is <=q^L even when they overlap: reveal the letters in increasing order; each of the L letters at j,...,j+L-1 must equal a previously revealed letter. Among starts below N the union bound costs at most N^2 q^L. Taking L=ceil(C log N), C>3/(-log q), makes the sum over N finite. Almost surely all sufficiently large N have no pair of matching length-L words with starts below N. In particular the eventual matching length is O(log j). This is much stronger than the previous linear early-repetition necessary condition, but does not imply integer realizability.

We can also require positive finite-prefix descent margins on a positive-measure subfamily. By positive drift the logarithmic partial sums of an iid tail have finite infimum almost surely. Choose B>0 such that their infimum is >=-B with positive probability. Prepend a fixed number t of expanding symbols, with t log(a_*/m)>B+log(1+delta) for delta>0 small enough that a_*/m>=1+delta. This finite cylinder has positive probability and the independent tail event has positive probability. Thus P_k>=1+delta for all k>=1 on the resulting event. All almost-sure properties above continue to hold on it.

Write the affine offsets c_r=b_r-a_r r/m, so any realized prefix satisfies x_k=P_k(n+sum_{i<k} c_(w_i)/P_(i+1)). On a word with exponential P_k the sum of absolute terms K=sum_{i>=0}|c_(w_i)|/P_(i+1) converges. For n>(1+delta)K/delta every realized prefix state x_k>n, uniformly over all k within that prefix. Taking n>max C also avoids the designated cycle. Each finite cylinder contains arbitrarily large such positive seeds, even though almost surely u_L grows exponentially and no *one* positive seed realizes the entire word.

Consequently full factor complexity, exponential pressure, compatible prefixes, arbitrarily large finite survivor witnesses, and logarithmic matching lengths can coexist. None of these words is asserted to be an actual infinite positive-integer orbit. In fact their least seed divergence proves almost-sure nonrealizability. The 46 unit maps and shortcut meet the exact premises. The other 14 reconstructed maps are not included in this iid full-shift assertion.

## 5. A computable full-complexity shortcut control

For stage k>=1, let s be the total current length. Append 2s+k+3 ones. Then enumerate every binary word of length k in lexicographic order, prefixing each by 3k ones. Repeat forever. This is computable and contains every binary word, so p_w(L)=2^L. Every prefix contains at least 3/4 ones: within a 3k-one buffer plus at most k additional letters the ratio is at least 3/4, and the long initial runs only increase it. Therefore P_N=3^ones/2^N >= exp(N[(3/4)log 3-log 2]) with positive exponent. Every finite prefix has cofinally many positive seeds strictly above the target cycle and never below their seed because shortcut offsets are nonnegative.

At a stage start s the run length ell=2s+k+3 forces 2^ell | (x_s+1), whereas x_s+1<=(3/2)^s(n+1). Thus n+1>=2^(2s+k+3)(2/3)^s tends to infinity. No fixed positive integer realizes this computable word. This control violates early-repetition bounds; Section 4 provides a different family that satisfies them. The example exposes why computability of the word and high factor complexity do not contradict one another; computation from a fixed seed does not itself provide a subword-complexity upper bound.

## 6. Remaining obligation and limitations

A fixed positive seed's itinerary is a computable word with an eventually zero canonical lift digit sequence. The positive-measure argument is not a universal exclusion: the countably many positive-integer itineraries have zero mass under a full-support iid measure, regardless of whether their orbits converge. A useful next objective is an arithmetic certificate forcing infinitely many nonzero canonical lift digits for every hypothetical realized high-complexity supercritical itinerary, without merely assuming genericity. An equivalent form is that bounded least positive prefix representatives imply eventual orbit periodicity. In the unit case the exact digit equation isolates the necessary obstruction; in nonunit cases use nested cylinder moduli H_L. No universal convergence or cycle uniqueness theorem, independence of a fixed orbit's residues, or novelty of the classical conjugacy is claimed.

## 7. Reproducibility and formal scope

The Python implementation gfg10pr7s7.py and eight tests independently replay the lift formula against the generalized CRT engine, exhaust all binary words to length 8 and all short words of small unit maps, check fixed-seed stabilization and nonunit controls, exact rational drift lower bounds, and deterministic rich prefixes. There are 3,666 finite lift checks across the 46 unit maps and shortcut. Run python3 gfg10pr7s7.py and compare the JSON, then python3 -m unittest -v test_gfg10pr7s7.py. The accompanying GFG10PR7S7.lean file formalizes five finite arithmetic and order-theoretic lemmas concerning lift digits and stabilization. The five supporting declarations passed kernel CI (only propext, Quot.sound and Classical.choice); both CI jobs succeeded, including 62 combined regression tests and exact evidence replay. Infinite measure/entropy, probabilistic existence, catalogue reconstruction and full arithmetic exclusion are ordinary mathematics, not fully Lean-formalized.

## References and provenance

- D. J. Bernstein and J. C. Lagarias, The 3x+1 Conjugacy Map, Canadian Journal of Mathematics 48 (1996), 1154–1169, https://doi.org/10.4153/CJM-1996-060-x.
- M. Morse and G. A. Hedlund, Symbolic Dynamics II. Sturmian Trajectories, American Journal of Mathematics 62 (1940), 1–42, https://doi.org/10.2307/2371431.
- Prior R7-S separation theorem: https://sci-layer.vercel.app/articles/gfgcf-arithmetic-separation-symbolic-complexity.
- Catalogue source and prior exact certificates: FractalDynamicsAtlas research PR #40. All numerical results use the reconstructed catalogue and do not establish original-source equivalence.


## Verification and downloads

- [Verified source CI](https://github.com/ilakkmanoharan/FractalDynamicsAtlas/actions/runs/51790134459), code commit e193fa5b5b43d9c6d3ff34b1ae968b2d2fdc76a5.
- [Pinned public research archive](https://github.com/ilakkmanoharan/ilak-conjectures/tree/0cacb5e9dbaba8bb0f0855c581837f80c4119e13/research/gfgcf/2026-12-25/r7-s7-lift-staircase).
- [PDF manuscript](https://github.com/ilakkmanoharan/ilak-conjectures/blob/0cacb5e9dbaba8bb0f0855c581837f80c4119e13/research/gfgcf/2026-12-25/r7-s7-lift-staircase/publication/gfgcf-lift-staircase-symbolic-entropy/paper.pdf).
