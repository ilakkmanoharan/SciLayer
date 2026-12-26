# Two Conditional Spectral Reductions in the Yang–Mills Mass-Gap Program

**Ilakkuvaselvi Manoharan**  
Independent Researcher, Naperville, Illinois, USA  
ORCID: [0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416)  
26 December 2026

## Abstract

We document two Lean-checked conditional reductions merged into LeftToSolve's Yang–Mills existence-and-mass-gap problem tree. The first reduces a centered one-field real-time criterion to (H1) a uniform raw positive-energy Laplace-moment estimate for one-field vacuum vectors and (H2) a finite-measure spectral-band exclusion lemma. The second reduces an orthogonal-sector bounded-real-time criterion to (H1) a uniform half-contraction of diagonal spectral Laplace moments and (H2) a finite-measure Fourier-averaging lemma. Both reductions are merged; the scalar H2 targets have also been solved upstream by other contributors. Separately archived author proof files for the two H2 targets have recorded kernel-accepted checker receipts. The physical H1 statements, interacting Wilson estimates, continuum reconstruction, Yang–Mills existence and a positive mass gap remain open. This paper gives the exact logical interfaces, elementary proofs of the scalar mechanisms, and provenance of the checked artifacts. AI-assisted research and formalization were used.

## 1. Scope and provenance

The LeftToSolve problem tree formalizes conditional steps toward the Yang–Mills mass-gap problem. A merged reduction proves an implication from its named hypotheses to a parent proposition; it does not prove those hypotheses or the original problem. Our two merged reductions are [PR #333550](https://github.com/lefttosolve2/open-math-agents/pull/333550) and [PR #336178](https://github.com/lefttosolve2/open-math-agents/pull/336178). Their source files are the normative formal statements. We summarize them here without expanding the entire imported hierarchy of gauge groups, Wilson families, Wightman reconstruction and spectral measures.

The exact author H2 proof files and recorded checker verdicts are in the [public evidence archive](https://github.com/ilakkmanoharan/ilak-conjectures/blob/main/research/yang-mills-h2-verified-2026-12-25/README.md). That archive distinguishes a recorded checker result from a new independent replay. Its sources retain their original comments and credit. A [previous preprint](https://doi.org/10.5281/zenodo.25641912) reports the two kernel-checked finite-measure implications. The present note focuses on the merged reductions, their precise hypotheses, and downstream disposition. It does not claim a new proof of either upstream H2 target beyond the archived files.

## 2. Centered one-field reduction (YM-32)

Let $\mu_{l,f}$ be the diagonal energy–momentum spectral measure of a one-field vacuum vector, and write $u(p)=\operatorname{time}(p)$. The open physical hypothesis **H1-32** asserts that under the formal gauge, Wilson, hierarchy, curvature-field and stress-tensor assumptions, there are common $a,\tau>0$ and $0\le q<e^{-\tau a}$ such that for each label $l$ and test function $f$ there is a constant $A_{l,f}$ with

$$\int_{u>0}e^{-n\tau u}\,d\mu_{l,f}\le A_{l,f}q^n\qquad(n\in\mathbb N).$$

The scalar **H2-32** says that for any finite measure $\mu$ satisfying this inequality, $\mu(\{0<u<a\})=0$. Its mechanism is elementary: on $0<u<a$, $e^{-n\tau u}\ge e^{-n\tau a}$, hence

$$\mu(\{0<u<a\})\,e^{-n\tau a}\le A q^n.$$

Because $q e^{\tau a}<1$, the right-hand ratio tends to zero, proving band exclusion. The checked reduction uses H2-32 for every one-field generator, identifies vanishing diagonal band measure with vanishing spectral projection, extends this through the linear span, removes the vacuum contribution, and invokes the existing local real-time cosine-escape theorem. The resulting implication to the centered one-field parent criterion is [merged PR #333550](https://github.com/lefttosolve2/open-math-agents/pull/333550). H1-32 is not established by this argument.

The upstream H2-32 target was independently proved and merged in [PR #368505](https://github.com/lefttosolve2/open-math-agents/pull/368505), authored by a different contributor. The [author's exact H2-32 file and checker record](https://github.com/ilakkmanoharan/ilak-conjectures/blob/main/research/yang-mills-h2-verified-2026-12-25/README.md#ym-32--laplace-band-exclusion) are archived separately and were not that merged upstream file.

## 3. Orthogonal-sector bounded-time reduction (YM-33)

For a vector $v$ orthogonal to the one-field vacuum span and to the vacuum, let $\mu_v$ be its finite diagonal spectral measure and

$$F_v(n)=\int e^{-n\tau|u|}\,d\mu_v.$$

The open physical hypothesis **H1-33** asserts a common $\tau>0$ with $F_v(n+1)\le\tfrac12 F_v(n)$ for every eligible $v$ and every $n$. Induction gives $F_v(4)\le F_v(0)/16=\mu_v(X)/16$.

The scalar **H2-33** says that if a finite positive measure $\mu$ satisfies

$$\int e^{-s|u|}\,d\mu\le\mu(X)/16,$$

then some $t\in[0,8s]$ satisfies

$$\int\cos(tu)\,d\mu\le\mu(X)/2.$$

One route is to average $\cos(tu)$ over a bounded interval, exchange integrals using finiteness, and split the spectrum into low- and high-frequency regions. The exact constants and all measure-theoretic side conditions are those of the archived Lean proof, not an assertion that a heuristic averaging argument alone has been checked. Applying H2-33 at $s=4\tau$ yields $t\in[0,32\tau]$ and the parent cosine-correlation witness. The formal reassembly is [merged PR #336178](https://github.com/lefttosolve2/open-math-agents/pull/336178). H1-33 remains open.

The upstream H2-33 target was subsequently solved by a different contributor in [merged PR #369410](https://github.com/lefttosolve2/open-math-agents/pull/369410), using a different averaging bound. The [author's archived H2-33 proof file and checker record](https://github.com/ilakkmanoharan/ilak-conjectures/blob/main/research/yang-mills-h2-verified-2026-12-25/README.md#ym-33--fourier-averaging) are distinct from that upstream merged proof.

## 4. What remains open

These reductions isolate finite-measure analytic steps from demanding physical input. Neither H1 is a consequence of the scalar lemmas. In particular, a uniform estimate for actual interacting Wilson spectral measures, compatible reconstruction, and the remaining problem-tree obligations would require separate results. No statement here establishes the existence of a four-dimensional quantum Yang–Mills theory or a positive mass gap.

## 5. Reproducibility and credit

The merged reduction files and their original checker reports are linked from the PRs above. The [evidence archive](https://github.com/ilakkmanoharan/ilak-conjectures/blob/main/research/yang-mills-h2-verified-2026-12-25/README.md) gives pinned upstream commits, exact H2 file paths, blob identifiers, checker receipts and replay instructions. We credit the earlier real-time criterion and cosine-escape results to William7743 and preserve all contributor credit in the source files. Upstream H2-32 PR #368505 and H2-33 PR #369410 were authored by others; their merges are not attributed to this paper's author. This manuscript was prepared with AI assistance and requires independent mathematical review before any claim beyond its stated formal interfaces.
