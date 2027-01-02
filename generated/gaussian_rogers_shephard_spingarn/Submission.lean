import ChallengeDeps
import Submission.Helpers

open GaussianRogersShephardSpingarn
open MeasureTheory ProbabilityTheory
open scoped Pointwise

namespace Submission

theorem gaussian_rogers_shephard_spingarn (n : ℕ) (K S : Set (Fin n → ℝ))
    (hK_closed : IsClosed K) (hS_closed : IsClosed S)
    (hK_conv : Convex ℝ K) (hS_conv : Convex ℝ S)
    (hK_cent : IsGaussianCentered K) (hS_cent : IsGaussianCentered S) :
    stdGaussian n K * stdGaussian n S ≤
      stdGaussian n (K ∩ S) * stdGaussian n (closure (K - S)) := by
  sorry

end Submission
