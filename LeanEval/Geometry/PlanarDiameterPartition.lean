import Mathlib
import EvalTools.Markers

/-!
# Planar Diameter Partition

For all sufficiently large k, every planar set S ⊆ ℝ² of diameter at most 1 can be
partitioned into at most k parts, each of diameter strictly less than 1.092236 / √k.
Since 1.092236 < √(2π / (3√3)) = 1.0996..., the constant from Lenz's hexagonal partitions,
this disproves Filimonov's 2010 conjecture that Lenz's constant is asymptotically optimal.
The proof uses a periodic tiling of the plane by convex pentagons, hexagons and heptagons of
diameter 1 with mean tile area greater than 0.6583502, together with the isodiametric
inequality.

Reference:
Alexander Tolmachev, *A counterexample to the Heppes–Lenz conjecture on coverings
of the plane*, arXiv:2612.51190v1 (31 December 2026), Sections 2 to 4.
-/

namespace PlanarDiameterPartition

/--
Tolmachev's disproof of Filimonov's 2010 conjecture (arXiv:2612.51190v1, Section 4).

Let `d_{2,k}` be the infimum of the `d` such that every planar set of diameter at most `1` can be
partitioned into at most `k` parts of diameter at most `d`. Lenz (1956) used regular hexagons
to show that `√k · d_{2,k}` is asymptotically at most `√(2π / (3√3)) = 1.0996...`, and
Filimonov conjectured that this constant is optimal. The statement says that
`d_{2,k} < 1.092236 / √k` for all sufficiently large `k`, which contradicts the conjecture.

The parts are the fibers of `f : S → Fin k`; they may be empty and need not be measurable.
Diameters are expressed through pairwise distances, so `Metric.diam` is not used.
-/
@[eval_problem]
theorem planar_diameter_partition_filimonov_disproof :
    ∃ K : ℕ, ∀ k : ℕ, K ≤ k → ∃ d : ℝ,
      d < (1092236 : ℝ) / (1000000 * Real.sqrt (k : ℝ)) ∧
      ∀ S : Set (EuclideanSpace ℝ (Fin 2)),
        (∀ x ∈ S, ∀ y ∈ S, dist x y ≤ 1) →
        ∃ f : S → Fin k, ∀ i : Fin k, ∀ x y : S,
          f x = i → f y = i → dist x y ≤ d := by
  sorry

end PlanarDiameterPartition
