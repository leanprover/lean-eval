import Mathlib

/-!
# Congruences for Overpartitions Modulo Powers of 2 (Saikia–Talukdar)

Let `p̄(n)` denote the number of overpartitions of `n`, given by
`p̄(n) = ∑_{λ ⊢ n} 2^{d(λ)}`, where `d(λ)` is the number of distinct parts of a partition `λ`
of `n`.

Liang (2025) conjectured that for every integer `m ≥ 2` and all nonnegative integers `α, n`,
`p̄(3^{2^m α + 2^m - 1} (24n + 5)) ≡ p̄(3^{2^m α + 2^m - 1} (24n + 13)) ≡ 0 (mod 2^{m + 6})`,
extending earlier cases `m = 2, 3, 4, 5` due to Yang–Cui–Lin, Liang, Yao, and Xue–Yao.
Manjil P. Saikia and Prabal Talukdar proved Liang's conjecture for all `2 ≤ m ≤ 14` by elementary
`q`-series techniques, establishing the generating-function congruence
`∑_{n ≥ 0} p̄(3^{2^m α + 2^m - 1} (8n + 5)) q^n ≡ q^2 ∑_{n ≥ 0} p̄(8n + 7) q^{3n} (mod 2^{m + 6})`,
which simultaneously covers the residue classes `24n + 5`, `24n + 13`, and `24n + 21`.

## Reference
* Manjil P. Saikia and Prabal Talukdar, *On a conjecture of Liang on congruences for
  overpartitions modulo powers of 2*, arXiv:2612.50577v1, Theorem 1.2 (Equation 1.4).
-/

namespace LiangOverpartitionCongruences

/-- The overpartition function `p̄(n) = ∑_{λ ⊢ n} 2^{d(λ)}`, where `d(λ)` is the number of
distinct parts of a partition `λ` of `n`. -/
noncomputable def overpartitionCount (n : ℕ) : ℕ :=
  ∑ p : Nat.Partition n, 2 ^ p.parts.toFinset.card



end LiangOverpartitionCongruences
