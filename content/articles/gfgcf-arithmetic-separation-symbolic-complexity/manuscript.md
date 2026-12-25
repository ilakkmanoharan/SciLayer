# Arithmetic Separation and Symbolic Complexity in Supercritical Residue-Affine Dynamics

Ilakkuvaselvi Manoharan · LemmaPilot / FractalDynamicsAtlas · 2026-12-25 (CT) · AI-assisted working research.

**Status:** new exact separation/growth certificates for all 60 reconstructed maps, ordinary proofs of repetition, complexity and pressure restrictions, and finite witness tests. The unrestricted aperiodic exclusion conjecture remains OPEN. Competing positive-integer cycles remain a separate obligation. No claim of novelty for classical parity cylinders or periodic rigidity; independent source and novelty review is required.

This is a distinct supplement to the concurrently developed GFG10PR7.md (square-admissibility, template defects and recurrent compression). It retains that work without replacing any of its files.

## Abstract

Uniform prime-block separation and maximum-product residue-graph estimates imply a strict separation/growth ratio exceeding 6/5 for all 60 reconstructed maps and the Collatz shortcut. We deduce lower bounds on itinerary factor complexity, exclude early squares and Sturmian-complexity injective orbits, and derive a symbolic entropy/pressure trade-off. An explicit exponentially supercritical parity word has compatible finite prefixes but no positive-integer realization. Five arithmetic lemmas and 61 exact rate inequalities are Lean kernel-checked; the general aperiodic and competing-cycle exclusions remain open.

## 1. Set-up and exact prime-block certificate

Write T(mq+r)=a_r q+b_r, a_r>0, m>=2, c_r=mb_r-a_r r. Let x_i=T^i(n) be a positive-integer orbit, r_i=x_i mod m, w_i(L)=(r_i,...,r_{i+L-1}), P_k=product_{i<k} a_{r_i}/m, and M(K)=max_{i<K}x_i. An aperiodic orbit is injective; for the R6 pressure statements one may start at its least positive state. Finite words have exact affine compositions T^L(x)=(A_w x+B_w)/m^L, with A_w=product a_r; this is valid only for states following that word.

For a prime p dividing m, e=v_p(m), define d_p(r)=e-v_p(a_r). Keep only primes with d_p(r)>=0 for all residues. For any integer residue path the existential edge r->s implies s=b_r mod gcd(a_r,m). On this finite overgraph, let d_{p,b} be the minimum total deficit over all length-b vertex words satisfying its edges. The outgoing DP recurrence is h_1(r)=d_p(r), h_{b+1}(r)=d_p(r)+min_{r->s}h_b(s). Every realized block has total at least min_r h_b(r). For each retained prime choose b_p<=64 maximizing the positive exact ratio d_p/b_p, where d_p=d_{p,b_p}>0. A prime with no positive certificate is omitted. Constant deficits use b_p=1 directly. Overgraph words need not lift to integers; they only make the minimum conservative.

Define

    Q_T(L)=product_p p^{d_p floor(L/b_p)},
    beta_T=sum_p (d_p/b_p) log p > 0,
    C_Q=product_p p^{-d_p}.

Then Q_T(L)>=C_Q exp(beta_T L) and the prime deficits of every realized length-L word prove that Q_T(L) divides the reduced denominator of A_w/m^L. In particular the product across different primes is legitimate, even when their block lengths differ. All 60 reconstructed maps and the Collatz shortcut have such exact certificates.

## 2. Arithmetic separation (R7-S1)

If integer states x,y follow the same word w of length L, subtraction cancels the affine offset:

    m^L (T^L(y)-T^L(x))=A_w(y-x).

The reduced denominator m^L/gcd(A_w,m^L) divides y-x by Euclid cancellation. Consequently

    w_i(L)=w_j(L) -> Q_T(L) | (x_j-x_i).

For an injective orbit and i!=j, Q_T(L)<=|x_j-x_i|. No probabilistic independence or conjectural distribution of the individual orbit is involved. The divided difference identity, not merely a count of residue classes, is the arithmetic input.

For classical shortcut Collatz (a_0=1,a_1=3,m=2), Q_T(L)=2^L. For every all-unit map Q_T(L)=m^L using all modulus primes with their full exponents; the analogous full residue cylinder in the shortcut is standard parity-vector arithmetic. See Lagarias, "The 3x+1 Problem and Its Generalizations", American Mathematical Monthly 92(1), 1985, pp. 3-23, DOI 10.1080/00029890.1985.11971528; and the 2-adic parity-vector treatment in Bernstein and Lagarias, "The 3x+1 conjugacy map", Canadian Journal of Mathematics 48 (1996), 1154-1169. The following uniform quantitative comparison is the new research step, not a claim to have discovered the parity cylinder.

