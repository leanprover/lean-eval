import Mathlib
import Submission

theorem planar_diameter_partition_filimonov_disproof :
    ∃ K : ℕ, ∀ k : ℕ, K ≤ k → ∃ d : ℝ,
      d < (1092236 : ℝ) / (1000000 * Real.sqrt (k : ℝ)) ∧
      ∀ S : Set (EuclideanSpace ℝ (Fin 2)),
        (∀ x ∈ S, ∀ y ∈ S, dist x y ≤ 1) →
        ∃ f : S → Fin k, ∀ i : Fin k, ∀ x y : S,
          f x = i → f y = i → dist x y ≤ d := by
  exact Submission.planar_diameter_partition_filimonov_disproof
