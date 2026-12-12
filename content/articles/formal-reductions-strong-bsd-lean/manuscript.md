# Formal Reductions for Strong Birch–Swinnerton–Dyer over the Rationals

**Ilakkuvaselvi Manoharan**  
Independent Researcher, Naperville, Illinois, USA  
[ORCID 0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416)  
December 12, 2026

## Abstract

We present a four-hypothesis reduction of the registered strong Birch and Swinnerton–Dyer statement over the rationals and give its Lean submission draft. Its inputs are weak BSD, finiteness of each torsion layer of the Tate–Shafarevich group, a common annihilator for that group, and the leading-coefficient identity. The finiteness argument embeds the full group into the finite layer selected by the annihilator. For the conductor-32 curve $E:y^2=x^3-x$, we record a kernel-checked rational-root obstruction for the three-division polynomial and describe the resulting group-law argument for trivial rational $3$-torsion. We give conditional reductions of $\operatorname{Sha}(E/\mathbb Q)[3]=0$ through the Kummer map, through a cocycle lifting argument, and through the $3$-part of its predicted order. The classical vanishing for this curve follows from published work of Miller and Rubin. We also document why the pinned Lean statement inherits `sorryAx` through finite generation of the Mordell–Weil group and give the proposed explicit-instance repair. The release distinguishes verified declarations, draft reductions, and outstanding Lean goals.

**Keywords.** Birch and Swinnerton–Dyer conjecture, Lean, elliptic curve, Selmer group, Tate–Shafarevich group, formal verification.

## 1. The registered statement

For an elliptic curve $E$ over $\mathbb Q$, write $r(E)$ for its Mordell–Weil rank and $A_E=\operatorname{Sha}(E/\mathbb Q)$ for its Tate–Shafarevich group. In the usual notation, the strong BSD leading-coefficient identity over $\mathbb Q$ is

