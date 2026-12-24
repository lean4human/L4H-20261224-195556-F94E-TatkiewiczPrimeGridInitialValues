import GridCore

theorem Grid.cert080 (row : ℕ) (lo : 80 ≤ row) (hi : row < 90) :
    Grid.certificate row := by
  have cases : row = 80 ∨ row = 81 ∨ row = 82 ∨ row = 83 ∨ row = 84 ∨
    row = 85 ∨ row = 86 ∨ row = 87 ∨ row = 88 ∨ row = 89 := by omega
  rcases cases with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
    exact Grid.certificate_of_check (by decide +kernel)
