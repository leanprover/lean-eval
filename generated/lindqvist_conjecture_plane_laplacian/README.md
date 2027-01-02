# `lindqvist_conjecture_plane_laplacian`

Gallo–Moraschi: Lindqvist's conjecture for the first Dirichlet Laplacian eigenfunction in the plane

- Problem ID: `lindqvist_conjecture_plane_laplacian`
- Group: `formalization-evaluation`
- Status: `draft`
- Visible: yes
- Statement Revision: 1
- Tags: none
- Submitter: AIandLabor
- Notes: The paper proves the theorem for every p > 1; this problem is the Laplacian case p = 2. The first eigenfunction is encoded classically: u is C² on Ω, continuous on the closure, positive on Ω, zero on the frontier, and -Δu = λu on Ω for some λ > 0. On a bounded convex Ω these are exactly the positive multiples of the first Dirichlet eigenfunction: such a u lies in H¹₀(Ω) (test the equation with (u - ε)₊), so λ = λ₁ by orthogonality to the positive ground state, and λ₁ is simple. Conversely the ground state is continuous up to the boundary because convex domains satisfy an exterior cone condition. The paper's normalisation max u = 1 is dropped, since α₂ is invariant under positive rescaling of u. The exponent uses Real.sSup, which is 0 on the empty set (the paper's convention for sup ∅). The set is always bounded above: at a point with ∇u ≠ 0, concavity of u^α and the equation give α ≤ 1 + λu²/|∇u|², so the unbounded-set junk value of Real.sSup never arises. The Laplacian is the sum of the two pure second partials via iteratedFDeriv, which agrees with Mathlib's InnerProductSpace.laplacian at points of the open set Ω. For reference, α₂ of a disk is about 0.9458.

- Source: Marco Gallo and Riccardo Moraschi, Lindqvist's conjecture for the first eigenfunction in the plane, arXiv:2612.50898v1 (31 December 2026), Theorem 1.1 (p = 2 case). The question of whether the ball maximizes the power-concavity exponent of the first Dirichlet eigenfunction is due to P. Lindqvist, A note on the nonlinear Rayleigh quotient, in: Analysis, Algebra, and Computers in Mathematical Research, Lecture Notes in Pure and Applied Mathematics 156, Marcel Dekker, 1994, 223-231.
- Informal solution: Gallo and Moraschi (arXiv:2612.50898v1, Theorem 1.1 with p = 2). α₂ is invariant under translations, dilations and positive rescaling of u, so assume B is centred at 0 and λ₁(B) = λ₁(Ω). Step 1 (Proposition 2.1): w = -log u is strictly convex by the Brascamp-Lieb log-concavity theorem, has positive definite Hessian by a constant rank argument, tends to +∞ at ∂Ω, and solves Δw = λ₁ + |∇w|². Since D²(u^α) ≤ 0 is equivalent to D²w ≥ α ∇w ⊗ ∇w, Proposition 2.2 gives α₂(Ω) = 1 / sup ∇wᵀ(D²w)⁻¹∇w over x ≠ x_c, with 1/∞ = 0. Step 2 (Lemma 3.1): ∇w is a bijection from Ω onto ℝ², and the Legendre transform v = w* is analytic on ℝ² with ∇v = (∇w)⁻¹, D²v = (D²w ∘ ∇v)⁻¹ and tr((D²v)⁻¹) = |ξ|² + λ₁. Hence α₂(Ω) = 1 / sup over ξ ≠ 0 of |ξ|² v_ρρ(ξ), where v_ρρ is the second derivative in the radial direction (formula (3.4)). Step 3 (Proposition 2.3): for the disk, with W = -log U radial, α₂(B) = min over 0 < r < R of W''(r)/W'(r)², a number in (0, 1) attained at some r*. Since the transform V of W is radial, |ξ|² V_ρρ(ξ) = 1/α₂(B) on the whole circle |ξ| = W'(r*). Step 4 (Lemma 3.2 and Theorem 3.3): for two domains with the same first eigenvalue, z = v₁ - v₂ solves tr(A D²z) = 0 with A = ∫₀¹ M_τ⁻² dτ uniformly elliptic, where M_τ = (1 - τ)D²v₂ + τD²v₁. Put h = ξ·∇z - z, so ∇h = D²z ξ and h_ρ = ρ z_ρρ. In dimension two the trace condition gives |ξ| ‖D²z‖ ≤ C|∇h| locally (Lemma 2.4), so h solves a linear elliptic equation with locally bounded drift. If z_ρρ ≤ 0 on a circle ∂B_R, the strong maximum principle and Hopf's lemma force h to be constant on B_R, so D²z = 0 there, z is affine by analyticity, and Ω₁ = Ω₂ + c because ∇vᵢ(ℝ²) = Ωᵢ. So unless the domains are translates, z_ρρ takes both signs on every circle. Step 5: if Ω is not a disk it is not a translate of B, so there is ξ* with |ξ*| = W'(r*) and v_ρρ(ξ*) > V_ρρ(ξ*). Then α₂(Ω) ≤ 1/(|ξ*|² v_ρρ(ξ*)) < 1/(|ξ*|² V_ρρ(ξ*)) = α₂(B). If Ω is a disk, α₂(Ω) = α₂(B) by similarity invariance.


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
