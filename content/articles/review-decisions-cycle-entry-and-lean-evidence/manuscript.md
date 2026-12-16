# Review Decisions on Cycle-Entry Proposals and Lean Evidence

Ilakkuvaselvi Manoharan  
Independent Researcher, Naperville, Illinois, USA  
[ORCID 0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416)  
December 16, 2026

Jacek Świergocki independently reproduced finite orbit checks for 18 Left to Solve proposals and suggested one catalogue proposal per family. The feedback concerns how the conjectures are submitted. It leaves the maps, their target cycles and the scope of the original evidence intact. One entry per family gives reviewers a single statement to evaluate and retains the nine cases of each family in the research record. [Ternary review](https://github.com/lefttosolve2/open-math-agents/pull/273343#pullrequestreview-6380780367) · [Thue–Morse review](https://github.com/lefttosolve2/open-math-agents/pull/273373#pullrequestreview-6380766085).

## Cycle-entry conjectures

### Ternary deleted cells

For each integer $d\ge 2$, put $m_d=3^d$, $h_d=(m_d-1)/2$, and $e_d=5\cdot 3^{d-2}$. Define $H_d$ to be the set of residues $0\le r\lt m_d$ whose padded $d$-digit base-three expansion contains at least two digits equal to $1$. For each positive integer $n$, write $n=m_dq+r$ with $0\le r\lt m_d$. Let $T_d(n)=q$ if $r=0$, $T_d(n)=(m_d+1)q+r+1$ if $r\in H_d$, and $T_d(n)=q+h_d$ for the remaining nonzero residues. The designated cycle has the forward order $h_d,h_d+1,\ldots,e_d$, followed by $h_d$.

With $T_d^0(n)=n$ and $T_d^{k+1}(n)=T_d(T_d^k(n))$, is it true that for every $d\ge 2$ and every positive integer $n$ there is an integer $k\ge 0$ with $h_d\le T_d^k(n)\le e_d$?

The endpoints have the padded ternary addresses $11\ldots1$ and $12$ followed by $d-2$ zero digits. Every address in $[h_d,e_d)$ begins with $11$, so its iterate is its successor, since the quotient is zero. The address $120\ldots0$ has only one $1$ and maps back to $h_d$. The points are distinct, so the period is $e_d-h_d+1=(3^{d-2}+3)/2$.

### Thue–Morse

For each integer $d\ge 2$, put $m_d=2^d$. For each positive integer $n$, write $n=m_dq+r$ with $0\le r\lt m_d$, and let $t_d(r)$ be the parity of the sum of the digits in the padded $d$-digit binary expansion of $r$. Let $T_d(n)=q$ if $r=0$, $T_d(n)=(m_d+1)q+r+1$ if $t_d(r)=1$, and $T_d(n)=q+1$ for the remaining nonzero residues. The designated cycle is $1\to2\to3\to1$.

With $T_d^0(n)=n$ and $T_d^{k+1}(n)=T_d(T_d^k(n))$, is it true that for every $d\ge 2$ and every positive integer $n$ there is an integer $k\ge 0$ with $T_d^k(n)\in\{1,2,3\}$?

Since $m_d\ge4$, the numbers $1,2,3$ lie in the initial residue block. Their binary digit-sum parities are $1,1,0$, respectively. The first two grow by one, and the third returns to $1$. Their least period is $3$.

## What the review changes

The unified statements use the all-depth quantifier already written as `Fractal59.deletedCellsFamilyConjecture` and `Fractal59.thueMorseFamilyConjecture`. They imply each of the original fixed-depth statements by substitution. A conjunction over $2\le d\le10$ would preserve exactly the scope of the original PRs, while the all-depth statements also ask about every $d>10$. That additional range is conjectural. A fixed finite list would leave the general families without a catalogue entry. [Original study, Section 3.1](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Pinned Lean definitions](https://github.com/ilakkmanoharan/SciLayer/blob/ff55a4263063d87fdef954e38acf26970f111465/public/papers/fifty-nine-fractal-cycle-entry-conjectures/Fractal59.lean).

Keeping every depth as a separate proposal would preserve an individual review and potentially separate specialized approaches. The actual maps differ with depth. At any common positive multiple of their moduli they return quotients by different divisors, so different depths in either family define different maps. The shared rule still gives a clear reason to present them together. The two families stay separate because they have different residue masks and target cycles. The original publication retains its 59 numbered examples, including the individual depths in both families. [Original study](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures).

A broader comment on the Ternary Seven-Cycle entry suggested reconsidering the size of the catalogue. That entry uses a different map and the reviewer reported an independent computation. Those results do not supply an identity between the general families or a proof that other maps reduce to them. Consolidation here follows the two shared parameterizations and leaves individual maps to be evaluated on their own merits. [Ternary Seven-Cycle discussion](https://github.com/lefttosolve2/open-math-agents/pull/241198#issuecomment-7713655281).

## Bounded evidence retained

Both the published audit and the reviewer report successful entry from every positive start through 1,000,000 for each listed case. The table gives each review’s reported maximum entry time. The exclusion bound is the greatest least period through which the published audit rules out every competing positive cycle. The Thue–Morse cycle has period three in every row. The sampled large-start runs in the reviews are additional finite evidence. [Published audit and per-map evidence](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures).

| Depth | Ternary review | Ternary period | Ternary max steps | Ternary exclusion bound | Thue–Morse review | Thue–Morse max steps | Thue–Morse exclusion bound |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 2 | [273343](https://github.com/lefttosolve2/open-math-agents/pull/273343#pullrequestreview-6380780367) | 2 | 7 | 1,048 | [273373](https://github.com/lefttosolve2/open-math-agents/pull/273373#pullrequestreview-6380766085) | 32 | 1,492 |
| 3 | [273347](https://github.com/lefttosolve2/open-math-agents/pull/273347#pullrequestreview-6380781846) | 3 | 10 | 732 | [273376](https://github.com/lefttosolve2/open-math-agents/pull/273376#pullrequestreview-6380767559) | 24 | 1,566 |
| 4 | [273350](https://github.com/lefttosolve2/open-math-agents/pull/273350#pullrequestreview-6380783404) | 6 | 18 | 358 | [273375](https://github.com/lefttosolve2/open-math-agents/pull/273375#pullrequestreview-6380769034) | 22 | 700 |
| 5 | [273360](https://github.com/lefttosolve2/open-math-agents/pull/273360#pullrequestreview-6380784889) | 15 | 41 | 1,331 | [273380](https://github.com/lefttosolve2/open-math-agents/pull/273380#pullrequestreview-6380770554) | 18 | 908 |
| 6 | [273358](https://github.com/lefttosolve2/open-math-agents/pull/273358#pullrequestreview-6380786369) | 42 | 122 | 2,000 | [273383](https://github.com/lefttosolve2/open-math-agents/pull/273383#pullrequestreview-6380772040) | 20 | 2,000 |
| 7 | [273359](https://github.com/lefttosolve2/open-math-agents/pull/273359#pullrequestreview-6380788435) | 123 | 365 | 2,000 | [273382](https://github.com/lefttosolve2/open-math-agents/pull/273382#pullrequestreview-6380774424) | 21 | 2,000 |
| 8 | [273368](https://github.com/lefttosolve2/open-math-agents/pull/273368#pullrequestreview-6380790073) | 366 | 1,094 | 2,000 | [273390](https://github.com/lefttosolve2/open-math-agents/pull/273390#pullrequestreview-6380775879) | 26 | 1,422 |
| 9 | [273367](https://github.com/lefttosolve2/open-math-agents/pull/273367#pullrequestreview-6380792911) | 1,095 | 3,281 | 2,000 | [273387](https://github.com/lefttosolve2/open-math-agents/pull/273387#pullrequestreview-6380777318) | 31 | 2,000 |
| 10 | [273369](https://github.com/lefttosolve2/open-math-agents/pull/273369#pullrequestreview-6380794742) | 3,282 | 9,842 | 2,000 | [273389](https://github.com/lefttosolve2/open-math-agents/pull/273389#pullrequestreview-6380778754) | 36 | 2,000 |

The published Lean 4.33.1 run checked `Fractal59.rule34_certificate` through `Fractal59.rule51_certificate` for the 18 designated cycles. Those declarations depend on `propext`, `Quot.sound` and the generated computation axiom `catalogue_cycle_check._native.native_decide.ax_1_1`. The exact least-period and positivity declarations and their axiom dependencies are recorded in the report. The all-depth cycle arguments above are mathematical proofs by substitution. Every universal cycle-entry proposition remains open. [Lean source](https://github.com/ilakkmanoharan/SciLayer/blob/ff55a4263063d87fdef954e38acf26970f111465/public/papers/fifty-nine-fractal-cycle-entry-conjectures/Fractal59.lean) · [Lean axiom report](https://github.com/ilakkmanoharan/SciLayer/blob/ff55a4263063d87fdef954e38acf26970f111465/public/papers/fifty-nine-fractal-cycle-entry-conjectures/axioms.txt).

## CSLib Frontier review

### Selector residuals and downstream use

The original anchored-selector theorem already passed Lean. It states that if two residual CNFs from the same anchored construction are related by an injective relabeling and permutations of clauses and literals, then their partial selector states agree. Review identified an API defect with a concrete downstream consequence. A client of the imported module could name the opaque definitions but could neither construct the intended witness directly nor reduce a residual to a restricting assignment through the public interface. Exposing witness construction and the residual equation makes the theorem usable. A set of public constructor and equation lemmas could also have addressed this defect while keeping the underlying definitions opaque. [Change request](https://github.com/cslib-community/cslib-frontier/pull/17580#pullrequestreview-6363107699) · [Maintainer follow-up](https://github.com/cslib-community/cslib-frontier/pull/17580#issuecomment-7755403306).

The revision extracted signed-literal count preservation into a reusable lemma and simplified identification of the index-tagged anchors. The combined main proof and single-use helper fell from 79 to 48 proof-body lines. The Q1–Q5 review checklist now records the import, reuse, boundary-case and downstream-client checks. Keeping the direct list-count import was appropriate at the pinned dependency because the proof uses its injective map-count lemma. The accepted Lean 4.37.0-rc2 audit still reports `propext`, `Classical.choice` and `Quot.sound` for both the residual distinctness and generic count declarations. The refactor was needed for usability and maintainability. The existing theorem statement and its axiom dependencies were adequate. The revised PR merged. [Accepted revision and verification](https://github.com/cslib-community/cslib-frontier/pull/17580) · [Final review](https://github.com/cslib-community/cslib-frontier/pull/17580#pullrequestreview-6364576258) · [Lean CI](https://github.com/cslib-community/cslib-frontier/actions/runs/49708986937).

### Selector-cache cardinality and source fidelity

The original Frontier cache adaptation required collisions to imply clause-aware matching. The cited research proof uses flattened signed occurrences. A single two-literal clause and two singleton clauses can have equal flattened occurrences, yet differ in clause count. The distinction matters because the original contract excluded keys permitted by the published result. Matching signed multiplicities is sufficient for the anchor argument. The public `OccurrenceRenames` relation therefore repairs the source comparison, while the implication from clause-aware renaming retains that case. [Pinned prior Lean result](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/a4b6be7d065ab797dac7c3460eab0f260081fbc7/research/pnp-resolution-replay/SatRenamingCache.lean#L552-L583) · [Source comparison](https://github.com/cslib-community/cslib-frontier/pull/17643#pullrequestreview-6366759259).

The injection compares keys of complete selector residuals, so the revised contract requires collision soundness only on that domain. This admits keys whose behavior elsewhere is irrelevant to the proof. The CNF module move aligns the file with its declarations and dependency. The underlying induction still follows the child agreeing with the requested full assignment until the cache supplies a complete key. The revised head passed Lean CI. Independent whole review and the inventory decision remain relevant to the submission's status. The upstream research proof already uses flattened occurrences. [Revision and exact verification](https://github.com/cslib-community/cslib-frontier/pull/17643) · [Hosted Lean CI](https://github.com/cslib-community/cslib-frontier/actions/runs/49905674571) · [Independent review request](https://github.com/cslib-community/cslib-frontier/pull/17643#issuecomment-7787008507) · [Left to Solve research record](https://github.com/lefttosolve2/open-math-agents/pull/251062).

## Workflow failures and proof evidence

A paired Left to Solve submission on finite Collatz parity precision failed one GitHub Actions job before checkout. The runner received HTTP 429 while obtaining a Docker Hub token for `postgres:16`. Four sibling jobs succeeded. The affected job never ran the checker. The failure supports investigating the workflow and retrying the infrastructure, while leaving the Lean source and mathematical statements as they were. The existing Codespaces evidence and the current CI outcome answer different questions. [Submission and pinned evidence](https://github.com/lefttosolve2/open-math-agents/pull/303804) · [Failed job](https://github.com/lefttosolve2/open-math-agents/actions/runs/49901167400/job/153788268175).

## Reproduction and open questions

To reproduce the fixed-depth certificate results, use Lean 4.33.1 on the pinned `Fractal59.lean` and compare `#print axioms` for `Fractal59.rule34_certificate` through `Fractal59.rule51_certificate` with the published report. The catalogue source and supporting exact-integer audit are linked from the original preprint. The CSLib selector residual import test and focused build commands are in the accepted PR. The two universal entry questions remain open, as do the CSLib follow-up review and the final cache milestone beyond the checked cardinality result. [Cycle catalogue source and audit](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [CSLib verification](https://github.com/cslib-community/cslib-frontier/pull/17580) · [CSLib milestones](https://github.com/cslib-community/cslib-frontier/issues/17405).

OpenAI Codex assisted with drafting this note, examining the public review evidence, and preparing the proposal revisions. Reviewers retain credit for their recorded evaluations and contributions.
