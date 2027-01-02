# `malykhin_ryutin_trig_l1_concentration`

Areshidze: Malykhin–Ryutin conjecture on L¹ concentration of trigonometric polynomials

- Problem ID: `malykhin_ryutin_trig_l1_concentration`
- Group: `formalization-evaluation`
- Status: `draft`
- Visible: yes
- Statement Revision: 1
- Tags: none
- Submitter: AIandLabor
- Notes: The circle 𝕋 = ℝ / 2πℤ with Lebesgue measure is represented by the fundamental domain Set.Ico 0 (2 * Real.pi) with MeasureTheory.volume. Since trigPoly n a b is continuous and 2π-periodic, ∃ x, trigPoly n a b x ≠ 0 is equivalent to nonzero L¹-norm on [0, 2π). Equality is attained (up to translation on the circle and nonzero scaling) by the arc [-π/(2(n+1)), π/(2(n+1))] and the polynomial R_n(x) = cos((n+1)x) / (cos x - cos(π/(2(n+1)))), extended by continuity at the endpoints; in the Lean coordinates, use a translate lying in [0, 2π).
- Source: Nika Areshidze, Sharp L^1 concentration inequalities for trigonometric polynomials, arXiv:2612.43261v1 (27 December 2026), Corollary 1.2. Resolves the conjecture of Yu. V. Malykhin and K. S. Ryutin for all n ≥ 1.
- Informal solution: Areshidze (arXiv:2612.43261v1) first proves Theorem 1.1: for every n ≥ 1 and 0 < a < π, the maximum A_n(a) of ∫_E |T(x)| dx over L¹-normalized real trigonometric polynomials T of degree at most n and measurable sets E ⊆ 𝕋 of measure 2a is attained uniquely (up to translation and sign) by an interval E_0 = [-a, a] and an even polynomial T_a positive on [-a, a] with 2n simple zeros outside [-a, a]. By continuity and strict monotonicity of A_n, the minimum measure m_n(α) of a set carrying fraction α of ‖T‖_1 equals 2 A_n⁻¹(α). For α = 1/2, Theorem 1.1 and (1.2) show that every minimizing set is an interval on which the extremal polynomial has constant sign. The interval case of Malykhin and Ryutin (Sb. Math. 205 (2014), Section 3, case K = 1), which is valid for every n ≥ 1, then gives m_n(1/2) = π/(n+1) for every n ≥ 1 (Corollary 1.2), with extremal pair [-π/(2(n+1)), π/(2(n+1))] and R_n(x) = cos((n+1)x) / (cos x - cos(π/(2(n+1)))).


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
