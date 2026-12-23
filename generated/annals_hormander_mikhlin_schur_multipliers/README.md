# `annals_hormander_mikhlin_schur_multipliers`

Hörmander–Mikhlin criterion for Schur multipliers on Schatten classes

- Problem ID: `annals_hormander_mikhlin_schur_multipliers`
- Group: `formalization-evaluation`
- Status: `draft`
- Visible: yes
- Statement Revision: 1
- Tags: annals
- Submitter: Kim Morrison
- Notes: Stated against Tau Ceti's Schur multipliers on Schatten classes. For 1 < p < ∞ and an essentially
bounded symbol M : ℝⁿ × ℝⁿ → ℂ of class C^{[n/2]+1} off the diagonal, the norm of the Schur
multiplier S_M on S_p(L²(ℝⁿ)) (`TauCeti.schurMultiplierNorm`) is at most C p²/(p - 1) |||M|||_HMS,
where C depends only on n and |||M|||_HMS is the sum over multi-indices |γ| ≤ [n/2]+1 of the
essential suprema of |x - y|^{|γ|} (|∂_x^γ M| + |∂_y^γ M|), defined inline. Essential boundedness
of M is no restriction, since |||M|||_HMS is infinite otherwise.

- Source: J. M. Conde-Alonso, A. M. González-Pérez, J. Parcet and E. Tablate, `Schur multipliers in Schatten-von Neumann classes`, Annals of Math, 198 (3) 2023, 1229–1260, https://doi.org/10.4007/annals.2023.198.3.5 (arXiv:2201.05511). Theorem A.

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
