import ChallengeDeps
import Submission.Helpers

open SolvableLieStandardIdentityFive

namespace Submission

theorem solvable_lie_standard_identity_five {F : Type*} [Field F] [CharZero F]
    {L : Type*} [LieRing L] [LieAlgebra F L]
    (hstd : SatisfiesStandardIdentity5 L)
    (d : ℕ) (hd : 3 ≤ d)
    (hsolv : LieAlgebra.derivedSeries F L d = ⊥) :
    LieModule.lowerCentralSeries F
      (LieAlgebra.derivedSeries F L 2)
      (LieAlgebra.derivedSeries F L 2)
      (3 * 2 ^ (d - 3) - 2) = ⊥ := by
  sorry

end Submission