## 3. Uniform upper growth rate (R7-S2)

Compute the maximum product U_b of the positive coefficient numerators on any length-b word in the same residue overgraph by the max-product DP. Choose b<=64 minimizing the exact b-th-root rate U_b^(1/b)/m (cross integer powers; no floating-point choice). For a fully unit map this is simply max(a_r)/m. With R=U_b/m^b>1 for these 60 systems, every b-step map satisfies

    T^b(x)<=R*x+C_b

where C_b=C_+ sum_{j=0}^{b-1} A^j, C_+=max(0,max c_r/m), A=max(1,max a_r/m). This follows by repeatedly applying the affine formulas and bounding the positive offsets. Iterating the scalar affine upper recurrence at block boundaries, and treating the bounded remainder by the one-step upper bound, yields x_k<=C_n exp(g_T k), where g_T=(log R)/b>0 and C_n is finite, map- and seed-dependent. This is a deterministic upper bound, not a model of typical drift.

Let H=lcm(b,b_p for the retained primes), G=Q_T(H) and R_H=R^(H/b)=U/D in reduced form. The exact comparisons

    U^6 < G^5 D^6

are verified for all 60 reconstructed maps plus the shortcut. Hence beta_T/g_T>6/5 for every catalogue map. The worst displayed ratio from these certificates is about 1.2049768837 for Menger sponge. For ordinary Collatz a length-two upper block has R=3/2, since the odd residue must be followed by the even residue; its separation block is Q(2)=2. Thus the ordinary and shortcut clocks both have beta/g=log(2)/log(3/2).

Selected ratios (decimal displays only; the stored evidence consists of exact integers):

    Ordinary Collatz                       1.709511
    Shortcut Collatz                       1.709511
    Ternary seven-cycle                    3.818842
    Menger sponge                          1.204977
    Sierpinski hexagon                      1.208324
    Fibonacci-word curve                  34.610978
    Thue-Morse d=2                         6.212567
    Thue-Morse d=10                     7101.292301
    Deleted cells d=10                648725.063356

## 4. Early repetition obstruction at arbitrary pressure (R7-S3)

Let i<j and suppose the length-L future words agree. By positivity and injectivity,

    C_Q exp(beta_T L) <= |x_j-x_i| <= max(x_i,x_j) <= C_n exp(g_T j).

Therefore j >= (beta_T/g_T)L - (log(C_n/C_Q))/g_T. This holds for every L and all i<j. In particular, for any fixed alpha<beta_T/g_T, there can be no matches with j<=alpha L for arbitrarily large L. The uniform exact comparison permits alpha=6/5 for all 60 systems.

A square ww of length 2L beginning at i gives a matching pair i,i+L. Thus squares of arbitrarily long word lengths starting at i<=L/5 cannot occur in an injective orbit. This is a genuine exclusion of a class of supercritical nonperiodic words, irrespective of actual coefficient pressure. It is not a theorem saying arbitrary aperiodic words have such squares. A periodic integer orbit is exempt because the identical states can have zero gap.

More generally, if w of length ell is repeated r>=2 times beginning at s, starts s and s+ell have a common word w^(r-1). For the reduced denominator v of A_w/m^ell, exact composition gives v^(r-1) | (x_{s+ell}-x_s) (and the general Q_T((r-1)ell) also divides this gap). The inequality v^(r-1)<=C_n exp(g_T(s+ell)) is necessary for injectivity. A sequence of such repetitions with (r-1)log v-g_T(s+ell) unbounded above cannot be realized by a fixed positive-integer injective orbit. This directly applies to variable block sizes; no bounded search cutoff occurs in the theorem.

## 5. Factor-complexity lower bound and supercritical subfamilies (R7-S4)

Let p_w(L) be the number of different length-L factors of the entire future residue word. Taking the first p_w(L)+1 starting states, two length-L words agree by finite pigeonhole, so j<=p_w(L). Therefore

    p_w(L) >= (beta_T/g_T)L - O_n(1).

In particular liminf p_w(L)/L >= beta_T/g_T > 6/5. Any fixed positive integer realizing a word of complexity p_w(L)<=6L/5 along unbounded lengths is necessarily eventually periodic in its integer orbit. This excludes every Sturmian-complexity itinerary p_w(L)=L+1, even if it has positive exponential pressure. It does not exclude arbitrary high-complexity itineraries or establish that the given target cycle is unique.

