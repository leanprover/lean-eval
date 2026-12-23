import ChallengeDeps
import Submission

open LeanEval.RepresentationTheory

theorem haiman_n_factorial (μ : YoungDiagram) (e : Fin μ.card ≃ μ) :
    Nonempty ((HaimanNFactorial.garsiaHaimanRep μ e).Equiv
      (Representation.leftRegular ℚ (Equiv.Perm (Fin μ.card)))) := by
  exact Submission.haiman_n_factorial μ e
