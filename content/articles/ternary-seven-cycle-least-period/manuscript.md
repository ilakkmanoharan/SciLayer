# A Lean formalization of the ternary seven-cycle’s least period

**Ilakkuvaselvi Manoharan**  
Independent Researcher, Naperville, Illinois, USA  
[ORCID 0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416)

December 10, 2026 · Research preprint

## Abstract

We formalize the least period of the distinguished cycle of the ternary Collatz-type map introduced in *Collatz Curvature and the Ternary Seven-Cycle Conjecture*. Starting at 4, the orbit returns to 4 at step seven and at no earlier positive time. Lean checks both assertions by finite exact arithmetic.

## Map and theorem

For a natural number n, define G(n) to be n/3 for residue 0 modulo 3, (4n+8)/3 for residue 1, and (4n+1)/3 for residue 2. Each division is exact on its branch. Write G⁰(n) = n and Gᵏ⁺¹(n) = G(Gᵏ(n)).

**Theorem.** G⁷(4) = 4 and Gᵏ(4) ≠ 4 for every integer k with 0 < k < 7.

**Proof.** Applying the three branches gives the trace 4 → 8 → 11 → 15 → 5 → 7 → 12 → 4. The six intermediate values differ from 4. These computations exhaust the possible earlier positive return times.

## Lean verification

The declaration is `LemmaPilot.Collatz.ternary_least_period`. Lean checks the return by `decide`, derives the six possible values of k by `omega`, and checks each inequality by `decide`. The separately verified trace has no axiom dependencies. The least-period theorem depends on `propext` and `Quot.sound`. GitHub Codespaces reproduced the check with Lean 4.33.1.

Obtain `CollatzMaps.lean` and `TernarySevenCycle.lean` from the pinned source below. In their directory, run:

```sh
lean -o CollatzMaps.olean CollatzMaps.lean
LEAN_PATH=. lean TernarySevenCycle.lean
```

The universal entry of positive seeds into this cycle remains open.

## References and source

- Ilakkuvaselvi Manoharan, *Collatz Curvature and the Ternary Seven-Cycle Conjecture* (2026), Section 5. [Original SciLayer preprint](https://sci-layer.vercel.app/articles/collatz-curvature-and-ternary-seven-cycle)
- [Pinned Lemma Pilot source, commit b317a9e](https://github.com/ilakkmanoharan/LemmaPilot/tree/b317a9eb7fb5526cb924aac680caa21d61295cce/activity/collatz-ternary-seven-cycle)
