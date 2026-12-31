import Mathlib
import EvalTools.Markers

/-!
# Independent Sets in `K_{t,t,t}`-Free Graphs (Dhawan–Janzer–Methuku)

A 1981 conjecture of Ajtai, Erdős, Komlós, and Szemerédi asserts that for every fixed graph `F`,
every `n`-vertex `F`-free graph of average degree `d` contains an independent set of size
`Ω(n log d / d)`. Previously, this was known only for almost-bipartite graphs (subgraphs of
`K_{1,t,t}`), and the leading constant `1` was known only for triangle-free graphs
(`F = K₃`, Shearer 1983).

Abhishek Dhawan, Oliver Janzer, and Abhishek Methuku proved that for every `t ≥ 1` (and hence for
every 3-colorable graph `F`) and every `ε > 0`, every `K_{t,t,t}`-free graph on `n` vertices
whose average degree `d` is sufficiently large (depending only on `ε` and `t`) has independence
number at least `(1 - ε) * n * log d / d`.

## Reference
* Abhishek Dhawan, Oliver Janzer, and Abhishek Methuku,
  *Independent sets and colorings of `K_{t,t,t}`-free graphs*,
  arXiv:2511.17191v2 (4 December 2025), Theorem 1.6.
-/

set_option autoImplicit false

namespace KtttFreeIndependentSet

/-- A simple graph `G` contains a copy of the complete balanced tripartite graph `K_{t,t,t}`
if there exist three pairwise disjoint vertex subsets `A, B, C` of cardinality `t` with all
edges between distinct parts present in `G`. -/
def HasKttt (t : ℕ) {V : Type*} (G : SimpleGraph V) : Prop :=
  ∃ (A B C : Finset V),
    A.card = t ∧ B.card = t ∧ C.card = t ∧
    Disjoint A B ∧ Disjoint A C ∧ Disjoint B C ∧
    (∀ u ∈ A, ∀ v ∈ B, G.Adj u v) ∧
    (∀ u ∈ A, ∀ v ∈ C, G.Adj u v) ∧
    (∀ u ∈ B, ∀ v ∈ C, G.Adj u v)

/-- **Dhawan–Janzer–Methuku (2025), Theorem 1.6**: For every `ε > 0` and `t ≥ 1`, there exists
`d₀ : ℕ` such that every `K_{t,t,t}`-free simple graph `G` on `n` vertices of average degree
`d ≥ d₀` contains an independent set of size at least `(1 - ε) * n * log d / d`. -/
@[eval_problem]
theorem kttt_free_independent_set
    (ε : ℝ) (hε : 0 < ε) (t : ℕ) (ht : 1 ≤ t) :
    ∃ d₀ : ℕ, ∀ (n : ℕ) (G : SimpleGraph (Fin n)) [DecidableRel G.Adj] (d : ℝ),
      (d₀ : ℝ) ≤ d →
      (∑ v : Fin n, (G.degree v : ℝ)) = d * (n : ℝ) →
      ¬ HasKttt t G →
      ∃ I : Finset (Fin n),
        G.IsIndepSet (I : Set (Fin n)) ∧
        (1 - ε) * ((n : ℝ) * Real.log d / d) ≤ (I.card : ℝ) := by
  sorry

end KtttFreeIndependentSet
