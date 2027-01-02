import ChallengeDeps
import Submission

open CyclicDifferenceBasis

theorem cyclic_difference_basis_asymptotic (c : ℝ) (hc0 : 0 < c) (hc1 : c < (1 / 2 : ℝ) * Real.sqrt ((19 / 99 : ℝ) * Real.log 2)) :
    ∃ (K : ℝ) (N₀ : ℕ), 0 < K ∧ 2 ≤ N₀ ∧
    ∀ (n g : ℕ), N₀ ≤ n → 1 ≤ g → g ≤ n →
      ∃ A : Finset (ZMod n), IsGDifferenceBasis n g A ∧
        (A.card : ℝ) ≤
          Real.sqrt ((g : ℝ) * (n : ℝ)) * (1 + K * Real.exp (-c * Real.sqrt (Real.log (n : ℝ)))) := by
  exact Submission.cyclic_difference_basis_asymptotic c hc0 hc1
