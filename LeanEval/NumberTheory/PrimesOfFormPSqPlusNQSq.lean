import Mathlib.Data.Nat.Prime.Basic
import Mathlib.Data.Set.Finite.Basic
import EvalTools.Markers

/-!
# Primes of the form $p^2 + n q^2$

Green and Sawhney proved an asymptotic formula for the number of pairs of primes
`(p, q)` such that `p ^ 2 + n * q ^ 2` is also prime, for every positive integer
`n` satisfying `n ≡ 0 (mod 6)` or `n ≡ 4 (mod 6)`. In particular, every such
`n` admits infinitely many primes of the form `p ^ 2 + n * q ^ 2` with both
`p` and `q` prime. When `n = 4`, the asymptotic formula verifies the Gaussian
primes conjecture of Friedlander and Iwaniec, a weighted asymptotic count of
primes `p ^ 2 + 4 * q ^ 2` with `p, q` prime; this file states only the
infinitude.

Reference: Ben Green and Mehtaab Sawhney, *Primes of the form $p^2 + nq^2$*,
arXiv:2410.04189v3 (6 June 2026), Theorem 1.1.
https://arxiv.org/abs/2410.04189v3
-/

set_option autoImplicit false

namespace LeanEval.NumberTheory.PrimesOfFormPSqPlusNQSq

/-- **Green–Sawhney theorem on primes of the form `p^2 + n q^2`** (Theorem 1.1,
infinitude consequence). For every positive integer `n` with `n % 6 = 0` or
`n % 6 = 4`, there are infinitely many prime numbers of the form
`p ^ 2 + n * q ^ 2` with both `p` and `q` prime. -/
@[eval_problem]
theorem primes_of_form_p_sq_plus_n_q_sq (n : ℕ) (hn : 0 < n)
    (hmod : n % 6 = 0 ∨ n % 6 = 4) :
    Set.Infinite
      {r : ℕ | Nat.Prime r ∧ ∃ p q : ℕ, Nat.Prime p ∧ Nat.Prime q ∧ r = p ^ 2 + n * q ^ 2} := by
  sorry

end LeanEval.NumberTheory.PrimesOfFormPSqPlusNQSq
