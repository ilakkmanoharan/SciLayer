## Abstract

We give 59 exact residue-affine maps on the positive integers and a designated positive cycle for each. The catalogue retains the 29 rules of an earlier preprint and adds 30 concrete rules, including two families whose growing branches come from fractal cell addresses or substitution words. Twenty-nine target cycles contain 1 and thirty omit it. We distinguish Lean proofs of finite cycle properties, exact-integer audits on bounded starting intervals, and exclusions of competing cycles through specified periods. A block-return argument proves cycle entry below \(8^{18}-15\) for the Hilbert octant map. For the Vicsek cross, an expanding run followed by the first contracting branch still ends above its initial value. The Cantor endpoints rule contains the classical Dubickas–Mossinghoff \(4/3\) termination problem. The 59 universal cycle-entry statements remain conjectural.

## 1. Scope and relationship to classical Collatz

On positive integers the classical update is \(n/2\) for even \(n\) and \(3n+1\) for odd \(n\). Its conjecture asserts that every seed reaches 1, after which the orbit repeats \(1,4,2\). In a residue-affine generalization, choose \(m\ge2\), write \(n=mq+r\) with \(0\le r<m\), and define

$$T(n)=a_rq+b_r.$$

For each catalogue entry the conjecture is \(\forall n\ge1\ \exists k\ge0\quad T^k(n)\in C\), where \(C=(c_0,\ldots,c_{\ell-1})\) is the listed cycle in forward order and \(T(c_{\ell-1})=c_0\). When \(1\in C\), universal entry is equivalent to universal hitting of 1. When \(1\notin C\), every member of \(C\) has a forward orbit omitting 1, so universal hitting of 1 is false for that rule. The open assertion concerns whether every other seed reaches the cycle.

