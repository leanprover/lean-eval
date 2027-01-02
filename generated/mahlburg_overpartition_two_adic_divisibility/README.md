# `mahlburg_overpartition_two_adic_divisibility`

Kim: Mahlburg's conjecture on 2-adic divisibility of overpartitions

- Problem ID: `mahlburg_overpartition_two_adic_divisibility`
- Group: `formalization-evaluation`
- Status: `draft`
- Visible: yes
- Statement Revision: 1
- Tags: none
- Submitter: AIandLabor
- Notes: overpartitionCount n is defined via Mathlib's Nat.Partition n as ∑ p : Nat.Partition n, 2 ^ p.parts.toFinset.card, matching p̄(n) = ∑_{λ ⊢ n} 2^{d(λ)} (e.g., 1, 2, 4, 8, 14 for n = 0, 1, 2, 3, 4). The theorem states the natural density limit lim_{X → ∞} #{1 ≤ n ≤ X : 2^ℓ ∣ p̄(n)} / X = 1, equivalently that the n ≤ X with 2^ℓ ∤ p̄(n) number o(X). The cases ℓ = 1 (p̄(n) is even for n ≥ 1) and ℓ = 2 (p̄(n) ≡ 2 mod 4 exactly when n is a square) are elementary; the content is in the uniformity over all ℓ.
- Source: Byungchan Kim, 2-adic divisibility of half-integral weight modular forms and Mahlburg's conjecture, arXiv:2612.38939v1 (23 December 2026), Corollary 1.2. Proves Karl Mahlburg's conjecture (Discrete Math. 286 (2004) 263–267, where the case 2^6 = 64 is proved) that for every positive integer ℓ, almost all values of the overpartition function p̄(n) are divisible by 2^ℓ. The cases 128 and 256 were proved earlier by B. Kim (Integers 8 (2008) #A38) and X. Xiong (Ramanujan J. 42 (2017) 429–442).
- Informal solution: Kim (arXiv:2612.38939v1) first proves Theorem 1.1: for k ≥ 0, 4 | N, ψ an even real character mod N, ℓ ≥ 1 and 0 < ε < 1, there are an odd squarefree D coprime to N and a set R of nonzero residues mod D^2 with |R|/D^2 > 1 - ε such that 2^ℓ | b_g(n) whenever n mod D^2 ∈ R, simultaneously for every g = ∑ b_g(n) q^n in L = M_{k+1/2}(Γ₀(N), ψ) ∩ Z[[q]]. Counting the D^2 - |R| excluded classes bounds the exceptions up to X by εX + D^2, and letting ε → 0 shows they number o(X) (1.4). Input (Serre, Theorem 2.4): for an integral-weight lattice M_K(Γ₀(L), χ) ∩ Z[[q]] and s ≥ 1, a positive proportion of primes p ≡ -1 (mod 2^s L) satisfy T_p f ≡ 0 (mod 2^s) for every f in the lattice, and then a_f(n) ≡ 0 (mod 2^s) whenever p ∥ n. Since ∑ 1/p over these primes diverges, finitely many of them, with product Q, give a set E = {n : p ∥ n for some such p}, periodic mod Q^2, not containing 0, of density > 1 - η (Lemma 2.5). Induction on j, with B_0 = Z≥0 and D_0 = 1: given B_j periodic mod D_j^2 with 2^j | b_g(n) on B_j for all g ∈ L, put H(g) = g(z) θ(D_j^2 z). Every shift n - D_j^2 u^2 stays in the class of n and enters with a factor 2, so [q^n] H(g) ≡ b_g(n) (mod 2^{j+1}) on B_j (Lemma 3.2). The square dilation keeps the theta multiplier, so H(g) lies in the single integral-weight lattice M_{k+1}(Γ₀(N D_j^2), ψ χ_{-4}^{k+1}) ∩ Z[[q]] (Lemma 3.1). Lemma 2.5 with s = j + 1 and η = ε/ℓ gives E_{j+1} and Q_{j+1} coprime to 2N D_j; set B_{j+1} = B_j ∩ E_{j+1} and D_{j+1} = D_j Q_{j+1}. After ℓ steps, B_ℓ has density > 1 - ε. For overpartitions, Gauss's identity gives ∑ (-1)^n p̄(n) q^n = Θ(q)^{-1} with Θ = ∑_{u ∈ Z} q^{u^2}. Since Θ ≡ 1 (mod 2), induction gives Θ^{2^j} ≡ 1 (mod 2^{j+1}), hence Θ^a ≡ Θ^b (mod 2^ℓ) whenever a ≡ b (mod 2^{ℓ-1}) (Lemma 4.1). For ℓ = 1 the claim holds because p̄(n) is even for n ≥ 1. For ℓ ≥ 2 take d = 2^{ℓ-1} - 1, so p̄(n) ≡ (-1)^n r_d(n) (mod 2^ℓ), where Θ^d = ∑ r_d(n) q^n. As d is odd, θ^d ∈ M_{d/2}(Γ₀(4)) ∩ Z[[q]], and Theorem 1.1 with k = (d - 1)/2, N = 4 and trivial character gives 2^ℓ | r_d(n) for almost all n, which is Corollary 1.2.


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
