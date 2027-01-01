import Mathlib
import EvalTools.Markers

/-!
# Besicovitch's `1/2` Problem in Hilbert Spaces (Wang–Zhao)

A longstanding conjecture of Besicovitch in geometric measure theory asks whether every Borel
subset `E ⊆ ℝ²` of finite `1`-dimensional Hausdorff measure `ℋ¹(E) < ∞` whose lower
`1`-dimensional density
`Θ_*¹(E, x) = liminf_{r → 0⁺} ℋ¹(E ∩ B_r(x)) / (2r)`
exceeds `1 / 2` for `ℋ¹`-almost every `x ∈ E` must be countably `1`-rectifiable.

Zhouzhe Wang and Shiliang Zhao (preprint, December 2026) give a proof for every real or complex
Hilbert space `H`, which in the plane would settle Besicovitch's `1/2` conjecture. Since every
complex Hilbert space is in particular a real Hilbert space with the same metric and Hausdorff
measure, the real Hilbert space formulation covers both cases.

## Reference
* Zhouzhe Wang and Shiliang Zhao, *Besicovitch's `1/2` problem in Hilbert spaces*,
  arXiv:2612.46731v2 (31 December 2026), Theorem 1.1.
-/

namespace BesicovitchHalfProblem

open MeasureTheory

/-- A subset `E` of a Hilbert space `H` is *countably `1`-rectifiable* if it can be covered,
up to an `ℋ¹`-null set, by the images of countably many Lipschitz maps `ℝ → H`. -/
def IsCountablyOneRectifiable {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H]
    [CompleteSpace H] [MeasurableSpace H] [BorelSpace H] (E : Set H) : Prop :=
  ∃ (f : ℕ → ℝ → H), (∀ k, ∃ K : NNReal, LipschitzWith K (f k)) ∧
    Measure.hausdorffMeasure 1 (E \ ⋃ k, Set.range (f k)) = 0

/-- The lower `1`-dimensional Hausdorff density
`Θ_*¹(E, x) = liminf_{r → 0⁺} ℋ¹(E ∩ B_r(x)) / (2r)`.
Mathlib's `Measure.hausdorffMeasure 1` is normalized so that a line segment of length `L` has
`ℋ¹`-measure `L`, matching the standard `2r` denominator. -/
noncomputable def lowerOneDensity {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H]
    [CompleteSpace H] [MeasurableSpace H] [BorelSpace H] (E : Set H) (x : H) : ENNReal :=
  Filter.liminf
    (fun r : ℝ => Measure.hausdorffMeasure 1 (E ∩ Metric.ball x r) / ENNReal.ofReal (2 * r))
    (nhdsWithin 0 (Set.Ioi 0))

/-- **Wang–Zhao (2026), Theorem 1.1** (the Hilbert-space form of Besicovitch's `1/2`
conjecture): Let `H` be a real Hilbert space and `E ⊆ H` a Borel set with `ℋ¹(E) < ∞`. If `Θ_*¹(E, x) > 1 / 2` for
`ℋ¹`-almost every `x ∈ E`, then `E` is countably `1`-rectifiable. -/
@[eval_problem]
theorem besicovitch_half_problem_hilbert
    {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H] [CompleteSpace H]
    [MeasurableSpace H] [BorelSpace H]
    (E : Set H)
    (h_meas : MeasurableSet E)
    (h_fin : Measure.hausdorffMeasure 1 E < ⊤)
    (h_dens : ∀ᵐ x ∂((Measure.hausdorffMeasure 1).restrict E), (1 / 2 : ENNReal) < lowerOneDensity E x) :
    IsCountablyOneRectifiable E := by
  sorry

end BesicovitchHalfProblem
