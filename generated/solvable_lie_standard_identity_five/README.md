# `solvable_lie_standard_identity_five`

Ismailov–Mashurov: nilpotency class of L'' for solvable Lie algebras satisfying the standard identity of degree 5

- Problem ID: `solvable_lie_standard_identity_five`
- Group: `formalization-evaluation`
- Status: `draft`
- Visible: yes
- Statement Revision: 1
- Tags: none
- Submitter: AIandLabor
- Notes: Uses Mathlib's LieAlgebra.derivedSeries (where derivedSeries F L 0 = ⊤ and derivedSeries F L 2 = L'') and LieModule.lowerCentralSeries (where lowerCentralSeries F M M 0 = ⊤ = γ_1(M) and lowerCentralSeries F M M c = ⊥ means γ_{c+1}(M) = 0, i.e. nilpotency class at most c). For d = 3, the bound is 3 * 2^0 - 2 = 1, asserting [L'', L''] = 0.
- Source: Nurlan Ismailov and Farukh Mashurov, Solvable Lie algebras satisfying the standard identity of degree five, arXiv:2612.48930v1 (30 December 2026), Theorem 1. Proves that if a solvable Lie algebra L over a field of characteristic zero satisfies the standard Lie identity of degree five and L^(d) = 0 for d >= 3, then L'' is nilpotent of class at most 3 * 2^(d - 3) - 2, settling the conjecture of Tulenbaev, Umirbaev, and Zhelyabin (J. Algebra Appl. 2023, Conjecture 3) for the variety of the Witt algebra W_1, which satisfies the identity by Razmyslov. The proof rests on Razmyslov's operator identities (Math. USSR-Izv. 1986, Proposition 4.1). The bound is sharp for d = 3 (Mishchenko's example) and d = 4 (Example 3.1).
- Informal solution: Ismailov and Mashurov (arXiv:2612.48930v1, Theorem 1) work with the Razmyslov operators T(x, y, z) = ad[x, y] ad z + ad[y, z] ad x + ad[z, x] ad y in End_F(L), so T(x, y, z)u = [[x, y], [z, u]] + [[y, z], [x, u]] + [[z, x], [y, u]], and let R be the associative subalgebra they generate (without identity). Lemma 2.1: L'' = RL for every Lie algebra L, since RL <= L'' and 2[[x, y], [z, u]] = T(x, y, z)u - T(x, y, u)z. Razmyslov (Simple Lie algebras satisfying the standard Lie identity of degree 5, Proposition 4.1) showed that the standard identity implies TS = ST and [ad x, T]y = [ad y, T]x for generators T, S of R. Lemma 2.2 extends this: R is commutative, [ad x, R] <= R, and [ad x, A]y = [ad y, A]x for all A in R. Lemma 2.3 then gives [Ax, Ay] = A^2[x, y], so [AU, AU] = A^2[U, U] for any subspace U, and [I, L''] <= RI for any ideal I. Iterating the latter (Corollary 2.4) gives γ_n(L'') <= R^n L for all n >= 1. If d = 3, then [L'', L''] = L^(3) = 0, so L'' is abelian (class at most 1). Let d >= 4 and fix A in R. Since AL <= L'', we get A^2 L' = [AL, AL] <= [L'', L''] = L^(3). If A^m L' <= L^(k) with k >= 3, then A^(2m) L'' = [A^m L', A^m L'] <= L^(k+1), and A^(2m+1) L = A^(2m)(AL) <= A^(2m) L'' <= L^(k+1). So with m_3 = 2 and m_(k+1) = 2 m_k + 1 one has A^(m_k) L' <= L^(k) for k >= 3 and A^(m_k) L <= L^(k) for k >= 4. (The inclusion A^2 L <= L^(3) is not claimed and can fail.) Since m_k + 1 doubles at each step, m_d = 3 * 2^(d-3) - 1, and A^(m_d) L <= L^(d) = 0 for every A in R. Put m = m_d and take A_1, ..., A_m in R. Because F is infinite, the coefficient of t_1 ... t_m in (t_1 A_1 + ... + t_m A_m)^m = 0 vanishes; by commutativity of R this coefficient is m! A_1 ... A_m, and m! is invertible in characteristic zero, so R^m = 0. Hence γ_m(L'') <= R^m L = 0, and L'' has nilpotency class at most m - 1 = 3 * 2^(d-3) - 2. The bound is sharp for d = 3 (Mishchenko's solvable algebra in var(W_1) with nonzero abelian M'') and for d = 4 (Example 3.1, the 14-dimensional quotient tF[t]∂_t / t^15 F[t]∂_t, where L'' has class exactly 4).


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
