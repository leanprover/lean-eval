import ChallengeDeps
import Submission.Helpers

open HerreroNilpotentDistance

namespace Submission

theorem herrero_hyponormal_nilpotent_distance {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℂ H] [CompleteSpace H]
    (m : ℕ) (hm : 1 ≤ m) (A T : H →L[ℂ] H)
    (hA : IsHyponormal A) (hT : T ^ m = 0) :
    ‖A‖ / Real.sqrt (m : ℝ) ≤ ‖A - T‖ := by
  sorry

end Submission
