import Mathlib
import EvalTools.Markers

namespace AndrewsGordonMPolynomialIdentity

/-- The Gaussian `q`-binomial coefficient `[m choose n]_q` for natural numbers `m, n`, defined
recursively via the `q`-Pascal identity. It vanishes whenever `n > m`. -/
def qBinomNat : ℕ → ℕ → ℂ → ℂ
  | _, 0, _ => 1
  | 0, _ + 1, _ => 0
  | m + 1, n + 1, q => qBinomNat m (n + 1) q + q ^ (m - n) * qBinomNat m n q

/-- The Gaussian `q`-binomial coefficient `[m choose n]_q` for integer upper parameter `m`
and natural lower parameter `n`, vanishing whenever `m < 0` or `n > m`. -/
def qBinom (m : ℤ) (n : ℕ) (q : ℂ) : ℂ :=
  if 0 ≤ m then qBinomNat m.toNat n q else 0

/-- The tail sum `L_j(v) = v_j + ⋯ + v_ν` (or `N_j` for `n`, `M_j` for `b`),
using 0-indexed coordinates `j : Fin ν`. -/
def tailSum {ν : ℕ} (v : Fin ν → ℕ) (j : Fin ν) : ℕ :=
  ∑ k ∈ Finset.univ.filter (fun k : Fin ν => j ≤ k), v k

/-- The cumulative tail sum `S_j(v) = L_1(v) + ⋯ + L_j(v)` (or `T_j` for `n`),
using 0-indexed coordinates `j : Fin ν`. -/
def cumTailSum {ν : ℕ} (v : Fin ν → ℕ) (j : Fin ν) : ℕ :=
  ∑ i ∈ Finset.univ.filter (fun i : Fin ν => i ≤ j), tailSum v i

/-- Finite box `{0, ..., B}^ν` of index tuples `n : Fin ν → ℕ`, containing all nonzero summands
whenever `B ≥ ∑_i l_i` (since the `j = 0` `q`-binomial factor vanishes for `2 N_1 > S_1(l)`). -/
def indexBox (ν B : ℕ) : Finset (Fin ν → ℕ) :=
  Fintype.piFinset fun _ : Fin ν => Finset.range (B + 1)

/-- The Schilling–Warnaar fermionic polynomial `G_s(l, q)` for `1 ≤ s ≤ ν + 1`
(indexed by `s : Fin (ν + 1)`, where `s.val + 1` is the 1-indexed parameter `s`). -/
def schillingWarnaarG {ν : ℕ} (s : Fin (ν + 1)) (l : Fin ν → ℕ) (q : ℂ) : ℂ :=
  ∑ n ∈ indexBox ν (∑ i : Fin ν, l i),
    q ^ ((∑ j ∈ Finset.univ.filter (fun j : Fin ν => s.val ≤ j.val), tailSum n j) +
         (∑ j : Fin ν, (tailSum n j) ^ 2)) *
    ∏ j : Fin ν,
      qBinom
        ((n j : ℤ) + (cumTailSum l j : ℤ) - max 0 ((j.val : ℤ) + 1 - (s.val : ℤ)) -
          2 * (cumTailSum n j : ℤ))
        (n j) q

/-- The left-hand side `Λ(u, b; q)` of the `M⃗`-version Andrews–Gordon polynomial identity,
where `l = u + b` and `M_j = tailSum b j`. -/
noncomputable def berkovichDharLambda {ν : ℕ} (u b : Fin ν → ℕ) (q : ℂ) : ℂ :=
  ∑ n ∈ indexBox ν (∑ i : Fin ν, (u i + b i)),
    q ^ (((∑ j : Fin ν, ((tailSum n j : ℤ) ^ 2)) -
          (∑ j : Fin ν, (tailSum b j : ℤ) * (tailSum n j : ℤ))) : ℤ) *
    ∏ j : Fin ν,
      qBinom
        ((n j : ℤ) + (cumTailSum (fun i => u i + b i) j : ℤ) - 2 * (cumTailSum n j : ℤ))
        (n j) q

/--
**Polynomial identity underlying the `M⃗`-versions of the Andrews–Gordon identities**
(Alexander Berkovich and Aritram Dhar, *Proof of the polynomial identity underlying the
`M⃗`-versions of the Andrews–Gordon identities*, arXiv:2612.49327v1, 2026, Theorem 2.5 /
Conjecture 3.2 of arXiv:2609.07490).

For every `ν ≥ 1`, all `u, b ∈ ℤ_{≥ 0}^ν` (writing `l = u + b` and `M_j = b_j + ⋯ + b_ν`),
and every nonzero complex number `q`:
`∑_{n ∈ ℤ_{≥ 0}^ν} q^{∑_j N_j^2 - ∑_j M_j N_j} ∏_{j = 1}^ν [n_j + S_j(l) - 2 T_j choose n_j]_q
  = ∑_{s = 1}^{ν + 1} G_s(u, q) G_s(b, q⁻¹)`,
where `N_j = n_j + ⋯ + n_ν`, `T_j = N_1 + ⋯ + N_j`, `L_j(l) = l_j + ⋯ + l_ν`,
`S_j(l) = L_1(l) + ⋯ + L_j(l)`, `α_{j, s-1} = max(0, j - s + 1)`, and
`G_s(l, q) = ∑_{n ∈ ℤ_{≥ 0}^ν} q^{∑_{j=s}^ν N_j + ∑_{j=1}^ν N_j^2}
  ∏_{j=1}^ν [n_j + S_j(l) - α_{j,s-1} - 2 T_j choose n_j]_q`.
-/
@[eval_problem]
theorem andrews_gordon_m_polynomial_identity
    (ν : ℕ) (hν : 1 ≤ ν)
    (u b : Fin ν → ℕ)
    (q : ℂ) (hq : q ≠ 0) :
    berkovichDharLambda u b q =
      ∑ s : Fin (ν + 1), schillingWarnaarG s u q * schillingWarnaarG s b q⁻¹ := by
  sorry

end AndrewsGordonMPolynomialIdentity
