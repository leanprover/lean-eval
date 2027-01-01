import Mathlib
import EvalTools.Markers

/-!
# Enumeration of Circular Rich Words (Shuo Li)

For a linear word `w` of length `n` over a finite alphabet `Fin q`, let `pal(w)` denote the set
of distinct nonempty palindromic factors of `w`. For the circular word (conjugacy class under
cyclic rotation) `[w]`, let `pal([w]) = ⋃_{v ∈ [w]} pal(v)` and `Pal([w]) = |pal([w])|`.
Let `M_q(n) = max_{|w| = n} Pal([w])` be the maximum number of distinct nonempty palindromic
factors attainable by a circular word of length `n` over `Fin q`. A circular word `[w]` is
*circularly rich* if `Pal([w]) = M_q(n)`. This is Simpson's maximality notion for circular
words, not classical palindromic richness of linear words. For `q ≥ 2` and `n ≥ 11`,
`M_q(n)` equals the paper's alphabet-free `M(n) = ⌊5n/3⌋ - 2` (Li and Song), since binary
words attain that value.

Shuo Li proved that for `q ≥ 2` every circularly rich word of length `n ≥ 17` uses exactly two
distinct letters, gave a bijective parametrization via terminal circular words and Sturmian
morphisms,
and deduced an exact closed formula for the number `E_q(n)` of circularly rich conjugacy
classes of length `n` over a `q`-letter alphabet (`q ≥ 2`).

## Reference
* Shuo Li, *Enumerating the Circular Rich Words*, arXiv:2612.51097v1, Corollary 2.
-/

namespace CircularRichWords

/-- Cyclic rotation of a length-`n` word `w : Fin n → Fin q` by `k` positions. -/
def rotateWord {q n : ℕ} (w : Fin n → Fin q) (k : ℕ) : Fin n → Fin q :=
  fun i => w ⟨(i.val + k) % n, Nat.mod_lt _ (Nat.lt_of_le_of_lt (Nat.zero_le _) i.isLt)⟩

/-- The conjugacy class (circular word) `[w]` of a length-`n` word `w : Fin n → Fin q`,
represented as the `Finset` of all its cyclic rotations. -/
def conjugacyClass {q n : ℕ} (w : Fin n → Fin q) : Finset (Fin n → Fin q) :=
  (Finset.range n).image (rotateWord w)

/-- The `Finset` of all nonempty contiguous factors of a length-`n` word `w : Fin n → Fin q`. -/
def nonemptyFactors {q n : ℕ} (w : Fin n → Fin q) : Finset (List (Fin q)) :=
  let L := List.ofFn w
  (Finset.range n).biUnion fun i =>
    (Finset.Icc 1 (n - i)).image fun len => (L.drop i).take len

/-- The `Finset` of distinct nonempty palindromic factors of the circular word `[w]`. -/
def circularPalindromes {q n : ℕ} (w : Fin n → Fin q) : Finset (List (Fin q)) :=
  ((Finset.range n).biUnion fun k => nonemptyFactors (rotateWord w k)).filter
    fun p => p.reverse = p

/-- The number `Pal([w])` of distinct nonempty palindromic factors of the circular word `[w]`. -/
def circularPalindromeCount {q n : ℕ} (w : Fin n → Fin q) : ℕ :=
  (circularPalindromes w).card

/-- The maximum number `M_q(n)` of distinct nonempty palindromic factors over all circular words
of length `n` on `Fin q`. -/
def maxCircularPalindromes (q n : ℕ) : ℕ :=
  (Finset.univ : Finset (Fin n → Fin q)).sup circularPalindromeCount

/-- A word `w : Fin n → Fin q` represents a *circularly rich* circular word if
`Pal([w]) = M_q(n)`. -/
def IsCircularRich (q n : ℕ) (w : Fin n → Fin q) : Prop :=
  circularPalindromeCount w = maxCircularPalindromes q n

instance (q n : ℕ) : DecidablePred (IsCircularRich q n) :=
  fun w => inferInstanceAs (Decidable (circularPalindromeCount w = maxCircularPalindromes q n))

/-- The number `E_q(n)` of circularly rich conjugacy classes of length `n` over `Fin q`. -/
def circularRichClassCount (q n : ℕ) : ℕ :=
  (((Finset.univ : Finset (Fin n → Fin q)).filter (IsCircularRich q n)).image conjugacyClass).card

/-- The closed formula for the binary count `E_2(n)` from Shuo Li's Corollary 2, valid for
`n ≥ 17` (the paper gives `E_2(16) = 107`, while this formula gives `8`). -/
def binaryCircularRichFormula (n : ℕ) : ℕ :=
  if n % 3 = 0 then 2 * Nat.totient (n / 3)
  else if n % 3 = 2 then 4
  else if n % 6 = 4 then 8
  else 12

/-- **Shuo Li, Corollary 2**: For every alphabet size `q ≥ 2` and every length `n ≥ 17`, the
number `E_q(n)` of circularly rich conjugacy classes of length `n` over a `q`-letter alphabet
equals `Nat.choose q 2 * E_2(n)`, where `E_2(n)` is `2 φ(n / 3)` for `n ≡ 0 (mod 3)`,
`4` for `n ≡ 2 (mod 3)`, `8` for `n ≡ 4 (mod 6)`, and `12` for `n ≡ 1 (mod 6)`. -/
@[eval_problem]
theorem circular_rich_words_enumeration (q n : ℕ) (hq : 2 ≤ q) (hn : 17 ≤ n) :
    circularRichClassCount q n = Nat.choose q 2 * binaryCircularRichFormula n := by
  sorry

end CircularRichWords