Example: the binary Thue-Morse word is defined by t_0=0,t_{2j}=t_j,t_{2j+1}=1-t_j. For L=2^d its aligned length-L blocks are a fixed word or its complement. Each length-L factor lies within two such blocks; at most four ordered adjacent block pairs and L offsets give p_w(L)<=4L on dyadic lengths. A letterwise coding cannot increase this complexity. For every reconstructed Thue-Morse d=2,...,10 map the certificate has beta/g=log(m)/log(1+1/m)>4 (already 4>(5/4)^4 and the ratio increases with m). It follows that a hypothetical injective orbit in one of these maps cannot have residue itinerary equal to a letterwise image of the Thue-Morse word. The map being inspired by the fractal does NOT imply its orbit itinerary is Thue-Morse. The same theorem covers all sequences having the stated complexity bound, independent of their naming.

## 6. Quantitative packing and entropy-pressure dichotomy (R7-S5)

Among any finite collection of K distinct positive starts x_i let m_K=min x_i and M_K=max x_i. Starts sharing a word lie in one residue class modulo Q_T(L), so each class contributes at most 1+floor((M_K-m_K)/Q_T(L)). For a single orbit,

    K <= p_w(L) [1+floor((M_K-m_K)/Q_T(L))].

Thus if K>p_w(L), M_K-m_K>=Q_T(L). More precisely, the observed factor count among those K windows can replace the entire language count.

If p_w(L)<=C L^d, d>0, choose L=floor((K/(2C))^(1/d)) for all sufficiently large K. Then

    log M(K) >= c K^(1/d)-O(1)

for some c>0. Constant factor complexity is already incompatible with injectivity. By the R6 convergent affine correction x_k/(nP_k)->C(n)>0, the same stretched-exponential lower bound holds for log max_{j<K}P_j. Any polynomially complex itinerary with pressure log max_{j<K}P_j=o(K^(1/d)) is excluded; zero-entropy polynomially growing pressure is excluded as follows.

Let sigma=limsup_{k->infty} log P_k/log k, assumed finite. R6 implies sigma>=s_T>1 and M(K)=O_epsilon(K^(sigma+epsilon)) for every epsilon>0. Choose K=floor(exp((beta_T-epsilon)L/(sigma+epsilon))) with 0<epsilon<beta_T. Then eventually M(K)<Q_T(L), so all first K length-L words are distinct. Thus

    h_w:=lim_{L->infty} log p_w(L)/L >= beta_T/sigma.

