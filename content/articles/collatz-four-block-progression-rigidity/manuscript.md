# Arithmetic Progression Rigidity for Four Expanding Collatz Blocks

Ilakkuvaselvi Manoharan  
Independent Researcher, Naperville, Illinois, USA  
[ORCID 0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416)

December 12, 2026 · Version 1 · Preprint

## Abstract

We study the starts whose consecutive aligned five-step parity words for the shortcut Collatz map belong to the four-word family 11110, 11101, 11011, 10111. If three equally spaced starts survive \(B\ge 1\) blocks, their gap is divisible by \(4\cdot32^{B-1}\). We prove the exact normalized gap classes modulo 32 and count \(2\cdot4^{B-1}\) ordered nonconstant three-term progressions among the surviving residues modulo \(32^B\). A test on the first block modulo 64 drives the proof. Lean 4.33.1 verifies midpoint propagation, the divisibility theorem, and the resulting exclusion of infinite surviving progressions. The exact all-depth count is proved on paper. The existence of a single infinite survivor and the Collatz conjecture remain open.

## 1. The four-block family

Set \(T(n)=n/2\) when \(n\) is even and \(T(n)=(3n+1)/2\) when \(n\) is odd. The parity word of a five-step block consists of the parities of its five inputs. A start **survives \(B\) blocks** if, at times \(0,5,\ldots,5(B-1)\), its next parity word belongs to \(W=\{11110,11101,11011,10111\}\).

Finite parity words determine binary residue classes, a classical viewpoint in the study of stopping times [1]. The specific family \(W\) was used to certify a 15-block minimum [2]. The study of arithmetic progressions here follows a rigidity question from the author's work on a generalized Hilbert-map Collatz system [3]. The [shared research analysis](https://chatgpt.com/share/6b1de3ca-1754-83ea-9fb8-9722054e00f9) proposed the gap bound and enumerated the first five depths. We give a modulo-64 proof and determine the count at every depth.

| Parity word | Start \(r\pmod{32}\) | \(T^5(r)\) | Start modulo 64 if the next input is odd |
| --- | ---: | ---: | ---: |
| 11101 | 7 | 20 | 39 |
| 10111 | 9 | 26 | 41 |
| 11110 | 15 | 40 | 47 |
| 11011 | 27 | 71 | 27 |

The residue class of the input modulo \(2^k\) determines the first \(k\) parities. Indeed, adding \(2^k q\) changes the output of the first step by \(2^{k-1}q\) on an even input and by \(3\cdot2^{k-1}q\) on an odd input. The same argument applies recursively. Checking the 32 representatives gives the four allowed residues in the table. Each has four odd inputs in its block. The shift calculation therefore gives

\[
T^5(32q+r)=81q+T^5(r)
\]

for each allowed \(r\) and \(q\ge0\). In particular, the allowed block strictly increases every positive start in its domain.

## 2. Midpoint propagation

**Lemma.** Suppose \(a,a+d,a+2d\) survive at least two blocks, with \(a,d\) nonnegative integers. Then their initial residues agree modulo 64. After one block they form an arithmetic progression with gap \(81d/32\).

**Proof.** Every allowed block begins odd. The affine formula and the table show that each of the three initial residues modulo 64 belongs to \(A=\{27,39,41,47\}\). The ten unordered pair sums from \(A\), including repetitions, are pairwise distinct modulo 64. Their residues, in increasing order, are \(2,4,10,14,16,18,22,24,30,54\). The two endpoints sum to twice the midpoint modulo 64, so uniqueness of the unordered pair implies that all three residues agree. They also agree modulo 32. Applying the affine formula to their common residue proves the gap transformation.

## 3. Exact gap classes and progression count

**Theorem.** Put \(M=32^{B-1}\) for \(B\ge1\). If three starts \(a,a+d,a+2d\) survive \(B\) blocks, then \(M\mid d\) and

\[
d/M\pmod{32}\in\{0,12,20\}.
\]

Consequently \(4M\mid d\). Among the surviving residue classes modulo \(32^B\), there are exactly \(2\cdot4^{B-1}\) ordered nonconstant three-term arithmetic progressions. The divisor \(4M\) is optimal as a common divisor of the progression gaps.

