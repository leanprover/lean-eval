# `rainbow_common_paths_classification`

Dionigi–Zucal: classification of rainbow-common path graphs

- Problem ID: `rainbow_common_paths_classification`
- Group: `formalization-evaluation`
- Status: `draft`
- Visible: yes
- Statement Revision: 1
- Tags: none
- Submitter: AIandLabor
- Notes: Indexed by the number of edges m ≥ 1 so that P_{m+1} has m + 1 vertices and i : Fin m indexes edges (i.castSucc, i.succ) directly without Fin casts. By averaging over uniform random symmetric q-edge-colourings of K_n, max_c rainbowPathDensity m n q c ≥ (q)_m / q^m for all n ≥ m + 1, so lim_{n → ∞} max_c rainbowPathDensity m n q c = (q)_m / q^m is equivalent to the ε-N₀ upper bound in IsQRainbowCommonPath. Conversely, the paper's counterexamples are probability graphons W with rainbow density R(W) > (q)_m / q^m, and a K_n sampled from W has expected injective rainbow density exactly R(W) for every n ≥ m + 1, so ¬ IsQRainbowCommonPath m m holds with ε = (R(W) - (m)_m / m^m) / 2.
- Source: Pierfrancesco Dionigi and Giulio Zucal, Rainbow Commonness and Uncommonness of Paths, arXiv:2612.51107v1 (31 December 2026), Theorem A. Classifies all rainbow-common path graphs P_ℓ (ℓ = m + 1 ≥ 2), proving De Silva et al.'s conjecture that P_4 is 3-rainbow common and disproving Bates et al.'s conjecture that all forests are rainbow common.
- Informal solution: Dionigi and Zucal (arXiv:2612.51107v1, Theorem A) work with q-colour probability graphons W : [0, 1]^2 → Δ_{q-1}. For a graph H, R_{H,q}(W) is the probability that H is rainbow when its vertices get independent uniform positions x_u and each edge uv independently gets colour i with probability W_i(x_u, x_v). Finite colourings and graphons correspond in both directions: the step graphon of a q-colouring of K_n has R within O_H(1/n) of the injective rainbow proportion, and a K_n sampled from W has expected injective rainbow proportion exactly R_{H,q}(W) for every n ≥ |V(H)|. So P_{m+1} is q-rainbow common iff R_{P_{m+1},q}(W) ≤ (q)_m/q^m for every W, and one W with R > U gives, for every n, a colouring of density at least R. Positive direction. P_2 and P_3 are stars, which are rainbow common by De Silva et al. (Lemma 3.3 and Theorem 3.4). For P_4 and q ≥ 3 (Theorem 1.1), write A, I, B for the edge colours along the path and d(x) = (∫_0^1 W_i(x, y) dy)_i for the colour-degree vector. Inclusion-exclusion gives R_4 = 1 - P(A = B) - P(A = I) - P(I = B) + 2P(A = I = B), where P(A = B) = ∑_i (E d_i(X))^2 and P(A = I) = P(I = B) = E ∑_i d_i(X)^2. To eliminate P(A = I = B), fix I and let π fix I and send each other colour to its successor in a uniformly random cyclic order of the q - 1 colours other than I. Then P(A = π(B)) = P(A = I = B) + R_4/(q - 2), since monochromatic triples always match and rainbow triples match with probability 1/(q - 2). By the outer-colour identity (Lemma 1.2), also P(A = π(B)) = P(A = I) - K/2 with K = E‖d(X) - πd(Y)‖^2. Combining gives U_4 - R_4 = ((q - 2)/q)(∑_i (E d_i(X) - 1/q)^2 + K) ≥ 0. Negative direction at q = m. For m ≥ 5 (Theorem 2.1), take blocks of masses (m - 1)/m and 1/m, colour each crossing edge uniformly at random from two colours and each within-block edge uniformly from the other m - 2. A rainbow path uses every colour once, so it crosses exactly twice. Counting block words gives R_{m+1}/U_{m+1} = (1/2)(1 + 1/(m - 2))^{m-2} · (m - 1)^3/(m^2(m - 2)) · (1 - 1/(m - 1)^m), which is 682/675 > 1 at m = 5 and increases with m. At m = 4 this construction gives only 15/16 of the benchmark. Lemma 2.2 shows that no rule assigning the two palettes, with independent draws inside them, can beat U_5. So Theorem 2.3 splits the larger block: three blocks A, B, C of mass 1/3, colour 1 inside blocks and colours 2, 3, 4 on the pairs AB, AC, BC. A rainbow P_5 is then a tour of the triangle with one block visited twice in a row, so R_5 = 3·2·4/3^5 = 8/81 > 3/32 = U_5. Hence P_{m+1} is m-rainbow uncommon for every m ≥ 4, which also disproves Bates et al.'s conjecture that every forest is rainbow common.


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
