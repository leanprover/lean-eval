import Mathlib
import EvalTools.Markers

/-!
# Products of non-conjugate maximal subgroups (Sater)

Problem 10.34 of the Kourovka Notebook, posed by V. S. Monakhov in 1986, asks whether a finite
non-soluble group can coincide with the product of any two of its non-conjugate maximal subgroups.
Richie Sater proved that no such group exists (Jinbao Li and Yong Yang give a second argument):
every finite group with this factorization property is soluble.

## Exact theorem quote

> **Theorem 1.1 (Main theorem).** Let `G` be a finite group such that `G = AB` for every pair of
> maximal subgroups `A, B ≤ G` that are not conjugate in `G`. Then `G` is soluble.

## Reference
* Richie Sater, *Finite groups that are the product of every pair of non-conjugate maximal
  subgroups are soluble*, arXiv:2608.02970v3 (27 August 2026), Theorem 1.1.
-/

open scoped Pointwise

namespace KourovkaMaximalProduct

/-- **Sater (2026), Theorem 1.1** (Kourovka Problem 10.34): Let `G` be a finite group such that
`G = AB` for every pair of maximal subgroups `A, B ≤ G` that are not conjugate in `G`. Then `G`
is soluble. -/
@[eval_problem]
theorem kourovka_maximal_product_soluble
    (G : Type*) [Group G] [Finite G]
    (h : ∀ A B : Subgroup G, IsCoatom A → IsCoatom B →
      (¬ ∃ g : G, A.map (MulAut.conj g).toMonoidHom = B) →
      (A : Set G) * (B : Set G) = Set.univ) :
    Group.IsSolvable G := by
  sorry

end KourovkaMaximalProduct
