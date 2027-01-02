import Mathlib

/-!
# Sharp `L¹` Concentration Inequalities for Trigonometric Polynomials (Areshidze)

For an integer `n ≥ 1` and `0 < α < 1`, let `m_n(α)` denote the minimum Lebesgue measure of a
measurable subset `E ⊆ 𝕋 = ℝ / 2πℤ` carrying at least a fraction `α` of the `L¹`-norm of a
nonzero real trigonometric polynomial `T` of degree at most `n`.

Malykhin and Ryutin proved that `m_n(1 / 2) = π / (n + 1)` for all sufficiently large `n` and
conjectured that this holds for every `n ≥ 1`. Nika Areshidze proved the full conjecture for
every `n ≥ 1` (deducing it from a sharp characterization of extremal sets and polynomials for
all `0 < α < 1`).

## Reference
* Nika Areshidze, *Sharp `L¹` concentration inequalities for trigonometric polynomials*,
  arXiv:2612.43261v1 (27 December 2026), Corollary 1.2 (proving the conjecture of Yu. V. Malykhin
  and K. S. Ryutin).
-/

namespace MalykhinRyutinTrigL1

open MeasureTheory

/-- A real trigonometric polynomial of degree at most `n`, with constant term `a 0` and
cosine/sine coefficients `a k, b k` for `1 ≤ k ≤ n`. -/
noncomputable def trigPoly (n : ℕ) (a b : ℕ → ℝ) (x : ℝ) : ℝ :=
  a 0 + ∑ k ∈ Finset.Icc 1 n, (a k * Real.cos (k * x) + b k * Real.sin (k * x))



end MalykhinRyutinTrigL1
