# The 19-of-39 Cantor Cycle-Entry Conjecture

**Ilakkuvaselvi Manoharan** · Independent Researcher, Naperville, Illinois, USA

[ORCID 0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416)

December 10, 2026 · Research preprint

## Abstract

We define a residue-affine map on the positive integers and ask whether every orbit enters its designated cycle of period 12. Exact enumeration excludes competing positive cycles of least period at most 6. Every start through one million reaches the designated cycle. Universal entry remains open.

## Rule and conjecture

In base 39, retain the 19 digits 0, 2, ..., 36 at every stage of a Cantor construction. The retained-digit count motivates the modulus 19. The geometry motivates the branch count. The arithmetic coefficients specify the dynamics. For a positive integer $n=mq+r$ with $0\le r<m$, set $T(n)=a_rq+b_r$. Here $m=19$, $a=(1, 22, 3, 3, 5, 9, 2, 16, 13, 4, 13, 2, 2, 4, 16, 5, 2, 8, 5)$, and $b=(0, 12, 7, 37, 6, 30, 13, 18, 5, 27, 23, 19, 20, 21, 13, 17, 2, 26, 3)$, with entries indexed from zero. These coefficients give positive outputs on positive inputs. Every positive orbit is conjectured to enter the cycle $\mathcal C$ below.

## Exact cycle

1 → 12 → 20 → 34 → 22 → 40 → 13 → 21 → 10 → 23 → 11 → 19 → 1. Direct substitution checks each consecutive pair. All 12 pre-return entries are distinct, so the least period is 12. Its residue word is (1, 12, 1, 15, 3, 2, 13, 2, 10, 4, 11, 0). The return map on this word is $(An+B)/D$ with $(A,B,D)=(67953600, 2213314851112561, 2213314919066161)$. In particular, $(D-A)\,1=B$. The designated cycle contains 1, so universal cycle entry is equivalent to universal hitting of 1.

## Exhaustive bounded cycle check

On a residue $r$, write the step as $(a_r n+d_r)/m$, where $d_r=mb_r-ra_r$. Start with $(A,B,D)=(1,0,1)$. Appending $r$ gives $(a_rA,a_rB+d_rD,mD)$. For a word to close, its starting value must satisfy $(D-A)n=B$. Since $m$ is prime or a prime power and every multiplier is coprime to $m$, $A$ is coprime to $m$ while $D$ is divisible by $m$. Hence each nonempty word has at most one candidate. Check positivity, integrality, and replay of the prescribed residues. All 49,659,540 words of lengths 1 through 6 were enumerated in GitHub Codespaces. No word produced a positive periodic point. The designated cycle has least period above the enumeration bound and was checked separately by substitution.

## Arbitrarily long initial growth

The residue-one branch has multiplier 22, coprime to 19, and slope greater than one. For a prescribed run of $k$ residue-one steps, each valid class modulo $m^j$ has exactly one lift modulo $m^{j+1}$ whose next iterate has residue one. Indeed, increasing the initial value by $m^j$ increases its $j$-th iterate by the $j$-th power of the residue-one multiplier, which is a unit modulo $m$. Thus there are arbitrarily large starts with $k$ successive residue-one steps for each $k$. Taking the start above the largest cycle member makes all these steps strictly increasing and outside the cycle.

## Finite orbit check and open question

All 1,000,000 starts entered the cycle. The maximum first-entry time was 28, attained at 655083. First-entry time counts individual map steps, with zero used for starts already on the cycle. The tests leave open longer competing cycles and unbounded trajectories. Writing $M=40$ for the largest cycle point, universal entry is equivalent to every $n>M$ having some later iterate strictly below $n$. Necessity follows from eventual entry. For sufficiency, apply strong induction using the verified entries for all starts at most $M$.

## References and reproducibility

- [Twelve Fractal-Inspired Collatz-Type Maps](https://sci-layer.vercel.app/articles/twelve-fractal-inspired-collatz-type-maps)
- [Collatz Research Survey and Eight Fractal-Inspired Cycle Conjectures](https://sci-layer.vercel.app/articles/collatz-research-survey-and-eight-cycle-conjectures)

OpenAI Codex assisted with the bounded computations and manuscript preparation. The reproducibility source and execution results are included with this preprint.
