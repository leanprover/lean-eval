# `singh_barman_hook_length_bias`

Lin–Zang: Singh–Barman conjecture on 2-hook biases in t-regular partitions

- Problem ID: `singh_barman_hook_length_bias`
- Group: `formalization-evaluation`
- Status: `draft`
- Visible: yes
- Statement Revision: 1
- Tags: none
- Submitter: AIandLabor
- Notes: Partitions of n are represented by Young diagrams d : YoungDiagram with d.card = n. A diagram is t-regular if no nonzero row length d.rowLen r is divisible by t. The hook length of a cell (r, c) ∈ d is (d.rowLen r - c) + (d.colLen c - r) - 1, and b_{t, 2}(n) (twoHookCount t n) is defined via Nat.card over pairs (d, cell) of a t-regular diagram of size n and a 2-hook cell in d (finite since Young diagrams of size n biject with Nat.Partition n). The condition t ≥ 3 is sharp because b_{3, 2}(3) = 1 < 2 = b_{2, 2}(3).
- Source: Hongshu Lin and Wenston J. T. Zang, Proof of Singh and Barman's conjecture on hook length biases, arXiv:2510.19185v2 (19 November 2025), Theorem 1.5. Conjecture posed by G. Singh and R. Barman (arXiv:2410.15088, 2024); t = 3 proved by R. Barman, P. J. Mahanta, and G. Singh; asymptotic case proved by E. Kim.
- Informal solution: Lin and Zang (arXiv:2510.19185v2, Theorem 1.5) start from Kim's generating function (their Theorem 2.1): sum_n b_{t, 2}(n) q^n = (q^t; q^t)_∞ / (q; q)_∞ · (2q^2/(1 - q^2) - q^t/(1 - q^t) + (q^{2t-1} - q^{2t} + q^{2t+1})/(1 - q^{2t})). Subtracting the cases t and t + 1, they write the generating function of b_{t+1, 2}(n) - b_{t, 2}(n) as a signed sum of six q-series: a_t - 2b_t + c_t + d_t + e_t - f_t for odd t (Lemma 2.2), and a differently defined 2a_t - b_t - c_t - d_t + e_t - f_t for even t (Lemma 3.1). Each series is the generating function of a set of overpartitions of n with exactly one overlined part, with divisibility conditions on the overlined part and regularity conditions on the other parts. Every coefficient is then non-negative because three explicit injections map the negatively signed sets into the positively signed ones: for odd t in Section 2, and for even t ≥ 6 in Section 3, where t = 4 needs a modification of one case of the third injection.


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
