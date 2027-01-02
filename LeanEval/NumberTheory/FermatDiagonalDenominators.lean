import Mathlib
import EvalTools.Markers

namespace FermatDiagonalDenominators

/-- The sequence `A_s(k) = (1 / (2 s + 3)) * choose (3 k + 2 s) (2 s + 2)` on the diagonal
`j - k = s + 1` of the first Fermat-coefficient array (Seon-Hong Kim, Eq. (21)). -/
def fermatDiagA (s k : ℕ) : ℚ :=
  (Nat.choose (3 * k + 2 * s) (2 * s + 2) : ℚ) / (2 * s + 3 : ℚ)

/-- The sequence `B_s(k) = (1 / (2 s + 3)) * choose (3 k + 2 s + 1) (2 s + 2)` on the diagonal
`j - k = s + 1` of the second Fermat-coefficient array (Seon-Hong Kim, Eq. (21)). -/
def fermatDiagB (s k : ℕ) : ℚ :=
  (Nat.choose (3 * k + 2 * s + 1) (2 * s + 2) : ℚ) / (2 * s + 3 : ℚ)

/--
**Reduced denominators on the diagonals of Fermat-coefficient arrays**
(Seon-Hong Kim, *Lucas-like polynomials, Fermat coefficients, and integral diagonals*,
arXiv:2612.49977v1, 2026, Theorem 9).

Let `s` be a nonnegative integer and write `2 s + 3 = 3^e * u` with `3 ∤ u`. Then:
1. For every `k ≥ 1`, the reduced denominators of `A_s(k)` and `B_s(k)` both divide `u`.
2. The value `u` occurs infinitely often as the reduced denominator of `A_s(k)` (`k ≥ 1`) and
   infinitely often as the reduced denominator of `B_s(k)` (`k ≥ 1`).
-/
@[eval_problem]
theorem fermat_diagonal_denominators
    (s e u : ℕ)
    (h_fac : 2 * s + 3 = 3 ^ e * u)
    (h_coprime : ¬ 3 ∣ u) :
    (∀ k : ℕ, 1 ≤ k → (fermatDiagA s k).den ∣ u ∧ (fermatDiagB s k).den ∣ u) ∧
    Set.Infinite {k : ℕ | 1 ≤ k ∧ (fermatDiagA s k).den = u} ∧
    Set.Infinite {k : ℕ | 1 ≤ k ∧ (fermatDiagB s k).den = u} := by
  sorry

end FermatDiagonalDenominators
