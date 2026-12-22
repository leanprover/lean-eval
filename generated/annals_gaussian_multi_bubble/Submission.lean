import ChallengeDeps
import Submission.Helpers

open GaussianMultiBubble
open TauCeti

namespace Submission

theorem gaussian_multi_bubble (n q : ℕ) (hq : 2 ≤ q) (hqn : q ≤ n + 1) (v : Fin q → ℝ)
    (hv : ∀ i, 0 < v i) (hsum : ∑ i, v i = 1) :
    (∃ Ω : Cluster (gaussianWeight (EuclideanSpace ℝ (Fin n))) q,
      IsSimplicial Ω ∧ HasMeasure Ω v) ∧
    ∀ Ω : Cluster (gaussianWeight (EuclideanSpace ℝ (Fin n))) q, HasMeasure Ω v →
      (Ω.perimeter = isoperimetricProfile (gaussianWeight (EuclideanSpace ℝ (Fin n))) q v ↔
        ∃ Ω', IsSimplicial Ω' ∧ Ω.IsEquivalent Ω') := by
  sorry

end Submission
