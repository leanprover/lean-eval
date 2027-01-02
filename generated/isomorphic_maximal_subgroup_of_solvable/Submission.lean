import Mathlib
import Submission.Helpers

namespace Submission

theorem isomorphic_maximal_subgroup_of_solvable {G : Type*} [Group G] [Finite G]
    [Group.IsSolvable G] (H K : Subgroup G) (hiso : Nonempty (H ≃* K))
    (hH : IsCoatom H) : IsCoatom K := by
  sorry

end Submission
