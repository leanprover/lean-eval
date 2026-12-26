# `annals_glauberman_degree_divisibility`

Glauberman degree-divisibility

- Problem ID: `annals_glauberman_degree_divisibility`
- Group: `formalization-evaluation`
- Status: `draft`
- Visible: yes
- Statement Revision: 1
- Tags: annals
- Submitter: Kim Morrison
- Notes: Stated against Tau Ceti's Glauberman correspondence. A finite solvable group S acts by automorphisms
on a finite group Γ of coprime order. If an S-invariant irreducible complex character θ of Γ and an
irreducible character θ* of the fixed subgroup C_Γ(S) correspond to each other, then θ*(1) divides
θ(1). The correspondence is `TauCeti.GroupCompositionSeries.glaubermanLift`, Glauberman's
construction along a composition series of S, in the direction from θ* to θ. Hartley and Turull
reduced the theorem to a congruence condition on Green functions of finite groups of Lie type, whose
proof the paper completes; that condition is not part of the statement.

- Source: M. Geck, `Green functions and Glauberman degree-divisibility`, Annals of Math, 192 (1) 2020, 229–249, https://doi.org/10.4007/annals.2020.192.1.4 (arXiv:1904.04586). §1, Glauberman degree-divisibility.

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
