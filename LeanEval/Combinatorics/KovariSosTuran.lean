import Mathlib
import EvalTools.Markers

namespace LeanEval.Combinatorics

/-- **Kővári–Sós–Turán bound for C4-free bipartite graphs.**
Each pair in `E` represents one edge from the left part of size `m` to the right
part of size `n`. The hypothesis excludes all four edges of a rectangle with
distinct rows and distinct columns. -/
@[eval_problem]
theorem kovari_sos_turan_c4_bipartite (m n : ℕ) (E : Finset (Fin m × Fin n))
    (hC4 : ∀ a a' : Fin m, ∀ b b' : Fin n, a ≠ a' → b ≠ b' →
      (a, b) ∈ E → (a, b') ∈ E → (a', b) ∈ E → (a', b') ∉ E) :
    E.card ^ 2 ≤ m * E.card + m * n * (n - 1) := by
  sorry

end LeanEval.Combinatorics
