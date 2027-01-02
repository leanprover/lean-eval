import ChallengeDeps
import Submission

open LiangOverpartitionCongruences

theorem saikia_talukdar_liang_overpartition_congruences (m α n : ℕ) (hm₁ : 2 ≤ m) (hm₂ : m ≤ 14) :
    let e := 2 ^ m * α + 2 ^ m - 1
    2 ^ (m + 6) ∣ overpartitionCount (3 ^ e * (24 * n + 5)) ∧
    2 ^ (m + 6) ∣ overpartitionCount (3 ^ e * (24 * n + 13)) ∧
    overpartitionCount (3 ^ e * (24 * n + 21)) ≡
      overpartitionCount (8 * n + 7) [MOD 2 ^ (m + 6)] := by
  exact Submission.saikia_talukdar_liang_overpartition_congruences m α n hm₁ hm₂
