# Three Fractal-Inspired Collatz Maps from the Pentaflake, Gosper Curve, and Menger Sponge

**Ilakkuvaselvi Manoharan** · Independent Researcher, Naperville, Illinois, USA

[ORCID 0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416) · [Corresponding author](mailto:ilakkmanoharan@gmail.com)

December 9, 2026 · Research preprint

## Abstract

We propose three universal-entry conjectures for positive-integer maps with moduli 6, 7, and 20. The branch counts come from the pentaflake, Gosper curve, and Menger sponge. We give the exact rules and certify cycles of periods five, seven, and six. Direct integer simulation sends each of the first one million starts per map into its designated cycle. Enumeration of 172,774 residue words excludes all positive cycles of periods one through four. Each map admits arbitrarily long initial runs of strict growth. A targeted prior-art search located the established class and methods but no exact match for these three rules.

## 1. Rule convention and conjectures

Write $n=mq+r$ with $0\le r<m$. The update is $T(n)=a_rq+b_r$. The lists below are indexed from residue zero. These are quotient offsets. To convert to the numerator convention used in the earlier SciLayer survey [1], write $T(n)=(a_r n+c_r)/m$ with $c_r=mb_r-a_rr$. In particular, the two offset conventions do not use the same numbers. All multipliers are positive. For residue zero, $q\ge1$ and $T(n)=q$. For the other residues, $b_r\ge1$. Thus all three rules preserve positivity.

**Pentaflake Five-Cycle.** The six pentagons in the first replacement give $m=6$ [4].
$$
a=(1,4,7,2,3,7),\qquad b=(0,16,5,8,3,10).
$$
The conjecture is that every positive integer enters $1\to16\to9\to10\to6\to1$. For example, $16=6\cdot2+4$ gives $T(16)=3\cdot2+3=9$.

**Gosper Seven-Cycle.** The seven segments of the curve generator give $m=7$ [5].
$$
a=(1,2,2,1,10,5,13),\qquad b=(0,15,15,14,19,12,1).
$$
The conjecture is that every positive integer enters $2\to15\to19\to22\to21\to3\to14\to2$.

**Menger Sponge Six-Cycle.** The sponge retains 20 of 27 subcubes, each at linear scale $1/3$, giving $m=20$ [6]. The coefficients are
$$
\begin{aligned}
a={}&(1,9,31,13,32,39,6,13,7,23,1,6,16,7,39,15,3,8,7,15),\\
b={}&(0,18,14,8,26,33,54,53,43,10,52,13,6,58,8,46,48,37,25,21).
\end{aligned}
$$
The conjecture is that every positive integer enters $46\to66\to72\to54\to86\to78\to46$.

The geometry determines the branch count in these examples. The multipliers and offsets were selected by computational search. In particular, reusing the modulus of the earlier Hexaflake map for Gosper lets us compare two different rules at the same branch count. The explicit cycle lengths already distinguish these two designated cycles. The scale and placement of copies in the geometric generator do not impose the arithmetic transitions.

## 2. Exact cycle checks and finite experiments

| Map | Starts tested | Maximum entry time | Least start attaining it |
| --- | ---: | ---: | ---: |
| Pentaflake | 1,000,000 | 48 | 632,822 |
| Gosper | 1,000,000 | 50 | 381,128 |
| Menger sponge | 1,000,000 | 60 | 829,163 |

The supplied Python program uses integer quotient and remainder operations at each step. For each start from 1 through 1,000,000, it iterates until an element of the designated cycle is first visited, assigning time zero to initial points on that cycle. It tests entry within a fixed limit of 1,000 checks including the initial point. Every run ends well inside this limit. It checks each listed cycle edge separately. The entries along each orbit before closure are distinct within the displayed cycle, which gives its exact least period.

For a residue word $w$ of length $k$, the corresponding composition is $(A n+B)/M$ on starts that actually follow $w$, where $M=m^k$. Start with $(A,B,M)=(1,0,1)$ and update it to $(a_rA,a_rB+c_rM,mM)$ at the next residue $r$. In cycle order beginning at the indicated least member, the triples $(A,B,M)$ are $(72,7704,7776)$, $(40,1647006,823543)$, and $(943488,2900599552,64000000)$. They give fixed points $B/(M-A)$ equal to $1,2,46$, respectively. A slope below one along a chosen word gives information on that affine composition only. Perturbations of the starting integer can change the branch word.

