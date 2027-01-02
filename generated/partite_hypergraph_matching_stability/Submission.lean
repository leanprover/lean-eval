import ChallengeDeps
import Submission.Helpers

open PartiteHypergraphMatchingStability

namespace Submission

theorem partite_hypergraph_matching_stability :
    ∃ n₀ : ℕ, 3 ≤ n₀ ∧
      ∀ n ≥ n₀, ∀ r ≥ 3, ∀ s : ℕ, 1 ≤ s → s < n →
        let target :=
          s * n ^ (r - 1) - (n - 1) ^ (r - 1) + (if s ≤ n - 2 then n - s else n - 1)
        (∀ F : Finset (Fin r → Fin n), IsAdmissible r n s F → F.card ≤ target) ∧
        (∃ F : Finset (Fin r → Fin n), IsAdmissible r n s F ∧ F.card = target) := by
  sorry

end Submission
