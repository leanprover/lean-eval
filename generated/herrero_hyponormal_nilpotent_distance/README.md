# `herrero_hyponormal_nilpotent_distance`

Yang: distance from hyponormal operators to nilpotents of order m (implies Herrero's conjecture)

- Problem ID: `herrero_hyponormal_nilpotent_distance`
- Group: `formalization-evaluation`
- Status: `draft`
- Visible: yes
- Statement Revision: 1
- Tags: none
- Submitter: AIandLabor
- Notes: A bounded linear operator A : H →L[ℂ] H on a complex Hilbert space is hyponormal if ‖A^* x‖ ≤ ‖A x‖ for all x ∈ H (equivalently A^* A ≥ A A^*). Operator powers T ^ m use the standard ring structure on H →L[ℂ] H. Equality holds for m = 2, A = (1/2)[[1,1],[1,1]] (a rank-one orthogonal projection in M_2(ℂ)) and T = [[0,1],[0,0]], where ‖A - T‖ = 1/√2 (Corollary 2.2 of Yang 2026). The statement also holds trivially when H is zero-dimensional since both sides equal 0.
- Source: Shanshan Yang, Herrero's conjecture and the distance from self-adjoint matrices to nilpotents, arXiv:2612.45082v1 (28 December 2026), Theorem 1.1 (hyponormal case; via Corollary 2.2 this proves D. A. Herrero's Conjecture 2.29 with optimal constant C = 1).
- Informal solution: Following Section 2 of Yang (arXiv:2612.45082v1), let P_j (0 ≤ j ≤ m) be the orthogonal projection onto ker(T^j), giving an increasing chain 0 = P_0 ≤ P_1 ≤ ... ≤ P_m = I with (I - P_{j-1}) T P_j = 0 for all 1 ≤ j ≤ m. Since A is hyponormal (A A^* ≤ A^* A), every orthogonal projection P satisfies ‖P A‖^2 = ‖P A A^* P‖ ≤ ‖P A^* A P‖ = ‖A P‖^2. Using the orthogonality of the ranges of P_{j-1} A P_j and (I - P_{j-1}) A P_j, induction on k yields the hyponormal case of Lemma 2.1 (η(A) = 0): ‖A P_k‖^2 ≤ ∑_{j=1}^k ‖(I - P_{j-1}) A P_j‖^2. At k = m (where P_m = I), each summand satisfies ‖(I - P_{j-1}) A P_j‖ = ‖(I - P_{j-1}) (A - T) P_j‖ ≤ ‖A - T‖, giving ‖A‖^2 ≤ m ‖A - T‖^2 and hence ‖A‖ / √m ≤ ‖A - T‖.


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
