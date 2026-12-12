# Lean companion for the 59 fractal-inspired rules

Ilakkuvaselvi Manoharan  
Independent Researcher, Naperville, Illinois, USA  
[ORCID 0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416)

The self-contained [Lean source](Fractal59.lean) uses the Lean standard library. The
declared order is the 29 historical SciLayer entries, followed by the 30
follow-up records. For each ID, `ruleNN` is the exact map and `conjectureNN`
defines its open universal-entry statement. The two parameterized families also
have open proposition definitions.

| Verified declaration | Result |
| --- | --- |
| `Fractal59.catalogue_size` | The catalogue has 59 entries. |
| `Fractal59.catalogue_positive` | Each map preserves positive integers. |
| `Fractal59.catalogue_cycleCertificate` | Each designated list is a positive ordered orbit trace with distinct entries and a closing edge. |
| `Fractal59.catalogue_leastPeriod` | The designated first state returns at the listed cycle length and at no smaller positive time. |
| `Fractal59.catalogue_exact_distinct` | Each pair of exact functions differs. `Fractal59.Rule.DistinctFrom.has_witness` extracts a distinguishing positive input. |
| `Fractal59.catalogue_containsOne_count`, `Fractal59.catalogue_omitsOne_count` | The counts are 29 and 30, respectively. |
| `Fractal59.catalogue_omitsOne_nonhitter` | A cycle omitting one yields a positive seed whose orbit never visits one. |
| `Fractal59.vicsekCross_growth_then_contract` | Any nonempty run of center steps in rule 56 followed by a contraction ends strictly above the initial state. |

`Fractal59.rule30_certificate` through `Fractal59.rule59_certificate` specialize
the cycle certificate to each follow-up record. The [exact axiom report](axioms.txt)
includes every specialization and the general declarations. The
`native_decide` entries are compiler-generated axioms for finite checks, and
native evaluation is part of the trust basis for those checks. The Vicsek
inequality depends on `propext` and `Quot.sound`. Universal cycle entry remains
open. The book and paper separately describe the external exact-integer
million-start scans and competing-cycle bounds.

## Reproduce in Codespaces

From the directory with `Fractal59.lean`, run the pinned toolchain.

```sh
lean +leanprover/lean4:v4.33.1 Fractal59.lean
```

The verified run used Lean commit `819816b2e0a3bf405af45ae5c7af2491d8f5bee6`
on x86_64 Linux. The source ends with the same `#print axioms` commands used
for the report. OpenAI Codex assisted with the formalization and verification.
