# The Squarefree Members of OEIS A374464

**Ilakkuvaselvi Manoharan**  
Independent Researcher, Naperville, Illinois, USA  
[ORCID 0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416)  
Preprint, December 14, 2026

## Abstract

Let $T$ be the completely multiplicative map that sends each prime to its successor prime, and let $S$ be the set of positive integers for which $n$ and $\sigma(T(n))$ have the same odd part. We prove that the squarefree members of $S$ are exactly $1,2,3,6$. The proof uses the largest prime factor and a strict form of the doubling-interval prime bound. A submitted Lean reduction combines the squarefree result with a uniform bound on prime divisors of nonsquarefree members and a primitive-divisor lemma to imply finiteness of $S$. The prime-divisor bound for nonsquarefree members remains open in this work. The primitive-divisor lemma follows from Bang–Zsigmondy on paper and remains an explicit hypothesis of the Lean reduction.

## 1. Definition and prior work

Write $p^+$ for the least prime exceeding $p$. For $n=\prod_p p^{a_p}>0$, set $T(n)=\prod_p (p^+)^{a_p}$ and let $\operatorname{odd}(n)=n/2^{v_2(n)}$. Here $\sigma(m)=\sum_{d\mid m}d$. OEIS A003961 records $T$. Antti Karttunen’s A374464 records the set

$$
S=\{n\ge1: \operatorname{odd}(n)=\operatorname{odd}(\sigma(T(n)))\}
$$

