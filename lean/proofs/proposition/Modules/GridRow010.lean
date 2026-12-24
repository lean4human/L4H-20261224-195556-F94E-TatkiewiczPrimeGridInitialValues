import GridCore

theorem Grid.cert010 (row : ℕ) (lo : 10 ≤ row) (hi : row < 20) :
    Grid.certificate row := by
  have cases : row = 10 ∨ row = 11 ∨ row = 12 ∨ row = 13 ∨ row = 14 ∨
    row = 15 ∨ row = 16 ∨ row = 17 ∨ row = 18 ∨ row = 19 := by omega
  rcases cases with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
    exact Grid.certificate_of_check (by decide +kernel)
