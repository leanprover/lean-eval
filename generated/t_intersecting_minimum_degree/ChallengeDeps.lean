import Mathlib

namespace TIntersectingMinimumDegree

/-- A family of subsets of `Fin n` is `k`-uniform if every member has cardinality `k`. -/
def IsKUniform {n : ℕ} (k : ℕ) (F : Finset (Finset (Fin n))) : Prop :=
  ∀ A ∈ F, A.card = k

/-- A family of subsets of `Fin n` is `t`-intersecting if every pair of members shares at least
`t` elements. -/
def IsTIntersecting {n : ℕ} (t : ℕ) (F : Finset (Finset (Fin n))) : Prop :=
  ∀ A ∈ F, ∀ B ∈ F, t ≤ (A ∩ B).card

/-- A `t`-intersecting family is nontrivial if the intersection of all its members has size at
most `t - 1` (i.e. strictly less than `t`). -/
def IsNontrivial {n : ℕ} (t : ℕ) (F : Finset (Finset (Fin n))) : Prop :=
  (Finset.univ.filter fun x : Fin n => ∀ A ∈ F, x ∈ A).card < t

/-- The degree `d_F(x)` of an element `x ∈ Fin n` in a family `F` is the number of sets in
`F` containing `x`. -/
def degree {n : ℕ} (F : Finset (Finset (Fin n))) (x : Fin n) : ℕ :=
  (F.filter fun A => x ∈ A).card

/-- The minimum degree `δ(F) = min_{x ∈ Fin n} d_F(x)` of a family `F` on `Fin n`. -/
def minDegree {n : ℕ} (F : Finset (Finset (Fin n))) : ℕ :=
  ((Finset.univ : Finset (Fin n)).image (degree F)).min.getD 0

/-- The initial segment `{0, ..., m - 1} ⊆ Fin n`, representing `[m]`. -/
def initSeg (n m : ℕ) : Finset (Fin n) :=
  Finset.univ.filter fun x : Fin n => x.val < m

/-- The generalized Hilton–Milner family `H(n, k, t)` on `Fin n`:
all `k`-subsets containing `[t]` and meeting `[t + 1, k + 1]`, together with the `t` sets
`[k + 1] \ {i}` for `i ∈ [t]`. -/
def hiltonMilnerFamily (n k t : ℕ) : Finset (Finset (Fin n)) :=
  ((Finset.univ : Finset (Fin n)).powersetCard k).filter (fun A =>
    initSeg n t ⊆ A ∧ (A ∩ (initSeg n (k + 1) \ initSeg n t)).Nonempty) ∪
  (initSeg n t).image (fun i => (initSeg n (k + 1)).erase i)

/-- The Frankl / Ahlswede–Khachatrian family `A(n, k, t)` on `Fin n`:
all `k`-subsets intersecting `[t + 2]` in at least `t + 1` elements. -/
def franklFamily (n k t : ℕ) : Finset (Finset (Fin n)) :=
  ((Finset.univ : Finset (Fin n)).powersetCard k).filter fun A =>
    t + 1 ≤ (A ∩ initSeg n (t + 2)).card

/-- A family `F` is contained in an isomorphic copy of `G` if some permutation of `Fin n`
sends every member of `F` into `G`. -/
def IsContainedInCopy {n : ℕ} (F G : Finset (Finset (Fin n))) : Prop :=
  ∃ σ : Equiv.Perm (Fin n), ∀ A ∈ F, A.map σ.toEmbedding ∈ G



end TIntersectingMinimumDegree
