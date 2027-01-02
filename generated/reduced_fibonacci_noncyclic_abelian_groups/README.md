# `reduced_fibonacci_noncyclic_abelian_groups`

Brown et al.: reduced Fibonacci sequences in finite non-cyclic abelian groups

- Problem ID: `reduced_fibonacci_noncyclic_abelian_groups`
- Group: `formalization-evaluation`
- Status: `draft`
- Visible: yes
- Statement Revision: 1
- Tags: none
- Submitter: AIandLabor
- Notes: Written additively using [AddCommGroup G] [Fintype G] and ¬ IsAddCyclic G so that ZMod 2 × ZMod 2 and ZMod 3 × ZMod 3 carry their standard AddCommGroup structures. 'Reduced' is the paper's Definition 1.4(iv): the set of terms is exactly the set of non-identity elements (every nonzero element occurs, 0 never occurs, repetition allowed). The paper's 'only ... are' is formalized as an iff; the existence direction is Example 5.3. For ZMod 2 × ZMod 2, (1,0), (0,1), (1,1) repeats with period 3; for ZMod 3 × ZMod 3, (1,0), (0,1), (1,1), (1,2), (2,0), (0,2), (2,2), (2,1) repeats with period 8.
- Source: Khubilai Brown, Vivaan Daxini, Benjamin Goldlust, Mohammad Javaheri, Nazlee Khalili, Steven J. Miller, Vishal Muthuvel, and Yunxi Zhang, Cyclic Fibonacci sequences, arXiv:2612.51022v1 (26 December 2026), Theorem 5.4. Classifies all finite non-cyclic abelian groups admitting a reduced Fibonacci sequence (a Fibonacci sequence whose terms are precisely the non-identity elements).
- Informal solution: Brown et al. (arXiv:2612.51022v1, Theorem 5.4) prove that among finite non-cyclic abelian groups only Z/2 × Z/2 and Z/3 × Z/3 admit a reduced Fibonacci sequence, that is, a sequence with g_{n+2} = g_n + g_{n+1} whose set of terms is exactly G minus {0}. Sufficiency (Example 5.3): in Z_n × Z_n the sequence starting (0,1), (1,0) is g_i = (F_i, F_{i-1}); for n = 2 its repeating block is (0,1), (1,0), (1,1), and for n = 3 it is (0,1), (1,0), (1,1), (2,1), (0,2), (2,0), (2,2), (1,2), which are exactly the nonzero elements. Necessity: let N be a proper nontrivial subgroup. The image of a reduced sequence in G/N contains every element of G/N: the coset N is hit by a nonzero element of N, and every other coset g + N by g ≠ 0. Theorem 1.5 (Burr-Knox) says a finite group with such a complete Fibonacci sequence is cyclic of order 5^a m with m ∈ {1, 2, 4, 6, 7, 14} ∪ {3^j}; it combines Knox's lemma that a Fibonacci sequence through the identity lies in a cyclic subgroup with Burr's classification of moduli for which the Fibonacci numbers are complete. So G/N is cyclic for every proper nontrivial N. Write G ≅ Z_{n_1} × ... × Z_{n_k} with k ≥ 2 and 1 < n_1 | n_2 | ... | n_k, and let p be a prime dividing n_1. If k ≥ 3, then G/Z_{n_k} ≅ Z_{n_1} × ... × Z_{n_{k-1}} is not cyclic, so k = 2. The quotient by the order-p subgroup of Z_{n_2} is Z_{n_1} × Z_{n_2/p}, which is cyclic only if gcd(n_1, n_2/p) = 1; since n_1 | n_2, this forces n_1 = p and p^2 ∤ n_2. If a prime q ≠ p divided n_2, the quotient by the order-q subgroup would be the non-cyclic Z_p × Z_{n_2/q}. Hence G ≅ Z_p × Z_p, and applying Theorem 1.5 to the quotient Z_p gives p ∈ {2, 3, 5, 7}. Finally g_i = F_i g_1 + F_{i-1} g_0, so every Fibonacci sequence in Z_p × Z_p has period dividing the Pisano period π(p) and at most π(p) distinct terms; a reduced sequence needs p^2 - 1 of them, and π(5) = 20 < 24 and π(7) = 16 < 48 rule out p = 5 and p = 7.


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
