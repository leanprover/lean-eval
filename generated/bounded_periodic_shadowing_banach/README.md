# `bounded_periodic_shadowing_banach`

Saavedra–Villavicencio: equivalence and spectral characterization of bounded and periodic shadowing

- Problem ID: `bounded_periodic_shadowing_banach`
- Group: `formalization-evaluation`
- Status: `draft`
- Visible: yes
- Statement Revision: 1
- Tags: none
- Submitter: AIandLabor
- Notes: An invertible T ∈ L(X) is modeled as T : X ≃L[ℂ] X; by the bounded inverse theorem this is no restriction. iterOp T n is T^n for n ≥ 0 and (T⁻¹)^(-n) for n < 0. Pseudo-orbits and shadowing are two-sided (indexed by ℤ), with ‖x_{n+1} - T x_n‖ ≤ δ and ‖x_n - T^n y‖ < ε, as in Section 1 of the paper. In periodic shadowing the period of the shadowing point need not equal that of the pseudo-orbit; in strict periodic shadowing a p-periodic pseudo-orbit must be shadowed by y with T^p y = y. In both, δ is chosen before the period. 𝕋 is ‖λ‖ = 1, and semi-regular means closed range with ker S contained in ran S^j for every j ≥ 1. The four-way equivalence is stated as (i) ↔ (ii), (ii) ↔ (iii), (iii) ↔ (iv). Examples: T = cI with |c| ≠ 1 satisfies all four conditions; T = I on a nonzero space and the bilateral shift on ℓ^p(ℤ) satisfy none. Surjectivity and boundedness below of every λI - T (the shadowing property, by Dragičević-Pituk, and uniform expansivity, by Hedlund) each imply (iv).
- Source: Manuel Saavedra and Helmuth Villavicencio, Bounded and periodic shadowing in linear dynamics, arXiv:2612.50553v1 (31 December 2026), Theorem 1.1. Answers whether bounded and periodic shadowing admit a spectral characterization in terms of λI - T on the unit circle, extending the characterizations of shadowing (Pituk; Dragičević and Pituk) and uniform expansivity (Hedlund), and gives an alternative proof of Dragičević's characterization of bounded shadowing (Lee and Morales introduced the bounded shadowing property).
- Informal solution: Saavedra and Villavicencio (arXiv:2612.50553v1, Theorem 1.1) prove (i) ⇒ (iii) ⇒ (ii) ⇒ (iv) ⇒ (i). Write 𝒳 = ℓ^∞(ℤ, X), D_T z = (x_{n+1} - T x_n)_n for the difference operator on 𝒳 and S_λ = λI - T. Step 0 (Lemma 2.1): since the pseudo-orbit and shadowing conditions are homogeneous, rescaling shows that T has bounded shadowing iff dist(z, ker D_T) ≤ C‖D_T z‖ for some C and all z ∈ 𝒳, iff ran D_T is closed (bounded inverse theorem on 𝒳/ker D_T). Similarly strict periodic shadowing holds iff sup_p C_p(T) < ∞, where C_p(T) is the best constant C such that every p-periodic z admits y with T^p y = y and sup_n ‖x_n - T^n y‖ ≤ C‖D_T z‖. A repeatedly used iteration (2.2): if every u has u' with ‖u - u'‖ ≤ a‖Bu‖ and ‖Bu'‖ ≤ ‖Bu‖/2, then dist(u, ker B) ≤ 2a‖Bu‖. (i) ⇒ (iii): for p-periodic z with d = ‖D_T z‖, take y with sup ‖x_n - T^n y‖ ≤ Cd. Every T^{jp} y satisfies the same bound, so the average y_m = (1/m) Σ_{j<m} T^{jp} y does too, and ‖y_m - T^p y_m‖ ≤ 2Cd/m ≤ d/2 for m > 4C. The p-periodic extension z' of y_m, T y_m, ..., T^{p-1} y_m has ‖z - z'‖ ≤ Cd and ‖D_T z'‖ ≤ d/2, so (2.2) on the p-periodic subspace gives C_p(T) ≤ 2C for all p. (iii) ⇒ (ii) is immediate. (ii) ⇒ (iv): for a root of unity ζ and x ∈ X, the periodic sequence (ζ^n x) has error of constant norm ‖S_ζ x‖. Periodic shadowing and rescaling give a periodic y with sup ‖ζ^n x - T^n y‖ ≤ C‖S_ζ x‖, C = 1/δ, and averaging v = (1/q) Σ_{k<q} ζ^{-k} T^k y over a common period q gives v ∈ ker S_ζ with ‖x - v‖ ≤ C‖S_ζ x‖, with C independent of ζ. For λ ∈ 𝕋 and roots of unity ζ_j → λ this gives ‖x - v_j‖ ≤ C(‖S_λ x‖ + |ζ_j - λ| ‖x‖), so every vector of ker S_λ is a limit of eigenvectors for nearby unimodular eigenvalues, and (2.2) gives dist(x, ker S_λ) ≤ 4C‖S_λ x‖, so ran S_λ is closed. Lemma 2.2 then gives semi-regularity: with K the closed span of all unimodular eigenvectors, the approximation property gives S_λ K = K, hence ker S_λ ⊆ K = S_λ^j K (conversely, semi-regularity yields eigenvectors u(μ) = Σ_j (λ - μ)^j u_j for μ near λ). (iv) ⇒ (i): by Lemma 2.2, for every λ ∈ 𝕋, λI - R is surjective for R = T|_K and λI - V is bounded below for the operator V induced by T on X/K. Lemma 2.3 (Hedlund's characterization of uniform expansivity with Dragičević's telescoping estimate, and the Dragičević-Pituk spectral characterization of shadowing as in Messaoudi-Tofanin Neto-Saavedra-Tsokanos, Proposition 4.6) makes D_V bounded below on ℓ^∞(ℤ, X/K) and D_R surjective on ℓ^∞(ℤ, K). With Q: 𝒳 → ℓ^∞(ℤ, X/K) the coordinatewise quotient, Q D_T = D_V Q and D_T(ker Q) = ker Q, so ran D_T = Q^{-1}(ran D_V) is closed, and Step 0 gives bounded shadowing. (The step (ii) ⇒ (iii) also has a direct proof: if y of period q ε-shadows a p-periodic x, so does each T^{jp} y, and their average over 0 ≤ j < q is fixed by T^p and still ε-shadows x.)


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
