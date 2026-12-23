import TauCeti.Analysis.BoundedVariation.Weighted.Cluster.Profile
import TauCeti.Geometry.Euclidean.Voronoi.Strict

/-!
# The Gaussian multi-bubble theorem

We formalise the main theorems of E. Milman and J. Neeman, *The Gaussian Double-Bubble and
Multi-Bubble Conjectures*, Ann. of Math. 195 (1) (2022), 89–206,
https://doi.org/10.4007/annals.2022.195.1.2 (arXiv:1805.10961), Theorems 1.1 and 1.2.

**Theorem 1.1.** For all `2 ≤ q ≤ n + 1`, the least Gaussian-weighted perimeter way to decompose
`ℝⁿ` into `q` cells of prescribed Gaussian measure `v ∈ int Δ^{(q-1)}` is by using simplicial
clusters, obtained as the Voronoi cells of `q` equidistant points in `ℝⁿ`.

**Theorem 1.2.** Up to null sets, simplicial `q`-clusters are the unique minimizers of Gaussian
perimeter among all `q`-clusters of prescribed Gaussian measure `v ∈ int Δ^{(q-1)}`, for all
`2 ≤ q ≤ n + 1`.

## Conventions

* A `q`-cluster is Tau Ceti's `TauCeti.Cluster W q` for the Gaussian weight
  `W(x) = |x|²/2 + (n/2) log 2π`: pairwise disjoint Lebesgue-measurable cells `Ω₁, …, Ω_q` of
  finite Gaussian perimeter, covering `ℝⁿ` up to a null set. The paper takes Borel cells, which is
  the same up to null sets. The perimeter of a cluster is `½ ∑ᵢ P_γ(Ωᵢ)`
  (`TauCeti.Cluster.perimeter`).
* `TauCeti.weightedMeasure W = e^{-W} dx` is the standard Gaussian measure `γ`.
* The minimal perimeter is the isoperimetric profile
  `I(v) = inf {P_γ(Ω) : γ(Ω) = v}` (`TauCeti.isoperimetricProfile`).
* The cells of a simplicial cluster are the sets of points strictly closer to one centre than to
  the others (`TauCeti.strictVoronoiCell`). For distinct centres this is the interior of the closed
  Voronoi cell, as in the paper.
-/

open TauCeti

namespace GaussianMultiBubble

/-- A cluster is simplicial if its cells are the Voronoi cells of `q` equidistant points. -/
def IsSimplicial {n q : ℕ} (Ω : Cluster (gaussianWeight (EuclideanSpace ℝ (Fin n))) q) : Prop :=
  ∃ (c : Fin q → EuclideanSpace ℝ (Fin n)) (r : ℝ), 0 < r ∧
    (∀ i j, i ≠ j → dist (c i) (c j) = r) ∧ ∀ i, Ω.cell i = strictVoronoiCell c i

/-- `Ω` is a cluster of Gaussian measure `γ(Ω) = (γ(Ω₁), …, γ(Ω_q)) = v`. -/
def HasMeasure {n q : ℕ} (Ω : Cluster (gaussianWeight (EuclideanSpace ℝ (Fin n))) q)
    (v : Fin q → ℝ) : Prop :=
  ∀ i, weightedMeasure (gaussianWeight (EuclideanSpace ℝ (Fin n))) (Ω.cell i) =
    ENNReal.ofReal (v i)



end GaussianMultiBubble
