import Mathlib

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



end LeanEval.NumberTheory.WeakInhomogeneousDuffinSchaeffer
