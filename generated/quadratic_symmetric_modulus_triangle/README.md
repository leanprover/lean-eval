# `quadratic_symmetric_modulus_triangle`

Aouichaoui–Bourin: sharp triangle inequality for the quadratic symmetric modulus

- Problem ID: `quadratic_symmetric_modulus_triangle`
- Group: `formalization-evaluation`
- Status: `draft`
- Visible: yes
- Statement Revision: 1
- Tags: none
- Submitter: AIandLabor
- Notes: qsymInner X is (Xᴴ * X + X * Xᴴ) / 2, written as Yᴴ * Y + Y * Yᴴ with Y = (√2)⁻¹ • X so that positive semidefiniteness is immediate, and qsym X = cfc Real.sqrt (qsymInner X) is its positive semidefinite square root, i.e. |X|_qsym = √((|X|² + |X*|²)/2). Since qsymInner X is Hermitian, the continuous functional calculus applies and no junk value arises; on positive semidefinite matrices cfc Real.sqrt agrees with CFC.sqrt. IsSymmetricNorm N says that N is a norm on M_d(ℂ) (nonnegative, definite, absolutely homogeneous over ℂ, subadditive) with N(U X V) = N(X) for all unitaries U and V, which is the paper's notion of a symmetric (unitarily invariant) norm. The cases d = 0, m = 0 and m = 1 are trivial. The constant 2^(1/4) cannot be lowered: Proposition 4.3 gives A_1, A_2 ∈ M_4(ℂ) with equality for the operator norm, and zero padding extends this to all d ≥ 4 and m ≥ 2. For the trace norm and the Hilbert–Schmidt norm the inequality holds with constant 1 (Corollary 1.3 and Theorem 2.1), and the best operator-norm constants for d = 2 and d = 3 are left open in the paper (Question 4.4). The operator-order refinement of Theorem 4.1 (Theorem 5.4) and the extension to operators on infinite-dimensional Hilbert spaces (Section 5) are not part of this problem.

