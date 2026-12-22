import ChallengeDeps
import Submission

open LeanEval.Topology.KervaireInvariantOne
open CategoryTheory AlgebraicTopology

theorem exists_kervaire_class_stem_126 (m : ℕ) (hm : 256 ≤ m) :
    ∃ f : C(Metric.sphere (0 : EuclideanSpace ℝ (Fin (m + 126 + 1))) 1,
        Metric.sphere (0 : EuclideanSpace ℝ (Fin (m + 1))) 1),
      ¬ AdamsFiltrationAtLeast 3 f := by
  exact Submission.exists_kervaire_class_stem_126 m hm
