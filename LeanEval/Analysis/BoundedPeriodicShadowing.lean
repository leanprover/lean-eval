import Mathlib
import EvalTools.Markers

/-!
# Bounded and Periodic Shadowing in Linear Dynamics (Saavedra–Villavicencio)

Manuel Saavedra and Helmuth Villavicencio proved that bounded shadowing, periodic shadowing,
and strict periodic shadowing are equivalent for invertible bounded linear operators on complex
Banach spaces, and established their common spectral characterization via semi-regularity on
the unit circle.

> **Theorem 1.1.** Let `X` be a complex Banach space and let `T ∈ ℒ(X)` be invertible. The
> following assertions are equivalent.
> (i) `T` has bounded shadowing.
> (ii) `T` has periodic shadowing.
> (iii) `T` has strict periodic shadowing.
> (iv) The operator `λ I - T` is semi-regular for every `λ ∈ 𝕋`.

## Reference
* Manuel Saavedra and Helmuth Villavicencio, *Bounded and periodic shadowing in linear dynamics*,
  arXiv:2612.50553v1 (31 December 2026), Theorem 1.1.
-/

namespace BoundedPeriodicShadowing

/-- Integer iterate `T ^ n` of an invertible bounded linear operator `T : X ≃L[ℂ] X`. -/
def iterOp {X : Type*} [NormedAddCommGroup X] [NormedSpace ℂ X] (T : X ≃L[ℂ] X) (n : ℤ) :
    X →L[ℂ] X :=
  Int.casesOn n
    (fun k => (T : X →L[ℂ] X) ^ k)
    (fun k => (T.symm : X →L[ℂ] X) ^ (k + 1))

/-- A sequence `(x_n)_{n ∈ ℤ}` is a `δ`-pseudo-orbit of `T` if `‖x (n + 1) - T (x n)‖ ≤ δ`
for all `n : ℤ`. -/
def IsDeltaPseudoOrbit {X : Type*} [NormedAddCommGroup X] [NormedSpace ℂ X]
    (T : X ≃L[ℂ] X) (δ : ℝ) (x : ℤ → X) : Prop :=
  ∀ n : ℤ, ‖x (n + 1) - T (x n)‖ ≤ δ

/-- A sequence `(x_n)_{n ∈ ℤ}` in `X` is bounded if `∃ M, ∀ n, ‖x n‖ ≤ M`. -/
def IsBoundedSeq {X : Type*} [NormedAddCommGroup X] (x : ℤ → X) : Prop :=
  ∃ M, ∀ n : ℤ, ‖x n‖ ≤ M

/-- A sequence `(x_n)_{n ∈ ℤ}` is periodic if there exists `p ≥ 1` with `x (n + p) = x n`
for all `n : ℤ`. -/
def IsPeriodicSeq {X : Type*} (x : ℤ → X) : Prop :=
  ∃ p : ℕ, p ≥ 1 ∧ ∀ n : ℤ, x (n + p) = x n

/-- A point `y : X` `ε`-shadows `(x_n)_{n ∈ ℤ}` under `T` if `‖x n - T^n y‖ < ε` for all `n`. -/
def IsEpsShadowedBy {X : Type*} [NormedAddCommGroup X] [NormedSpace ℂ X]
    (T : X ≃L[ℂ] X) (ε : ℝ) (x : ℤ → X) (y : X) : Prop :=
  ∀ n : ℤ, ‖x n - iterOp T n y‖ < ε

/-- `T` has the bounded shadowing property if every bounded `δ`-pseudo-orbit is `ε`-shadowed
by some `y : X`. -/
def HasBoundedShadowing {X : Type*} [NormedAddCommGroup X] [NormedSpace ℂ X]
    (T : X ≃L[ℂ] X) : Prop :=
  ∀ ε > 0, ∃ δ > 0, ∀ x, IsBoundedSeq x → IsDeltaPseudoOrbit T δ x → ∃ y, IsEpsShadowedBy T ε x y

/-- `T` has the periodic shadowing property if every periodic `δ`-pseudo-orbit is `ε`-shadowed
by some periodic point `y : X` (periods need not coincide; `δ` is independent of the period). -/
def HasPeriodicShadowing {X : Type*} [NormedAddCommGroup X] [NormedSpace ℂ X]
    (T : X ≃L[ℂ] X) : Prop :=
  ∀ ε > 0, ∃ δ > 0, ∀ x, IsPeriodicSeq x → IsDeltaPseudoOrbit T δ x →
    ∃ y, (∃ q : ℕ, q ≥ 1 ∧ iterOp T q y = y) ∧ IsEpsShadowedBy T ε x y

/-- `T` has the strict periodic shadowing property if for every `p ≥ 1`, every `p`-periodic
`δ`-pseudo-orbit is `ε`-shadowed by a point `y` satisfying `T^p y = y` (`δ` independent of `p`). -/
def HasStrictPeriodicShadowing {X : Type*} [NormedAddCommGroup X] [NormedSpace ℂ X]
    (T : X ≃L[ℂ] X) : Prop :=
  ∀ ε > 0, ∃ δ > 0, ∀ p : ℕ, p ≥ 1 → ∀ x, (∀ n : ℤ, x (n + p) = x n) →
    IsDeltaPseudoOrbit T δ x → ∃ y, iterOp T p y = y ∧ IsEpsShadowedBy T ε x y

/-- A bounded linear operator `S : X →L[ℂ] X` is *semi-regular* if its range is closed and
`ker S ⊆ ⋂_{j ≥ 1} ran (S ^ j)`. -/
def IsSemiRegular {X : Type*} [NormedAddCommGroup X] [NormedSpace ℂ X] (S : X →L[ℂ] X) : Prop :=
  IsClosed (Set.range S) ∧ ∀ x : X, S x = 0 → ∀ j : ℕ, 1 ≤ j → x ∈ Set.range (S ^ j)

/-- **Saavedra–Villavicencio (2026), Theorem 1.1**: For every complex Banach space `X` and
invertible bounded linear operator `T : X ≃L[ℂ] X`, bounded shadowing, periodic shadowing,
strict periodic shadowing, and semi-regularity of `λ I - T` for all `|λ| = 1` are equivalent. -/
@[eval_problem]
theorem bounded_periodic_shadowing_banach
    {X : Type*} [NormedAddCommGroup X] [NormedSpace ℂ X] [CompleteSpace X]
    (T : X ≃L[ℂ] X) :
    (HasBoundedShadowing T ↔ HasPeriodicShadowing T) ∧
    (HasPeriodicShadowing T ↔ HasStrictPeriodicShadowing T) ∧
    (HasStrictPeriodicShadowing T ↔
      ∀ lam : ℂ, ‖lam‖ = 1 →
        IsSemiRegular (lam • ContinuousLinearMap.id ℂ X - (T : X →L[ℂ] X))) := by
  sorry

end BoundedPeriodicShadowing
