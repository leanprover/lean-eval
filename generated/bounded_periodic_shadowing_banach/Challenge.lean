import ChallengeDeps

open BoundedPeriodicShadowing

theorem bounded_periodic_shadowing_banach {X : Type*} [NormedAddCommGroup X] [NormedSpace ℂ X] [CompleteSpace X]
    (T : X ≃L[ℂ] X) :
    (HasBoundedShadowing T ↔ HasPeriodicShadowing T) ∧
    (HasPeriodicShadowing T ↔ HasStrictPeriodicShadowing T) ∧
    (HasStrictPeriodicShadowing T ↔
      ∀ lam : ℂ, ‖lam‖ = 1 →
        IsSemiRegular (lam • ContinuousLinearMap.id ℂ X - (T : X →L[ℂ] X))) := by
  sorry
