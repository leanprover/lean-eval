# `bhatia_kittaneh_fractional_commutator`

Lazarević: Bhatia–Kittaneh weak-majorization commutator inequality for fractional powers

- Problem ID: `bhatia_kittaneh_fractional_commutator`
- Group: `formalization-evaluation`
- Status: `draft`
- Visible: yes
- Statement Revision: 1
- Tags: none
- Submitter: AIandLabor
- Notes: Fractional powers A^r and B^r of positive operators 0 ≤ A, 0 ≤ B on a separable complex Hilbert space H are defined via Mathlib's continuous functional calculus cfc (fun t : ℝ => t ^ r). Approximation numbers s_j(T) = inf { ‖T - F‖ : rank(F) < j } use Module.rank ℂ (LinearMap.range F.toLinearMap) < (j : Cardinal) so infinite-rank operators are automatically excluded. When X = 0, both sides equal 0 since 1 - r > 0. The Lean form is (1.5) unfolded: s_j(|T|) = s_j(T) on the left, and s_j(‖X‖^{1-r}|Z|^r) = ‖X‖^{1-r} s_j(Z)^r on the right (paper, (2.3) and (2.5)). The case m = 1 is the operator-norm inequality ‖A^r X - X B^r‖ ≤ ‖X‖^{1-r} ‖AX - XB‖^r, due to Colbrook; the partial sums for m ≥ 2 are the new content.
- Source: Milan Lazarević, Weak majorization and sharp commutator inequalities for powers of positive operators, arXiv:2612.47149v1 (29 December 2026), Theorem 1.1, eq. (1.5). Proves the 1997 conjecture of R. Bhatia and F. Kittaneh (SIAM J. Matrix Anal. Appl. 18 (1997), 258–263) for fractional powers 0 < r < 1 and all unitarily invariant norms.
- Informal solution: Lazarević (arXiv:2612.47149v1, Theorem 1.1) proves |A^r X - X B^r| ≺_w ‖X‖((aI + |AX - XB|/‖X‖)^r - a^r I) for A, B ≥ aI, a ≥ 0, X ≠ 0, 0 < r < 1; a = 0 gives eq. (1.5), and X = 0 is trivial. Write ‖T‖_(m) = ∑_{j=1}^m s_j(T) for the Ky Fan m-norm. Matrix case: let M ≥ 0 and K* = -K with ‖K‖ ≤ 1 be n×n, and H = MK - KM (self-adjoint). Lemma 3.1 extends Colbrook's eigenvector estimate: for orthonormal eigenvectors e_i of H with |λ_i| = s_i(H) and weights b_1 ≥ ... ≥ b_m ≥ 0, ∑ b_i s_i(H) ≤ 2 ∑ b_i ⟨e_i, M e_i⟩. Put M_t = M(I + tM)^{-1} and H_t = M_t K - K M_t, so H_t' = -M_t H_t - H_t M_t. With F(t) = ∑_{i≤m} log(1 + (τ - t) s_i(H_t)), Lemma 3.1 applied to M_t gives F'(t) ≤ -‖H_t‖_(m) almost everywhere, and integrating from 0 to τ gives ∫_0^τ ‖H_t‖_(m) dt ≤ ∑_{i≤m} log(1 + τ s_i(H)) (Lemma 3.2); since ∫_0^τ M_t dt = log(I + τM), the triangle inequality gives |log(I + τM)K - K log(I + τM)| ≺_w log(I + τ|H|) (Corollary 3.3). The representation x^r = c_r ∫_0^∞ log(1 + τx) τ^{-1-r} dτ, applied through the functional calculus and combined with Corollary 3.3 under the integral (after the shift M = aI + N), gives |M^r K - K M^r| ≺_w (aI + |H|)^r - a^r I for matrices (Lemma 4.1). Lemma 4.2 extends this to bounded M ≥ aI and K on a separable H: for M with finite spectrum, compress to spans of finitely many eigenvectors and use weak-operator lower semicontinuity of Ky Fan norms; general M is a norm limit of finite-spectrum operators, and approximation numbers are norm-continuous. Finally, on H ⊕ H take M = diag(A, B) and K = [[0, X], [-X*, 0]]; then MK - KM and M^r K - K M^r are the self-adjoint off-diagonal matrices built from Z = AX - XB and Y = A^r X - X B^r, whose approximation numbers are those of Z and Y, each repeated twice. Applying the bounded-operator inequality to M and K/‖X‖ and halving gives (1.4). No compactness of AX - XB is needed, and A = bP, B = 0, X = P (P a rank-one projection) shows the constant 1 is optimal.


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
