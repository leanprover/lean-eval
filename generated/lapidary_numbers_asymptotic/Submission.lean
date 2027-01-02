import ChallengeDeps
import Submission.Helpers

open LapidaryNumbersAsymptotic

namespace Submission

theorem lapidary_numbers_asymptotic :
    Filter.Tendsto
      (fun k : ℕ =>
        (lapidaryNumber k : ℝ) / ((2 : ℝ) ^ ((k : ℝ) / 2) * (k : ℝ) ^ (-(1 / 4 : ℝ))))
      Filter.atTop
      (nhds ((2 * Real.pi * (Real.log 2) ^ 2) ^ (-(1 / 4 : ℝ)))) ∧
    ∀ t : ℕ, 1 ≤ t →
      (1 / 32 : ℝ) * (2 : ℝ) ^ ((t : ℝ) / 2) * (t : ℝ) ^ (-(1 / 4 : ℝ)) ≤
        (lapidaryNumber (t + 1) : ℝ) ∧
      (lapidaryNumber (t + 1) : ℝ) ≤
        4 * (2 : ℝ) ^ ((t : ℝ) / 2) * (t : ℝ) ^ (-(1 / 4 : ℝ)) := by
  sorry

end Submission
