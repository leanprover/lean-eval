import ChallengeDeps
import Submission

open EllipsoidConvexPosition

theorem ellipsoids_maximize_convex_position_probability (d n : ℕ) (hd : 2 ≤ d) (hn : d + 2 ≤ n)
    (K : Set (EuclideanSpace ℝ (Fin d))) (hK : IsConvexBody K) :
    convexPositionProb d n K ≤
      convexPositionProb d n (Metric.closedBall (0 : EuclideanSpace ℝ (Fin d)) 1) ∧
    (convexPositionProb d n K =
      convexPositionProb d n (Metric.closedBall (0 : EuclideanSpace ℝ (Fin d)) 1) ↔
      IsEllipsoid K) := by
  exact Submission.ellipsoids_maximize_convex_position_probability d n hd hn K hK
