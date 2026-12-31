import Mathlib
import EvalTools.Markers

/-!
# Exponential improvement for diagonal Ramsey numbers

The diagonal Ramsey number `R(k)` is the smallest `n : ℕ` such that every
red/blue edge-colouring of the complete graph `K_n` contains a monochromatic
copy of `K_k`. Erdős and Szekeres (1935) proved `R(k) ≤ 4^k`.

Campos, Griffiths, Morris, and Sahasrabudhe proved the first exponential
improvement over the Erdős–Szekeres upper bound: there exists a constant
`ε > 0` such that `R(k) ≤ (4 - ε)^k` for all sufficiently large `k`.
Equivalently, there exist `ε > 0` and `k₀ : ℕ` such that for every `k ≥ k₀`
there is `n : ℕ` with `(n : ℝ) ≤ (4 - ε) ^ k` for which every simple graph `G`
on `Fin n` contains either a `k`-clique or a `k`-clique in its complement `Gᶜ`.

Reference: Marcelo Campos, Simon Griffiths, Robert Morris, and Julian
Sahasrabudhe, *An exponential improvement for diagonal Ramsey*, Annals of
Mathematics (arXiv:2303.09521), Theorem 1.1.
https://arxiv.org/abs/2303.09521
-/

set_option autoImplicit false

namespace LeanEval.Combinatorics.DiagonalRamseyExponential

open SimpleGraph

/-- **Campos–Griffiths–Morris–Sahasrabudhe theorem** (Theorem 1.1): there exists
a constant `ε > 0` such that the diagonal Ramsey number satisfies
`R(k) ≤ (4 - ε) ^ k` for all sufficiently large `k`. -/
@[eval_problem]
theorem diagonal_ramsey_exponential_improvement :
    ∃ ε : ℝ, 0 < ε ∧ ∃ k₀ : ℕ, ∀ k : ℕ, k₀ ≤ k →
      ∃ n : ℕ, (n : ℝ) ≤ (4 - ε) ^ k ∧
        ∀ G : SimpleGraph (Fin n), ¬ G.CliqueFree k ∨ ¬ Gᶜ.CliqueFree k := by
  sorry

end LeanEval.Combinatorics.DiagonalRamseyExponential
