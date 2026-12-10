# The 23-of-47 Cantor Cycle-Entry Conjecture

**Ilakkuvaselvi Manoharan** · Independent Researcher, Naperville, Illinois, USA

[ORCID 0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416)

December 10, 2026 · Research preprint

## Abstract

We define a residue-affine map on the positive integers and ask whether every orbit enters its designated cycle of period 9. Exact enumeration excludes competing positive cycles of least period at most 5. Every start through one million reaches the designated cycle. Universal entry remains open.

## Rule and conjecture

In base 47, retain the 23 digits 0, 2, ..., 44 at every stage of a Cantor construction. The retained-digit count motivates the modulus 23. The geometry motivates the branch count. The arithmetic coefficients specify the dynamics. For a positive integer $n=mq+r$ with $0\le r<m$, set $T(n)=a_rq+b_r$. Here $m=23$, $a=(1, 26, 18, 14, 15, 21, 15, 2, 14, 4, 12, 18, 12, 18, 7, 10, 10, 4, 18, 14, 8, 2, 2)$, and $b=(0, 24, 16, 14, 39, 10, 10, 17, 25, 17, 24, 24, 42, 37, 17, 8, 3, 19, 26, 23, 9, 8, 12)$, with entries indexed from zero. These coefficients give positive outputs on positive inputs. Every positive orbit is conjectured to enter the cycle $\mathcal C$ below.

## Exact cycle

1 → 24 → 50 → 69 → 3 → 14 → 17 → 19 → 23 → 1. Direct substitution checks each consecutive pair. All 9 pre-return entries are distinct, so the least period is 9. Its residue word is (1, 1, 4, 0, 3, 14, 17, 19, 0). The return map on this word is $(An+B)/D$ with $(A,B,D)=(55648320, 1801097013143, 1801152661463)$. In particular, $(D-A)\,1=B$. The designated cycle contains 1, so universal cycle entry is equivalent to universal hitting of 1.

## Exhaustive bounded cycle check

On a residue $r$, write the step as $(a_r n+d_r)/m$, where $d_r=mb_r-ra_r$. Start with $(A,B,D)=(1,0,1)$. Appending $r$ gives $(a_rA,a_rB+d_rD,mD)$. For a word to close, its starting value must satisfy $(D-A)n=B$. Since $m$ is prime or a prime power and every multiplier is coprime to $m$, $A$ is coprime to $m$ while $D$ is divisible by $m$. Hence each nonempty word has at most one candidate. Check positivity, integrality, and replay of the prescribed residues. All 6,728,903 words of lengths 1 through 5 were enumerated in GitHub Codespaces. No word produced a positive periodic point. The designated cycle has least period above the enumeration bound and was checked separately by substitution.

## Arbitrarily long initial growth

The residue-one branch has multiplier 26, coprime to 23, and slope greater than one. For a prescribed run of $k$ residue-one steps, each valid class modulo $m^j$ has exactly one lift modulo $m^{j+1}$ whose next iterate has residue one. Indeed, increasing the initial value by $m^j$ increases its $j$-th iterate by the $j$-th power of the residue-one multiplier, which is a unit modulo $m$. Thus there are arbitrarily large starts with $k$ successive residue-one steps for each $k$. Taking the start above the largest cycle member makes all these steps strictly increasing and outside the cycle.

## Finite orbit check and open question

All 1,000,000 starts entered the cycle. The maximum first-entry time was 38, attained at 813975. First-entry time counts individual map steps, with zero used for starts already on the cycle. The tests leave open longer competing cycles and unbounded trajectories. Writing $M=69$ for the largest cycle point, universal entry is equivalent to every $n>M$ having some later iterate strictly below $n$. Necessity follows from eventual entry. For sufficiency, apply strong induction using the verified entries for all starts at most $M$.

## References and reproducibility

- [Twelve Fractal-Inspired Collatz-Type Maps](https://sci-layer.vercel.app/articles/twelve-fractal-inspired-collatz-type-maps)
- [Collatz Research Survey and Eight Fractal-Inspired Cycle Conjectures](https://sci-layer.vercel.app/articles/collatz-research-survey-and-eight-cycle-conjectures)

OpenAI Codex assisted with the bounded computations and manuscript preparation. The reproducibility source and execution results are included with this preprint.
