# `sokal_deformed_exponential_zeros`

Xie–Zhang: simplicity and modulus separation for zeros of the deformed exponential

- Problem ID: `sokal_deformed_exponential_zeros`
- Group: `formalization-evaluation`
- Status: `draft`
- Visible: yes
- Statement Revision: 1
- Tags: none
- Submitter: AIandLabor
- Notes: The deformed exponential F(z, q) = ∑_{j ≥ 0} q^(j(j - 1) / 2) z^j / j! is defined via tsum (which converges absolutely for all z ∈ ℂ whenever |q| ≤ 1). Simplicity of a zero z is stated as deriv (fun w => deformedExp w q) z ≠ 0. The paper's 1-indexed zero sequence x_k(q) (k ≥ 1) is indexed by k : ℕ here. Both hypotheses 0 < ‖q‖ and q ≠ 1 are necessary for the sequence conjunct: F(z, 0) = 1 + z has only one zero, and F(z, 1) = exp(z) has no zeros. (The paper's simplicity claim also holds at q = 0 and q = 1, trivially; the Lean states it only on the same range.) Because ‖q‖ ≤ 1, the inequality forces strictly increasing moduli, so the sequence x is uniquely determined as the enumeration of the zeros by modulus; identifying it with the paper's analytically continued branches x_k(q), and the rest of Theorem 1.1 (holomorphic extension of X_k, the product formula (1.8)), are not part of this statement. For real 0 < q < 1, google-deepmind/formal-papers (PaperLib/Analysis/ODE/Pantograph) already formalizes simplicity, exhaustion and c_{i+1} ≤ q c_i; the negative real, non-real and |q| = 1 cases are not formalized there.
- Source: Guiyu Xie and Cheng Zhang, Zeros of the Deformed Exponential and Conjectures of Sokal, arXiv:2612.50806v1 (31 December 2026), Theorem 1.1. Proves A. D. Sokal's conjectures on simplicity and modulus separation of zeros of the deformed exponential for 0 < |q| < 1, extends both to |q| = 1 (q ≠ 1), and answers a question of A. Eremenko and I. Ostrovskii.
- Informal solution: Xie and Zhang (arXiv:2612.50806v1, Theorem 1.1) first establish the zero-separation and exhaustion statement on the punctured unit circle |q| = 1, q ≠ 1 (Proposition 2.1) by combining Fourier and saddle-point asymptotics (Section 3) with arc-by-arc zero selection (Propositions 4.1, 5.1, 6.1) and an exhaustion/ordering argument (Section 7). They then deduce Theorem 1.1 on the full punctured closed unit disk 0 < |q| ≤ 1, q ≠ 1 (Section 2): with r_1(q) ≤ r_2(q) ≤ ... the zero moduli counted with multiplicity, the functions u_m(q) = -Σ_{j ≤ m} log r_j(q) - binom(m, 2) log|q| - m log|1 - q| are shown to be harmonic on the open disk and continuous up to the circle (Lemma 2.2, using the residue theorem, the maximum principle and Green's identity near q = 1), and the minimum principle applied to 2u_m - u_{m-1} - u_{m+1} = log(|q| r_{m+1} / r_m) gives r_m < |q| r_{m+1}, hence simplicity and separation.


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
