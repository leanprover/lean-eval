import Mathlib
import EvalTools.Markers

namespace CyclotomicZpClassNumberOne

/--
**Class number one for layers of cyclotomic `ℤ_p`-extensions of `ℚ`**
(Jun Ueki, *Class number one for some layers of cyclotomic `ℤ_p`-extensions of `ℚ`*,
arXiv:2612.51026v1, 2026, Theorem 1.1).

For every `(p, n)` in
`{(29, 1), (31, 1), (37, 1), (41, 1), (43, 1), (47, 1), (7, 2), (53, 1), (59, 1), (3, 4), (5, 3)}`
(corresponding to `p^n ∈ {29, 31, 37, 41, 43, 47, 7^2, 53, 59, 3^4, 5^3}`), the `n`-th layer
`k_{p^n}` of the cyclotomic `ℤ_p`-extension of `ℚ`, namely the unique subfield of
`ℚ(ζ_{p^{n+1}})` of degree `p^n` over `ℚ` (every listed `p` is odd), has class number `1`.
-/
@[eval_problem]
theorem cyclotomic_zp_class_number_one
    (p n : ℕ) (hp : p.Prime)
    (hpn : (p, n) ∈ ({(29, 1), (31, 1), (37, 1), (41, 1), (43, 1), (47, 1),
      (7, 2), (53, 1), (59, 1), (3, 4), (5, 3)} : Finset (ℕ × ℕ)))
    (K : IntermediateField ℚ (CyclotomicField (p ^ (n + 1)) ℚ))
    (h_rank : Module.finrank ℚ K = p ^ n) :
    NumberField.classNumber K = 1 := by
  sorry

end CyclotomicZpClassNumberOne
