import Mathlib
import EvalTools.Markers

/-!
# The weak inhomogeneous Duffin–Schaeffer conjecture

Write `‖t‖` for the distance from a real number `t` to the nearest integer, and
let `φ` be Euler's totient function. The weak inhomogeneous Duffin–Schaeffer
conjecture asserts that for every fixed shift `γ ∈ ℝ` and every finite-valued
`ψ : ℕ → [0, ∞)`, divergence of `∑_{q ≥ 1} φ(q) ψ(q) / q` implies that
`‖q x - γ‖ < ψ(q)` for infinitely many positive integers `q`, for
Lebesgue-almost every real `x`.

The word "weak" means that the nearest integer to `q x - γ` is unrestricted:
there is no coprimality condition on a numerator. The stronger coprime form is
not claimed. No monotonicity of `ψ` and no Diophantine hypothesis on `γ` are
imposed. The conclusion is the divergence implication only.

Reference: OpenAI, *The Weak Inhomogeneous Duffin–Schaeffer Conjecture*,
preprint, 25 September 2026, Theorem 1.1.
https://github.com/openai/math/blob/main/preprints/The-weak-inhomogeneous-Duffin-Schaeffer-conjecture-September-25-2026/paper.pdf

The conjecture is Conjecture 1.22 of S. Chow and N. Technau,
*Littlewood and Duffin–Schaeffer-type problems in diophantine approximation*,
arXiv:2010.09069.
-/

set_option autoImplicit false

open MeasureTheory

namespace LeanEval.NumberTheory.WeakInhomogeneousDuffinSchaeffer

/-- Distance from a real number to the nearest integer, realized as the norm on
`ℝ / ℤ`. -/
noncomputable def nearestIntegerDist (y : ℝ) : ℝ :=
  ‖(y : UnitAddCircle)‖

/-- **Weak inhomogeneous Duffin–Schaeffer** (Theorem 1.1). Fix `γ : ℝ` and a
nonnegative `ψ : ℕ → ℝ`. If `∑_{q ≥ 1} φ(q) ψ(q) / q` diverges, then for
Lebesgue-almost every `x : ℝ` there are infinitely many positive integers `q`
with `‖q x - γ‖ < ψ(q)`. -/
@[eval_problem]
theorem weak_inhomogeneous_duffin_schaeffer (γ : ℝ) (ψ : ℕ → ℝ) (hψ : ∀ q, 0 ≤ ψ q)
    (hdiv : ¬ Summable (fun q : ℕ =>
      if q = 0 then 0 else (Nat.totient q : ℝ) * ψ q / (q : ℝ))) :
    ∀ᵐ x ∂(volume : Measure ℝ),
      {q : ℕ | 1 ≤ q ∧ nearestIntegerDist ((q : ℝ) * x - γ) < ψ q}.Infinite := by
  sorry

end LeanEval.NumberTheory.WeakInhomogeneousDuffinSchaeffer
