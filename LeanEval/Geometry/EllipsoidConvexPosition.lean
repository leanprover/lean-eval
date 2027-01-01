import Mathlib
import EvalTools.Markers

/-!
# Ellipsoids Maximize the Probability of Convex Position (Irlbeck–Kabluchko)

Let `K ⊆ ℝ^d` be a *convex body* (a compact convex set with nonempty interior), and let
`Z₁, …, Z_n` be independent random points uniformly distributed in `K`. The points are in
*convex position* if none of them lies in the convex hull of the remaining `n - 1` points.
Let `p_n(K)` denote the probability that `Z₁, …, Z_n` are in convex position, and let `B^d`
be the closed unit ball in `ℝ^d`.

Sylvester's four-point problem (1864) asks for `p_4(K)` when `d = 2`; Blaschke (1917) proved that
ellipses maximize it, and Groemer (1973) proved the case `n = d + 2` in every dimension. Matthias
Irlbeck and Zakhar Kabluchko proved that for every dimension `d ≥ 2` and every sample size
`n ≥ d + 2`, every convex body `K ⊆ ℝ^d` satisfies `p_n(K) ≤ p_n(B^d)`, with equality if and only
if `K` is an ellipsoid (the image of `B^d` under an invertible affine map). For `n ≤ d + 1` the
points are almost surely affinely independent, so `p_n(K) = 1` and that case is excluded.

## Reference
* Matthias Irlbeck and Zakhar Kabluchko, *Ellipsoids maximize the probability of convex position*,
  arXiv:2612.50847v1, Theorem 1.
-/

namespace EllipsoidConvexPosition

/-- A *convex body* in `ℝ^d` is a compact convex set with nonempty interior. -/
def IsConvexBody {d : ℕ} (K : Set (EuclideanSpace ℝ (Fin d))) : Prop :=
  IsCompact K ∧ Convex ℝ K ∧ (interior K).Nonempty

/-- An *ellipsoid* in `ℝ^d` is the image of the closed unit ball `B^d` under an invertible
affine map `ℝ^d ≃ᵃ[ℝ] ℝ^d`. -/
def IsEllipsoid {d : ℕ} (K : Set (EuclideanSpace ℝ (Fin d))) : Prop :=
  ∃ f : EuclideanSpace ℝ (Fin d) ≃ᵃ[ℝ] EuclideanSpace ℝ (Fin d),
    K = f '' Metric.closedBall (0 : EuclideanSpace ℝ (Fin d)) 1

/-- An `n`-tuple of points `x : Fin n → ℝ^d` is in *convex position* if no point `x i` lies in
the convex hull of the remaining points `{x j | j ≠ i}`. -/
def InConvexPosition {d n : ℕ} (x : Fin n → EuclideanSpace ℝ (Fin d)) : Prop :=
  ∀ i : Fin n, x i ∉ convexHull ℝ (x '' {j : Fin n | j ≠ i})

/-- The probability `p_n(K)` that `n` independent random points uniformly distributed in `K`
are in convex position, computed as the ratio of the `n`-fold product Lebesgue measure of
convex-position tuples in `K^n` to `(volume K)^n`. -/
noncomputable def convexPositionProb (d n : ℕ) (K : Set (EuclideanSpace ℝ (Fin d))) : ℝ :=
  ((MeasureTheory.Measure.pi
      (fun _ : Fin n => (MeasureTheory.volume : MeasureTheory.Measure (EuclideanSpace ℝ (Fin d)))))
    {x : Fin n → EuclideanSpace ℝ (Fin d) | (∀ i, x i ∈ K) ∧ InConvexPosition x}).toReal /
  ((MeasureTheory.volume K).toReal ^ n)

/-- **Irlbeck–Kabluchko, Theorem 1**: For every `d ≥ 2`, `n ≥ d + 2`, and every convex body
`K ⊆ ℝ^d`, `p_n(K) ≤ p_n(B^d)`, with equality if and only if `K` is an ellipsoid. -/
@[eval_problem]
theorem ellipsoids_maximize_convex_position_probability
    (d n : ℕ) (hd : 2 ≤ d) (hn : d + 2 ≤ n)
    (K : Set (EuclideanSpace ℝ (Fin d))) (hK : IsConvexBody K) :
    convexPositionProb d n K ≤
      convexPositionProb d n (Metric.closedBall (0 : EuclideanSpace ℝ (Fin d)) 1) ∧
    (convexPositionProb d n K =
      convexPositionProb d n (Metric.closedBall (0 : EuclideanSpace ℝ (Fin d)) 1) ↔
      IsEllipsoid K) := by
  sorry

end EllipsoidConvexPosition
