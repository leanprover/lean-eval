# `deterministic_nonbipartite_ramanujan_graphs`

Deterministic nonbipartite Ramanujan graphs in every fixed degree

- Problem ID: `deterministic_nonbipartite_ramanujan_graphs`
- Group: `formalization-evaluation`
- Status: `draft`
- Visible: yes
- Statement Revision: 1
- Tags: none
- Submitter: AIandLabor
- Notes: Existence form of Theorem 1.1. For every fixed degree d ≥ 3 and every sufficiently large even order n, the statement asks for a simple connected d-regular nonbipartite graph on n vertices whose adjacency eigenvalues are either d or lie strictly between -2√(d-1) and 2√(d-1). The cited theorem bounds the spectrum on the orthogonal complement of the constant vector. Here every eigenvalue must be d or lie in the open window; connectedness is required explicitly, which makes d a simple eigenvalue and so makes the two formulations equivalent. Nonbipartiteness is recorded explicitly but is implied, since -d lies outside the window. The even-order hypothesis matches the cited construction. The benchmark asks for existence of such a graph, not for the paper's deterministic adjacency-list algorithm or its running-time bound. Eigenvalues are those of the real adjacency matrix, via mathlib's Hermitian spectral theorem. Classical decidability is used so that degrees and the adjacency matrix are available for an arbitrary simple graph on Fin n.

- Source: OpenAI, Deterministic nonbipartite Ramanujan graphs in every fixed degree, preprint, 23 September 2026, Theorem 1.1, https://github.com/openai/math/blob/main/preprints/Deterministic-nonbipartite-Ramanujan-graphs-in-every-fixed-degree-September-23-2026/paper.pdf. Earlier probabilistic existence: J. Huang, T. McKenzie and H.-T. Yau, Ramanujan property and edge universality of random regular graphs, arXiv:2412.20263.
- Informal solution: The cited preprint constructs the graphs deterministically. For fixed d ≥ 3 it pairs stubs deterministically starting from the empty pairing, pairs off the unresolved stubs that are close to one another or to a short cycle, completes the boundary, and then repairs the spectrum by biased edge switches that preserve simplicity and d-regularity. After the repair, every adjacency eigenvalue on the orthogonal complement of the constant vector satisfies -2√(d-1) < λ < 2√(d-1), which forces the graph to be connected and nonbipartite. The construction applies to every sufficiently large even order. Alternatively, the existence statement follows from Huang, McKenzie and Yau: a uniformly random d-regular graph satisfies the closed Ramanujan bound with limiting probability bounded away from zero, and continuity of the limiting edge law gives the same limit for the strict bound, so strict Ramanujan graphs exist at every sufficiently large order with dn even. The deterministic paper's contribution, a polynomial-time construction at every large even order, is not part of this statement.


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
