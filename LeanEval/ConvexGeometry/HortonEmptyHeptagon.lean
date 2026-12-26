import Mathlib.Analysis.Convex.Hull
import Mathlib.Analysis.InnerProductSpace.PiL2
import EvalTools.Markers

/-!
# Horton's construction of point sets without empty convex heptagons

J. D. Horton, *Sets with no empty convex 7-gons*, Canadian Mathematical
Bulletin 26 (1983), no. 4, 482–484, doi:10.4153/CMB-1983-077-8.
This gives the negative answer for seven vertices in Erdős Problem 216.
-/

set_option autoImplicit false

namespace LeanEval.ConvexGeometry.HortonEmptyHeptagon

/-- No three distinct points of the finite set are collinear, expressed by
the nonvanishing of the two-dimensional orientation determinant. -/
def InGeneralPosition (P : Finset (EuclideanSpace ℝ (Fin 2))) : Prop :=
  ∀ p ∈ P, ∀ q ∈ P, ∀ r ∈ P, p ≠ q → p ≠ r → q ≠ r →
    (q 0 - p 0) * (r 1 - p 1) ≠ (q 1 - p 1) * (r 0 - p 0)

/-- Every point of the finite set is a vertex of its convex hull. -/
def InConvexPosition (Q : Finset (EuclideanSpace ℝ (Fin 2))) : Prop :=
  ∀ q ∈ Q, q ∉ convexHull ℝ ((Q : Set (EuclideanSpace ℝ (Fin 2))) \ {q})

/-- An empty convex heptagon in a set in general position has seven vertices
in convex position and no other point of the set in its convex hull.
General position makes hull-emptiness equivalent to interior-emptiness. -/
def HasEmptyHeptagon (P : Finset (EuclideanSpace ℝ (Fin 2))) : Prop :=
  ∃ Q ⊆ P, Q.card = 7 ∧ InConvexPosition Q ∧
    ∀ p ∈ P, p ∈ convexHull ℝ (Q : Set (EuclideanSpace ℝ (Fin 2))) → p ∈ Q

/-- Horton constructs a set of exactly `2 ^ k` planar points in general
position with no empty convex heptagon, for every natural number `k`. -/
@[eval_problem]
theorem horton_empty_heptagon (k : ℕ) :
    ∃ P : Finset (EuclideanSpace ℝ (Fin 2)),
      P.card = 2 ^ k ∧ InGeneralPosition P ∧ ¬ HasEmptyHeptagon P := by
  sorry

end LeanEval.ConvexGeometry.HortonEmptyHeptagon
