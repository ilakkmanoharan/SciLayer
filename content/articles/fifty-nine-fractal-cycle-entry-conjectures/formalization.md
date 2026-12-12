The accompanying module **Fractal59.lean** was checked in GitHub Codespaces with **Lean 4.33.1**, commit **819816b2e0a3bf405af45ae5c7af2491d8f5bee6**. Its definitions conjecture01 through conjecture59 encode the universal targets. Two parameterized definitions express the corresponding family conjectures.

| Lean declaration in namespace Fractal59 | Scope |
|---|---|
| catalogue_size and catalogue_positive | The catalogue has 59 entries and each update preserves positive integers. |
| catalogue_cycleCertificate and catalogue_leastPeriod | All listed cycles have positive, distinct states, the specified iteration order, and the displayed least periods. |
| rule30_certificate through rule59_certificate | Individual cycle certificates for all 30 follow-up rules. |
| catalogue_exact_distinct | Any two rules in the catalogue differ at a positive input. |
| catalogue_containsOne_count and catalogue_omitsOne_count | The exact counts are 29 and 30, respectively. |
| catalogue_omitsOne_nonhitter | A rule whose designated cycle omits 1 has a positive seed that never hits 1. |
| vicsekCross_growth_then_contract | An initial expanding center run followed by a contracting branch ends strictly above its positive starting seed. |

The finite catalogue certificates use Lean's native decision procedure with a compiler-generated axiom and the logical dependencies reported in the bundled axiom file. In particular, the 30 named individual cycle certificates report propext, Quot.sound, and catalogue_cycle_check._native.native_decide.ax_1_1. The Vicsek theorem reports propext and Quot.sound. The finite Hilbert basin proof above is a paper derivation. No universal-cycle-entry axiom is assumed.
