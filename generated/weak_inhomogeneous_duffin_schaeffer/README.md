# `weak_inhomogeneous_duffin_schaeffer`

Weak inhomogeneous Duffin–Schaeffer conjecture

- Problem ID: `weak_inhomogeneous_duffin_schaeffer`
- Group: `formalization-evaluation`
- Status: `draft`
- Visible: yes
- Statement Revision: 1
- Tags: none
- Submitter: AIandLabor
- Notes: Distance to the nearest integer is the norm on the unit circle ℝ/ℤ. The sum is taken over q ≥ 1; the q = 0 term is set to zero. Nonnegativity of ψ makes divergence equivalent to failure of summability. The almost-everywhere quantifier is with respect to Lebesgue measure on ℝ, matching the cited theorem. The nearest integer is unrestricted, so this is the weak form: no coprimality condition is imposed. The statement is the divergence implication only, with no convergence converse, no monotonicity hypothesis on ψ, and no Diophantine restriction on the shift γ. This is distinct from the homogeneous Duffin–Schaeffer theorem already in the catalog.

- Source: OpenAI, The Weak Inhomogeneous Duffin–Schaeffer Conjecture, preprint, 25 September 2026, Theorem 1.1, https://github.com/openai/math/blob/main/preprints/The-weak-inhomogeneous-Duffin-Schaeffer-conjecture-September-25-2026/paper.pdf. The conjecture is Conjecture 1.22 of S. Chow and N. Technau, Littlewood and Duffin–Schaeffer-type problems in diophantine approximation, arXiv:2010.09069.
- Informal solution: The cited preprint proves the divergence implication for every fixed real shift. The argument reduces the limsup statement to uniformly controlled tests on finite collections of approximation intervals, then estimates the overlaps of those intervals by a second-moment method adapted to the inhomogeneous setting. The totient weight φ(q)/q remains in the divergence hypothesis even though numerators are unrestricted. Full measure is obtained directly, without a zero-one law: the case where ψ(q) does not tend to zero follows from equidistribution of the approximation sets (Lemma 2.1), and otherwise, if a set of positive measure avoided every approximation set in a tail, approximating it by a finite union of intervals and combining equidistribution of the weighted sums with the second-moment bound gives a contradiction (Proposition 5.10). The exceptional null set may depend on both the shift γ and the approximation function ψ.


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
