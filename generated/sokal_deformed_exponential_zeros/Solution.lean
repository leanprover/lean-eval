import ChallengeDeps
import Submission

open SokalDeformedExpZeros

theorem sokal_deformed_exponential_zeros (q : ℂ) (hq_pos : 0 < ‖q‖) (hq_le : ‖q‖ ≤ 1) (hq_ne : q ≠ 1) :
    (∀ z : ℂ, deformedExp z q = 0 → deriv (fun w => deformedExp w q) z ≠ 0) ∧
    (∃ x : ℕ → ℂ,
      (∀ z : ℂ, deformedExp z q = 0 ↔ ∃ k : ℕ, z = x k) ∧
      ∀ k : ℕ, ‖x k‖ < ‖q‖ * ‖x (k + 1)‖) := by
  exact Submission.sokal_deformed_exponential_zeros q hq_pos hq_le hq_ne