- Source: Mohamed Amine Aouichaoui and Jean-Christophe Bourin, Inequalities for the quadratic symmetric modulus and positive linear maps, arXiv:2612.47883v1 (30 December 2026), Theorem 4.2.
- Informal solution: Aouichaoui and Bourin (arXiv:2612.47883v1, Sections 3 and 4). Write h(A) = Re A, k(A) = Im A and q(A) = |A|_qsym, so q(A)² = h(A)² + k(A)², and for a positive semidefinite X let X^{-1/2} be the inverse of X^{1/2} on the range of X, extended by 0 on the kernel of X. Since h(A)² ≤ q(A)² and k(A)² ≤ q(A)², the matrices h(A) and k(A) vanish on the kernel of q(A) and commute with its support projection. Let S = A_1 + ... + A_m and T = q(A_1) + ... + q(A_m). Step 1 (Lemma 3.1 and Remark 3.2): let V* = [q(A_1)^{1/2} ... q(A_m)^{1/2}], a d × md matrix, so V*V = T. Let H and K be the block diagonal Hermitian matrices on ℂ^{md} with diagonal blocks q(A_j)^{-1/2} h(A_j) q(A_j)^{-1/2} and q(A_j)^{-1/2} k(A_j) q(A_j)^{-1/2}. Then V*HV = h(S) and V*KV = k(S), so with the positive linear map Ψ(X) = HXH + KXK on M_{md} one gets q(S)² = h(S)² + k(S)² = V*Ψ(VV*)V, that is q(S) = |Ψ(VV*)^{1/2} V|. Moreover Ψ(Z) = Z for Z = q(A_1) ⊕ ... ⊕ q(A_m), and the range of Ψ(I) = H² + K² lies in the range of Z. Step 2 (Lemma 3.4): Ψ is self-adjoint for the Hilbert–Schmidt inner product, and ‖Ψ‖_{2→2} ≤ 1. Indeed, for the support projection P of Z one has H = PHP and K = PKP, so Ψ maps into PM_{md}P and kills its Hilbert–Schmidt orthogonal complement; hence one may work on the corner PM_{md}P, where Z is invertible (if P = 0 there is nothing to prove). The conjugated map Ψ̃(X) = Z^{-1/2} Ψ(Z^{1/2} X Z^{1/2}) Z^{-1/2} is positive with Ψ̃(I) ≤ I, so ‖Ψ̃‖_{∞→∞} = ‖Ψ̃(I)‖_∞ ≤ 1 by the Russo–Dye theorem. Hence the spectrum of Ψ̃, and of the similar map Ψ, lies in the closed unit disc, and the norm of the self-adjoint operator Ψ equals its spectral radius. Step 3 (Lemmas 3.6 and 3.7): ‖Ψ‖_{∞→∞} = ‖Ψ(I)‖_∞ = ⟨v, Ψ(I) v⟩ for some unit vector v, and this equals Tr Ψ(vv*) = ‖Ψ(vv*)‖_1. Since Ψ(vv*) = |Hv⟩⟨Hv| + |Kv⟩⟨Kv| has rank at most 2, this is at most √2 ‖Ψ(vv*)‖_2 ≤ √2 ‖vv*‖_2 = √2 by Step 2. By self-adjointness and trace duality also ‖Ψ‖_{1→1} ≤ √2. Step 4 (Lemma 3.8): for the Ky Fan norm ‖X‖_(ℓ), the sum of the ℓ largest singular values, take a singular value decomposition X = U diag(s_1, ..., s_n) V* and let Y and W have the same singular vectors and singular values (s_j - s_ℓ)_+ and min(s_j, s_ℓ) respectively, so that X = Y + W and ‖Y‖_1 + ℓ‖W‖_∞ = ‖X‖_(ℓ). Then ‖Ψ(X)‖_(ℓ) ≤ ‖Ψ(Y)‖_1 + ℓ‖Ψ(W)‖_∞ ≤ √2 ‖X‖_(ℓ). Step 5 (Theorem 4.2): by Horn's inequality the singular values of Ψ(VV*)^{1/2} V are weakly majorized by the products s_j(Ψ(VV*))^{1/2} s_j(V*V)^{1/2}, so by the Cauchy–Schwarz inequality ‖q(S)‖_(ℓ) ≤ ‖Ψ(VV*)‖_(ℓ)^{1/2} ‖V*V‖_(ℓ)^{1/2} for 1 ≤ ℓ ≤ d. By Step 4, and since VV* and V*V have the same nonzero eigenvalues, ‖Ψ(VV*)‖_(ℓ) ≤ √2 ‖VV*‖_(ℓ) = √2 ‖T‖_(ℓ). Hence ‖q(S)‖_(ℓ) ≤ 2^{1/4} ‖T‖_(ℓ) for every ℓ, and the Fan dominance principle (Bhatia, Matrix Analysis, Theorem IV.2.2) gives N(q(S)) ≤ 2^{1/4} N(T) for every unitarily invariant norm N on M_d(ℂ). Alternatively (Theorems 5.4 and 5.7), replacing q(A_j) by the invertible Q_j = (q(A_j)² + ε² I)^{1/2}, so that ‖Q_j - q(A_j)‖_∞ ≤ ε, avoids generalized inverses: the same construction gives q(S)² = V*Ψ(VV*)V with V*V = ∑ Q_j and Ψ(Z) ≤ Z for Z = Q_1 ⊕ ... ⊕ Q_m. Writing q(S) = J*G with G = Ψ(VV*)^{1/2} V and J its polar factor, and bounding |Tr C q(S)| over contractions C of rank at most ℓ by the Hilbert–Schmidt Cauchy–Schwarz inequality after compressing to a rank-ℓ projection, avoids Horn's inequality. This gives ‖q(S)‖_(ℓ) ≤ 2^{1/4} ‖∑ Q_j‖_(ℓ), and letting ε → 0 gives the same Ky Fan bounds.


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