**Proof.** Repeated midpoint propagation through the first \(B-1\) blocks shows that all three points have the same first \(B-1\) block words. The consecutive gaps scale by \(81/32\), and each new gap is integral. Since \(81\) is odd, this yields \(M\mid d\). The last-block gap modulo 32 is \(81^{B-1}(d/M)\). Among the residues \(7,9,15,27\), the only ordered nonconstant modular progressions are \((15,27,7)\) and \((7,27,15)\), with gaps 12 and 20. Multiplication by 81 modulo 32 fixes all even residues, since \(81\equiv17\pmod{32}\), and is a bijection. Pulling the gap back yields exactly the displayed restriction.

For each sequence of \(b\) allowed blocks there is one starting class \(a_0+32^b q\), with \(0\le a_0<32^b\). The image after these blocks is \(y_0+81^b q\). At \(b=0\) this is the identity. To append a block, specify the next allowed residue of \(y_0+81^b q\pmod{32}\). This selects a unique class of \(q\pmod{32}\) because \(81^b\) is odd. Substituting this class in the block formula proves the claim at \(b+1\).

Thus there are \(4^{B-1}\) initial lift classes for the first \(B-1\) blocks. Within each class, reduction of the image modulo 32 is an affine bijection of the lift coordinate. It takes the surviving last-block progressions bijectively to the two nonconstant progressions just listed. Each such modular progression can be lifted to a positive integer start and a positive gap. The two gap classes are attained, including positive gaps \(12M\) and \(20M\) by taking their least positive representatives. Their greatest common divisor is \(4M\).

**Corollary.** If \(a,a+d,a+2d\) survive every depth, then \(d=0\). For \(d>0\) the unbounded sequence \(4\cdot32^{B-1}\) cannot divide the fixed integer \(d\).

## 4. Evidence and scope

Lean 4.33.1 checked three declarations in the namespace `CollatzFourBlock`.

- `midpoint_propagates`
- `surviving_progression_gap`
- `no_infinite_surviving_progression`

Each `#print axioms` report lists exactly `propext` and `Quot.sound`. The midpoint declaration proves preservation and the gap formula. The stronger modulo-64 residue assertion and the exact gap classification and count are given in the paper proof. An exact-arithmetic enumeration in Codespaces found counts \(2,8,32,128,512\) for \(B=1,2,3,4,5\).

The [pinned Lean source](https://github.com/ilakkmanoharan/open-math-agents/blob/8eca5a20431a137ea2ccc88fa8451e26dcafb1a7/research/collatz-four-block-rigidity/FourBlockRigidity.lean) is in [Left to Solve PR #277424](https://github.com/lefttosolve2/open-math-agents/pull/277424), with [LemmaPilot companion PR #18](https://github.com/ilakkmanoharan/LemmaPilot/pull/18). Use the Lake environment of the [pinned Formal Conjectures checkout](https://github.com/google-deepmind/formal-conjectures/tree/9097e2f90e66d2f6244209cb1c07f7120d17ec53). Copy the source into that checkout and run the following command to print the axiom report.

```sh
lake env lean -j 1 -DElab.async=false FourBlockRigidity.lean
```

The corollary permits a set with one infinite survivor, and the block family covers only four of the 32 possible five-step parity words. Neither the emptiness of the infinite survivor set nor universal descent for the ordinary Collatz map is established here.

## AI assistance

The author directed this study as a continuation of her published Collatz parity-fractal and Hilbert-map research. OpenAI Codex assisted with exploring the residue argument, drafting the proofs and manuscript, writing Lean code, and preparing the enumeration. Lean checks and paper proofs are identified separately. The author is responsible for the work as published.

## References

1. Riho Terras. “A stopping time problem on the positive integers.” *Acta Arithmetica* 30 (1976), 241–252. [DOI](https://doi.org/10.4064/aa-30-3-241-252)
2. Ilakkuvaselvi Manoharan. “From Collatz Parity Fractals to a Lean-Verified 15-Block Minimum.” SciLayer preprint. [Public article](https://sci-layer.vercel.app/articles/collatz-parity-fractals-lean-15-block-minimum) · [Zenodo version 1](https://doi.org/10.5281/zenodo.25134404)
3. Ilakkuvaselvi Manoharan. “Affine Rigidity and Survivor Exclusions for the Hilbert Collatz-Type Map.” SciLayer preprint. [Public article](https://sci-layer.vercel.app/articles/hilbert-affine-rigidity)
