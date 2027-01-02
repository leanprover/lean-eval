# `cyclic_difference_basis_asymptotic`

Li–Li–Luo: asymptotically optimal difference bases in cyclic groups

- Problem ID: `cyclic_difference_basis_asymptotic`
- Group: `formalization-evaluation`
- Status: `draft`
- Visible: yes
- Statement Revision: 1
- Tags: none
- Submitter: AIandLabor
- Notes: A g-difference basis of C_n = ZMod n is a Finset A such that every z : ZMod n has at least g ordered representations z = x - y with x, y ∈ A. Diagonal pairs count, so z = 0 always has the |A| representations x - x. Every pair in A × A represents exactly one residue, so |A|^2 ≥ g n for every g-difference basis. Hence the existence, for all n ≥ N₀ and 1 ≤ g ≤ n with K and N₀ depending only on c, of a g-difference basis A with |A| ≤ √(g n) * (1 + K * exp(-c √(log n))) is equivalent to η_g(C_n) = √(g n) * (1 + O_c(exp(-c √(log n)))). The condition 2 ≤ N₀ ensures Real.log n > 0.
- Source: Shitao Li, Yang Li, and Gaojun Luo, Asymptotically Optimal Difference Bases in Finite Abelian Groups, arXiv:2612.50646v1 (31 December 2026), Theorem 1.1. The case g = 1 settles the conjecture of J. Kilian, S. Kipnis and C. E. Leiserson (1989 MIT memorandum) that Δ(C_n) ~ √n.
- Informal solution: The lower bound |A| ≥ √(gn) follows by counting ordered pairs. For the upper bound (arXiv:2612.50646v1, proof of Theorem 1.1), the case g ≥ exp(4c √(log n)) follows from Lemma 5.1, a random-set construction of size (1 + 2g^{-1/4}) √(gn). For smaller g, Section 2 writes elements of C_n in mixed radix: one low digit of base b = g(v² + v + 1), which carries the full preimage of a Singer difference set modulo v² + v + 1, and k high digits modulo q = u² + u + 1, each carrying a translated Singer difference set. Subtracting digitwise involves borrows. Because q is odd, the Singer set can be translated so that fewer than half of the digits let an incoming borrow change the outgoing one, so the borrow depends on k consecutive digits for fewer than a 2^{-k} fraction of digit strings. Proposition 2.4 uses this to pass from the modulus bH, with H = q^k, to any n with bH ≤ n < b(H + 1), covering the few exceptional blocks with the extra set of Lemma 2.3. A prime v in a short interval (Baker, Harman and Pintz) makes such a b available, and this is where the restriction c < (1/2) √((19/99) log 2) comes from. Taking k ≈ √(θ log(n/g) / log 2) and u ≈ 2^{k/2} balances the two error terms, giving relative error O_c(exp(-c √(log n))) uniformly in g.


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
