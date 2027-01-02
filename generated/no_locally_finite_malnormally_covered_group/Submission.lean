import ChallengeDeps
import Submission.Helpers

open MalnormallyCoveredGroups

namespace Submission

theorem no_locally_finite_malnormally_covered_group (G : Type*) [Group G]
    (hlf : IsLocallyFinite G) : ¬ IsMalnormallyCovered G := by
  sorry

end Submission
