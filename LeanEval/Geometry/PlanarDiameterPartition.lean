import Mathlib
import EvalTools.Markers

/-!
# Planar Diameter Partition

For all sufficiently large k, every planar set S ⊆ ℝ² of diameter at most 1 can be
partitioned into at most k parts, each of diameter strictly less than 1.092236 / √k.

Reference:
Alexander Tolmachev, *A counterexample to the Heppes–Lenz conjecture on coverings
of the plane*, arXiv:2612.51190v1 (31 December 2026), Section 4.
-/

namespace PlanarDiameterPartition

/--
Disproof of Filimonov's 2010 conjecture regarding the optimal leading constant
for planar diameter partitions.
-/
@[eval_problem]
theorem planar_diameter_partition_filimonov_disproof :
    ∃ K : ℕ, ∀ k : ℕ, K ≤ k → ∃ d : ℝ,
      d < (1092236 : ℝ) / (1000000 * Real.sqrt (k : ℝ)) ∧
      ∀ S : Set (EuclideanSpace ℝ (Fin 2)),
        (∀ x ∈ S, ∀ y ∈ S, dist x y ≤ 1) →
        ∃ f : S → Fin k, ∀ i : Fin k, ∀ x y : S,
          f x = i → f y = i → dist (x : EuclideanSpace ℝ (Fin 2)) (y : EuclideanSpace ℝ (Fin 2)) ≤ d := by
  sorry

end PlanarDiameterPartition
