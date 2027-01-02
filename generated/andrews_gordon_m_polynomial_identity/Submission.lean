import ChallengeDeps
import Submission.Helpers

open AndrewsGordonMPolynomialIdentity

namespace Submission

theorem andrews_gordon_m_polynomial_identity (ν : ℕ) (hν : 1 ≤ ν)
    (u b : Fin ν → ℕ)
    (q : ℂ) (hq : q ≠ 0) :
    berkovichDharLambda u b q =
      ∑ s : Fin (ν + 1), schillingWarnaarG s u q * schillingWarnaarG s b q⁻¹ := by
  sorry

end Submission
