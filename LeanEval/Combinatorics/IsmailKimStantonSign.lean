import Mathlib
import EvalTools.Markers

namespace IsmailKimStantonSign

/-- The polynomial `P_{n,K,a}(q) = (q^a; q^K)_n (q^{K-a}; q^K)_n` with `K = 2h + 1`,
written as the finite product `∏_{j=0}^{n-1} (1 - q^{K j + a}) (1 - q^{K j + K - a})`
(Nancy S. S. Gu, Wenkai Yang, and Ning-Bin Zhao, arXiv:2612.49884v1). -/
noncomputable def ismailKimStantonPoly (h a n : ℕ) : Polynomial ℤ :=
  let K := 2 * h + 1
  ∏ j ∈ Finset.range n,
    (1 - Polynomial.X ^ (K * j + a)) * (1 - Polynomial.X ^ (K * j + K - a))

/--
**The Ismail–Kim–Stanton sign conjecture**
(Nancy S. S. Gu, Wenkai Yang, and Ning-Bin Zhao,
*A proof of the Ismail-Kim-Stanton sign conjecture*,
arXiv:2612.49884v1, 2026, Theorem 1.2, proving Conjecture 1.1; unrefereed).
The conjecture is Ismail, Kim and Stanton, Constr. Approx. 15 (1999), Section 7,
Conjecture 1, in the range `|b| ≤ h` of Bhatnagar and Schlosser (2019). For `h = 1`
it is the first Borwein conjecture.

Let `K = 2h + 1`, where `h` is a positive integer, and let `1 ≤ a ≤ h` with
`gcd(a, K) = 1`. For any nonnegative integer `n`, write
`P_{n,K,a}(q) = ∑ c_v q^v`. If `v ≡ a b (mod K)` and `|b| ≤ h`, then
`(-1)^b c_v ≥ 0`.
-/
@[eval_problem]
theorem ismail_kim_stanton_sign_conjecture
    (h : ℕ) (hh : 1 ≤ h)
    (a : ℕ) (ha1 : 1 ≤ a) (ha2 : a ≤ h) (hcop : Nat.Coprime a (2 * h + 1))
    (n v : ℕ) (b : ℤ)
    (hb_lower : -(h : ℤ) ≤ b) (hb_upper : b ≤ (h : ℤ))
    (h_mod : (v : ℤ) ≡ (a : ℤ) * b [ZMOD ((2 * h + 1 : ℕ) : ℤ)]) :
    0 ≤ (if b % 2 = 0 then (1 : ℤ) else -1) * (ismailKimStantonPoly h a n).coeff v := by
  sorry

end IsmailKimStantonSign
