import GridCore

theorem Grid.cert070 (row : ℕ) (lo : 70 ≤ row) (hi : row < 80) :
    Grid.certificate row := by
  have cases : row = 70 ∨ row = 71 ∨ row = 72 ∨ row = 73 ∨ row = 74 ∨
    row = 75 ∨ row = 76 ∨ row = 77 ∨ row = 78 ∨ row = 79 := by omega
  rcases cases with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
    exact Grid.certificate_of_check (by decide +kernel)
