import ChallengeDeps
import Submission

open MalnormallyCoveredGroups

theorem no_locally_finite_malnormally_covered_group (G : Type*) [Group G]
    (hlf : IsLocallyFinite G) : ¬ IsMalnormallyCovered G := by
  exact Submission.no_locally_finite_malnormally_covered_group G hlf
