# Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures

Ilakkuvaselvi Manoharan  
Independent Researcher, Naperville, Illinois, USA  
[ORCID 0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416)

December 12, 2026

## Abstract

We give 59 exact residue-affine maps on the positive integers and a designated positive cycle for each. The catalogue retains the 29 rules of an earlier preprint and adds 30 concrete rules, including two families whose growing branches come from fractal cell addresses or substitution words. Twenty-nine target cycles contain 1 and thirty omit it. We distinguish Lean proofs of finite cycle properties, exact-integer audits on bounded starting intervals, and exclusions of competing cycles through specified periods. A block-return argument proves cycle entry below $8^{18}-15$ for the Hilbert octant map. For the Vicsek cross, an expanding run followed by the first contracting branch still ends above its initial value. The Cantor endpoints rule contains the classical Dubickas–Mossinghoff $4/3$ termination problem. The 59 universal cycle-entry statements remain conjectural.

## 1. Scope and relationship to classical Collatz

On positive integers the classical update is $n/2$ for even $n$ and $3n+1$ for odd $n$. Its conjecture asserts that every seed reaches 1, after which the orbit repeats $1,4,2$. In a residue-affine generalization, choose $m\ge2$, write $n=mq+r$ with $0\le r<m$, and define

$$T(n)=a_rq+b_r.$$

For each catalogue entry the conjecture is $\forall n\ge1\ \exists k\ge0\quad T^k(n)\in C$, where $C=(c_0,\ldots,c_{\ell-1})$ is the listed cycle in forward order and $T(c_{\ell-1})=c_0$. When $1\in C$, universal entry is equivalent to universal hitting of 1. When $1\notin C$, every member of $C$ has a forward orbit omitting 1, so universal hitting of 1 is false for that rule. The open assertion concerns whether every other seed reaches the cycle.