Entries 1–29 retain the numbering and exact functions of the [earlier preprint](https://sci-layer.vercel.app/articles/twenty-nine-fractal-cycle-conjectures), which uses fractal constructions to motivate branch counts. Entries 30–59 complete the follow-up catalogue. These rules take coefficients from corner addresses, adjacency degrees, turn levels, or letters of substitution words. The earlier [six LemmaPilot experiments](https://ilakk-manoharan.vercel.app/projects/lemmapilot/collatz-conjecture#six-experimental-cycle-conjectures) are a separate comparison set. Each of the nine reported parameter values in each infinite family is counted once. The associated book, [*Collatz and the Shape of a Loop*](https://ilakk-manoharan.vercel.app/books/collatz-and-the-shape-of-a-loop.html), develops the geometric motivation and the distinction between visual patterns and descent proofs.

The arithmetic is in the generalized Syracuse tradition of [Matthews and Watts](https://doi.org/10.4064/aa-43-2-167-175). [Lagarias](https://arxiv.org/abs/2111.02635) surveys the classical problem and research on its dynamics. The distinctness claim here concerns the exact functions in the catalogue. Wider priority remains unestablished.

## 2. A common proof and verification framework

**Positive inputs and cycle certificates.** All listed multipliers are positive, \(b_0=0\), and \(b_r>0\) at every nonzero residue. For a positive multiple of \(m\), the quotient is at least one. In other residues the offset alone is positive. Thus all maps preserve positive integers. Substitution verifies each directed edge of a designated cycle. Its entries are positive and pairwise distinct, so its length is its least period.

**Distinct exact functions.** For two descriptions with moduli \(m\) and \(m'\), put \(M=\operatorname{lcm}(m,m')\). On every progression with step \(M\) both updates are affine in the progression index. Agreement at \(r\) and \(r+M\) for \(1\le r\le M\) would imply equality on all positive integers. The audit uses this finite criterion. A quick hand test is the slope at common multiples, \(a_0/m\). The Vicsek cross has \(3/5\) there, while the Vicsek corners and center has \(10/9\). The Pascal rule shares \(10/9\) at zero with the latter and differs at input 1.

**Affine itineraries.** Define \(c_r=mb_r-ra_r\), so \(T(n)=(a_rn+c_r)/m\) on residue \(r\). A prescribed word has \(T^j(n)=(A_jn+B_j)/D_j\) at each prefix, beginning at \((A_0,B_0,D_0)=(1,0,1)\). Appending \(r\) produces

$$
(A_{j+1},B_{j+1},D_{j+1})=(a_rA_j,\ a_rB_j+c_rD_j,\ mD_j).
$$

The word is admissible exactly when \(A_jn+B_j\equiv D_jr_j\pmod{mD_j}\) for every position \(j\). By induction the congruences also certify integrality along the intermediate steps. A period of length \(P\) must satisfy \((D_P-A_P)n=B_P\). If \(D_P\ne A_P\), the candidate is unique and can be checked for positivity, integrality, and the specified residues. If the two slopes coincide, \(B_P\) and admissibility determine whether the return is impossible or the affine expression is the identity on an admissible set.

When every \(a_r\) is coprime to \(m\), a word of length \(k\) occupies exactly one residue class modulo \(m^k\). To extend a class, advance its initial value by \(m^k\). The \(k\)-th iterate shifts by \(A_k\), which permutes residues modulo \(m\). Induction gives the full refinement. The congruence test also applies to nonunit coefficients, which occur in the Hilbert octant rule.

**First descent.** Universal entry into \(C\) is equivalent to the assertion that every positive seed outside \(C\) has an iterate either in \(C\) or strictly smaller than its starting value. For sufficiency, a least positive counterexample could neither enter \(C\) nor descend to a smaller counterexample. For a fixed word of length \(k\), the descent condition is \((A_k-D_k)n+B_k<0\).

## 3. The new constructions

### 3.1. Two families

**Deleted cells from the carpet to the sponge (34–42).** For \(d\ge2\) let \(m=3^d\), \(h=(m-1)/2\), and let \(H_d\) be the padded ternary addresses with at least two digits equal to 1. Set \(T(n)=q\) at zero, \(T(n)=(m+1)q+r+1\) on \(H_d\), and \(T(n)=q+h\) elsewhere. This uses the omitted cells of the [Sierpiński carpet and Menger sponge](https://www.lactamme.polytechnique.fr/descripteurs/CantorSet_SierpinskiCarpet_MengerSponge.01.Ang.html) for \(d=2,3\). The center \(h\) has address \(11\cdots1\). The first address at least \(h\) with at most one occurrence of 1 is \(12\,00\cdots0\), or \(5\cdot3^{d-2}\). Every intervening branch increments by one, and the endpoint returns to \(h\). The cycle length is \((3^{d-2}+3)/2\). In particular the first two cases cycle through \(4,5\) and \(13,14,15\). The count of depth-\(k\) all-growing classes is \(\bigl(3^d-2^d-d2^{d-1}\bigr)^k\).

**Thue–Morse (43–51).** For \(d\ge2\) let \(m=2^d\), expand by \((m+1)q+r+1\) on addresses with odd binary digit sum, divide by \(m\) at zero, and take \(q+1\) at other addresses. The target is \(1,2,3\) at every depth. Appending the complement of a mask gives the mask at twice the resolution. Half the addresses expand, so \((m/2)^k\) of the \(m^k\) classes expand for their first \(k\) steps. [Allouche and Shallit](https://cs.uwaterloo.ca/~shallit/Papers/ubiq15.pdf)

### 3.2. Four initial individual rules

**Hilbert octants (30).** In the pattern of earlier entry 13, use eight octants in place of four subsquares. Residue 1 uses \(9q+3\), residue 0 uses \(q\), and the other residues round up to \(8(q+1)\). The target is \(1,3,8\). [Haverkort on three-dimensional Hilbert traversals](https://arxiv.org/abs/1610.00155)

**Vicsek corners and center (31).** Write a \(3\times3\) address as \(3i+j\). The four corners and center at \(0,2,4,6,8\) receive slope \(10/9\). The side-center cells use \(q+1+i+j\). The six-cycle is \(2,4,6,8,10,3\). [Vicsek geometry](https://ems.press/content/serial-article-files/47703)

**Cantor endpoints (32).** The retained ternary digits 0 and 2 use \(\lceil4n/3\rceil\), and the middle digit uses \(q+2\). The target is \(3,4\). Universal entry would force every positive orbit to reach residue 1, settling the [Dubickas–Mossinghoff \(4/3\) problem](https://doi.org/10.1090/S0025-5718-09-02211-X), where iteration stops at residue 1. The present rule supplies an update at that stop. In \(\mathbb Z_3\) the indefinitely growing set is the attractor of the inverse maps \(x\mapsto3x/4\) and \(x\mapsto(3x-1)/4\). Each contracts the 3-adic distance by \(1/3\) and their images are disjoint in residues 0 and 2. The dimension is \(\log 2/\log 3\). The arithmetic question asks whether this set meets the positive ordinary integers.

**Binary Sierpiński triangle (33).** For the binary quadrant address \(r=2i+j\), the removed quadrant \((1,1)\) is the expanding branch of slope \(5/4\). The target \(1,2,3,4\) follows from the offsets. On residue 3, \(T(n)+1=5(n+1)/4\), so \(4^k-1\) gives \(k\) successive expanding steps for \(k\ge2\). [Discrete Sierpiński patterns](https://arxiv.org/abs/0901.3189)

### 3.3. Carpets, words and folds (52–55)

**Bedford–McMullen carpet.** The retained cells of a two-column, three-row grid are the left column and the lower-right cell. Their addresses \(r=x+2y\) are \(\{0,1,2,4\}\). Take \(\lceil7n/6\rceil\) there and \(\lceil n/6\rceil\) elsewhere. The target is \(1,2,3\). [Fraser](https://arxiv.org/abs/2008.10555)

**Pascal triangle modulo 3.** Write \(r=3i+j\), let \(p_r=\binom{i}{j}\bmod3\) with \(\binom{i}{j}=0\) for \(j>i\), and set \(a_r=1+9p_r\). At zero set \(b_r=0\). Elsewhere use \(b_r=3\) when \(p_r=0\) and \(b_r=\lfloor a_rr/9\rfloor+1\) otherwise. The target is \(3,4,5\). There are five branches of slope \(10/9\) and one of slope \(19/9\). Precisely \(\binom{k}{j}5^{k-j}\) classes modulo \(9^k\) have \(k\) growing steps with \(j\) visits to the steeper branch. On residue 7, \(x=5n+1\) goes to \(19x/9\). Taking \(x=9^ku\), with \(u=1\) for even \(k\) and \(u=4\) for odd \(k\), produces a positive seed with \(k\) successive steep steps. Lucas's theorem supplies the recursive Pascal pattern. [Meštrović](https://arxiv.org/abs/1409.3820)

**Fibonacci-word curve.** Repeated substitution \(0\mapsto01,\ 1\mapsto0\) gives the word \(0100101001001\). Grow on the \(1\) positions by \(14q+r+1\), use \(q\) at zero and \(q+1\) elsewhere. The target is \(1,2\). [Ramírez, Rubiano and de Castro](https://arxiv.org/abs/1212.1368)

**Paperfolding dragon.** Indexing the first 15 paperfolding turns from 1 gives expanding positions \(\{1,2,4,5,8,9,10,13\}\). They use \(17q+r+1\), the zero branch uses \(q\), and the others use \(q+8\). The target is \(8,9,10,11\). [Paperfolding sequence](https://oeis.org/A014577) · [Dragon curve](https://mathworld.wolfram.com/DragonCurve.html)

The growing branches of the Bedford–McMullen, Fibonacci-word and paperfolding maps use \(\lceil(m+1)n/m\rceil\). Eventual exit from their growing addresses fits the restricted approximate-multiplication framework of Dubickas and Mossinghoff. Universal entry for the completed maps further concerns the behavior following exit.

### 3.4. Adjacency, substitution and turns (56–59)

**Vicsek cross adjacency.** Put address 2 at the center and the other addresses on the arms. The edge-sharing graph gives \(a_r=1+2\deg(r)\), hence 9 at the center and 3 on the arms. Use \(b_0=0\) and \(b_r=\max(2,\lceil a_rr/5\rceil)\) elsewhere. The target is \(2,4,3\). [Lau, Luo and Rao, Figure 1](https://arxiv.org/pdf/1206.4826#page=13)

**Tribonacci–Rauzy.** The substitution \(0\mapsto01,\ 1\mapsto02,\ 2\mapsto0\) gives \(0102010\). At address \(r\) set \(a_r=1+7w_r\), where \(w_r\) is the letter there. Use \(b_0=0\), \(b_r=3\) for other zero letters, and \(b_r=\lceil a_rr/7\rceil\) elsewhere. The target is \(1,2,3,7\). The two nonzero letters give slopes \(8/7\) and \(15/7\). [Messaoudi](https://jtnb.centre-mersenne.org/articles/10.5802/jtnb.223/)

**Sierpiński tetrahedron.** Normalize the vertices to \(0,e_1,e_2,e_3\). The half-size copies occupy binary cube addresses \(0,1,2,4\). For an address with \(h\) ones, choose coefficient 1 when \(h\le1\), and \(1+8(h-1)\) when \(h\ge2\). Use \(b_0=0\), offset 3 on other retained addresses, and \(\lfloor a_rr/8\rfloor+1\) on omitted addresses. The target is \(3,4\). [Tsuiki](https://www.i.h.kyoto-u.ac.jp/users/tsuiki/icube/fractal/S-fractal-e.html)

**Koch turns at two scales.** In the second-stage Koch polygon, the earlier \(-120^\circ\) turn is at junction 8 and the new \(-120^\circ\) turns are at \(2,6,10,14\). Take \(h_8=2\) and \(h_r=1\) at the four new turns. These addresses use \((1+16h_r)q+h_rr+1\). Use \(q\) at zero and \(q+8\) elsewhere. The target is \(8,17,9\). [Koch construction](https://mathworld.wolfram.com/KochSnowflake.html)

## 4. Two exact block arguments

### 4.1. A proved initial basin for Hilbert octants

Let \(x=n+15=8^ku\), where \(8\nmid u\), and let \(s=u\bmod8\), so \(1\le s\le7\). While \(8\mid x\) the residue is 1 and the shifted state is multiplied by \(9/8\). After \(k\) such steps the shifted value is \(9^ku\), congruent to \(s\) modulo 8. For \(s=7\) the unshifted value is divisible by 8. Otherwise it rounds up by \(7-s\). The subsequent division gives the common shifted return

$$x'=\frac{9^ku+112-s}{8}.$$

For \(k=0\) the unshifted return is \(q\) or \(q+1\), and it decreases every seed outside the target. For \(k=1\), positivity gives \(u\ge2\). The value \(u=2\) corresponds to the cycle member 1. If \(u\ge3\) then \(55u>112-s\), so the block descends. For \(k=2\), \(8^3-9^2=431>111\). For \(3\le k\le17\), the inequality \(2\cdot9^{17}<15\cdot8^{17}\) gives \(8^{k+1}-9^k>8^k/2\ge256>111\). Thus every seed outside the target with \(k\le17\) descends at the block return.

For \(1\le n<8^{18}-15\) one has \(k<18\). Strong induction proves entry into \(1,3,8\) for the entire interval. At \(n=8^{18}-15\) the first block instead grows, since \(9^{18}>8^{19}\). Exact computation separately finds cycle entry from that boundary seed after 55 ordinary steps.

### 4.2. The first Vicsek cross block increases

Use \(x=2n+1\). The center branch, equivalent to \(5\mid x\), updates it by \(x\mapsto9x/5\). A positive shifted value therefore has a finite initial center run whose length is its 5-adic valuation. On every other residue the shifted update is \((3x+2c_r+2)/5\) with \(c_r\ge0\). After \(k\ge1\) center visits and the next contracting branch, the shifted ratio exceeds \((3/5)(9/5)^k\ge27/25\). Every such block ends above its starting value. First descent from the center has to use later branches. The start \((5^k-1)/2\) gives \(k\) center visits. For Tribonacci–Rauzy, \(2T(n)+1=15(2n+1)/7\) on residue 3 gives \(k\) steep steps from \((7^k-1)/2\).

## 5. What the computations exclude

**Seed interval.** The exact-integer audit records one million starts per rule. It traces a seed to the listed cycle or to a previously verified tail and computes the distance by reversing the newly visited path. A repeat outside the target or halted calculation is a failure. The maximum first-entry time over that interval is reported with the smallest seed achieving it.

**Competing periods.** The cutoffs for the original 29 come from the cited source audits. In the follow-up computations the initial basin forces every competing cycle state to be at least \(N=1{,}000{,}001\). With nonnegative offsets \(c_r\) and unit multipliers, the product of affine slopes on a positive cycle is strictly below one. For \(n\ge N\), \(T(n)/n\le(a_rN+c_r)/(mN)\). First restrict the eligible counts of branch coefficients by the slope product, then bound the product of those step ratios. An upper bound below one excludes that period. The three-slope method was used for Pascal, Tribonacci–Rauzy, the tetrahedron and Koch. For Hilbert octants the corresponding comparison uses the block recurrence and the larger analytic lower bound on a competing state. The reported cutoffs are inclusive. They stop at the first inconclusive comparison or the chosen cap.

Longer competing cycles and nonperiodic orbits remain open in the universal problems. A single positive seed that never reaches its designated cycle would refute the corresponding conjecture.

## 6. Lean formalization and reproduction

@@LEAN@@

The archive includes the exact coefficients, ordered cycles, per-rule audit results, the checker, Lean source and kernel axiom report. Reproduce in a Codespace with the recorded toolchain. The universal statements are definitions of the conjectures. The million-start audit is an exact Python calculation recorded separately from the Lean declarations. A Left to Solve proposal requests registration of a conjecture. Checker acceptance and proof status are separate.

## Author credit and AI assistance

Ilakkuvaselvi Manoharan directed the research and release and authored the earlier 29-rule catalogue. OpenAI Codex assisted with proposing the follow-up rules, conducting source checks, writing the manuscript, and implementing the computational and Lean checks. This release discloses the substantial AI contribution. Finite computations, paper proofs, and verified Lean declarations have the scopes stated above.

@@CATALOGUE@@
