import Target

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro conjecture
  have count_one : archerLaudoneFixedAvoiderCount 3 1 Fin.revPerm = 3 := by decide
  have count_three : archerLaudoneFixedAvoiderCount 3 3 Fin.revPerm = 5 := by decide
  have count_nine : archerLaudoneFixedAvoiderCount 3 (3 * 3) Fin.revPerm = 5 := by decide
  have compare := conjecture 3 3 (by decide) (by decide) Fin.revPerm
  rw [count_one, count_three, count_nine] at compare
  exact (by decide : (5 : ℕ) ≠ 3) (compare.mpr rfl)