Entries 1–29 retain the numbering and exact functions of the [earlier preprint](https://sci-layer.vercel.app/articles/twenty-nine-fractal-cycle-conjectures), which uses fractal constructions to motivate branch counts. Entries 30–59 complete the follow-up catalogue. These rules take coefficients from corner addresses, adjacency degrees, turn levels, or letters of substitution words. The earlier [six LemmaPilot experiments](https://ilakk-manoharan.vercel.app/projects/lemmapilot/collatz-conjecture#six-experimental-cycle-conjectures) are a separate comparison set. Each of the nine reported parameter values in each infinite family is counted once. The associated book, [*Collatz and the Shape of a Loop*](https://ilakk-manoharan.vercel.app/books/collatz-and-the-shape-of-a-loop.html), develops the geometric motivation and the distinction between visual patterns and descent proofs.

The arithmetic is in the generalized Syracuse tradition of [Matthews and Watts](https://doi.org/10.4064/aa-43-2-167-175). [Lagarias](https://arxiv.org/abs/2111.02635) surveys the classical problem and research on its dynamics. The distinctness claim here concerns the exact functions in the catalogue. Wider priority remains unestablished.

## 2. A common proof and verification framework

**Positive inputs and cycle certificates.** All listed multipliers are positive, $b_0=0$, and $b_r>0$ at every nonzero residue. For a positive multiple of $m$, the quotient is at least one. In other residues the offset alone is positive. Thus all maps preserve positive integers. Substitution verifies each directed edge of a designated cycle. Its entries are positive and pairwise distinct, so its length is its least period.

**Distinct exact functions.** For two descriptions with moduli $m$ and $m'$, put $M=\operatorname{lcm}(m,m')$. On every progression with step $M$ both updates are affine in the progression index. Agreement at $r$ and $r+M$ for $1\le r\le M$ would imply equality on all positive integers. The audit uses this finite criterion. A quick hand test is the slope at common multiples, $a_0/m$. The Vicsek cross has $3/5$ there, while the Vicsek corners and center has $10/9$. The Pascal rule shares $10/9$ at zero with the latter and differs at input 1.

**Affine itineraries.** Define $c_r=mb_r-ra_r$, so $T(n)=(a_rn+c_r)/m$ on residue $r$. A prescribed word has $T^j(n)=(A_jn+B_j)/D_j$ at each prefix, beginning at $(A_0,B_0,D_0)=(1,0,1)$. Appending $r$ produces

$$
(A_{j+1},B_{j+1},D_{j+1})=(a_rA_j,\ a_rB_j+c_rD_j,\ mD_j).
$$

The word is admissible exactly when $A_jn+B_j\equiv D_jr_j\pmod{mD_j}$ for every position $j$. By induction the congruences also certify integrality along the intermediate steps. A period of length $P$ must satisfy $(D_P-A_P)n=B_P$. If $D_P\ne A_P$, the candidate is unique and can be checked for positivity, integrality, and the specified residues. If the two slopes coincide, $B_P$ and admissibility determine whether the return is impossible or the affine expression is the identity on an admissible set.

When every $a_r$ is coprime to $m$, a word of length $k$ occupies exactly one residue class modulo $m^k$. To extend a class, advance its initial value by $m^k$. The $k$-th iterate shifts by $A_k$, which permutes residues modulo $m$. Induction gives the full refinement. The congruence test also applies to nonunit coefficients, which occur in the Hilbert octant rule.

**First descent.** Universal entry into $C$ is equivalent to the assertion that every positive seed outside $C$ has an iterate either in $C$ or strictly smaller than its starting value. For sufficiency, a least positive counterexample could neither enter $C$ nor descend to a smaller counterexample. For a fixed word of length $k$, the descent condition is $(A_k-D_k)n+B_k<0$.

## 3. The new constructions

### 3.1. Two families

**Deleted cells from the carpet to the sponge (34–42).** For $d\ge2$ let $m=3^d$, $h=(m-1)/2$, and let $H_d$ be the padded ternary addresses with at least two digits equal to 1. Set $T(n)=q$ at zero, $T(n)=(m+1)q+r+1$ on $H_d$, and $T(n)=q+h$ elsewhere. This uses the omitted cells of the [Sierpiński carpet and Menger sponge](https://www.lactamme.polytechnique.fr/descripteurs/CantorSet_SierpinskiCarpet_MengerSponge.01.Ang.html) for $d=2,3$. The center $h$ has address $11\cdots1$. The first address at least $h$ with at most one occurrence of 1 is $12\,00\cdots0$, or $5\cdot3^{d-2}$. Every intervening branch increments by one, and the endpoint returns to $h$. The cycle length is $(3^{d-2}+3)/2$. In particular the first two cases cycle through $4,5$ and $13,14,15$. The count of depth-$k$ all-growing classes is $\bigl(3^d-2^d-d2^{d-1}\bigr)^k$.

**Thue–Morse (43–51).** For $d\ge2$ let $m=2^d$, expand by $(m+1)q+r+1$ on addresses with odd binary digit sum, divide by $m$ at zero, and take $q+1$ at other addresses. The target is $1,2,3$ at every depth. Appending the complement of a mask gives the mask at twice the resolution. Half the addresses expand, so $(m/2)^k$ of the $m^k$ classes expand for their first $k$ steps. [Allouche and Shallit](https://cs.uwaterloo.ca/~shallit/Papers/ubiq15.pdf)

### 3.2. Four initial individual rules

**Hilbert octants (30).** In the pattern of earlier entry 13, use eight octants in place of four subsquares. Residue 1 uses $9q+3$, residue 0 uses $q$, and the other residues round up to $8(q+1)$. The target is $1,3,8$. [Haverkort on three-dimensional Hilbert traversals](https://arxiv.org/abs/1610.00155)

**Vicsek corners and center (31).** Write a $3\times3$ address as $3i+j$. The four corners and center at $0,2,4,6,8$ receive slope $10/9$. The side-center cells use $q+1+i+j$. The six-cycle is $2,4,6,8,10,3$. [Vicsek geometry](https://ems.press/content/serial-article-files/47703)

**Cantor endpoints (32).** The retained ternary digits 0 and 2 use $\lceil4n/3\rceil$, and the middle digit uses $q+2$. The target is $3,4$. Universal entry would force every positive orbit to reach residue 1, settling the [Dubickas–Mossinghoff $4/3$ problem](https://doi.org/10.1090/S0025-5718-09-02211-X), where iteration stops at residue 1. The present rule supplies an update at that stop. In $\mathbb Z_3$ the indefinitely growing set is the attractor of the inverse maps $x\mapsto3x/4$ and $x\mapsto(3x-1)/4$. Each contracts the 3-adic distance by $1/3$ and their images are disjoint in residues 0 and 2. The dimension is $\log 2/\log 3$. The arithmetic question asks whether this set meets the positive ordinary integers.

**Binary Sierpiński triangle (33).** For the binary quadrant address $r=2i+j$, the removed quadrant $(1,1)$ is the expanding branch of slope $5/4$. The target $1,2,3,4$ follows from the offsets. On residue 3, $T(n)+1=5(n+1)/4$, so $4^k-1$ gives $k$ successive expanding steps for $k\ge2$. [Discrete Sierpiński patterns](https://arxiv.org/abs/0901.3189)

### 3.3. Carpets, words and folds (52–55)

**Bedford–McMullen carpet.** The retained cells of a two-column, three-row grid are the left column and the lower-right cell. Their addresses $r=x+2y$ are $\{0,1,2,4\}$. Take $\lceil7n/6\rceil$ there and $\lceil n/6\rceil$ elsewhere. The target is $1,2,3$. [Fraser](https://arxiv.org/abs/2008.10555)

**Pascal triangle modulo 3.** Write $r=3i+j$, let $p_r=\binom{i}{j}\bmod3$ with $\binom{i}{j}=0$ for $j>i$, and set $a_r=1+9p_r$. At zero set $b_r=0$. Elsewhere use $b_r=3$ when $p_r=0$ and $b_r=\lfloor a_rr/9\rfloor+1$ otherwise. The target is $3,4,5$. There are five branches of slope $10/9$ and one of slope $19/9$. Precisely $\binom{k}{j}5^{k-j}$ classes modulo $9^k$ have $k$ growing steps with $j$ visits to the steeper branch. On residue 7, $x=5n+1$ goes to $19x/9$. Taking $x=9^ku$, with $u=1$ for even $k$ and $u=4$ for odd $k$, produces a positive seed with $k$ successive steep steps. Lucas's theorem supplies the recursive Pascal pattern. [Meštrović](https://arxiv.org/abs/1409.3820)

**Fibonacci-word curve.** Repeated substitution $0\mapsto01,\ 1\mapsto0$ gives the word $0100101001001$. Grow on the $1$ positions by $14q+r+1$, use $q$ at zero and $q+1$ elsewhere. The target is $1,2$. [Ramírez, Rubiano and de Castro](https://arxiv.org/abs/1212.1368)

**Paperfolding dragon.** Indexing the first 15 paperfolding turns from 1 gives expanding positions $\{1,2,4,5,8,9,10,13\}$. They use $17q+r+1$, the zero branch uses $q$, and the others use $q+8$. The target is $8,9,10,11$. [Paperfolding sequence](https://oeis.org/A014577) · [Dragon curve](https://mathworld.wolfram.com/DragonCurve.html)

The growing branches of the Bedford–McMullen, Fibonacci-word and paperfolding maps use $\lceil(m+1)n/m\rceil$. Eventual exit from their growing addresses fits the restricted approximate-multiplication framework of Dubickas and Mossinghoff. Universal entry for the completed maps further concerns the behavior following exit.

### 3.4. Adjacency, substitution and turns (56–59)

**Vicsek cross adjacency.** Put address 2 at the center and the other addresses on the arms. The edge-sharing graph gives $a_r=1+2\deg(r)$, hence 9 at the center and 3 on the arms. Use $b_0=0$ and $b_r=\max(2,\lceil a_rr/5\rceil)$ elsewhere. The target is $2,4,3$. [Lau, Luo and Rao, Figure 1](https://arxiv.org/pdf/1206.4826#page=13)

**Tribonacci–Rauzy.** The substitution $0\mapsto01,\ 1\mapsto02,\ 2\mapsto0$ gives $0102010$. At address $r$ set $a_r=1+7w_r$, where $w_r$ is the letter there. Use $b_0=0$, $b_r=3$ for other zero letters, and $b_r=\lceil a_rr/7\rceil$ elsewhere. The target is $1,2,3,7$. The two nonzero letters give slopes $8/7$ and $15/7$. [Messaoudi](https://jtnb.centre-mersenne.org/articles/10.5802/jtnb.223/)

**Sierpiński tetrahedron.** Normalize the vertices to $0,e_1,e_2,e_3$. The half-size copies occupy binary cube addresses $0,1,2,4$. For an address with $h$ ones, choose coefficient 1 when $h\le1$, and $1+8(h-1)$ when $h\ge2$. Use $b_0=0$, offset 3 on other retained addresses, and $\lfloor a_rr/8\rfloor+1$ on omitted addresses. The target is $3,4$. [Tsuiki](https://www.i.h.kyoto-u.ac.jp/users/tsuiki/icube/fractal/S-fractal-e.html)

**Koch turns at two scales.** In the second-stage Koch polygon, the earlier $-120^\circ$ turn is at junction 8 and the new $-120^\circ$ turns are at $2,6,10,14$. Take $h_8=2$ and $h_r=1$ at the four new turns. These addresses use $(1+16h_r)q+h_rr+1$. Use $q$ at zero and $q+8$ elsewhere. The target is $8,17,9$. [Koch construction](https://mathworld.wolfram.com/KochSnowflake.html)

## 4. Two exact block arguments

### 4.1. A proved initial basin for Hilbert octants

Let $x=n+15=8^ku$, where $8\nmid u$, and let $s=u\bmod8$, so $1\le s\le7$. While $8\mid x$ the residue is 1 and the shifted state is multiplied by $9/8$. After $k$ such steps the shifted value is $9^ku$, congruent to $s$ modulo 8. For $s=7$ the unshifted value is divisible by 8. Otherwise it rounds up by $7-s$. The subsequent division gives the common shifted return

$$x'=\frac{9^ku+112-s}{8}.$$

For $k=0$ the unshifted return is $q$ or $q+1$, and it decreases every seed outside the target. For $k=1$, positivity gives $u\ge2$. The value $u=2$ corresponds to the cycle member 1. If $u\ge3$ then $55u>112-s$, so the block descends. For $k=2$, $8^3-9^2=431>111$. For $3\le k\le17$, the inequality $2\cdot9^{17}<15\cdot8^{17}$ gives $8^{k+1}-9^k>8^k/2\ge256>111$. Thus every seed outside the target with $k\le17$ descends at the block return.

For $1\le n<8^{18}-15$ one has $k<18$. Strong induction proves entry into $1,3,8$ for the entire interval. At $n=8^{18}-15$ the first block instead grows, since $9^{18}>8^{19}$. Exact computation separately finds cycle entry from that boundary seed after 55 ordinary steps.

### 4.2. The first Vicsek cross block increases

Use $x=2n+1$. The center branch, equivalent to $5\mid x$, updates it by $x\mapsto9x/5$. A positive shifted value therefore has a finite initial center run whose length is its 5-adic valuation. On every other residue the shifted update is $(3x+2c_r+2)/5$ with $c_r\ge0$. After $k\ge1$ center visits and the next contracting branch, the shifted ratio exceeds $(3/5)(9/5)^k\ge27/25$. Every such block ends above its starting value. First descent from the center has to use later branches. The start $(5^k-1)/2$ gives $k$ center visits. For Tribonacci–Rauzy, $2T(n)+1=15(2n+1)/7$ on residue 3 gives $k$ steep steps from $(7^k-1)/2$.

## 5. What the computations exclude

**Seed interval.** The exact-integer audit records one million starts per rule. It traces a seed to the listed cycle or to a previously verified tail and computes the distance by reversing the newly visited path. A repeat outside the target or halted calculation is a failure. The maximum first-entry time over that interval is reported with the smallest seed achieving it.

**Competing periods.** The cutoffs for the original 29 come from the cited source audits. In the follow-up computations the initial basin forces every competing cycle state to be at least $N=1{,}000{,}001$. With nonnegative offsets $c_r$ and unit multipliers, the product of affine slopes on a positive cycle is strictly below one. For $n\ge N$, $T(n)/n\le(a_rN+c_r)/(mN)$. First restrict the eligible counts of branch coefficients by the slope product, then bound the product of those step ratios. An upper bound below one excludes that period. The three-slope method was used for Pascal, Tribonacci–Rauzy, the tetrahedron and Koch. For Hilbert octants the corresponding comparison uses the block recurrence and the larger analytic lower bound on a competing state. The reported cutoffs are inclusive. They stop at the first inconclusive comparison or the chosen cap.

Longer competing cycles and nonperiodic orbits remain open in the universal problems. A single positive seed that never reaches its designated cycle would refute the corresponding conjecture.

## 6. Lean formalization and reproduction

The accompanying module **Fractal59.lean** was checked in GitHub Codespaces with **Lean 4.33.1**, commit **819816b2e0a3bf405af45ae5c7af2491d8f5bee6**. Its definitions conjecture01 through conjecture59 encode the universal targets. Two parameterized definitions express the corresponding family conjectures.

| Lean declaration in namespace Fractal59 | Scope |
|---|---|
| catalogue_size and catalogue_positive | The catalogue has 59 entries and each update preserves positive integers. |
| catalogue_cycleCertificate and catalogue_leastPeriod | All listed cycles have positive, distinct states, the specified iteration order, and the displayed least periods. |
| rule30_certificate through rule59_certificate | Individual cycle certificates for all 30 follow-up rules. |
| catalogue_exact_distinct | Any two rules in the catalogue differ at a positive input. |
| catalogue_containsOne_count and catalogue_omitsOne_count | The exact counts are 29 and 30, respectively. |
| catalogue_omitsOne_nonhitter | A rule whose designated cycle omits 1 has a positive seed that never hits 1. |
| vicsekCross_growth_then_contract | An initial expanding center run followed by a contracting branch ends strictly above its positive starting seed. |

The finite catalogue certificates use Lean's native decision procedure with a compiler-generated axiom and the logical dependencies reported in the bundled axiom file. In particular, the 30 named individual cycle certificates report propext, Quot.sound, and catalogue_cycle_check._native.native_decide.ax_1_1. The Vicsek theorem reports propext and Quot.sound. The finite Hilbert basin proof above is a paper derivation. No universal-cycle-entry axiom is assumed.

The archive includes the exact coefficients, ordered cycles, per-rule audit results, the checker, Lean source and kernel axiom report. Reproduce in a Codespace with the recorded toolchain. The universal statements are definitions of the conjectures. The million-start audit is an exact Python calculation recorded separately from the Lean declarations. A Left to Solve proposal requests registration of a conjecture. Checker acceptance and proof status are separate.

## Author credit and AI assistance

Ilakkuvaselvi Manoharan directed the research and release and authored the earlier 29-rule catalogue. OpenAI Codex assisted with proposing the follow-up rules, conducting source checks, writing the manuscript, and implementing the computational and Lean checks. This release discloses the substantial AI contribution. Finite computations, paper proofs, and verified Lean declarations have the scopes stated above.

## Appendix A. The numbered catalogue

The coefficient arrays start at residue zero. Each listed sequence is in forward order and closes back to its first term. The preceding rule definitions generate the longer family sequences. The machine-readable catalogue ships the full arrays and full cycles for every concrete entry.

### 01. Ternary seven-cycle

Modulus 3. Target cycle has least period 7 and omits 1.

- Multipliers $a$ = (1, 4, 4)
- Offsets $b$ = (0, 4, 3)
- Ordered cycle (4, 8, 11, 15, 5, 7, 12)
- Latest entry in the sampled interval took 278 steps from 919,758.
- Source audit excludes competing cycles through ordinary period 12.
- [Left to Solve proposal](https://github.com/lefttosolve2/open-math-agents/pull/241198)

### 02. Sierpiński triangle

Modulus 3. Target cycle has least period 3 and omits 1.

- Multipliers $a$ = (1, 4, 1)
- Offsets $b$ = (0, 4, 3)
- Ordered cycle (4, 8, 5)
- Latest entry in the sampled interval took 47 steps from 610,165.
- Source audit excludes competing cycles through ordinary period 6.
- [Left to Solve proposal](https://github.com/lefttosolve2/open-math-agents/pull/241598)

### 03. Koch curve

Modulus 4. Target cycle has least period 3 and omits 1.

- Multipliers $a$ = (1, 1, 7, 5)
- Offsets $b$ = (0, 3, 4, 7)
- Ordered cycle (3, 7, 12)
- Latest entry in the sampled interval took 120 steps from 912,634.
- Source audit excludes competing cycles through ordinary period 6.
- [Left to Solve proposal](https://github.com/lefttosolve2/open-math-agents/pull/241599)

### 04. Cantor dust

Modulus 4. Target cycle has least period 9 and contains 1.

- Multipliers $a$ = (1, 1, 5, 5)
- Offsets $b$ = (0, 2, 6, 8)
- Ordered cycle (1, 2, 6, 11, 18, 26, 36, 9, 4)
- Latest entry in the sampled interval took 66 steps from 633,755.
- Source audit excludes competing cycles through ordinary period 6.
- [Left to Solve proposal](https://github.com/lefttosolve2/open-math-agents/pull/241600)

### 05. Vicsek fractal

Modulus 5. Target cycle has least period 13 and contains 1.

- Multipliers $a$ = (1, 7, 8, 9, 1)
- Offsets $b$ = (0, 6, 9, 8, 5)
- Ordered cycle (1, 6, 13, 26, 41, 62, 105, 21, 34, 11, 20, 4, 5)
- Latest entry in the sampled interval took 159 steps from 982,716.
- Source audit excludes competing cycles through ordinary period 6.
- [Left to Solve proposal](https://github.com/lefttosolve2/open-math-agents/pull/241601)

### 06. Hexaflake

Modulus 7. Target cycle has least period 5 and contains 1.

- Multipliers $a$ = (1, 11, 1, 2, 8, 8, 5)
- Offsets $b$ = (0, 2, 6, 5, 12, 6, 9)
- Ordered cycle (1, 2, 6, 9, 7)
- Latest entry in the sampled interval took 64 steps from 960,453.
- Source audit excludes competing cycles through ordinary period 6.
- [Left to Solve proposal](https://github.com/lefttosolve2/open-math-agents/pull/241603)

### 07. Sierpiński carpet

Modulus 8. Target cycle has least period 5 and contains 1.

- Multipliers $a$ = (1, 3, 1, 1, 11, 9, 5, 5)
- Offsets $b$ = (0, 7, 5, 7, 6, 6, 8, 5)
- Ordered cycle (1, 7, 5, 6, 8)
- Latest entry in the sampled interval took 39 steps from 698,204.
- Source audit excludes competing cycles through ordinary period 6.
- [Left to Solve proposal](https://github.com/lefttosolve2/open-math-agents/pull/241604)

### 08. Three-of-four Cantor product

Modulus 9. Target cycle has least period 10 and omits 1.

- Multipliers $a$ = (1, 2, 17, 2, 7, 10, 11, 16, 1)
- Offsets $b$ = (0, 3, 5, 6, 9, 7, 13, 14, 5)
- Ordered cycle (5, 7, 14, 17, 6, 13, 16, 30, 12, 8)
- Latest entry in the sampled interval took 75 steps from 956,383.
- Source audit excludes competing cycles through ordinary period 6.
- [Left to Solve proposal](https://github.com/lefttosolve2/open-math-agents/pull/241606)

### 09. Pentaflake

Modulus 6. Target cycle has least period 5 and contains 1.

- Multipliers $a$ = (1, 4, 7, 2, 3, 7)
- Offsets $b$ = (0, 16, 5, 8, 3, 10)
- Ordered cycle (1, 16, 9, 10, 6)
- Latest entry in the sampled interval took 48 steps from 632,822.
- Source audit excludes competing cycles through ordinary period 4.
- [Left to Solve proposal](https://github.com/lefttosolve2/open-math-agents/pull/241983)

### 10. Gosper curve

Modulus 7. Target cycle has least period 7 and omits 1.

- Multipliers $a$ = (1, 2, 2, 1, 10, 5, 13)
- Offsets $b$ = (0, 15, 15, 14, 19, 12, 1)
- Ordered cycle (2, 15, 19, 22, 21, 3, 14)
- Latest entry in the sampled interval took 50 steps from 381,128.
- Source audit excludes competing cycles through ordinary period 4.
- [Left to Solve proposal](https://github.com/lefttosolve2/open-math-agents/pull/241984)

### 11. Menger sponge

Modulus 20. Target cycle has least period 6 and omits 1.

- Multipliers $a$ = (1, 9, 31, 13, 32, 39, 6, 13, 7, 23, 1, 6, 16, 7, 39, 15, 3, 8, 7, 15)
- Offsets $b$ = (0, 18, 14, 8, 26, 33, 54, 53, 43, 10, 52, 13, 6, 58, 8, 46, 48, 37, 25, 21)
- Ordered cycle (46, 66, 72, 54, 86, 78)
- Latest entry in the sampled interval took 60 steps from 829,163.
- Source audit excludes competing cycles through ordinary period 4.
- [Left to Solve proposal](https://github.com/lefttosolve2/open-math-agents/pull/241985)

### 12. Terdragon

Modulus 3. Target cycle has least period 4 and contains 1.

- Multipliers $a$ = (1, 4, 3)
- Offsets $b$ = (0, 6, 3)
- Ordered cycle (1, 6, 2, 3)
- Latest entry in the sampled interval took 58 steps from 949,669.
- Source audit excludes competing cycles through ordinary period 6.
- [Left to Solve proposal](https://github.com/lefttosolve2/open-math-agents/pull/242554)

### 13. Hilbert curve

Modulus 4. Target cycle has least period 3 and contains 1.

- Multipliers $a$ = (1, 5, 4, 4)
- Offsets $b$ = (0, 3, 4, 4)
- Ordered cycle (1, 3, 4)
- Latest entry in the sampled interval took 40 steps from 397,305.
- Source audit excludes competing cycles through ordinary period 6.
- [Left to Solve proposal](https://github.com/lefttosolve2/open-math-agents/pull/242558)

### 14. Sierpiński pentagon

Modulus 5. Target cycle has least period 3 and omits 1.

- Multipliers $a$ = (1, 9, 3, 3, 1)
- Offsets $b$ = (0, 8, 7, 4, 9)
- Ordered cycle (2, 7, 10)
- Latest entry in the sampled interval took 52 steps from 706,836.
- Source audit excludes competing cycles through ordinary period 6.
- [Left to Solve proposal](https://github.com/lefttosolve2/open-math-agents/pull/242559)

### 15. Sierpiński hexagon

Modulus 6. Target cycle has least period 11 and omits 1.

- Multipliers $a$ = (1, 4, 2, 11, 1, 6)
- Offsets $b$ = (0, 8, 9, 4, 6, 1)
- Ordered cycle (2, 9, 15, 26, 17, 13, 16, 8, 11, 7, 12)
- Latest entry in the sampled interval took 38 steps from 667,701.
- Source audit excludes competing cycles through ordinary period 6.
- [Left to Solve proposal](https://github.com/lefttosolve2/open-math-agents/pull/242562)

### 16. Minkowski sausage

Modulus 8. Target cycle has least period 8 and contains 1.

- Multipliers $a$ = (1, 2, 1, 8, 1, 4, 3, 15)
- Offsets $b$ = (0, 4, 15, 2, 3, 10, 2, 3)
- Ordered cycle (1, 4, 3, 2, 15, 18, 17, 8)
- Latest entry in the sampled interval took 29 steps from 433,703.
- Source audit excludes competing cycles through ordinary period 6.
- [Left to Solve proposal](https://github.com/lefttosolve2/open-math-agents/pull/242564)

### 17. Two-by-five Cantor product

Modulus 10. Target cycle has least period 3 and omits 1.

- Multipliers $a$ = (1, 13, 10, 8, 4, 1, 6, 4, 8, 1)
- Offsets $b$ = (0, 17, 16, 1, 20, 9, 17, 12, 11, 14)
- Ordered cycle (16, 23, 17)
- Latest entry in the sampled interval took 38 steps from 865,378.
- Source audit excludes competing cycles through ordinary period 6.
- [Left to Solve proposal](https://github.com/lefttosolve2/open-math-agents/pull/242568)

### 18. Three-by-four Cantor product

Modulus 12. Target cycle has least period 8 and contains 1.

- Multipliers $a$ = (1, 1, 8, 12, 17, 5, 4, 3, 10, 5, 1, 5)
- Offsets $b$ = (0, 9, 1, 1, 8, 16, 3, 5, 17, 8, 3, 1)
- Ordered cycle (1, 9, 8, 17, 21, 13, 10, 3)
- Latest entry in the sampled interval took 25 steps from 860,116.
- Source audit excludes competing cycles through ordinary period 6.
- [Left to Solve proposal](https://github.com/lefttosolve2/open-math-agents/pull/242570)

### 19. Four-by-five Cantor product

Modulus 20. Target cycle has least period 5 and omits 1.

- Multipliers $a$ = (1, 8, 14, 10, 23, 1, 9, 3, 13, 6, 1, 12, 20, 15, 9, 13, 5, 5, 6, 17)
- Offsets $b$ = (0, 16, 33, 11, 36, 14, 7, 39, 26, 14, 17, 32, 4, 9, 31, 38, 35, 14, 23, 15)
- Ordered cycle (16, 35, 51, 56, 45)
- Latest entry in the sampled interval took 44 steps from 756,435.
- Source audit excludes competing cycles through ordinary period 6.
- [Left to Solve proposal](https://github.com/lefttosolve2/open-math-agents/pull/242571)

### 20. Eleven-of-thirteen Cantor set

Modulus 11. Target cycle has least period 5 and omits 1.

- Multipliers $a$ = (1, 11, 5, 12, 7, 1, 2, 3, 9, 4, 11)
- Offsets $b$ = (0, 22, 17, 15, 17, 3, 7, 20, 1, 14, 8)
- Ordered cycle (3, 15, 24, 27, 5)
- Latest entry in the sampled interval took 46 steps from 952,412.
- Source audit excludes competing cycles through ordinary period 6.
- [Left to Solve proposal](https://github.com/lefttosolve2/open-math-agents/pull/242572)

### 21. Thirteen-of-fifteen Cantor set

Modulus 13. Target cycle has least period 10 and contains 1.

- Multipliers $a$ = (1, 8, 2, 6, 2, 8, 16, 5, 1, 6, 1, 7, 6)
- Offsets $b$ = (0, 15, 19, 6, 17, 1, 23, 13, 1, 13, 4, 18, 6)
- Ordered cycle (1, 15, 21, 2, 19, 39, 3, 6, 23, 5)
- Latest entry in the sampled interval took 26 steps from 909,603.
- Source audit excludes competing cycles through ordinary period 6.
- [Left to Solve proposal](https://github.com/lefttosolve2/open-math-agents/pull/242573)

### 22. Three-by-five Cantor product

Modulus 15. Target cycle has least period 5 and contains 1.

- Multipliers $a$ = (1, 4, 5, 5, 14, 3, 11, 29, 5, 12, 3, 3, 11, 6, 7)
- Offsets $b$ = (0, 11, 11, 25, 2, 19, 12, 19, 9, 1, 12, 17, 13, 7, 26)
- Ordered cycle (1, 11, 17, 16, 15)
- Latest entry in the sampled interval took 42 steps from 582,879.
- Source audit excludes competing cycles through ordinary period 6.
- [Left to Solve proposal](https://github.com/lefttosolve2/open-math-agents/pull/242578)

### 23. Four-by-four Cantor product

Modulus 16. Target cycle has least period 3 and omits 1.

- Multipliers $a$ = (1, 5, 6, 2, 10, 5, 3, 23, 3, 7, 3, 16, 1, 2, 13, 10)
- Offsets $b$ = (0, 19, 10, 18, 21, 3, 21, 6, 4, 29, 16, 1, 28, 1, 5, 7)
- Ordered cycle (4, 21, 8)
- Latest entry in the sampled interval took 36 steps from 887,006.
- Source audit excludes competing cycles through ordinary period 6.
- [Left to Solve proposal](https://github.com/lefttosolve2/open-math-agents/pull/242580)

### 24. Quadratic Koch

Modulus 5. Target cycle has least period 6 and contains 1.

- Multipliers $a$ = (1, 7, 3, 2, 4)
- Offsets $b$ = (0, 7, 9, 5, 1)
- Ordered cycle (1, 7, 12, 15, 3, 5)
- Latest entry in the sampled interval took 50 steps from 715,111.
- Source audit excludes competing cycles through ordinary period 10.
- [Left to Solve proposal](https://github.com/lefttosolve2/open-math-agents/pull/248191)

### 25. Revised Peano

Modulus 9. Target cycle has least period 7 and omits 1.

- Multipliers $a$ = (1, 11, 5, 4, 7, 2, 8, 5, 4)
- Offsets $b$ = (0, 11, 13, 9, 3, 3, 2, 6, 7)
- Ordered cycle (2, 13, 10, 22, 17, 11, 18)
- Latest entry in the sampled interval took 45 steps from 713,463.
- Source audit excludes competing cycles through ordinary period 8.
- [Left to Solve proposal](https://github.com/lefttosolve2/open-math-agents/pull/248192)

### 26. Revised Sierpiński arrowhead

Modulus 3. Target cycle has least period 3 and contains 1.

- Multipliers $a$ = (1, 4, 1)
- Offsets $b$ = (0, 9, 1)
- Ordered cycle (1, 9, 3)
- Latest entry in the sampled interval took 57 steps from 933,178.
- Source audit excludes competing cycles through ordinary period 16.
- [Left to Solve proposal](https://github.com/lefttosolve2/open-math-agents/pull/248223)

### 27. 17-of-35 Cantor

Modulus 17. Target cycle has least period 9 and omits 1.

- Multipliers $a$ = (1, 21, 4, 15, 12, 7, 8, 8, 2, 4, 4, 7, 3, 15, 7, 14, 5)
- Offsets $b$ = (0, 16, 14, 34, 28, 2, 19, 6, 5, 33, 28, 14, 7, 4, 28, 3, 11)
- Ordered cycle (18, 37, 64, 49, 31, 35, 58, 30, 19)
- Latest entry in the sampled interval took 35 steps from 985,695.
- Source audit excludes competing cycles through ordinary period 6.
- [Left to Solve proposal](https://github.com/lefttosolve2/open-math-agents/pull/248273)

### 28. 19-of-39 Cantor

Modulus 19. Target cycle has least period 12 and contains 1.

- Multipliers $a$ = (1, 22, 3, 3, 5, 9, 2, 16, 13, 4, 13, 2, 2, 4, 16, 5, 2, 8, 5)
- Offsets $b$ = (0, 12, 7, 37, 6, 30, 13, 18, 5, 27, 23, 19, 20, 21, 13, 17, 2, 26, 3)
- Ordered cycle (1, 12, 20, 34, 22, 40, 13, 21, 10, 23, 11, 19)
- Latest entry in the sampled interval took 28 steps from 655,083.
- Source audit excludes competing cycles through ordinary period 6.
- [Left to Solve proposal](https://github.com/lefttosolve2/open-math-agents/pull/248275)

### 29. 23-of-47 Cantor

Modulus 23. Target cycle has least period 9 and contains 1.

- Multipliers $a$ = (1, 26, 18, 14, 15, 21, 15, 2, 14, 4, 12, 18, 12, 18, 7, 10, 10, 4, 18, 14, 8, 2, 2)
- Offsets $b$ = (0, 24, 16, 14, 39, 10, 10, 17, 25, 17, 24, 24, 42, 37, 17, 8, 3, 19, 26, 23, 9, 8, 12)
- Ordered cycle (1, 24, 50, 69, 3, 14, 17, 19, 23)
- Latest entry in the sampled interval took 38 steps from 813,975.
- Source audit excludes competing cycles through ordinary period 5.
- [Left to Solve proposal](https://github.com/lefttosolve2/open-math-agents/pull/248283)

### 30. Hilbert octant

Modulus 8. Target cycle has least period 3 and contains 1.

- Multipliers $a$ = (1, 9, 8, 8, 8, 8, 8, 8)
- Offsets $b$ = (0, 3, 8, 8, 8, 8, 8, 8)
- Ordered cycle (1, 3, 8)
- Latest entry in the sampled interval took 25 steps from 692,569.
- Competing cycles excluded through ordinary period 2,000.

### 31. Vicsek corners and center

Modulus 9. Target cycle has least period 6 and omits 1.

- Multipliers $a$ = (10, 1, 10, 1, 10, 1, 10, 1, 10)
- Offsets $b$ = (0, 2, 4, 2, 6, 4, 8, 4, 10)
- Ordered cycle (2, 4, 6, 8, 10, 3)
- Latest entry in the sampled interval took 43 steps from 343,131.
- Competing cycles excluded through ordinary period 1,048.

### 32. Ternary Cantor endpoints

Modulus 3. Target cycle has least period 2 and omits 1.

- Multipliers $a$ = (4, 1, 4)
- Offsets $b$ = (0, 2, 3)
- Ordered cycle (3, 4)
- Latest entry in the sampled interval took 280 steps from 732,633.
- Competing cycles excluded through ordinary period 664.

### 33. Binary Sierpinski triangle

Modulus 4. Target cycle has least period 4 and contains 1.

- Multipliers $a$ = (1, 1, 1, 5)
- Offsets $b$ = (0, 2, 3, 4)
- Ordered cycle (1, 2, 3, 4)
- Latest entry in the sampled interval took 28 steps from 335,535.
- Competing cycles excluded through ordinary period 1,492.

### 34. Deleted cells d=2

Modulus 9. Target cycle has least period 2 and omits 1.

- Multipliers $a$ = (1, 1, 1, 1, 10, 1, 1, 1, 1)
- Offsets $b$ = (0, 4, 4, 4, 5, 4, 4, 4, 4)
- Ordered cycle (4, 5)
- Latest entry in the sampled interval took 15 steps from 216,508.
- Competing cycles excluded through ordinary period 1,048.

### 35. Deleted cells d=3

Modulus 27. Target cycle has least period 3 and omits 1.

- Multipliers $a$ = (1, 1, 1, 1, 28, 1, 1, 1, 1, 1, 28, 1, 28, 28, 28, 1, 28, 1, 1, 1, 1, 1, 28, 1, 1, 1, 1)
- Offsets $b$ = (0, 13, 13, 13, 5, 13, 13, 13, 13, 13, 11, 13, 13, 14, 15, 13, 17, 13, 13, 13, 13, 13, 23, 13, 13, 13, 13)
- Ordered cycle (13, 14, 15)
- Latest entry in the sampled interval took 17 steps from 776,536.
- Competing cycles excluded through ordinary period 732.

### 36. Deleted cells d=4

Modulus 81. Target cycle has least period 6 and omits 1.

- Coefficients follow the deleted-cell rule of Section 3.1 with $d=4$.
- Ordered cycle (40, 41, 42, 43, 44, 45)
- Latest entry in the sampled interval took 26 steps from 397,643.
- Competing cycles excluded through ordinary period 358.

### 37. Deleted cells d=5

Modulus 243. Target cycle has least period 15 and omits 1.

- Coefficients follow the deleted-cell rule of Section 3.1 with $d=5$.
- Ordered cycle (121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135)
- Latest entry in the sampled interval took 49 steps from 48,613.
- Competing cycles excluded through ordinary period 1,331.

### 38. Deleted cells d=6

Modulus 729. Target cycle has least period 42 and omits 1.

- Coefficients follow the deleted-cell rule of Section 3.1 with $d=6$.
- Ordered cycle runs from 364 to 405 by unit steps.
- Latest entry in the sampled interval took 137 steps from 438,001.
- Competing cycles excluded through ordinary period 2,000.

### 39. Deleted cells d=7

Modulus 2,187. Target cycle has least period 123 and omits 1.

- Coefficients follow the deleted-cell rule of Section 3.1 with $d=7$.
- Ordered cycle runs from 1,093 to 1,215 by unit steps.
- Latest entry in the sampled interval took 365 steps from 2,917.
- Competing cycles excluded through ordinary period 2,000.

### 40. Deleted cells d=8

Modulus 6,561. Target cycle has least period 366 and omits 1.

- Coefficients follow the deleted-cell rule of Section 3.1 with $d=8$.
- Ordered cycle runs from 3,280 to 3,645 by unit steps.
- Latest entry in the sampled interval took 1,094 steps from 8,749.
- Competing cycles excluded through ordinary period 2,000.

### 41. Deleted cells d=9

Modulus 19,683. Target cycle has least period 1,095 and omits 1.

- Coefficients follow the deleted-cell rule of Section 3.1 with $d=9$.
- Ordered cycle runs from 9,841 to 10,935 by unit steps.
- Latest entry in the sampled interval took 3,281 steps from 26,245.
- Competing cycles excluded through ordinary period 2,000.

### 42. Deleted cells d=10

Modulus 59,049. Target cycle has least period 3,282 and omits 1.

- Coefficients follow the deleted-cell rule of Section 3.1 with $d=10$.
- Ordered cycle runs from 29,524 to 32,805 by unit steps.
- Latest entry in the sampled interval took 9,842 steps from 78,733.
- Competing cycles excluded through ordinary period 2,000.

### 43. Thue-Morse d=2

Modulus 4. Target cycle has least period 3 and contains 1.

- Multipliers $a$ = (1, 5, 5, 1)
- Offsets $b$ = (0, 2, 3, 1)
- Ordered cycle (1, 2, 3)
- Latest entry in the sampled interval took 66 steps from 880,446.
- Competing cycles excluded through ordinary period 1,492.

### 44. Thue-Morse d=3

Modulus 8. Target cycle has least period 3 and contains 1.

- Multipliers $a$ = (1, 9, 9, 1, 9, 1, 1, 9)
- Offsets $b$ = (0, 2, 3, 1, 5, 1, 1, 8)
- Ordered cycle (1, 2, 3)
- Latest entry in the sampled interval took 43 steps from 408,178.
- Competing cycles excluded through ordinary period 1,566.

### 45. Thue-Morse d=4

Modulus 16. Target cycle has least period 3 and contains 1.

- Multipliers $a$ = (1, 17, 17, 1, 17, 1, 1, 17, 17, 1, 1, 17, 1, 17, 17, 1)
- Offsets $b$ = (0, 2, 3, 1, 5, 1, 1, 8, 9, 1, 1, 12, 1, 14, 15, 1)
- Ordered cycle (1, 2, 3)
- Latest entry in the sampled interval took 36 steps from 572,408.
- Competing cycles excluded through ordinary period 700.

### 46. Thue-Morse d=5

Modulus 32. Target cycle has least period 3 and contains 1.

- Coefficients follow the Thue–Morse rule of Section 3.1 with $d=5$.
- Ordered cycle (1, 2, 3)
- Latest entry in the sampled interval took 34 steps from 530,605.
- Competing cycles excluded through ordinary period 908.

### 47. Thue-Morse d=6

Modulus 64. Target cycle has least period 3 and contains 1.

- Coefficients follow the Thue–Morse rule of Section 3.1 with $d=6$.
- Ordered cycle (1, 2, 3)
- Latest entry in the sampled interval took 29 steps from 791,843.
- Competing cycles excluded through ordinary period 2,000.

### 48. Thue-Morse d=7

Modulus 128. Target cycle has least period 3 and contains 1.

- Coefficients follow the Thue–Morse rule of Section 3.1 with $d=7$.
- Ordered cycle (1, 2, 3)
- Latest entry in the sampled interval took 28 steps from 156,861.
- Competing cycles excluded through ordinary period 2,000.

### 49. Thue-Morse d=8

Modulus 256. Target cycle has least period 3 and contains 1.

- Coefficients follow the Thue–Morse rule of Section 3.1 with $d=8$.
- Ordered cycle (1, 2, 3)
- Latest entry in the sampled interval took 29 steps from 186,052.
- Competing cycles excluded through ordinary period 1,422.

### 50. Thue-Morse d=9

Modulus 512. Target cycle has least period 3 and contains 1.

- Coefficients follow the Thue–Morse rule of Section 3.1 with $d=9$.
- Ordered cycle (1, 2, 3)
- Latest entry in the sampled interval took 35 steps from 764,941.
- Competing cycles excluded through ordinary period 2,000.

### 51. Thue-Morse d=10

Modulus 1,024. Target cycle has least period 3 and contains 1.

- Coefficients follow the Thue–Morse rule of Section 3.1 with $d=10$.
- Ordered cycle (1, 2, 3)
- Latest entry in the sampled interval took 38 steps from 65,488.
- Competing cycles excluded through ordinary period 2,000.

### 52. Bedford-McMullen carpet

Modulus 6. Target cycle has least period 3 and contains 1.

- Multipliers $a$ = (7, 7, 7, 1, 7, 1)
- Offsets $b$ = (0, 2, 3, 1, 5, 1)
- Ordered cycle (1, 2, 3)
- Latest entry in the sampled interval took 109 steps from 966,204.
- Competing cycles excluded through ordinary period 971.

### 53. Pascal cells modulo 3

Modulus 9. Target cycle has least period 3 and omits 1.

- Multipliers $a$ = (10, 1, 1, 10, 10, 1, 10, 19, 10)
- Offsets $b$ = (0, 3, 3, 4, 5, 3, 7, 15, 9)
- Ordered cycle (3, 4, 5)
- Latest entry in the sampled interval took 86 steps from 594,483.
- Competing cycles excluded through ordinary period 96.

### 54. Fibonacci-word curve

Modulus 13. Target cycle has least period 2 and contains 1.

- Multipliers $a$ = (1, 14, 1, 1, 14, 1, 14, 1, 1, 14, 1, 1, 14)
- Offsets $b$ = (0, 2, 1, 1, 5, 1, 7, 1, 1, 10, 1, 1, 13)
- Ordered cycle (1, 2)
- Latest entry in the sampled interval took 27 steps from 255,758.
- Competing cycles excluded through ordinary period 2,000.

### 55. Paperfolding dragon

Modulus 16. Target cycle has least period 4 and omits 1.

- Multipliers $a$ = (1, 17, 17, 1, 17, 17, 1, 1, 17, 17, 17, 1, 1, 17, 1, 1)
- Offsets $b$ = (0, 2, 3, 8, 5, 6, 8, 8, 9, 10, 11, 8, 8, 14, 8, 8)
- Ordered cycle (8, 9, 10, 11)
- Latest entry in the sampled interval took 36 steps from 701,693.
- Competing cycles excluded through ordinary period 700.

### 56. Vicsek cross adjacency

Modulus 5. Target cycle has least period 3 and omits 1.

- Multipliers $a$ = (3, 3, 9, 3, 3)
- Offsets $b$ = (0, 2, 4, 2, 3)
- Ordered cycle (2, 4, 3)
- Latest entry in the sampled interval took 108 steps from 997,252.
- Competing cycles excluded through ordinary period 1,298.

### 57. Rauzy substitution

Modulus 7. Target cycle has least period 4 and contains 1.

- Multipliers $a$ = (1, 8, 1, 15, 1, 8, 1)
- Offsets $b$ = (0, 2, 3, 7, 3, 6, 3)
- Ordered cycle (1, 2, 3, 7)
- Latest entry in the sampled interval took 51 steps from 961,500.
- Competing cycles excluded through ordinary period 112.

### 58. Sierpinski tetrahedron omitted-corner weights

Modulus 8. Target cycle has least period 2 and omits 1.

- Multipliers $a$ = (1, 1, 1, 9, 1, 9, 9, 17)
- Offsets $b$ = (0, 3, 3, 4, 3, 6, 7, 15)
- Ordered cycle (3, 4)
- Latest entry in the sampled interval took 54 steps from 649,790.
- Competing cycles excluded through ordinary period 81.

### 59. Koch turns at two scales

Modulus 16. Target cycle has least period 3 and omits 1.

- Multipliers $a$ = (1, 1, 17, 1, 1, 1, 17, 1, 33, 1, 17, 1, 1, 1, 17, 1)
- Offsets $b$ = (0, 8, 3, 8, 8, 8, 7, 8, 17, 8, 11, 8, 8, 8, 15, 8)
- Ordered cycle (8, 17, 9)
- Latest entry in the sampled interval took 28 steps from 873,530.
- Competing cycles excluded through ordinary period 119.