For each modulus we enumerate every residue word of length one through four, including words which no positive integer follows. When $A\ne M$, a positive integral candidate must equal $B/(M-A)$, and the program checks its actual itinerary and closure. When $A=M$ and $B\ne0$, a fixed point is impossible. No identity composition occurs among the audited words. The search covers 1,554, 2,800, and 168,420 words for the three maps, respectively. No word returns a positive integer, so no positive cycle has period at most four. This exclusion holds for all starts, whereas the million-start experiment bounds the tested starting values.

## 3. Arbitrarily long initial growth and the proof target

Use residue 2, 4, and 2 respectively. The branch multipliers 7, 10, and 31 are each coprime to the corresponding modulus and greater than it. On the chosen branch $T(n)-n=(a_r-m)q+b_r-r>0$.

For a chosen branch with multiplier $a$, suppose $n$ follows that branch for $k$ steps. Adding $j m^k$ to $n$ preserves its first $k$ residues and changes its iterate at time $k$ by $j a^k$. This follows by applying the affine branch successively to differences divisible by $m$. With $0\le j<m$, exactly one value of $j$ makes the next residue equal to the chosen residue, because $a^k$ is invertible modulo $m$. Beginning with the residue itself gives, by induction, a progression of starting values for each finite run length. Each progression includes starts above the largest cycle element. Their entry times are therefore unbounded as a function of the start. This argument uses coprimality of the chosen branch only. The composite-modulus examples contain other branches with multipliers sharing factors with the modulus, so it would be incorrect to assert a bijection between all residue words and all residue classes for these two maps.

A useful exact target is descent outside the designated cycle. If every positive integer outside it eventually enters it or reaches a smaller positive integer, then strong induction proves universal entry. Conversely, universal entry implies that descent-or-entry condition. A counterexample either joins another cycle or has an unbounded orbit, since every bounded sequence of integer iterates must repeat. The short-cycle exclusion and finite simulations leave both kinds of counterexample possible beyond the audited ranges.

## 4. Prior art and reproducibility

These are residue-class-wise affine maps, an established class in generalized Collatz research. Lagarias surveys the classical problem and its generalizations [2]. Matthews studies generalized maps through residue-class processes and Borel measures [3]. A targeted search used the three proposed fractal-and-cycle names, distinctive cycle fragments, and combinations of generalized Collatz and residue-class terminology. The sources examined gave antecedents for the class but did not identify these exact coefficient sets or their specified universal-entry conjectures. The check is limited to those sources and search terms. It does not exclude unindexed examples or equivalent rules under a different presentation.

The [SciLayer source directory](https://github.com/ilakkmanoharan/SciLayer/tree/main/content/articles/three-fractal-inspired-collatz-maps) contains the exact simulator and JSON results. Running the Python script regenerates the full audit without third-party packages. OpenAI Codex assisted with literature searches, drafting, simulation code, and typesetting.

## References

1. I. Manoharan, [Collatz Research Survey and Eight Fractal-Inspired Cycle Conjectures](https://doi.org/10.5281/zenodo.25025763), 2026.
2. J. C. Lagarias, [The 3x+1 Problem: An Overview](https://arxiv.org/abs/2111.02635).
3. K. R. Matthews, [Some Borel measures associated with the generalized Collatz mapping](https://doi.org/10.4064/cm-63-2-191-202), Colloquium Mathematicum 63 (1992), 191–202.
4. E. W. Weisstein, [Pentaflake](https://mathworld.wolfram.com/Pentaflake.html), MathWorld.
5. C. H. Séquin, [Bridges conference paper on the Gosper curve](https://people.eecs.berkeley.edu/~sequin/PAPERS/2021_FASE_Gosper.pdf), 2021.
6. [The Construction of the Origami Level-n Menger Sponge Complement by the PJS Technique](https://doi.org/10.3390/cryst11050468), Crystals 11 (2021), 468.
