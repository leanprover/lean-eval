import ChallengeDeps
import Submission

open LeanEval.NumberTheory.WeakInhomogeneousDuffinSchaeffer
open MeasureTheory

set_option autoImplicit false

theorem weak_inhomogeneous_duffin_schaeffer (γ : ℝ) (ψ : ℕ → ℝ) (hψ : ∀ q, 0 ≤ ψ q)
    (hdiv : ¬ Summable (fun q : ℕ =>
      if q = 0 then 0 else (Nat.totient q : ℝ) * ψ q / (q : ℝ))) :
    ∀ᵐ x ∂(volume : Measure ℝ),
      {q : ℕ | 1 ≤ q ∧ nearestIntegerDist ((q : ℝ) * x - γ) < ψ q}.Infinite := by
  exact Submission.weak_inhomogeneous_duffin_schaeffer γ ψ hψ hdiv
