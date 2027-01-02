import Mathlib
import EvalTools.Markers

/-!
# Malnormally Covered Groups

This module formalizes definitions related to malnormally covered groups and
states Theorem 2.2 from O. Al-Raisi, "Malnormally Covered Groups",
arXiv:2612.49299v1 (30 December 2026).

Theorem 2.2: No locally finite group is an MC-group.
-/

namespace MalnormallyCoveredGroups

/-- A subgroup M of a group G is malnormal if M ∩ x⁻¹ M x = {1} for every x ∈ G \ M. -/
def IsMalnormal {G : Type*} [Group G] (M : Subgroup G) : Prop :=
  ∀ x : G, x ∉ M → ∀ m : G, m ∈ M → x⁻¹ * m * x ∈ M → m = 1

/-- A group G is a malnormally covered group (MC-group) if every element of G
lies in a proper malnormal subgroup of G. -/
def IsMalnormallyCovered (G : Type*) [Group G] : Prop :=
  ∀ g : G, ∃ M : Subgroup G, M ≠ ⊤ ∧ IsMalnormal M ∧ g ∈ M

/-- A group G is locally finite if every finitely generated subgroup of G is finite. -/
def IsLocallyFinite (G : Type*) [Group G] : Prop :=
  ∀ S : Finset G, Finite (Subgroup.closure (S : Set G))

/-- Theorem 2.2: No locally finite group is an MC-group. -/
@[eval_problem]
theorem no_locally_finite_malnormally_covered_group (G : Type*) [Group G]
    (hlf : IsLocallyFinite G) : ¬ IsMalnormallyCovered G := by
  sorry

end MalnormallyCoveredGroups
