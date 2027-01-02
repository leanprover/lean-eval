import ChallengeDeps
import Submission

open BhatiaKittanehCommutator

theorem bhatia_kittaneh_fractional_commutator {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℂ H] [CompleteSpace H]
    [TopologicalSpace.SeparableSpace H]
    (A B X : H →L[ℂ] H) (hA : 0 ≤ A) (hB : 0 ≤ B)
    (r : ℝ) (hr0 : 0 < r) (hr1 : r < 1)
    (m : ℕ) (hm : 1 ≤ m) :
    ∑ j ∈ Finset.Icc 1 m,
      approxNum (cfc (fun t : ℝ => t ^ r) A * X - X * cfc (fun t : ℝ => t ^ r) B) j ≤
    ‖X‖ ^ (1 - r) * ∑ j ∈ Finset.Icc 1 m, (approxNum (A * X - X * B) j) ^ r := by
  exact Submission.bhatia_kittaneh_fractional_commutator A B X hA hB r hr0 hr1 m hm
