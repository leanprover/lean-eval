import ChallengeDeps
import Submission

open MahlburgOverpartitionDivisibility

theorem mahlburg_overpartition_two_adic_divisibility (ℓ : ℕ) (hℓ : 0 < ℓ) :
    Filter.Tendsto
      (fun X : ℕ =>
        (((Finset.Icc 1 X).filter (fun n => 2 ^ ℓ ∣ overpartitionCount n)).card : ℝ) / (X : ℝ))
      Filter.atTop (nhds 1) := by
  exact Submission.mahlburg_overpartition_two_adic_divisibility ℓ hℓ
