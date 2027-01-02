import ChallengeDeps
import Submission

open AlternatingDoubleTValues

theorem alternating_double_t_value_midpoint_identity (p q : ℕ) (hp : 2 ≤ p) (hq : 1 ≤ q) :
    let w := p + q
    (if Odd q then altDoubleT p q else doubleT p q) =
      -((Nat.choose (w - 2) (q - 1) : ℝ) / (2 : ℝ) ^ (w - 1)) * singleT w
      + ∑ j ∈ Finset.Icc 2 p,
          ((Nat.choose (w - j - 1) (q - 1) : ℝ) / (2 : ℝ) ^ (w - j)) * doubleT j (w - j)
      + ∑ j ∈ Finset.Icc 2 q,
          ((Nat.choose (w - j - 1) (p - 1) : ℝ) / (2 : ℝ) ^ (w - j)) *
            (doubleT (w - j) j + (-1 : ℝ) ^ j * singleT j * singleT (w - j)) := by
  exact Submission.alternating_double_t_value_midpoint_identity p q hp hq
