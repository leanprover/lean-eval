import ChallengeDeps
import Submission.Helpers

open HormanderMikhlinSchur
open MeasureTheory TauCeti
open scoped ENNReal NNReal

namespace Submission

theorem schurMultiplierNorm_le_hmsNorm (n : ℕ) :
    ∃ C : ℝ≥0, ∀ (p : ℝ≥0∞) [Fact (1 ≤ p)], 1 < p → p < ∞ →
      ∀ (M : EuclideanSpace ℝ (Fin n) × EuclideanSpace ℝ (Fin n) → ℂ)
        (hM : MemLp M ∞ (volume.prod volume)),
        ContDiffOn ℝ (n / 2 + 1 : ℕ) M {z | z.1 ≠ z.2} →
          schurMultiplierNorm p (hM.toLp M) ≤ C * (p ^ 2 / (p - 1)) * hmsNorm M := by
  sorry

end Submission
