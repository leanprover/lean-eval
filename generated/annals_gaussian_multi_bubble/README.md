# `annals_gaussian_multi_bubble`

The Gaussian multi-bubble theorem

- Problem ID: `annals_gaussian_multi_bubble`
- Group: `formalization-evaluation`
- Status: `draft`
- Visible: yes
- Statement Revision: 1
- Tags: annals
- Submitter: Kim Morrison
- Notes: Stated against Tau Ceti's clusters for the Gaussian weight. For 2 ≤ q ≤ n + 1 and v with positive
coordinates of sum one, there is a simplicial q-cluster in ℝⁿ of Gaussian measure v, and a
q-cluster of Gaussian measure v attains the isoperimetric profile
(`TauCeti.isoperimetricProfile`, the infimum of the Gaussian perimeters ½ ∑ P_γ(Ωᵢ)) if and only
if it agrees up to null sets with a simplicial cluster. A simplicial cluster, defined inline, has
as cells the strict Voronoi cells of q equidistant points.

- Source: E. Milman and J. Neeman, `The Gaussian Double-Bubble and Multi-Bubble Conjectures`, Annals of Math, 195 (1) 2022, 89–206, https://doi.org/10.4007/annals.2022.195.1.2 (arXiv:1805.10961). Theorems 1.1 and 1.2.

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
