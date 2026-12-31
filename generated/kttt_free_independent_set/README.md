# `kttt_free_independent_set`

Dhawan–Janzer–Methuku: independent sets in K_{t,t,t}-free graphs

- Problem ID: `kttt_free_independent_set`
- Group: `formalization-evaluation`
- Status: `draft`
- Visible: yes
- Statement Revision: 1
- Tags: none
- Submitter: AIandLabor
- Notes: A simple graph G on Fin n contains K_{t,t,t} (HasKttt t G) if there are three pairwise disjoint Finsets A, B, C of size t with all cross-edges present in G. Average degree d is expressed via ∑ v, (G.degree v : ℝ) = d * n with d ≥ d₀ (valid for all real d ≥ d₀, and trivially satisfied when n = 0 with I = ∅). Setting t = 1 recovers Shearer's 1983 bound for triangle-free graphs.
- Source: Abhishek Dhawan, Oliver Janzer, and Abhishek Methuku, Independent sets and colorings of K_{t,t,t}-free graphs, arXiv:2511.17191v2 (4 December 2025), Theorem 1.6. Resolves the 1981 conjecture of M. Ajtai, P. Erdős, J. Komlós, and E. Szemerédi for all 3-colorable forbidden graphs F, with leading constant 1, matching J. B. Shearer's 1983 bound for K_3.
- Informal solution: Dhawan, Janzer, and Methuku (arXiv:2511.17191v2, Theorem 1.6) combine a Turán-type triangle bound for K_{t,t,t}-free graphs of bounded maximum degree (every n-vertex K_{t,t,t}-free graph of maximum degree Δ contains O(n Δ^{2 - 1/t^2}) triangles, Section 3) with a modified Rödl nibble alternating between cleaning and nibble phases (Sections 5–6). In each cleaning step, a high-degree vertex is removed while tracking its effect on the remaining average degree; once the maximum degree is sufficiently close to the average degree, a nibble step extracts a small independent set. If many cleaning steps occur, a greedy independent set on the surviving graph already achieves (1 - ε) n log d / d; otherwise, the union of the nibble independent sets attains the bound.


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
