import Mathlib
import EvalTools.Markers

/-!
# Isomorphic Subgroups and Maximality in Finite Solvable Groups (Baoyu Zhang)

If `H` and `K` are isomorphic subgroups of a finite solvable group `G` and `H` is maximal in `G`,
then `K` is also maximal in `G`. This settles a question of Newman (previously studied by
Isaacs–Robinson and Glauberman–Robinson) using Glauberman's theorem on the failure of Thompson
factorization in `p`-solvable groups.

## Reference
* Baoyu Zhang, *Isomorphic subgroups and maximality in finite solvable groups*,
  arXiv:2612.50931v1 (31 December 2026), Theorem A.
-/

namespace IsomorphicMaximalSubgroupSolvable

/-- **Baoyu Zhang, Theorem A**: Let `H` and `K` be isomorphic subgroups of a finite solvable
group `G`. If `H` is maximal in `G`, then `K` is maximal in `G`. -/
@[eval_problem]
theorem isomorphic_maximal_subgroup_of_solvable {G : Type*} [Group G] [Finite G]
    [Group.IsSolvable G] (H K : Subgroup G) (hiso : Nonempty (H ≃* K))
    (hH : IsCoatom H) : IsCoatom K := by
  sorry

end IsomorphicMaximalSubgroupSolvable
