import GridCore

theorem Grid.cert000 (row : ℕ) (lo : 0 ≤ row) (hi : row < 10) :
    Grid.certificate row := by
  have cases : row = 0 ∨ row = 1 ∨ row = 2 ∨ row = 3 ∨ row = 4 ∨
    row = 5 ∨ row = 6 ∨ row = 7 ∨ row = 8 ∨ row = 9 := by omega
  rcases cases with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
    exact Grid.certificate_of_check (by decide +kernel)
