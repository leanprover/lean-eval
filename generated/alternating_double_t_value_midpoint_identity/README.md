# `alternating_double_t_value_midpoint_identity`

Lupu: midpoint identity for alternating double t-values

- Problem ID: `alternating_double_t_value_midpoint_identity`
- Group: `formalization-evaluation`
- Status: `draft`
- Visible: yes
- Statement Revision: 1
- Tags: none
- Submitter: AIandLabor
- Notes: Pairs of positive odd integers a > b are parameterized bijectively by (m, n) : ℕ × ℕ via b = 2n + 1 and a = 2(m + n + 1) + 1. The series ∑_{a > b} 1 / (a^s b^r) over odd a > b converges absolutely exactly when s ≥ 2 and r ≥ 1. Since p ≥ 2 and q ≥ 1, this holds for (p, q) on the left, for doubleT j (w - j) with 2 ≤ j ≤ p (as w - j ≥ q ≥ 1), and for doubleT (w - j) j with 2 ≤ j ≤ q (as w - j ≥ p ≥ 2); every singleT argument is at least 2. So every family is absolutely summable on ℕ × ℕ, the iterated tsum equals the double sum, and no tsum takes the junk value 0. The case p = 1, where D_{1,q} converges only conditionally, is outside Theorem 1.1 and is excluded.
- Source: Cezar Lupu, A midpoint identity and a converse for alternating double t-values, arXiv:2612.50910v1 (31 December 2026), Theorem 1.1. For p ≥ 2 it expresses the doubly barred alternating double t-value D_{p, q} (q odd) and the ordinary double t-value t(p, q) (q even) in terms of ordinary single and double t-values of the same weight w = p + q and depth at most two; the odd case answers a question of Charlton (with Corollary 2.2 covering p = 1).
- Informal solution: Lupu (arXiv:2612.50910v1, Theorem 1.1, proved in Section 2). For odd a > b > 0 exactly one of (a + b)/2 and (a - b)/2 is odd (the first when a ≡ b mod 4); call it c, so 2c - a = χ(a) χ(b) b. For fixed a, the map b ↦ c is a permutation of the odd integers below a: given odd c < a, b = |2c - a| is the unique preimage. Since (χ(a) χ(b))^q is χ(a) χ(b) for odd q and 1 for even q, reindexing the absolutely convergent series gives M_{p,q} = ∑_{a > c, a, c odd} 1 / (a^p (2c - a)^q) (2.1). Expand the summand in partial fractions in a: 1 / (a^p (2c - a)^q) = ∑_{j=1}^p A_j / ((2c)^{w-j} a^j) + ∑_{j=1}^q B_j / ((2c)^{w-j} (2c - a)^j), with A_j = C(w - j - 1, q - 1) and B_j = C(w - j - 1, p - 1) (2.2). Sum over a > c and then over odd c. The two j = 1 terms are separately divergent, but since A_1 = B_1 = C(w - 2, p - 1) they combine to A_1 (2c)^{1-w} K_c(a) with K_c(a) = 1/a + 1/(2c - a), and Lemma 2.1 shows ∑_{a > c} K_c(a) = -1/c: for c < a < 2c the two denominators run once through the odd numbers below 2c other than c, and for a > 2c a shift by 2c telescopes to minus the same harmonic sum. This gives -A_1 t(w) / 2^{w-1}. For j ≥ 2 the terms in a^{-j} give A_j t(j, w - j) / 2^{w-j}, since (2c)^{j-w} = 2^{j-w} c^{j-w} and a > c. For the terms in (2c - a)^{-j}, splitting at a = 2c gives ∑_{a > c} (2c - a)^{-j} = ∑_{b < c} b^{-j} + (-1)^j t(j), and summing against c^{j-w} over c gives B_j (t(w - j, j) + (-1)^j t(j) t(w - j)) / 2^{w-j}. Adding these contributions gives (1.3).


Do not modify `Challenge.lean` or `Solution.lean`. Those files are part of the
trusted benchmark and fixed by the repository.

Write your solution in `Submission.lean` and any additional local modules under
`Submission/`.

Participants may use declarations from the existing Mathlib imports. Broadening
the import header (especially to `import Mathlib`) can change elaboration of the
fixed statement; any added import must leave `lake build Solution` green. Helper
code not available through compatible imports must be inlined into the workspace.

Multi-file submissions are allowed through `Submission.lean` and additional local
modules under `Submission/`.

`lake test` runs comparator for this problem. The command expects a comparator
binary in `PATH`, or in the `COMPARATOR_BIN` environment variable.
