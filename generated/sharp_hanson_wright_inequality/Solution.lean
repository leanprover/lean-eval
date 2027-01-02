import ChallengeDeps
import Submission

open SharpHansonWright
open MeasureTheory ProbabilityTheory Matrix

theorem sharp_hanson_wright_inequality {Ω : Type*} [MeasurableSpace Ω] (μ : Measure Ω) [IsProbabilityMeasure μ]
    (n : ℕ) (X : Fin n → Ω → ℝ) (hX_meas : ∀ i, Measurable (X i))
    (hX_indep : iIndepFun X μ)
    (hX_sq : ∀ i, ∫ ω, (X i ω) ^ 2 ∂μ = 1)
    (hX_mgf : ∀ i (u : ℝ),
      ∫⁻ ω, ENNReal.ofReal (Real.exp (u * X i ω)) ∂μ ≤ ENNReal.ofReal (Real.exp (u ^ 2 / 2)))
    (A : Matrix (Fin n) (Fin n) ℝ) (hA : A.IsSymm)
    (t : ℝ) (ht : 2 * |t| * opNorm A < 1) :
    ∫⁻ ω, ENNReal.ofReal (Real.exp (t * (quadForm A (fun i => X i ω) - A.trace))) ∂μ ≤
      ENNReal.ofReal (Real.exp (t ^ 2 * frobeniusNormSq A / (1 - 2 * |t| * opNorm A))) := by
  exact Submission.sharp_hanson_wright_inequality μ n X hX_meas hX_indep hX_sq hX_mgf A hA t ht
