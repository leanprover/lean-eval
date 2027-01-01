import Mathlib
import EvalTools.Markers

/-!
# Reduced Fibonacci Sequences in Finite Non-Cyclic Abelian Groups (Brown et al.)

A *Fibonacci sequence* in an additive abelian group `G` is a sequence `g : ℕ → G` satisfying
`g (n + 2) = g n + g (n + 1)` for all `n`. Such a sequence is *reduced* if its set of terms is
precisely the set of nonzero elements of `G`.

Khubilai Brown, Vivaan Daxini, Benjamin Goldlust, Mohammad Javaheri, Nazlee Khalili, Steven J.
Miller, Vishal Muthuvel, and Yunxi Zhang classified all finite non-cyclic abelian groups that
admit a reduced Fibonacci sequence, proving that the only such groups are `ZMod 2 × ZMod 2`
and `ZMod 3 × ZMod 3`.

## Reference
* Khubilai Brown, Vivaan Daxini, Benjamin Goldlust, Mohammad Javaheri, Nazlee Khalili,
  Steven J. Miller, Vishal Muthuvel, and Yunxi Zhang, *Cyclic Fibonacci sequences*,
  arXiv:2612.51022v1, Theorem 5.4.
-/

namespace ReducedFibonacciAbelianGroups

/-- A sequence `g : ℕ → G` in an additive commutative group `G` is a *Fibonacci sequence* if
`g (n + 2) = g n + g (n + 1)` for every `n : ℕ`. -/
def IsFibonacciSeq {G : Type*} [AddCommGroup G] (g : ℕ → G) : Prop :=
  ∀ n : ℕ, g (n + 2) = g n + g (n + 1)

/-- A Fibonacci sequence `g : ℕ → G` is *reduced* if its range is precisely the set of nonzero
elements of `G`. -/
def IsReducedFibonacciSeq {G : Type*} [AddCommGroup G] (g : ℕ → G) : Prop :=
  IsFibonacciSeq g ∧ ∀ x : G, (∃ n : ℕ, g n = x) ↔ x ≠ 0

/-- **Brown et al., Theorem 5.4**: Among finite non-cyclic abelian groups `G`, `G` admits a
reduced Fibonacci sequence if and only if `G` is isomorphic to `ZMod 2 × ZMod 2` or
`ZMod 3 × ZMod 3`. -/
@[eval_problem]
theorem reduced_fibonacci_noncyclic_abelian_groups
    (G : Type*) [AddCommGroup G] [Fintype G] (hnc : ¬ IsAddCyclic G) :
    (∃ g : ℕ → G, IsReducedFibonacciSeq g) ↔
      Nonempty (G ≃+ ZMod 2 × ZMod 2) ∨ Nonempty (G ≃+ ZMod 3 × ZMod 3) := by
  sorry

end ReducedFibonacciAbelianGroups
