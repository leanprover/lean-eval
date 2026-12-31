import Mathlib
import EvalTools.Markers

/-!
# Deterministic nonbipartite Ramanujan graphs in every fixed degree

A simple `d`-regular graph is Ramanujan when every adjacency eigenvalue on the
orthogonal complement of the constant vector has absolute value at most
`2 * √(d - 1)`. Huang, McKenzie and Yau (2024) proved that nonbipartite
Ramanujan graphs exist for every fixed degree `d ≥ 3` and every sufficiently
large order `n` with `d * n` even, by showing that a positive proportion of
random `d`-regular graphs are Ramanujan; a continuity argument gives the same
for the strict bound.

The statement below is the existence consequence of a deterministic
construction: for every fixed `d ≥ 3` and every sufficiently large even order
`n`, there is a simple connected nonbipartite `d`-regular graph on `n` vertices
whose non-trivial adjacency eigenvalues lie strictly inside
`(-2 * √(d - 1), 2 * √(d - 1))`. The even-order restriction is part of the
cited construction; for odd `d` it is also forced by the handshaking lemma.

Reference: OpenAI, *Deterministic nonbipartite Ramanujan graphs in every fixed
degree*, preprint, 23 September 2026, Theorem 1.1.
https://github.com/openai/math/blob/main/preprints/Deterministic-nonbipartite-Ramanujan-graphs-in-every-fixed-degree-September-23-2026/paper.pdf
-/

set_option autoImplicit false

namespace LeanEval.Combinatorics.NonbipartiteRamanujanGraphs

open Classical

/-- **Nonbipartite Ramanujan graphs in every fixed degree** (Theorem 1.1,
existence form). For every integer `d ≥ 3` there is a threshold `n₀` such that
every even `n ≥ n₀` carries a simple connected `d`-regular nonbipartite graph
whose adjacency eigenvalues are either `d` or lie strictly between
`-2 * √(d - 1)` and `2 * √(d - 1)`. -/
@[eval_problem]
theorem deterministic_nonbipartite_ramanujan_graphs (d : ℕ) (hd : 3 ≤ d) :
    ∃ n₀ : ℕ, ∀ n : ℕ, n₀ ≤ n → Even n →
      ∃ G : SimpleGraph (Fin n),
        G.Connected ∧
        G.IsRegularOfDegree d ∧
        ¬ G.IsBipartite ∧
        ∀ i : Fin n,
          (G.isHermitian_adjMatrix ℝ).eigenvalues i = (d : ℝ) ∨
            (-2 * Real.sqrt ((d : ℝ) - 1) < (G.isHermitian_adjMatrix ℝ).eigenvalues i ∧
              (G.isHermitian_adjMatrix ℝ).eigenvalues i < 2 * Real.sqrt ((d : ℝ) - 1)) := by
  sorry

end LeanEval.Combinatorics.NonbipartiteRamanujanGraphs
