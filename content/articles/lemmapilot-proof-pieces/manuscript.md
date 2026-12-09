# LemmaPilot: Evolving Interfaces for Composable Proof Pieces

**Ilakkuvaselvi Manoharan** · Independent Researcher, Naperville, Illinois, USA  
ORCID 0009-0008-8073-5416 · Corresponding author ilakkmanoharan@gmail.com

[Read the complete paper (PDF)](/papers/lemmapilot-proof-pieces/lemmapilot-proof-pieces.pdf)

## Abstract

LemmaPilot represents concepts, proof fragments, measurements, and lemmas as pieces with typed input and output ports. Groups of pieces expose their own interfaces. The tool searches for possible placements, generates a Lean proof for the proposed wiring, and records the result and its assumptions in a history attached to the participating pieces.

## What the Lean examples establish

The modular-arithmetic example uses the same modulus-four case split to derive ordinary parity and the possible residues of a square. Connecting both results yields a joint theorem. Connecting only one yields a conditional result with a visible premise.

The Lonely Runner case study reuses a large-speed extension theorem as an interval-producing piece. Its outputs can feed a left-endpoint witness or a grid-sampling argument. For fourteen consecutive integer speeds starting at \(m\ge3069\), the shifted strip \([20/361,9/152]\) gives clearance \(1/19\) when three additional speeds come from a certified 104-element set and the fourth is any positive integer. Lean separately checks time \(1/323\) for start 1018 with extras 19, 38, 57, and 17.

A complete search for each fixed integer tuple uses candidate times \((19k+1)/(19w)\) for each listed speed \(w\) and \(0\le k<w\). If the good-time intervals intersect, their largest left endpoint supplies a candidate. The unrestricted reduction hypothesis and the general Lonely Runner conjecture remain open.

## Reproduction

The public research PR contains the Lean files, piece definitions, observation receipts, and paper source.

- [LemmaPilot code and evidence](https://github.com/ilakkmanoharan/LemmaPilot-evidence/tree/main/pieces/lonely-runner)
- [Lonely Runner project write-up](https://ilakk-manoharan.vercel.app/projects/lemmapilot/lonely-runner#proof-pieces)
