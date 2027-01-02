import ChallengeDeps
import Submission.Helpers

open CircularRichWords

namespace Submission

theorem circular_rich_words_enumeration (q n : ℕ) (hq : 2 ≤ q) (hn : 17 ≤ n) :
    circularRichClassCount q n = Nat.choose q 2 * binaryCircularRichFormula n := by
  sorry

end Submission
