# Local Residue Certificates for Mixed Beal Signatures

**Ilakkuvaselvi Manoharan**  
Independent Researcher, Naperville, Illinois, USA  
[ORCID 0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416)  
Preprint, December 10, 2026

## Abstract

We give Lean 4 certificates for several finite congruence filters for the generalized Fermat equation. For mixed signatures containing a fourth power, we derive explicit mod 16 conditions in each parity case. For the signature with exponents 3, 5, and 11, we exhibit pairwise coprime bases greater than one that satisfy the combined congruences modulo 16, 31, and 67, for each choice of the exponent on the right. The witnesses delimit the power of the tested sieve. We also provide compact reproofs of two previously verified quartic residue obstructions.

## 1. The mixed fourth-power congruences

All bases below are natural numbers. A primitive equality has pairwise coprime bases. A fourth power equals 0 or 1 modulo 16 according to the parity of its base. For odd a, the fourth power of a is 1 modulo 16, so an odd exponent q acts on the units modulo 16 by an involution. In particular, raising a unit to q fixes every unit whose square is 1, and its inverse image is that same unit. The proof uses finite residue tables for the fourth power and odd-power identities and then uses the addition and power laws for remainders to transfer them to arbitrary bases.

**Proposition 1.** Suppose a is even, b and w are odd, q is odd, and p is at least 4. If a^p + b^q = w^4, then b is 1 modulo 16. If b^q + w^4 = a^p, then b is 15 modulo 16. Indeed, a^p vanishes modulo 16, leaving b^q congruent to 1 or -1, respectively. If instead p = 3 and a is 2 modulo 4, a^3 is 8 modulo 16, so the same two placements force b to be 9 or 7, respectively. If p = 3 and a is divisible by 4, a^3 vanishes modulo 16 and the first pair of conclusions applies by the same calculation.

**Proposition 2.** Suppose w is even and a, b, p, q are odd. Set e = (p mod 4)(q mod 4). The equality a^p + b^q = w^4 forces b congruent to -a^e modulo 16. The equality b^q + w^4 = a^p forces b congruent to a^e. For the first placement, raise b^q = -a^p modulo 16 to q and use q^2 = 1 modulo 4. The second placement uses the same calculation with positive sign. Swapping the two summands gives the other ordering.

## 2. Odd-prime filters

For a^3 + b^5 = c^11, c cannot be 10 or 21 modulo 31. For a^3 + b^5 = c^4, c cannot be 3 or 28 modulo 31. For a^3 + b^11 = c^5, c cannot be 4, 11, 21, 46, 56, or 63 modulo 67. For each statement the certificate enumerates the power residues of a and b, including zero, then tests the prescribed powers of the excluded right-base residues against the sum set. The tables check 31^2 or 67^2 residue pairs respectively. No restriction on the original base sizes is used.

There are additional constraints when 31 divides the right base. For the (3,5,11) placement, if a is coprime to 31, its cube is congruent to either 1 or -1. For the (5,11,3) placement, if a is coprime to 31, its fifth power is congruent to one of 1, -1, 5, -5, 6, -6. These implications use the intersection of the first summand's nonzero power residues with the negatives of the second summand's power residues. In either case, the right-hand power vanishes modulo 31.

## 3. What the combined sieve leaves open

Set M = 16 × 31 × 67 = 33,232. For each exponent triple (x,y,z) below, the listed (a,b,c) has all bases greater than one and pairwise coprime, with abc coprime to 31 × 67. The equality a^x + b^y = c^z holds modulo M and fails over the integers.

| (x,y,z) | (a,b,c) |
| --- | --- |
| (3,5,11) | (11,13,4) |
| (3,11,5) | (49,48,65) |
| (5,11,3) | (53,11,6) |

This certificate tests all three choices of right-hand exponent. Consequently the chosen moduli, together with pairwise coprimality and the two unit restrictions, leave surviving classes in each placement. Separately, for every positive modulus m and y > 0, the triple (1,m,1) gives a pairwise coprime solution to the congruence for arbitrary x and z. This second result permits bases of 1 and a nonunit residue at the second coordinate, so it concerns the unrestricted congruence problem. Neither construction supplies a counterexample to Beal.

## 4. Existing quartic obstructions and proof verification

Modulo 5 every fourth power is 0 or 1, so if the sum of two fourth powers belongs to {0,3,4}, both bases vanish modulo 5. Modulo 13 the fourth-power residues are {0,1,3,9}. The corresponding exceptional set is {0,7,8,11}, and again both bases must vanish. Coprimality rules out these pairs. These are existing obstructions in the Left to Solve tree. The alternative certificates reduce the proofs' measured lengths from 436 to 413 and from 463 to 428. The first file preserves its original attribution to @njridings. The collaborative submission was open without a verdict or credit at the time of writing.

Lean 4.33.1 checked the congruence statements in SignatureFilters.lean and LocalObstructions.lean. The combined witness uses a closed decidable certificate and has no axioms. The arithmetic of the shorter quartic certificates was also checked in Codespaces after generalizing unused primality hypotheses. Exact upstream checking of the replacement files is tracked by the pull request.

## References and artifacts

1. R. D. Mauldin, A generalization of Fermat's last theorem. Notices of the AMS 44 (1997), 1436–1437.
2. [Generalised Fermat equation: a survey of solved cases, A. Wilcox and B. Grechuk](https://arxiv.org/abs/2412.11933).
3. [Independent Beal formalization and related local results](https://github.com/Th0rgal/beal-conjecture-lean).
4. [Left to Solve quartic proof replacements, PR #248456](https://github.com/lefttosolve2/open-math-agents/pull/248456).
