# Collatz Geometry, Parity, and Descent

**Ilakkuvaselvi Manoharan**
Independent Researcher, Naperville, Illinois, USA · [ORCID 0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416)
December 8, 2026

[Read the full 31-page preprint (PDF)](https://sci-layer.vercel.app/papers/collatz-geometry-parity-and-descent/collatz-geometry-parity-and-descent.pdf) · [LemmaPilot research write-up](https://ilakk-manoharan.vercel.app/projects/lemmapilot/collatz-conjecture#consolidated-paper)

## Abstract

This 31-page research preprint brings together the backward Collatz tree, a geometric rank criterion, growing-precision descent certificates, the exact Lean-verified minimum for fifteen aligned parity blocks, and partial results on the separate four-point parity-count target. It includes an archive of Left to Solve notes and an inventory of proofs and experiments. The Collatz conjecture remains open.

## Backward geometry and strict descent

The backward tree contains exactly the positive starts whose orbits reach 1. A geometric rank that eventually decreases from every start above 1 would establish convergence. The paper shows why a fixed modulus cannot predict the legality of repeated inverse steps at arbitrary depth, and why no fixed number of forward steps suffices to see strict numerical descent from every start.

## Parity trees and exact certificates

A shortcut parity word fixes a residue class and an affine iterate. Refining these classes yields certificates for whole progressions. A bounded infinite surviving branch would give a positive integer that never descends. The paper gives examples of arbitrarily long plateaus at one least representative and explains how the odd-step count can certify an exit.

For a specified family of four five-step blocks, Lean verifies that **53,348,784,896,091** is the least start whose first fifteen aligned blocks all qualify. The proof combines 1,024 subtree certificates and verifies the minimum itself. The registered four-point parity-count target has a different mask and threshold. Its separate finite and conditional results are reported with their hypotheses.

## Research record

The appendices reproduce 12 public Left to Solve entries and 12 retained local records. They also include the public research thread, passages from earlier drafts, and an inventory of the Lean developments and exact-integer scans. The public brief omitted the original text of note #1732064. The inventory points to the retained Lean source for that part.

The consolidated preprint builds on [the backward-fractal manuscript](https://sci-layer.vercel.app/articles/backward-collatz-fractal-descent), [the four-block paper](https://sci-layer.vercel.app/articles/collatz-parity-fractals-lean-15-block-minimum), and [the geometric descent note](https://sci-layer.vercel.app/articles/three-dimensional-collatz-descent). OpenAI Codex assisted with the earlier work and consolidation as described in the PDF.
