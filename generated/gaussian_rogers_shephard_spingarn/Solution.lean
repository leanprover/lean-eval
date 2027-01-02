import ChallengeDeps
import Submission

open GaussianRogersShephardSpingarn
open MeasureTheory ProbabilityTheory
open scoped Pointwise

theorem gaussian_rogers_shephard_spingarn (n : ℕ) (K S : Set (Fin n → ℝ))
    (hK_closed : IsClosed K) (hS_closed : IsClosed S)
    (hK_conv : Convex ℝ K) (hS_conv : Convex ℝ S)
    (hK_cent : IsGaussianCentered K) (hS_cent : IsGaussianCentered S) :
    stdGaussian n K * stdGaussian n S ≤
      stdGaussian n (K ∩ S) * stdGaussian n (closure (K - S)) := by
  exact Submission.gaussian_rogers_shephard_spingarn n K S hK_closed hS_closed hK_conv hS_conv hK_cent hS_cent
