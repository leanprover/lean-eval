# `sharp_hanson_wright_inequality`

Skórski: sharp Hanson–Wright inequality by diagonal tilting

- Problem ID: `sharp_hanson_wright_inequality`
- Group: `formalization-evaluation`
- Status: `draft`
- Visible: yes
- Statement Revision: 1
- Tags: none
- Submitter: AIandLabor
- Notes: The normalization E X_i² = 1 together with E e^{uX_i} ≤ e^{u²/2} (variance proxy one, the strictly sub-Gaussian case) is the paper's; it implies E X_i = 0, so no separate centering hypothesis is needed, and the Lean statement uses this variance-proxy form rather than the ψ₂ Orlicz norm. Both constants are optimal: for Gaussian X the second derivative of the log-Laplace transform at t = 0 is 2‖A‖_F², and the Laplace transform diverges at t = 1/(2λ) for an eigenvalue λ with |λ| = ‖A‖_op. The inequality is stated for both signs of t and for every real symmetric A, not only positive semidefinite ones. The Lean conclusion bounds the lower Lebesgue integral of the exponential, which is equivalent to the paper's bound on log E and also asserts that the moment generating function is finite. The Chernoff tail corollary P(|X^T A X - tr A| ≥ 2‖A‖_F √x + 2‖A‖_op x) ≤ 2e^{-x} is not part of the problem. Background: Hanson and Wright (1971) proved the first tail bound for quadratic forms in independent sub-Gaussian variables; Rudelson and Vershynin (2013) gave the modern form 2 exp(-c min(t²/(K⁴‖A‖_F²), t/(K²‖A‖_op))) with ψ₂ norm K and an unspecified absolute constant c; Hsu, Kakade and Zhang (2012) obtained the sharp upper-tail constants for positive semidefinite forms by Gaussian comparison.
- Source: Maciej Skórski, A sharp Hanson–Wright inequality by diagonal tilting, arXiv:2612.51047v1 (31 December 2026), Theorem.
- Informal solution: Skórski (arXiv:2612.51047v1) proves the bound as follows. Replace A by tA, so that t = 1, and put g = 1 - 2‖A‖_op > 0. Comparing Taylor expansions of the two sides of E e^{uX_i} ≤ e^{u²/2} at u = 0, using both signs of u, gives E X_i = E X_i³ = 0 and E X_i⁴ ≤ 3. Diagonal tilting: set s_i = max(-A_ii, 0) and B = A + diag(s_i), so B_ii = 0 whenever s_i > 0, and X^T A X - tr A = X^T B X - tr B - Σ_i s_i (X_i² - 1). The factors e^{-s_i(X_i² - 1)} act on one coordinate each, so tilting the law of X_i by them keeps the coordinates independent. Tilt lemma: for 0 ≤ s ≤ (1 - g)/2 (note s_i ≤ ‖A‖_op) and q = q_g(s), the largest q in [0, 1] with (1 - g + 2s)q + g^{3/2} q³ ≤ 1, one has E e^{uX - s(X² - 1)} ≤ exp(s²/g + q u²/2) for all real u. It is proved by interpolating between the bound s + u²/(2(1 + 2s)) (complete the square and apply the sub-Gaussian bound at u/(1 + 2s)) and a sharper bound s²/ρ + u²/(2(1 + s/(2ρ))) with ρ = max(g, 5/8), obtained from a cubic Taylor polynomial with an explicit quartic remainder, the fourth-moment bound and polynomial discriminant checks. Gaussian comparison: with independent G_i ~ N(0, q_i) (q_i = 1 when s_i = 0), replace the tilted X_i by G_i one coordinate at a time. If s_i > 0 the exponent is linear in X_i because B_ii = 0, and the tilt lemma applies. If s_i = 0, write e^{B_ii z²} = E e^{√(2B_ii) N z} for an independent standard normal N and apply the sub-Gaussian bound at the shifted argument. This gives E e^{X^T A X - tr A} ≤ e^{Σ_i s_i²/g} E e^{G^T B G - tr B}. Gaussian integration gives log E e^{G^T B G - tr B} = tr f(K) with K = Q^{1/2} B Q^{1/2}, Q = diag(q_i) and f(x) = -x - (1/2) log(1 - 2x), provided I - 2K is positive definite (tr K = tr B because q_i ≠ 1 only where B_ii = 0). The defining inequality of q_i and B ⪯ ‖A‖_op I + diag(s_i) give I - 2K ⪰ g^{3/2} Q³. Combined with f(x) ≤ x²(1 - 2x)^{-2/3} for 0 ≤ x < 1/2 (compare power-series coefficients), f(x) ≤ x² for x ≤ 0, a power-mean bound on each eigenvalue and a Cauchy-Schwarz step, this yields tr f(K) ≤ ‖B‖_F²/g. Finally ‖A‖_F² = Σ_i s_i² + ‖B‖_F², so log E e^{X^T A X - tr A} ≤ ‖A‖_F²/g, which is the claim after undoing the scaling.

Do not modify `Challenge.lean` or `Solution.lean`. Those files are part of the
trusted benchmark and fixed by the repository.

Write your solution in `Submission.lean` and any additional local modules under
`Submission/`.

Participants may use declarations from the existing Mathlib imports. Broadening
the import header (especially to `import Mathlib`) can change elaboration of the
fixed statement; any added import must leave `lake build Solution` green. Helper
code not available through compatible imports must be inlined into the workspace.

Multi-file submissions are allowed through `Submission.lean` and additional local
modules under `Submission/`.

`lake test` runs comparator for this problem. The command expects a comparator
binary in `PATH`, or in the `COMPARATOR_BIN` environment variable.
