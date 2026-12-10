# The Revised Peano Cycle-Entry Conjecture

**Ilakkuvaselvi Manoharan** · Independent Researcher, Naperville, Illinois, USA

[ORCID 0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416)

December 10, 2026 · Research preprint

## Abstract

We define a residue-affine map on the positive integers and ask whether every orbit enters its designated cycle of period 7. Exact enumeration excludes competing positive cycles of least period at most 8. Every start through one million reaches the designated cycle. Universal entry remains open.

## Rule and conjecture

The nine-subdivision construction of the Peano curve motivates the modulus 9. The geometry motivates the branch count. The arithmetic coefficients specify the dynamics. For a positive integer $n=mq+r$ with $0\le r<m$, set $T(n)=a_rq+b_r$. Here $m=9$, $a=(1, 11, 5, 4, 7, 2, 8, 5, 4)$, and $b=(0, 11, 13, 9, 3, 3, 2, 6, 7)$, with entries indexed from zero. These coefficients give positive outputs on positive inputs. Every positive orbit is conjectured to enter the cycle $\mathcal C$ below.

## Exact cycle

2 → 13 → 10 → 22 → 17 → 11 → 18 → 2. Direct substitution checks each consecutive pair. All 7 pre-return entries are distinct, so the least period is 7. Its residue word is (2, 4, 1, 4, 8, 2, 0). The return map on this word is $(An+B)/D$ with $(A,B,D)=(53900, 9458138, 4782969)$. In particular, $(D-A)\,2=B$. An earlier rule used $b_4=1$ and had the separate cycle 10→22→15→10. The revision $b_4=3$ sends 22 to 17 and yields the designated seven-cycle. It excludes 1, although 1→11 joins it. Thus universal hitting of 1 fails even if the universal cycle-entry conjecture holds.

## Exhaustive bounded cycle check

On a residue $r$, write the step as $(a_r n+d_r)/m$, where $d_r=mb_r-ra_r$. Start with $(A,B,D)=(1,0,1)$. Appending $r$ gives $(a_rA,a_rB+d_rD,mD)$. For a word to close, its starting value must satisfy $(D-A)n=B$. Since $m$ is prime or a prime power and every multiplier is coprime to $m$, $A$ is coprime to $m$ while $D$ is divisible by $m$. Hence each nonempty word has at most one candidate. Check positivity, integrality, and replay of the prescribed residues. All 48,427,560 words of lengths 1 through 8 were enumerated in GitHub Codespaces. Rotations and repetitions were identified by their least-period cycles. The only positive cycle in the range was the designated cycle.

## Finite orbit check and open question

All 1,000,000 starts entered the cycle. The maximum first-entry time was 45, attained at 713463. First-entry time counts individual map steps, with zero used for starts already on the cycle. The tests leave open longer competing cycles and unbounded trajectories. Writing $M=22$ for the largest cycle point, universal entry is equivalent to every $n>M$ having some later iterate strictly below $n$. Necessity follows from eventual entry. For sufficiency, apply strong induction using the verified entries for all starts at most $M$.

## References and reproducibility

- [Geometric construction](https://www.mdpi.com/2073-8993/17/3/455)
- [Twelve Fractal-Inspired Collatz-Type Maps](https://sci-layer.vercel.app/articles/twelve-fractal-inspired-collatz-type-maps)
- [Collatz Research Survey and Eight Fractal-Inspired Cycle Conjectures](https://sci-layer.vercel.app/articles/collatz-research-survey-and-eight-cycle-conjectures)

OpenAI Codex assisted with the bounded computations and manuscript preparation. The reproducibility source and execution results are included with this preprint.