and asks whether it is finite. The Left to Solve registration, credited to GitHub contributor max-otc, uses the same definitions and states `S.Finite`. [OEIS A003961](https://oeis.org/A003961) · [Antti Karttunen, OEIS A374464](https://oeis.org/A374464/internal) · [Pinned Lean registration](https://github.com/ilakkmanoharan/open-math-agents/blob/cecfd8aa15d904941e99cd7dcb1bdc690d7f096c/statements/oeis-a374464.lean)

For $n>1$, $T(n)>n$ and $\sigma(T(n))\ge T(n)$. It follows that $n\in S$ is equivalent to $\sigma(T(n))=2^t n$ for some integer $t\ge1$. The equality of odd parts makes the ratio a power of 2. The strict inequality makes its exponent positive. For $n=1$, both sides of the odd-part test are 1.

## 2. Squarefree classification

**Theorem.** For every natural number $n$,

$$
n\in S\ \text{and}\ n\text{ is squarefree}
\quad\Longleftrightarrow\quad n\in\{1,2,3,6\}.
$$

**Proof.** For squarefree $n$, its successor primes are distinct, so multiplicativity of $\sigma$ gives

$$
\sigma(T(n))=\prod_{r\mid n,\ r\text{ prime}}(r^++1).
$$

Let $p$ be the largest prime factor of $n$, and suppose $p\ge5$. Membership in $S$ implies $p\mid\sigma(T(n))$, since $p$ divides the odd part of $n$. Thus $p$ divides one factor $r^++1$ of the displayed product. Every successor prime in that product is odd. Hence $2p\mid r^++1$. If $r<p$, then $r^+\le p$, giving $r^++1<2p$. If $r=p$, the strict bound $p^++1<2p$ gives the same inequality. Both contradict divisibility by $2p$. All prime factors of a squarefree member are therefore in $\{2,3\}$, so it divides 6. Conversely, the respective values of $\sigma(T(n))$ for $n=1,2,3,6$ are $1,4,6,24$. Each has the same odd part as its corresponding $n$. [Pinned classification proof](https://github.com/ilakkmanoharan/open-math-agents/blob/cecfd8aa15d904941e99cd7dcb1bdc690d7f096c/proofs/oeis-a374464.R1.H1.lean)

The prime-gap inequality is classical in strength. Nagura gives a prime between $p$ and $6p/5$ for $p\ge29$, which suffices, and the remaining primes $5,7,11,13,17,19,23$ can be checked directly. The Lean submission instead follows the architecture of Mathlib’s proof of Bertrand’s postulate. For $n\ge2048$, if there is no prime $q$ with $n<q$ and $q+1<2n$, the only possible prime factor of $\binom{2n}{n}$ above $2n/3$ is $2n-1$. The proof absorbs that factor with a strengthened binomial coefficient estimate and obtains a contradiction. For $5\le p<2048$, it checks strict overlap for the prime witnesses $7,11,17,29,53,97,181,347,673,1301,2503$. The code credits Patrick Stevens and Bolton Bailey for the adapted Mathlib argument. [Nagura, 1952](https://www.jstage.jst.go.jp/article/pjab1945/28/4/28_4_177/_article) · [Mathlib Bertrand source at the checker pin](https://github.com/leanprover-community/mathlib4/blob/0df444a360eaa60ab8c11dca51a86af692955474/Mathlib/NumberTheory/Bertrand.lean)

## 3. Conditional finiteness of the full sequence

The submitted reduction has three exact hypotheses.

1. `H1` states finiteness of $\{n\in S:n\text{ is squarefree}\}$. The submitted `OMA.solution` proves this from the classification above. The stronger biconditional is the separately named theorem `A374SquarefreeExact.squarefree_member_exact` in the same proof file.
2. `H2` asks for a uniform bound $D$ such that every prime divisor of every nonsquarefree $n\in S$ is at most $D$.
3. `H3` asserts that for every odd prime $q$ and every integer $a\ge2$, there is an odd prime divisor $r$ of $\sigma(q^a)$ with $r\ge a+2$.

Here `H1` and `H2` give a common prime-divisor bound $B\ge3$ for all members. If $p^a$ exactly divides a member $n$ with $a\ge2$, apply `H3` with $q=p^+$. By multiplicativity, the resulting odd prime $r$ divides $\sigma(T(n))$. It therefore divides $\operatorname{odd}(n)$ and $n$. Consequently $a+2\le r\le B$. All prime exponents are at most $B-2$, including those equal to 1. Every $n\in S$ divides $(B!)^{B-2}$, proving finiteness under the three hypotheses. [Pinned reduction](https://github.com/ilakkmanoharan/open-math-agents/blob/cecfd8aa15d904941e99cd7dcb1bdc690d7f096c/reductions/oeis-a374464.R1.lean)

There is a direct paper proof of `H3` from Bang–Zsigmondy. For $m=a+1\ge3$ and $q$ odd, the primitive-divisor exceptions for $q^m-1$ do not apply. A primitive prime divisor $r$ has multiplicative order $m$ for $q$ modulo $r$, so $m\mid r-1$ and $r\ge a+2$. In particular $r$ is odd and does not divide $q-1$. Since $q^m-1=(q-1)\sigma(q^a)$, it divides $\sigma(q^a)$. This use of Bang–Zsigmondy is outside the submitted Lean proof. [Bang–Zsigmondy theorem and exceptions](https://kokunoyumeto.github.io/open-math-courses-public/courses/TR-BAKER/TR-BAKER-16.html)

## 4. Formal evidence and reproduction

Left to Solve PR #188764 includes both the reduction and the squarefree proof at head `cecfd8aa15d904941e99cd7dcb1bdc690d7f096c`. The exact reduction theorem is `OMA.R_oeis_a374464_R1.main`, with type `H1 → H2 → H3 → type_of% @OMA.S_oeis_a374464.main`. The exact child theorem is `OMA.solution : OMA.R_oeis_a374464_R1.H1`. The pinned reduction and proof files have Git blob IDs `89d65ccd01b424579739f34e4d24f50c209c1de1` and `52362834d20edd0e3244627624565d4deb205581`, respectively. In GitHub Codespaces, a focused Lean 4.33.1 replay checked the exact registered, reduction, and proof declaration bodies, using the pinned Formal Conjectures revision and Mathlib revision `0df444a360eaa60ab8c11dca51a86af692955474`. The replay staged the declarations together and used targeted Mathlib imports. The reduction `OMA.R_oeis_a374464_R1.main`, the strict prime-gap lemma `A374Bertrand.nextPrime_gap_for_all_primes`, the classification `A374SquarefreeExact.squarefree_member_exact`, and `OMA.solution` each report `[propext, Classical.choice, Quot.sound]`. The registered conjecture has a placeholder, and none of these audited declarations depends on it. The public checker batch was still open at the release check. [Checker batch #188764](https://github.com/lefttosolve2/open-math-agents/pull/188764) · [Pinned submission](https://github.com/ilakkmanoharan/open-math-agents/commit/cecfd8aa15d904941e99cd7dcb1bdc690d7f096c)

To reproduce, use a GitHub Codespace for the submission fork and its pinned Formal Conjectures commit `9097e2f90e66d2f6244209cb1c07f7120d17ec53` with Lean 4.33.1. Keep both files in the checkout so the proof can import its own reduction. Run the two checks and retain each verdict log before moving to the next.

```sh
git checkout --detach cecfd8aa15d904941e99cd7dcb1bdc690d7f096c
tools/oma.sh setup
tools/oma.sh check oeis-a374464.R1
tools/oma.sh check oeis-a374464.R1.H1
```

The checker audits the two submitted declarations. To audit the stronger classification separately, add `#print axioms A374SquarefreeExact.squarefree_member_exact` to a scratch copy of the proof and compile with the registered modules staged. `H2` and `H3` are theorem premises in the source, distinct from any kernel axioms a replay reports. [Left to Solve verifier](https://github.com/lefttosolve2/open-math-agents/blob/main/VERIFY.md)

## Attribution and disclosure

Ilakkuvaselvi Manoharan is credited on the reduction and squarefree proof. Antti Karttunen is credited on the OEIS entry, and max-otc on the registered Lean statement. The adapted Mathlib proof retains the copyright and author attribution to Patrick Stevens and Bolton Bailey in its source. OpenAI Codex (GPT-6 family) assisted with the Lean submission and manuscript drafting.
