# `cyclotomic_zp_class_number_one`

Ueki: class number one for eleven layers of cyclotomic Z_p-extensions of Q

- Problem ID: `cyclotomic_zp_class_number_one`
- Group: `formalization-evaluation`
- Status: `draft`
- Visible: yes
- Statement Revision: 1
- Tags: none
- Submitter: AIandLabor
- Notes: For an odd prime p and n >= 1, Gal(Q(zeta_{p^{n+1}})/Q) is cyclic of order (p - 1) p^n and therefore has a unique subgroup H of order p - 1; its fixed field k_{p^n} is uniquely characterized among IntermediateField Q (CyclotomicField (p^(n+1)) Q) by Module.finrank Q K = p^n. Uses Mathlib's CyclotomicField, IntermediateField, and NumberField.classNumber directly. The hypothesis hp is implied by hpn. Earlier unconditional cases, not included here, are p^n <= 19 and p^n in {5^2, 3^3, 2^5, 2^6, 2^7, 23} (Minkowski bound, Cohn, Bauer, Masley, van der Linden, Miller, Grantham-Smith, Chakkour-Kim; see Section 1.2 of the paper). The paper's method also reproves p^n = 23. Related partial results: Fukuda-Komatsu show no prime below 10^9 divides h(k_{2^n}); Morisawa and Fukuda-Komatsu-Morisawa exclude small primes from h(k_{3^n}); Ichimura-Nakajima show h(k_{p^n}) is odd for odd p < 500.
- Source: Jun Ueki, Class number one for some layers of cyclotomic Z_p-extensions of Q, arXiv:2612.51026v1 (31 December 2026), Theorem 1.1. Proves unconditionally (without GRH) that the n-th layer k_{p^n} of the cyclotomic Z_p-extension of Q has class number 1 for all p^n in {29, 31, 37, 41, 43, 47, 7^2, 53, 59, 3^4, 5^3}, new cases of the Weber-Coates class number problem (Weber 1886 for p = 2, asked for every p by Coates 2012). The cases 29, 31 (Miller 2015) and 3^4 (van der Linden 1982) were previously known only under GRH; the other eight were not known even under GRH.
- Informal solution: Ueki (arXiv:2612.51026v1, Sections 2-7) proves h(k_{p^n}) = 1 without GRH for each p^n ∈ {29, 31, 37, 41, 43, 47, 7^2, 53, 59, 3^4, 5^3}. Here k_{p^n} is the fixed field in Q(ζ_{p^{n+1}}) of the subgroup H of order p - 1 of (Z/p^{n+1})^×; it is totally real, cyclic of degree p^n over Q, ramified only at p (totally), its only roots of unity are ±1, and its different is principal (Lemma 2.1). A prime q ≠ p splits completely iff q^{p-1} ≡ 1 mod p^{n+1}, and q is called settled if every prime of k_{p^n} above q is principal.
0. Preliminaries (Section 3). (i) p ∤ h(k_{p^n}) (Iwasawa 1956). (ii) Every proper subfield is Q or one of k_3, k_9, k_27, k_5, k_25, k_7, all of class number 1 (van der Linden 1982 for k_3, k_9, k_27, k_5, k_7, whose conductors are prime powers q with φ(q) ≤ 66; for k_25, Miller's h(Q(ζ_125)^+) = 1 and surjectivity of the norm in the ramified quadratic extension Q(ζ_125)^+/k_25). (iii) Hence if ℓ | h then ℓ ≠ p and ℓ^f | h, where f is the order of ℓ mod p^n (Masley's rank corollary, also van der Linden; the ℓ-part of the class group is a module over Z_ℓ[x]/(Φ_{p^n}(x))). (iv) Primes q ≠ p that do not split completely are settled, since their primes are extended from the class-number-one decomposition field.
1. Principal prime ideals (Section 4). Take elements α = c + Σ_i a_i η_i with small integer coefficients, where η_i = Σ_{a ∈ H} ζ_{p^{n+1}}^{g^i a} are Gaussian periods, and factor the exact norms N(α) = Π_j (c + Σ_i a_i η_{i+j}). For 29, 7^2 and 3^4 (Section 4.1), each split prime q below a bound (4 · 10^9, 2.2 · 10^7, 3 · 10^10) is settled by a relation: an α with q || N(α) whose other split prime factors are smaller and already settled, so the ideal class of the prime above q is trivial; for 7^2 the prime 19 is first settled by a Hermite normal form computation. For the other eight fields (Section 4.2), the class group is a module over A = Z[x]/(Φ_{p^n}(x)) ≅ Z[ζ_{p^n}], with x acting as σ^{-1} (the norm to k_{p^{n-1}} kills it because h(k_{p^{n-1}}) = 1). The factorizations of many admissible α give vectors in A^T for a set T of split primes; after eliminating unit pivots, norms of t × t determinants, computed by CRT, show the submodule they generate has index 1 (or dividing 31 for p^n = 31). Since p ∤ h, every prime in T is settled (Proposition 4.8, Theorem 4.11).
2. Upper bound (Section 5). For 29, 7^2, 3^4, Miller's inequality (Miller 2014, Lemma 5.1, an explicit-formula bound for totally real fields using split primes that factor into principal primes) gives h < 42.79, 152.07, 99.88. For the other eight fields, Friedman's identity ψ(1)R(L) = 4 Σ_a g_d^ψ(N(a)^2/D) over nonzero principal ideals a (Friedman 1989; ψ = 1 as used by Grantham and Smith for 31, 37, 41, 43, 47, and an optimized polynomial ψ for 53, 59, 5^3) is truncated to ideals built from the principal primes of Step 1, with the tail bounded explicitly, giving a lower bound for the regulator R. Combined with the analytic class number formula for hR, this gives h < B with B between 444.92 (p^n = 31) and 7.68 · 10^10 (p^n = 59). All bounds are certified with Arb ball arithmetic.
3. Excluding primes (Sections 6 and 7). Suppose ℓ | h; by Step 0, ℓ ≠ p and ℓ^f ≤ h < B. For 29, 7^2, 3^4, B is below the least prime ≡ 1 mod p^n, so f ≥ 2, and the few ℓ with ℓ^2 < B all have ℓ^f > B, a contradiction. For the other eight fields, the cyclotomic units generated by -1 and the conjugates of η = τ(π)/π (with π the norm of 1 - ζ_{p^{n+1}}) have index 2^{p^n - 1} h in the full unit group (Lemma 6.1). If ℓ | h, some component of η for an irreducible factor of Φ_{p^n} mod ℓ is an ℓ-th power, so for a prime R ≡ 1 mod 2ℓp^{n+1} the discrete logarithms d_j of τ^j(η) mod a prime above R give a polynomial Σ_j d_j X^j sharing a root with Φ_{p^n} in F_ℓ[X] (Lemma 6.2). A computer checks coprimality for every odd ℓ with ℓ^f < B (up to about 7.9 · 10^7 primes ℓ for p^n = 53). The remaining ℓ = 2 has 2^f > B except for p^n = 31, 43, where h is odd by Ichimura and Nakajima (the 2-part of the class group of the cyclotomic Z_p-extension is trivial for odd p < 500). Hence h(k_{p^n}) = 1.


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
