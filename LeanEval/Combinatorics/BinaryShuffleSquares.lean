import Mathlib
import EvalTools.Markers

/-!
# Asymptotically Half of Binary Words Are Shuffle Squares

A binary word of length `2 * n` is a *shuffle square* if its index set can be partitioned into
two disjoint subsets of size `n` whose restrictions (in increasing index order) read the same
binary word.

Every binary shuffle square has an even number of `true` entries (and an even number of `false`
entries), so at most half of all `2 ^ (2 * n)` binary words of length `2 * n` are shuffle
squares (for `n ≥ 1`). Huang, Nam, Thaper, and He conjectured that asymptotically half of all
even-length binary words are shuffle squares, and Xiaoyu He and Logan Post proved this conjecture
with an explicit polynomial error term: the number of binary shuffle squares of length `2 * n`
is `(1 / 2 - o(n ^ (-1 / 15))) * 2 ^ (2 * n)`.

## Reference
* Xiaoyu He and Logan Post, *Asymptotically half of binary words are shuffle squares*,
  arXiv:2512.12077v1 (12 December 2025), Theorem 1.2.
-/

open Filter Topology

namespace BinaryShuffleSquares

/-- A binary word `w : Fin (2 * n) → Bool` of length `2 * n` is a *shuffle square* if there exist
two strictly increasing embeddings `f, g : Fin n ↪o Fin (2 * n)` with disjoint ranges (which
automatically partition `Fin (2 * n)` by cardinality) such that `w ∘ f = w ∘ g`. -/
def IsShuffleSquare (n : ℕ) (w : Fin (2 * n) → Bool) : Prop :=
  ∃ (f g : Fin n ↪o Fin (2 * n)),
    Disjoint (Set.range f) (Set.range g) ∧
    ∀ i, w (f i) = w (g i)

/-- The number `|𝒮₂(n)|` of binary shuffle squares of length `2 * n`. -/
noncomputable def binaryShuffleSquareCount (n : ℕ) : ℕ :=
  Nat.card { w : Fin (2 * n) → Bool // IsShuffleSquare n w }

/-- **He–Post (2025), Theorem 1.2**: The number of binary shuffle squares of length `2 * n`
satisfies `|𝒮₂(n)| = (1 / 2 - o(n ^ (-1 / 15))) * 2 ^ (2 * n)` as `n → ∞`, i.e.,
`n ^ (1 / 15) * (1 / 2 - |𝒮₂(n)| / 2 ^ (2 * n)) → 0` as `n → ∞`. -/
@[eval_problem]
theorem binary_shuffle_squares_asymptotic :
    Tendsto
      (fun n : ℕ =>
        (n : ℝ) ^ ((1 : ℝ) / 15) *
          ((1 : ℝ) / 2 - (binaryShuffleSquareCount n : ℝ) / (2 : ℝ) ^ (2 * n)))
      atTop (𝓝 0) := by
  sorry

end BinaryShuffleSquares
