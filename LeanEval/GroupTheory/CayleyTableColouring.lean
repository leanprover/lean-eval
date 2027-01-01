import Mathlib
import EvalTools.Markers

/-!
# Optimal Partial-Transversal Colourings of Cayley Tables of Finite Groups (Tang)

A *partial transversal* of the Cayley table `L_G` of a finite group `G` of order `N` is a
subset `T ⊆ G × G` whose elements have pairwise distinct first coordinates, pairwise distinct
second coordinates, and pairwise distinct products `g * h`. Let `χ(L_G)` denote the least
number of partial transversals needed to partition `G × G`.

By the Hall–Paige theorem (conjectured by Hall and Paige, who proved necessity, and completed
by Wilcox, Evans, and Bray et al.), `L_G` has a transversal if and only if a Sylow
`2`-subgroup `P` of `G` is trivial or noncyclic. A transversal gives a partition into `N`
transversals, so then `χ(L_G) = N`. When `P` is nontrivial and cyclic, every partial
transversal has at most `N - 1` cells, so `χ(L_G) ≥ N + 2`. Mulin Tang proved that in this
case `χ(L_G) = N + 2`, and
constructed a partition of `G × G` into `N` near transversals (of size `N - 1`) and two
partial transversals of size `N / 2`.

## Reference
* Mulin Tang, *Optimal colourings of Cayley tables of finite groups*,
  arXiv:2612.49833v1, Theorem 1.1.
-/

namespace CayleyTableColouring

/-- A subset `T ⊆ G × G` is a *partial transversal* of the Cayley table of `G` if distinct
cells in `T` lie in distinct rows, distinct columns, and have distinct group products. -/
def IsPartialTransversal {G : Type*} [Group G] (T : Set (G × G)) : Prop :=
  (∀ p ∈ T, ∀ q ∈ T, p.1 = q.1 → p = q) ∧
  (∀ p ∈ T, ∀ q ∈ T, p.2 = q.2 → p = q) ∧
  (∀ p ∈ T, ∀ q ∈ T, p.1 * p.2 = q.1 * q.2 → p = q)

/-- **Tang, Theorem 1.1** (nontrivial cyclic Sylow `2`-subgroup case): Let `G` be a finite
group of order `N = Fintype.card G` whose Sylow `2`-subgroup `P` is nontrivial and cyclic.
Then the Cayley table `L_G` cannot be partitioned into fewer than `N + 2` partial transversals,
and it can be partitioned into `N + 2` partial transversals consisting of `N` near transversals
of size `N - 1` and two partial transversals of size `N / 2`. In particular, `χ(L_G) = N + 2`. -/
@[eval_problem]
theorem cayley_table_optimal_transversal_colouring
    (G : Type*) [Group G] [Fintype G]
    (hSylow : ∃ P : Sylow 2 G, (P : Subgroup G) ≠ ⊥ ∧ IsCyclic P) :
    (∀ k < Fintype.card G + 2, ¬ ∃ c : G × G → Fin k,
      ∀ i : Fin k, IsPartialTransversal (c ⁻¹' {i})) ∧
    (∃ c : G × G → Fin (Fintype.card G + 2),
      (∀ i : Fin (Fintype.card G + 2), IsPartialTransversal (c ⁻¹' {i})) ∧
      (∀ i : Fin (Fintype.card G + 2),
        (i.val < Fintype.card G →
          (Finset.univ.filter (fun p : G × G => c p = i)).card = Fintype.card G - 1) ∧
        (Fintype.card G ≤ i.val →
          2 * (Finset.univ.filter (fun p : G × G => c p = i)).card = Fintype.card G))) := by
  sorry

end CayleyTableColouring
