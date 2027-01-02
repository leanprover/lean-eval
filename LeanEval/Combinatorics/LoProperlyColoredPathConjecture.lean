import Mathlib
import EvalTools.Markers

namespace LoProperlyColoredPathConjecture

/-- The color degree `d^c_G(x)` of a vertex `x` in an edge-colored simple graph `(G, c)` is the
number of distinct colors appearing on edges incident with `x`. -/
def colorDegree {V C : Type*} [Fintype V] [DecidableEq C]
    (G : SimpleGraph V) [DecidableRel G.Adj] (c : Sym2 V → C) (x : V) : ℕ :=
  ((G.neighborFinset x).image fun y => c s(x, y)).card

/-- A properly colored path of length `k` (having `k` edges and `k + 1` distinct vertices) in
`(G, c)`: consecutive vertices are adjacent and consecutive edges have distinct colors. -/
def HasProperlyColoredPath {V C : Type*}
    (G : SimpleGraph V) (c : Sym2 V → C) (k : ℕ) : Prop :=
  ∃ v : Fin (k + 1) → V,
    Function.Injective v ∧
    (∀ i : Fin k, G.Adj (v i.castSucc) (v i.succ)) ∧
    (∀ i : Fin (k - 1),
      c s(v ⟨i.val, by omega⟩, v ⟨i.val + 1, by omega⟩) ≠
        c s(v ⟨i.val + 1, by omega⟩, v ⟨i.val + 2, by omega⟩))

/-- A properly colored Hamilton cycle in `(G, c)` (requiring `|V| ≥ 3`): a cyclic ordering of all
vertices of `V` in which consecutive vertices (modulo `|V|`) are adjacent and consecutive edges
have distinct colors. -/
def HasProperlyColoredHamiltonCycle {V C : Type*} [Fintype V]
    (G : SimpleGraph V) (c : Sym2 V → C) : Prop :=
  ∃ h3 : 3 ≤ Fintype.card V,
    ∃ v : Fin (Fintype.card V) ≃ V,
      let n := Fintype.card V
      let hn : 0 < n := by omega
      (∀ i : Fin n, G.Adj (v i) (v ⟨(i.val + 1) % n, Nat.mod_lt _ hn⟩)) ∧
      (∀ i : Fin n,
        c s(v i, v ⟨(i.val + 1) % n, Nat.mod_lt _ hn⟩) ≠
          c s(v ⟨(i.val + 1) % n, Nat.mod_lt _ hn⟩, v ⟨(i.val + 2) % n, Nat.mod_lt _ hn⟩))

/--
**Lo's Conjecture on long properly colored paths and Hamilton cycles**
(Tingting Han, Ruonan Li, and Bo Ning, *Long properly colored paths in connected graphs*,
arXiv:2612.50825v1, 2026, Theorem 1.5, stated by the authors to resolve Conjecture 1.9 of
Lo, J. Graph Theory 2014).

Every connected finite simple edge-colored graph `G` with edge coloring `c` and minimum color
degree at least `d` contains either a properly colored Hamilton cycle or a properly colored path
of length `⌊3 d / 2⌋`.
-/
@[eval_problem]
theorem lo_properly_colored_path_conjecture
    {V C : Type*} [Fintype V] [DecidableEq C]
    (G : SimpleGraph V) [DecidableRel G.Adj]
    (c : Sym2 V → C)
    (d : ℕ)
    (h_conn : G.Connected)
    (h_deg : ∀ x : V, d ≤ colorDegree G c x) :
    HasProperlyColoredHamiltonCycle G c ∨ HasProperlyColoredPath G c ((3 * d) / 2) := by
  sorry

end LoProperlyColoredPathConjecture
