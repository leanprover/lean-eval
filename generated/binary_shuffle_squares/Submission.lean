import ChallengeDeps
import Submission.Helpers

open BinaryShuffleSquares
open Filter Topology

namespace Submission

theorem binary_shuffle_squares_asymptotic :
    Tendsto
      (fun n : ℕ =>
        (n : ℝ) ^ ((1 : ℝ) / 15) *
          ((1 : ℝ) / 2 - (binaryShuffleSquareCount n : ℝ) / (2 : ℝ) ^ (2 * n)))
      atTop (𝓝 0) := by
  sorry

end Submission
