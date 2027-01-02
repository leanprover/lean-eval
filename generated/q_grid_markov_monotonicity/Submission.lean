import ChallengeDeps
import Submission.Helpers

open QGridMarkovMonotonicity
open Polynomial

namespace Submission

theorem q_grid_markov_monotonicity (x y : ℕ) :
    (y < x → PolyCoeffLt (qGridMarkov x y) (qGridMarkov x (y + 1))) ∧
    (y ≤ x → PolyCoeffLt (qGridMarkov x y) (qGridMarkov (x + 1) y)) ∧
    (1 ≤ y → y ≤ x → PolyCoeffLt (qGridMarkov x y) (qGridMarkov (x + 1) (y - 1))) := by
  sorry

end Submission
