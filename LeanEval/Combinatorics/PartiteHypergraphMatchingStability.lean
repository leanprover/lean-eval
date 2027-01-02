import Mathlib
import EvalTools.Markers

/-!
# Matching Stability in Balanced Partite Hypergraphs (Cao–Lu–Zhang)

A balanced `r`-partite `r`-uniform hypergraph with `n` vertices in each part has vertex set
`Fin r × Fin n`, and each edge contains one vertex from each part, so edges are identified with
vectors `e : Fin r → Fin n`. Two edges `e₁, e₂` are disjoint if `∀ i : Fin r, e₁ i ≠ e₂ i`.
A *matching* is a set of pairwise disjoint edges, and a *vertex cover* is a subset
`C ⊆ Fin r × Fin n` meeting every edge (`∀ e ∈ F, ∃ v ∈ C, e v.1 = v.2`).

Let `m₀(s, n; r)` denote the maximum number of edges in a balanced `r`-partite `r`-uniform
hypergraph `F` with matching number `ν(F) ≤ s` and covering number `τ(F) > s` (i.e., no
matching of size `s + 1` and no vertex cover of size `s`). Mengyu Cao, Mei Lu, and Haixiang
Zhang proved that there is an absolute constant `n₀ ≥ 3` (independent of `r` and `s`) such
that for all `n ≥ n₀`, `r ≥ 3`, and `1 ≤ s < n`,
* `m₀(s, n; r) = s n^{r - 1} - (n - 1)^{r - 1} + n - s` for `1 ≤ s ≤ n - 2`
  (the formula conjectured by Lu and Ma for `r ≥ 4`), and
* `m₀(n - 1, n; r) = (n - 1) n^{r - 1} - (n - 1)^{r - 1} + n - 1` for `s = n - 1`
  (larger by `n - 2`, so the Lu–Ma formula fails at the endpoint `s = n - 1`).

## Reference
* Mengyu Cao, Mei Lu, and Haixiang Zhang, *Matching Stability in Balanced Partite Hypergraphs*,
  arXiv:2612.50945v1, Theorem 1.2.
-/

namespace PartiteHypergraphMatchingStability

/-- A family `M` of edges in `Fin r → Fin n` is a *matching* if distinct edges share no
coordinate (equivalently, are pairwise vertex-disjoint in `Fin r × Fin n`). -/
def IsMatching {r n : ℕ} (M : Finset (Fin r → Fin n)) : Prop :=
  ∀ e₁ ∈ M, ∀ e₂ ∈ M, e₁ ≠ e₂ → ∀ i : Fin r, e₁ i ≠ e₂ i

/-- `F` has a matching of size `k`. -/
def HasMatchingOfSize {r n : ℕ} (F : Finset (Fin r → Fin n)) (k : ℕ) : Prop :=
  ∃ M ⊆ F, M.card = k ∧ IsMatching M

/-- `C ⊆ Fin r × Fin n` is a *vertex cover* of `F` if every edge `e ∈ F` contains at least
one vertex `(i, x) ∈ C` (meaning `e i = x`). -/
def IsVertexCover {r n : ℕ} (F : Finset (Fin r → Fin n)) (C : Finset (Fin r × Fin n)) : Prop :=
  ∀ e ∈ F, ∃ v ∈ C, e v.1 = v.2

/-- `F` has a vertex cover of size at most `s`. -/
def HasVertexCoverOfSize {r n : ℕ} (F : Finset (Fin r → Fin n)) (s : ℕ) : Prop :=
  ∃ C : Finset (Fin r × Fin n), C.card ≤ s ∧ IsVertexCover F C

/-- `F` satisfies `ν(F) ≤ s < τ(F)`: it has no matching of size `s + 1` and no vertex cover
of size at most `s`. -/
def IsAdmissible (r n s : ℕ) (F : Finset (Fin r → Fin n)) : Prop :=
  ¬ HasMatchingOfSize F (s + 1) ∧ ¬ HasVertexCoverOfSize F s

/-- **Cao–Lu–Zhang, Theorem 1.2**: There is an absolute constant `n₀ ≥ 3` such that for all
`n ≥ n₀`, `r ≥ 3`, and `1 ≤ s < n`, the maximum size `m₀(s, n; r)` of a balanced
`r`-partite `r`-uniform hypergraph `F ⊆ [n]^r` with `ν(F) ≤ s < τ(F)` equals
`s n^{r - 1} - (n - 1)^{r - 1} + (n - s)` when `1 ≤ s ≤ n - 2`, and
`s n^{r - 1} - (n - 1)^{r - 1} + (n - 1)` when `s = n - 1`. -/
@[eval_problem]
theorem partite_hypergraph_matching_stability :
    ∃ n₀ : ℕ, 3 ≤ n₀ ∧
      ∀ n ≥ n₀, ∀ r ≥ 3, ∀ s : ℕ, 1 ≤ s → s < n →
        let target :=
          s * n ^ (r - 1) - (n - 1) ^ (r - 1) + (if s ≤ n - 2 then n - s else n - 1)
        (∀ F : Finset (Fin r → Fin n), IsAdmissible r n s F → F.card ≤ target) ∧
        (∃ F : Finset (Fin r → Fin n), IsAdmissible r n s F ∧ F.card = target) := by
  sorry

end PartiteHypergraphMatchingStability
