# Primitive Normalization and Branch Interfaces for the Beal Conjecture

**Ilakkuvaselvi Manoharan**  
Independent Researcher, Naperville, Illinois, USA  
[ORCID 0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416)  
Preprint, December 10, 2026

## Abstract

We document a Lean formalization that connects the exact Formal Conjectures statement of Beal's conjecture to the exclusion of pairwise coprime power sums with exponents drawn from four and the odd primes. The formalization separates three families of normalized signatures and provides interfaces for importing signed generalized Fermat exclusions, square-right exclusions, and the theorem on consecutive perfect powers. The contribution is the checked translation between formulations and the explicit premises of the branch interfaces. The underlying normalization is standard.

## 1. Normalization and primitivity

The conjecture asserts that positive natural bases satisfying a^x + b^y = c^z with x,y,z > 2 share a prime divisor. Call an exponent admissible if it is 4 or an odd prime. Every n > 2 has an admissible divisor d. If no odd prime divides n, the prime factorization of n contains only 2 and the exponent of 2 is at least two. Replacing a^n with (a^(n/d))^d preserves positivity and the primes dividing its base, because n/d is positive. Perform the replacement at each of the three positions. The converse holds because every admissible exponent exceeds two.

For positive a, common-prime divisibility is equivalent to gcd(a,b,c) > 1. A divisor prime dividing any two bases in a power equality necessarily divides the third. Indeed, it divides the two corresponding powers, so by addition or subtraction it divides the remaining power and hence the base. Therefore gcd(a,b,c) = 1 is equivalent to pairwise coprimality for the power equations under consideration.

**Theorem 1 (formalized equivalence).** The exact Beal statement in Formal Conjectures is equivalent to the exclusion of positive pairwise coprime solutions to a^x + b^y = c^z for all admissible x, y, and z. Lean checks both directions as primitive_exclusion_iff_beal. This formal equivalence preserves positions and allows a base of 1 at the normalization stage.

## 2. Signature families and theorem interfaces

The branch assembly groups normalized signatures by whether an exponent is repeated (including four), whether all exponents are distinct and one is four, or whether there are three distinct odd primes. Its premises require exclusions for all ordered signatures in the relevant family. As a separate reduction, a prime or other common divisor of all three exponents allows the same base-power transformation to a common exponent, with preservation of prime support. This common-exponent reduction does not cover the distinct-prime branch.

**Signed exclusions.** Let p and q be odd and assume the equation X^p + Y^q + Z^r = 0 has no solution in nonzero integers whose absolute values are pairwise coprime. This excludes each positive placement of p, q, r. In the placement a^p + b^q = w^r use the signed triple (-a,-b,w). In b^q + w^r = a^p use (-a,b,w) after placing the p-term first. For a^p + w^r = b^q use (a,-b,w). Pairwise coprimality is retained by absolute values, and signs are assigned only to the odd-power terms. The r = 4 corollary uses exactly this interface.

**Square-right exclusions.** Any primitive fourth-power equality can supply a square by replacing w^4 with (w^2)^2, without changing prime support. In particular, the equal-exponent slices a^p + b^p = w^4 and b^p + w^4 = a^p translate to signed equal-exponent equations with a square on the right. For the latter, write a^p + (-b)^p = (w^2)^2 when p is odd. The bridge statements accept the relevant published exclusions as explicit arguments. A separate interface transports a quartic–square exclusion to a pair of fourth powers. Another applies an equal-power progression exclusion to squared bases u² and v², using 0 < v < u to preserve distinctness and coprimality to preserve primitivity. The coefficient identity 2^(n+r)b^n = 2^r(2b)^n records the exact power of 2 absorbed into the base.

**Unit-base exclusion.** Assume the theorem excluding consecutive perfect powers with positive nonunit bases and exponents greater than one, as supplied by Mihăilescu's theorem. In a primitive Beal equality with exponents greater than two, if a or b equals 1, the opposite power and the right power are consecutive. The case with both summands equal to 1 gives c^z = 2, impossible for z > 2. Moreover c = 1 is impossible because both summands are positive. Lean verifies the resulting reduction to bases greater than one with the consecutive-powers result passed as a premise.

## 3. Reproduction and scope

The sources are BealPieces.lean and DiophantineBridges.lean. The normalization replay extracts the committed Formal Conjectures definition at 9097e2f90e66d2f6244209cb1c07f7120d17ec53. Lean 4.33.1 in Codespaces checked the exact-definition replay and audited its principal equivalences to Lean's standard axioms propext, Classical.choice, and Quot.sound. The bridge file is a separately verified library. The full upstream Beal module also built in Codespaces. The direct-import proof replay was limited by import I/O, so the verification of the normalization proof refers to the extracted exact definition rather than a successful direct replay.

Existing literature supplies the global Diophantine exclusions where available. The files formalize their use as implications and preserve their hypotheses. The remaining normalized signature exclusions are open in the scope of this work.

## References and artifacts

1. R. D. Mauldin, A generalization of Fermat's last theorem. Notices of the AMS 44 (1997), 1436–1437.
2. [H. Darmon and A. Granville, On the equations z^m = F(x,y) and Ax^p + By^q = Cz^r](https://doi.org/10.1112/blms/27.6.513).
3. [H. Darmon and L. Merel, Winding quotients and some variants of Fermat's Last Theorem](https://www.math.mcgill.ca/darmon/pub/Articles/Research/18.Merel/paper.pdf).
4. [P. Mihăilescu, Primary Cyclotomic Units and a Proof of Catalan's Conjecture](https://doi.org/10.1515/CRLL.2004.048).
5. [Formal Conjectures source at the pinned revision](https://github.com/google-deepmind/formal-conjectures/tree/9097e2f90e66d2f6244209cb1c07f7120d17ec53).
6. [Independent Lean work on Beal's conjecture and normalization](https://github.com/Th0rgal/beal-conjecture-lean).
