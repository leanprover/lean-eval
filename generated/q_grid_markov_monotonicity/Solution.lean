import ChallengeDeps
import Submission

open QGridMarkovMonotonicity
open Polynomial

theorem q_grid_markov_monotonicity (x y : ℕ) :
    (y < x → PolyCoeffLt (qGridMarkov x y) (qGridMarkov x (y + 1))) ∧
    (y ≤ x → PolyCoeffLt (qGridMarkov x y) (qGridMarkov (x + 1) y)) ∧
    (1 ≤ y → y ≤ x → PolyCoeffLt (qGridMarkov x y) (qGridMarkov (x + 1) (y - 1))) := by
  exact Submission.q_grid_markov_monotonicity x y
