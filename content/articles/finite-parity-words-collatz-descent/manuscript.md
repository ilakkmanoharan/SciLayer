Ilakkuvaselvi Manoharan  
Independent Researcher, Naperville, Illinois, USA  
[ORCID 0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416)

[Paper PDF](https://sci-layer.vercel.app/papers/finite-parity-words-collatz-descent/finite-parity-words-collatz-descent.pdf) · [Complete LaTeX manuscript](https://sci-layer.vercel.app/papers/finite-parity-words-collatz-descent/finite-parity-words-collatz-descent.tex)

## Abstract

Finite parity words for shortcut Collatz admit a bijection with residues modulo powers of two and exact affine endpoint and composition formulas. This note proves the signed descent test, the integer cutoff for contracting branches, and the finite survivor test by intersecting all contracting-prefix bounds. GitHub Codespaces checked 28 Lean declarations. Universal survivor exhaustion remains open.

## Formal evidence

For a word of length $k$ with $s$ odd bits and correction $B$, the endpoint of shortcut Collatz satisfies $2^k T^k(n)=3^s n+B$. It is smaller than $n$ exactly when $B<(2^k-3^s)n$. For seeds at least 2, finite survival is equivalent to satisfying the integer upper bound from each prefix with positive margin. The manuscript derives the single minimum cutoff as a written corollary.

Lean 4.37.0 checked the companion at Mathlib commit `6408e0d10833c16455b8e3be458cb490d255ff9a`. The source and report list the exact 28 printed declarations. [Checked Lean source](https://github.com/ilakkmanoharan/open-math-agents/blob/2fe4a90855e8cc1564063cd1638a77f70adcaa50/research/tensor-geometry-finite-parity-words/ParityWord.lean) · [Kernel axiom report](https://github.com/ilakkmanoharan/open-math-agents/blob/2fe4a90855e8cc1564063cd1638a77f70adcaa50/research/tensor-geometry-finite-parity-words/AXIOMS.txt)

## Disclosure

OpenAI Codex assisted with mathematical exposition, manuscript drafting, Lean formalization, and the Codespaces replay.
