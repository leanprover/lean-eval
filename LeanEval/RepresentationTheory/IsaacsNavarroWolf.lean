import Mathlib
import EvalTools.Markers

/-!
# The Isaacs–Navarro–Wolf conjecture

An element of a finite group is *non-vanishing* if no irreducible complex character vanishes on it.
Isaacs, Navarro, and Wolf conjectured that every non-vanishing element of a finite solvable group
lies in a normal nilpotent subgroup. Damiano Rossi, and independently Quanfu Yan and Jiping Zhang,
proved the conjecture.

## Exact theorem quote

> **Theorem A.** Let `G` be a finite solvable group and `g` an element of `G` such that `χ(g)` does
> not vanish for every irreducible character `χ` of `G`. Then `g` is contained in a normal nilpotent
> subgroup of `G`.

## Reference
* Damiano Rossi, *The Isaacs–Navarro–Wolf conjecture*, arXiv:2608.24685v1 (25 August 2026),
  Theorem A. Independently proved in the equivalent Fitting-subgroup form by Quanfu Yan and
  Jiping Zhang, arXiv:2608.23495v1 (24 August 2026), Theorem 1.1.
-/

open CategoryTheory

namespace IsaacsNavarroWolf

/-- **Rossi (2026), Theorem A** (Isaacs–Navarro–Wolf): Let `G` be a finite solvable group and `g`
an element of `G` such that `χ(g)` does not vanish for every irreducible character `χ` of `G`.
Then `g` is contained in a normal nilpotent subgroup of `G`. -/
@[eval_problem]
theorem isaacs_navarro_wolf
    (G : Type) [Group G] [Finite G] [Group.IsSolvable G] (g : G)
    (h : ∀ V : FDRep ℂ G, Simple V → V.character g ≠ 0) :
    ∃ N : Subgroup G, N.Normal ∧ Group.IsNilpotent N ∧ g ∈ N := by
  sorry

end IsaacsNavarroWolf
