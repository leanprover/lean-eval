import ChallengeDeps

open RainbowCommonPaths

theorem rainbow_common_paths_classification (m : ℕ) (hm : 1 ≤ m) :
    (IsRainbowCommonPath m ↔ m ≤ 3) ∧
    (4 ≤ m → ¬ IsQRainbowCommonPath m m) := by
  sorry
