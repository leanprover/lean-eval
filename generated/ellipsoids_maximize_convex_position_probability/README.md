# `ellipsoids_maximize_convex_position_probability`

Irlbeck–Kabluchko: ellipsoids uniquely maximize the probability of convex position

- Problem ID: `ellipsoids_maximize_convex_position_probability`
- Group: `formalization-evaluation`
- Status: `draft`
- Visible: yes
- Statement Revision: 1
- Tags: none
- Submitter: AIandLabor
- Notes: Uses EuclideanSpace ℝ (Fin d) with Lebesgue measure MeasureTheory.volume and product measure MeasureTheory.Measure.pi. Since K is a convex body (compact with nonempty interior), 0 < volume K < ∞, so dividing the product measure of {(x_1, ..., x_n) ∈ K^n : InConvexPosition x} by (volume K).toReal ^ n gives the exact probability p_n(K). The range n ≤ d + 1 is excluded because there p_n(K) = 1 for every K (the points are almost surely affinely independent), so the equality characterization would fail. For d = 1 every convex body is an interval, hence an ellipsoid, so that case is trivial and is excluded as in the paper. The case n = d + 2 is due to Groemer (Pacific J. Math. 45 (1973), Corollary 2), and d = 2, n = 5 is due to Marckert and Rahmani (Mathematika 67 (2021)); the new content is n ≥ d + 3.
- Source: Matthias Irlbeck and Zakhar Kabluchko, Ellipsoids maximize the probability of convex position, arXiv:2612.50847v1 (31 December 2026), Theorem 1. For every d ≥ 2 and n ≥ d + 2, the ellipsoids are exactly the maximizers of the probability p_n(K) that n independent uniform random points in a convex body K ⊆ ℝ^d are in convex position. This extends Blaschke's theorem (1917) for Sylvester's four-point problem (d = 2, n = 4) and Groemer's theorem (1973) for n = d + 2, and settles the upper bound p_n(K) ≤ p_n(B^2) in Valtr's planar question for every n ≥ 4.
- Informal solution: Irlbeck and Kabluchko (arXiv:2612.50847v1) deduce Theorem 1 from Proposition 2: for every unit vector e, p_n(K) ≤ p_n(S_e K), where S_e is Steiner symmetrization, with equality if and only if the midpoints of the chords of K parallel to e lie in a common affine hyperplane (then a shear (x, y) ↦ (x, y - h(x)) maps K onto S_e K). Write the chord of K above x ∈ D = int πK (π the projection onto e^⊥) as [c(x) - w(x), c(x) + w(x)], and for -1 ≤ t ≤ 1 let K_t be the convex body with chords [t c(x) - w(x), t c(x) + w(x)], so K_1 = K, K_0 = S_e K, K_{-1} is the reflection of K in e^⊥, and all K_t have volume V = |K|. The projections of n uniform points in K_t have density ∏ 2w(x_j)/V, independent of t, so p_n(K_t) = V^{-n} ∫_{D^n} W(t; x_1, ..., x_n) dx, where W(t) is the volume of height vectors y for which the points (x_j, y_j) lie in int K_t and are in convex position. Fix distinct projections and let I be the indices with x_i not a vertex of conv{x_j}; for i ∈ I the point (x_i, y_i) is a vertex exactly when y_i lies strictly above (+) or strictly below (-) the section over x_i of the hull of the other points. So W(t) = ∑_σ |C_σ(t)| over σ ∈ {+, -}^I, where each C_σ(t) is open and convex and (1 - λ)C_σ(t) + λC_σ(u) ⊆ C_σ((1 - λ)t + λu) (Lemma 9). Deleting a point i ∈ I and reinserting it just above or just below the hull of the others shows that flipping σ_i does not change the projection of C_σ(t) that forgets coordinate i (Lemma 10). Under this condition, induction on |I| using Brunn-Minkowski and |A + [0, r]e_i| = |A| + r|π_i A| proves that (∑_σ |(1 - h)A_σ + hB_σ|)^{1/n} is concave in h (Lemma 11). Hence W(t)^{1/n} is concave on [-1, 1]; it is even by reflection, so W(1) ≤ W(0) (Lemma 8), and integrating gives p_n(K) ≤ p_n(S_e K). For strictness when c is not affine: at n = d + 2, 1 - p_{d+2}(K_t) = ((d + 2)/V) E|Δ(t)|, where Δ(t) is the signed volume of the simplex on d + 1 points moved with their chords, which is affine in t; the triangle inequality 2|Δ(0)| ≤ |Δ(-1)| + |Δ(1)| is strict with positive probability, because a simplex on affinely independent chord midpoints changes orientation (Lemma 7, following Groemer). Lemma 12 lifts strictness from n - 1 to n points: if omitting point i gives U(1/2) < U(0), then W(1) < W(0), by applying Lemma 11 to C_σ(0) + [0, s]e_i and C_σ(1) and letting s → 0; the induction hypothesis applied to K_{1/2} gives a set of projection tuples of positive measure on which U(1/2) < U(0). Finally, normalize 0 ∈ int K and |K| = |B^d|. Finitely many Steiner symmetrizations give bodies H_j converging in Hausdorff distance to a unit ball z + B^d, and p_n(H_j) → p_n(B^d), so p_n(K) ≤ p_n(B^d). If equality holds, every symmetrization step is an equality case, so H_j = A_j K + b_j with A_j nonsingular; the A_j and b_j are bounded, a subsequence converges, and the limit gives AK + b = z + B^d with A nonsingular, so K is an ellipsoid (Groemer's argument). Conversely, p_n is invariant under nonsingular affine maps, so every ellipsoid attains p_n(B^d).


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