The limit exists by submultiplicativity p_w(L+J)<=p_w(L)p_w(J) (Fekete's lemma). In particular if h_w=0 then sigma cannot be finite. This extends R4 beyond its fixed catalogue polynomial exponent: **no finite regular or irregular polynomial pressure exponent can occur with zero-entropy symbolic itinerary**. Conversely, positive entropy does not establish integer realizability.

There is a pressure-specific strengthening. Take L=bh along multiples of the R1 moment block b, and define p_bad(L) to count distinct length-L factors with P_L>=t^(qh) as in R1. For K just chosen, L=O(log K). The R2 deterministic window-balance inequality supplies at least theta K-O(log K) bad windows for a seed-relative survivor; because M(K)<Q_T(L) they are all distinct. Thus

    liminf_{h->infty} [log p_bad(bh)/(bh)] >= beta_T/sigma.

The first-N rate and R2/R6 premises come from the prior GFG10PR.md analytical arguments, not an assumption that the actual orbit has random independent residues. This theorem forces exponentially many distinct high-pressure factors in a polynomial-pressure escape scenario.

## 7. Explicit supercritical finite-prefix family rejected arithmetically (R7-S6)

In the Collatz shortcut, consider the nonperiodic binary word

    1^3 0 1^9 0 1^27 0 1^81 0 ...

Every finite prefix is realized by one residue class modulo 2^L. This follows by CRT lifting: at a prefix of length L the next two possible parities correspond to adding 2^L to the seed, since the coefficient numerator is odd. All coefficient products of prefixes are at least one: each expanding-run-plus-zero block multiplies pressure by (3/2)^ell/2>1, and within the run the factor increases. The offsets in the positive shortcut are nonnegative. Hence each finite prefix has infinitely many positive seeds n>2 staying at or above n and avoiding the target. There are O(log k) zeros up to time k, so the coefficient products of the infinite word tend to infinity exponentially, with log P_k/k->log(3/2).

Nevertheless there is no fixed positive integer realizing this infinite itinerary. At the start s_j=(3^(j+1)-3)/2+j of the run of length ell_j=3^(j+1), j>=0, the ell_j odd shortcut steps force 2^ell_j | (x_{s_j}+1), since x_{s_j+t}+1=(3/2)^t(x_{s_j}+1). On the other hand T(x)+1<=(3/2)(x+1) for every positive shortcut state, giving

    n+1 >= 2^ell_j (2/3)^s_j -> infinity.

The initial offset j=0 is harmless, and ell_j/s_j->2 while log_2(3/2)<1. This contradiction excludes the infinite word without any bounded seed search. It exhibits why prefix compatibility, positive-real feasibility and high pressure do not together establish full integer realizability. This example supports R7's intended direction, not a counterexample to R7.

## 8. Scope and next obligation

GFG-10P-R7 remains open. It must exclude every fixed positive integer with a realized infinite, non-eventually-periodic trajectory, including high-complexity and exponentially growing itineraries that escape these repetition bounds. The results are necessary restrictions: a survivor must have factor complexity at least (beta_T/g_T)L-O(1), avoid early matching words, and satisfy the R6 pressure and sparsity conditions. Nothing established here proves that every such itinerary is impossible. Nor does injective-orbit separation rule out an unrestricted competing cycle.

A next precise research obligation (R7-S7) is to derive a return/complexity constraint on fixed-positive-integer realizations that contradicts the separation lower bound, or prove a new arithmetic pressure bound on the remaining high-complexity class. In particular a theorem that every realized positive-integer word has liminf p_w(L)/L <= 6/5 would imply eventual periodicity for all 60 maps, but this is a new conjectural obligation, not an established property of symbolic dynamics. Aperiodic escape and competing-cycle exclusion cannot be interchanged.

## 9. Reproducibility and formal scope

Run from experiments:

    python3 gfg10pr7s.py > /tmp/gfg10pr7s.json
    cmp gfg10pr7s_evidence.json /tmp/gfg10pr7s.json
    python3 generate_gfg10pr7s_lean.py > /tmp/GFG10PR7SCatalogue.lean
    cmp ../formal/gfgcf/GFG10PR7SCatalogue.lean /tmp/GFG10PR7SCatalogue.lean
    python3 -m unittest -v test_gfg10pr7s.py

The eight new tests independently replay the prime-block and max-product DPs in reverse direction, verify exact integer comparisons, exhaust shortcut words through length 8, check the packing bound using finite starters, repeated-block divisibility, explicit sparse-zero witnesses, and a no-deficit control. Exact affine denominator and CRT divisibility checks cover six seeds at six lengths for 61 clocks (2196 checks). Those finite observations are not an inductive proof of all itinerary statements; the proof is given in Sections 1-7.

The Lean files GFG10PR7S.lean and GFG10PR7SCatalogue.lean formalize five generic exact same-affine-block denominator/divisibility/gap/ordered-spacing facts and 61 exact numerical rate comparisons. The [pinned CI run](https://github.com/ilakkmanoharan/FractalDynamicsAtlas/actions/runs/51745567531) succeeded on commit 11276daae5f70f0fbf2f26079a78a94ee4e99123. The five generic declarations use only standard propext and Quot.sound; the 61 numerical comparisons have no axiom dependencies. All 48 combined regression tests and evidence comparisons passed. The graph DP correctness proofs, symbolic complexity, infinite pressure/logarithm/entropy and catalogue source reconstruction remain ordinary mathematics, not kernel-verified. No custom axiom, sorry, admit or native_decide is introduced.


## Research provenance and selected references

- [Pinned reproducibility archive](https://github.com/ilakkmanoharan/ilak-conjectures/tree/f3c98b84552368f3960169be1918971382dd1f39/research/gfgcf/2026-12-25/r7-symbolic-separation).
- [Related R7 preprint: Repeating Cylinders, Template Defects, and Orbit Compression](https://sci-layer.vercel.app/articles/gfgcf-supercritical-pressure-repetition-and-sparsity).
- [Earlier R1–R6 critical-pressure and orbit-sparsity research](https://sci-layer.vercel.app/articles/gfgcf-critical-pressure-and-orbit-sparsity).
- J. C. Lagarias, *The 3x+1 problem and its generalizations*, American Mathematical Monthly 92 (1985), 3–23.
- D. J. Bernstein and J. C. Lagarias, *The 3x+1 conjugacy map*, Canadian Journal of Mathematics 48 (1996), 1154–1169.

AI-assisted working preprint, not peer reviewed. Independent check of novelty, catalogue provenance and analytical proofs is required.