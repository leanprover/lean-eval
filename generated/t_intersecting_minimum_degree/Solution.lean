import ChallengeDeps
import Submission

open TIntersectingMinimumDegree

theorem t_intersecting_minimum_degree (n k t : ℕ)
    (ht : 1 ≤ t)
    (hk : t + 1 ≤ k)
    (hn : 10 * t ^ 2 * k ^ 4 ≤ n)
    (F : Finset (Finset (Fin n)))
    (h_unif : IsKUniform k F)
    (h_int : IsTIntersecting t F)
    (h_nontriv : IsNontrivial t F) :
    minDegree F ≤ max (minDegree (hiltonMilnerFamily n k t)) (minDegree (franklFamily n k t)) ∧
    (minDegree F = max (minDegree (hiltonMilnerFamily n k t)) (minDegree (franklFamily n k t)) →
      IsContainedInCopy F (hiltonMilnerFamily n k t) ∨
      IsContainedInCopy F (franklFamily n k t)) := by
  exact Submission.t_intersecting_minimum_degree n k t ht hk hn F h_unif h_int h_nontriv
