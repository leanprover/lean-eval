import ChallengeDeps
import Submission

open MalykhinRyutinTrigL1
open MeasureTheory

theorem malykhin_ryutin_trig_l1_concentration (n : ℕ) (hn : 1 ≤ n)
    (a b : ℕ → ℝ)
    (h_nonzero : ∃ x : ℝ, trigPoly n a b x ≠ 0)
    (E : Set ℝ)
    (hE_meas : MeasurableSet E)
    (hE_sub : E ⊆ Set.Ico 0 (2 * Real.pi))
    (h_conc : (1 / 2 : ℝ) * (∫ x in Set.Ico 0 (2 * Real.pi), |trigPoly n a b x|) ≤
      ∫ x in E, |trigPoly n a b x|) :
    ENNReal.ofReal (Real.pi / (n + 1 : ℝ)) ≤ volume E := by
  exact Submission.malykhin_ryutin_trig_l1_concentration n hn a b h_nonzero E hE_meas hE_sub h_conc
