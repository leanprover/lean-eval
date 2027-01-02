import ChallengeDeps
import Submission.Helpers

open SunAperyLikeSupercongruence

namespace Submission

theorem sun_apery_like_supercongruence (p : ℕ) (hp : p.Prime) (hmod : p % 8 = 5 ∨ p % 8 = 7) :
    aperyLikeS ((p ^ 2 - 1) / 2) ≡ p ^ 2 [MOD p ^ 3] ∧
    ∀ r : ℕ, 1 ≤ r → p ^ r ∣ aperyLikeS ((p ^ r - 1) / 2) := by
  sorry

end Submission
