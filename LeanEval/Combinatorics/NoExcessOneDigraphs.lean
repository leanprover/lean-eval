import Mathlib
import EvalTools.Markers

/-!
# Non-Existence of Excess-One Digraphs (Filipovski–Messegué–Miret–Tuite)

A loopless digraph `G` is `k`-geodetic if for every pair of vertices `u, v` there is at most one
directed walk from `u` to `v` of length at most `k`. The order of any `k`-geodetic digraph
with minimum out-degree at least `d` is bounded below by the directed Moore bound
`M(d, k) = 1 + d + d² + ⋯ + dᵏ`.

For `d, k ≥ 2`, no digraph achieves the directed Moore bound (Plesník–Znám 1974; Bridges–Toueg
1980). A `k`-geodetic digraph of minimum out-degree `d` and order `M(d, k) + 1` is called an
*excess-one* (or `(d, k; +1)`-) digraph. Extending earlier non-existence results for `d = 2` (Sillasen 2014)
and, separately, for `k ≤ 4` (Miller, Miret and Sillasen 2018; Tuite 2024), Slobodan Filipovski, Arnau Messegué, Josep M. Miret, and James Tuite proved that no
excess-one digraphs exist for any `d ≥ 2` and `k ≥ 2`.

## Reference
* Slobodan Filipovski, Arnau Messegué, Josep M. Miret, and James Tuite,
  *There are no excess one digraphs*,
  arXiv:2512.02827v1 (2 December 2025).
-/

set_option autoImplicit false

namespace NoExcessOneDigraphs

/-- A digraph given by an adjacency relation `adj` on `Fin n` is *loopless* if no vertex has an
arc to itself. -/
def IsLoopless {n : ℕ} (adj : Fin n → Fin n → Prop) : Prop :=
  ∀ u, ¬ adj u u

/-- A nonempty list `L : List (Fin n)` is a directed walk from `u` to `v` of length at most
`k` in `adj` if it has between `1` and `k + 1` vertices, consecutive vertices are joined by
arcs of `adj`, its first vertex is `u`, and its last vertex is `v`. -/
def IsWalkLe {n : ℕ} (adj : Fin n → Fin n → Prop) (k : ℕ) (u v : Fin n) (L : List (Fin n)) : Prop :=
  1 ≤ L.length ∧
  L.length ≤ k + 1 ∧
  L.IsChain adj ∧
  L.head? = some u ∧
  L.getLast? = some v

/-- A digraph is `k`-*geodetic* if for every pair of vertices `u, v`, there is at most one
directed walk from `u` to `v` of length at most `k`. -/
def IsKGeodetic {n : ℕ} (adj : Fin n → Fin n → Prop) (k : ℕ) : Prop :=
  ∀ u v : Fin n, ∀ L₁ L₂, IsWalkLe adj k u v L₁ → IsWalkLe adj k u v L₂ → L₁ = L₂

/-- The directed Moore bound `M(d, k) = ∑_{i=0}^{k} d^i`. -/
def directedMooreBound (d k : ℕ) : ℕ :=
  ∑ i ∈ Finset.range (k + 1), d ^ i

/-- **Filipovski–Messegué–Miret–Tuite (2025)**: For all integers `d ≥ 2` and `k ≥ 2`, there is
no loopless `k`-geodetic digraph of order `M(d, k) + 1` with minimum out-degree at least `d`. -/
@[eval_problem]
theorem no_excess_one_digraphs (d k : ℕ) (hd : 2 ≤ d) (hk : 2 ≤ k) :
    ¬ ∃ (adj : Fin (directedMooreBound d k + 1) → Fin (directedMooreBound d k + 1) → Prop),
      IsLoopless adj ∧
      IsKGeodetic adj k ∧
      ∀ u, d ≤ Nat.card { v // adj u v } := by
  sorry

end NoExcessOneDigraphs
