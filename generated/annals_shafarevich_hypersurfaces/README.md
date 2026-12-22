# `annals_shafarevich_hypersurfaces`

The Shafarevich conjecture for hypersurfaces in abelian varieties

- Problem ID: `annals_shafarevich_hypersurfaces`
- Group: `formalization-evaluation`
- Status: `draft`
- Visible: yes
- Statement Revision: 1
- Tags: annals
- Submitter: Kim Morrison
- Notes: Stated against Tau Ceti's abelian varieties, abelian schemes, Néron–Severi groups and good
reduction of closed subschemes. K is a number field, S a finite set of primes, and A an abelian
variety over K of dimension at least 4 with an abelian scheme model over the S-integers. The
smooth hypersurfaces H ⊆ A (effective Cartier divisors) whose line bundle has a given ample class
in Pic(A)/Pic⁰(A), and whose closure in the model is smooth over the S-integers, are the
translates by points of A(K) of the members of a finite set of closed subschemes.

- Source: B. Lawrence and W. Sawin, `The Shafarevich conjecture for hypersurfaces in abelian varieties`, Annals of Math, 202 (3) 2025, 857–1000, https://doi.org/10.4007/annals.2025.202.3.1 (arXiv:2004.09046). Theorem 1.1 (Theorem 9.4).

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
