# Lean artifact for Formal Reductions for Strong Birch–Swinnerton–Dyer over the Rationals

Ilakkuvaselvi Manoharan  
Independent Researcher, Naperville, Illinois, USA  
ORCID 0009-0008-8073-5416 · https://orcid.org/0009-0008-8073-5416

## Contents

- `Level32ThreeDivision.lean`, `Level32ShaFormalReduction.lean`, and `Level32ShaCocycleReduction.lean` come from the conductor-32 research PR #273896.
- `WeierstrassCurve.Affine.Rat.strongBSD.R1.lean` is the exact-target draft reduction in PR #274551. Its proof body takes four explicit hypotheses.
- `BSD-patched.lean` is the proposed upstream replacement for `FormalConjectures/Millennium/BSD.lean` in PR #10342. It retains the open conjecture's proof placeholder and makes the finite-generation instance explicit.
- `sources.json` identifies the pinned public source and SHA-256 of each included Lean file. `EVIDENCE.md` records the status of the checks.

## Reproduction

Use a disposable GitHub Codespace. Check out Formal Conjectures at `9097e2f90e66d2f6244209cb1c07f7120d17ec53` with Lean 4.33.1 and its pinned Mathlib `0df444a360eaa60ab8c11dca51a86af692955474`. Follow that revision's dependency setup, then run these commands from the checkout. Point the sample paths at the extracted artifact.

```sh
lake env lean -j 1 /path/to/Level32ThreeDivision.lean
lake build +FormalConjecturesForMathlib.AlgebraicGeometry.EllipticCurve.TateShafarevich
lake env lean -j 1 /path/to/Level32ShaFormalReduction.lean
lake env lean -j 1 /path/to/Level32ShaCocycleReduction.lean
lake build +FormalConjectures.Millennium.BSD
lake env lean -j 1 /path/to/WeierstrassCurve.Affine.Rat.strongBSD.R1.lean
```

In a scratch copy of the exact-target reduction file, append the axiom audit below. The checker-format source in the archive omits the command.

```lean
#print axioms OMA.R_WeierstrassCurve_Affine_Rat_strongBSD_R1.main
```

The current registered type has a documented imported `sorryAx` dependency. To test the proposed dependency repair, replace `FormalConjectures/Millennium/BSD.lean` in a separate checkout with `BSD-patched.lean` and rebuild the module. Audit the revised type in a new file using the following commands. The proposed patch adds an instance binder to the strong statement, so the current reduction source will need the corresponding binder in its leading-coefficient hypothesis and its final assembly after any repin.

```lean
import FormalConjectures.Millennium.BSD

def StrongBSDRationalStatement : Prop :=
  type_of% @WeierstrassCurve.Affine.Rat.strongBSD

#print axioms StrongBSDRationalStatement
#print axioms WeierstrassCurve.Affine.NumberField.bsdQuotient
```

## Provenance

- Fixed curve and supporting certificates: https://github.com/lefttosolve2/open-math-agents/pull/273896
- Exact-target reduction draft: https://github.com/lefttosolve2/open-math-agents/pull/274551
- Upstream dependency fix: https://github.com/google-deepmind/formal-conjectures/pull/10342
- Prior accepted cocycle lift by Samuel Kahessay: https://github.com/lefttosolve2/open-math-agents/pull/148176
- Prior explicit-instance patch by @pdxred: https://github.com/google-deepmind/formal-conjectures/issues/8549#issuecomment-7242381754

The Lean files retain their original repository provenance and licensing. The manuscript's license applies to the paper.
