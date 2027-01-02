import ChallengeDeps
import Submission

open StrongFixedPointsApproximation

theorem strong_fixed_points_optimal_truncation :
    (∀ n : ℕ, 11 ≤ n → ∀ j : ℕ, j ≤ n → j ≠ (n + 1) / 2 →
      coeffL1Norm (phiPoly ((n + 1) / 2)) / (Nat.descFactorial n ((n + 1) / 2) : ℚ) <
        coeffL1Norm (phiPoly j) / (Nat.descFactorial n j : ℚ)) ∧
    (∀ n : ℕ, 8 ≤ n → ∀ J : ℕ, J ≤ n → J ≠ n / 2 →
      coeffL1Norm (strongFixedPointPGF n - partialSumPoly n (n / 2)) <
        coeffL1Norm (strongFixedPointPGF n - partialSumPoly n J)) ∧
    (∀ n : ℕ, 9 ≤ n → ∀ J : ℕ, J ≤ n → J ≠ n / 2 →
      |(strongFixedPointPGF n - partialSumPoly n (n / 2)).eval 0| <
        |(strongFixedPointPGF n - partialSumPoly n J).eval 0|) ∧
    (∃ j : ℕ, j ≤ 10 ∧ j ≠ 5 ∧
      coeffL1Norm (phiPoly j) / (Nat.descFactorial 10 j : ℚ) ≤
        coeffL1Norm (phiPoly 5) / (Nat.descFactorial 10 5 : ℚ)) ∧
    (∃ J : ℕ, J ≤ 7 ∧ J ≠ 3 ∧
      coeffL1Norm (strongFixedPointPGF 7 - partialSumPoly 7 J) ≤
        coeffL1Norm (strongFixedPointPGF 7 - partialSumPoly 7 3)) ∧
    (∃ J : ℕ, J ≤ 8 ∧ J ≠ 4 ∧
      |(strongFixedPointPGF 8 - partialSumPoly 8 J).eval 0| ≤
        |(strongFixedPointPGF 8 - partialSumPoly 8 4).eval 0|) := by
  exact Submission.strong_fixed_points_optimal_truncation
