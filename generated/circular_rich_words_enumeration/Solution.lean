import ChallengeDeps
import Submission

open CircularRichWords

theorem circular_rich_words_enumeration (q n : ℕ) (hq : 2 ≤ q) (hn : 17 ≤ n) :
    circularRichClassCount q n = Nat.choose q 2 * binaryCircularRichFormula n := by
  exact Submission.circular_rich_words_enumeration q n hq hn
