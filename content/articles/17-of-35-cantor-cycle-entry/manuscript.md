# The 17-of-35 Cantor Cycle-Entry Conjecture

**Ilakkuvaselvi Manoharan** · Independent Researcher, Naperville, Illinois, USA

[ORCID 0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416)

December 10, 2026 · Research preprint

## Abstract

We define a residue-affine map on the positive integers and ask whether every orbit enters its designated cycle of period 9. Exact enumeration excludes competing positive cycles of least period at most 6. Every start through one million reaches the designated cycle. Universal entry remains open.

## Rule and conjecture

In base 35, retain the 17 digits 0, 2, ..., 32 at every stage of a Cantor construction. The retained-digit count motivates the modulus 17. The geometry motivates the branch count. The arithmetic coefficients specify the dynamics. For a positive integer $n=mq+r$ with $0\le r<m$, set $T(n)=a_rq+b_r$. Here $m=17$, $a=(1, 21, 4, 15, 12, 7, 8, 8, 2, 4, 4, 7, 3, 15, 7, 14, 5)$, and $b=(0, 16, 14, 34, 28, 2, 19, 6, 5, 33, 28, 14, 7, 4, 28, 3, 11)$, with entries indexed from zero. These coefficients give positive outputs on positive inputs. Every positive orbit is conjectured to enter the cycle $\mathcal C$ below.

## Exact cycle

18 → 37 → 64 → 49 → 31 → 35 → 58 → 30 → 19 → 18. Direct substitution checks each consecutive pair. All 9 pre-return entries are distinct, so the least period is 9. Its residue word is (1, 3, 13, 15, 14, 1, 7, 13, 2). The return map on this word is $(An+B)/D$ with $(A,B,D)=(4667544000, 2050565984946, 118587876497)$. In particular, $(D-A)\,18=B$. The cycle omits 1, so universal hitting of 1 is false. The orbit of 1 joins the cycle at 35 along 1→16→11→14→28→21→40→35.

## Exhaustive bounded cycle check

On a residue $r$, write the step as $(a_r n+d_r)/m$, where $d_r=mb_r-ra_r$. Start with $(A,B,D)=(1,0,1)$. Appending $r$ gives $(a_rA,a_rB+d_rD,mD)$. For a word to close, its starting value must satisfy $(D-A)n=B$. Since $m$ is prime or a prime power and every multiplier is coprime to $m$, $A$ is coprime to $m$ while $D$ is divisible by $m$. Hence each nonempty word has at most one candidate. Check positivity, integrality, and replay of the prescribed residues. All 25,646,166 words of lengths 1 through 6 were enumerated in GitHub Codespaces. No word produced a positive periodic point. The designated cycle has least period above the enumeration bound and was checked separately by substitution.

## Arbitrarily long initial growth

The residue-one branch has multiplier 21, coprime to 17, and slope greater than one. For a prescribed run of $k$ residue-one steps, each valid class modulo $m^j$ has exactly one lift modulo $m^{j+1}$ whose next iterate has residue one. Indeed, increasing the initial value by $m^j$ increases its $j$-th iterate by the $j$-th power of the residue-one multiplier, which is a unit modulo $m$. Thus there are arbitrarily large starts with $k$ successive residue-one steps for each $k$. Taking the start above the largest cycle member makes all these steps strictly increasing and outside the cycle.

## Finite orbit check and open question

All 1,000,000 starts entered the cycle. The maximum first-entry time was 35, attained at 985695. First-entry time counts individual map steps, with zero used for starts already on the cycle. The tests leave open longer competing cycles and unbounded trajectories. Writing $M=64$ for the largest cycle point, universal entry is equivalent to every $n>M$ having some later iterate strictly below $n$. Necessity follows from eventual entry. For sufficiency, apply strong induction using the verified entries for all starts at most $M$.

## References and reproducibility

- [Twelve Fractal-Inspired Collatz-Type Maps](https://sci-layer.vercel.app/articles/twelve-fractal-inspired-collatz-type-maps)
- [Collatz Research Survey and Eight Fractal-Inspired Cycle Conjectures](https://sci-layer.vercel.app/articles/collatz-research-survey-and-eight-cycle-conjectures)

OpenAI Codex assisted with the bounded computations and manuscript preparation. The reproducibility source and execution results are included with this preprint.
