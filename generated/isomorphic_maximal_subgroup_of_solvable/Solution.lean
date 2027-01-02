import Mathlib
import Submission

theorem isomorphic_maximal_subgroup_of_solvable {G : Type*} [Group G] [Finite G]
    [Group.IsSolvable G] (H K : Subgroup G) (hiso : Nonempty (H ≃* K))
    (hH : IsCoatom H) : IsCoatom K := by
  exact Submission.isomorphic_maximal_subgroup_of_solvable H K hiso hH
