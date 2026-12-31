import Mathlib
import Submission

open Classical

set_option autoImplicit false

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
  exact Submission.deterministic_nonbipartite_ramanujan_graphs d hd
