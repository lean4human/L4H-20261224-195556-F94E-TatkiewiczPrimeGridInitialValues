import GridCore

theorem Grid.cert130 (row : ℕ) (lo : 130 ≤ row) (hi : row < 140) :
    Grid.certificate row := by
  have cases : row = 130 ∨ row = 131 ∨ row = 132 ∨ row = 133 ∨ row = 134 ∨
    row = 135 ∨ row = 136 ∨ row = 137 ∨ row = 138 ∨ row = 139 := by omega
  rcases cases with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
    exact Grid.certificate_of_check (by decide +kernel)