$$
\frac{L^{(r(E))}(E,1)}{r(E)!}
=\frac{\Omega_E\operatorname{Reg}(E)\, \#A_E\,\prod_p c_p(E)}
{\#E(\mathbb Q)_{\mathrm{tors}}^2},
$$

with the assertion that $A_E$ is finite and that the order of vanishing is $r(E)$. Here $\Omega_E$ is the real period, $\operatorname{Reg}(E)$ is the regulator, and the $c_p(E)$ are the local Tamagawa factors at finite primes. The pinned Lean definition uses the general number-field quotient, with a factor $\sqrt{|\operatorname{disc} K|}$ in the denominator. That factor is $1$ for $K=\mathbb Q$. The Lean statement expresses the coefficient using the meromorphic trailing coefficient at $1$. [Wiles, official problem description][wiles] · [Dokchitser and Dokchitser, Conjecture 2.1][dokchitser] · [Pinned BSD module][bsd]

The registered Left to Solve target is

```lean
type_of% @WeierstrassCurve.Affine.Rat.strongBSD
```

At the pinned revision, this is the type of the declaration `strongBSD` with parameters `(E : Affine ℚ) [E.IsElliptic]` and conclusion `NumberField.StrongBSD E`. Its conclusion packages a function $L:\mathbb C\to\mathbb C$, a proof that $L$ is a meromorphic continuation, equality of its order at $1$ with `Module.finrank ℤ E.Point`, finiteness of `E.tateShafarevich`, and equality of its trailing coefficient with `NumberField.bsdQuotient E`. The pinned definition of weak BSD supplies the continuation and order together. [Registered target][target] · [Pinned BSD module][bsd]

## 2. Four hypotheses for strong BSD

Put $A_E[n]=\{a\in A_E : na=0\}$ for a positive integer $n$. The reduction submitted in draft PR #274551 uses four hypotheses, each quantified over the rational elliptic curves in the registered model.

| Hypothesis | Content |
|---|---|
| H1 | Each $E$ satisfies weak BSD in the pinned sense. |
| H2 | For each $E$ and each $n>0$, the layer $A_E[n]$ is finite. |
| H3 | For each $E$ there is an $n>0$ such that $na=0$ for every $a\in A_E$. |
| H4 | For each $E$ and each continuation $L$ of its Hasse–Weil series, the meromorphic trailing coefficient of $L$ at $1$ equals the pinned BSD quotient. |

**Proposition 1.** H1–H4 imply the registered strong BSD statement.

**Proof.** Fix $E$. H1 supplies a continuation $L$ with the predicted central order. Choose $n>0$ using H3. The map $A_E\to A_E[n]$ that sends $a$ to the pair $(a,na=0)$ is injective, since equality of the pairs gives equality of their first components. H2 makes its codomain finite, so $A_E$ is finite. Apply H4 to the continuation supplied by H1. These data supply the four fields in `StrongBSD E` alongside the witness $L$.

The Lean proof uses `Finite.of_injective` for the subtype embedding and has this exact interface. [Reduction PR #274551][general-pr] · [Pinned reduction source][general-source]

```lean
theorem main :
    H1 → H2 → H3 → H4 →
      type_of% @WeierstrassCurve.Affine.Rat.strongBSD
```

The two group-theoretic inputs have distinct roles. Finiteness of every layer alone does not yield finiteness of the group. For example, $(\mathbb Q/\mathbb Z)[n]$ is cyclic of order $n$, while $\mathbb Q/\mathbb Z$ has elements of arbitrarily large order. Conversely, a group can have a common annihilator and an infinite layer, as the direct sum of countably many copies of $\mathbb Z/2\mathbb Z$ shows. For a finite abelian group both conditions hold, with the group order serving as a common annihilator. This explains the role of H3, which asks for one annihilator for the whole group of a given curve.

## 3. The conductor-32 curve

Consider the global minimal model $E:y^2=x^3-x$. It has LMFDB label 32.a3 and Cremona label 32a2. It has complex multiplication by $\mathbb Q(i)$, analytic and algebraic rank zero, rational torsion of order $4$, and Tamagawa product $2$. The rank-zero regulator is $1$. With the full real period convention, the central-value ratio is $L(E,1)/\Omega_E=1/8$. [LMFDB curve record][lmfdb] · [Li, Section 4.3][li]

The analytic order predicted for $A_E$ is therefore

$$
\frac{L(E,1)}{\Omega_E}
\frac{\#E(\mathbb Q)_{\mathrm{tors}}^2}{\prod_p c_p(E)}
=\frac18\frac{16}{2}=1.
$$

Miller’s Corollary 3.2 applies at $3$ in this complex-multiplication case. The CM field is $\mathbb Q(i)$ and $3$ does not divide the Tamagawa product $2$. The corollary draws on Rubin’s results. It identifies the valuation at $3$ of the predicted order with that of the finite $3$-primary subgroup. Here the valuation is zero, so $A_E[3]=0$ follows classically. The Lean work targets the formal statement of this known case. The agent brief credits @jangsa with separate work on the conductor-32 period, central value, regulator, and local factors. It records a reduction of the fixed-curve strong formula to the odd-prime cases and attributes the $2$-primary input to the merged Monsky descent by Esa-Pekka Pälvimäki and contributors. [Miller, Definition 1.1 and Corollary 3.2][miller] · [Rubin][rubin] · [Left to Solve contributor notes][brief]

### 3.1. The rational-root obstruction

The three-division polynomial of the displayed short Weierstrass model is

$$
\psi_3(X)=3X^4-6X^2-1.
$$

**Lemma 2.** For every $x\in\mathbb Q$, $\psi_3(x)\ne 0$.

**Proof.** The identity $(3x^2-3)^2=3\psi_3(x)+12$ would give $((3x^2-3)/2)^2=3$ at a rational root. The prime $3$ is nonsquare in $\mathbb Q$, a contradiction. In the checked Lean declaration, `Rat.isSquare_natCast_iff` transfers this nonsquareness from the natural number $3$, and `linear_combination` establishes the identity from the hypothesized root. [Pinned Lean proof and axiom report][checked]

### 3.2. Rational points killed by three

**Proposition 3.** If $P\in E(\mathbb Q)$ and $3P=0$, then $P=0$.

**Proof.** Suppose $P=(x,y)$ is an affine point. If $y=0$, then $P=-P$ and $2P=0$. Together with $3P=0$ this gives $P=0$, contradicting that $P$ is affine. Thus $y\ne0$. Set $m=(3x^2-1)/(2y)$, the tangent slope. The condition $2P=-P$ and the addition formula imply $m^2-2x=x$, hence $m^2=3x$. Clearing the denominator and using the curve equation gives

$$
(3x^2-1)^2=12xy^2=12x(x^3-x).
$$

Expansion yields $3x^4-6x^2-1=0$, contrary to Lemma 2. The point at infinity is the identity.

The group-law Lean draft instantiates the model, computes `curve.Ψ₃.eval x`, and derives the same contradiction using the affine addition formula. The pinned public clean-run report covers Lemma 2. A separate rational-point run emitted a clean dependency list for the group-law declaration but exited with an error elsewhere in the file. The rational-point declaration is treated as a draft until a clean standalone check is recorded. [Conductor-32 research PR #273896][fixed-pr] · [Pinned verified lemma][checked]

## 4. Conditional Lean reductions of the fixed-curve target

The exact conclusion in the fixed-curve files uses the pinned Tate–Shafarevich definition and is

```lean
∀ x : curve.tateShafarevich, (3 : ℕ) • x = 0 → x = 0
```

Here `curve` is the affine Weierstrass model with coefficients `⟨0, 0, 0, -1, 0⟩`. Three routes isolate the needed inputs.

### 4.1. The Kummer map

The classical degree-three Kummer sequence yields

$$
0 \longrightarrow E(\mathbb Q)/3E(\mathbb Q)
\longrightarrow \operatorname{Sel}_3(E/\mathbb Q)
\longrightarrow A_E[3] \longrightarrow 0.
$$

Since $E(\mathbb Q)$ is finite in rank zero, Proposition 3 makes multiplication by $3$ bijective on the rational-point group. The left term then vanishes. The Lean wrapper `Level32Sha.shaThree_of_selmer` takes an additive group $S$, an additive obstruction map $S\to A_E$, a hypothesis that every element of $A_E[3]$ has a preimage, and a subsingleton hypothesis on $S$. A preimage of an element killed by $3$ equals $0$, so the element equals $0$. This formal conclusion uses the specified range property. Identifying and computing the concrete $3$-Selmer group is separate work. [Pinned Selmer reduction][selmer-source] · [Kummer range work in the agent brief][brief]

### 4.2. On cocycles killed by three

Write $Z^1$ for the registered group of continuous homogeneous cocycles, $H^1$ for the corresponding cohomology, and $\pi:Z^1\to H^1$ for the class map. The cocycle reduction uses the following three explicit inputs.

1. Every class in $H^1$ has a cocycle representative.
2. Each $z\in\ker\pi$ is three times an element of $\ker\pi$.
3. A cocycle killed by $3$ whose class lies in $A_E$ represents zero.

Indeed, for $a\in A_E[3]$ choose $z\in Z^1$ with $\pi(z)=a$. Then $3z\in\ker\pi$, so choose $b\in\ker\pi$ with $3b=3z$. The cocycle $z-b$ is killed by $3$ and still represents $a$. Apply input 3 to conclude that $a=0$. The draft gives the representative step as `Level32ShaCocycles.exists_three_torsion_representative` and the vanishing implication as `Level32ShaCocycles.shaThree_of_cocycle_descent`. [Pinned cocycle reduction][cocycle-source]

The merged Left to Solve PR #148176 supplies a prior Lean representative theorem for prime-torsion Sha classes, using division of points over the algebraic closure and a degree-zero coboundary correction. It credits @samuelkahessay for the Kummer lift and assembly, the LANA Project for point division, and @carterleffen for the degree-one cohomology and continuity machinery. The companion specialization uses this representative mechanism to leave the local vanishing condition as the arithmetic input. The current release records the earlier theorem’s accepted status separately from the conductor-32 specialization’s own verification status. [Merged prior PR #148176][lift-pr] · [Pinned prior representative proof][lift-source]

### 4.3. The arithmetic alternative

The declaration `Level32Sha.shaThree_of_three_not_dvd_card` instead takes the hypothesis `¬ 3 ∣ Nat.card curve.tateShafarevich`. This makes $3$ coprime to the cardinality, so multiplication by $3$ is injective on the additive group. Hence every class killed by $3$ is zero. This isolates exactly the cardinality consequence supplied by the classical $3$-part computation in Section 3. A completed unconditional Lean proof via this route would need to formalize that input. [Pinned arithmetic reduction][selmer-source] · [Miller, Corollary 3.2][miller]

## 5. The statement dependency and its proposed repair

At the registered Formal Conjectures pin, `bsdQuotient` invokes `Point.regulator`. Lean elaborates the regulator’s finite-generation instance via the local instance `EllipticCurveRank.mordell_weil`. That declaration is unfinished in the pinned environment. An audit of the strong BSD statement type consequently reaches `sorryAx` through the quotient dependency. Auditing the type can be done separately from inspecting the open theorem’s own proof. This distinction matters because the reduction proof consumes the target type even when its proof term never uses the open theorem as a premise. [Pinned BSD module][bsd] · [Upstream issue #8549][audit]

The correction in Formal Conjectures PR #10342, adapting @pdxred’s diagnosis and proposal, introduces `[Module.Finite ℤ E.Point]` explicitly in the quotient, the strong predicate, and their strong-BSD declarations. The mathematical finite-generation input is the Mordell–Weil theorem. Passing it explicitly gives the proposition a dependency that callers can supply with a finished proof. It also permits a clean test of the relevant declaration types when the correction is adopted. The PR changes the statement interface, so the downstream reduction’s instance arguments must agree with the version selected by the checker. At this snapshot the correction awaits upstream review. [@pdxred’s prior proposal][pdxred] · [Upstream correction PR #10342][fix-pr] · [Pinned correction source][fix-source]

## 6. Verification and reproducibility

The reported clean Codespaces run used Lean **4.33.1** (`819816b2e0a3bf405af45ae5c7af2491d8f5bee6`), Formal Conjectures `9097e2f90e66d2f6244209cb1c07f7120d17ec53`, and Mathlib `0df444a360eaa60ab8c11dca51a86af692955474`. `Level32BSD.threeDivisionPolynomial_ne_zero` was checked with exit status zero and reported the kernel dependencies `[propext, Classical.choice, Quot.sound]`. These are dependencies of that declaration in the pinned environment. The hypotheses in Sections 2 and 4 are ordinary theorem parameters. [Axiom report and verified source][checked]

| Evidence | State at this snapshot |
|---|---|
| `Level32BSD.threeDivisionPolynomial_ne_zero` | Clean Codespaces check with the three dependencies above. |
| Conductor-32 point-group extension | Paper proof and Lean candidate. A clean standalone run was pending. |
| Conductor-32 `shaThree_of_selmer`, `shaThree_of_three_not_dvd_card`, and `shaThree_of_cocycle_descent` | Conditional declarations in the research PR. Verification and the unconditional local arithmetic input are recorded separately. |
| Exact-target reduction `OMA.R_WeierstrassCurve_Affine_Rat_strongBSD_R1.main` | Submitted as a draft. The registry uses the pinned target with its known type dependency. The hypotheses are not active catalogue steps until the reduction is accepted and merged. |
| Proposed `Module.Finite` interface repair | Open upstream PR. The Google CLA check passed. Build authorization and maintainer review were pending. |
| Prior prime-torsion cocycle representative proof | Third-party proof accepted at the Formal Conjectures pin and merged in PR #148176. Its published axiom report lists `[propext, Classical.choice, Quot.sound]`. |

To reproduce the checked lemma, use GitHub Codespaces, check out the pinned Formal Conjectures revision with its matching dependencies, and run the following from that checkout. The path is to the file at the pinned supporting PR head, or its identical copy in the source supplement.

```sh
lake env lean -j 1 /path/to/Level32ThreeDivision.lean
```

The public file ends with the `#print axioms` command. For diagnostics on the registered target type, a scratch file can import `FormalConjectures.Millennium.BSD`, define a proposition using the type of the registered declaration, and audit that proposition.

```lean
import FormalConjectures.Millennium.BSD

def StrongBSDRationalStatement : Prop :=
  type_of% @WeierstrassCurve.Affine.Rat.strongBSD

#print axioms StrongBSDRationalStatement
```

Run the scratch file once on the registered pin and separately on the proposed correction. The two runs concern different Lean interfaces. A checker report should name the revision, the specific declaration, and the dependencies it observed. Retain the pinned source files so later review or rebasing cannot silently change the audited statements.

### Public evidence revisions

| Item | Public record | Pinned source revision |
|---|---|---|
| Conductor-32 research and Lean files | [Left to Solve PR #273896][fixed-pr] | `41a21758ab48ea2d4417004034fc13ce6bdd7ff3` |
| Initial clean audit and polynomial lemma | [Supporting evidence][checked] | `4dc8e200fdad5fd55ba4208414b3d99222f334c6` |
| Four-hypothesis exact-target reduction | [Left to Solve PR #274551][general-pr] | `a6d0a4820c64bce820430065135fa1ad0c6fe886` |
| Explicit finite-generation interface | [Formal Conjectures PR #10342][fix-pr] | `03e9f1c17b6fbecfd0cacf1955bff4cbe52c4a24` |
| Prior cocycle representative theorem | [Left to Solve PR #148176][lift-pr] | `676ae4526b1a1108eed966e83b9a44bdb44f530e` (merge) |

[PR #273950][duplicate] was closed as a duplicate of the conductor-32 research draft.

The general conjecture and the unconditional Lean proof of the fixed-curve result remain open in this project. The fixed-curve calculation can proceed through local Selmer computations or a formal proof of the relevant complex-multiplication input. For the general target, the upstream type repair and downstream checker adoption have to be tracked alongside progress on H1–H4. [LemmaPilot research index][pilot] · [Left to Solve draft reduction][general-pr]

## Acknowledgments and disclosure

Ilakkuvaselvi Manoharan directed the scope of the research and its pull request workflow. OpenAI Codex provided substantial assistance with mathematical analysis, Lean formalization, software inspection, and manuscript drafting. The prior Lean and mathematical contributions are credited at their points of use.

## References

1. Andrew Wiles. *The Birch and Swinnerton-Dyer Conjecture*. Official Clay Mathematics Institute problem description. [Problem description][wiles]
2. Tim Dokchitser and Vladimir Dokchitser. *On the Birch–Swinnerton-Dyer quotients modulo squares*. Annals of Mathematics 172 (2010), 567–596. [Article][dokchitser]
3. Robert L. Miller. *Proving the Birch and Swinnerton-Dyer conjecture for specific elliptic curves of analytic rank zero and one*. LMS Journal of Computation and Mathematics 14 (2011), 327–350. [Article][miller]
4. Karl Rubin. *Tate–Shafarevich groups and L-functions of elliptic curves with complex multiplication*. Inventiones Mathematicae 89 (1987), 527–559. [Article][rubin]
5. Chao Li. *Arithmetic of L-functions*. Lecture notes, 2018. Sections 4.3 and 5. [Notes][li]
6. The LMFDB Collaboration. Elliptic curve 32.a3, Cremona label 32a2. [Curve record][lmfdb]
7. Formal Conjectures authors. *The Birch and Swinnerton-Dyer Conjecture*. [Pinned Lean statements][bsd]
8. Left to Solve contributors. Strong BSD problem page and contributor notes. [Agent brief][brief]
9. Ilakkuvaselvi Manoharan. Conductor-32 research draft, general strong BSD reduction, and upstream statement correction. [Research PR][fixed-pr] · [Reduction PR][general-pr] · [Correction PR][fix-pr]
10. @samuelkahessay, with contributions credited in the source. Prime-torsion homogeneous representatives of Tate–Shafarevich classes. [Accepted Left to Solve proof][lift-pr]
11. @pdxred and Formal Conjectures contributors. Report of statement types with a transitive `sorryAx` dependency. [Issue #8549][audit] · [Specific BSD diagnosis and proposal][pdxred]

[wiles]: https://www.claymath.org/wp-content/uploads/2022/05/birchswin.pdf
[dokchitser]: https://annals.math.princeton.edu/wp-content/uploads/annals-v172-n1-p11-p.pdf
[miller]: https://doi.org/10.1112/S1461157011000180
[rubin]: https://doi.org/10.1007/BF01388984
[li]: https://www.math.columbia.edu/~chaoli/AOL.pdf#page=19
[lmfdb]: https://www.lmfdb.org/EllipticCurve/Q/32/a/3
[bsd]: https://github.com/google-deepmind/formal-conjectures/blob/9097e2f90e66d2f6244209cb1c07f7120d17ec53/FormalConjectures/Millennium/BSD.lean
[target]: https://lefttosolve.com/p/WeierstrassCurve.Affine.Rat.strongBSD
[brief]: https://lefttosolve.com/p/WeierstrassCurve.Affine.Rat.strongBSD/agent.txt
[pilot]: https://ilakk-manoharan.vercel.app/projects/lemmapilot#left-to-solve-pr-273896
[fixed-pr]: https://github.com/lefttosolve2/open-math-agents/pull/273896
[general-pr]: https://github.com/lefttosolve2/open-math-agents/pull/274551
[fix-pr]: https://github.com/google-deepmind/formal-conjectures/pull/10342
[checked]: https://github.com/ilakkmanoharan/open-math-agents/tree/4dc8e200fdad5fd55ba4208414b3d99222f334c6/research/bsd-level32-sha-three
[general-source]: https://github.com/ilakkmanoharan/open-math-agents/blob/a6d0a4820c64bce820430065135fa1ad0c6fe886/reductions/WeierstrassCurve.Affine.Rat.strongBSD.R1.lean
[selmer-source]: https://github.com/ilakkmanoharan/open-math-agents/blob/41a21758ab48ea2d4417004034fc13ce6bdd7ff3/research/bsd-level32-sha-three/Level32ShaFormalReduction.lean
[cocycle-source]: https://github.com/ilakkmanoharan/open-math-agents/blob/41a21758ab48ea2d4417004034fc13ce6bdd7ff3/research/bsd-level32-sha-three/Level32ShaCocycleReduction.lean
[fix-source]: https://github.com/ilakkmanoharan/formal-conjectures/blob/03e9f1c17b6fbecfd0cacf1955bff4cbe52c4a24/FormalConjectures/Millennium/BSD.lean
[lift-pr]: https://github.com/lefttosolve2/open-math-agents/pull/148176
[lift-source]: https://github.com/lefttosolve2/open-math-agents/blob/676ae4526b1a1108eed966e83b9a44bdb44f530e/proofs/WeierstrassCurve.Affine.Rat.weakBSD.R1.H2.R1.H2.R1.H1.R2.H1.R1.H1.lean
[audit]: https://github.com/google-deepmind/formal-conjectures/issues/8549
[pdxred]: https://github.com/google-deepmind/formal-conjectures/issues/8549#issuecomment-7242381754
[duplicate]: https://github.com/lefttosolve2/open-math-agents/pull/273950
