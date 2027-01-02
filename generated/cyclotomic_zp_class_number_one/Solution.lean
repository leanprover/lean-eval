import Mathlib
import Submission

theorem cyclotomic_zp_class_number_one (p n : ℕ) (hp : p.Prime)
    (hpn : (p, n) ∈ ({(29, 1), (31, 1), (37, 1), (41, 1), (43, 1), (47, 1),
      (7, 2), (53, 1), (59, 1), (3, 4), (5, 3)} : Finset (ℕ × ℕ)))
    (K : IntermediateField ℚ (CyclotomicField (p ^ (n + 1)) ℚ))
    (h_rank : Module.finrank ℚ K = p ^ n) :
    NumberField.classNumber K = 1 := by
  exact Submission.cyclotomic_zp_class_number_one p n hp hpn K h_rank
