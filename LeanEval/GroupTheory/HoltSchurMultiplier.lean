import Mathlib
import EvalTools.Markers

/-!
# Finite abelian groups as Schur multipliers of finite solvable groups

The Schur multiplier of a finite group `G` is the second homology group `H₂(G, ℤ)` with trivial
coefficients. Derek Holt proved that every finite abelian group arises in this way from a finite
solvable group.

## Exact theorem quote

> **Theorem 1.1** Every finite abelian group arises as the Schur multiplier of a finite solvable
> group.
>
> More precisely, for every finite abelian group `A`, there is a finite solvable group `G` for
> which the Schur multiplier `M(G)` of `G` is isomorphic to `A`. Furthermore we can choose such a
> group `G` with a normal nilpotent subgroup `N` of class at most `2` such that `G/N` is cyclic.

## Reference
* Derek F. Holt, *Finite abelian groups are Schur multipliers of finite solvable groups*,
  arXiv:2610.01312v1 (1 October 2026), Theorem 1.1.
-/

open CategoryTheory

namespace HoltSchurMultiplier

/-- The Schur multiplier `M(G) = H₂(G, ℤ)`, as an additive commutative group. -/
noncomputable abbrev schurMultiplier (G : Type) [Group G] : Type :=
  groupHomology (Rep.trivial ℤ G ℤ) 2

/-- **Holt (2026), Theorem 1.1**: Every finite abelian group arises as the Schur multiplier of a
finite solvable group. More precisely, for every finite abelian group `A`, there is a finite
solvable group `G` with `M(G) ≅ A`, and `G` may be chosen with a normal nilpotent subgroup `N` of
class at most `2` such that `G/N` is cyclic. -/
@[eval_problem]
theorem holt_schur_multiplier_solvable
    (A : Type) [AddCommGroup A] [Finite A] :
    ∃ (G : Type) (_ : Group G) (_ : Finite G) (_ : Group.IsSolvable G)
      (N : Subgroup G) (_ : N.Normal) (_ : Group.IsNilpotent N),
      Group.nilpotencyClass N ≤ 2 ∧ IsCyclic (G ⧸ N) ∧
        Nonempty (schurMultiplier G ≃+ A) := by
  sorry

end HoltSchurMultiplier
