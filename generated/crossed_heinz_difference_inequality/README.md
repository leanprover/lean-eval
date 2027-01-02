# `crossed_heinz_difference_inequality`

Sababheh–Bourin: sharp crossed-Heinz difference inequality for unitarily invariant norms

- Problem ID: `crossed_heinz_difference_inequality`
- Group: `formalization-evaluation`
- Status: `draft`
- Visible: yes
- Statement Revision: 1
- Tags: none
- Submitter: AIandLabor
- Notes: A^t is matRpow A t = cfc (fun x : ℝ => x ^ t) A. A positive definite A is self-adjoint with spectrum in (0, ∞), where x ^ t is continuous, so the functional calculus is not the junk value, A^t is the usual spectral power, and A^(-r) is the inverse of A^r; matRpow A 1 = A follows from cfc_id'. rePart T = (T + Tᴴ)/2 is the paper's Re T. IsUnitarilyInvariantNorm N says that N is a norm on M_n(ℂ) (nonnegative, definite, absolutely homogeneous for complex scalars, subadditive) with N(U X V) = N(X) for all unitary U, V, which is the paper's class of unitarily invariant norms. The paper also normalizes by ‖diag(1, 0, ..., 0)‖ = 1; this is irrelevant because all three inequalities are homogeneous in N. The third conjunct is the strictness of the first inequality for A ≠ B. For n >= 1 the class of N is the paper's up to the normalization; for n = 0 every matrix is 0 and the statement holds trivially. Not formalized: the sharpness of the constant (p + r)/|p - r| (from A = xI, B = I, x -> 1), the signed form for the positive and negative parts, and the limiting case p = r (Corollary 3.2). As a numerical consistency check, 40000 random positive definite pairs of sizes 1 to 6 with exponents roughly in (e^(-2), e^2), including nearly equal exponents and nearly equal matrices, satisfied both inequalities for every Ky Fan k-norm up to rounding.

- Source: Mohammad Sababheh and Jean-Christophe Bourin, A noncommutative trapezoid inequality with applications to Heinz differences, arXiv:2612.45833v3 (31 December 2026), Theorem 3.1 (p. 7, proved on p. 7 from Proposition 2.4, the signed noncommutative trapezoid inequality on p. 5).
- Informal solution: Mohammad Sababheh and Jean-Christophe Bourin (arXiv:2612.45833v3, Lemma 2.2, Theorem 2.3, Proposition 2.4 and the proof of Theorem 3.1). For Hermitian L let S_k(L) be the sum of the k largest eigenvalues of L_+ = (|L| + L)/2, so S_k(L) = max of Tr CL over 0 <= C <= I with Tr C <= k, which equals min over λ >= 0 of kλ + Tr (L - λI)_+, and the Ky Fan norm is ‖L‖_(k) = max over 0 <= j <= k of S_j(L) + S_(k-j)(-L). By Ky Fan dominance it suffices to prove everything for the Ky Fan k-norms.
Step 1 (reduction to p > r). Replacing (A, B, p, r) by (A^(-1), B^(-1), r, p) leaves E = A^(p-r) - B^(p-r) unchanged and replaces D = A^p B^(-r) - B^p A^(-r) by -D^*, which has the same norm and whose real part is -Re D.
Step 2 (noncommutative trapezoid inequality). Let f be differentiable on (0, ∞) with f' > 0 operator monotone decreasing, let X, Y be positive definite, P = (f'(X) + f'(Y))/2, F = f(X) - f(Y) and Z = P^(1/2) (X - Y) P^(1/2). Then Tr (F - λI)_+ <= Tr (Z - λI)_+ for every λ >= 0 (Lemma 2.2). Writing g = f' = b + the integral of (x + s)^(-1) dμ(s), g is operator convex and f is operator monotone. For V >= W > 0 the tangent inequality for g gives Tr (f(V) - f(W)) <= Tr ((V - Y) M(V) - (W - Y) M(W)), where M(T) = (g(T) + g(Y))/2. Choose W >= Y commuting with Y with (W - Y) M(W) = λI, so that f(W) - f(Y) <= λI by the scalar trapezoid inequality. Put H = P^(-1/2) (Z - λI)_+ P^(-1/2) and Ψ(T) = Y + H + λ M(T)^(-1), which is order preserving. Starting from U = Y + H + 2λ g(Y)^(-1), the iterates Ψ^j(U) decrease to a fixed point V, and V >= X, V >= W because X <= Ψ(X) and W <= Ψ(W). Then F - λI <= f(V) - f(W), and the chain gives Tr (F - λI)_+ <= Tr H M(V) <= Tr H P = Tr (Z - λI)_+. Hence S_k(F) <= S_k(Z), and by exchanging X and Y also S_k(-F) <= S_k(-Z) (Proposition 2.4). If g is nonconstant, S_k(F) < S_k(Z) whenever Z_+ ≠ 0 (equivalently (X - Y)_+ ≠ 0, as Z is congruent to X - Y), and likewise for the negative parts.
Step 3 (application). For p > r put a = (p - r)/p, X = A^p, Y = B^p and f(x) = x^a / a, so f'(x) = x^(-r/p) with 0 < r/p < 1. Then F = E/a, P = (A^(-r) + B^(-r))/2 and 2 P^(-1/2) Z P^(1/2) = (A^p - B^p)(A^(-r) + B^(-r)) = E + D. So E + D is similar to the Hermitian matrix 2Z. Take a unitary U with U^* (E + D) U upper triangular; its diagonal consists of the real eigenvalues of 2Z and, since E is Hermitian, equals the diagonal of U^* (E + Re D) U. For δ = ±1, restricting the maximum defining S_k to diagonal matrices gives (2p/(p - r)) S_k(δE) = 2 S_k(δF) <= 2 S_k(δZ) = S_k(diag(U^* δ(E + Re D) U)) <= S_k(δ(E + Re D)) <= S_k(δE) + S_k(δ Re D), so ((p + r)/(p - r)) S_k(δE) <= S_k(δ Re D).
Step 4 (conclusion). By the Ky Fan formula, ((p + r)/(p - r)) ‖E‖_(k) <= ‖Re D‖_(k) <= (‖D‖_(k) + ‖D^*‖_(k))/2 = ‖D‖_(k), and Ky Fan dominance gives both inequalities. If A ≠ B then E ≠ 0, because x -> x^(p-r) is injective on (0, ∞) and A, B are recovered from A^(p-r), B^(p-r) by the inverse power. Fix 1 <= k <= n and a split j + (k - j) attaining ‖E‖_(k) = S_j(E) + S_(k-j)(-E). One of the two summands is positive, say S_i(δE) > 0. Then S_i(δF) > 0, so δ(X - Y) has a nonzero positive part, the strict form of Step 2 gives S_i(δF) < S_i(δZ), and the first inequality of the chain in Step 3 is strict for (i, δ). Hence ((p + r)/(p - r)) ‖E‖_(k) < ‖Re D‖_(k) for every k, so c = min over 1 <= k <= n of ‖Re D‖_(k) / ‖E‖_(k) exceeds (p + r)/(p - r). Ky Fan dominance gives c ‖E‖ <= ‖Re D‖, and the first inequality is strict because ‖E‖ > 0.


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
