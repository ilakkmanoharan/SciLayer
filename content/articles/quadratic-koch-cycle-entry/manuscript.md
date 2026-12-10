# The Quadratic Koch Cycle-Entry Conjecture

**Ilakkuvaselvi Manoharan** · Independent Researcher, Naperville, Illinois, USA

[ORCID 0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416)

December 10, 2026 · Research preprint

## Abstract

We define a residue-affine map on the positive integers and ask whether every orbit enters its designated cycle of period 6. Exact enumeration excludes competing positive cycles of least period at most 10. Every start through one million reaches the designated cycle. Universal entry remains open.

## Rule and conjecture

The five-segment quadratic Koch generator motivates the modulus 5. The geometry motivates the branch count. The arithmetic coefficients specify the dynamics. For a positive integer $n=mq+r$ with $0\le r<m$, set $T(n)=a_rq+b_r$. Here $m=5$, $a=(1, 7, 3, 2, 4)$, and $b=(0, 7, 9, 5, 1)$, with entries indexed from zero. These coefficients give positive outputs on positive inputs. Every positive orbit is conjectured to enter the cycle $\mathcal C$ below.

## Exact cycle

1 → 7 → 12 → 15 → 3 → 5 → 1. Direct substitution checks each consecutive pair. All 6 pre-return entries are distinct, so the least period is 6. Its residue word is (1, 2, 2, 0, 3, 0). The return map on this word is $(An+B)/D$ with $(A,B,D)=(126, 15499, 15625)$. In particular, $(D-A)\,1=B$. Because the designated cycle contains 1, universal cycle entry is equivalent to universal hitting of 1.

## Exhaustive bounded cycle check

On a residue $r$, write the step as $(a_r n+d_r)/m$, where $d_r=mb_r-ra_r$. Start with $(A,B,D)=(1,0,1)$. Appending $r$ gives $(a_rA,a_rB+d_rD,mD)$. For a word to close, its starting value must satisfy $(D-A)n=B$. Since $m$ is prime or a prime power and every multiplier is coprime to $m$, $A$ is coprime to $m$ while $D$ is divisible by $m$. Hence each nonempty word has at most one candidate. Check positivity, integrality, and replay of the prescribed residues. All 12,207,030 words of lengths 1 through 10 were enumerated in GitHub Codespaces. Rotations and repetitions were identified by their least-period cycles. The only positive cycle in the range was the designated cycle.

## Finite orbit check and open question

All 1,000,000 starts entered the cycle. The maximum first-entry time was 50, attained at 715111. First-entry time counts individual map steps, with zero used for starts already on the cycle. The tests leave open longer competing cycles and unbounded trajectories. Writing $M=15$ for the largest cycle point, universal entry is equivalent to every $n>M$ having some later iterate strictly below $n$. Necessity follows from eventual entry. For sufficiency, apply strong induction using the verified entries for all starts at most $M$.

## References and reproducibility

- [Geometric construction](https://forefractal.com/theory/catalogue/)
- [Twelve Fractal-Inspired Collatz-Type Maps](https://sci-layer.vercel.app/articles/twelve-fractal-inspired-collatz-type-maps)
- [Collatz Research Survey and Eight Fractal-Inspired Cycle Conjectures](https://sci-layer.vercel.app/articles/collatz-research-survey-and-eight-cycle-conjectures)

OpenAI Codex assisted with the bounded computations and manuscript preparation. The reproducibility source and execution results are included with this preprint.
